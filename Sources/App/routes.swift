import Vapor

func routes(_ app: Application) throws {
    app.get { req in
        return "㋡"
    }

    app.get("hello") { req -> String in
        return "Hello, world!"
    }
    
    let controller = PrivacyController()
    //app.get("terms", use: controller.terms)
    //app.get("privacy", use: controller.privacy)
    
    // Symbols
    app.get("symbols", "privacy", use: controller.symbolsPrivacy)
    // Quotes
    app.get("quotes", "terms", use: controller.quotesTerms)
    app.get("quotes", "privacy", use: controller.quotesPrivacy)
    // Caro Online
    app.get("caro", "privacy", use: controller.caroOnlinePrivacy)
    // Reversi Online
    app.get("reversi", "privacy", use: controller.reversiPrivacy)
    // Ludo Quick
    app.get("ludo", "privacy", use: controller.ludoPrivacy)
    // Fonts Keyboard
    app.get("keyboard", "privacy", use: controller.keyboardPrivacy)
    app.get("keyboard", "data-deletion", use: controller.keyboardDateDeletion)
    // 1001 Nights
    app.get("stories", "privacy", use: controller.storiesPrivacy)
    // Random Picker
    app.get("random", "terms", use: controller.randomTerms)
    app.get("random", "privacy", use: controller.randomPrivacy)
    // Dice
    app.get("dice", "privacy", use: controller.dicePrivacy)
    // Fake Call
    app.get("fakecall", "privacy", use: controller.fakeCallPrivacy)
}
