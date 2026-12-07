# GolyvAssistance for iOS

Chat screens for Golyv restaurant apps: a chatbot, and live chat with the restaurant's support team. This repo holds the Swift package; each release holds its framework.

## Add it to your app

1. In Xcode: File → Add Package Dependencies.
2. Enter `https://github.com/Golyv-LLC/golyv-assistance-ios`.
3. Set the rule to Exact Version `1.0.0-rc.1`.
4. Add `GolyvAssistance` to your app target.

It needs iOS 18.2 or later and Xcode 27.2 or later. No token is needed.

## First use

```swift
import GolyvAssistance

// Once, for the whole app. Your type implements IosAssistanceSource: settings and the user's token.
let config = try AssistanceConfig(
    baseUrl: "https://your-restaurant.example.com/api",
    restaurant: try AssistanceRestaurant(id: "your-id", secret: "your-secret", apiKey: "your-api-key"),
    links: .browser
)
let chatbot = Chatbot.companion.create(config: config, source: appSource)

// Show the screen, and handle each way out in onNavigate.
let screen = chatbot.viewController(look: ChatbotLook(darkTheme: false, theme: AssistanceTheme.companion.Default,
    showHeader: true, mealCardsOpen: false, headerMatchesBackground: false)) { destination in
    // Back, Package, Meal, LiveSupport, Login
}
navigationController?.pushViewController(screen.viewController, animated: true)
```

Your Golyv contact gives you your restaurant's values and the full usage guide.
