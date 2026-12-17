# Trip route map design

The working screens are in the app design: `design/Travel photos to map redesign/TripMapApp.dc.html`,
screens `routes` (all trips) and `routeTrip` (one trip), shown as 09 and 10 on `Trip Map Screens.dc.html`.
The "Trip route map (Map tab)" block in its script has the drawing rules: the color ramp, the projection,
flight ribbons vs solid ground lines with an arrow, the first leg from home, stop sizes, pin stacking and display-only merging.

The PNGs here show the same design as pictures:

| Image | What it shows | Phase |
| --- | --- | --- |
| `1-all-trips.png` | All trips: legs colored by time, stops sized by days, "Your trips" sheet with sort chips | 2 |
| `3-all-trips-with-photos.png` | All trips with one photo pin per trip; close pins stack | 2 |
| `2-one-trip.png` | One trip in focus: its legs and stops, the rest faded | 3 |
| `4-one-trip-with-photos.png` | One trip with a photo and a name at every stop, "Your places" sheet | 3 |
| `5-leg-and-point-styles.png` | Leg and point styles. We use style 3 (flights vs ground) and style 4 for a picked trip | 2, 3 |

Photos, place names and numbers are samples. Home is never shown.
