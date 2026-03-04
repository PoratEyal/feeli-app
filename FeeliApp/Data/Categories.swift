import SwiftUI

/// All 10 vocabulary categories, translated verbatim from `Feelie/src/data/categories.ts`.
let allCategories: [Category] = [

    // MARK: - ראשי (Home)
    Category(
        id: "home",
        name: "ראשי",
        description: "כפתורים מהירים",
        icon: "🏡",
        color: Color(hex: "#ec4899"),
        buttons: [
            ButtonItem(label: .neutral("כן"), speech: .neutral("כֵּן"), emoji: "✅"),
            ButtonItem(label: .neutral("לא"), speech: .neutral("לֹא"), emoji: "❌"),
            ButtonItem(label: .neutral("אולי"), speech: .neutral("אוּלַי"), emoji: "🤔"),
            ButtonItem(
                label: .gendered(masculine: "לא יודע", feminine: "לא יודעת"),
                speech: .gendered(masculine: "לֹא יוֹדֵעַ", feminine: "לֹא יוֹדַעַת"),
                emoji: "🙄"
            ),
            ButtonItem(label: .neutral("עזרה"), speech: .neutral("עֶזְרָה"), emoji: "🆘"),
            ButtonItem(label: .neutral("הפסקה"), speech: .neutral("הַפְסָקָה"), emoji: "⏸️"),
            ButtonItem(label: .neutral("סיימתי"), speech: .neutral("סִיַּמְתִּי"), emoji: "🏁"),
        ]
    ),

    // MARK: - רגשות (Emotions)
    Category(
        id: "emotions",
        name: "רגשות",
        description: "זיהוי והבעת רגש",
        icon: "😊",
        color: Color(hex: "#8b5cf6"),
        buttons: [
            ButtonItem(
                label: .gendered(masculine: "שמח", feminine: "שמחה"),
                speech: .gendered(masculine: "שָׂמֵחַ", feminine: "שְׂמֵחָה"),
                emoji: "😊"
            ),
            ButtonItem(
                label: .gendered(masculine: "עצוב", feminine: "עצובה"),
                speech: .gendered(masculine: "עָצוּב", feminine: "עֲצוּבָה"),
                emoji: "😢"
            ),
            ButtonItem(
                label: .gendered(masculine: "כועס", feminine: "כועסת"),
                speech: .gendered(masculine: "כּוֹעֵס", feminine: "כּוֹעֶסֶת"),
                emoji: "😠"
            ),
            ButtonItem(
                label: .gendered(masculine: "מפחד", feminine: "מפחדת"),
                speech: .gendered(masculine: "מְפַחֵד", feminine: "מְפַחֶדֶת"),
                emoji: "😨"
            ),
            ButtonItem(
                label: .gendered(masculine: "עייף", feminine: "עייפה"),
                speech: .gendered(masculine: "עָיֵף", feminine: "עֲיֵפָה"),
                emoji: "😴"
            ),
            ButtonItem(
                label: .gendered(masculine: "רגוע", feminine: "רגועה"),
                speech: .gendered(masculine: "רָגוּעַ", feminine: "רְגוּעָה"),
                emoji: "😌"
            ),
            ButtonItem(
                label: .gendered(masculine: "מבולבל", feminine: "מבולבלת"),
                speech: .gendered(masculine: "מְבֻלְבָּל", feminine: "מְבֻלְבֶּלֶת"),
                emoji: "😕"
            ),
            ButtonItem(
                label: .gendered(masculine: "נרגש", feminine: "נרגשת"),
                speech: .gendered(masculine: "נִרְגָּשׁ", feminine: "נִרְגֶּשֶׁת"),
                emoji: "🤩"
            ),
            ButtonItem(
                label: .gendered(masculine: "מודאג", feminine: "מודאגת"),
                speech: .gendered(masculine: "מוֹדָאָג", feminine: "מוֹדָאֶגֶת"),
                emoji: "😟"
            ),
            ButtonItem(
                label: .gendered(masculine: "מתבייש", feminine: "מתביישת"),
                speech: .gendered(masculine: "מִתְבַּיֵּשׁ", feminine: "מִתְבַּיֶּשֶׁת"),
                emoji: "😳"
            ),
            ButtonItem(
                label: .gendered(masculine: "משועמם", feminine: "משועממת"),
                speech: .gendered(masculine: "מְשֻׁעֲמָם", feminine: "מְשֻׁעֲמֶמֶת"),
                emoji: "😑"
            ),
        ]
    ),

    // MARK: - אני צריך (Needs)
    Category(
        id: "needs",
        name: "אני צריך",
        description: "הבעת צורך בסיסי",
        icon: "🫶",
        color: Color(hex: "#f97316"),
        buttons: [
            ButtonItem(label: .neutral("אוכל"), speech: .neutral("אֹכֶל"), emoji: "🍽️"),
            ButtonItem(label: .neutral("מים"), speech: .neutral("מַיִם"), emoji: "💧"),
            ButtonItem(label: .neutral("שירותים"), speech: .neutral("שֵׁרוּתִים"), emoji: "🚽"),
            ButtonItem(label: .neutral("חיבוק"), speech: .neutral("חִבּוּק"), emoji: "🤗"),
            ButtonItem(label: .neutral("שקט"), speech: .neutral("שֶׁקֶט"), emoji: "🤫"),
            ButtonItem(label: .neutral("מנוחה"), speech: .neutral("מְנֻחָה"), emoji: "🛋️"),
            ButtonItem(label: .neutral("תרופה"), speech: .neutral("תְּרוּפָה"), emoji: "💊"),
            ButtonItem(label: .neutral("לצאת החוצה"), speech: .neutral("לָצֵאת הַחוּצָה"), emoji: "🚪"),
            ButtonItem(label: .neutral("לשבת"), speech: .neutral("לָשֶׁבֶת"), emoji: "🪑"),
            ButtonItem(label: .neutral("לקום"), speech: .neutral("לָקוּם"), emoji: "🧍"),
        ]
    ),

    // MARK: - גוף / כאב (Body / Pain)
    Category(
        id: "body",
        name: "גוף / כאב",
        description: "הבעת כאב",
        icon: "🤕",
        color: Color(hex: "#ef4444"),
        buttons: [
            ButtonItem(label: .neutral("כואב לי"), speech: .neutral("כּוֹאֵב לִי"), emoji: "🤕"),
            ButtonItem(label: .neutral("ראש"), speech: .neutral("רֹאשׁ"), emoji: "🤯"),
            ButtonItem(label: .neutral("בטן"), speech: .neutral("בֶּטֶן"), emoji: "🤢"),
            ButtonItem(label: .neutral("גרון"), speech: .neutral("גָּרוֹן"), emoji: "😷"),
            ButtonItem(label: .neutral("אוזן"), speech: .neutral("אֹזֶן"), emoji: "👂"),
            ButtonItem(label: .neutral("שיניים"), speech: .neutral("שִׁנַּיִם"), emoji: "🦷"),
            ButtonItem(label: .neutral("רגל"), speech: .neutral("רֶגֶל"), emoji: "🦵"),
            ButtonItem(label: .neutral("יד"), speech: .neutral("יָד"), emoji: "✋"),
        ]
    ),

    // MARK: - ויסות (Regulation)
    Category(
        id: "regulation",
        name: "ויסות",
        description: "התמודדות עם עומס",
        icon: "🧘",
        color: Color(hex: "#3b82f6"),
        buttons: [
            ButtonItem(label: .neutral("זה רועש"), speech: .neutral("זֶה רוֹעֵשׁ"), emoji: "🔊"),
            ButtonItem(label: .neutral("זה חזק מדי"), speech: .neutral("זֶה חָזָק מִדַּי"), emoji: "📢"),
            ButtonItem(label: .neutral("שקט בבקשה"), speech: .neutral("שֶׁקֶט בְּבַקָּשָׁה"), emoji: "🤫"),
            ButtonItem(label: .neutral("פחות"), speech: .neutral("פָּחוֹת"), emoji: "➖"),
            ButtonItem(
                label: .gendered(masculine: "תכבה אור", feminine: "תכבי אור"),
                speech: .gendered(masculine: "תְּכַבֶּה אוֹר", feminine: "תְּכַבִּי אוֹר"),
                emoji: "💡"
            ),
            ButtonItem(
                label: .neutral("אני רוצה לבד"),
                speech: .gendered(masculine: "אֲנִי רוֹצֶה לְבַד", feminine: "אֲנִי רוֹצָה לְבַד"),
                emoji: "🧘"
            ),
            ButtonItem(
                label: .gendered(masculine: "תעצור", feminine: "תעצרי"),
                speech: .gendered(masculine: "תַּעֲצוֹר", feminine: "תַּעֲצְרִי"),
                emoji: "🛑"
            ),
            ButtonItem(label: .neutral("חם לי"), speech: .neutral("חַם לִי"), emoji: "🥵"),
            ButtonItem(label: .neutral("קר לי"), speech: .neutral("קַר לִי"), emoji: "🥶"),
        ]
    ),

    // MARK: - חברתי (Social)
    Category(
        id: "social",
        name: "חברתי",
        description: "תקשורת יומיומית",
        icon: "👋",
        color: Color(hex: "#10b981"),
        buttons: [
            ButtonItem(label: .neutral("שלום"), speech: .neutral("שָׁלוֹם"), emoji: "👋"),
            ButtonItem(label: .neutral("ביי"), speech: .neutral("בַּי"), emoji: "🫡"),
            ButtonItem(label: .neutral("תודה"), speech: .neutral("תּוֹדָה"), emoji: "🙏"),
            ButtonItem(label: .neutral("סליחה"), speech: .neutral("סְלִיחָה"), emoji: "😔"),
            ButtonItem(label: .neutral("בבקשה"), speech: .neutral("בְּבַקָּשָׁה"), emoji: "🙏"),
            ButtonItem(label: .neutral("אהבה"), speech: .neutral("אַהֲבָה"), emoji: "❤️"),
            ButtonItem(
                label: .neutral("רוצה לשחק"),
                speech: .gendered(masculine: "רוֹצֶה לְשַׂחֵק", feminine: "רוֹצָה לְשַׂחֵק"),
                emoji: "🎮"
            ),
            ButtonItem(label: .neutral("תורי"), speech: .neutral("תּוֹרִי"), emoji: "☝️"),
            ButtonItem(
                label: .gendered(masculine: "תחכה", feminine: "תחכי"),
                speech: .gendered(masculine: "תְּחַכֶּה", feminine: "תְּחַכִּי"),
                emoji: "🤚"
            ),
        ]
    ),

    // MARK: - פעילויות (Activities)
    Category(
        id: "activities",
        name: "פעילויות",
        description: "בחירה פשוטה",
        icon: "🎨",
        color: Color(hex: "#14b8a6"),
        buttons: [
            ButtonItem(label: .neutral("לשחק"), speech: .neutral("לְשַׂחֵק"), emoji: "🎯"),
            ButtonItem(label: .neutral("לצייר"), speech: .neutral("לְצַיֵּר"), emoji: "🎨"),
            ButtonItem(label: .neutral("כדור"), speech: .neutral("כַּדּוּר"), emoji: "⚽"),
            ButtonItem(label: .neutral("מוזיקה"), speech: .neutral("מוּזִיקָה"), emoji: "🎵"),
            ButtonItem(label: .neutral("טלוויזיה"), speech: .neutral("טֶלֶוִיזְיָה"), emoji: "📺"),
            ButtonItem(label: .neutral("מחשב"), speech: .neutral("מַחְשֵׁב"), emoji: "💻"),
            ButtonItem(label: .neutral("טאבלט"), speech: .neutral("טַבְּלֵט"), emoji: "📱"),
            ButtonItem(label: .neutral("ספר"), speech: .neutral("סֵפֶר"), emoji: "📖"),
            ButtonItem(label: .neutral("פאזל"), speech: .neutral("פָּאזֶל"), emoji: "🧩"),
        ]
    ),

    // MARK: - זמן (Time)
    Category(
        id: "time",
        name: "זמן",
        description: "סדר יום בסיסי",
        icon: "⏰",
        color: Color(hex: "#eab308"),
        buttons: [
            ButtonItem(label: .neutral("עכשיו"), speech: .neutral("עַכְשָׁיו"), emoji: "⏰"),
            ButtonItem(label: .neutral("אחר כך"), speech: .neutral("אַחַר כָּךְ"), emoji: "⏳"),
            ButtonItem(
                label: .gendered(masculine: "עוד אחד", feminine: "עוד אחת"),
                speech: .gendered(masculine: "עוֹד אֶחָד", feminine: "עוֹד אַחַת"),
                emoji: "☝️"
            ),
            ButtonItem(label: .neutral("בית"), speech: .neutral("בַּיִת"), emoji: "🏠"),
            ButtonItem(label: .neutral("גן"), speech: .neutral("גַּן"), emoji: "🏫"),
            ButtonItem(label: .neutral("היום"), speech: .neutral("הַיּוֹם"), emoji: "📅"),
            ButtonItem(label: .neutral("מחר"), speech: .neutral("מָחָר"), emoji: "🌅"),
        ]
    ),

    // MARK: - משפחה (Family)
    Category(
        id: "family",
        name: "משפחה",
        description: "אנשים קרובים",
        icon: "👨‍👩‍👧‍👦",
        color: Color(hex: "#f59e0b"),
        buttons: [
            ButtonItem(label: .neutral("אמא"), speech: .neutral("אִמָּא"), emoji: "👩"),
            ButtonItem(label: .neutral("אבא"), speech: .neutral("אַבָּא"), emoji: "👨"),
            ButtonItem(label: .neutral("אחות"), speech: .neutral("אָחוֹת"), emoji: "👧"),
            ButtonItem(label: .neutral("אח"), speech: .neutral("אָח"), emoji: "👦"),
            ButtonItem(label: .neutral("סבא"), speech: .neutral("סַבָּא"), emoji: "👴"),
            ButtonItem(label: .neutral("סבתא"), speech: .neutral("סָבְתָא"), emoji: "👵"),
            ButtonItem(label: .neutral("חבר"), speech: .neutral("חָבֵר"), emoji: "🤝"),
            ButtonItem(label: .neutral("מורה"), speech: .neutral("מוֹרָה"), emoji: "👩‍🏫"),
        ]
    ),

    // MARK: - מזון ושתייה (Food & Drink)
    Category(
        id: "food",
        name: "מזון ושתייה",
        description: "אוכל ומשקאות",
        icon: "🍎",
        color: Color(hex: "#22c55e"),
        buttons: [
            ButtonItem(label: .neutral("לחם"), speech: .neutral("לֶחֶם"), emoji: "🍞"),
            ButtonItem(label: .neutral("חלב"), speech: .neutral("חָלָב"), emoji: "🥛"),
            ButtonItem(label: .neutral("מיץ"), speech: .neutral("מִיץ"), emoji: "🧃"),
            ButtonItem(label: .neutral("פרי"), speech: .neutral("פְּרִי"), emoji: "🍎"),
            ButtonItem(label: .neutral("ירק"), speech: .neutral("יָרָק"), emoji: "🥕"),
            ButtonItem(label: .neutral("ממתק"), speech: .neutral("מַמְתָּק"), emoji: "🍬"),
            ButtonItem(label: .neutral("מים"), speech: .neutral("מַיִם"), emoji: "💧"),
            ButtonItem(label: .neutral("תה"), speech: .neutral("תֵּה"), emoji: "🍵"),
        ]
    ),
]
