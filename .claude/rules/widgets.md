---
paths:
  - "lib/presentation/**/*.dart"
---

# Widget Rules

## Correct widget structure

```dart
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, this.onTap});

  final Product product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(product.name, style: theme.textTheme.titleLarge),
              const SizedBox(height: AppSizes.xs),
              Text(product.price.formatted, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
```

## Rules

- Prefer `StatelessWidget`. Use `StatefulWidget` only for ephemeral UI state (animation controllers, focus nodes, local form state).
- Always pass `super.key`. Mark constructors `const` wherever possible.
- Max ~80 lines per `build()` method. Extract into private `_buildX()` methods or separate widget classes.
- Never use `Color(0xFF...)` literals — always use `AppColors.*`.
- Never use magic numbers for spacing — always use `AppSizes.*`.
- Never write inline `TextStyle(...)` — always use `Theme.of(context).textTheme.*`.
- Reusable widgets go in `presentation/common/`. Feature-specific widgets go in `presentation/features/<feature>/widgets/`.

## Shared common widgets

Always use these — never re-implement them:

- `AppLoadingIndicator` — standard loading state
- `AppErrorWidget(message, onRetry)` — standard error state with retry
- `AppEmptyState(message)` — standard empty list/result state

## Page structure

```dart
class FeaturePage extends StatelessWidget {
  const FeaturePage({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Feature')),
      body: BlocConsumer<FeatureCubit, FeatureState>(
        listener: (context, state) {
          state.whenOrNull(
            error: (msg) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(msg))),
          );
        },
        builder: (context, state) => state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const AppLoadingIndicator(),
          loaded: (data) => FeatureBody(data: data),
          error: (_) => AppErrorWidget(
            message: 'Something went wrong',
            onRetry: () => context.read<FeatureCubit>().load(id),
          ),
        ),
      ),
    );
  }
}
```
