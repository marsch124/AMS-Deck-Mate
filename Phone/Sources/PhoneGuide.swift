import Foundation

enum PhoneGuide {
    struct Release: Identifiable { let id: String; let date: String; let new: [String]; let changed: [String]; let fixed: [String] }

    static let releases: [Release] = [
        Release(id: "0.40.1", date: "8 Dec 2026", new: [
            "How it works starts with a line that opens this app's course - a practice screen in the browser where you try every part without touching your own data."
        ], changed: [], fixed: []),
        Release(id: "0.40", date: "4 Dec 2026", new: [
            "The part you are reading is marked in the contents list. Before: the 13 titles in the list all looked the same, wherever you were on the page. Now: the title of the part in view is bold on a soft tinted background, and it changes as you scroll.",
            "A \"Back to the top\" button floats at the bottom right of How it works as soon as the contents list has scrolled out of sight; one tap returns to the list."
        ], changed: [
            "Before: every one of the 13 parts ended with its own small \"Back to the top\" word. Now: those 13 words are gone, the one floating button replaces them."
        ], fixed: []),
        Release(id: "0.39", date: "4 Dec 2026", new: [
            "A contents list at the top of How it works. Before: the guide was one long page of 13 parts and you scrolled to find a part. Now: the first thing on the page is a list of all 13 parts, numbered 1 to 13, each title in its own heading colour; a tap on a title scrolls the page to that part.",
            "Every part ends with a small \"Back to the top\" word; a tap scrolls back to the list."
        ], changed: [], fixed: []),
        Release(id: "0.38", date: "4 Dec 2026", new: [
            "How it works is new, written from the beginning. Before: 23 parts of long paragraphs and no pictures. Now: 13 short parts, each with a picture of the real screen (invented values, day and night) and a few lines of one sentence each.",
            "It starts with your keys on the iPhone (tap, favourites, page dots, the green Mac dot, Explain, Settings), then Explain, how to change a key (on the Mac, in six steps, with the picture of Set up keys), the kinds of key, keys that ask first, keys that show things, favourites, several pages at once, the iPad on its side, Hubs and the navigation picture, Settings, connecting to your Mac and the signs.",
            "Numbered circles on a picture match the numbered lines. A tap on a picture shows it bigger; there you can make it bigger or smaller and scroll.",
            "Every detail of the old guide is kept in the written specification."
        ], changed: [], fixed: []),
        Release(id: "0.37", date: "27 Nov 2026", new: [
            "Live keys and link keys lose their teal (needs the Mac at 0.28). Before: a Live key with nothing special going on (the Garmin keys, weather and sun, Training today while the session is to do) and every link key were teal. Now: a Live key wears the colour of the app it opens (Garmin keys the blue of the AMS Garmin board app, weather Weather's blue, Training today the green of AMS Triathlon Training); a link to one of your apps wears that app's colour, a link to a website the colour of its icon, and a link with no icon yet is raspberry. The signal colours do not change: green = good or done, amber = waits for you or low, red = bad, grey-blue = no fresh numbers. The Mac does all of it and draws the keys, so the iPhone and iPad need no setting.",
            "Teal is gone from the app itself. Before: the \"box\" colour (the headings and buttons for the box) and the made-up sample keys were teal. Now: they are raspberry. The app is now 0.37 (build 43); the Mac app is now 0.28 (build 38)."
        ], changed: [
            "The colour of the \"box\" part and of the sample keys: before teal; now raspberry.",
            "With an older Mac (before 0.28) the iPhone and iPad keep showing the old teal on those keys.",
            "How it works has changed lines in \"Training today\" and \"Signs in this app\" (two new lines and changed lines for teal). The app is now 0.37 (build 43)."
        ], fixed: []),
        Release(id: "0.36", date: "27 Nov 2026", new: [
            "The pages shown side by side are set apart. Before: in \"Several pages at once\" (2 pages on an iPhone, 4 on an iPad) the pages stood side by side with only their names above them, and the page you were on had its name blue and bold. Now (the standard, \"Frames\"): each page sits on a pale plate in its own colour with a thin frame of that colour, and its name is in that colour. The colours go by place: first page purple, second blue, third green, fourth red. The page you are on: its name is bold and its frame a little thicker. iPhone and iPad app 0.36 (build 42); the Mac app is now 0.27 (build 37).",
            "New choice in Settings, \"Groups\": \"Frames\" (standard), \"Plates\" (each page on a light plain plate) and \"Heading lines\" (the name in the page's colour with a line under it, no plate).",
            "Keys that ask first (needs the Mac at 0.27). Before: Quit all apps, Empty the bin and Eject all disks opened a question on the Mac; every other key acted at once. Now: a key that asks first shows a small light-grey ring in its bottom-left corner. Tap it once: it turns red and says \"Sure?\" with \"Press again\" under it, for 3 seconds. Tap again within the 3 seconds and it does its job; wait, and it goes back and nothing happens. It is the same for the favourites and for a long press or a double press whose action asks first. Quit all apps, Empty the bin, Eject all disks, Lock, the switch that lets the Mac sleep or keeps it awake and Raycast's \"Hide all apps\" ask first by themselves.",
            "App keys look like their app (needs the Mac at 0.27). Before: every key that opened an app was the same blue. Now: it takes the main colour of its app's icon, read by the Mac itself: a green icon gives a green key, a lilac icon a dark lilac key, a dark blue icon a dark blue key; the same for a key that shows an app's own picture and a Raycast key that shows its extension's icon. Light colours are made deeper, a green-blue is moved to a true green or blue, and a black-and-white icon gives a dark graphite key. A key with a colour of its own keeps it. On the Mac, Settings, Keys, \"App keys\" can be \"Whole icon\" instead of \"App colour\" (standard)."
        ], changed: [
            "The blue name that marked the page you are on is gone: the page you are on is now shown by a bold name and a thicker frame. The blue frame in the navigation picture is unchanged.",
            "With an older Mac (before 0.27) the iPhone and iPad keep the old blue app keys and show no ring and no \"Sure?\"; the page frames work with any Mac.",
            "How it works has changed lines in \"Several pages at once\", \"Settings\", \"Tapping keys\" and \"Signs in this app\" (four new lines and a changed line for the blue name). The app is now 0.36 (build 42)."
        ], fixed: []),
        Release(id: "0.35", date: "27 Nov 2026", new: [
            "Hubs, two start screens, on the iPad. Before: iPhone and iPad app 0.34 (build 40); the Mac app 0.25. Now: 0.35 (build 41); the Mac app is now 0.26 (build 36). A page group can be a Hub: on the Mac, in Set up keys, the switch \"Hub — a start screen\" in the page group's settings. Your keys now have two: \"Now\" (where Deck Mate always starts: four pages, Live, My apps, Mac apps and Do) and \"Life\" (four pages: Training & health, Money & home, Work & focus and Mac, which holds every one of your apps).",
            "iPad held on its side with \"Several pages at once\" on: a Hub shows all its pages at once (up to four). Any other page group, an app's page, shows ONE page with the biggest keys. The Favourites stay in their column on the right, with the Hub key under them. An app page with more pages: swipe sideways, or press its \"More keys\" key (last place), to get the next one.",
            "The Hub key stands under the Favourites, where the \"Pages\" button was; only when your keys have a Hub, otherwise the \"Pages\" button stays as before. On an app page it says \"Hub\" and goes to the first Hub (Now). On a Hub it says \"→ Life\" or \"→ Now\" and goes to the other Hub. Hold it for the list of all page groups, as before with the \"Pages\" button. The navigation picture still comes in with a pull from the far left edge (the thin purple line).",
            "Swipe sideways on a Hub and you are on the other Hub.",
            "Hold an app key on a Hub and you see that app's page, without bringing the app forward on the Mac. It is set on the Mac for each key, as its long-press action.",
            "Your keys were rebuilt on the Mac (a copy of the old ones is in Backups): the Hubs Now and Life, and new app pages PARAGON, Seedboard, Raycast, Alfred and Notion (WET and Daily Tracking are now one page). The pages Steward, Triathlon and Claude follow the same places: Settings in the bottom row and \"More keys\" in the last place. The old \"AMS Deck\" home key is gone, because the Hub key does its work. Removed at your wish: the old AMS Deck group (Home and its folders), OmniFocus and the Elgato tutorial page."
        ], changed: [
            "Following the Mac is unchanged: an app with its own page group comes to the front and its page shows; another app shows the start Hub (Now). A page picked by hand stays while the Mac moves between apps that have no page group of their own.",
            "The iPhone, the Stream Deck box and the Mac's keys on screen are unchanged. A Hub shows there as a normal page group, one page at a time.",
            "How it works has a new part \"Hubs: start screens\" and changed lines in \"Several pages at once\" and \"Signs in this app\" (a new line for the Hub key). The app is now 0.35 (build 41)."
        ], fixed: []),
        Release(id: "0.34", date: "26 Nov 2026", new: [
            "The favourites stay where they belong. Before: iPhone and iPad app 0.33 (build 39). Now: 0.34 (build 40). The Mac app stays 0.25. You wrote: \"WTF happened to the Favourites? They have moved position!!\" You were right.",
            "What happened. With \"Several pages at once\" on, an iPad held on its side shows 4 pages, with the 5 favourites and the \"Pages\" button in a column at the right. But a page group with only ONE page (the new groups \"Steward\" and \"Triathlon\", made on the Mac on 26 Nov) was sent to the one-page screen. There the favourites jumped to a column at the left of the keys, or to a row under them while the navigation picture shows. An iPhone held on its side did the same: normally its favourites stand in a row under the 2 pages, and with a one-page group they moved.",
            "What is there now. A page group with one page keeps the usual screen of \"Several pages at once\". Its page stands in the first place (top left) and the other places stay empty. The favourites and the \"Pages\" button stay exactly where they always are: on an iPad on its side in the column at the right, on an iPhone on its side in the row under the pages. The navigation picture is still pulled in from the left edge, as on the usual screen. The empty places are drawn as clear frames of the same size as a page, so nothing shifts."
        ], changed: [
            "Nothing else changed. With \"Several pages at once\" off, the one-page screen is as before. A page group with 2, 3 or 4 pages looks as before. How it works (\"Several pages at once\") says it now. \"Signs in this app\" has no change: no mark or colour changed its meaning. The app is now 0.34 (build 40)."
        ], fixed: [
            "A page group with one page moved the favourites and the \"Pages\" button to another place."
        ]),
        Release(id: "0.33", date: "26 Nov 2026", new: [
            "A key with today's training, and \"press for done\". Before: iPhone and iPad app 0.32 (build 38). Now: 0.33 (build 39). It works with the Mac app 0.23 (build 33). The link between the Mac and the phone is now version 11 (it was 10). Old and new work together: see the last lines of this entry.",
            "The key \"Training today\" shows today's session from AMS Triathlon Training. You place it on the Mac, in Set up keys, under \"What it does\", in the same group as the PARAGON kinds. It needs AMS Triathlon Training 2.8 or later, opened at least once that day. A session to do: the planned length in large words, for example \"45 min\", and under it \"Run · to do\" (with more to do: \"Run · to do +1\"). With no planned length: the sport and \"to do\". The key wears the green of AMS Triathlon Training (needs the Mac at 0.28; before: teal).",
            "All of today's sessions done: \"Done\", the sport under it (or \"2 sessions\"), green. Missed (nothing left to do, at least one missed): \"Missed\", grey-blue. A rest day: \"Rest\" and \"Rest day\", in the colour of AMS Triathlon Training (needs the Mac at 0.28; before: teal). No fresh facts (AMS Triathlon Training not opened today on any device Deck Mate can see, a note older than 36 hours, or from another day): \"–\" and \"Open Triathlon\", grey-blue. The key never shows yesterday's session and is never red. \"No Triathlon\": AMS Triathlon Training is not on the Mac and no phone has told Deck Mate anything. \"Update Deck Mate\": a note in a newer format than Deck Mate knows.",
            "Press for done, on the iPhone. When AMS Triathlon Training is on this iPhone and the session is today's, still to do and has a planned length, the key says \"Run · press for done\" under the length instead of \"Run · to do\". A tap logs the session as done, exactly as planned, the same as the button \"Done as planned\" in AMS Triathlon Training. AMS Triathlon Training comes to the front on the session's page, and that is your confirmation. You come back to Deck Mate yourself. A second tap is harmless.",
            "On the iPad, and whenever logging is not possible, a tap only opens the session in AMS Triathlon Training: on this device if AMS Triathlon Training is here, else on the Mac. Nothing is changed. The reason: only the iPhone can log sessions in AMS Triathlon Training. On the key \"–\" with \"Open Triathlon\", a tap opens the Today page; when you come back to Deck Mate, the key shows the session. \"Explain\" says the session's full name, for example \"Easy run, 45 min, to do. A press logs it as done in Triathlon Training.\"",
            "Where the key gets its facts. AMS Triathlon Training keeps a small \"today\" note in this device's Keychain, in a group that both apps share (this device only, never in iCloud). It holds only the sport, the session's name, the planned length, whether it is done and this week's hours. Deck Mate reads it (read only) when it connects to the Mac, when it comes to the front and once a minute, and tells the Mac over the private line (a new message \"training\"). The Mac draws the key from the newest note it has, its own file or a phone's. So the Stream Deck also shows \"Done\" after you logged on the iPhone, as long as Deck Mate on the phone was open after it.",
            "For a tap, the Mac answers with the link to open (a new message \"open\"). The phone opens a link only if it starts with \"amsworkoutsync://\", only within 3 seconds of a tap on this phone, and only if the link is in this phone's own note (or is the Today page).",
            "Old and new together: this app 0.33 needs the Mac app 0.23 for this key; with an older Mac the key does not exist. An older Deck Mate on the phone (before 0.33) still shows the key with a Mac at 0.23, but a tap there always opens the session on the Mac. The app now may read the Keychain group that it shares with AMS Triathlon Training; its own group stays first, so the Macs it remembers stay.",
            "Not tried on real devices yet: the Keychain shared between the two apps on a real iPhone, and the links really opening AMS Triathlon Training."
        ], changed: [
            "How it works has a new part \"Training today\" and \"Signs in this app\" has new lines (the green \"Done\", the grey-blue key, \"+1\" and \"press for done\"). The app is now 0.33 (build 39)."
        ], fixed: []),
        Release(id: "0.32", date: "25 Nov 2026", new: [
            "Round of three things. Before: iPhone and iPad app 0.31 (build 37). Now: 0.32 (build 38). It works with the Mac app 0.20 (build 30). The link between the Mac and the phone is now version 10 (it was 9). Old and new work together: see the last lines of this entry.",
            "An Explain button. Before: nothing on the phone said what a key does; you had to remember, or press it. Now: a small button \"Explain\" (a question mark in a thin pink ring, with its word under it) stands with Settings, Music and Private. Those keep their exact places; Explain is added on the side away from the screen's edge. On the iPad's big-keys screen it is in the thin line under the keys, on an iPhone held on its side in the narrow column beside the keys, and held upright in the top line (on an iPad at the right, before Music; on an iPhone at the left, beside the Mac dot, where there is room).",
            "Tap Explain: it turns filled pink (white on pink), every key gets a thin pink frame, and a plate says \"Explain is on. Tap a key to read what it does — nothing is pressed. Tap Explain again to leave.\" Tap a key or a favourite: nothing is pressed. The plate shows the key's words in bold, and under them \"Tap …\", \"Hold …\" (only when holding does something else) and \"Twice …\" (only when the key has a double press). Tap key after key.",
            "The plate stands at the top of the screen when the key is in the lower half, and at the bottom when the key is in the upper half, so it never covers the key. Tap Explain again and the keys act again. It also ends when Settings opens or the app leaves the screen. It never ends by itself while you look, so a tap meant for reading can never press a key. Swipes (pages, page groups, the pull from the left edge) work as before while Explain is on.",
            "The Explain button needs AMS Deck Mate 0.20 on the Mac, because the Mac sends the words. It only shows while the phone is connected to such a Mac. With an older Mac there is no Explain button.",
            "A double press. Before: a key had its usual action and a long press (hold half a second; the small white dot). Now: a key can have a double press too, set on the Mac in Set up keys under \"Double press\". Such a key shows a small white \"×2\" in its top right corner, to the left of the place of the dot. Tap it twice within a third of a second (0.33 seconds) and the double-press action runs. It works on the 15 keys and on the favourites.",
            "The price, said plainly: a key that has a double press waits a third of a second after one tap, to see whether a second tap follows. Every key without a double press acts at once, as before. A double tap on a key without a double press is two taps, one after the other, as before. A long press still works on a key that has both.",
            "The minutes left on the fan key. Before: the Cool and Full fan keys always read \"Cool 10 min\" and \"Full 10 min\". Now: the key that is on shows what is left, for example \"Cool · 8 min\", and in the last minute \"Cool · <1 min\". A key that is off still reads \"Cool 10 min\". The Mac draws the words, so this needs Mac 0.20.",
            "Old and new together: an iPhone or iPad app 0.31 with Mac 0.20 gets the double press too (the Mac does the waiting) but has no Explain button. This app 0.32 with a Mac before 0.20 shows no Explain button, because that Mac does not send the words.",
            "Not yet tried: none of this was run with a real finger on a real iPhone or iPad with the real Mac."
        ], changed: [
            "How it works has changed lines in \"Settings\" (Touch), \"The favourites row\" and \"Signs in this app\" (new lines for \"×2\", for the Explain button with its filled state and the thin pink frame, and for the words on a fan key; the dot is unchanged), and has new parts \"Double press\" and \"Explain\". The app is now 0.32 (build 38)."
        ], fixed: []),
        Release(id: "0.31", date: "25 Nov 2026", new: [
            "Round of three things for several pages at once. Before: iPhone and iPad app 0.30 (build 36). Now: 0.31 (build 37). It works with the Mac app 0.19 (build 29); with an older Mac the first two things work and the blue name does not.",
            "A switch between 1 page and 4 pages on the screen itself. Before: only in Settings, Showing, \"Several pages at once\". Now: on top of the navigation picture (the small pictures of all pages) sits a two-part switch: \"4 pages\" and \"1 page\" on an iPad, \"2 pages\" and \"1 page\" on an iPhone. The part in full purple is what shows now; a tap on the other part switches at once.",
            "The switch is there in every form of the navigation picture: pulled in from the left edge, in the plate of the \"Pages\" button, and beside the keys when one page shows. It does the same as the switch in Settings, which stays. The keys keep their size (93 points on an iPad mini with 4 pages).",
            "An iPhone on its side with 2 pages: pull the navigation picture in from the left edge. Before: with two pages side by side the iPhone had no navigation picture at all, because the keys need the whole width. Now: the same pull as on the iPad since 0.30. Slide a finger from the far left edge to the right and the picture (320 points wide) slides in over the keys, which dim.",
            "It goes away with a slide back to the left, a tap beside it, a tap on a page, or by itself after the quiet time set in Settings (the switch \"Hide the picture by itself\"). A thin purple line at the left edge, halfway up, shows where to pull; a tap on it opens the picture too. A swipe that starts at the far left edge never changes the page.",
            "The name above the page you are on is blue. Before: with several pages at once, each page had its name above its keys, and all names looked the same. Now: the name of the page you are on is blue and bold, the same blue as the frame round that page in the navigation picture. The other names stay grey. This needs Mac 0.19.",
            "Pages you placed on the Mac show in their places. In Mac 0.19, Set up keys has a box \"Several pages at once\" with four places (1 top left, 2 top right, 3 bottom left, 4 bottom right; an iPhone shows places 1 and 2). Before: the page you were on always came first and the others were shuffled by every tap. Now: a page you placed stays in its place, and going to another placed page only changes which name is blue. This needs Mac 0.19.",
            "Seen on the simulators of an iPad mini and an iPhone 17 Pro, by day and by night. Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "An iPhone on its side with 2 pages: the keys are more than twice as big. Before: the two pages shared a box made for one page, beside an empty strip at the left, so a key was only 28 points wide on an iPhone 17 Pro, and the name of the first page lay over the word \"Mac\". Now: the two pages fill the width, a key is 64 points, and the favourites stand in a row under them with the \"Pages\" button at its end, as big as a key (a tap shows the navigation picture, holding it lists the page groups).",
            "How it works has changed lines in \"Several pages at once\", and \"Signs in this app\" has a new line for the purple two-part switch, a changed line for the thin purple line and a changed line for the page names. The app is now 0.31 (build 37)."
        ], fixed: []),
        Release(id: "0.30", date: "25 Nov 2026", new: [
            "You can pull the navigation picture in from the left edge again, on the big-keys iPad screen. Before: iPhone and iPad app 0.29 (build 35), where this screen only had the purple-framed \"Pages\" button. Now: 0.30 (build 36). It works with the Mac app as it is (Mac 0.18); no Mac update is needed.",
            "Where: only on an iPad held on its side with \"Several pages at once\" on (the big-keys screen of 0.28, with 2 to 4 pages showing). The iPhone, an upright iPad and an iPad showing one page are unchanged.",
            "Open it: slide a finger from the far left edge of the screen to the right. The navigation picture (all page groups with their pages as small pictures) slides in from the left over the keys and follows your finger. Let go after a third of its width, or flick it, and it stays open; otherwise it springs back. It is 320 points wide and as tall as the screen, and the keys behind it are dimmed while it is open.",
            "Close it: slide it back to the left, tap the dimmed keys beside it, or tap a page in it (you go to that page and it closes). It also closes by itself after the quiet time, following the existing switch \"Hide the picture by itself\" and its time \"After\" (30 seconds, 1 minute or 2 minutes) in Settings, Showing.",
            "A soft buzz tells you when it snaps open or shut by your own hand. It follows the switch \"Tap buzz\".",
            "A new sign: a thin, short purple line at the left edge of the screen, halfway up. It shows where to pull, and a tap on it opens the picture too. Purple is the colour of pages: the same purple as the \"Pages\" tab, the ribbon of the page group you are in and the \"Pages\" button. The line stands in the narrow margin at the edge, so the keys keep their size exactly (93 points on an iPad mini, as before).",
            "Why: before 0.28 you could pull the picture in from the left with the purple \"Pages\" tab in the other layouts; since 0.28 the big-keys screen only had the \"Pages\" button, and that pull was missed.",
            "Not yet tried: none of this was run on a real iPad."
        ], changed: [
            "A swipe that starts at the far left edge (within 32 points of it) now pulls the navigation picture in and no longer changes the page. Swipes that start anywhere else on the keys work as before: sideways for the next or previous page, up or down for the page group.",
            "The purple-framed \"Pages\" button (sixth place under the favourites) is unchanged: a tap still opens the navigation picture as a small plate beside it, and holding it still lists the page groups. Both show the same picture.",
            "How it works has changed lines in \"The navigation picture\", \"Several pages at once\" and \"Tapping keys\" (the swipe line), and \"Signs in this app\" has a new line for the thin purple line and a changed line for the \"Pages\" button. The app is now 0.30 (build 36)."
        ], fixed: []),
        Release(id: "0.29", date: "24 Nov 2026", new: [
            "Your favourites now stand out: each one has a thin gold ring round it. Before: iPhone and iPad app 0.28 (build 34), where the favourites were round keys with nothing round them, and the small word \"Favourites\" over the column was grey. Now: 0.29 (build 35). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "The ring is a thin gold line (2 points; 1.5 points when the favourite is smaller than 70 points) that stands 3.5 points outside the key. The keys keep their size; the ring uses the room between the keys. An empty favourite place has the ring too.",
            "You see it wherever favourites show: the column and the row of the big-keys iPad screen (0.28), the favourites row under the keys, and the favourites column beside the keys, on iPad and iPhone. The word \"Favourites\" over the column is gold now, too.",
            "Gold is a colour of its own for favourites and means nothing else in the app. By day it is a deep gold, at night a lighter one.",
            "Good to know (it is not new, it is in your own keys): a favourite can do a second thing when you hold it for half a second. You set it on the Mac, in Set up keys, under \"Long press\"; the Mac draws a small dot on a key that has one.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "A round key in a gold ring is a favourite; it stays in place on every page and in every page group. Before: a round key alone was a favourite.",
            "How it works has changed lines in \"The favourites row\", \"Several pages at once\" and \"Settings\", and \"Signs in this app\" has a changed line for the round key in a gold ring. The app is now 0.29 (build 35)."
        ], fixed: []),
        Release(id: "0.28", date: "24 Nov 2026", new: [
            "A new screen layout for an iPad held on its side with \"Several pages at once\" on, made for the biggest possible keys. Before: iPhone and iPad app 0.27 (build 33). Now: 0.28 (build 34). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "Before: a large heading on top, the \"Pages\" tab or the navigation picture at the left, the 4 pages two above two, the favourites row under them, then a bottom bar with Settings, Music and Private and the Mac's app pill. On an iPad mini the keys were about 50 points and the right 40 % of the screen was empty.",
            "Now: the pages fill the screen, two above two, each with its name above it. The keys stay square and are about 93 points on an iPad mini (before about 50) and about 114 on a 13-inch iPad. Nothing is hidden.",
            "The 5 round favourites stand in one more column at the right of the pages, exactly as big as the keys, under the small word \"Favourites\": three beside the upper pages, two beside the lower pages.",
            "A new \"Pages\" button sits in the sixth place of that column, under the two lower favourites. It is a square as big as a key, not filled: a card-coloured square with a purple frame, the purple word \"Pages\" and the name of your page group under it. A tap opens the navigation picture as a small plate over the keys; tap a page there to go to it and the plate closes. Hold it for the list of page groups; the button says so itself (\"Hold: groups\").",
            "Everything else is one thin line, 30 points high, under the keys. At the left: the green dot with the word \"Mac\" beside it and the Mac's app pill. In the middle: the heading (page group · page) in small bold type. At the right: Settings, Music and Private, each a small mark with its word beside it (before: under it). The Music note keeps its thin green ring (26 points here).",
            "With only two pages showing (a page group with two pages), the two pages stand side by side and the favourites and the \"Pages\" button stand in a row under them (six places), because that gives bigger keys. With favourites switched off or none set, there is no extra column and the \"Pages\" button is a small purple-framed button in the thin line.",
            "Not yet tried: none of this was run on a real iPad."
        ], changed: [
            "In this layout there are no page dots and no big clock (no free room; the page names above the pages show where you are). The \"Pages\" tab at the left edge and the navigation picture beside the keys are not used here. The note on what the last tap did, and the battery warning, float for a moment at the top over the keys.",
            "Swipes on the keys work as before: sideways for pages, up or down for the page group.",
            "Unchanged: the iPhone (it already fills its height with one page), an iPad held upright, an iPad on its side with \"Several pages at once\" off, the Mac app and the link version.",
            "How it works has changed lines in \"Settings\", \"The navigation picture\", \"Several pages at once\", \"The favourites row\" and \"The Mac at a glance and the music button\", and \"Signs in this app\" has a new line for the purple-framed \"Pages\" square and changed lines for the dots and the round key. The app is now 0.28 (build 34)."
        ], fixed: []),
        Release(id: "0.27", date: "24 Nov 2026", new: [
            "The small Music button has a thin green ring around its note again. Before: iPhone and iPad app 0.26 (build 32), where the note stood alone, with no ring and no fill (since 0.21). Now: 0.27 (build 33), with the note inside a thin green ring. It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "The ring is a 1-point line in the Settings green at half strength. It is never filled, it looks the same by day and by night, and it looks the same whether music plays or not. It is 30 points across on an iPad and 26 on an iPhone. The note inside is a little smaller: 18 points on an iPad and 16 on an iPhone (before: 22 and 19).",
            "The word under the button is unchanged: \"Music\", or \"Playing\" while something plays. A tap still opens the music plate. The lock and the gear beside it are unchanged.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "Only the look of the Music button changed (see above). Everything else is as in 0.26.",
            "How it works has changed lines in \"Settings\" and \"The Mac at a glance and the music button\", and \"Signs in this app\" has a changed line for the music mark. The app is now 0.27 (build 33)."
        ], fixed: []),
        Release(id: "0.26", date: "20 Nov 2026", new: [
            "Two small new things on the purple \"Pages\" tab: a swipe changes the page group, and the hint is brighter at night. Before: iPhone and iPad app 0.25 (build 31). Now: 0.26 (build 32). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "Swipe up or down on the \"Pages\" tab, while the navigation picture is hidden, to go to the next or the previous page group: up = the next page group, down = the one before. It is the same as swiping up or down on the keys. It follows the same switch in Settings, Touch, \"Swipe up or down changes page group\": switched off there, it is off on the tab too. A soft buzz goes with it (switch \"Tap buzz\"). On an iPhone the group's name on the tab changes with it. Nothing else on the tab changed: a plain tap still brings the picture back, holding it still opens the list of page groups, and a swipe to the left or right on it still pulls the picture out.",
            "The hint \"Hold for groups\" is brighter at night. Before: the same purple by day and by night, which was dim on the dark iPad screen. Now: by day it stays the tab's purple; with a dark background it is a lighter purple, so it reads well.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "The \"Pages\" tab now answers a swipe up or down (see above). Everything else is as in 0.25.",
            "How it works has changed lines in \"The navigation picture\", and \"Signs in this app\" has changed lines for the \"Pages\" tab and for the hint \"Hold for groups\". The app is now 0.26 (build 32)."
        ], fixed: [
            "A swipe up or down that ended on the tall \"Pages\" tab counted as a tap and brought the picture back (0.20 to 0.25). Now only a real tap does; a swipe up or down changes the page group."
        ]),
        Release(id: "0.25", date: "20 Nov 2026", new: [
            "Two small new things on the purple \"Pages\" tab: it shows the name of your page group, and a short hint tells you about the list. Before: iPhone and iPad app 0.24 (build 30). Now: 0.25 (build 31). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "The name of your page group on the tab. Before: with the picture hidden on an iPhone held on its side, the heading line had stepped aside (0.24), so nothing said which page group you were in. Now the \"Pages\" tab also shows the group's name under the word \"Pages\", running up the tab like it, in small type and in a lighter white. A long name is shortened with \"…\". An iPad keeps its heading, so its tab shows only \"Pages\".",
            "A small hint, \"Hold for groups\", in purple under the bottom of the \"Pages\" tab. It tells you that holding the tab opens the list of page groups (new in 0.24). It shows for 8 seconds each time the tab appears (when the picture is hidden by a swipe or by itself), but only the first 3 times, and never again once you have used the list (held the tab and picked a page group).",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "The \"Pages\" tab on an iPhone held on its side now carries the page group's name (see above). Everything else is as in 0.24.",
            "How it works has changed lines in \"The navigation picture\", and \"Signs in this app\" has a changed line for the \"Pages\" tab and a new line for the hint \"Hold for groups\". The app is now 0.25 (build 31)."
        ], fixed: [
            "Nothing was broken in this round."
        ]),
        Release(id: "0.24", date: "20 Nov 2026", new: [
            "Three new things: bigger keys on the iPhone when the picture is hidden, a quick page group list on the \"Pages\" tab, and a soft tap feel. Before: iPhone and iPad app 0.23 (build 29). Now: 0.24 (build 30). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "Bigger keys on an iPhone held on its side, with the picture hidden. Before: the heading line over the keys (page group · page, for example \"Default · Page 1\", with the coloured link dot) took room, and the keys were 96 points tall. Now the heading steps aside and the keys are 106 points tall. The link dot moves to the top of the narrow column beside the keys (with the Mac's app, lock, music and Settings) and a tap on it still says in words what its colour means. The page dots under the keys still show which page you are on, and the page group's name shows again when the picture comes back. An iPad is unchanged: the heading stays.",
            "Hold the \"Pages\" tab for about half a second and a small list of your page groups opens. Tap one to jump straight to its first page, without opening the picture. The group you are in says \"(here)\" after its name. A plain tap on the tab still brings the picture back.",
            "A soft tap feel, a light buzz, when the picture snaps away or comes back by your own swipe, pull or tap on the tab. It follows the switch \"Tap buzz\" in Settings, Touch. No buzz when the picture hides by itself.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "On an iPhone held on its side with the picture hidden, the heading and the link dot moved (see above). Everything else is as in 0.23.",
            "How it works has changed lines in \"The navigation picture\" and \"Signs in this app\" (the link dot and the \"Pages\" tab). The app is now 0.24 (build 30)."
        ], fixed: [
            "Nothing was broken in this round."
        ]),
        Release(id: "0.23", date: "20 Nov 2026", new: [
            "Two new things: the \"Pages\" tab nudges when the picture hides by itself, and you can pick how long the quiet time is. Before: iPhone and iPad app 0.22 (build 28). Now: 0.23 (build 29). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "The tab shows where the picture went. When the navigation picture hides by itself, the purple \"Pages\" tab nudges twice: it moves a little to the right and back, two times, and its purple turns lighter for a moment. It takes about a second and a half in all. No glow, no sound. When you swipe the picture away yourself, the tab does not nudge.",
            "You pick the quiet time. In Settings, Showing, under the switch, a new choice \"After\": 30 seconds, 1 minute or 2 minutes. 1 minute is the starting choice, as it was in 0.22. The choice shows only while the switch is on.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "The switch is now called \"Hide the picture by itself\". Before: \"Hide the picture after a minute\", which no longer fits now that the time can be chosen. It still starts on.",
            "Everything else is as in 0.22: any touch anywhere starts the quiet time again, and the \"Pages\" tab brings the picture back.",
            "How it works has changed lines in \"The navigation picture\" and \"Settings\", and \"Signs in this app\" has a changed line for the \"Pages\" tab. The app is now 0.23 (build 29)."
        ], fixed: [
            "Nothing was broken in this round."
        ]),
        Release(id: "0.22", date: "20 Nov 2026", new: [
            "Two new things: a bigger word on the \"Pages\" tab, and the navigation picture hides by itself after a quiet minute. Before: iPhone and iPad app 0.21 (build 27). Now: 0.22 (build 28). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "The navigation picture hides by itself. When the device is on its side and nothing on the screen has been touched for one minute, the picture slides away by itself, with the same spring as a swipe. The favourites move into the column and the keys grow, exactly as when you swipe it away. Any touch anywhere on the screen starts the minute again. Tap or pull the \"Pages\" tab to bring the picture back; it hides again after the next quiet minute.",
            "A new switch in Settings, Showing, right under \"Navigation picture\": \"Hide the picture after a minute\" (on at first). Switch it off and the picture stays until you swipe it away yourself.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "The word \"Pages\" on the purple tab is bigger and easier to read. Before: 12-point small type on a tab 22 points wide. Now: 15-point bold type on a tab 28 points wide. The keys keep their sizes, give or take a point or two.",
            "Hiding by itself turns the same \"Navigation picture\" switch off as a swipe does. So after the picture has hidden itself, that switch shows off, and the picture stays hidden after the app is closed until you bring it back.",
            "How it works has changed lines in \"The navigation picture\" and \"Settings\", and \"Signs in this app\" has a changed line for the \"Pages\" tab. The app is now 0.22 (build 28)."
        ], fixed: [
            "Nothing was broken in this round."
        ]),
        Release(id: "0.21", date: "20 Nov 2026", new: [
            "One new thing: the favourites move next to the \"Pages\" tab when the navigation picture is hidden. Before: iPhone and iPad app 0.20 (build 26). Now: 0.21 (build 27). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "When the navigation picture is hidden on a device held on its side, the favourites row moves into a column of five keys on the left, right next to the purple \"Pages\" tab, from top to bottom in the same order as the row (the first favourite at the top). The 15 keys then use three rows only and grow: on an iPad from about 179 to about 220 points, on an iPhone from about 68 to about 96 points (sample keys, favourites row on). Show the picture again and the favourites go back to the row under the keys. The change is animated: it springs together with the picture.",
            "In the column the favourites are smaller than the 15 keys: about 128 points on an iPad and about 54 on an iPhone. Five of them are as tall as three keys.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "Favourites are round now, everywhere (in the row and in the column). Before: they were rounded squares like the 15 keys. Now: a round key always means a favourite and a rounded square is one of the 15 keys. They work as before: tap, or hold for the long press.",
            "The \"Pages\" tab is exactly as tall as the keys, its top and bottom in line with them, on the iPhone too. Before: on the iPhone it ran the whole height of the left side, from the top of the screen.",
            "The music button has no fill any more: only the green music mark, like the lock and the gear beside it. Before: a light green circle behind it.",
            "The gear (Settings) is no longer bold: it is drawn at the same size as the lock and the music mark (22 points on an iPad, 19 on an iPhone; before: 30 and 24), so all three have the same thin line.",
            "iPhone only: the tab sits about 12 points closer to the screen's left edge, and the favourites column and the keys sit right next to it. Before: the keys stood in the middle with a wide gap after the tab.",
            "How it works has changed lines in \"The favourites row\", \"The navigation picture\" and \"Settings\", and \"Signs in this app\" has a changed line for the \"Pages\" tab and a new line \"Round key: a favourite\". The app is now 0.21 (build 27)."
        ], fixed: [
            "Nothing was broken in this round."
        ]),
        Release(id: "0.20", date: "20 Nov 2026", new: [
            "One new thing: hide and show the navigation picture with a swipe. Before: iPhone and iPad app 0.19.1 (build 25). Now: 0.20 (build 26). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed.",
            "Hide it: on an iPad or iPhone held on its side, put a finger on the navigation picture (the page map on the left) and swipe to the left. The picture follows your finger and slides off to the left, and the keys grow into the room it leaves, live, as you drag. Let go and it springs away by itself. Let go early (less than a third of the way, and no quick flick) and it springs back open.",
            "Show it again: when the picture is hidden, a thin purple tab stands at the left edge, as tall as the keys, with the word \"Pages\" running up it and a small grip mark. Tap the tab, or pull it to the right: the picture follows your finger out again, the keys shrink back, and it springs into place.",
            "Bigger keys while it is hidden, where there is room: on an iPad held on its side without the favourites row, the keys grow from about 210 to about 246 points (about a sixth bigger), live as you swipe. With the favourites row on (about 178 points), and on an iPhone (about 68 points with the favourites row, 96 without), the keys are already as tall as the screen allows, so they keep their size. Before: the picture could only be hidden with the switch in Settings.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "The switch Settings, Showing, \"Navigation picture\" and the swipe are now the same thing. Before: only the switch could hide the picture. Now: the swipe turns that switch on or off, so it is remembered after the app is closed, and the switch shows the same state.",
            "Swipes on the keys still change pages, as before. Only a swipe on the picture or on the tab hides or shows it.",
            "On the iPhone, when the picture is hidden, the battery warning line and the note on what a key did move over the keys, at the top in the middle (they normally sit above the picture).",
            "How it works has changed lines in \"The navigation picture\" and \"Settings\", and \"Signs in this app\" has a new line for the \"Pages\" tab. The app is now 0.20 (build 26)."
        ], fixed: [
            "Nothing was broken in this round."
        ]),
        Release(id: "0.19.1", date: "20 Nov 2026", new: [
            "Small follow-up round, from trying 0.19 on the iPad. Before: iPhone and iPad app 0.19 (build 24). Now: 0.19.1 (build 25). The folders part needs Mac 0.17.1; everything else works with Mac 0.17.",
            "Several pages at once now fills empty spots with folders. Before: \"Notion\" (2 pages) showed just 2 small pages at the bottom of the iPad, and \"AMS Deck\" (only the page Home plus folders) showed 1 page of 15 keys. Now: when the page group has fewer top pages than the device shows (2 on an iPhone, 4 on an iPad), its folders fill the rest, in their order in Set up keys. \"AMS Deck\" shows Home, Apps, Tutorials and Raycast on the iPad: 4 pages, 60 keys instead of 15.",
            "A Back key on a folder shown this way goes to the page the folder belongs to, and that page then becomes the first page.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "Bigger keys. Before: the pages always sat side by side (2 pages) or two above and two below (4 pages), so 2 pages on an iPad had small keys and a large empty space. Now: the pages are arranged in whichever way gives the biggest keys. 2 pages on an iPad sit one above the other, and 3 pages may sit two above one. For \"Notion\" on an iPad the keys grow from about 75 points to about 110 points, about half as big again.",
            "The round Music button is no longer filled green while something plays. Before: filled green while music played, a light green ring otherwise. Now: always the light background with a green note; while something plays, the word under it says \"Playing\" instead of \"Music\".",
            "How it works has changed lines in \"Several pages at once\" and in \"Signs in this app\". The app is now 0.19.1 (build 25)."
        ], fixed: [
            "The \"Notion\" page group showed only 2 small pages at the bottom of the iPad. It now shows its folders too, and the keys are bigger."
        ]),
        Release(id: "0.19", date: "20 Nov 2026", new: [
            "Round of one new way to look at the keys, and a mark check. Before: iPhone and iPad app 0.18 (build 23). Now: 0.19 (build 24). It needs Mac 0.17 for the new part; everything else works with Mac 0.16 and 0.15.",
            "Several pages at once, for using the iPhone or iPad without the Stream Deck box. Before: one page of 15 keys. Now: a new switch in Settings, Showing, \"Several pages at once\" (off at first). With it on, the iPhone shows 2 pages side by side (10 keys across by 3 down, 30 keys) and the iPad 4 pages (two above and two below, 60 keys). Each page has its own small name above it.",
            "Which pages show: the first page is the page you are on, as before. The others follow in the page group's order and it goes round: after the last page it continues with the first, so you see as many pages as fit (2 or 4), or fewer when the page group has fewer top pages. In a folder, the folder shows first and its own top page is not repeated. A page without a name shows as \"Page 2\", \"Page 3\" and so on. Folders only fill empty spots (since 0.17.1, see below).",
            "Tapping: a tap on any key does what that key does, as if you had pressed it on its own page. A key that opens a folder or another page moves the view, so that page becomes the first one. A swipe sideways moves one page on, as before.",
            "The favourites row and the navigation picture still show when they are on. The Stream Deck box, if it is plugged in, keeps showing just the first page.",
            "Needs the Mac at 0.17. With an older Mac the switch says so, and the phone shows one page as before.",
            "New in How it works: a part \"Several pages at once\" and a part \"Signs in this app\".",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "The small lock, music and gear buttons now have a tiny word under them: \"Private\", \"Music\" and \"Settings\". Before: pictures only.",
            "The coloured link dot to the Mac now has the word \"Mac\" under it. Before: a dot alone. A tap still explains its colours.",
            "How it works is updated for these changes. The app is now 0.19 (build 24)."
        ], fixed: [
            "Mark check: three round buttons that were only pictures (lock, music, gear) now say what they are.",
            "Mark check: the link dot was a colour with no word. Now it has words."
        ]),
        Release(id: "0.18", date: "18 Nov 2026", new: [
            "Round of calm, safety and tidiness. Before: iPhone and iPad app 0.17 (build 22). Now: 0.18 (build 23). It works with Mac 0.16, and it also works with Mac 0.15.",
            "A note about a key that did not work always shows. Before: with the switch \"The note on what a key did\" off, you saw nothing, also when a key failed. Now: a small note shows anyway (above the keys on an iPad; over the top of the left panel on an iPhone held on its side). A new line under the switch says: \"A key that did not work always shows its note, also when this is off.\"",
            "The screen stays awake while you look at the keys of a sleeping Mac. Before: nothing kept it awake there. Now: a tap that shows the keys while the Mac sleeps keeps the screen awake until 2 minutes after your last touch. Then the dark screen and the normal auto-lock come back.",
            "\"Looking for your Mac…\" after a long silence. Before: when the line was lost while the screen said \"Mac asleep\" and no line came back, it kept saying \"Mac asleep\". Now: after 10 minutes without a line it says \"Looking for your Mac…\".",
            "Waiting for Allow is easier. Before: the card only waited. Now: after 30 seconds it adds \"Nothing yet? Wake your Mac and look for the window “… wants to use your keys”.\" and a full-colour button \"Ask again\".",
            "Settings sorted. Before: the Favourites row, the Music button, Mac at a glance and the navigation picture were in the Keys card. Now: they are in the Showing card. The long-press note is now in the Touch card. \"Swipe up or down changes page group\" is the new name (before: \"profile\"). The Music button's note on an iPad says: \"A small round button at the bottom left. Tap it for what is playing on the Mac (Spotify or Music), with play, next and volume.\" On an iPhone held on its side it says \"in the column beside the keys\" instead of \"at the bottom left\".",
            "The resting clock also dims the screen. Before: only the keys faded away. Now: while the resting clock shows, the screen goes to a quarter of the brightness you had (never below 5 %). A tap, the end of the clock, or leaving the app brings the brightness back. The keys are not drawn while it rests.",
            "Looking for the Mac is gentler. Before: a try every second, for ever. Now: after a failed try it waits 1, 2, 4, 8, 15 and then 30 seconds between tries. It is back to 1 second after a line that worked, when you come back to the app, with \"Ask again\", with \"Forget this Mac\", and when the Mac's offer appears again.",
            "The secret that allows your Mac is safer. Before: it was kept with the app's settings. Now: it is kept in the iPhone's or iPad's Keychain (its safe for passwords), only on this device and not copied elsewhere. It moves there by itself and you are not asked to allow again. \"Forget this Mac\" removes it.",
            "Rest sooner in the evening: Settings › Clock has a new switch \"Rest sooner in the evening\" (off at first), with From 21:30 and To 07:00 (the time may pass midnight). Inside those hours the resting clock comes after 1 minute without a touch, also when \"Resting clock\" says Never.",
            "The sample green tile is darker, as on the Mac, so white words read well. There is no amber tile on the phone.",
            "Not yet tried: none of this was run on a real iPhone or iPad."
        ], changed: [
            "Settings are sorted anew: Showing holds the Favourites row, the Music button, Mac at a glance and the navigation picture. Before: they sat in Keys.",
            "The resting clock dims the screen too, and the search for the Mac backs off (see above).",
            "The app 0.17 keeps working with Mac 0.16, and the app 0.18 works with Mac 0.15.",
            "How it works is updated for these changes. The app is now 0.18 (build 23)."
        ], fixed: [
            "A key that failed could go unseen when the switch for the note was off. Now its note always shows.",
            "A screen that kept saying \"Mac asleep\" after a lost line now says \"Looking for your Mac…\" after 10 minutes.",
            "The search for the Mac every second, for ever, is now slower step by step."
        ]),
        Release(id: "0.17", date: "18 Nov 2026", new: [
            "A dead line now shows as dead. With a Mac at 0.15, the app asks the Mac \"are you there?\" every 5 seconds. When nothing at all comes back for 12 seconds, it stops saying Connected and looks for the Mac again. Before: after a change of Wi-Fi, or when the Mac dropped off the Wi-Fi, the app could say Connected for ever while taps went nowhere. Now: within 12 seconds it says it is looking again.",
            "A sleeping Mac is not given up on. The dark \"Mac asleep\" screen stays exactly as it was.",
            "A tap while the app is looking for the Mac now says \"Looking for your Mac\". Before: the tap vanished and nothing told you why.",
            "Only changed keys travel. With a running timer, stopwatch or focus round, the picture of that one key arrives each second, instead of all fifteen keys (about 300 KB for all fifteen, each second). That saves battery and Wi-Fi. This needs AMS Deck Mate 0.15 on the Mac.",
            "Not yet tried: the new link check on a real iPhone and iPad with the real box, which is at home until January 2027."
        ], changed: [
            "The line \"Update AMS Deck Mate on your Mac\" now only comes up when the Mac was reached and did not answer two tries in a row. Before: two failed tries of any kind, for example a sleeping Mac or a Wi-Fi blip, brought it up wrongly. \"Ask again\", and coming back to the app, start the count afresh.",
            "No screen was moved or redesigned. Keys, buttons, colours and places are exactly as in 0.16.",
            "With a Mac app older than 0.15, everything works as before: the new link check and the changed-keys-only sending need AMS Deck Mate 0.15 on the Mac. Mac 0.15 also works with the app at 0.16.",
            "How it works has a new part, \"When the line goes quiet\", and new lines in \"Allowing the iPhone\" and \"When it says Looking for your Mac\". The app is now 0.17 (build 22)."
        ], fixed: [
            "Connected for ever: a line that had died could still say Connected. Now it is noticed after 12 seconds.",
            "A tap that vanished while looking for the Mac now says \"Looking for your Mac\".",
            "\"Update AMS Deck Mate on your Mac\" no longer shows up wrongly after a sleeping Mac or a Wi-Fi blip."
        ]),
        Release(id: "0.16", date: "16 Nov 2026", new: [
            "Not yet tried: the new look of the navigation picture and the new row of buttons on a real iPad and a real iPhone held on its side."
        ], changed: [
            "The navigation picture (the plate on the left with every page group and its pages as small pictures) has a new look for the page group names. Before, each page group's name was a plain small word above its pages: purple for the page group you are in, grey for the others. Now each page group sits in its own framed panel. The name is white bold words on a full-colour ribbon that stretches across both small pages: purple for the page group you are in, grey-blue for the others. The panel behind the pages is softly tinted in the same colour.",
            "The blue frame around the page that is showing is unchanged. So are the small pictures, the names under them, the scrolling and the tap that goes to a page.",
            "On an iPhone held on its side, the buttons moved. Before, the pill with the app in front on the Mac, Settings (the gear), Music and the lock sat in the left panel, under the navigation picture, which cut the picture short. Now these four sit in one narrow column to the right of the keys, in the empty strip by the screen's edge. At the top, in line with the top keys, is the pill with the app in front on the Mac, turned on its side so it reads from top to bottom. At the bottom, in line with the bottom keys, one above the other: the lock, then Music, then Settings (the gear) lowest, in the corner. The keys keep exactly their size and place. If the iPhone is turned the other way, so that the camera cut-out is on the right, the column moves to the free strip at the left edge of the screen, left of the navigation picture, so nothing hides behind the cut-out.",
            "Because the buttons and the heading left the left panel, which now holds only the navigation picture, the navigation picture on an iPhone held on its side starts at the very top and uses the whole height of the left panel. Before, it was cut short by the pill and the three buttons under it, and the heading stood above it. Now it is about 54 points taller than with the heading above it, so even more page groups show without scrolling. A low battery line or the note on what a key did, when shown, still appear above the picture.",
            "On an iPhone held on its side, the heading (the line that says where you are, for example \"AMS Deck · Home\": page group · page) moved. Before, it stood top left, in the left panel above the navigation picture, in up to two lines, with the connection dot in front of it. Now it stands in one line in the middle above the keys, with the connection dot right in front of it. It uses the free room that was already there above the keys, so the keys keep their size and place. The iPad is unchanged.",
            "An iPad and an iPhone held upright are unchanged: the iPad keeps its buttons where 0.15 had them, and upright the gear and music stay at the top right.",
            "How it works is updated for the new names on the navigation picture and the new places of the app pill, lock, music and gear (a narrow column to the right of the keys) and the new place of the heading (one line above the keys) on an iPhone on its side. The Mac app is unchanged at 0.9.1."
        ], fixed: []),
        Release(id: "0.15", date: "16 Nov 2026", new: [], changed: [
            "The pill with the app in front on the Mac (Mac at a glance) is green now. Before, the words were blue on a light blue pill. Now the words and the pill are the same green as the settings gear.",
            "The connection dot at the top left is the same green as the settings gear when connected. Before, it had its own, brighter green. Amber (looking or waiting) and red (the Mac said no) are unchanged.",
            "The small lock for the private line is the same green as the gear and a little larger. Before, it was a very small lock right beside the connection dot at the top left. With the iPad or iPhone held on its side it moves to the bottom left, in the line with settings and music (gear, music, lock). A tap on it shows a small card: \"Private line: nobody else on the Wi-Fi can read your keys or press them.\" Held upright it stays beside the dot (there the gear and music are top right), only larger and in the new green. A tap on the dot still shows the connection card with the same sentence.",
            "Nothing else moved on the key screen. The Mac app is unchanged at 0.9."
        ], fixed: []),
        Release(id: "0.14", date: "16 Nov 2026", new: [], changed: [
            "Mac at a glance no longer shows the Mac's battery. Before (0.13), there were two small pills at the bottom middle: a green one with a battery drawing and the Mac's battery, for example \"95 %\", and a blue one with the app in front on the Mac. Now there is only the blue pill with the app in front, for example \"Claude\".",
            "Nothing else moved: the navigation picture, the music and settings buttons and the heading are exactly as in 0.13. The switch \"Mac at a glance\" in Settings, Showing, works as before. The low battery warning for the iPhone or iPad itself stays.",
            "How it works is updated for the one blue pill. The Mac app is unchanged at 0.9."
        ], fixed: []),
        Release(id: "0.13", date: "16 Nov 2026", new: [
            "Mac at a glance now shows as two small pills at the bottom middle of the screen. A green pill has a small battery drawing and the Mac's battery, for example \"95 %\" or \"95 % charging\". A blue pill has the name of the app in front on the Mac, for example \"Claude\". A Mac without a battery shows only the blue app pill.",
            "Not yet tried: the new places on a real iPad and a real iPhone held on its side."
        ], changed: [
            "The navigation picture on an iPad held on its side is now as tall as the keys. Before, it started right under the top line, higher than the keys, and ran down past the page dots. Now its top edge is in line with the top row of keys and its bottom edge with the bottom row of keys. When there are more pages than fit, it scrolls as before.",
            "The music button and the settings button (the gear) moved when the iPad or iPhone is held on its side. Before, they were at the top right, beside the heading, on every device. Now both are at the bottom left: on the iPad in the bottom-left corner under the navigation picture, on the iPhone at the bottom of its left panel.",
            "Held upright, nothing changed: the music button and the gear stay at the top right.",
            "The two buttons do the same as before. The music button opens the small music plate and the gear opens Settings.",
            "On an iPhone held on its side, the connection dot now sits in the same line as the page group name at the top of the left panel. Before, the dot, the music button and the gear shared one line above the name.",
            "Mac at a glance changed its look. Before, it was one tiny grey line at the bottom middle, for example \"95 % · Claude\". Now it is two small pills, one green for the battery and one blue for the app. On an iPhone held on its side, the pills sit in the left panel, just above the two buttons.",
            "The switch \"Mac at a glance\" in Settings, Showing, works as before and turns both pills off.",
            "How it works has the new places in \"Settings\", \"The navigation picture\", \"The Mac at a glance and the music button\" and the line about the iPhone on its side. The Mac app is unchanged at 0.9."
        ], fixed: []),
        Release(id: "0.12", date: "16 Nov 2026", new: [
            "A small lock drawing beside the connection dot at the top left of the key screen, shown while this device is connected. It tells you the line to the Mac is private (scrambled, as since 0.11).",
            "The connection card (tap the dot) now also says: \"Private line: nobody else on the Wi-Fi can read your keys or press them.\"",
            "Works with the Mac app 0.9: its key \"Last copied text\" has a fourth choice, \"A list to pick from\", which shows here as a clipboard drawing with \"Copied texts\". Tap it and the list opens on the Mac, where you pick with the mouse."
        ], changed: [
            "Nothing changes in how the link to the Mac works.",
            "How it works has new lines in \"Allowing the iPhone\" and \"Recent app and Ask AI keys\". The Mac app is now 0.9 (build 12)."
        ], fixed: []),
        Release(id: "0.11", date: "16 Nov 2026", new: [
            "The link between this iPhone or iPad and the Mac is now private. Every message is scrambled from the first moment. Before, key pictures, taps and the permission code travelled readable on the Wi-Fi, so on a shared Wi-Fi (hotel, café) someone could listen in and press your keys. Now nobody can.",
            "The first time, the Mac asks and shows a 4-digit number, and this device shows the same number. Allow on the Mac only if both numbers are the same. The number comes from both sides, so nobody can sit in between.",
            "After you allow, this device proves who it is every time without sending its secret, and the Mac proves itself the same way.",
            "New short note \"Mac is back\" on the key screen when the Mac wakes from sleep. It is shown with the \"what ran\" note, so the same switch in Settings hides it. It works with a Mac at 0.7 or later.",
            "The keys \"Last copied text\" and \"Recent file\", new in Mac 0.8, show and work here too, drawn by the Mac. \"Last copied text\" shows the first words of the copied text on the key, up to 18 letters, so they are visible to anyone looking at the screen.",
            "Needs the Mac app at 0.8 or later."
        ], changed: [
            "Every iPhone and iPad has to be allowed once more, with one click on the Mac. The old permissions are removed.",
            "The app 0.11 only talks to a Mac at 0.8 or later. With an older Mac it says \"Update AMS Deck Mate on your Mac\". An older iPhone or iPad app with the new Mac sees \"said no\".",
            "How it works has new lines in \"Allowing the iPhone\", \"Dark while the Mac sleeps\" and \"Recent app and Ask AI keys\", and a new line in Settings about the note. The Mac app is now 0.8 (build 11)."
        ], fixed: []),
        Release(id: "0.10.1", date: "16 Nov 2026", new: [
            "Needs the Mac app at 0.7.1 or later. With an older Mac app a swipe still locks, as before."
        ], changed: [
            "Swiping up or down on the keys no longer locks the page group. Before (since 0.5.1), a swipe changed the page group and locked it, so it stayed even when another app came forward on the Mac, and to unlock you had to go to Settings, Keys, Page group, Automatic. Now a swipe shows the next or previous page group but you stay on Automatic, so the next time a different app comes forward on the Mac, the keys follow that app again.",
            "If a page group was locked before the swipe, the swipe also unlocks it.",
            "Picking a page group in Settings, and tapping a page in the navigation picture, still lock it. To unlock, choose \"Automatic\" in Settings (or in the Mac's menu).",
            "With \"My own keys\" nothing changes: a swipe changes your own page group and there is no lock.",
            "How it works has the new swipe rule. The Mac app is now 0.7.1."
        ], fixed: []),
        Release(id: "0.10", date: "16 Nov 2026", new: [
            "New row \"Page group\" in Settings, in the Keys card, on the iPhone and the iPad. It has chips: \"Automatic\" and one chip for each page group. Pick a page group and it is locked: the Mac stays on it until you pick \"Automatic\". A small lock drawing shows on the chip you picked.",
            "The navigation picture now also shows on an iPhone held on its side. Before, only an iPad on its side had it. Every page group and page shows as small pictures on the left, and a tap goes there.",
            "Not yet tried: the new side panel on a real iPhone held on its side."
        ], changed: [
            "An iPhone held on its side (wider than tall) now has much larger keys. Before, the top line, the note on what a key did and the page dots sat above and below the keys, so the keys were about 80 points. Now the top line (the status dot, the page group name, the music button and the settings gear), the note on what a key did and the navigation picture sit in a panel on the left, about 200 points wide on the iPhone and 230 on the iPad. The keys get the whole height on the right and are about 100 to 115 points.",
            "The lock moved to Settings, on the iPhone and the iPad. Before, you tapped the page group name at the top and chose \"Automatic\" or \"Lock one\", and a lock drawing showed beside the name. Now the name at the top is only a heading: nothing happens when you tap it and there is no lock drawing beside it. Use the row \"Page group\" in Settings, Keys.",
            "Swiping up or down on the keys, and tapping a page in the navigation picture, still lock a page group. To unlock, choose \"Automatic\" in Settings (or in the Mac's menu).",
            "With \"My own keys\", the row \"Page group\" lists only the page groups, with no \"Automatic\", as before.",
            "The note under the switch \"Navigation picture\" now says it shows on an iPad or an iPhone held on its side. An iPhone or iPad held upright shows no picture, because there is no room.",
            "The clock above the keys still does not show on an iPhone on its side.",
            "How it works has the new places for all of these. The Mac app is unchanged."
        ], fixed: []),
        Release(id: "0.9", date: "16 Nov 2026", new: [
            "New switch \"Dark while the Mac sleeps\" in Settings, under Showing (on at first). When the Mac's screen goes to sleep, or the Mac sleeps, the iPhone or iPad goes black with a small moon drawing and the words \"Mac asleep\".",
            "While it is dark, the screen is allowed to lock itself like normal. It no longer keeps itself awake.",
            "It brightens by itself when the Mac wakes. One tap shows the keys again.",
            "The new \"Recent app\" and \"Ask AI\" keys of the Mac (0.7) show and work here too. They are drawn by the Mac. \"Recent app\" shows an app you used before the one in front, and a tap brings it forward on the Mac. \"Ask AI\" opens Raycast AI Chat with the text you last copied on the Mac.",
            "Not yet tried: the dark screen on the real iPad, and \"Ask AI\" against the real Raycast."
        ], changed: [
            "Version rule: the dark screen needs the AMS Deck Mate app at 0.7 on the Mac (now 0.7, build 9). With an older Mac nothing changes.",
            "With the switch off, the app works as in 0.8.1.",
            "How it works has two new parts, \"Dark while the Mac sleeps\" and \"Recent app and Ask AI keys\", and Settings has the new line."
        ], fixed: [
            "The music plate (opened by the small music button) and the connection card (opened by the coloured dot) now have a solid background. Before, they were see-through, so the colours of the keys behind shone through and the buttons were hard to read."
        ]),
        Release(id: "0.8.1", date: "16 Nov 2026", new: [], changed: [
            "The top of the key screen is less crowded. Everything below is on the key screen of the iPhone and iPad.",
            "The heading is larger and centred. The place, for example \"OmniFocus · OF Main\", now sits in the middle at the top: bold large title size on the iPad, title size on the iPhone. A tap on it still opens the menu of page groups, and the lock still shows beside it.",
            "The connection is one small coloured dot at the top left, instead of the line \"Connected to …\". Green means connected. Amber means looking, connecting or waiting for the Mac to allow it. Red means the Mac said no. Tap the dot for a small card that says it in words, for example \"Connected to the Mac\", and what the colours mean. The big message card in the middle while there is no Mac is unchanged.",
            "Music is one small round button at the top right, beside the settings button, instead of the strip across the screen. Tap it and a small plate opens with the song and artist, play or pause, next, quieter, the volume in percent and louder. Tap outside the plate to close it. The button is filled green while something is playing. The switch in Settings is now called \"Music button\" (it was \"Music strip\"); your choice is kept.",
            "The Mac at a glance moved to the bottom. The Mac's battery and the app in front, for example \"73 % charging · Claude\", is now one very small centred line at the very bottom of the screen, under the page dots, and no longer in the top line. It has the same switch \"Mac at a glance\".",
            "The iPad's own low battery warning, \"Battery 18 % – plug in\", now sits centred under the heading.",
            "How it works has the new places for all of these. The Mac app is unchanged (0.6, build 8)."
        ], fixed: []),
        Release(id: "0.8", date: "16 Nov 2026", new: [
            "Navigation picture on the iPad. When the iPad is held on its side (wider than tall), the keys now sit on the right and, on the left, a picture shows everything you have set up: every page group, with every one of its pages and folders as a small picture of its 15 keys and the page's name under it.",
            "The page showing now has a coloured frame, and the name of its page group is highlighted. When the list is long, it scrolls.",
            "It is live. Tap a small page and the keys go there. When this iPad follows the Mac, the Mac goes there too and that page group is locked, just as if you had picked it in the top-line menu. \"Automatic\" in that menu lets it follow the app in front again.",
            "With \"My own keys\", only this iPad's own place moves, and the page group you picked is remembered.",
            "An iPad held upright and the iPhone look and work as before, because there is no room on the left.",
            "In Settings, the Keys card has a new switch \"Navigation picture\" (on at first), with the note that it shows on an iPad held on its side.",
            "The Mac draws the small pictures and sends them when your setup changes. This needs the AMS Deck Mate app at 0.6 on the Mac (now 0.6, build 8).",
            "Not yet tried: the navigation picture on the real iPad."
        ], changed: [
            "With an older Mac, the picture stays hidden and everything else works as before.",
            "How it works has a new part, \"The navigation picture\", and Settings has the new line."
        ], fixed: []),
        Release(id: "0.7", date: "16 Nov 2026", new: [
            "My own keys. In Settings there is a new card \"Keys\" at the top. \"Follow the Mac\" is as before: it shows the page group and page the Mac shows. \"My own keys\": pick a page group, and this iPhone or iPad then moves through that group on its own: pages, folders and Back, at its own place.",
            "With own keys, the Mac's keys on screen and the box stay where they are, and the Mac still does what the tapped key says. Swipe up or down, or the menu in the top line, changes your own page group, and it is remembered on the device. There is no lock and no \"Automatic\" then. If the group is gone, the default group shows. Keys pressed elsewhere do not light up here.",
            "The Mac keeps one place for each connected device while it is connected; after it connects again the device starts at the first page of its group.",
            "Long press: a key with a second action shows a small white dot in its top right corner. Hold the key for half a second and the second action runs, with a stronger buzz. A long press on a key without a second action does the usual thing. You set the second action on the Mac, in Set up keys.",
            "Favourites row: 5 keys that stay in place on every page and in every page group, shown as a row under the 15 keys. You set them on the Mac, in Set up keys. A switch \"Favourites row\" in Settings (on at first); the row only shows when at least one favourite is set.",
            "Mac at a glance: the top line shows a small battery drawing and the Mac's battery in percent with the app in front, for example \"82 % · Safari\" (\"82 % charging · Safari\" while it charges). A Mac without a battery shows only the app. A switch \"Mac at a glance\" in Settings (on at first).",
            "Music strip: above the keys, song and artist (Spotify and Apple Music), play or pause, next, quieter, the Mac's volume in percent and louder (6 points per tap). A switch \"Music strip\" in Settings (on at first).",
            "The strip says \"Nothing playing yet\" until the next change of song or pause after the Mac app has started, because the Mac hears about it from the player when something changes.",
            "Play or pause and next need the Mac's one-time Accessibility permission, the same as music keys. Volume needs none. The Mac looks at battery and volume every 5 seconds, only while such a device is connected.",
            "These new parts need the AMS Deck Mate app at 0.5 on the Mac (now 0.5, build 7).",
            "Not yet tried: long press on a real iPhone or iPad and on the real box, and play or pause from the strip."
        ], changed: [
            "With an older Mac, the app works as before. The Keys card in Settings says \"Needs AMS Deck Mate 0.5 on the Mac\", and the new parts stay hidden.",
            "With the first choice of every setting the app looks as in 0.6.1, apart from the new strips (music, Mac at a glance and favourites), which are on at first and show only when the Mac can send them.",
            "The word “profile” is now “page group” everywhere."
        ], fixed: []),
        Release(id: "0.6.1", date: "16 Nov 2026", new: [
            "A colour for each profile. In Settings, Look, under Background, every profile from your Mac is listed with its own choice: \"Same as background\" (at first) or one of the colours. When that profile shows, the background takes its colour, so you see at a glance which profile is up. It needs a Mac at 0.4 or later, because the list of profiles comes from the Mac; before a Mac is connected the list says so.",
            "Two more background colours, Rust and Slate. The colours are now Night blue, Forest, Plum, Rust and Slate, plus Always dark and Day and night.",
            "Low battery warning. In Settings, Showing, \"Warn when the battery is low\" (on at first): when the iPhone or iPad is at 20 % or less and not charging, a small amber line such as \"Battery 18 % – plug in\" shows in the top line, and also under the resting clock. It goes away when charging or above 20 %.",
            "The Mac app is unchanged at 0.4.2 and needs no update."
        ], changed: [
            "With the first choice of every setting, the app looks and works as in 0.6, apart from the battery line, which is on at first."
        ], fixed: []),
        Release(id: "0.6", date: "16 Nov 2026", new: [
            "Settings on the iPhone and iPad. Open them with the gear at the top right. Every choice applies at once and is remembered on that device; Done closes. There are four groups.",
            "Look: Background (Day and night, Always dark, Night blue, Forest, Plum; the three colours are deep, calm shades and the words turn light on them), Key shape (Rounded, Square, Pillow with very round corners), Gaps between keys (Narrow, Normal, Wide), Key size (Largest, or A bit smaller at about 85 % with more air around) and Where the keys sit (Bottom, Middle, Top).",
            "Clock: \"Clock above the keys\" (off at first) shows a large clock with the date in the free space above the keys. It only shows when there is room, for example on an iPad upright, not on an iPhone on its side.",
            "Clock: \"Resting clock\" (Never at first, or after 2, 5 or 10 minutes without a touch). The keys fade away and only a large dimmed clock with the date shows, like a desk clock. One tap anywhere brings the keys back; that tap presses no key.",
            "Touch: Tap buzz (on at first; an iPad has no buzz), Click sound (off at first; a soft click that follows the silent switch and volume) and \"Swipe up or down changes profile\" (on at first; when off, an up or down swipe does nothing, while left and right for pages always works).",
            "Showing: the \"What ran\" note (on), Page dots (on) and \"Keep the screen awake while connected\" (on; when off, the screen sleeps as usual).",
            "The Mac app is unchanged at 0.4.2 and needs no update."
        ], changed: [
            "With the first choice of every setting, the app looks and works exactly as in 0.5.2. The \"Your Mac\" part with \"Forget this Mac\" is unchanged."
        ], fixed: []),
        Release(id: "0.5.2", date: "16 Nov 2026", new: [
            "A profile you picked by hand (from the top line's menu, by a swipe up or down, or from the Mac's menu) now shows a small hand-drawn lock beside the profile name. Locked means the profile stays until you choose \"Automatic\" (tap the top line). No lock means it follows the Mac.",
            "The menu section is now titled \"Lock one\".",
            "The Mac app is now 0.4.2 (it shows the same lock on its keys on screen). The two work together in any mix of versions."
        ], changed: [
            "The word \"held\" is gone everywhere; the texts now say \"locked\".",
            "iPad only: the top line is larger. The profile name is clearly bigger (title size, bold), the \"Connected to …\" line under it is bigger too, and the settings button is larger. The iPhone top line is unchanged."
        ], fixed: []),
        Release(id: "0.5.1", date: "16 Nov 2026", new: [
            "On a newer iPad the app can open as a floating window. Make it large once with the window's green button (or drag its corner) and the iPad remembers it.",
            "The keys on the iPad are larger: they now grow as far as the screen or window allows (before they stopped at a fixed width). On its side the iPad mini shows keys about a fifth larger.",
            "Swipe up or down on the keys to change profile: up for the next one, down for the one before, round the end. The profile is then held, like picking it from the top line; choose \"Automatic\" there to let it follow the Mac again. This works on the iPhone and the iPad.",
            "The Mac app stays at 0.4.1 and needs no update."
        ], changed: [
            "Swiping left or right for pages is unchanged."
        ], fixed: [
            "In a floating window the window's three round buttons lay over the profile name in the top line. The top line now steps aside for them if the app ever is in a window."
        ]),
        Release(id: "0.5", date: "16 Nov 2026", new: [
            "Deck Mate is now also a proper iPad app, made for the iPad mini. It fills the whole screen, upright and on its side (all four ways round), instead of a phone-sized window.",
            "On the iPad the 15 keys are larger and sit low and centred. The top line, page dots, swiping for pages, the profile menu, the lit keys and the \"what ran\" note work the same as on the iPhone.",
            "On an iPad the words on screen say \"iPad\" instead of \"iPhone\".",
            "On an iPad, the tip after 20 seconds of \"Looking for your Mac…\" says: put the iPad and the Mac on the same Wi-Fi, for example both on your iPhone's hotspot (an iPad without mobile data has no hotspot of its own).",
            "The Mac asks once whether to allow the iPad, exactly like an iPhone. In the Mac's Settings it appears in the \"iPhone\" part by its name.",
            "Install it from TestFlight on the iPad, like on the iPhone. The Mac app stays at 0.4.1 and needs no update."
        ], changed: [
            "Nothing changes on the iPhone except the version number."
        ], fixed: []),
        Release(id: "0.4", date: "16 Nov 2026", new: [
            "The keys sit low on the screen, near your thumb, with the place line on top.",
            "Swipe left or right on the keys for the next or previous page. Small page dots under the keys show which page you are on (none inside a folder or with one page).",
            "Tap the top line (the profile name) for a menu: \"Automatic\", or hold one of the profiles, the same as the Mac's menu.",
            "Pressed keys light up: a key pressed on the box, on the Mac's screen or on the iPhone shows pressed here.",
            "A short note at the bottom says what ran after a tap, for example \"Opened OmniFocus\" or \"Raycast: Clipboard history\". A red note with a warning drawing says when the Mac could not do it, for example \"The app is not on this Mac\" or \"The Mac has not allowed key presses yet\".",
            "After 20 seconds of \"Looking for your Mac…\" a card explains: turn on Personal Hotspot on the iPhone and pick the iPhone in the Mac's Wi-Fi menu. It has \"Open Settings\" and a close (x) button.",
            "The new parts need the AMS Deck Mate app at 0.4 on your Mac."
        ], changed: [
            "The screen follows day and night: light grey by day, dark by night. The keys stay as drawn.",
            "The \"could not do it\" note and the hotspot hint use the app's own warning and close drawings."
        ], fixed: []),
        Release(id: "0.3", date: "16 Nov 2026", new: [
            "The first Deck Mate for the iPhone.",
            "It shows the same 15 keys as your Mac's Stream Deck box, in the same places and with the same pictures.",
            "It follows the profile and page the Mac shows, and changes when the app in front on the Mac changes.",
            "Tap a key and the Mac does it, exactly as if you had pressed it on the box.",
            "It finds your Mac by itself when both are on the same Wi-Fi: at home, in a hotel, or with the Mac on your iPhone's hotspot. Without a shared Wi-Fi it also tries to reach the Mac directly, like AirDrop, but that is not proven yet.",
            "The first time, the Mac asks to allow your iPhone. After Allow, the iPhone is remembered. If it was refused, the iPhone shows \"Ask again\".",
            "The screen stays on while the iPhone is connected.",
            "Works upright and sideways.",
            "Pictures are drawn by the Mac, so app keys show the real app icons. Keys that open an app and have no words of their own show the app's name.",
            "Settings: which Mac, \"Forget this Mac\", the version, How it works and What's new.",
            "When it says \"Looking for your Mac…\", How it works tells you what to check."
        ], changed: [], fixed: [])
    ]
}
