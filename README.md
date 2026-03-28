# super-duper-octo-tribble

Minimal white-label Flutter auction experience with dynamic theming, Riverpod state, and live bid updates.

## Folder structure

```text
lib/
  app.dart
  main.dart
  core/
    config/
      config_service.dart
    models/
      company_config.dart
    network/
      api_service.dart
    theme/
      theme.dart
  features/
    auctions/
      data/
        auctions_repository.dart
      domain/
        auction_item.dart
      presentation/
        screens/
          auction_detail_screen.dart
          auction_list_screen.dart
        widgets/
          auction_tile.dart
    bidding/
      presentation/
        widgets/
          bid_widget.dart
    user/
      presentation/
        screens/
          user_placeholder_screen.dart
api_examples/
  auction_feed.json
  company_config_atelier.json
  company_config_northstar.json
```

## Architecture

- **Boot layer**: `AuctionApp` blocks UI until remote company config is loaded.
- **Theme engine**: `AppTheme.build` creates `ThemeData` entirely from API tokens.
- **White-label switching**: `selectedCompanyProvider` swaps company, theme, currency, and content immediately.
- **Live updates**: `auctionStreamProvider` consumes a simulated streaming API with subtle price animation.
