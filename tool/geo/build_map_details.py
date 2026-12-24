"""Builds assets/geo/map_details.json from Natural Earth (public domain).

The Map tab draws its own map (no tiles). This file adds the detail on top of
the country shapes: country, city, sea and lake names, rivers and lakes.

Usage (Python 3, no extra packages):

    B=https://raw.githubusercontent.com/nvkelso/natural-earth-vector/master/geojson
    for f in ne_10m_populated_places_simple ne_10m_populated_places \
             ne_50m_rivers_lake_centerlines \
             ne_50m_lakes ne_50m_geography_marine_polys ne_50m_admin_0_countries; do
      curl -sfLO "$B/$f.geojson"
    done
    python3 tool/geo/build_map_details.py <folder with those files> \
        assets/geo/map_details.json

Output (compact JSON, coordinates as lon, lat; the Russian name is left out
when unknown, and countries are translated in lib/core/l10n instead):
    countries: [code, name, lon, lat, minZoom]
    cities:    [name, lon, lat, minZoom, capital (0/1), Russian name]
    waters:    [name, lon, lat, minZoom, kind ("o" ocean, "s" sea, "l" lake),
                Russian name]
    rivers:    [minZoom, [lon, lat, ...]]
    lakes:     [minZoom, [[outer ring], [hole], ...]]
"""

import json
import math
import os
import sys

# Cities that first appear deeper than this zoom are left out.
CITY_MAX_ZOOM = 7
# Decimal places kept for coordinates (~100 m).
PLACES = 3
# The app's country codes differ from Natural Earth's here.
CODE_FIXES = {"TW": "CN-TW"}


def load(folder, name):
    with open(os.path.join(folder, name + ".geojson"), encoding="utf-8") as f:
        return json.load(f)["features"]


def r(v):
    return round(v, PLACES)


def flat(coords):
    out = []
    for lon, lat, *_ in coords:
        out += [r(lon), r(lat)]
    return out


def polygons(geometry):
    if geometry["type"] == "Polygon":
        return [geometry["coordinates"]]
    if geometry["type"] == "MultiPolygon":
        return geometry["coordinates"]
    return []


def ring_area(ring):
    return abs(sum(
        ring[i][0] * ring[i - 1][1] - ring[i - 1][0] * ring[i][1]
        for i in range(len(ring))
    )) / 2


def inside(x, y, rings):
    hit = False
    for ring in rings:
        j = len(ring) - 1
        for i in range(len(ring)):
            xi, yi = ring[i][:2]
            xj, yj = ring[j][:2]
            if (yi > y) != (yj > y) and x < (xj - xi) * (y - yi) / (yj - yi) + xi:
                hit = not hit
            j = i
    return hit


def edge_distance(x, y, rings):
    best = math.inf
    for ring in rings:
        for i in range(1, len(ring)):
            ax, ay = ring[i - 1][:2]
            bx, by = ring[i][:2]
            dx, dy = bx - ax, by - ay
            l2 = dx * dx + dy * dy
            t = 0 if l2 == 0 else max(0, min(1, ((x - ax) * dx + (y - ay) * dy) / l2))
            best = min(best, math.hypot(ax + t * dx - x, ay + t * dy - y))
    return best


def label_point(geometry):
    """A point well inside the largest part: the grid point farthest from an edge."""
    rings = max(polygons(geometry), key=lambda p: ring_area(p[0]))
    step = max(1, len(rings[0]) // 300)
    coarse = [ring[::step] + [ring[0]] for ring in rings]
    xs = [p[0] for p in rings[0]]
    ys = [p[1] for p in rings[0]]
    box = (min(xs), min(ys), max(xs), max(ys))
    best = None
    for _ in range(3):
        n = 24
        w, h = (box[2] - box[0]) / n, (box[3] - box[1]) / n
        for i in range(n + 1):
            for j in range(n + 1):
                x, y = box[0] + i * w, box[1] + j * h
                if not inside(x, y, coarse):
                    continue
                d = edge_distance(x, y, coarse)
                if best is None or d > best[0]:
                    best = (d, x, y)
        if best is None:
            break
        _, x, y = best
        box = (x - 2 * w, y - 2 * h, x + 2 * w, y + 2 * h)
    if best is None:
        return sum(xs) / len(xs), sum(ys) / len(ys)
    return best[1], best[2]


def russian(name):
    return [name] if name else []


def countries(folder):
    out = []
    for f in load(folder, "ne_50m_admin_0_countries"):
        p = f["properties"]
        code = p["ISO_A2_EH"]
        if code == "-99":
            continue
        out.append([CODE_FIXES.get(code, code), p["NAME"], r(p["LABEL_X"]),
                    r(p["LABEL_Y"]), p["MIN_LABEL"]])
    return out


def cities(folder):
    # The simple file has no translations; the full one does.
    names_ru = {f["properties"]["NE_ID"]: f["properties"]["NAME_RU"]
                for f in load(folder, "ne_10m_populated_places")}
    out = []
    for f in load(folder, "ne_10m_populated_places_simple"):
        p = f["properties"]
        if p["min_zoom"] > CITY_MAX_ZOOM:
            continue
        capital = 1 if p["featurecla"] == "Admin-0 capital" else 0
        out.append([p["name"], r(p["longitude"]), r(p["latitude"]),
                    p["min_zoom"], capital,
                    *russian(names_ru.get(p["ne_id"]))])
    # Bigger cities first, so they win when labels collide.
    out.sort(key=lambda c: (c[3], -c[4]))
    return out


def waters(folder):
    out = []
    for f in load(folder, "ne_50m_geography_marine_polys"):
        p = f["properties"]
        if p["featurecla"] in ("river", "reef") or not p.get("name_en"):
            continue
        x, y = label_point(f["geometry"])
        kind = "o" if p["featurecla"] == "ocean" else "s"
        out.append([p["name_en"], r(x), r(y), p["min_label"], kind,
                    *russian(p["name_ru"])])
    for f in load(folder, "ne_50m_lakes"):
        p = f["properties"]
        if not p.get("label") or p.get("min_label") is None:
            continue
        x, y = label_point(f["geometry"])
        out.append([p["label"], r(x), r(y), p["min_label"], "l",
                    *russian(p["name_ru"])])
    out.sort(key=lambda w: w[3])
    return out


def rivers(folder):
    out = []
    for f in load(folder, "ne_50m_rivers_lake_centerlines"):
        p, g = f["properties"], f["geometry"]
        if p["featurecla"] != "River" or g is None:
            continue
        lines = [g["coordinates"]] if g["type"] == "LineString" else g["coordinates"]
        out += [[p["min_zoom"], flat(line)] for line in lines if len(line) > 1]
    return out


def lakes(folder):
    out = []
    for f in load(folder, "ne_50m_lakes"):
        for rings in polygons(f["geometry"]):
            out.append([f["properties"]["min_zoom"], [flat(ring) for ring in rings]])
    return out


def main(folder, target):
    data = {
        "countries": countries(folder),
        "cities": cities(folder),
        "waters": waters(folder),
        "rivers": rivers(folder),
        "lakes": lakes(folder),
    }
    with open(target, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, separators=(",", ":"))
    print({k: len(v) for k, v in data.items()}, os.path.getsize(target), "bytes")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
