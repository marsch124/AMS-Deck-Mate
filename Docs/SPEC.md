# AMS Deck Mate, specification, version 0.29 (build 39), 30 Nov 2026; iPhone and iPad app 0.37 (build 43)

A Mac menu bar app that drives a Stream Deck box with 15 keys straight over its cable, without Elgato's app and without a subscription.

**Warning.** 0.1 was built while the box was away. Driving the real box is not yet tried. The first real test is planned for January 2027. The keys on screen, the rules and the setup do not need the box.

## 1. Purpose
- Give the 15-key Stream Deck (2019) and MK.2 their keys without Elgato's app.
- Mac app: menu bar only, no Dock icon. The version shows in Settings.
- Since 0.3 also an iPhone app that shows and presses the same keys (section 17).
- Since 0.6 (Mac) and 0.8 (iPad): the navigation picture on an iPad held on its side (section 29); since 0.10 also on an iPhone held on its side, with the side panel and the lock in Settings (section 34).
- Since 0.29 (Mac, build 39; iPhone and iPad stay 0.37, build 43), 30 Nov 2026: a double press on the Cool or Full fan key asks AMS Fan Menu for 1 minute, a single press stays 10 minutes; a fan key can carry its own minutes (`fan:cool:1`); the Switch key has two more choices, "Fans: Cool for 1 minute" and "Fans: Full for 1 minute" (11 in all instead of 9) (section 155).
- Since 0.27 (Mac, build 37) and 0.36 (iPhone and iPad, build 42), 27 Nov 2026: app keys wear the colour of their app's icon (section 150), keys can ask first with "press again" (section 151), and the pages of "Several pages at once" are set apart on the iPhone and iPad (section 152).
- Since 0.26 (Mac, build 36) and 0.35 (iPhone and iPad, build 41), 27 Nov 2026: Hubs, start screens (section 149): a page group can be marked as a Hub; an iPad on its side shows a Hub with all its pages and any other page group with one page; a Hub key under the Favourites goes between the Hubs.
- Since 0.34 (iPhone and iPad, build 40; Mac stays 0.25), 26 Nov 2026: a page group with one page keeps the usual screen of "Several pages at once" (section 148), so the favourites stay in their place. Link version (11) and keys-file format (3) stay.
- Since 0.25 (Mac, build 35; iPhone and iPad stay 0.33), 26 Nov 2026: a new kind of key, "Steward: to decide" (`steward`, section 147): shows how many bank rows wait in AMS Financial Steward 0.21 or later; a press opens Steward at To decide. Keys-file format stays 3.
- Since 0.24 (Mac, build 34; iPhone and iPad stay 0.33), 26 Nov 2026: a key can wear a colour of its own (`colour`, section 146), so a page group made for one app can wear that app's colours. Keys-file format stays 3.
- Since 0.23 (Mac, build 33) and 0.33 (iPhone and iPad, build 39), 26 Nov 2026: a new kind of key, "Training today" (`training`, section 145): shows today's session from AMS Triathlon Training 2.8 or later; a press logs it as done on the iPhone, else opens it in AMS Triathlon Training. Link version 11 (messages `training` and `open`). Keys-file format stays 3.
- Since 0.22 (Mac; iPhone and iPad stay 0.32, build 38): the Switch key has a ninth choice, "Fans: fan speed" (section 144): a key that shows the speed of the faster fan ("Fans 1,650", "Fans off", "Fans –") from the same now.json, with no switch mark; a press opens Fan Menu's graph. Keys-file format stays 3.
- Since 0.21 (Mac; iPhone and iPad stay 0.32, build 38): the Switch key has an eighth choice, "Fans: chip temperature" (section 143): a key that shows the chip temperature ("Chip 56°") from AMS Fan Menu 0.6's now.json, with no switch mark; a press opens Fan Menu's graph. Keys-file format stays 3.
- Since 0.20 (Mac) and 0.32 (iPhone and iPad): the fan key that is on shows the minutes left (section 140); a double press, a third action of every key, marked by a small white "×2" (section 141); words that say what a key does, shown as a plate under the Mac pointer and by the new "Explain" button on the iPhone and iPad (section 142). Link version is now 10 (was 9), keys-file format stays 3 (new optional field `twice` per key).
- Since 0.19 (Mac) and 0.31 (iPhone and iPad): Cool and Full fan keys last 10 minutes (section 137); the "Set up keys" window is taller so nothing is cut off (137); the owner places pages in four places for several pages at once (section 138); a switch between 1 page and 4 pages, the left-edge pull on an iPhone on its side and the blue name of the page you are on (section 139). Link version stays 9, keys-file format stays 3 (new optional field `places` per page group).
- Since 0.18 (Mac; iPhone and iPad stay 0.29, build 35): three new choices of the Switch key, "Fans: Automatic", "Fans: Cool" and "Fans: Full" (7 choices in all instead of 4), which ask AMS Fan Menu (0.2 or newer) for the fan speed and show which choice is on (section 135); one more drawing, a fan (`app-fan.svg`), 257 in all instead of 256. No link version change (still 9), no keys-file format change (still 3).
- Since 0.7 (Mac) and 0.9 (iPhone and iPad): the "Recent app" and "Ask AI (copied text)" keys, and the dark screen while the Mac sleeps (sections 31 to 33).
- Since 0.8 (Mac) and 0.11 (iPhone and iPad): the "Last copied text" and "Recent file" keys (section 36), "Bring back an earlier state" and the self-repairing keys file (section 37), the private link with a 4-digit check number (section 38), the "Mac is back" note and the trimmed box diary (section 39).
- Since 0.11 (Mac, round 2 of 3 of his picked ideas): six new kinds of key (Next event, Weather, Due today, Album cover, Body Battery, Desk; 29 kinds instead of 23), five of them showing a value at a glance (sections 56 to 62). iPhone and iPad stay 0.16 (build 21): the Mac draws the keys.
- Since 0.13 (Mac, second round of his picks): six new kinds of key (On the Mac, Join the meeting, Spotify playlist, Search for the copied text, Counter, Stopwatch; 40 kinds instead of 34), one new choice of the Switch key (Keep the Mac awake), two new drawings (eject, video camera; 256 in all) and a page of the new keys in the made-up sample keys (sections 71 to 78). iPhone and iPad stay 0.16 (build 21) and show the new keys without an update.
- Since 0.16 (Mac) and 0.18 (iPhone and iPad): three new kinds of key, 45 in all instead of 42 (Breathing pacer `breath` section 98, Progress bar `bar` 99, Often used `often` 100), the PARAGON choice "Now on my plan" (101), timers in whole minutes and one softer sound (102, and section 46), wrong input said at once (103), "New key from…" (104), the suggested key (105), "Save as PDF…" (106), darker amber and green (107), hours for a page group (108), evening dimming of the box (109), actions for Apple's Shortcuts app (110), the ready-made page group "My AMS apps" (111), the Keychain for the secrets of allowed phones (112), a failed save told, the key pictures in the iCloud copy and the format number 3 (113), scripts with a time limit, closing and quitting (114), Cancel is the Return key (115), small repairs (116), keys that rest and checks that pause (117), PARAGON's format check (118), and on the phone link and screen (119). Section 40 and 85 are corrected.
- Since 0.15 (Mac) and 0.17 (iPhone and iPad): safety copies that last longer (section 83), self-repair from iCloud and for a new Mac (84), unknown kinds kept and format number 2 (85), the outside door for key presses closed (86), no password copies (87), limits for strangers (88), calmer colours (89), Garmin board off, old numbers and gym numbers (90), declined events (91), the list of kinds (92), drop on a key (93), Raycast commands and links (94), box wake-up and diary (95), link version 8 (96). The guide's sentence about Elgato's app now says it should be quit (section 10).
- Since 0.14 (Mac, third and fourth round of his picks, plus two ideas): two new kinds of key (PARAGON, Focus rounds (PomoTimer); 42 kinds instead of 40), the Due today key counts PARAGON instead of OmniFocus, the Spotify playlist key shows the cover, and Quit all apps fills its "Stays open" list (sections 79 to 82; section 70 and section 59 changed). iPhone and iPad stay 0.16 (build 21) and show the new keys without an update.
- Since 0.12 (Mac, first round of his 28 picks from 50 new ideas): five new kinds of key (Garmin number, Mac at a glance, World clock, Sunrise and sunset, Free until; 34 kinds instead of 29) showing eleven more things at a glance, and a glance key can change its colour with its value (sections 63 to 68). The town on a World clock or Sunrise and sunset key can be changed by a long press like Weather (section 58). iPhone and iPad stay 0.16 (build 21) and show the new keys without an update.
- Since 0.10 (Mac, round 1 of 3 of his 25 picked ideas): six new kinds of key (Timer, Switch, Run an Apple Shortcut, List to pick from, Open app, Microphone light; 23 kinds instead of 17), the Wait step, Find a key on the keys on screen, Settings > Key use and four ready-made page groups (sections 46 to 55). 254 drawings (252 before). iPhone and iPad stay 0.16 (build 21): the Mac draws the keys.
- Since 0.9.4 (Mac): one more drawing to choose for a key, Drawer (`drawer.svg`), 252 in all instead of 251; his GridFit key now shows it instead of Autodesk Fusion's icon. Shows on the Stream Deck, on screen keys and on the iPhone and iPad with no update there (history below). iPhone and iPad stay 0.16 (build 21).
- Since 0.9.3 (Mac): a key can show a picture of its own instead of a white drawing (section 4 and history below); 10 web-app keys of "My Apps" show their app's real icon. iPhone and iPad stay 0.16 (build 21).
- Since 0.9.2 (Mac): six new drawings to choose for a key (Home, Arrow up, Arrow left, Arrow right, Window top half, Window bottom half), 251 in all instead of 245; they show on the Stream Deck, on screen keys and, drawn by the Mac, on the iPhone and iPad with no update there (section 14 history below). iPhone and iPad stay 0.16.
- Since 0.9.1 (Mac): the Raycast kind is a clear red (before, a red-orange that looked close to the amber of text keys), a little deeper so white words stay easy to read. It shows in the box, on screen keys, Set up keys, "All pages", and by itself on the iPhone and iPad (keys and navigation picture) with no update there. iPhone and iPad stay 0.15.
- Since 0.9 (Mac) and 0.12 (iPhone and iPad): the weekly copy of the keys in iCloud Drive (section 40), the list choice of "Last copied text" (section 41), and the lock mark for the private line (section 42).
- Since 0.16 (iPhone and iPad): page groups in the navigation picture sit in framed panels with a full-colour name ribbon; on an iPhone on its side the app pill, lock, music and gear form one narrow column to the right of the keys, the heading stands in one line in the middle above the keys with the connection dot in front of it, and the left panel holds only the navigation picture, which uses the whole height (section 45). The Mac app is unchanged at 0.9.1 (later 0.9.2).
- Since 0.15 (iPhone and iPad): the Mac at a glance pill, the connection dot (connected) and the private-line lock all use the same green as the settings gear; on its side the lock moves to the bottom left (section 44). The Mac app is unchanged at 0.9.
- Since 0.14 (iPhone and iPad): the Mac at a glance no longer shows the Mac's battery, only one blue pill with the app in front (sections 27 and 43). The Mac app is unchanged at 0.9.
- Since 0.13 (iPhone and iPad): the navigation picture is as tall as the keys, the music and settings buttons move to the bottom left on its side, and the Mac at a glance is two pills (section 43; the battery pill was removed in 0.14).
- Since 0.5 (Mac) and 0.7 (iPhone and iPad): long press, a favourites row, own keys on each iPhone or iPad, the Mac at a glance, a music button, and "All pages" in Set up keys (sections 24 to 28, and 5).

## 2. Menu bar
The icon opens a menu:
- "Show keys on screen" (shortcut Control-Option-D).
- "Set up keys…".
- Status lines at the top: "Page group: <name> (automatic)" or "(locked)"; "iPhone: connected – <name>" or "iPhone: none connected"; the box line.
- "Page group": "Automatic", or one page group pinned by hand. A pinned page group is locked: a small hand-drawn lock shows beside the name of the page group on the keys on screen (since 0.4.2). Without the lock the page group follows the app in front.
- "Page group for <front app>": a sub-menu of the page groups and "None – use the default". Picking one puts the front app's bundle identifier into that group's `apps` and takes it off every other page group, so the page group then shows by itself whenever that app is in front. "None" takes the app off all page groups.
- "Settings…".
- "Quit AMS Deck Mate".

## 3. Keys on screen
- A small floating window with the same 15 keys as the box (5 columns, 3 rows). A click does what pressing the box key does.
- It does not take the keyboard from the app the user works in. It stays above other windows, can be dragged anywhere and remembers its place.
- The top line shows the page group and page names and a button to set up keys.
- It works without the box.
- Three choices, made in Settings in the card "Keys on screen" (rules in `ScreenDeck.swift`: `ScreenDeckRules`, `ScreenSize`). Together they make the keys on screen a virtual deck: Control-Option-D, the keys appear under the mouse, click a key, they are gone.

**Show them** (`screenAtPointer`, default false)
- "Where I left them": the window comes back where the user last dragged it (as in 0.1).
- "At the mouse pointer": each time the window is shown (from the menu or with Control-Option-D) it is centred on the mouse pointer. The place the user drags it to is not remembered in this mode.
- Placement (`ScreenDeckRules.origin(pointer:size:area:margin:)`): `area` is the usable part of the screen the pointer is on; `margin` is 8 points. On each axis the wanted lower left corner is the pointer minus half the window size, then held between `low + margin` and `high - margin - length`. If the window is larger than that room, it is centred on the area. The answer is the lower left corner.

**Hide after a key is pressed** (`screenHidesAfterKey`, default false)
- Rule (`ScreenDeckRules.hides(after:setting:)`): the keys hide when the setting is on and the outcome of the click ran something on the Mac (`outcome.run` is not empty).
- A key that only moves around (folder, Back, next or previous page, switch page group) runs nothing, so the keys stay open.
- A "several things in a row" key hides them when at least one of its steps runs something on the Mac.
- Only clicks on the screen hide the keys. Pressing a key on the box does not.

**Keyboard on the keys on screen (0.4)**
- Right after the keys are shown (Control-Option-D or the menu) the window takes the keyboard. Keys 1 to 5 press the top row (places 0 to 4), Q W E R T the middle row (5 to 9), A S D F G the bottom row (10 to 14). These are matched by key position, so they are the same places on every keyboard layout.
- Left and right arrows, or Tab and Shift-Tab, change page (as Next page and Previous page). Escape hides the keys.
- After a key that does something on the Mac, the keyboard goes back to the app the user was in.
- 0.4.1: while the window has the keyboard, each key shows its letter (1 2 3 4 5 / Q W E R T / A S D F G, by place) in a small round mark in its top-left corner. The marks go away when the keyboard goes back to the previous app (after a key that does something on the Mac, or a click on the keys), so marks showing means typing works now. Only on the keys on screen; the box, the iPhone and Set up keys show none.

**Broken keys (0.4).** A key whose app, file or folder, Raycast extension, folder page or page group is gone shows a red corner mark on the screen (see section 20).

**Long press (0.5).** A key with a long-press action (`held`) shows a small white dot in its top right corner. A key with `held` acts when the mouse button is let go: let go before 0.5 s runs the normal action; still held after 0.5 s runs `held`. All other keys act at once on the click, as before. The favourites row (section 25) is not shown on the keys on screen. See section 24.

**Size** (`screenSize`, default normal)
- `ScreenSize`: small, normal, large. The side of one key (`keySide`) is 48, 64 or 80 points; the gap between keys (`gap`) is 6, 8 or 10 points. Normal is the size 0.1 had.
- The window changes size at once.

## 4. Key look and colours
- A flat coloured tile, a white hand-drawn icon, a short title.
- One colour per kind (`KeyKind`): app blue (until 0.26; since 0.27 an app key wears the colour of its app's icon, section 150, and blue is only the fallback), web (links) raspberry (until 0.27 teal; since 0.28 a link key takes the colour of its app or of its site's icon, section 154, and raspberry is the fallback), raycast red, shortcut purple, text amber, media green, move (folder, back, pages, page group) grey-blue, empty neutral.
- A "several things" key takes the kind of its first step that is not "nothing".
- An app key shows the app's own icon unless an icon is picked.
- Since 0.9.3 any key can show a picture: its `icon` is "picture:<name>", meaning the file `<name>.png` in the folder "Pictures" beside the keys file (`~/Library/Application Support/AMS Deck Mate/Pictures/`). `DeckKey.pictureName` (Core/Sources/DeckMateCore/Model.swift) gives the name, nil when the icon is a drawing or empty. Drawn in App/Sources/KeyArt.swift with rounded corners like an app icon (corner 23 % of its side), 36 of the key's 72 points wide when the key has a title, 46 when it has none. The tile keeps the colour of its kind (links teal). A missing file falls back to the automatic drawing (`autoIcon`). It shows on the Stream Deck, on screen keys, in Set up keys, "All pages", and on the iPhone and iPad (the Mac draws the keys). In Set up keys the Icon button says "Own picture"; picking a drawing or "Automatic" replaces the picture. There is no button yet to choose a file; pictures are put there by `Tools/deck-pages.py --icons` in AMS Apps Overview, which also copies the icon files. The weekly iCloud copy and the safety copies hold only the keys file, not the Pictures folder.
- An app key with an empty title shows the app's name (`DeckKey.shownTitle(appName:)`, see section 18). Own words always win.
- 252 hand-drawn icons (251 before 0.9.4, 245 before 0.9.2): the AMS Icon Library plus new ones drawn for this app. Since 0.9.2 six more come from the library: Home (a small house), Arrow up, Arrow left, Arrow right (an arrow down was already there) and Window top half, Window bottom half (joining Window left half, Window right half and Full window). Since 0.9.4 one more comes from the library: Drawer (a drawer front with a small handle, `drawer.svg`). Same style (one line, round ends, no fill); existing keys keep their drawings. A key's `icon` is a drawing's name; empty means the automatic one (`autoIcon`): deck-link, deck-raycast, deck-keyboard, deck-text, deck-play, deck-next, deck-previous, deck-volume-up, deck-volume-down, deck-mute, deck-folder, deck-back, deck-page-next, deck-page-previous, deck-profile, deck-multi.

## 5. Set up keys
- Left: page groups (heading "Page groups"). Add ("Add a page group"; the new one is named "New page group"), rename, delete, make default, "Use with apps" (the apps a page group belongs to).
- Middle: the 15 keys, with the pages and folders of the page group above them. Add page, delete page.
- Right: the clicked key. Title, Icon, "What it does". Cancel and Save on every edit; Escape is Cancel.
- "Clear key" empties a key. "Try it" runs the key.
- 0.5: under "What it does", a picker "Long press": Nothing, or any action type except "Folder of keys" (section 24). Under the 15 keys, a row "Favourites" of 5 places (section 25).
- 0.5: the button "All pages" at the top right of the Keys column. It shows every page group with every page and folder as a small picture of its 15 keys, with its name and the number of keys under it. A folder carries the folder mark; the page being edited has a coloured frame. A click on a page opens it for editing. "Back to the keys" or Escape goes back to the keys.
- 0.4 additions (details in section 20): drag to move or swap keys, drop on a page chip; copy and paste; Duplicate page; Duplicate page group; Undo and Redo; red marks for broken keys.

## 6. Key actions
`ActionType`: none, app, link, raycast, shortcut, text, media, folder, back, nextPage, previousPage, page group, multi, and since 0.10 timer, toggle, appleShortcut, list, running, micLight and wait, and since 0.11 nextEvent, weather, dueToday, cover, bodyBattery and desk, and since 0.12 garmin, macNow, worldClock, sunTimes and freeUntil, and since 0.13 macDo, joinMeeting, playlist, searchCopied, counter and stopwatch, and since 0.14 paragon and focus, and zero (not offered in the pickers: what a long press of a counter or stopwatch key runs) (also recent, askAI, copied, recentFile since 0.7 and 0.8). An unknown name decodes as none, and since 0.11.1 weatherTown (what a long press of a weather key runs; never offered in the pickers).

| Action | `target` | What happens |
|---|---|---|
| Open an app | bundle identifier, or full path when it starts with "/" | the app opens or comes forward |
| Open a link or a file | web address or file path | opened by the Mac. Also how a Raycast quicklink goes on a key |
| Raycast | the whole raycast:// link | see 7 |
| Keyboard shortcut | (uses `combo`) | the keys are pressed. Needs Accessibility |
| Type text | the text | typed. Needs Accessibility. Also how a snippet goes on a key |
| Music and sound | a `MediaKey` | playPause, next, previous, volumeUp, volumeDown, mute |
| Folder of keys | the page's id | opens that page; the page we came from is pushed on the trail |
| Back | none | pops the trail; with an empty trail goes to the group's first page |
| Next / previous page | none | moves between the top pages, wrapping round; clears the trail. With one page: nothing |
| Switch page group | the group's id | goes to that group's first page. Unknown id: nothing |
| Several things in a row | (uses `steps`) | steps run in order, a third of a second apart (since 0.10 a "Wait" step pushes the later steps back, section 52). Steps may nest to depth 4 |
| Recent app (0.7) | "1", "2" or "3" (1st, 2nd, 3rd) | brings that recent app forward; see 31 |
| Ask AI (copied text) (0.7) | none | opens Raycast AI Chat with the copied text; see 32 |
| Last copied text (0.8) | `copied`; "1", "2" or "3" (1st, 2nd, 3rd) | pastes that copied text; see 36 |
| Last copied text, list (0.9) | `copied`; "list" | opens a small list at the mouse pointer; see 41 |
| Recent file (0.8) | `recentFile`; "1", "2" or "3" (1st, 2nd, 3rd) | opens that file; see 36 |
| Timer (0.10) | `timer`; minutes as text, "5" | see 46 |
| Switch (on or off) (0.10) | `toggle`; "dark", "mute" or "own:<name>" | see 47 |
| Run an Apple Shortcut (0.10) | `appleShortcut`; the Shortcut's name | see 48 |
| List to pick from (0.10) | `list`; the entries are `steps` | see 49 |
| Open app (0.10) | `running`; "1" to "15" | see 50 |
| Microphone light (0.10) | `micLight` | shows only; see 51 |
| Wait (0.10), a step only | `wait`; seconds | see 52 |
| Next event (0.11) | `nextEvent`; an app's bundle id, or empty for Calendar | opens that app; see 57 |
| Weather (0.11) | `weather`; the town as typed | opens the Mac's Weather; see 58 |
| Due today (0.11; PARAGON since 0.14) | `dueToday` | opens Today in PARAGON (`amspara:///list/today`); see 59 |
| Album cover (0.11) | `cover` | play or pause; see 60 |
| Body Battery (0.11) | `bodyBattery` | opens the board in the browser; see 61 |
| Desk (0.11) | `desk`; the apps are `steps` | puts the windows back; see 62 |
| Garmin number (0.12) | `garmin`; "steps", "sleep", "pulse", "stress" or "workouts", and since 0.15 two gym numbers (section 90) | opens the board in the browser; see 64 |
| Mac at a glance (0.12) | `macNow`; "battery", "space" or "busy" | opens Battery, Storage (System Settings) or Activity Monitor; see 65 |
| World clock (0.12) | `worldClock`; the town as typed | opens the Mac's Clock; see 66 |
| Sunrise and sunset (0.12) | `sunTimes`; the town as typed | opens the Mac's Weather; see 67 |
| Free until (0.12) | `freeUntil`; an app's bundle id, or empty for Calendar | opens that app; see 68 |
| On the Mac (0.13) | `macDo`; "lock", "desktop", "quitAll", "emptyBin", "ejectAll" or "pastePlain"; `quiet` = without asking; for quitAll `steps` = the apps that stay open | see 71 |
| Join the meeting (0.13) | `joinMeeting` | opens the video link; see 72 |
| Spotify playlist (0.13) | `playlist`; the pasted link | plays it in Spotify; see 73 |
| Search for the copied text (0.13) | `searchCopied`; "google", "duckduckgo", "bing", "wikipedia" or "youtube" | opens the search; see 74 |
| Counter (0.13) | `counter`; the key's own id | counts one more; see 75 |
| Stopwatch (0.13) | `stopwatch`; the key's own id | start, pause, go on; see 76 |
| Zero (0.13), never picked | `zero`; the key's own id | what a long press of a counter or stopwatch key runs; see 75 and 76 |
| Switch, "Keep the Mac awake" (0.13) | `toggle`; "awake" | see 77 |
| PARAGON (0.14) | `paragon`; "inbox", "next", "copiedTask" or "note" | see 79 |
| Focus rounds (PomoTimer) (0.14) | `focus`; the plan rides in `steps` | opens PomoTimer and starts the template; see 80 |
| Nothing | none | nothing |

A shortcut (`KeyCombo`) holds keyCode, command, control, option, shift and keyName; it is recorded by pressing the keys. Its label is written as the Mac does: control, option, shift, command, key (for example ⌃⌥D).

## 7. Raycast
- A key holds the whole link, `raycast://extensions/<owner>/<extension>/<command>`.
- The list offers the commands of the Raycast extensions installed on this Mac (found by itself; 15 on the author's Mac, for example Notion, Spotify, CleanShot X, 1Password, Reminders) and 16 of Raycast's own (Clipboard History, AI Chat, window left and right half, Search Snippets, Search Quicklinks, Lock Screen and more).
- Since 0.4 an extension command shows the extension's own icon, read from the installed extension. Raycast's own commands keep the hand-drawn drawings.
- Since 0.4 two built-in links are corrected: AI Chat is `raycast://extensions/raycast/ai/ai-chat` and Search Quicklinks is `raycast://extensions/raycast/quicklinks/search-quicklinks`. The other built-in links could not be confirmed from the Mac; if one does not work, use "Copy Deeplink" in Raycast and paste it.
- Any Raycast link can be pasted (in Raycast: select a command, Command-K, "Copy Deeplink"). Pasted text is tidied; text that is not a Raycast link is refused.
- Script command by its file name: `raycast://script-commands/<slug>`. AI command by its name: `raycast://ai-commands/<slug>`.
- Slug: lower case, accents removed, letters and digits joined by hyphens ("Fix Spelling and Grammar" becomes fix-spelling-and-grammar).
- "Run quietly" (`quiet`) runs the command without bringing Raycast forward.
- The first time a key runs a command Raycast asks once; choose "Always open command".
- Raycast has no outside door for quicklinks and snippets: use "Open a link" and "Type text".

## 8. Page groups and the automatic change
- A page group has a name, the apps it belongs to (bundle identifiers) and pages. A page is either a top page (`parent` empty) or a folder page opened by a folder key.
- Position (`DeckPosition`): page group, page, and the trail of pages to go back through.
- `Navigator.profile(forApp:)`: the first page group that lists the app; otherwise the default page group (`fallbackProfile`: the default, or the first page group when the default is gone).
- `Navigator.follow(app, previousApp, position)`, exactly:
  1. The position is first repaired (see below). With no usable position, the start of the default page group.
  2. If "Change page group with the app in front" is off, the position stays.
  3. `wanted` = the page group of the new app; `before` = the page group of the app before it.
  4. The deck changes only when `wanted` differs from `before` and also from the page group showing now. Then it goes to the first page of `wanted`. Otherwise it stays.
- Result: a page group picked by hand stays while moving between apps that share a page group, and changes when the user goes to an app with another page group. Any other app shows the default page group.
- `repair`: a position whose page group is gone goes to the start of the default page group; a page that is gone goes to the group's first page; trail entries that no longer exist are dropped.
- `start`: the first top page of the page group asked for, else of the default page group.

## 9. Bringing over from Elgato
- At first start the app reads the keys from Elgato's app for the 15-key box: apps, links, shortcuts, typed text, music keys, folders, pages, several-things keys, and which app a page group belongs to.
- Left out: the Zoom profile, the two Final Cut profiles, and keys of kinds Deck Mate does not have (Elgato's own on-screen deck switch, plug-in keys). A folder left with nothing but its Back key is left out too, with the key that opened it (`Deck.droppingEmptyFolders`).
- Elgato's files are only read, never changed. Elgato's pictures are not taken over; every key is redrawn in the new look.
- "Bring over again" in Settings repeats it. It asks first; the current setup is kept as a safety copy.
- With nothing to bring over, the first setup (`Deck.starter`) is one page group "Default" with one empty page "Page 1".

## 10. The box
Not yet tried on the real box (see the warning at the top).
- Supported (vendor 0x0FD9): Stream Deck (2019) 0x006D; MK.2 0x0080 and 0x00A5; MK.2 Module 0x00B9 and 0x00E4. The first Stream Deck (2017, 0x0060) talks differently and is not driven yet.
- Plug in: the keys light up. Settings shows "Connected", the box's name, the serial number and a brightness slider (0 to 100, default 70).
- Elgato's own app should be quit while Deck Mate drives the box, because both apps would otherwise draw on the keys (until 0.14 the text said it must be quit because only one can hold it; that the Mac refuses a second app is not proven). Settings warns when it runs and has "Quit Elgato's app".
- On quit the box goes back to the Elgato logo.
- Long press on the box (0.5): a key with a `held` action acts when it is let go, not when it goes down: held for 0.5 s or more runs `held`, shorter runs the normal action. All other keys act on key down, as before. Not yet tried on the real box; the rule is tested in `Core` with time stamps.
- Byte layouts (from the open drivers python-elgato-streamdeck and elgato-streamdeck; code in `StreamDeckProtocol.swift`):

| What | Layout |
|---|---|
| Key picture | 72 x 72 JPEG, turned upside down (flipped both ways), cut into packets of 1024 bytes |
| Picture packet header (8 bytes) | 02, 07, key, 1 on the last packet else 0, length low, length high, packet number low, packet number high; then the data (up to 1016 bytes), zero padded |
| Key report from the box | 01 00 0F 00, then one byte per key (non-zero = down). The Mac may leave out the first byte; both are read |
| Brightness (feature, 32 bytes) | 03 08 percent (0 to 100), zero padded |
| Back to the logo (feature, 32 bytes) | 03 02, zero padded |
| Serial number | feature report 06, text from byte 2 up to the first zero byte |

## 11. Permissions
- Accessibility, asked once, for keys that press a shortcut, type text or control music and sound. Settings shows whether it is allowed and has an "Allow…" button.
- The Mac may ask for Input Monitoring when the box is first plugged in.
- New in 0.11: Calendars, full access (`NSCalendarsFullAccessUsageDescription`), asked once at the first press of a Next event key; read only. OmniFocus control (Automation, Apple events), asked once at the first press of a Due today key; counts only (not needed since 0.14: Due today counts PARAGON). Accessibility is also used by the Album cover key (play or pause) and the Desk key (window places). `NSAllowsLocalNetworking` in Info.plist lets the Body Battery key read `http://127.0.0.1:7788` (the AMS Garmin Bridge Board on this Mac).
- New in 0.14: nothing new is asked. The PARAGON keys and Due today read one small file of PARAGON (section 79) and open PARAGON through its own links; Focus rounds opens PomoTimer in the browser; the playlist cover only needs the internet. Due today no longer needs Automation for OmniFocus (asked in 0.11 to 0.13).
- New in 0.13: Join the meeting uses the same calendar access as Next event (read only). Empty the bin: Automation (Apple events) for the Finder, asked once at the first press. Spotify playlist: Automation for Spotify, asked once at the first press. Paste as plain text uses Accessibility. Lock the Mac, Show the desktop, Quit all apps, Eject all disks, Search for the copied text, Counter, Stopwatch and Keep the Mac awake ask the Mac nothing.
- New in 0.12: no new permission. The Free until key uses the same calendar access as Next event (asked once at the first press of either; "Press to allow" until then). The Garmin, Mac at a glance, World clock and Sunrise and sunset keys ask the Mac nothing.
## 12. Settings
Three tabs: Settings, How it works, What's new. The version, Quit and Done are at the bottom.
Since 0.4 the Settings tab is a list on the left with one part at a time on the right (before: one long scroll). The parts, in order: The box (box, brightness), First time with the box, Keys on screen (Show them, Hide after a key is pressed, Size), iPhone (section 17), Page groups (change page group with the app in front), Check keys, This Mac (open at login, permissions), From Elgato (bring over again), Where it is kept.
- "First time with the box": the steps for the first day with the real box (quit Elgato's app, plug the box in, allow Input Monitoring if the Mac asks), the box's answer in plain words, and a button to show the box diary (box log). Reminder: the real box is still untried (the author is away until January 2027).
- "Check keys": the button "Check all keys" lists every broken key as "Page group · Page · key: reason" (section 20).
- New in 0.16.1: in the "This Mac" card, under the "Open at login" tick box, a small grey line: "While this is on, the app also comes back by itself if it ever stops unexpectedly." (section 120). The tick box itself is unchanged; the wish is now also kept as the setting `wantsOpenAtLogin`.
- The picture used for checks (sample Settings picture) shows a made-up iPhone, never real data.
- 0.5: the Mac's Settings have no new switch. The Mac keeps one own place for each connected iPhone or iPad (in memory, for the connection) for "My own keys" (section 26). The new switches are on the iPhone and iPad (section 23).

## 13. Storage
- One file: `~/Library/Application Support/AMS Deck Mate/deck.json`. Each save first keeps the previous file as a safety copy in `Backups` beside it. Until 0.14 only the newest 20 were kept; since 0.15 see section 83.
- Since 0.8 `Store` lives in `Core/Sources/DeckMateCore/Store.swift` (before: `App/Sources/Store.swift`), so it has data tests. Copies, restore and repair of a damaged file: section 37.
- Nothing leaves the Mac.
- Decoding is tolerant: a missing or odd field gets its default, never an error. A missing `held` means no long press; a missing `favourites` means 5 empty places. A favourite whose action is a folder or Back is treated as empty (refused in Set up keys, ignored if found in the file).
- An older Mac app (before 0.5) that opens a file with `held` or `favourites` ignores them, and its next save drops them.

| Object | Fields |
|---|---|
| Deck | version (1), profiles (the page groups), defaultProfile (id of the default page group), brightness (0 to 100, default 70), autoSwitch (default true), screenAtPointer (true or false, default false), screenHidesAfterKey (true or false, default false), screenSize ("small", "normal" or "large", default "normal"), **favourites (0.5: 5 places, 0 to 4, each a key or empty; default 5 empty places)**. A missing or odd value of the screen fields means the default |
| Page group (`Profile`) | id, name, apps (bundle identifiers), pages |
| Page | id, name, parent (id of the page holding the folder key, or empty for a top page), keys (place 0 to 14 as the key; 0 top left, left to right, top to bottom) |
| Key | id, title, icon, action, **held (0.5: an Action, the long-press action; missing or "none" means no long press)** |
| Action | type, target, combo, steps (actions), quiet |
| Combo | keyCode, command, control, option, shift, keyName |

## 14. Tests
- New in 0.16.1: 195 rule tests, instead of 193. Two new, in `Core/Tests/DeckMateCoreTests/KeeperTests.swift`: "of two copies the earlier one stays" (`OneCopy.mustQuit`) and "the keeper's start order" (`Keeper.plist`). Section 120.
- New in 0.14: new data tests in `Core/Tests/DeckMateCoreTests/ParagonFocusTests.swift` for the rules of sections 79 to 82 (`ParagonKeys`, `FocusKeys`, the playlist cover, the "Stays open" start list). New check `--paragon` on the app: says what the PARAGON and focus keys would show right now and does nothing else.
- New in 0.13: new data tests in `Core/Tests/DeckMateCoreTests/MacActionsTests.swift` for the rules of sections 71 to 77 (`MacDoKeys`, `QuitKeys`, `BinKeys`, `EjectKeys`, `MeetingKeys`, `PlaylistKeys`, `SearchKeys`, `CounterKeys`, `StopwatchKeys`).
- New in 0.12: 20 new data tests, 112 in all (92 before), in `Core/Tests/DeckMateCoreTests/GlanceMoreTests.swift` for the rules of sections 63 to 68.
- New in 0.11.1: 3 new data tests, 92 in all (89 before), in `GlanceKindsTests.swift`: a weather key answers a long press with `weatherTown` (and keeps its own `held`), `actsOnHold`, and the town list `remembered` (newest first, once, at most 6) with `town(ofKey:)` and `setTown`.
- New in 0.11: 21 new data tests, 89 in all (68 before), in `Core/Tests/DeckMateCoreTests/GlanceKindsTests.swift` for the rules of sections 56 to 62 (next event and its words, weather words and answers, due count, battery level and colour, track name and cover address, desk capture and steps, the new `ActionType` cases reading back).
- New in 0.10: 16 new data tests, 68 in all (52 before): `LiveKindsTests.swift` (13: timer clock, minutes, start and stop; timer finishes once and "Done" goes away; timer key shows itself; switch steps; open apps keep their order; first free place; step timing with Wait; microphone light; pressing the new kinds runs them; key check for the new kinds; key finder; key use counts and quiet list; an old keys file still reads) and `TemplatesTests.swift` (3: every ready-made page group is well formed, the key table, a page group made from a template).
- Rule tests live in `Core` (moving around, Raycast links, box byte layouts, tolerant decoding, the keys on screen). Run: `cd Core && swift test`.
- New in 0.5 (round B): `Core` has 36 data tests (37 since 0.6, see below), 7 of them new, for the new rules: long press (`held`), favourites, own keys, and the new `PhoneLink` messages. The iPhone app's screen test now also finds the favourites row, the Mac at a glance, the music strip and the Keys card by identifier.
- New in 0.9 (data tests, seconds each): `CloudCopies.due(last:now:)` (never copied, or 7 days or more ago, is due), the copy's name ("deck <day>.json"), keeping only the newest 8; `Store.copies()` also lists the iCloud copies (`Copy.inCloud`); `CopiedTexts.choices(in:)` and `CopiedTexts.line(_:)` for the list. The iPhone app's screen test also finds `privateMark`.
- Since 0.9 the code is public on GitHub and the rule tests (49 or more) run there by themselves at every change (`.github/workflows/tests.yml`).
- New in 0.8 (data tests, seconds each): `Store` recovery (`start()` gives `.first`, `.loaded`, `.recovered` or `.lost`; a damaged file is kept as "damaged <date>.json") and `copies()` / `deck(of:)`; `Diary.trimmed` (over 1,000 lines keeps the last 500); `SecureLine` (both sides agree on the keys, a tampered message is refused, a repeated or reordered message is refused, the proof checks out and a wrong secret fails); `CopiedTexts` (the last 4, secret copies skipped, press makes it current); `RecentFiles` (the last 7 days, home folder, exclusions); `PhoneLink.wakeNote(wasAsleep:asleep:)`.
- New in 0.7: two new data tests (39 in all): the recent-apps list and "Recent app" key (`RecentApps`, `resolvingRecent`), and the Ask AI link (`RaycastLink.ask`, `fallbackText`, cut at 4,000) plus `asleep` needing version 5. The iPhone app has one more screen test, `testDarkWhileMacSleeps` (launch argument `-macAsleep`). `PhoneLink.currentVersion` is 5; message `asleep(Bool)` goes only to a side at version 5.
- New in 0.6: one new data test (37 in all) for the rule `Navigator.go`: an unknown page group or page changes nothing. The iPhone app's screen test now also finds the navigation picture by identifier.
- New in 0.4: one small data test per new rule: the new `PhoneLink` messages (round trip), the broken-key reasons, duplicate page and page group, copy and paste, moving and swapping keys between pages, undo and redo (30 steps), the keyboard places, and the "Page group for <app>" rule (an app belongs to one page group only). The iPhone app has one more screen test that finds the page group menu and page dots by identifier.
- New in 0.3: `PhoneLink` framing: round trip (encode then decode gives the same message), split (a message arriving in pieces is put together; a half message waits), broken (a length over 4 MB or text that is not a message is refused, not crashed on). And `shownTitle`: own title wins; empty title on an app key gives the app's name; empty title and no app name stays empty; other kinds are unchanged.
- The iPhone app has one screen test that finds its keys by identifier.

## 15. Build and install
1. `xcodegen generate`
2. `xcodebuild -scheme "AMS Deck Mate" -configuration Release -derivedDataPath build build`
3. Quit the app if it runs.
4. `ditto` the built app to `~/Applications`.
5. Open it.

Since 0.16.1 `Tools/install.sh` does steps 3 to 5: it stops the app politely, copies the Release build into `~/Applications`, opens it and checks that it runs under the keeper (section 120).

**0.27 (Mac, build 37) and 0.36 (iPhone and iPad, build 42; 27 Nov 2026).** App keys in the colour of their app (section 150), keys that ask first (section 151), pages set apart on the iPhone and iPad (section 152), Settings parts (section 153). Not yet proven on a real iPhone, iPad or the real box.

**0.26 (Mac, build 36) and 0.35 (iPhone and iPad, build 41; 27 Nov 2026).** Hubs, start screens (section 149). Not yet proven on a real iPhone or iPad.

**0.34 (iPhone and iPad, build 40; Mac stays 0.25; 26 Nov 2026).** A page group with one page keeps the favourites in their place (section 148). Link version (11) and keys-file format (3) unchanged. Not yet proven on a real iPhone or iPad.

**0.25 (Mac, build 35; iPhone and iPad stay 0.33; 26 Nov 2026).** The Steward: to decide key (section 147). Keys-file format (3) and link version (11) unchanged. Not yet proven: the file on a real Mac and macOS's question about data from other apps, the link really opening AMS Financial Steward at To decide, the real Stream Deck box.

**0.24 (Mac, build 34; iPhone and iPad stay 0.33; 26 Nov 2026).** A key can wear a colour of its own (section 146). Keys-file format (3) unchanged. Not yet proven: the colours on the real Stream Deck box and on the real iPhone and iPad.

**0.23 (Mac, build 33; iPhone and iPad 0.33, build 39; 26 Nov 2026).** The Training today key (section 145); link version 11. Keys-file format (3) unchanged. Not yet proven: the Keychain group shared with AMS Triathlon Training on a real iPhone, the file on a real Mac and macOS's question, the links really opening AMS Triathlon Training, the real Stream Deck box.

**0.29 (Mac, build 39, 30 Nov 2026; iPhone and iPad stay 0.37, build 43).** The double press of the Cool and Full fan keys, 1 minute (section 155). Keys-file format (3) and link version (11) unchanged. Not yet proven: with a real AMS Fan Menu 0.3.1 or newer and real fans; the Stream Deck box.

**0.22 (Mac, build 32, 25 Nov 2026; iPhone and iPad stay 0.32, build 38).** The fan speed key (section 144). Keys-file format (3) and link version (10) unchanged. Not yet proven: with a real AMS Fan Menu 0.6; the Stream Deck box.

**0.21 (Mac, build 31, 25 Nov 2026; iPhone and iPad stay 0.32, build 38).** The chip temperature key (section 143). Keys-file format (3) and link version (10) unchanged. Not yet proven: with a real AMS Fan Menu 0.6; the Stream Deck box.

**0.20 (Mac, build 30, 25 Nov 2026; iPhone and iPad 0.32, build 38).** The fan key that is on shows the minutes left (section 140); double press (141); what a key does in words, the pointer note on the Mac and the "Explain" button on the phone (142); link version 10. Keys-file format (3) unchanged. Not yet proven: the double press on the real Stream Deck box, a real finger double-tapping on a real iPhone or iPad with the real Mac, and the full 10 minutes counting down on the key.

**0.19 (Mac, build 29, 25 Nov 2026; iPhone and iPad 0.31, build 37).** Fan keys Cool and Full last 10 minutes and say so (section 137); "Set up keys" window taller, nothing cut off (137); four places for the pages shown together (section 138). Link version (9) and keys-file format (3) unchanged. Not yet proven: the Stream Deck box itself, the 10 minutes on real fans, and the pages on a real iPhone or iPad.

**0.31 (iPhone and iPad, build 37, 25 Nov 2026; Mac 0.19, build 29).** A switch between 1 page and 4 pages (2 on an iPhone) on the navigation picture; the pull from the left edge on an iPhone on its side with 2 pages; the name of the page you are on in blue (section 139). Replaces 0.30 (build 36), which added the pull on an iPad (section 136). Not yet proven on a real iPhone or iPad.

**0.18 (Mac, build 28, 24 Nov 2026; iPhone and iPad stay 0.29, build 35).** Fan keys: three new choices of the Switch key that ask AMS Fan Menu for Automatic, Cool or Full and show which is on, section 135. A fan drawing, 257 in all. Link version (9) and keys-file format (3) unchanged. Not yet proven: the Stream Deck box itself, and the keys on a real iPhone or iPad.

**0.17.1 (Mac, build 27, 20 Nov 2026; iPhone and iPad 0.19.1, build 25).** Several pages at once: folders fill empty spots and the pages are arranged for the biggest keys, section 124. Not yet proven on a real iPhone or iPad.

**0.16.1 (Mac, build 25, 18 Nov 2026; iPhone and iPad stay 0.18, build 23).** The keeper: the app comes back by itself, section 120. Not yet proven: a real restart of the Mac with the keeper.

**0.16 (Mac, build 24, 18 Nov 2026; iPhone and iPad 0.18, build 23).** Round of new keys, calm, safer saving and a deck that works by itself: sections 98 to 119. Mac: Breathing pacer (98), Progress bar (99), Often used (100), Now on my plan (101), whole-minute timers and the softer sound (102), wrong input (103), New key from… (104), the suggested key (105), Save as PDF (106), darker amber and green (107), hours (108), evening dimming (109), Shortcuts actions (110), My AMS apps (111), Keychain (112), failed save, pictures in the iCloud copy, format number 3 (113), scripts, closing, quitting (114), Cancel is Return (115), repairs (116), power saving (117), PARAGON format check (118). iPhone and iPad 0.18 (119). `Deck.currentVersion` is 3. New `ActionType` cases `breath, bar, often`; new `ParagonKeys.What.plan`. Rules in `Core/Sources/DeckMateCore`: `Pacer.swift`, `OftenKeys.swift`, `BoxEvening.swift`, `SetupLane.swift`, `SafetyLane.swift`, `KindGroups.swift`, `PhoneEvening.swift`; the app side in `SetupLaneViews.swift`, `SmartViews.swift`, `DeckIntents.swift`, `SafeAsk.swift`, `PairedKeychain.swift`. Not yet tried for real: the evening dimming of the box, the Shortcuts actions run from the Shortcuts app, the Keychain move across a future new build, and everything on the real box. The phone app 0.17 keeps working with Mac 0.16, and the phone app 0.18 with Mac 0.15.

**0.15 (Mac, build 23, 18 Nov 2026; iPhone and iPad 0.17, build 22).** Safety, calmer colours and easier keys: sections 83 to 96. Mac: safety copies (83), repair (84), unknown kinds and format number 2 (85), outside door closed (86), password copies (87), stranger limits (88), calmer colours (89), Garmin board off and gym numbers (90), declined events (91), the list of kinds (92), drop on a key (93), Raycast commands and links (94), box wake-up and diary (95). Link version 8 (96), shared by the Mac and the iPhone and iPad app 0.17. New data tests for the new rules. Not yet tried for real: the box wake-up, the Raycast commands in a real Raycast, the link check with real devices.

**0.14 (Mac, build 22, 18 Nov 2026).** Third and fourth round of his picks and two ideas: two new kinds of key (sections 79 and 80: PARAGON, Focus rounds (PomoTimer); 40 kinds before, 42 now), Due today now counts PARAGON (sections 59 and 70), the Spotify playlist key shows the cover (81) and Quit all apps fills its "Stays open" list (82). New `ActionType` cases `paragon, focus`. Rules in `Core/Sources/DeckMateCore/ParagonFocus.swift` (`ParagonKeys`, `FocusKeys`), tests in `ParagonFocusTests.swift`. New check `--paragon`. No change was needed in PARAGON or PomoTimer. iPhone and iPad stay 0.16 (build 21). Not proven yet: no key was pressed for real.

**0.13 (Mac, build 21, 18 Nov 2026).** Second round of his picks: six new kinds of key (sections 71 to 76: On the Mac, Join the meeting, Spotify playlist, Search for the copied text, Counter, Stopwatch; 34 kinds before, 40 now), a fourth choice of the Switch key (77), two new drawings (78). New `ActionType` cases `macDo, joinMeeting, playlist, searchCopied, counter, stopwatch, zero`. Rules in `Core/Sources/DeckMateCore/MacActions.swift`, tests in `MacActionsTests.swift` (26 tests). 256 drawings (254 before). The made-up sample keys got a page with the new keys. iPhone and iPad stay 0.16 (build 21). Not proven yet: no key was pressed for real.

**0.12 (Mac, build 20, 18 Nov 2026).** First round of his 28 picks from 50 new ideas: five new kinds of key (sections 63 to 68: Garmin number, Mac at a glance, World clock, Sunrise and sunset, Free until; 29 kinds before, 34 now). New `ActionType` cases `garmin, macNow, worldClock, sunTimes, freeUntil`. Rules in `Core/Sources/DeckMateCore/GlanceMore.swift`, Mac side in `App/Sources/Glances.swift`. `Glance` gained `tone`. 20 new data tests (112 in all). iPhone and iPad stay 0.16 (build 21). Not proven yet: no key was pressed on a real screen or the real box.

**0.11.1 (Mac, build 19, 18 Nov 2026).** Long press on a Weather key gives it another town (section 58). New `ActionType` case `weatherTown`. 3 new data tests, 92 in all (89 before). iPhone and iPad stay 0.16 (build 21). Not proven yet: not pressed on the real box.

**0.11 (Mac, build 18, 17 Nov 2026).** Round 2 of 3: six new kinds of key (sections 56 to 62: Next event, Weather, Due today, Album cover, Body Battery, Desk; 23 kinds before, 29 now). New `ActionType` cases `nextEvent, weather, dueToday, cover, bodyBattery, desk`. Rules in `Core/Sources/DeckMateCore/GlanceKinds.swift`, Mac side in `App/Sources/Glances.swift`. `LiveKeys` gained `glances`, `battery`, `cover`, `coverReady`. Info.plist gained `NSCalendarsFullAccessUsageDescription` and `NSAllowsLocalNetworking`. iPhone and iPad stay 0.16 (build 21). Not proven yet: none of the six was pressed on a real screen; the two one-time questions (calendar, OmniFocus) are not seen yet. Round 3: the dial key on iPhone and iPad and the resting box.

**0.10 (Mac, build 17, 17 Nov 2026).** Round 1 of 3 (his 25 picked ideas): six new kinds of key (sections 46 to 51: Timer, Switch, Run an Apple Shortcut, List to pick from, Open app, Microphone light; 17 kinds before, 23 now), the Wait step (52), Find a key (53), Settings > Key use (54) and four ready-made page groups (55). Drawings: 254 (252 before). 68 data tests (52 before). iPhone and iPad stay 0.16 (build 21). Round 2: keys that need a yes from the Mac first (next calendar event, weather, OmniFocus tasks due today, album cover, Body Battery, the "Desk" key). Round 3: the dial key on iPhone and iPad and the resting box.

**0.9.4 (Mac, build 16, 17 Nov 2026).** One more drawing to choose for a key in Set up keys: Drawer (a drawer front with a small handle; file `drawer.svg`). Before: 251 drawings. Now: 252. It comes from the shared AMS icon library, same style as the others (one line, round ends, no fill), and shows on the Stream Deck, on screen keys and on the iPhone and iPad (the Mac draws the keys), so the iPhone and iPad app stays 0.16 (build 21). In his page group "My Apps", page "Home & trips", place 9: the GridFit key now shows the white drawer drawing, the same mark AMS Apps Overview shows for AMS Snug GridFit (his choice on 17 Nov, "Use the drawer"). Before it showed Autodesk Fusion's app icon. The key still opens Autodesk Fusion, stays blue (it opens an app) and did not move; a copy of the keys file from before is in Backups. Existing keys keep their icons. No new test (no new rule); 52 data tests as before.

**0.9.3 (Mac, build 15, 17 Nov 2026).** A key can show a picture (for example an app's real icon) instead of a white drawing. Before: only keys that open an installed Mac app showed a real icon; keys that open a web address or a file could only show a white drawing. Now: icon "picture:<name>" means `<name>.png` in the Pictures folder beside the keys file; `DeckKey.pictureName`, drawn in KeyArt.swift, rounded corners (23 % of the side), 36 of 72 points wide with a title and 46 without; tile keeps its kind colour; missing file falls back to the automatic drawing. Shows on the Stream Deck, on screen keys, in Set up keys and "All pages", and on the iPhone and iPad (the Mac draws the keys), so the iPhone and iPad app stays 0.16 (build 21). Set up keys: the Icon button says "Own picture"; a drawing or "Automatic" replaces it; no button yet to choose a file (`Tools/deck-pages.py --icons` in AMS Apps Overview puts the pictures and copies the icon files). The weekly iCloud copy and safety copies hold only the keys file, not Pictures; the tool can restore them. In his page group "My Apps" (34 app keys on 5 pages): 10 web-app keys now show the app's real icon instead of a white drawing: Breathing (breath), Cold Shower (ice bath), Big 12S (book), Tracking (badge), Tri Glossary (triathlon), FermentLog (bottle), PackTrack (box), CountDown (hourglass), PomoTimer (stopwatch), TechLingo (laptop). The Timers key changes from a watch drawing to the stopwatch drawing (the mark AMS Apps Overview shows for Timers). The five "Overview" keys (place 14, bottom right, on each of the five pages) have no drawing picked any more and so show AMS Apps Overview's own app icon (before: the list drawing `control-list`); 16 keys changed their icon in all. For checks from outside: `--pages <folder>` writes every page of the setup as one picture of its 15 keys (`KeyArt.pngForCheck`, five keys of 144 across) and changes nothing; with `--data <folder>` it reads another setup. The 20 installed-app keys already showed the real icon, unchanged. No icon of their own, drawing kept: Ironman plan (triathlon), Wealth (wallet), Nutrition (food); GridFit keeps Autodesk Fusion's icon. No key moved; a copy of the keys file from before is in Backups. Drawings to pick from unchanged: 251. One new data test (`testAKeyCanNameAPictureOfItsOwn`), 52 in all (51 before).

**0.9.2 (Mac, build 14, 16 Nov 2026).** Six new drawings to choose for a key in Set up keys: Home, Arrow up, Arrow left, Arrow right, Window top half, Window bottom half. Before: no house, only an arrow down, and for windows only left, right and full; 245 drawings. Now: 251. They come from the shared AMS icon library and show on the Stream Deck, on screen keys and on the iPhone and iPad (the Mac draws the keys), so the iPhone and iPad app stays 0.16 (build 21). Nothing else changed; existing keys keep their drawings.

**0.9.1 (Mac, build 13, 16 Nov 2026).** Only the colour of Raycast keys: a clear red instead of red-orange. iPhone and iPad are 0.15 (build 20) at that time; they take the colour from the Mac. Nothing else changed.

**0.9 (Mac, build 12, 16 Nov 2026).** The weekly copy of the keys in iCloud Drive (section 40), the list choice of "Last copied text" (section 41). The iPhone and iPad app is 0.12 (build 17): the lock mark (section 42). Link version stays 7. The code is public on GitHub with the rule tests running there at every change (section 14). Not proven yet: the iCloud Drive question and copy on a real Mac over weeks; the list on a real Mac in daily use.

**0.8 (Mac, build 11, 16 Nov 2026).** The keys "Last copied text" and "Recent file" (section 36), "Bring back an earlier state…" and the self-repairing keys file (section 37), the private link `secure(promise:key:)`, link version 7 (section 38), the trimmed box diary and the "Mac is back" note (section 39). `Store` moved into `Core`. The iPhone and iPad app is 0.11 (build 16). Mac 0.8 and app 0.11 only talk to each other. Not proven yet: "Recent file" and "Last copied text" on the real Mac in daily use; the number check on a real iPhone and iPad.

**0.7.1 (Mac, build 10, 16 Nov 2026).** Understands the new link message `visit(profile:)` (link version 6): a swipe on the iPhone or iPad shows a page group without locking it (section 35). The iPhone and iPad app is 0.10.1 (build 15).

**0.7 (Mac, build 9, 16 Nov 2026).** The keys "Recent app" and "Ask AI (copied text)" (sections 31, 32), and the Mac's sleep and wake news for the iPhone and iPad (section 33). The iPhone and iPad app is 0.9 (build 13). Not proven yet: "Ask AI" against the real Raycast, the dark screen on the real iPad.

**0.6 (Mac, build 8, 16 Nov 2026).** The navigation picture (section 29). The iPhone and iPad app is 0.9 (build 13) at that time; 0.10 (build 14) is the side panel and the lock in Settings (section 34). Not proven yet: the navigation picture on the real iPad.

**0.5 (Mac, build 7, 16 Nov 2026).** The features of sections 24 to 28, and "All pages" in Set up keys. The iPhone and iPad app is 0.7 (build 10). Not proven yet: long press on the real box, long press on a real iPhone or iPad, play or pause from the strip.

**0.4.1 (Mac only, build 5, 16 Nov 2026).** Only change: the keyboard letters on the keys on screen (see section 3). The iPhone app was then at 0.4 (4); it is now 0.5.2 (7), see section 22. Mac 0.4.2 is described below.

## 16. Not in 0.4
- The first Stream Deck from 2017.
- Other box sizes (6 and 32 keys, XL, Mini, Plus, Neo, pedal).
- Elgato plug-ins.
- Driving the real box (first test planned for January 2027).
- The iPhone app on the Mac (the iPad came in 0.5), and editing keys from the iPhone (keys, favourites and long press are set up on the Mac only).

## 17. The iPhone link (0.3)
**What it is.** Deck Mate on the iPhone shows the same 15 keys as the box, in the same places and with the same pictures. It follows the page group and page the Mac shows (so it changes with the app in front). A tap on a key makes the Mac do it.

**Finding each other.**
- Two Bonjour offers over TCP, same instance name (the Mac's name): `_amsdeckmate._tcp` without peer-to-peer (the shared network — proven, also from the iOS Simulator) and `_amsdeckdirect._tcp` with peer-to-peer on (AWDL, like AirDrop). On his Mac (16 Nov 2026) the peer-to-peer listener goes ready but never registers its service, so the direct way is NOT proven; a shared Wi-Fi (or the Mac on the iPhone's hotspot) is the way that works. The iPhone browses both types with peer-to-peer on and picks the Mac it talked to last, else the first by name. A connection not ready within 6 s is dropped and the search goes on. The Mac also makes a short Bonjour browse and a one-byte UDP send to 224.0.0.251:5353 at start, so macOS asks for (or refreshes) Local Network permission — each new build gets a new executable UUID, and until that refresh the system silently keeps the offer from registering.
- The Mac listens and advertises the service. The iPhone browses for it.
- The iPhone needs the Local Network permission (Settings, Privacy & Security, Local Network). The Mac may ask once to "find devices on local networks": answer Allow.

**Messages** (`PhoneLink.Message`, in `Core`, used by both apps).
- Frame: 4 bytes, big-endian, giving the length of the JSON that follows, then the JSON. Largest message: 4 MB; anything longer is refused.
- `hello(phone, token?)`: the iPhone says its name and, if it has one, its token.
- `waiting`: the Mac is asking its user; the iPhone shows that it waits.
- `welcome(token, mac)`: allowed. The Mac sends the token to keep and its own name.
- `refused`: not allowed (the user chose Don't Allow, or the checkbox is off). The iPhone shows "Ask again".
- `keys(place, keys[index, title, PNG])`: `place` is the position (the line on top of the keys, as the Mac shows it: the group's name, plus " · " and the page's name when the page group has more than one page (e.g. "Mail · Page 2") as shown on the Mac); each key has its place 0 to 14, the title shown (see `shownTitle`) and its picture as PNG, drawn by the Mac (so app keys have the real app icon). The Mac sends `keys` first when the iPhone is allowed, then again whenever the position or the setup changes.
- `press(index)`: the iPhone tapped a key.

**Version rule (0.6).** `PhoneLink.currentVersion` is 4 (it was 3 in 0.5). The navigation picture (section 29) needs the Mac at 0.6 and the iPhone and iPad app at 0.8; its new messages go only to a side that announced version 4. With an older Mac the picture stays hidden and everything else works as before.

**Version rule (0.5).** `PhoneLink.currentVersion` was 3. The Mac's version rides in `welcome`. The new parts need the Mac at 0.5 and the iPhone and iPad app at 0.7. An iPhone or iPad at 0.7 with an older Mac (which sends no version) works as before: Settings says "Needs AMS Deck Mate 0.5 on the Mac" in the Keys card and the new parts stay hidden. A Mac at 0.5 with an older iPhone app works as before; the white dot is part of the key pictures, so it still shows.

**New messages (0.5).**
- iPhone to Mac: `own(profile:)` (use my own keys with this page group; nil means "Follow the Mac"), `hold(index:)` (the key at this place was held for 0.5 s: run its `held` action, or the normal action if it has none), `favourite(index:, long:)` (a favourite 0 to 4 was tapped; `long` true for a hold), `music(command:)` with `playPause`, `next`, `volumeUp`, `volumeDown`.
- Mac to iPhone: `favourites(keys:)` (the 5 favourites: index 0 to 4, title, PNG, with the white dot where `held` is set), `mac(MacNow)` (see section 27).
- Framing, the 4 MB limit and tolerant decoding are unchanged.

**Allowing.**
- Since 0.8 (link version 7) this whole exchange is replaced by the private link and the paired-device secret of section 38; the plain `hello` token below is the 0.3 to 0.7.1 behaviour. `PhoneLink.currentVersion` is 7 until 0.14 and 8 since 0.15 (section 96).
- First contact: `hello` with no token. The Mac asks "“<iPhone name>” wants to use your keys. Allow?" with Allow and Don't Allow. Allow gives a random token and the iPhone is remembered; Don't Allow sends `refused`.
- Tokens are random. The Mac keeps them in its preferences with the iPhone's name; the iPhone keeps the token per Mac name. A `hello` with a known token is welcomed at once, with no question.
- The iPhone's "Ask again" sends a new `hello` with no token.
- "Forget" on the Mac removes the token; "Forget this Mac" on the iPhone removes its copy.

**Pressing.** A `press(index)` goes through the same press path as a key on the box (`outcome` and navigation are the same). The "Hide after a key is pressed" rule does not apply: only clicks on the Mac screen hide the keys.

**Mac Settings, card "iPhone".**
- Checkbox "Let an iPhone use these keys" (default on). Off: no listening, connected iPhones are dropped.
- The iPhone connected right now.
- The allowed iPhones, each with "Forget" to take the permission back.

**The iPhone app.**
- Bundle id `com.schabbauer.AMSDeckMatePhone`; display name "Deck Mate"; iOS 17 and later; iPhone and iPad (since 0.5); on TestFlight. Version 0.10 (14). Source in `Phone/`; its guide is `Phone/Sources/PhoneGuide.swift`, the same shape as `App/Sources/Guide.swift`.
- Shows the 15 keys (5 columns, 3 rows) upright and sideways. Keeps the screen on while connected.
- 0.4 look and behaviour: see section 21.
- States: "Looking for your Mac…", waiting for the Mac's answer, connected (keys), refused ("Ask again").
- Settings: which Mac, "Forget this Mac", the version, How it works, What's new.

## 18. App names on keys (0.3)
- `DeckKey.shownTitle(appName:)`: the title if it is not empty; otherwise, for an app key, the app's name (as the Mac knows it from the bundle or path); otherwise empty. Other kinds are unchanged.
- Used by the box, the Mac screen and the iPhone, so the Apps folder's keys now read Mail, Safari, Calculator and so on.

## 19. The Raycast folder (the author's own setup, data)
- On Page 1 of the Default Page group, a key "Raycast" opens a folder: Back plus 14 Raycast commands from the installed extensions: Clipboard, AI Chat, Ask Perplexity, Hide apps, New reminder, Reminders, Notion note, Find in Notion, Daily plan (NotePlan), Screenshot (CleanShot area), Text from screen (CleanShot OCR), Play/Pause and Next song (Spotify), Passwords (1Password).
- Keys that need no window run quietly (`quiet`). Changed in Set up keys as usual. This is data in `deck.json`, not a feature.

## 20. Set up keys, 0.4 (Mac)
**Drag.** A key is dragged to another place of the page: it moves there, or swaps with the key already there. A key dropped on a page chip at the top moves to that page, to the same place; a key already there swaps. A folder key takes its folder (and the folder's pages) along.

**Copy and paste.** Edit menu: Command-C and Command-V, when a key is picked and no text field is being edited. The pasted key replaces the picked one (it gets a new id).

**Duplicate.** "Duplicate page" (button beside Delete page) copies the page and its folders; the copy is named "<name> copy". "Duplicate page group" (button beside Make default) copies the page group; the copy belongs to no app (`apps` is empty).

**Undo and Redo.** Command-Z and Shift-Command-Z, also two buttons in Set up keys. They go back and forward through the last 30 changes to the setup, as long as the app runs (the list is not saved). The safety copies on disk (section 13) stay as before.

**Broken keys.** A key is broken when: its app is not found (bundle identifier or path), its file or folder is gone, its Raycast extension is not installed, its folder page is gone, or its page group is gone. A broken key gets a red corner mark on the screen and in Set up keys; the picked key shows the one-line reason. Settings, "Check keys", "Check all keys" lists every broken key as "Page group · Page · key: reason".

## 21. The iPhone app, 0.4
The iPhone needs the Mac at 0.4 for the new parts (marked *).
- Layout: the 15 keys sit at the bottom of the screen, near the thumb; the heading is on top (see section 30).
- Page groups by swipe: a swipe up on the keys shows the next page group, a swipe down the one before, round the end (`PhoneLink.Status.profile(after:)`); nothing happens with one page group. Since 0.10.1 (Mac 0.7.1) the swipe does not lock: it is sent as `visit(profile:)` (link version 6) and the Mac's `AppModel.visit(_:)` clears any lock and shows that group, so the keys stay on Automatic and follow the next app that comes forward. From 0.5.1 to 0.10 a swipe locked, sent as `profile(id:)`; that is still what happens when the Mac is older than 0.7.1 (link version below 6). A swipe counts when it is longer than 60 points and at least 1.5 times as long in its own direction as in the other.
- Pages: swipe left or right on the keys for the next or previous page. Page dots under the keys show which page; no dots inside a folder or with one page.
- Page group lock (changed in 0.10, section 34): the name at the top is only a heading, with no menu and no lock drawing. The lock is the row "Page group" in Settings, Keys card: chips "Automatic" and one per page group. Before 0.10 a tap on the top line opened a menu "Automatic" / "Lock one" and the lock showed beside the name (0.5.2). *
- Pressed keys light up: a key pressed on the box, on the keys on the Mac screen or on the iPhone shows pressed on the iPhone. *
- What ran: after a tap a short note at the bottom, for example "Opened Mail" or "Raycast: Clipboard history". When the Mac could not do it the note is red with the warning drawing, for example "The app is not on this Mac" or "The Mac has not allowed key presses yet". *
- Day look: the iPhone screen follows day and night (light grey by day, dark by night); the keys stay as drawn.
- Hotspot hint: after 20 seconds of "Looking for your Mac…" a card explains: turn on Personal Hotspot on the iPhone and pick the iPhone in the Mac's Wi-Fi menu. Button "Open Settings"; the close (x) button hides the hint.
- The app uses its own warning and close drawings; the 22 hand-drawn deck drawings are also in the AMS Icon Library as app marks.

## 22. The iPad, 0.5, 0.5.1 and 0.5.2 (iPhone and iPad app, build 7, 16 Nov 2026)
The Mac app was 0.4.1 (5) through 0.5.1; it is now 0.4.2 (6). On the iPhone only the version number changes.
- Deck Mate is now also an iPad app, made for the iPad mini. It fills the whole screen, upright and on its side (all four ways round), instead of a phone-sized window.
- The 15 keys are larger and sit low and centred. The top line, page dots, swipe for pages, page group menu, lit keys and the "what ran" note work the same as on the iPhone.
- On an iPad the words on screen say "iPad" instead of "iPhone".
- Hint after 20 seconds of "Looking for your Mac…" on an iPad: put the iPad and the Mac on the same Wi-Fi, for example both on the iPhone's hotspot (an iPad without mobile data has no hotspot of its own).
- The Mac asks once whether to allow the iPad, exactly like for an iPhone; in the Mac's Settings it appears in the "iPhone" part by its name.
- Installed from TestFlight on the iPad like on the iPhone.

**0.5.1 (build 6, 16 Nov 2026), iPad only; the iPhone changes only in its number.**
- On a newer iPad the app can open as a floating window. Make it large once with the window's green button (or drag its corner) and the iPad remembers it.
- The keys are larger: they grow as far as the screen or window allows (before they stopped at a fixed width). On its side the iPad mini shows keys about a fifth larger.
- Fixed: in a floating window the window's three round buttons lay over the name of the page group in the top line. The top line now steps aside for them if the app ever is in a window.

**0.5.2 (iPhone and iPad app, build 7) and Mac 0.4.2 (build 6), both 16 Nov 2026.**
- The word "held" is gone from every text; it now says "locked".
- A page group picked by hand (the row "Page group" in Settings on the iPhone and iPad, or the Mac's menu; a swipe up or down no longer locks since 0.10.1, section 35) shows a small hand-drawn lock beside the name of the page group: on the iPhone and iPad top line and on the Mac's keys on screen. Locked: the page group stays until "Automatic" is chosen (tap the top line on the iPhone and iPad; the menu bar menu on the Mac). No lock: on the Mac the page group follows the app in front.
- Mac menu line: "Page group: <name> (locked)" or "(automatic)". iPhone and iPad menu section: "Lock one".
- iPad only: the top line is larger: the name of the page group is title size and bold, the "Connected to …" line is bigger, and the settings button is larger. The iPhone top line is unchanged. (Changed in 0.8.1, see section 30: the heading is centred, there is no "Connected to …" line any more, and the iPhone heading is title size.)
- Nothing else changes. The Mac and the iPhone and iPad app work with each other in any mix of these versions.

## 23. iPhone and iPad settings, 0.6 and 0.6.1 (iPhone and iPad app, build 9, 16 Nov 2026)
(Mac 0.5 (7) since 0.7 of the iPhone and iPad app.) The Mac app was unchanged at 0.4.2 (6) in 0.6 and 0.6.1. Settings are opened with the gear at the top right (since 0.13 at the bottom left with the iPad or iPhone on its side, section 43). Every choice applies at once and is remembered on that device only. Done closes Settings. With the first (default) choice of everything the app looks and works as in 0.5.2. Four groups, then the unchanged "Your Mac" part with "Forget this Mac".

**Look**
- Background: Day and night (default: light by day, dark by night, as before) / Always dark / Night blue / Forest / Plum / Rust / Slate (Rust and Slate since 0.6.1). The colours are deep, calm shades; the words turn light on them.
- A colour for each page group (0.6.1, under Background): every page group from the Mac is listed with its own choice, "Same as background" (default) or one of the colours. While that page group shows, the background takes its colour. It needs a Mac at 0.4 or later (the list of page groups comes from the Mac); before a Mac is connected the list says so.
- Key shape: Rounded (default, as before) / Square / Pillow (very round corners).
- Gaps between keys: Narrow / Normal (default, as before) / Wide.
- Key size: Largest (default, as before) / A bit smaller (about 85 %, more air around the keys).
- Where the keys sit: Bottom (default, as before) / Middle / Top.

**Clock**
- Clock above the keys (default off): a large clock with the date in the free space above the keys. It only shows when there is room, for example on an iPad upright; not on an iPhone on its side.
- Resting clock: Never (default) / after 2, 5 or 10 minutes without a touch. The keys fade away and only a large dimmed clock with the date shows, like a desk clock. One tap anywhere brings the keys back; that tap presses no key.

**Touch**
- Tap buzz (default on): the small buzz when a key is tapped. iPhone only; an iPad has no buzz.
- Click sound (default off): a soft click when a key is tapped. It follows the device's silent switch and volume.
- Swipe up or down changes page group (default on). Off: a swipe up or down does nothing. Left and right for pages always works.

**Showing**
- "What ran" note (default on), Page dots (default on).
- Keep the screen awake while connected (default on). Off: the screen sleeps as usual.
- Warn when the battery is low (0.6.1, default on): at 20 % or less and not charging, a small amber line "Battery 18 % – plug in" shows centred under the heading and also under the resting clock. It goes away when charging or above 20 %.

**Planned, not in 0.6:** done in 0.7, see sections 24 to 28. In 0.7 the Settings list gets a new first part "Keys" (section 26) and three new switches under "Showing": Favourites row, Mac at a glance, Music strip (called "Music button" since 0.8.1) (all default on, stored on that device). With an older Mac the new parts say "Needs AMS Deck Mate 0.5 on the Mac".

## 24. Long press (Mac 0.5, iPhone and iPad 0.7)
- Stored in `deck.json` as `held` on the key: an Action like the normal one (`type`, `target`, `combo`, `steps`, `quiet`). Missing or type "none": no long press.
- Set in Set up keys: under "What it does" a picker "Long press": Nothing, or any action type except "Folder of keys", filled in like the normal action. Cancel and Save as for every edit.
- Mark: a key with a `held` action that is not "none" shows a small white dot in its top right corner. It is drawn in the key picture, so it shows on the box, on the keys on screen and on the iPhone and iPad (also on an iPhone app older than 0.7).
- A broken `held` action (app, file or folder gone and so on, as section 20) shows the red corner, with the reason "Long press: <reason>" in Set up keys and in "Check all keys".
- Time: a press of 0.5 s or more is long (`Navigator.longPress` = 0.5).
- A long press on a key without `held` does the usual thing. Since 0.20 a key can also have a double press, `twice` (section 141); the dot of this section keeps its one meaning, hold.
- iPhone and iPad: a key with `held` sends `hold(index:)` after 0.5 s, with a stronger buzz (if Tap buzz is on); a shorter tap sends `press(index:)`. A key without `held` sends `press` at once.
- Box and Mac keys on screen: a key with `held` acts when let go (short) or after 0.5 s still held (long); all other keys act at once. The box rule is not yet tried on the real box.
- "Hide after a key is pressed" applies to the action that ran, as in section 3.

## 25. Favourites row (Mac 0.5, iPhone and iPad 0.7; gold ring since 0.29, section 134)
- **Later change.** Since 0.28 on an iPad on its side with several pages at once: a column at the right of the pages, as big as the keys (section 133).
- 5 places, 0 to 4, that stay in place on every page and in every page group. Stored in `deck.json` as `favourites` on the Deck. They belong to the whole setup, not to a page group or a page.
- Any action except a folder or Back. A favourite can also have a long press (`held`).
- Set in Set up keys: a row "Favourites" under the 15 keys. Click one and edit it like any key. Copy and Paste work on favourites; dragging does not.
- Shown only on the iPhone and iPad, as a row of 5 under the 15 keys, with the same key look. Not on the box and not on the Mac's keys on screen.
- iPhone and iPad Settings, Showing: switch "Favourites row" (default on, stored on that device). The row shows only when at least one favourite is set.
- A tap sends `favourite(index:, long: false)`, a hold `favourite(index:, long: true)`. The Mac does the action like a key press. A favourite that moves to another page or page group moves the device's own place when it has its own keys (section 26), else the Mac's place.

## 26. My own keys (Mac 0.5, iPhone and iPad 0.7)
- iPhone and iPad Settings, new card "Keys" at the top: "Follow the Mac" (default, as before) or "My own keys", then a page group is picked in the row "Page group", from the Mac's list. Stored on that device (`ownKeys` and `ownProfile` settings); each device has its own choice.
- With own keys the device sends `own(profile:)`. The Mac then keeps one own place for that device: page group, page and folder path. It is kept in memory for the connection; after reconnecting, the device starts at the first page of its group. Pages, folders, Back, next and previous page, and switch page group pressed on that device move that place only.
- The Mac's keys on screen, the box and the Mac's own place do not move. The Mac still does what the tapped key says. Keys pressed elsewhere do not light up on a device with its own keys.
- Swipe up or down, or the menu in the top line, changes the own page group (round the end, as section 21), and it is remembered on the device. With own keys there is no lock and no "Automatic" in that menu.
- If the picked page group is gone, the default page group shows.
- `own(profile: nil)` means "Follow the Mac".
- With an older Mac the card says "Needs AMS Deck Mate 0.5 on the Mac" and the app follows the Mac.

## 27. The Mac at a glance (Mac 0.5, iPhone and iPad 0.7; moved in 0.8.1)
- Message `mac(MacNow)` from the Mac with the fields `battery`, `charging`, `app`, `song`, `artist`, `playing`, `volume`. It is sent when the iPhone is allowed and again when something changes.
- The Mac looks at battery and volume every 5 seconds, only while such a device is connected.
- Since 0.8.1 until 0.12: one very small centred line at the very bottom of the screen, under the page dots (before, in the top line): a small battery drawing and "73 % charging · Claude", or "82 % · Safari" when not charging. A Mac without a battery shows only the app.
- 0.13 only (section 43): two small pills at the bottom middle, a green battery pill and a blue app pill.
- Since 0.14: one small blue pill at the bottom middle with the app in front ("Claude"). The battery pill of 0.13 was removed; the Mac's battery is no longer shown on the iPhone or iPad. Since 0.15 the pill is green (the same green as the settings gear, words and pill); before, blue words on a light blue pill.
- Settings, Showing: switch "Mac at a glance" (default on, stored on that device).

## 28. The music button and plate (Mac 0.5, iPhone and iPad 0.7; button since 0.8.1)
- Since 0.8.1 (before, a strip above the keys): one small round button at the top right of the key screen, beside the settings button (since 0.13, with the iPad or iPhone on its side, at the bottom left, section 43), shown when the switch "Music button" is on (default on, stored on that device; the stored setting is the same one that was called "Music strip") and the Mac is at 0.5. Since 0.27 its note sits inside a thin green ring that is never filled (section 132). A tap opens a small plate with: song and artist, play or pause, next, quieter, the Mac's volume in percent, louder. A tap outside the plate closes it. Since 0.8.2 the plate has a solid background (the card colour), not see-through glass.
- Spotify and Apple Music. The Mac listens for the change notices both send when the song or the play state changes, so the plate says "Nothing playing yet" until the next change of song or pause after the Mac app has started.
- Buttons send `music(command:)`: `playPause`, `next`, `volumeUp`, `volumeDown`. Play or pause and next are done as the Mac's music keys, so they need the same one-time Accessibility permission. Volume moves 6 points per tap and needs no permission.
- Not yet tried: play or pause from the plate.

## 29. The navigation picture (Mac 0.6, iPad 0.8, iPhone on its side 0.10)
- **Later change.** Since 0.28 on an iPad on its side with several pages at once: opened as a plate by the "Pages" button (section 133).
- Where: on an iPad or, since 0.10, an iPhone held on its side (wider than tall). The keys sit on the right and the navigation picture on the left, in the side panel (section 34). An iPad or iPhone held upright shows no picture, because there is no room on the left.
- What it shows: every page group, with every one of its pages and folders, each as a small picture of its 15 keys with the page's name under it. A folder shows its folder mark. The page showing now has a blue frame. Since 0.16 each page group sits in its own framed panel with its name as a ribbon (section 45); before 0.16 the name was a plain small word above the pages and was highlighted for the active group. The list scrolls when it is long.
- Pictures: drawn by the Mac, PNG, 166 x 98 px each, and sent when the setup changes (and when a device that announced version 4 connects).
- Messages (only to a side that announced version 4): Mac to iPhone `map(groups:)`; each group has id, name and pages; each page has id, name, folder (yes or no) and its PNG picture. iPhone to Mac `go(profile:page:)`.
- `Status` has a new optional field `pageID`: the page showing now. The iPad uses it to draw the coloured frame and the highlighted name.
- Tap on a small page: the iPad sends `go(profile:page:)`. The rule `Navigator.go`: an unknown page group or page changes nothing.
- Follow the Mac: the Mac goes to that page and that page group is locked, as when it is picked in the top-line menu. "Automatic" in that menu lets it follow the app in front again.
- My own keys (section 26): only the iPad's own place moves, and the picked page group is remembered on the device.
- Settings, Keys card: new switch "Navigation picture" (setting key `showMap`, default on, stored on that device), with the note (since 0.10) that it shows on an iPad or iPhone held on its side.
- Older versions: the picture needs the Mac at 0.6 and the iPad app at 0.8. With an older Mac (no `map`) the picture stays hidden and everything else works as before.
- Not proven yet: on the real iPad, and (0.10) on a real iPhone held on its side.

## 30. The key screen's top (iPhone and iPad 0.8.1)
Made after 0.7 on a real iPad, where the top was too crowded. Only the key screen changes; the Mac app is unchanged (0.6, build 8).
- Heading: the place (for example "Mail · Mail Main") is centred at the top and larger: large title size and bold on the iPad, title size on the iPhone. Since 0.10 it is only a heading: no menu on a tap and no lock drawing beside it (section 34).
- Connection: one small coloured dot at the top left, instead of the line "Connected to <Mac>". Green: connected (since 0.15 the same green as the settings gear; before, its own brighter green). Amber: looking, connecting, or waiting for the Mac to allow it. Red: the Mac said no. A tap on the dot opens a small card that says it in words (for example "Connected to the Mac") and what the colours mean. Since 0.8.2 the card has a solid background (the card colour), not see-through glass. The big message card in the middle while there is no Mac is unchanged.
- Music: one small button (since 0.27 a note in a thin green ring) at the top right, beside the settings button (since 0.13 at the bottom left on its side, section 43); the plate it opens is in section 28. The Settings switch is called "Music button".
- The Mac at a glance: one very small centred line at the very bottom, under the page dots (section 27); 0.13 had two pills, since 0.14 one small pill with the app in front, green since 0.15 (section 43). Same switch.
- The iPad's own low battery warning ("Battery 18 % – plug in") sits centred under the heading.
- Test: the phone screen test now also opens the music plate and the connection card (found by their identifiers).
- Proven on the real iPad with 0.7: the Mac's battery, the app in front and the lock showed correctly.

## 31. The "Recent app" key (Mac 0.7)
- Set up keys, "What it does", "Recent app", with a choice 1st, 2nd or 3rd. New action types `recent` (the number "1"–"3" in `target`) and `askAI`; an older Mac reads an unknown type as none.
- Meaning: 1st is the app used just before the one in front, 2nd the one before that, 3rd the one before that. The key shows that app's icon and name.
- The list: the apps used last, newest first, kept by watching which app comes to the front. Deck Mate's own windows never count. The list is saved and is remembered when the Mac restarts.
- The picture changes by itself as the app in front changes, on the box, the keys on screen and the iPhone and iPad (the Mac redraws and sends the pictures).
- Press: the chosen app comes forward. If the place has no app yet, nothing happens.
- Until enough apps have been used: a clock drawing and the title "Recent", in blue (the plain app kind colour; it has no app of its own yet, so no app colour). Three keys side by side set to 1st, 2nd and 3rd show the last three apps.
- Colour: blue (kind app). Broken-key check: never broken.

## 32. The "Ask AI (copied text)" key (Mac 0.7)
- Set up keys, "What it does", "Ask AI (copied text)". Raycast colour (red), an AI drawing, title "Ask AI".
- Press: the Mac reads the text last copied (the clipboard) and opens Raycast AI Chat with it filled in. Nothing copied, or a picture copied: AI Chat just opens. Text over 4,000 characters is cut at 4,000.
- The link used is the corrected AI Chat link of section 7, with the text added to it.
- Not proven yet: against the real Raycast. If the text does not arrive in AI Chat, this is a first version and needs a second look.

## 33. Dark while the Mac sleeps (Mac 0.7, iPhone and iPad 0.9)
- The Mac tells a connected iPhone or iPad when its screen goes to sleep and when it wakes (the Mac sleeping counts as the screen going to sleep). New `PhoneLink` message, sent only to a side that announced the new version.
- Settings, Showing: new switch "Dark while the Mac sleeps" (default on, stored on that device).
- When the Mac sleeps and the switch is on: the iPhone or iPad shows a black screen with a small moon drawing and the words "Mac asleep", and stops keeping itself awake, so it may lock itself like normal.
- When the Mac wakes: the screen brightens by itself and the keys come back. One tap during the dark screen shows the keys again.
- With the switch off, or with an older Mac, nothing changes: the keys stay and "Keep the screen awake while connected" works as before.
- Needs the Mac at 0.7 or later.
- Not proven yet: on the real iPad.

## 34. Side panel and lock in Settings (iPhone and iPad 0.10, build 14)
Only the iPhone and iPad app changes; the Mac app is unchanged.
- Side panel: when the screen is wider than tall (iPhone or iPad on its side), the key screen has two parts. On the left is the side panel (accessibility identifier `sidePanel`), 200 points wide on the iPhone and 230 on the iPad. On the right the keys get the whole height.
- In the panel, top to bottom: the top line (status dot, page group name as heading; until 0.15 on the iPhone it was in this panel, since 0.16 it stands in the middle above the keys, section 45; until 0.12 also music button and settings gear, since 0.13 those two sat at the bottom of the panel, section 43; since 0.16 on the iPhone they sit in a narrow column to the right of the keys, section 45), the note on what a key did ("what ran", section 21), and the navigation picture (section 29). Since 0.16 on the iPhone the panel holds only the note (when shown) and the navigation picture; the buttons and the heading moved out (section 45), so the picture takes all the height.
- Key size on an iPhone on its side: about 100 to 115 points (before 0.10 about 80, because the top line, note and page dots sat above and below the keys). The iPad's keys grow as far as the space allows, as before.
- Navigation picture: now also on the iPhone on its side, same as the iPad on its side. Upright (iPhone or iPad): no picture, as before. The Settings switch `showMap` still turns it off.
- Clock above the keys: still not shown on an iPhone on its side.
- Heading: the page group name at the top is only a heading. A tap does nothing (no menu) and there is no lock drawing beside it.
- Lock in Settings (iPhone and iPad): Keys card, new row "Page group" with chips. Follow the Mac: chip "Automatic" (identifier `lockGroup-Automatic`) plus one chip per page group (identifier `lockGroup-<name>`). Picking a page group locks it: the Mac stays on it until "Automatic" (same message as before, `profile(id:)`; "Automatic" sends the unlock). The picked chip shows a small hand-drawn lock drawing. The row with "My own keys" (section 26) lists only the page groups, with no "Automatic", as before.
- Still locking: a tap on a page in the navigation picture. A swipe up or down on the keys locked in 0.10 but no longer does since 0.10.1 (section 35). To unlock: "Automatic" in Settings, or the Mac's menu (section 2).
- Test: the phone screen test finds the chips by `lockGroup-<name>` and `lockGroup-Automatic` and the panel by `sidePanel`.
- Not proven yet: on a real iPhone held on its side.

## Not proven yet (0.5, 0.6, 0.7, 0.8.1, 0.9, 0.10, 0.11, 0.11.1, 0.12, 0.13 and 0.14)
- 0.14: none of the new keys was pressed for real before the release. Not tried: the PARAGON keys against PARAGON's real file and links, the quick note window, a whole focus run against PomoTimer in the browser (also after a restart of Deck Mate), reading a real PomoTimer backup file, the playlist cover with real links, and the filled "Stays open" list.
- 0.13: none of the new keys was pressed for real before the release; they were checked with small tests only. Not tried: the questions of Quit all apps, Empty the bin and Eject all disks on a real Mac (also from the iPhone and iPad), the Finder and Spotify questions at the first press, the plain paste (Accessibility), the calendar read of Join the meeting with real meetings, a long press on a counter or stopwatch on the real box, and Keep the Mac awake over a real night.
- 0.12: the five new kinds were checked with real data from the Mac and from the board, and with small tests. Not pressed on a real screen: any of the keys, the calendar question at the first press of Free until, the long press on a World clock or Sunrise and sunset key, and the town look-ups at Open-Meteo from the keys. The box is at home until January 2027.
- 0.11.1: the long press on a Weather key (the "Weather key" window, from the box, the keys on screen and the iPhone and iPad) was checked with small tests only; not pressed on the real box. The box is at home until January 2027.
- 0.11: the six new kinds were checked with made-up data and small tests only. Not pressed on a real screen: the calendar question (Allow Full Access) and the OmniFocus question at the first press, the weather from Open-Meteo, the Spotify notice and cover look-up, the board on port 7788, and the desk put back with real windows (Accessibility). The box is at home until January 2027.
- 0.10: everything was checked with made-up keys and small tests. Dark mode's one-time question ("System Events"), a real Apple Shortcut run and the timer on the real box are not tried yet. The box is at home until January 2027.
- "Ask AI (copied text)" against the real Raycast.
- The dark screen on the real iPad.
- The navigation picture on the real iPad.
- The side panel and larger keys on a real iPhone held on its side.
- Long press on the real box (away until January 2027).
- Long press on a real iPhone or iPad.
- Play or pause from the music plate.
- "Recent file" and "Last copied text" on the real Mac over days of use (Spotlight's "last used" date, the clipboard watcher).
- The 4-digit check number on a real iPhone and iPad against the Mac.

## 35. Swipe no longer locks (Mac 0.7.1, iPhone and iPad 0.10.1)
- Before (0.5.1 to 0.10): a swipe up or down on the iPhone or iPad keys changed the page group and locked it (`profile(id:)`). Unlocking needed Settings, Keys, Page group, Automatic.
- Now: the swipe sends `visit(profile:)` (link version 6, `PhoneLink.currentVersion` is 6). The Mac's `AppModel.visit(_:)` clears the lock and shows that page group. The mode stays Automatic, so the next time a different app comes forward on the Mac the keys follow that app. If a group was locked before the swipe, the swipe unlocks it.
- Still locking: picking a page group in Settings (`lockGroup-<name>`, section 34), a tap on a page in the navigation picture, and the Mac's menu.
- With "My own keys": unchanged; a swipe changes the own page group, no lock.
- Versions: needs the Mac at 0.7.1 or later. `visit(profile:)` goes only to a side at link version 6; with an older Mac the iPhone and iPad app sends `profile(id:)` and a swipe still locks. An older iPhone or iPad app with the new Mac works as before.

## 36. "Last copied text" and "Recent file" keys (Mac 0.8)
- Set up keys, "What it does": two new action types. `copied` (ActionType, `target` "1" to "3") is shown as "Last copied text" with the choices "1st – the text copied just before the current one", "2nd", "3rd". `recentFile` (`target` "1" to "3") is shown as "Recent file" with "1st – the file opened last", "2nd", "3rd". An older Mac reads an unknown type as none. Code: `CopiedTexts` and `RecentFiles` in `Core/Sources/DeckMateCore/Live.swift`.
- Last copied text, key: shows the first words of that text (18 letters). Press: pastes it where the cursor is (needs Accessibility, like "Type text") and makes it the current copied text. Colour: amber (kind text).
- Last copied text, list: the current copied text plus the three before it (4 in all), newest first, in memory only: never written to disk, gone when the app quits. Copies that a password manager marks as secret (concealed pasteboard type) are skipped. The clipboard is only watched while at least one such key exists in the setup.
- Recent file, key: shows the file's name; press opens it. Before a file exists for the place it shows "Recent file". Colour: the colour of the app that opens the file (since 0.28, section 154; until 0.27 teal, kind link). Broken-key check: never broken.
- Recent file, list: taken from the Mac's own record of opened files (Spotlight, the "last used" date). Only the last 7 days, only inside the home folder, without the Library folder, hidden files, folders and apps. Newest first. Only looked up while at least one such key exists.
- iPhone and iPad: both keys show and work there, drawn by the Mac (first words of a copied text are therefore visible on the iPhone and iPad key; noted in their How it works).

## 37. Bringing back an earlier state, and the self-repairing keys file (Mac 0.8)
- `Store` (now in `Core/Sources/DeckMateCore/Store.swift`) gains `copies()` (the safety copies in `Backups`, newest first, with date, time, number of page groups and keys) and `deck(of:)` (reads one copy). `AppModel.restore(_:)` brings one back.
- Settings, "Where your setup is kept": new button "Bring back an earlier state…". It opens a list of the safety copies, newest first, each with its date and time and "3 page groups · 47 keys". Pick one, then "Bring back", or Cancel (Escape is Cancel).
- Restoring first keeps the current setup as a safety copy. Undo (⌘Z) also takes it back, the same as any other change.
- `Store.start()` returns `.first` (no file yet: starter keys), `.loaded`, `.recovered` or `.lost`. If `deck.json` cannot be read (before: silent empty starter keys), the newest safety copy that can be read is brought back and the damaged file is kept in `Backups` as "damaged <date>.json"; the app shows a message with the date and time of the copy used (`.recovered`). If no copy can be read, it starts with empty keys and says so (`.lost`). Since 0.15 see section 84 (iCloud copies, a new Mac, an emptied file).

## 38. The private link (Mac 0.8, iPhone and iPad 0.11; link version 7)
- Why: up to 0.7.1 every message (key pictures, taps, the permission token) travelled readable on the Wi-Fi, so on a shared Wi-Fi someone could listen in and press keys. Now every message is encrypted from the first moment. Code: `Core/Sources/DeckMateCore/SecureLine.swift`.
- `PhoneLink.currentVersion` is 7. New message `secure(promise:key:)`: the only message ever sent readable. After it, every frame is a sealed box.
- Start in three steps: (1) the iPhone sends a promise, the SHA-256 of its one-time public key; (2) the Mac answers with its own one-time public key; (3) the iPhone then shows its key, and the Mac checks it against the promise. The promise stops either side choosing its key after seeing the other's.
- Keys: Curve25519 key agreement; HKDF-SHA256 gives one key for each direction; each message is sealed with ChaCha20-Poly1305. A message counter per direction is part of the sealing; a repeated, dropped or reordered message fails and closes the line.
- First-time permission: the Mac's question and the iPhone both show the same 4-digit number, derived from both one-time keys ("Allow only if your iPhone shows the same number."). Nobody sitting in between can make both numbers equal.
- The Mac's question has "Don’t Allow" as the button for Return and Escape; "Allow" has no key and takes a click (`alert.buttons[1].keyEquivalent = ""`), so a key pressed while typing in another app cannot allow a device.
- After Allow the Mac gives the device an id and a secret. Later the device proves itself with a proof (HMAC-SHA256 of the secret over this connection's keys) instead of sending the secret, and the Mac proves itself to the device the same way. Stored on the Mac under `pairedPhones` and on the device under `macKeys`; the old `allowedPhones` and `macTokens` are deleted. So every iPhone and iPad must be allowed once more (one click on the Mac). "Forget" on the Mac and "Forget this Mac" on the device remove the pairing as before.
- Limits on the Mac: a line that has not finished the start within 10 seconds is closed; at most 8 lines at once.
- Versions: Mac 0.8 only talks to app 0.11 or later, and app 0.11 only to Mac 0.8 or later. An older iPhone or iPad app sees "said no" (refused). With an older Mac the new app shows "Update AMS Deck Mate on your Mac". The framing, the 4 MB limit and tolerant decoding of section 17 are unchanged inside the sealed box.
- Tests: SecureLine data tests (both sides agree; tamper and replay are refused; the proof checks out and a wrong secret fails).

## 39. "Mac is back" note and the box diary (Mac 0.8, iPhone and iPad 0.11)
- iPhone and iPad: when the Mac wakes from sleep (the sleep message of section 33), a short note "Mac is back" shows on the key screen. `PhoneLink.wakeNote(wasAsleep:asleep:)` decides (a note only on the step from asleep to awake). It shows together with the "what ran" note, so the Settings switch "What ran" note hides it too. Works with a Mac at 0.7 or later (no new message).
- Mac: the box diary, `~/Library/Logs/AMS Deck Mate/box.log`, is trimmed at each start by `Diary.trimmed`: over 1,000 lines keeps the last 500. Before, it only ever grew.

## 40. Weekly copy in iCloud Drive (Mac 0.9)
- Why: `deck.json` and its safety copies (20 until 0.14; section 83) lived only on this Mac, so a lost or broken Mac meant lost keys.
- Rule: `CloudCopies` in `Core/Sources/DeckMateCore/Store.swift`. `due(last:now:)` is true when there was never a copy or the last one is 7 days or more ago. `Store.copyToCloud` writes `deck <yyyy-MM-dd>.json` (named by its day) into `~/Library/Mobile Documents/com~apple~CloudDocs/AMS Deck Mate` and keeps the newest 8 (about two months); older ones are removed.
- App: `CloudCopy` in `App/Sources/LiveWatch.swift` checks at start and every 6 hours. UserDefaults keys: `cloudCopyOff` (the switch) and `cloudCopyLast` (date of the last copy).
- Settings, "Where your setup is kept": switch "Keep a weekly copy in iCloud Drive" (on at first), a line "Last copy: <date and time>" or "No copy yet", and a button "Copy now". If iCloud Drive is not switched on on the Mac, Settings says so and nothing is copied.
- The first time macOS asks once whether AMS Deck Mate may use iCloud Drive (answer Allow).
- "Bring back an earlier state…" (section 37) also lists the iCloud copies, marked "iCloud" (`Store.Copy.inCloud`).
- Only the keys file goes there: no copied texts, no `pairedPhones`.
- Since 0.16 the copy also holds the key pictures (section 113). The sentence in Settings now says the weekly copy holds the keys and their pictures.

## 41. "A list to pick from" (Mac 0.9)
- `copied` gains the `target` "list" beside "1", "2", "3". Shown in Set up keys as "A list to pick from". An older Mac reads the unknown target as no choice.
- Key: clipboard drawing and the title "Copied texts". Colour: amber, as section 36.
- Press: a small panel (`CopiedListPanel` in `App/Sources/CopiedList.swift`) opens at the mouse pointer with the earlier copied texts (up to three, not the current one), each line its first 60 letters (`CopiedTexts.line(_:)`; the choices come from `CopiedTexts.choices(in:)`). A click pastes that text where the cursor is, as the 1st, 2nd and 3rd keys do (needs Accessibility). A click elsewhere, a second press of the key, or 10 seconds closes the panel.
- From the iPhone, iPad or the box the panel also opens on the Mac (the choice is made with the mouse).
- Same privacy as section 36: memory only, secret copies skipped.

## 42. Lock mark for the private line (iPhone and iPad 0.12, build 17)
- While connected, a small lock drawing (identifier `privateMark`, Phone/Sources/DeckScreen.swift) says the line is private. It shows when `LinkClient.isPrivate` is true (the line is sealed, section 38). Since 0.15 (section 44) it is the same green as the settings gear and a little larger; held upright it sits beside the status dot at the top left, held on its side at the bottom left (section 44).
- The connection card (tap the dot) also says "Private line: nobody else on the Wi-Fi can read your keys or press them."
- Nothing changes in how the link works. Test: the phone screen test checks the lock mark by its identifier.

## 43. Key screen layout on its side (iPhone and iPad 0.13, build 18; Mac at a glance changed in 0.14, build 19)
Only the key screen of the iPhone and iPad app changes; the Mac app is unchanged at 0.9 (build 12). Code: Phone/Sources/DeckScreen.swift.
- Navigation picture, iPad on its side: before, the plate started right under the top line, higher than the keys, and ran down past the page dots. Now its top edge is in line with the top row of keys and its bottom edge with the bottom row of keys, so plate and keys are the same height. With more pages than fit, the plate scrolls as before (section 29).
- Music button and settings gear: before, top right beside the heading on every device. Now, whenever the iPad or iPhone is held on its side (wider than tall), both sit at the bottom left: on the iPad in the bottom-left corner under the plate, on the iPhone at the bottom of the left side panel (section 34). Held upright, nothing changes: both stay top right. Their actions are the same (music opens the music plate, section 28; the gear opens Settings).
- iPhone on its side, top of the left panel: the connection dot sits in the same line as the page group heading. Before, the dot, the music button and the gear shared a line above the heading. Since 0.16 on the iPhone the dot and the heading no longer stand in the left panel: they stand in one line in the middle above the keys (section 45).
- Mac at a glance (section 27): before 0.13, one very small grey line at the bottom middle, for example "95 % · Claude". In 0.13, two small pills: a green battery pill and a blue app pill. In 0.14 the battery pill was removed: now only the pill with the name of the app in front ("Claude"), at the bottom middle. Nothing else moved. Same switch in Settings, Showing ("Mac at a glance"). On the iPhone on its side the pill sat in the left panel just above the two buttons (0.13 to 0.15); since 0.16 it is at the top of the narrow column to the right of the keys, turned on its side (section 45). The low battery warning for the iPhone or iPad itself is a different thing and stays (section 6). Since 0.15 this pill is green (section 44).
- Not proven yet: on a real iPad and a real iPhone held on its side.


## 44. Green and lock place (iPhone and iPad 0.15, build 20)
Only the key screen of the iPhone and iPad app changes; the Mac app is unchanged at 0.9 (build 12). Code: Phone/Sources/DeckScreen.swift.
- Mac at a glance pill (section 27): before, blue words on a light blue pill. Now the words and the pill are the same green as the settings gear.
- Connection dot (top left): connected was its own brighter green; now the same green as the settings gear. Amber (looking, connecting, waiting) and red (the Mac said no) are unchanged.
- Private-line lock (section 42, identifier `privateMark`): before, a very small lock right beside the dot at the top left. Now the same green as the gear and a little larger. Held upright it stays beside the dot (gear and music are top right). With the iPad or iPhone held on its side it sits at the bottom left, in the line with settings and music (gear, music, lock); a tap on it shows a small card: "Private line: nobody else on the Wi-Fi can read your keys or press them." A tap on the dot still shows the connection card with the same sentence.
- Not proven yet: on a real iPad and a real iPhone.

## 45. Page group panels and the iPhone button row (iPhone and iPad 0.16, build 21)
Only the key screen of the iPhone and iPad app changes; the Mac app is unchanged at 0.9.1 (build 13; 0.9.2 later added six drawings). Code: Phone/Sources/DeckScreen.swift.
- Navigation picture (section 29), page group names: before, each page group's name was a plain small word above its pages, purple for the page group you are in and grey for the others. Now each page group sits in its own framed panel. The name is white bold words on a full-colour ribbon that stretches across both small pages: purple for the page group you are in, grey-blue for the others. The panel behind the pages is softly tinted in the same colour. The blue frame around the page that is showing is unchanged, as are the pictures, the names under them, the scrolling and the tap.
- iPhone on its side, buttons: before (0.13 to 0.15), the app pill, the settings gear, the music button and the lock sat in the left side panel (section 34) under the navigation picture, which cut the picture short. Now these four sit in one narrow column to the right of the keys, in the empty strip by the screen's edge. At the top, in line with the top keys: the app pill (section 27), turned on its side so it reads from top to bottom. At the bottom, in line with the bottom keys, one above the other: the lock (identifier `privateMark`), then music, then settings (gear) lowest, in the corner. The keys keep exactly their size and place. Their actions are unchanged.
- iPhone on its side, other direction: if the iPhone is turned so that the camera cut-out is on the right, the column moves to the free strip at the left edge of the screen, left of the navigation picture, so nothing hides behind the cut-out.
- iPhone on its side, navigation picture: before, it was cut short by the pill and the three buttons under it. Now the left panel holds only the navigation picture, which starts at the very top and uses the whole height of the panel (a low battery line or the note on what a key did, when shown, still appear above it): about 54 points taller than with the heading above it, so even more page groups show without scrolling.
- iPhone on its side, heading: the line that says where you are, for example "AMS Deck · Home" (page group · page). Before (0.10 to 0.15) it stood top left in the left panel (section 34) above the navigation picture, in up to two lines, with the connection dot in front of it. Now it stands in one line in the middle above the keys, with the connection dot right in front of it, in the free room that was already there above the keys, so the keys keep their size and place. The iPad is unchanged.
- Unchanged: the iPad on its side (buttons at the bottom left, section 43), and the iPad and iPhone upright (gear and music at the top right, lock beside the dot).
- Not proven yet: on a real iPad and a real iPhone held on its side.

## 46. Timer key (Mac 0.10)
- `ActionType.timer`; `target` = the minutes as text. Offered in Set up keys: 1, 2, 3, 5, 10, 15, 20, 25, 30, 45, 60 (`TimerKeys.choices`). A new key starts on "5". Anything odd reads as 5; the value is kept between 1 and 600 (`TimerKeys.minutes`).
- A press (`TimerKeys.pressed`): a finished timer ("Done") is put away; a running one stops; an idle one starts. Two keys with the same minutes are the same timer (the state is kept by the minutes).
- Until 0.15 the key counted down second by second as a clock, "4:59", from an hour "1:05:00" (`TimerKeys.clock`). Since 0.16 it shows whole minutes, see section 102. A key without a title shows "5 min" (its minutes). Colour: amber (the kind of typed text). Drawing: `app-timer`.
- When the time is up (`TimerKeys.tick`) the Mac plays a sound once (until 0.15: twice, 1.2 s apart; section 102), once per finished timer, and the key says "Done" for 60 seconds (`TimerKeys.doneStays`) or until pressed.
- The countdown shows on the box, on the keys on screen and on the iPhone and iPad (the Mac draws it). A timer is not saved: it is forgotten when Deck Mate quits.

## 47. Switch key (Mac 0.10)
- `ActionType.toggle`; `target` is "dark", "mute" or "own:<a name of its own>" (`SwitchKeys`). In Set up keys: "Switch (on or off)" with "Dark mode", "Mute the sound" and "Two things in turn". A new key starts on "Dark mode".
- Dark mode switches the Mac between light and dark. The first time, macOS asks once whether Deck Mate may control "System Events"; the user chooses Allow. Mute switches the sound off and on. Both follow the Mac when changed elsewhere (mute is read about every two seconds).
- "Two things in turn": the key holds two steps in `steps`: the first runs when the switch goes on, the second when it goes off (`SwitchKeys.step(of:isOn:)`; a step of kind "nothing" does nothing). The key remembers which state it is in, also after a restart. A new switch of this kind gets its own name (`SwitchKeys.newOwn()`).
- Look: a small switch mark in the top-left corner, filled when on, an outline when off. Without a title the key says "Dark" or "Light", "Muted" or "Sound on", "On" or "Off" (`SwitchKeys.words`). Colour: purple. Drawing: a moon for dark mode, the mute drawing for mute.

## 48. Run an Apple Shortcut (Mac 0.10)
- `ActionType.appleShortcut`; `target` = the name of a Shortcut of the Shortcuts app. In Set up keys: "Run an Apple Shortcut" with a list ("Pick a Shortcut…") of the Shortcuts on this Mac, or the name typed. A press runs it. Colour: purple.
- A key with no Shortcut picked is broken: the red corner and the reason "No Shortcut picked" (section 20, broken keys).
- Can also be a step of "Several things in a row", a switch of his own and an entry of a list (section 49).

## 49. List to pick from (Mac 0.10)
- `ActionType.list`; the entries are the key's `steps`. Each entry is a `DeckAction` with its own `name` (new field `DeckAction.name`; empty = made from what it does). An entry can be: open an app, open a link or a file, Raycast, keyboard shortcut, type text, music and sound, or run an Apple Shortcut.
- A press opens a small panel at the mouse pointer (the same way as the copied-text list, section 41). A click on an entry runs it. A click elsewhere, a second press of the key or 10 seconds puts the panel away.
- Pressed from the iPhone, iPad or the box, the panel also opens on the Mac (the choice is made with the mouse).
- The key takes the colour of its first entry.

## 50. Open app keys (Mac 0.10)
- `ActionType.running`; `target` "1" to "15" (`RunningApps.number`; anything odd reads as 1). The key stands for the app in that place of the list of apps open now.
- The list (`RunningApps.order(was:now:)`): apps keep their place while they stay open; a newly opened app goes to the end; an app that quit leaves a gap that closes. The key shows that app's own icon and name; a press brings the app forward (`RunningApps.app(number:in:)`). With fewer apps open the key says "No app". Colour: blue (an app key).
- New button in Set up keys, under the page's buttons: "Add an “Open apps” folder". It puts a folder key on the first empty place of the page (`DeckPage.firstFreePlace`) and a new page "Open apps" holding Back at place 1 and "Open app" 1 to 14 (`RunningApps.folder(parent:)`, 14 keys: `RunningApps.folderKeys`). When all 15 places are taken it says so and changes nothing.

## 51. Microphone light (Mac 0.10)
- `ActionType.micLight`. It shows whether any app is listening to the Mac's microphone now, read about every two seconds.
- In use: a red key (Raycast red) with the `microphone` drawing and the words "Mic in use". Free: a grey-blue key (the moving-around colour) with the `microphoneoff` drawing and "Mic free".
- A press does nothing. It only looks and never changes the microphone.
- Two new drawings from the AMS icon library, `microphone.svg` and `microphoneoff.svg`: 254 hand-drawn icons in all (252 before).
- It is not counted in the key use (section 54).

## 52. The Wait step (Mac 0.10)
- `ActionType.wait`, only as a step of "Several things in a row" (it is not offered as a key of its own). `target` = the seconds. Offered: half a second, 1, 2, 3, 5 or 10 (`StepTiming.waits`); the value is kept between 0.5 and 60 seconds, anything odd reads as 1 (`StepTiming.seconds`).
- Steps still run 0.33 seconds apart (`StepTiming.pause`). A Wait does nothing itself: it pushes everything after it back by its seconds (`StepTiming.starts`).
- A chain key shows the kind of its first step that is not "nothing" and not a Wait.
- Timer, Switch and Run an Apple Shortcut can also be steps; the same list of steps is used by "Several things in a row" and "Two things in turn".
- "Several things in a row" itself is not new: it has been there since 0.1 (Martin's "chain key"). Only the Wait step is new.

## 53. Find a key (Mac 0.10)
- On the keys on screen: a magnifier in the top line, or Space or / while the keys have the keyboard (right after Control-Option-D). While searching, letters go to the search and not to the keys' places.
- Typing a few letters lists up to six keys (`KeyFinder.hits`, limit 6) from all page groups and pages whose title, page name or page group name holds every typed word (not case-sensitive). Titles that start with the first word come first, then the rest, each group in the order of the pages. An app key without a title is searched by its app's name. Each hit shows its place, "Page group · Page".
- Up and down arrows choose; Return or a click runs the key and shows its page; Delete takes a letter away; Escape leaves the search (Escape again hides the keys).
- Keys that only move around (Back, next page, previous page) and empty places are not listed.

## 54. Key use (Mac 0.10)
- Settings has a new part "Key use" (left list). Each press of a key that does something on the Mac is counted (`KeyUse.record`): from the box, the keys on screen, the keyboard, the iPhone and the iPad. For each key (by its id) the number and the time of the last press are kept; nothing else (no words, no texts).
- Not counted: folders, Back, next and previous page, switch page group, empty keys and the microphone light.
- It shows since which day it has counted ("Counted since <day>", `KeyUse.since`), "Pressed most" (the five most pressed, most first, with their numbers; `KeyUse.most`) and "Not pressed in the last 30 days" (`KeyUse.quiet`, 30 = `KeyUse.quietDays`). In the first 30 days the second list says "Not pressed since <day>". Each key is written "Page group · Page · “Title”" (a key without a title as "key <place>"); favourites as "Favourites · “Title”".
- It is a file "use.json" beside the keys file in Application Support, on this Mac only. It is not part of the weekly iCloud copy (section 40) nor of the safety copies. An old keys file without the new fields still reads (tested).

## 55. Ready-made page groups (Mac 0.10)
- In Set up keys, the + beside "Page groups" opens a small list: "Empty page group" (as before) and four ready-made ones: Finder, Safari, Notion, Fusion (`Templates.all`, code in `Core/Sources/DeckMateCore/Templates.swift`). Each is one page "Page 1" of keyboard-shortcut keys (kind "Keyboard shortcut"), in the order of the places 1, 2, 3 and so on. The shortcuts are for the Mac versions with their standard settings and an ANSI keyboard (`KeyCombo.ansi`).
- Finder (14 keys): New window, New folder, New tab, Back, Forward, Up, Get info, Quick Look, Go to folder, Hidden files, Duplicate, Find, Downloads, Home.
- Safari (14): New tab, Close tab, Reopen tab, Back, Forward, Reload, Address bar, Find, Bookmark, Private window, Reader, Sidebar, Tab overview, Next tab.
- Notion (11): New page, Search, Back, Forward, Sidebar, New tab, Close tab, Find, New window, Parent page, Dark mode.
- Fusion (14): Line, Rectangle, Circle, Dimension, Trim, Offset, Project, Extrude, Press pull, Fillet, Move, Hole, Joint, Measure.
- The new page group belongs to the app (Finder `com.apple.finder`, Safari `com.apple.Safari`, Notion `notion.id`, Fusion `com.autodesk.fusion360`) so it shows by itself when that app is in front, unless another page group already belongs to that app. Then it belongs to no app and shows only when picked. His page group for Notion already has the app, so the ready-made Notion belongs to no app.
- If a page group of that name exists, the new one is named "<name> (ready-made)".
- Nothing existing is changed. Undo (30 steps) takes it back.

## 56. Keys that show something at a glance (Mac 0.11)
- Five of the six new kinds (Next event, Weather, Due today, Album cover, Body Battery) show a value. Rules in `Core/Sources/DeckMateCore/GlanceKinds.swift`: `Glance` (`big` = the large words, `words` = the small words), `GlanceKeys`, `EventKeys`, `WeatherKeys`, `DueKeys`, `BatteryKeys`, `CoverKeys`, `DeskKeys`.
- New `ActionType` cases: `nextEvent`, `weather`, `dueToday`, `cover`, `bodyBattery`, `desk`. Kinds of key: 29 (23 before).
- Look: the value stands on the key in LARGE white words where the drawing normally is, with small words under it; a title the user gave replaces the small words. Until a value is there the key shows its drawing.
- How a resolved key carries it: the key's `icon` as it shows now is "text:<large words>" (`GlanceKeys.textPrefix`, `bigWords(_:)`) or "cover:<track>" (`GlanceKeys.coverPrefix`, `coverTrack(_:)`). These are never saved; they are made when the keys are resolved from `LiveKeys`.
- `LiveKeys` (Live.swift) gained `glances` (by name: `GlanceKeys.event`, `due`, `battery`, `weather(<town>)`), `battery`, `cover` and `coverReady`.
- `Deck.allActions` lists every action of the setup (keys, long presses, favourites, the steps inside them); `Deck.weatherTowns` lists the towns of the weather keys, each once.
- Mac side in `App/Sources/Glances.swift`. Each watcher runs only while a key of its kind exists in the setup (found with `Deck.allActions`). The keys show on the box, on screen keys and on the iPhone and iPad (the Mac draws them).

## 57. Next event key (Mac 0.11)
- `ActionType.nextEvent`; `target` = the bundle id of the app a press opens; empty = Calendar (`EventKeys.calendarApp`, `com.apple.iCal`). In Set up keys: "Choose app…" (for example Fantastical). Colour: blue. Drawing: calendar.
- Source: EventKit, all calendars. Looks `EventKeys.daysAhead` = 7 days ahead. `EventKeys.next` picks the event that starts first among those with a time that have not ended; all-day events are left out; an event going on counts until it ends.
- Large words (`EventKeys.glance`): "Now" while it goes on; "<n> min" in the last hour before the start (rounded up); the time "14:30" later today; the weekday ("Sun" to "Sat") on another day, with the time before the title in the small words ("09:00 Dentist"). Small words: the title ("Event" when empty). No event: a dash and "No events".
- Access: the first press makes macOS ask once for calendar access (`NSCalendarsFullAccessUsageDescription`, "Allow Full Access"). Until then "Press to allow" (`EventKeys.askWords`); if refused "Calendar not allowed" (`refusedWords`; fix in System Settings > Privacy & Security > Calendars). Read only: it never writes an event.
- Follows calendar changes at once (the store's change notice) and reads again every minute.

## 58. Weather key (Mac 0.11)
- `ActionType.weather`; `target` = the town as typed (a text field in Set up keys). Colour: Weather's blue (since 0.28, section 154; until 0.27 teal). Drawing: sun. A press opens the Mac's Weather (`WeatherKeys.weatherApp`, `com.apple.weather`).
- Large words: the temperature in whole degrees Celsius (`WeatherKeys.degrees`, "3°", "-4°"). Small words: the sky from the WMO code (`WeatherKeys.sky`): 0 Clear, 1 Mostly clear, 2 Partly cloudy, 3 Cloudy, 45 and 48 Fog, 51 to 57 Drizzle, 61 to 67 Rain, 71 to 77 Snow, 80 to 82 Showers, 85 and 86 Snow showers, 95 to 99 Thunder, anything else "Weather". No town: "Set a town" (`noTownWords`).
- Several keys with different towns work: `GlanceKeys.weather(_:)` names a glance by the lower-case town (`WeatherKeys.name`). A key's own title (for instance the town) replaces the sky.
- Service: Open-Meteo, no account, no key. Step 1, once per town: `https://geocoding-api.open-meteo.com/v1/search?name=<town>&count=1` (`searchURL`, `place(fromSearch:)`); only the town's name goes out. The place is kept in UserDefaults `weatherPlaces` (town to "lat,lon", `Place.text`). Step 2: `https://api.open-meteo.com/v1/forecast?latitude=..&longitude=..&current=temperature_2m,weather_code` (`weatherURL`, `now(fromWeather:)`); only the place goes out. Asked again every `everyMinutes` = 20. The Mac asks nothing.
- Long press (0.11.1): `ActionType.weatherTown`, `target` = the weather key's id; never offered in the pickers. `DeckKey.action(long:)` returns it for a weather key without `held`. `DeckKey.actsOnHold` (= `hasHeld` or a weather key) decides whether a key waits for the release, so a weather key now acts on release (a short press opens Weather then). No white long-press dot for it (the dot still means `held`).
- Rules in `Core/Sources/DeckMateCore/GlanceKinds.swift`: `Deck.town(ofKey:)`, `Deck.setTown(_:forKey:)` (an undo step for Set up keys), `WeatherKeys.remembered(_:adding:)` (newest first, each town once whatever its capitals, at most 6). Towns used are kept in UserDefaults `weatherTownsUsed`.
- The window is an alert with a combo box (`AppDelegate.askTown`), titled "Weather key": a field for the town with the remembered towns as its list; Save (Return), Cancel (Escape). It always opens on the Mac, whether the press came from the box, the keys on screen (mouse held) or the iPhone and iPad (note there: "Type the town on the Mac"). The new weather shows within a few seconds.

## 59. Due today key (Mac 0.11; PARAGON since 0.14)
- `ActionType.dueToday`. Colour: purple (red while something is overdue). Drawing: tick. Since 0.14 it counts PARAGON, not OmniFocus (before: OmniFocus tasks, only while OmniFocus was open, via AppleScript, `DueKeys`, refreshed every 120 s, press opened `omnifocus:///forecast`, Automation asked once).
- Large words: the number of PARAGON tasks due today (`ParagonKeys`, from the widget file of section 79). Small words: "Due today", or when some are overdue "2 overdue" and the key is red.
- A press opens `amspara:///list/today`. Existing Due today keys change by themselves; nothing to set up. The title in the picker is "Due today (PARAGON)".
- Source and limits: as section 79 (file read every 60 seconds; "–" and "Open PARAGON" when the file is from an earlier day; "No PARAGON" without PARAGON). Counts only; never changes a task. The Mac asks nothing.

## 60. Album cover key (Mac 0.11)
- `ActionType.cover`. Colour: green. Drawing: music note until a cover is there. A press = play or pause (the media key; needs Accessibility, section 11).
- Source: Spotify's distributed notice `com.spotify.client.PlaybackStateChanged`, read at each change; `CoverKeys.track` takes the track name from "spotify:track:<name>" (ASCII letters and digits, at most 40; anything else, such as a podcast episode, an advert or a local file, is nil). Spotify only says what plays when something changes, so the cover shows from the next song change after Deck Mate starts; before that the key says "Nothing playing" (`idleWords`).
- Picture: `https://open.spotify.com/oembed?url=https://open.spotify.com/track/<name>` (`lookupURL`); `pictureURL(fromLookup:)` takes `thumbnail_url`, https only. Only the track's name goes out; the Mac asks nothing. Covers are kept in memory only.
- Look: the key's `icon` is "cover:<track>" (section 56); the cover fills the whole key with the song's name on a dark band at the bottom. `LiveKeys.cover` holds the song, `coverReady` the tracks whose picture is in memory. A non-track shows the song's name with the music note.

## 61. Body Battery key (Mac 0.11)
- `ActionType.bodyBattery`. Large words: the latest Body Battery (0 to 100); small words "Body Battery". Drawing: battery.
- Source: the AMS Garmin Bridge Board on this Mac, `http://127.0.0.1:7788/api/board` (`BatteryKeys.boardData`), field `today.bodyBattery.latest` (`BatteryKeys.level(fromBoard:)`; a number outside 0 to 100 is nothing). Info.plist `NSAllowsLocalNetworking` allows the plain http call. Again every `everyMinutes` = 10. Nothing leaves the Mac; the Mac asks nothing.
- Colour (`BatteryKeys.kind`): green (media) from 50, from 25 to 49 the colour of the AMS Garmin board app's icon (since 0.28, section 154; until 0.27 teal, web), amber (text) below 25 (until 0.14: amber from 25 to 49, red below 25); grey-blue (move) while there is no number. If the board does not answer twice in a row, since 0.15 the key shows "–" and "Board off" (section 90; until 0.14 it showed its drawing).
- A press opens `http://127.0.0.1:7788/` in the browser. `LiveKeys.battery` holds the number.

## 62. Desk key (Mac 0.11)
- `ActionType.desk`; the desk is the key's `steps`, each a `DeckAction` of type `app` with `target` = the app and `name` = "x,y,width,height" (`DeskKeys.step`, `spot(_:)`, `spots(of:)`). x and y are the window's top left corner in the Mac's points (0, 0 = top left of the main screen). Colour: blue. Drawing: window. Default title "Desk".
- Set up keys: the button "Take the desk as it is now" (`DeskKeys.capture`): from the windows on screen, front to back, the front window of each app, up to `most` = 8 apps; windows smaller than `smallest` = 200 × 150 and Deck Mate's own windows are left out. The list shows each app with its size ("Safari · 1200 × 800", `Spot.size`) and a button to take one out.
- A press opens every app of the desk and puts each one's front window back in its place and size through Accessibility, waiting up to about 8 seconds for an app that is still opening. Needs Accessibility (section 11); the Mac asks at the first press if it was never given.
- Also works as a long press and as a step of "Several things in a row".
- Key check: an app that is no longer on this Mac makes the desk broken, "An app of the desk is not on this Mac"; a desk with no steps says "No windows taken yet".

## 63. Keys that show more at a glance (Mac 0.12)
- Five new kinds, eleven things to show: Garmin number (five numbers; seven since 0.15, section 90), Mac at a glance (three), World clock, Sunrise and sunset, Free until. Rules in `Core/Sources/DeckMateCore/GlanceMore.swift`: `GarminKeys`, `MacNowKeys`, `ClockKeys`, `SunKeys`, `EventKeys.freeGlance` and `EventKeys.length`. Mac side in `App/Sources/Glances.swift`.
- New `ActionType` cases: `garmin`, `macNow`, `worldClock`, `sunTimes`, `freeUntil`. Kinds of key: 34 (29 before).
- Look as in section 56: the value in large white words, small words under it (a title replaces them), the drawing until a value is there.
- New: a glance can change its colour. `Glance.tone` is a `KeyKind` (green `media`, until 0.27 teal `web`, since 0.28 the app's own colour, section 154, amber `text`, red `raycast`, grey-blue `move`; none = the kind's own colour). On a key as it shows now, `action.name` carries the tone and `DeckAction.kind` reads it.
- Glance names in `LiveKeys.glances`: "garmin:<number>" (`GlanceKeys.garmin`), "mac:<number>" (`GlanceKeys.mac`), "clock:<town>" (`GlanceKeys.clock`), "sun:<town>" (`GlanceKeys.sun`), "free" (`GlanceKeys.free`).
- Helpers: `ActionType.hasTown` (weather, world clock, sunrise and sunset), `Deck.towns(of:)` (the towns of the keys of one kind, each once), `Deck.allTowns`, `Deck.macNumbers` (the Mac numbers the setup shows).
- Each watcher runs only while a key of its kind exists in the setup. The keys show on the box, on screen keys and on the iPhone and iPad (the Mac draws them), so the iPhone and iPad need no update.

## 64. Garmin number key (Mac 0.12)
- `ActionType.garmin`; `target` = "steps", "sleep", "pulse", "stress" or "workouts" (`GarminKeys.Number`; anything else counts as steps). Colour: the colour of the AMS Garmin board app's icon unless the tone says otherwise (until 0.27 teal, section 154). Drawings: shoes, sleep, heart, pulse, run. A press opens `http://127.0.0.1:7788/`.
- Source: the AMS Garmin Bridge Board, as for Body Battery (section 61). One fetch feeds Body Battery and all the numbers (five; seven since 0.15) (`GarminKeys.glances(fromBoard:)`), asked every 10 minutes. Nothing leaves the Mac; the Mac asks nothing. A number the board does not have is left out, and the key shows its drawing.
- Steps today: `today.steps` as "8 412" (`count`, a space between thousands); small words "Steps today"; green once `today.stepGoal` is reached.
- Sleep last night: `sleep.seconds` as "7:24" (`hours(seconds:)`), small words Garmin's own word (`sleep.qualifier`, "Good"); when `sleep.recorded` is not true: a dash and "No sleep recorded".
- Resting pulse: `today.restingHr`, small words "Resting pulse". Against the latest of `restingTrend.avg7` (the 7-day average): from 5 beats over it the small words say "+<n> over usual" with no tone (until 0.14: amber); from 8 over the tone is amber (until 0.14: red).
- Stress today: `today.stressAvg`; the words and tone from Garmin's own steps (`GarminKeys.stress`): to 25 "Resting" (green), to 50 "Low stress" (the board app's blue; until 0.27 teal), to 75 "Medium stress" (the board app's blue; until 0.27 teal; until 0.14 amber), above "High stress" (amber; until 0.14 red).
- Workouts, 7 days: `recentWorkouts.last7.count`; small words "7 days · <h> h" (whole hours of `seconds`), or "Workouts, 7 days" when under an hour.

## 65. Mac at a glance key (Mac 0.12)
- `ActionType.macNow`; `target` = "battery", "space" or "busy" (`MacNowKeys.Number`). Colour: grey-blue unless the tone says otherwise. Drawings: battery, folder, multi.
- Looked at every 5 seconds, only while such a key exists (`Deck.macNumbers`). The Mac asks nothing; nothing leaves it.
- Mac battery (`MacNowKeys.battery`): from the IOKit power sources; "73%", small words "Mac battery" or "Charging"; green from 40 %, amber from 20 %, red below; no battery: "No battery". A press opens `x-apple.systempreferences:com.apple.Battery-Settings.extension`.
- Free space (`MacNowKeys.space`, `room`): the start-up disk's "available for important usage"; "212 GB", "8.4 GB" under ten, "1.2 TB" from a thousand; amber under 25 GB or a tenth free, red under 10 GB or a twentieth free. A press opens `x-apple.systempreferences:com.apple.settings.Storage`.
- Mac busy light (`MacNowKeys.load`, `busy`): the share of the processors at work between two readings of their tick counters, shown in steps of 5 %. Small words "Mac calm"; from 60 % "Mac busy" (amber); from 85 % "Mac very busy" (red). A press opens Activity Monitor (`com.apple.ActivityMonitor`).

## 66. World clock key (Mac 0.12)
- `ActionType.worldClock`; `target` = the town as typed. Colour: grey-blue. Drawing: globe. A press opens the Mac's Clock (`ClockKeys.clockApp`, `com.apple.clock`).
- Large words: the time in the town's zone ("14:05"). Small words: the town (the key's own words); "tomorrow" or "yesterday" when the day there differs from the day here (`ClockKeys.glance`). No town: "Set a town".
- Service: Open-Meteo, step 1 once per town (`ClockKeys.zone(fromSearch:)`, the geocoding search of section 58 gives `timezone`). Only the town's name goes out. Town to place stays in UserDefaults `weatherPlaces`, town to time zone in `townZones`. After that nothing goes out.
- A one-minute timer redraws the clock, sunrise and sunset and free-until keys.

## 67. Sunrise and sunset key (Mac 0.12)
- `ActionType.sunTimes`; `target` = the town as typed. Colour: amber. Drawing: sunrise. A press opens the Mac's Weather.
- Source: Open-Meteo, `https://api.open-meteo.com/v1/forecast?latitude=..&longitude=..&daily=sunrise,sunset&timezone=auto&forecast_days=2` (`SunKeys.url`, `times(fromAnswer:)`). Only the place goes out; the town's name goes out once to find the place (section 58). Asked again every `SunKeys.everyHours` = 6.
- Shows whichever of today's and tomorrow's sunrise and sunset comes next (`SunKeys.glance`), on the town's own clock (`utc_offset_seconds`): "16:42" with "Sunset" or "Sunrise" under it.

## 68. Free until key (Mac 0.12)
- `ActionType.freeUntil`; `target` = the bundle id of the app a press opens; empty = Calendar (as Next event, section 57). Source: EventKit, as Next event; the same calendar access (asked once at the first press of either; "Press to allow" until then, "Calendar not allowed" if refused). Read only.
- `EventKeys.freeGlance`: an event going on: red, "Busy" with "until 15:00"; else before the next event of today that has a time: green, the time free ("1 h 20" or "45 min", `EventKeys.length`) with "Free until 14:30"; else green "Free" with "Rest of the day". All-day events are left out.
- Follows calendar changes at once; the one-minute timer redraws it.

## 69. Long press for the town (Mac 0.12)
- The long press of section 58 now works on World clock and Sunrise and sunset keys too (`ActionType.hasTown`). The window is called "Town for this key" (it was "Weather key" in 0.11.1) and offers the towns used on any of these kinds (`Deck.allTowns`; kept in UserDefaults `weatherTownsUsed`, at most 6).

## 70. Due today key replaced later
- Done in 0.14: the "Due today" key (section 59) counts PARAGON tasks instead of OmniFocus, because his tasks are in PARAGON.

## 71. On the Mac key (Mac 0.13)
- `ActionType.macDo`; `target` = a `MacDo` raw name: "lock", "desktop", "quitAll", "emptyBin", "ejectAll", "pastePlain" (`MacDoKeys.what`; anything odd counts as "desktop", the harmless one). Colour: purple, like shortcut keys. Titles in the list (`MacDo.title`): Lock the Mac, Show the desktop, Quit all apps, Empty the bin, Eject all disks, Paste as plain text. Words on a key without a title (`MacDo.short`): Lock, Desktop, Quit all, Empty bin, Eject, Paste plain. Drawings: app-lock, laptop, control-closeCircle, app-bin, deck-eject, deck-clipboard.
- Lock the Mac: locks the screen at once; the password or Touch ID is needed to come back.
- Show the desktop: moves all windows aside; a second press brings them back.
- Quit all apps: quits every open app except the Finder (`QuitKeys.finder`, `com.apple.finder`), AMS Deck Mate itself and the apps that stay open (`QuitKeys.spared`: the key's `steps`, each of type `app`; in Set up keys the list "Stays open" with the button "Add app…" and a remove button on each). `QuitKeys.toQuit` leaves out those, empty names and doubles. Question first: "Quit 6 apps?" (one app: "Quit <name>?") with Quit and Cancel; the words list the apps (`Listing.words`: "A", "A and B", "A, B and C", at most 6 names then "and N more") and say they will quit, that an app with unsaved work asks you itself, and "Stays open: …". Nothing to quit: no question. An app with unsaved work asks for itself.
- Empty the bin: question first (`BinKeys.question`): "Empty the bin?" with "12 things will be gone for good. This cannot be undone." ("1 thing" for one) with Empty and Cancel. If the Finder is set to warn before emptying, the Finder asks once more after that (Deck Mate never switches the Finder's own warning off); with "Ask first" off only the Finder's question shows. Since 0.27 the window of the Mac is gone for a key press: the key asks with "press again" (section 151) and the window shows only for a press by link. With both off the bin is emptied at once. An empty bin: the key says so and does nothing. The first press makes the Mac ask once whether AMS Deck Mate may control the Finder (section 11); the answer is Allow.
- Eject all disks: ejects every plugged-in disk, card, stick and disk picture (`EjectKeys.toEject`: local, under /Volumes, and ejectable or not built in); never the Mac's own disk, never a share on another computer. Question first (`EjectKeys.question`): "Eject 2 disks?" (one: "Eject <name>?"), with the names, Eject and Cancel. A disk still in use stays and the key names it (`EjectKeys.stayed`: "<names> is still in use and could not be ejected. Close what uses it, then press the key again."). No disk plugged in: the key says so.
- Paste as plain text: pastes the copied text without its font, size and colour. Needs Accessibility (section 11).
- "Ask first": for quitAll, emptyBin and ejectAll (`MacDo.canAsk`) the key asks on the Mac before it acts. `quiet` = without asking; the tick "Ask first" is on at first (`quiet` false) and can be taken off. `MacDoKeys.asks` says whether a key asks. Changed in 0.27 (section 151): the question is "press again" on the key, not a window, and the tick became the checkbox "Ask first — press again to do it", which any key has.
- Until 0.26, pressed from the iPhone or iPad, the question opened on the Mac (since 0.27 the key on the iPhone or iPad shows "Sure?" and "Press again", section 151). In the question, Return and Escape both cancel and the action needs a click (until 0.15 Return did it; section 115). The iPhone's note on what ran (`MacDoKeys.done`): "Asks on the Mac: quit all apps", or "Locked the Mac", "Showed the desktop", "Quit all apps", "Emptied the bin", "Ejected the disks", "Pasted as plain text".
- Also works as a long press and as a step of "Several things in a row".

## 72. Join the meeting key (Mac 0.13)
- `ActionType.joinMeeting`; no target. Colour: blue. Source: EventKit, the same calendar access as Next event (section 57); read only.
- `MeetingKeys.pick`: of the events that have a video link, the one that starts within ten minutes (`soon` = 600 s), else the one going on (the one that began last), else the next one within a day (`ahead` = 86,400 s). Events already over are left out.
- Links (`MeetingKeys.link`): the first link in the event's link, place and notes, in that order, whose host is Zoom (zoom.us, zoom.com), Microsoft Teams (teams.microsoft.com, teams.live.com), Google Meet (meet.google.com), Webex (webex.com), FaceTime (facetime.apple.com), Whereby (whereby.com), Jitsi (meet.jit.si), GoTo (gotomeeting.com, gotomeet.me, goto.com), and also BlueJeans (bluejeans.com) and Chime (chime.aws); a host also counts with a sub-domain. Closing marks and points after a link are cut off. No link found: the key says so.

## 73. Spotify playlist key (Mac 0.13)
- `ActionType.playlist`; `target` = the pasted link. Colour: green. In Set up keys: a field for the link; in Spotify, Share > Copy link. The note under it says what it is: playlist, album, artist, song, podcast or podcast episode (`PlaylistKeys.kind`).
- `PlaylistKeys.uri`: a link of open.spotify.com (also with a language part, "intl-de/album/ID", or "user/x/playlist/ID") or Spotify's own short form becomes `spotify:<kind>:<id>` with kind playlist, album, artist, track, show or episode and an id of letters and digits. A press plays that in Spotify. The first press makes the Mac ask once whether AMS Deck Mate may control Spotify (section 11); the answer is Allow.
- Not a proper Spotify link: the key is broken (red corner, the reason in Set up keys).

## 74. Search for the copied text key (Mac 0.13)
- `ActionType.searchCopied`; `target` = the search site (`SearchKeys.Engine`): "google" (the start choice, also for anything odd), "duckduckgo", "bing", "wikipedia", "youtube". Colour: raspberry, the colour of links (until 0.27 teal). Opens the browser at `SearchKeys.address`: https://www.google.com/search?q=, https://duckduckgo.com/?q=, https://www.bing.com/search?q=, https://en.wikipedia.org/w/index.php?search=, https://www.youtube.com/results?search_query=, followed by the text, percent-coded.
- The text is the last copied text, with white space made into single spaces. A copied web address (one word starting with http:// or https://) opens as it is. Of a long text only the first 300 letters are searched (`SearchKeys.longest`). Nothing copied: nothing happens. The text goes only to the site picked.

## 75. Counter key (Mac 0.13)
- `ActionType.counter`; `target` = the key's own id (`CounterKeys.newID`, a new id for each new counter key, so two keys never share a number). Colour: amber. The number is the large word on the key.
- A press counts one more (`CounterKeys.pressed`); it stops at 99,999 (`CounterKeys.most`). A long press runs `ActionType.zero` (`ActionType.countsUp`: counter or stopwatch) and sets it back to 0 (`CounterKeys.reset`). `zero` is never offered in a picker. A key's own long press (`held`) wins over it.
- Kept in UserDefaults `counters` (a name-to-number list), so the numbers stay after a restart of the Mac.

## 76. Stopwatch key (Mac 0.13)
- `ActionType.stopwatch`; `target` = the key's own id (`StopwatchKeys.newID`). Colour: amber. The key shows the time running as the large word.
- A press starts it; another press pauses it and keeps its time; the next press goes on (`StopwatchKeys.pressed`). A long press runs `zero` and sets it back to 0 (`StopwatchKeys.reset`). `StopwatchKeys.State` holds `banked` (seconds gathered before the last pause, by stopwatch) and `since` (the moment each running one began); `seconds` gives the whole seconds shown now.
- Kept in UserDefaults `stopwatches`. It keeps running when AMS Deck Mate restarts, because the start moment is kept.

## 77. Switch key, "Keep the Mac awake" (Mac 0.13)
- A fourth choice of the Switch key (section 47): `ActionType.toggle` with `target` "awake". While it is on, the Mac and its screen do not go to sleep by themselves. Another press switches it off. It is off again after AMS Deck Mate quits or the Mac restarts. Without a title the key says "Awake" or "May sleep". Colour: purple, with the switch mark of section 47.

## 78. Drawings and sample keys (Mac 0.13)
- Two new drawings to pick for a key: eject (`deck-eject.svg`) and video camera (`deck-video.svg`). 256 drawings to pick from (254 before).
- The made-up sample keys got a page with the new keys.

## 79. PARAGON keys (Mac 0.14)
- `ActionType.paragon`; `target` = "inbox", "next", "copiedTask" or "note" (`ParagonKeys.what`). Menu titles: Inbox, Next task, Task from the copied text, Quick note. Colour: purple, like shortcut keys.
- Inbox: large words = the number of lines waiting in PARAGON's Inbox, small words "Inbox". A press opens `amspara:///list/inbox`.
- Next task: the first task on PARAGON's list (the one its widget shows first): large words = its due words ("today", "2 days over"; none = the drawing stays), small words = the task's title; red when overdue. The Inbox key is amber while something waits. A press opens the task's note in PARAGON. Nothing on the list: "Nothing next".
- Task from the copied text: a press sends the last copied text to PARAGON's capture link `amspara://capture?text=<text>&target=inbox`, as a task. PARAGON does not come to the front. Nothing copied, or not text: the Mac beeps and nothing is saved.
- Quick note: a press opens a small window on the Mac, "Note for PARAGON", one text field, Cancel and Save (Return saves, Escape cancels). Save sends `amspara://capture?text=<text>&target=inbox&note=1`. PARAGON does not come to the front. From the iPhone or iPad the window opens on the Mac.
- Source: PARAGON on the Mac writes a small file for its own widget at each reload of its notes: `~/Library/Group Containers/D24ENP83QQ.group.com.schabbauer.amspara/widget-snapshot.json`. Deck Mate only reads it, every 60 seconds. It never opens the notes folder and writes nothing there.
- Limits: the numbers are as fresh as PARAGON's last reload on this Mac. A file from an earlier day: the key shows "–" and "Open PARAGON"; a press opens PARAGON, which writes the file anew. PARAGON not on the Mac: "No PARAGON". No change in PARAGON was needed. The Mac asks nothing new. Rules: `Core/Sources/DeckMateCore/ParagonFocus.swift` (`ParagonKeys`).

## 80. Focus rounds key (Mac 0.14)
- `ActionType.focus`; colour amber while idle. In Set up keys a menu with PomoTimer's five ready-made plans: Classic Pomodoro (2 + 3 + 25 + 5 + 25 + 5 min), Four Pomodoros, Deep Work 50/10, Short Burst, Single Pomodoro; then the user's own templates after the button "Read my templates from a PomoTimer backup file…" (the backup file PomoTimer saves; read once, kept in UserDefaults `pomoPlans`; press the button again after changing templates in PomoTimer).
- The plan rides in the key's `steps`: each step has `target` = "<kind>:<seconds>" and `name` = its label (`FocusKeys`, file `ParagonFocus.swift`).
- A press opens AMS PomoTimer in the browser and starts the template with PomoTimer's own start link `?action=start&template=<name>`. The key counts along: the step's name ("Pomodoro", "Pause") and the minutes and seconds left. Purple during focus steps (until 0.14: red; section 89), green during pauses and long breaks, amber during start-up, preparation and cool-down. At the end "Done" for 60 seconds.
- While it runs a press brings PomoTimer to the front; a long press stops the count on the key (not PomoTimer). One focus run at a time. The run is kept in UserDefaults `focusRun`, so it goes on after Deck Mate restarts.
- Limits: the key counts by itself from the moment of the press; a pause or skip in PomoTimer is not known to it; a template set to wait between steps in PomoTimer runs ahead on the key. The session lands in PomoTimer's history as always. No change in PomoTimer was needed.

## 81. Spotify playlist cover (Mac 0.14)
- Before: the Spotify playlist key (section 73) was a green key with headphones. Now, once a link is pasted, the key shows the playlist's (album's, artist's, song's, podcast's) own cover across the whole key.
- The cover is fetched once from Spotify's public look-up (`https://open.spotify.com/oembed?url=<the link>`, the one the Album cover key uses, section 60); only the link is sent; the picture is kept in memory until Deck Mate quits and fetched again at the next start. A key with a picture or drawing the user chose keeps it. No internet: the headphones stay until it works.

## 82. Quit all apps, "Stays open" start list (Mac 0.14)
- Before: the "Stays open" list of Quit all apps (section 71) started empty. Now, when "Quit all apps" is chosen for a key, the list starts filled with the apps open at that moment, without the Finder and Deck Mate (they always stay), and a button "Take the apps open now" fills it again. Remove what should quit. An existing key is not changed by itself.

## 83. Safety copies of the keys file (Mac 0.15)
- Before: after each save the previous `deck.json` went to `Backups`; only the newest 20 were kept, and copies with names of their own took up some of the 20. An hour of editing pushed out yesterday's state.
- Now three sets are kept, and nothing else is pruned: (1) the newest 20 ordinary copies; (2) the last copy of each of the last 30 days; (3) a copy that ordinary saving never pushes out, named "deck kept <date>.json", made just before a page group or a page is deleted, before Elgato's keys are brought over and before an earlier state is put back; the newest 10 of these stay.
- Files with other names ("damaged <date>.json" and the like) are never removed.
- "Bring back an earlier state" lists all of them, newest first.

## 84. Self-repair from iCloud and for a new Mac (Mac 0.15)
- `Store.start()`: if `deck.json` cannot be read and no copy in `Backups` can be read, the newest readable weekly copy in iCloud Drive (section 40) is used (`.recovered`, with its date and time). Before: the iCloud copies were listed but never used for repair.
- No `deck.json` at all (a new Mac): the newest weekly iCloud copy is taken by itself, and the app says so at the start. With no iCloud copy: starter keys as before (`.first`).
- A file that decodes but holds no page group at all counts as damaged and is repaired the same way. Before: it was taken as an empty setup and then saved over.

## 85. Unknown kinds kept, format number 2 (Mac 0.15)
- A key whose `type` this version does not know decodes as an empty key that does nothing, but its original data is kept and written back exactly as read, so a newer Deck Mate finds it again. Before: it became an empty key for good at the next save.
- The file's format number (`version`) is 2 (3 since 0.16, section 113) and is never lowered. A file from a newer format is read, kept as read, and the app says so at the start.

## 86. Outside key presses closed (Mac 0.15)
- Before: the app had a door for checks through which other programs on the Mac could press keys by a message. It is closed. The app as it is used listens to no such message.

## 87. Password copies (Mac 0.15)
- A copy that a password manager marked as secret (the pasteboard's own marker for secret copies, which the "Last copied text" keys already honoured) is not used by "Search for the copied text" (section 74), "Ask AI (copied text)" (section 32) and PARAGON "Task from the copied text" (section 79). Search and task: the Mac beeps and nothing is sent or saved. Ask AI: AI Chat opens with nothing filled in.
- "Paste as plain text" (section 71) still pastes it: a paste stays on the Mac. The "Last copied text" keys (section 36) skipped such copies already.

## 88. Limits for strangers (Mac 0.15)
- A device that is not in `pairedPhones` is asked about once per connection (before: again and again).
- At most 3 such devices are connected at once and at most 2 wait to be asked about. A stranger's line is closed after 30 seconds, unless it is the one being asked about.
- The question window ("wants to use your keys") closes by itself when that device goes away.
- After three "Don't Allow" within 10 minutes nobody new is asked about for a while.
- The Mac reads nothing larger than a few lines of text from a phone.
- Allowed devices always find room: the limits count strangers only.

## 89. Calmer colours (Mac 0.15)
- Red is kept for real trouble. Before / now:
- Focus rounds (section 80): focus steps red / purple; pauses and long breaks green (same); start-up, preparation and cool-down amber (same).
- Body Battery (section 61): from 50 green (same); 25 to 49 amber / teal; below 25 red / amber.
- Stress today (section 64): resting green and low teal (same); medium amber / teal; high red / amber.
- Resting pulse (section 64): from 5 beats over the 7-day usual: the words "+<n> over usual" with amber / no colour; from 8 over: red / amber.
- Unchanged and still red: Mac very busy (from 85 %), Mac battery low (below 20 %), free space low (under 10 GB or a twentieth), PARAGON overdue.

## 90. Garmin board off, old numbers, gym numbers (Mac 0.15)
- Board off: when the board does not answer twice in a row, the Body Battery and Garmin number keys show "–" with the small words "Board off" (before: their plain drawing, and a press opened a browser error). A press then starts the AMS Garmin Bridge Board app, and the keys ask again 8 seconds later. One missed answer keeps the numbers and asks again after a minute (normal rhythm: 10 minutes).
- Old numbers: steps, stress, resting pulse and Body Battery that the watch has not renewed for more than 3 hours show grey-blue (`move`) with the small words "As of 06:29" (the time of the watch's last sync).
- Two new numbers for the Garmin number key (now 7 to choose from, was 5): "Days since the gym" ("today" on a gym day, otherwise the number of days) and "Gym, 7 days" (the number of sessions with the minutes; green when at least one). They come from the gym app's sessions that the board reads. Until the gym app has shared them: "–" and "No gym data yet".

## 91. Declined and cancelled events (Mac 0.15)
- `EKEvent.isOn` (App/Sources/MacActions.swift; false when `status == .canceled`, or when the attendee that is the current user has `participantStatus == .declined`): Next event (section 57), Free until (section 68) and Join the meeting (section 72) leave out events that were cancelled and events the user declined. Before: a declined meeting could show as the next one.

## 92. The list of kinds (Mac 0.15)
- Set up keys: the field "What it does" is a button that opens a list with a search field on top and the 42 kinds under 8 coloured headings: Open, Type and press, Music and sound, Time, At a glance, On the Mac, Moving around, Nothing. Before: one long menu of 42 lines. Since 0.16 there are 45 kinds (`breath` and `bar` under Time, `often` under Open; `KindGroups`).
- Typing filters the list, by the kind's name and by a few other words (for example "countdown" finds Timer). Return takes the first one shown. Escape closes the list.

## 93. Drop it on a key (Mac 0.15)
- In Set up keys, an app, a file or a folder dragged from the Finder, or a web address dragged from the browser, dropped on an EMPTY key makes the key and opens it for editing: an app key with the app's icon and name; a file or folder key named after it; a link key named after the website.
- A key that already does something is never replaced by a drop. Command-Z takes the drop back (one undo step).

## 94. Raycast commands and links (Mac 0.15)
- Settings, new part "Raycast and links". A folder "Raycast" beside the keys file holds one small command file per key that has words and does something (not Back, folders or page keys): `deck-<key id>.sh`. The folder is written again whenever the keys change. Button "Show the folder". Raycast needs the folder once: Settings › Extensions › Script Commands › Add Directories. The commands are listed under "Deck Mate · <page group> › <page>".
- Link forms: `amsdeckmate://press?key=<id or words>&pass=<pass>` (optional `&hold=1` for the long press; since 0.20 optional `&twice=1` for the double press, section 141), `amsdeckmate://show?group=<name>&pass=<pass>`, `amsdeckmate://keys?pass=<pass>` (show or hide the keys on screen).
- Every link needs this Mac's own pass: a random word made on this Mac, kept in UserDefaults `linkPass`. A link without it, or with a wrong one, does nothing.
- A pressed key acts wherever it sits; the keys on screen and the box do not move, except for a "Switch page group" key. Quit all apps, Empty the bin and Eject all disks always ask first, also when "Ask first" is off. Since 0.27 a press by link still asks in a window on the Mac, as before (section 151).
- UserDefaults `linksOff`: switches the whole thing off; the folder is then removed.

## 95. Box wake-up and diary (Mac 0.15)
- After the Mac or its screen wakes, the brightness and all 15 pictures are sent again (before: nothing was re-sent, so a box that went dark could stay dark).
- The box diary also notes the end of the box's serial number, the first picture sent (its size, sent or not) and the first key heard (which place, down or up), and says what to do if no key press shows up. Not yet tried on the real box.

## 96. Link version 8 (Mac 0.15, iPhone and iPad 0.17)
- `PhoneLink.currentVersion` is 8. New messages: `some` (only the keys that look different, so a running timer, stopwatch or focus round sends one small picture a second instead of all fifteen, about 300 KB), `ping` (the device, every 5 seconds) and `pong` (the Mac's answer).
- iPhone and iPad 0.17: when nothing at all arrives for 12 seconds, the app stops saying Connected and looks for the Mac again; the dark "Mac asleep" screen is kept as it was. A tap while it looks says "Looking for your Mac". "Update AMS Deck Mate on your Mac" only shows when the Mac was reached and did not answer two tries in a row; "Ask again" and coming back to the app restart the count.
- Mac 0.15: closes the line of a device it has not heard from for 20 seconds.
- With app 0.16 and Mac 0.15, or app 0.17 and an older Mac, everything works as before. No screen was moved or redesigned.

## 97. PARAGON's file is read in the background (Mac 0.15)
- `GlanceWatch.readParagon` reads `widget-snapshot.json` on its own queue (`paragonQueue`), one read at a time, and hands the result to the main thread. Before: the read ran on the main thread at the start, and the first read by a new build makes macOS ask "would like to access data from other apps"; the whole app stood still (no menu, no keys, no iPhone link) until that question was answered. Now the app works while the question is open, and the PARAGON keys fill in once it is allowed.
- A press of the Inbox or Next task key uses the snapshot already read (`paragonShot`); it never reads the file on the main thread.
- Raycast's commands (section 94) are also written once at the start, not only after the first change to the keys.

## 98. Breathing pacer key (Mac 0.16)
- `ActionType.breath` (`BreathKeys`, `Pacer.swift`); heading Time in `KindGroups`. `target` = "in-out-breaths", for example "4-6-6" (`BreathKeys.target`, `setting`). Rhythms offered (`BreathKeys.rhythms`): 4 in · 6 out (the default `standard`), 4 · 4, 5 · 5, 4 in · 8 out. Breaths (`counts`): 6 (default), 10, 20. Anything odd reads as the standard.
- Idle: the key's drawing and `idleWords` "Breathe". A press starts a round, a second press stops it (`BreathKeys.pressed`). While it runs, a white rounded column fills from the bottom while breathing in and empties while breathing out; icon prefix `bar:` (`barPrefix`, `level`); small words `inWords` "Breathe in" and `outWords` "Breathe out". Colour: green (media). Redrawn once a second.
- After the last breath the key returns to idle: no sound, no "Done", no numbers. The run is kept in memory only. Shows on the box, on screen and on the iPhone and iPad (the Mac draws it). The Mac asks nothing.

## 99. Progress bar key (Mac 0.16)
- `ActionType.bar` (`BarKeys`, `Pacer.swift`); heading Time. `target` = "place/count", for example "2/5" (`BarKeys.target`, `parse`): this key is part 2 of 5. Several bar keys side by side make one bar; each part's share of the whole is `BarKeys.share(place:of:progress:)`.
- What the bar follows (`BarKeys.now`): the whole focus round that runs (purple); else the timer that ends last (amber); else nothing, and the parts are empty (dark, thin outline). A part is redrawn only when its whole percent changes (icon prefix `fill:`, `percent`).
- Set up keys, with a bar key picked: the button "Fill this row with the bar" (`BarKeys.filledRow`): the EMPTY places of that row become bar parts numbered 1…n; a key that is there is never replaced.

## 100. Often used key (Mac 0.16)
- `ActionType.often` (`OftenKeys`); heading Open. `target` "1" to "5" (`number`; the editor says "1 (most)", 2, 3, 4, 5). Shows the picture and words of the key it stands for (`showing`); a press presses the real key and the press is counted for the real key (`counted`). Unfilled: the key's drawing and `notYet` "Not yet".
- Ranking (`OftenKeys.ranked`): keys pressed within the last `KeyUse.quietDays` (30) days, ordered by their total count (`KeyUse` keeps only the total and the last press). Left out: folders, Back, page keys, page group switches, other often used keys and keys that only show something.
- Button "Add an “Often used” folder" (under "Add an “Open apps” folder"): a folder (`OftenKeys.folder`) with Back and five often used keys, opened by a folder key "Often used" on the first free place; a full page says so and changes nothing.

## 101. PARAGON "Now on my plan" (Mac 0.16)
- `ParagonKeys.What.plan` (title "Now on my plan", short title "My plan", drawing `app-calendar`); `shows` is true. Read from the `plan` list in PARAGON's little file (blocks with a name, a start and an end).
- During a block: large "14:30" (the end), small "until <name>". Otherwise: the next block's start large, its name small. Nothing more planned: "Free" and `nothingPlannedWords` "Nothing more planned". A press opens Today in PARAGON. Colour: purple like the other PARAGON keys.

## 102. Timers in whole minutes, one softer sound (Mac 0.16)
- Timer and focus keys (`TimerKeys`, `FocusKeys`): more than 60 s left shows "21 min" ("75 min" from an hour); exactly 60 s "1:00"; only in the last minute seconds, "0:59". Focus keeps the step's name in the small words. The stopwatch keeps its seconds. The end, the sound and "Done" are on time. A 25-minute timer changes its picture 84 times instead of 1,500.
- A timer's end plays "Glass" once at volume 0.6 (before: twice, 1.2 s apart). Focus rounds play no sound in Deck Mate; PomoTimer plays its own.

## 103. Wrong input said at once (Mac 0.16)
- Link key (`LinkText.kind`, `SetupLane.swift`): text that is neither a file nor an address (for example it has a space) shows in red "This is not a web address or a file. Check it for spaces, or choose a file with the button." and the key counts as broken (the key's problem line is `badWords`, "This is not a web address or a file. It has a space or is not an address."). A bare name such as "example.com" gets a grey note that it opens as https://example.com.
- Town fields (Weather, World clock, Sunrise and sunset): on leaving the field, Return or Save, the town is looked up the way the keys do (Open-Meteo): red "Town not found. Check the spelling." or grey "Lisbon, Portugal". With no network nothing is shown.
- Spotify playlist: non-empty text that is no Spotify link shows in red "This is not a Spotify link. In Spotify choose Share › Copy link, then paste it here." (key problem "This is not a Spotify link"). Empty stays "No Spotify link yet".

## 104. New key from… (Mac 0.16)
- Rule `KeyFrom` in `SetupLane.swift`; the menu is built in `AppDelegate.swift`.
- Menu bar menu: up to three choices with their names: "App: <name>" (the app in front), "Link: <host>" (a copied web address; never a copy a password manager marked secret), "File: <name>" (the file opened last; only offered while a "Recent file" key exists somewhere). Nothing to offer: a grey "Nothing to make a key from yet".
- The key goes on the first empty place of the page showing now. Command-Z in Set up keys takes it back. A full page says "This page is full. … Nothing was changed."

## 105. The deck suggests a key (Mac 0.16)
- Settings › Key use, one calm card on top: "A key for <App>?" with "You used it on 9 of the last 14 days and it has no key.", a full-colour "Add a key" (says where it went: "Added as key N on …") and a quiet "Not this one" (remembered for good).
- Rule (`AppDays` in `SetupLane.swift`; `window` 14 days, `atLeast` 5): the app used on the most days; never an app that has a key (`appsWithKeys`), is a favourite or has its own page group; never Deck Mate or the Finder. Counted in `apps.json` beside the keys file (days only; `SetupLaneViews.swift`). No badge or notification anywhere.

## 106. Save as PDF (Mac 0.16)
- Set up keys › All pages: the button "Save as PDF…" (`KeysPDF.save`): every page group with its pages as small pictures and names on A4 pages with page numbers. Suggested name "Deck Mate keys.pdf"; the file opens afterwards.

## 107. Darker amber and green (Mac 0.16)
- Amber 0.73/0.47/0.06 became 0.62/0.38/0.04 (contrast with white 3.63 to 5.04). Green 0.18/0.61/0.31 became 0.14/0.52/0.26 (3.53 to 4.68). The Settings buttons use the same green. Headings are unchanged. Section 4 is corrected by this. On the phone the sample green tile is darker the same way; the phone has no amber tile.

## 108. Hours for a page group (Mac 0.16)
- Fields `hoursOn`, `hoursFrom`, `hoursTo` (minutes since midnight; default 06:00 to 09:00; the time may pass midnight) on a page group. Set up keys, page group column under "Use with apps": the tick "Show at these hours" and from/to. Grey words: "In these hours it shows instead of the default page group, for apps that have no page group of their own. An app’s own page group, and one you picked by hand, always stay."
- `Navigator.profile(forApp:in:now:)` takes the first page group whose hours include `now` instead of the default one. Looked at when the front app changes, once a minute and at wake. "Duplicate page group" does not copy hours.

## 109. Evening dimming of the box (Mac 0.16)
- Fields `eveningDim` (off by default), `eveningFrom` (21:30), `eveningTo` (07:00) and `eveningBrightness` (5 to 100, default 20) in the keys file; rule `BoxEvening` (`within`, `brightness(for:minute:)`). Settings › The box, under Brightness: the tick "Dim in the evening", "From 21:30 to 07:00" and the slider "Evening brightness".
- Looked at once a minute, at start, at wake and when a setting changes. Untested with the box at hand.

## 110. Actions for Apple's Shortcuts app (Mac 0.16)
- `DeckIntents.swift`: `PressDeckKeyIntent` ("Press a Deck Mate key"; the key is picked from a list of keys that have words and do something, subtitle "page group › page"), `ShowDeckGroupIntent` ("Show a Deck Mate page group", no lock) and `ToggleDeckKeysIntent` ("Show or hide the Deck Mate keys on screen").
- "Quit all apps", "Empty the bin" and "Eject all disks" always ask first (since 0.27 still in a window on the Mac, section 151). With Settings › Raycast and links off the actions fail with "Pressing keys from outside is switched off. Switch it on in AMS Deck Mate: Settings › Raycast and links › “Keys can be pressed from Raycast and by link”." Not yet tried from the Shortcuts app.

## 111. Ready-made page group "My AMS apps" (Mac 0.16)
- The + in Set up keys offers "My AMS apps – 12 link keys": Tidy Bar (show or hide, show, hide, arrange), Shopping (scan, trip), PARAGON (Inbox, Today, Overdue, Review, Plan), Seedboard (opens the app). Left out for lack of a link: PARAGON start and close the day, Shortcut Overview, Apps Overview. Same rules as the other ready-made groups (0.10): nothing you have is changed; Undo takes it back.

## 112. Keychain for allowed phones (Mac 0.16; iPhone and iPad 0.18)
- Mac: the secrets of allowed iPhones moved from the app's settings into the Mac's Keychain, service `com.schabbauer.AMSDeckMate.pairedPhones`, one item per phone (`PairedKeychain.swift`); the names stay in the settings. They move over by themselves and no password window shows; if the Keychain cannot be used the secret stays where it was and the box diary notes it. "Forget" removes the item. Not proven across a future re-signed build.
- iPhone and iPad: the pairing secret moved into the Keychain, this device only, not synced (`MacKeyStore`, service `com.schabbauer.AMSDeckMatePhone.macKeys`); it moves by itself with no new Allow; "Forget this Mac" removes it.

## 113. Failed save, pictures in the iCloud copy, format number 3 (Mac 0.16)
- A failed save is told once per run of failures: "The last change could not be saved" / "The last change to your keys could not be saved. Your keys keep working, and Deck Mate tries again with every change." It goes into the diary; the next good save clears it.
- The weekly iCloud copy also holds the key pictures: the folder "Pictures" in the iCloud folder, only new or changed files. Missing pictures come back, never over an existing one, with "Bring back an earlier state" from an iCloud copy, the self-repair from iCloud and the start on a new Mac. Settings › Where your setup is kept: "Apart from the weekly copy in iCloud Drive, which holds the keys and their pictures, nothing leaves the Mac."
- A restore does NOT bring back: key-use counts, counters, stopwatches and a running focus round, allowed iPhones, the locked page group, window places, recent apps, switch states, and the Settings choices kept outside the keys file.
- `Deck.currentVersion` is 3 (was 2), because page groups can have hours and the box an evening brightness. Never lowered. An older Deck Mate keeps saying at its start that the file is from a newer one.

## 114. Scripts, closing and quitting (Mac 0.16)
- Every script the app runs (dark mode, mute, Spotify, the Finder's bin, eject) has a 5-second limit and runs away from the main work; the Finder's "empty the bin" gets 60 s so its own question can be answered. Spotify, the Finder and the calendar no longer wait behind each other. The Mac's volume for the iPhone's music plate is read directly, not by a script every 5 seconds.
- The red close button of Set up keys asks "Save the changes to this key?" (Save, Don't save, Cancel keeps the window open) when a key is half edited.
- Typed text is cut at whole characters (`SafetyLane.pieces`), so emoji stay whole, and a long text no longer holds the app up. Quitting waits at most 1 second for a box that does not answer.
- If Control-Option-D belongs to another app, Settings › Keys on screen says in orange: "Control-Option-D is used by another app, so it does not work here. Use the menu bar icon to show the keys."

## 115. Cancel is the Return key (Mac 0.16)
- In "Delete the page group", "Delete page", "Bring over" (Elgato) and the questions before "Quit all apps", "Empty the bin" and "Eject all disks" (`SafeAsk.swift`), Return and Escape both cancel; the action needs a click. Until 0.15 Return did the action in the three Mac questions.

## 116. Small repairs (Mac 0.16)
- A failed Shortcut is told like any failed press: "The Shortcut “X” was not found" (or "… did not finish" / "… could not be started").
- A Raycast key whose command is no longer on this Mac shows a red corner and "This Raycast command is not on this Mac" (before: nothing happened; old wording "The Raycast extension is not installed"). Raycast's own commands, scripts and AI links are never marked.
- Weather: a temperature older than 2 hours turns the key grey-blue and says "As of 14:20". Album cover: a failed look-up is tried again at the next change. A town's time zone that the town search did not give is no longer stored (before: the Mac's own zone was kept).

## 117. Keys that rest, checks that pause (Mac 0.16)
- One clock wakes only when a key needs a new picture (`Pacer.swift`, `wake`; `shortest` 0.05 s, `unseen` 60 s). Seconds tick only when the Mac's page now has a timer, focus, stopwatch, breathing or bar key (`showsSeconds`), or an iPhone or iPad is connected; otherwise once a minute and at a timer's end. App names are remembered instead of being looked up for every picture (cleared when an app starts or quits).
- The check every 4 seconds (may it press keys, does Elgato's app run) and the 5-second look for the music plate pause while the Mac's screen sleeps, and run once at wake.

## 118. PARAGON format check (Mac 0.16)
- PARAGON's little file may carry a format number (missing = 1). A number higher than `ParagonKeys.knownFormat` (1) makes every PARAGON key and "Due today" show "–" and "Update Deck Mate". PARAGON itself is not changed yet: it needs one line for the format number in its next build (pick 52 waits for that).

## 119. iPhone and iPad 0.18 (build 23)
- A note about a key that did NOT work always shows, also with "The note on what a key did" off (above the keys on an iPad; over the top of the left panel on an iPhone on its side). Line under the switch: "A key that did not work always shows its note, also when this is off."
- A tap that shows the keys while the Mac sleeps keeps the screen awake until 2 minutes after the last touch. A line lost while "Mac asleep" with none back within 10 minutes: "Looking for your Mac…". Waiting for Allow: after 30 s "Nothing yet? Wake your Mac and look for the window “… wants to use your keys”." and a full-colour "Ask again".
- Settings: Favourites row, Music button, Mac at a glance and the navigation picture moved into the Showing card; the long-press note is in the Touch card; "Swipe up or down changes page group" (was "profile").
- While the resting clock shows, the screen dims to a quarter of the brightness (never below 5 %), restored on a tap, at the end of the clock and when the app is not active; keys are not drawn while resting. Settings › Clock: "Rest sooner in the evening" (off by default; `PhoneEvening`, from 21:30 to 07:00, may pass midnight): inside it the resting clock comes after 1 minute without a touch, also when Resting clock says Never.
- Looking for the Mac backs off (`PhoneBackoff`): 1, 2, 4, 8, 15, then 30 s between failed tries (before: every second for ever); back to 1 s after a line that worked, on coming to the front, "Ask again", "Forget this Mac" and when the Mac's offer newly appears.
- Works with Mac 0.16; the phone app 0.17 keeps working with Mac 0.16 and the phone app 0.18 with Mac 0.15. Nothing here was run on a device or simulator yet.

## 120. Comes back by itself: the keeper (Mac 0.16.1)
- **Why.** On 17 Nov 2026 a Mac restarted and did not open two menu bar apps of this family although "Open at login" was on: the Mac's own login list (`SMAppService.mainApp`) could not find them. Deck Mate relied on that list alone, so after such a restart the box, the keys on screen, the Raycast commands and the iPhone link stayed dead until the app was opened by hand.
- **The keeper.** While "Open at login" is on, the app keeps a second, independent start order with the Mac: the file `~/Library/LaunchAgents/com.schabbauer.AMSDeckMate.keeper.plist` (label `com.schabbauer.AMSDeckMate.keeper`). It runs the app's own program with `--keeper`; `RunAtLoad` is on; `KeepAlive` only after an unsuccessful exit (so a normal Quit stays closed); Aqua session; `AssociatedBundleIdentifiers` = the app, so the Mac lists it under the app's name. It opens the app at every login even when the Mac's list fails, and again if the app stops unexpectedly (measured on other apps of the family: within about a second; the Mac may wait up to 10 seconds). A Quit by the user keeps the app closed until it is opened or the next login. Switching "Open at login" off removes the keeper too. At every start the app checks the keeper is in place and writes it again if missing.
- **Hand-over.** An app opened by hand while "Open at login" is on hands itself over to the keeper (`Keeper.handsOver`): it closes and is opened again about a second later by the keeper, before it touches the box or the keys file. A link that opened the app in that moment (for example a Raycast command while it was closed) is not carried over; it must be pressed once more.
- **Only one copy.** If two copies start in the same moment (the login list and the keeper), `OneCopy.mustQuit` compares the start time, then the process number: the earlier one stays, the later one quits. Before, each saw the other and both quit, so none was left.
- **System Settings.** General, Login Items & Extensions: the app shows under "Open at Login" and under "Allow in the Background". Both must stay on. The first time the Mac may show "AMS Deck Mate added items that can run in the background".
- **Clean end.** When the Mac shuts down or an update stops the app (SIGTERM), the app ends as with Quit: the box is left tidy and the last changes are saved. Before, such a stop cut it off.
- **The remembered wish.** The setting `wantsOpenAtLogin` is the app's own note that the user wants "Open at login", apart from the Mac's list. The first time it takes what the Mac's list says.
- **Checks.** A copy started with `--checks`, `--data <folder>` or `--plain` never hands itself over to the keeper and is never the copy the Mac opens at login.
- **Where.** Rules in `Core/Sources/DeckMateCore/Keeper.swift` (`OneCopy.mustQuit`, `Keeper.plist`, `Keeper.handsOver`); app side in `App/Sources/Keeper.swift`; tests in `KeeperTests.swift` (section 14); script `Tools/install.sh` (section 15).
- **Settings line.** See section 12.
- **Proven live, 18 Nov 2026, without restarting the Mac.** A hard stop: the app was back in under 1 second. A second copy opened while one runs: the first stays. The start order forgotten and loaded again, as at login: the app starts with `--keeper`. A polite stop: stays stopped, exit code 0, and the keys file was saved on the way out (a safety copy first; 4 page groups, 17 pages, 149 keys before and after). Opened by hand: handed over. Under the keeper the iPhone link came up as before ("ready", "offered" in the box diary).
- **Check picture.** `--snapshots` now also writes `settings-mac-day.png` and `settings-mac-night.png` (Settings, "This Mac"), looked at by day and by night.
- **Not yet proven.** A real restart of the Mac with the keeper in place.
- The iPhone and iPad app is not changed (0.18, build 23).

## 121. Several pages at once (iPhone and iPad 0.19 build 24, Mac 0.17 build 26)
- **Later change.** Since 0.28 an iPad on its side has its own layout for it (section 133).
- **Purpose.** For using the iPhone or iPad without the Stream Deck box: more keys on one screen.
- **Switch.** Phone Settings, Showing, "Several pages at once". Off at first. Remembered on the device.
- **Layout.** Off: one page of 15 keys, as before. On: the iPhone shows 2 pages side by side (10 keys across by 3 down, 30 keys); the iPad shows 4 pages, two above and two below (60 keys). Each page has its own small name above it.
- **Which pages.** The first page is the page the device is on (as before). The others follow in the page group's order and it goes round: after the last page it continues with the first, so you see as many pages as fit (2 or 4), or fewer when the page group has fewer top pages. In a folder, the folder shows first and its own top page is not repeated. A page without a name shows as "Page 2", "Page 3" and so on. Folders are not shown as extra pages.
- **Tap.** A tap on any key does what that key does, as if it had been pressed on its own page. A key that opens a folder or another page moves the view: that page becomes the first one.
- **Swipe.** A sideways swipe moves one page on, as before.
- **Still shown.** The favourites row and the navigation picture show when they are on. The Stream Deck box, if plugged in, and the keys on the Mac's screen keep showing just the first page.
- **Link version 9.** The Mac understands link version 9: it sends the extra pages and carries out a tap on any of them. It needs the phone at 0.19 and the Mac at 0.17. With an older Mac the switch (Settings, Showing; its note says it needs the Mac at 0.17) says so and the phone shows one page as before; with an older phone the Mac talks as before.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.

## 122. Mark check, Mac (Mac 0.17)
- Keys window header: the three buttons read "Search", "Set up" and "Hide" (words, not pictures; Hide has no cross any more). The cross now means "remove" everywhere in the app (Set up keys).
- Set up keys: the two look-alike "+" buttons read "+ Page group" (beside "Page groups") and "+ Page" (after the page names).

## 123. Mark check, phone (iPhone and iPad 0.19) and "Signs in this app"
- The small lock, music and gear buttons have a tiny word under them: "Private", "Music", "Settings". The coloured link dot to the Mac has the word "Mac" under it; a tap explains its colours (green, amber, red).
- Both guides have a part "Signs in this app" listing every mark and colour that means something, each with its meaning: Mac guide (red corner, white dot, letter mark, white frame, lock, header words (Search, Set up, Hide), cross, "+ Page group" and "+ Page", warning, tile colours, grey-blue old number, link dot); phone guide (link dot colours, lock, music, gear, white dot, red corner, red note, amber battery line, page dots, navigation frame and ribbons, page names, app pill, moon, resting clock).
- How it works and What's new are updated in both apps (Mac guide `Guide.swift`, phone guide `PhoneGuide.swift`).
- Since Mac 0.32.1 and iPhone/iPad 0.40.1 the very first line of How it works is "Course: learn it with a practice screen" (identifier `guide-course`); it opens the app's course in the browser: https://claude.ai/artifact/RFvQk8n2gQ8UVPhzxoERP4.

## 124. Several pages at once: folders fill empty spots (Mac 0.17.1 build 27, iPhone and iPad 0.19.1 build 25)
- **Why.** Tried on an iPad: the page group "Notion" (2 top pages) showed just 2 small pages at the bottom, and "AMS Deck" (only the page Home plus folders) showed 1 page.
- **Rule.** The pages that show are the top pages of the page group, as in section 121. When there are fewer than the device shows (2 on an iPhone, 4 on an iPad), the page group's folders fill the rest, in their order in Set up keys. A folder that is itself the first page (the view is inside it) is not repeated. The rule lives on the Mac (it decides which pages it sends), so it needs the Mac at 0.17.1 and the phone at 0.19.1; with an older one it works as in section 121.
- **Example.** iPad with "AMS Deck": Home, Apps, Tutorials and Raycast, 4 pages (60 keys); before: Home only (15 keys).
- **Back key.** A Back key on a folder shown this way goes to the page the folder belongs to; that page then becomes the first page.
- **Bigger keys.** The phone arranges the pages in whichever way gives the biggest keys, counting the 5-by-3 grid of each page and the space left: 2 pages on an iPad sit one above the other, 3 pages may sit two above one. Before: always side by side (2) or two above and two below (4). Example: iPad with "Notion" (2 pages): keys about 75 points before, about 110 points now (about half as big again).
- **Unchanged.** The switch, the page names, tapping, swiping, the box and the keys on the Mac's screen (still just the first page). Link version 9 is unchanged.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.
- **Music button look.** The round Music button is always the light background with a green note; it no longer fills green while something plays. Its word under it says "Playing" while something plays and "Music" otherwise. Before: filled green while music played, a light green ring otherwise. (Section 123's word "Music" is now this word when nothing plays.)

## 125. Hide and show the navigation picture with a swipe (iPhone and iPad 0.20 build 26)
- **Version.** Before: iPhone and iPad app 0.19.1 (build 25). Now: 0.20 (build 26). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed and the link version is unchanged.
- **Where.** Only when the device is on its side (iPhone and iPad) and the navigation picture (section 29) can show: wider than tall, a Mac at 0.6 or newer, and the switch on.
- **Hide.** A finger on the navigation picture, swipe to the left. The picture follows the finger and slides off to the left, and the keys grow into the room it leaves, live, as the finger drags. On letting go it springs away by itself. Let go early (less than a third of the way, and no quick flick) and it springs back open.
- **Show.** When hidden, a thin purple tab stands at the left edge, as tall as the keys (on the iPhone only since 0.21, section 126; in 0.20 it ran the whole height of the left side there), with the word "Pages" running up it and a small grip mark. A tap on the tab, or a pull to the right, shows the picture: it follows the finger out again, the keys shrink back, and it springs into place. The tab's purple is the same purple as the ribbon of the page group you are in on the picture (section 45).
- **Keys.** A swipe on the keys themselves still changes pages, as before; only a swipe on the picture or the tab hides or shows it.
- **Same as the switch.** The swipe is the Settings, Showing, "Navigation picture" switch (`showMap`, section 29): it turns that switch on or off, so the state is remembered after the app closes, and the switch shows the same state.
- **Key size.** The keys take the freed width only when the width is what holds them back. Measured on an iPad Air 13 on its side (sample keys): without the favourites row 210 → 246 points; with the favourites row 178 → 178 (height-bound). iPhone 17 Pro on its side: 68 → 68 with the favourites row, 96 → 96 without (height-bound both ways). The map column is exactly as wide as the picture, or the 22-point tab, so the keys always get the rest.
- **iPhone only.** While the picture is hidden, the battery warning line and the note on what a key did (they normally sit above the picture in the left panel) move over the keys, at the top in the middle.
- **Texts.** What's new 0.20, How it works (parts "Settings" and "The navigation picture") and "Signs in this app" (new line for the "Pages" tab) are updated.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.

## 126. Favourites beside the "Pages" tab, round favourites (iPhone and iPad 0.21 build 27; gold ring since 0.29, section 134)
- **Version.** Before: iPhone and iPad app 0.20 (build 26). Now: 0.21 (build 27). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed and the link version is unchanged.
- **Where.** Only when the device is on its side (wider than tall), the navigation picture is hidden (section 125), and the favourites row is on (section 25) with at least one favourite set.
- **Column.** The favourites row moves into a column of five keys on the left, right next to the purple "Pages" tab, from top to bottom in the same order as the row (the first favourite at the top). The 15 keys then use three rows only and grow. When the picture shows again, the favourites go back to the row under the keys. The change is animated: it springs with the picture.
- **Round.** Favourites are round everywhere, in the row and in the column, so a round key always means a favourite and a rounded square is one of the 15 keys. Behaviour is unchanged: tap runs it, a long press runs the long-press action (section 24), the white dot and the red corner show as before.
- **Size in the column.** The favourites are smaller than the 15 keys: five of them fit the height of three keys.
- **Tab height.** Correction to section 125: the "Pages" tab is exactly as tall as the keys, its top and bottom in line with them, on the iPhone too. Before (0.20), on the iPhone it ran the whole height of the left side, from the top of the screen; the iPad was already as tall as the keys.
- **iPhone only.** The tab sits about 12 points closer to the screen's left edge, and the favourites column and the keys sit right next to it on the left. Before: the keys stood in the middle with a wide gap after the tab.
- **Key size.** Measured on simulators, sample keys, favourites row on, picture hidden. iPad: keys from about 179 to about 220 points, favourites about 128 points. iPhone: keys from about 68 to about 96 points, favourites about 54 points. (Section 125 gave the sizes of 0.20.)
- **Texts.** What's new 0.21, How it works (parts "The favourites row", "The navigation picture" and "Settings") and "Signs in this app" (changed "Pages" tab line, new line "Round key: a favourite") are updated.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.
- **Small buttons (0.21, his ask).** The music button has no background: only the music mark (22 pt iPad, 19 pt iPhone; since 0.27 inside a thin ring, section 132) in the Settings green with its word under it, like the lock. The gear is drawn at the same size as the lock and music marks (22 / 19 pt; was 30 / 24), so its line is as thin as theirs.

## 127. Bigger "Pages" word, the picture hides by itself (iPhone and iPad 0.22 build 28)
- **Version.** Before: iPhone and iPad app 0.21 (build 27). Now: 0.22 (build 28). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed and the link version is unchanged.
- **Bigger word.** The word "Pages" on the purple tab (section 125) is bigger and easier to read. Before: 12-point caption type on a tab 22 points wide. Now: 15-point type (subheadline, bold) on a tab 28 points wide. The keys keep their sizes, give or take a point or two.
- **Hides by itself.** Only with the device on its side and the navigation picture showing: when nothing on the screen has been touched for one minute (since 0.23 the quiet time is a choice, see section 128; 1 minute stays the starting choice), the picture slides away by itself, with the same spring as a swipe (section 125). The favourites move into the column and the keys grow, exactly as when the picture is swiped away (section 126).
- **Touch restarts the minute.** Any touch anywhere on the screen starts the minute again.
- **Bring it back.** Tap or pull the "Pages" tab: the picture shows again, and it hides again after the next quiet minute.
- **New switch.** Settings, Showing, right under "Navigation picture": "Hide the picture after a minute" (on at first; renamed "Hide the picture by itself" in 0.23, section 128). Off: the picture stays until it is swiped away.
- **Same switch as the swipe.** Hiding by itself turns the same "Navigation picture" switch off as the swipe does (section 125). After it has hidden itself that switch shows off, and the picture stays hidden after the app is closed until it is brought back.
- **Texts.** What's new 0.22, How it works (parts "The navigation picture" and "Settings") and "Signs in this app" (the "Pages" tab line) are updated.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.

## 128. The "Pages" tab nudges, the quiet time is a choice (iPhone and iPad 0.23 build 29)
- **Version.** Before: iPhone and iPad app 0.22 (build 28). Now: 0.23 (build 29). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed and the link version is unchanged.
- **Nudge.** When the navigation picture hides by itself (section 127), the purple "Pages" tab nudges twice: it moves a little to the right and back, two times, and its purple turns lighter for a moment. The whole thing takes about 1.5 seconds. No glow, no sound. It shows where the picture went.
- **Not on a swipe.** When the picture is swiped away by hand (section 125), the tab does not nudge. Only hiding by itself does.
- **Quiet time is a choice.** Settings, Showing, under the switch: a choice "After" with 30 seconds, 1 minute or 2 minutes. 1 minute is the starting choice, as in 0.22 (section 127, where the time was fixed at one minute).
- **Only while on.** The choice shows only while the switch is on.
- **Switch renamed.** The switch "Hide the picture after a minute" is now called "Hide the picture by itself" (on at first, as before). Off: the picture stays until it is swiped away.
- **Unchanged from 0.22.** Any touch anywhere on the screen starts the quiet time again; the "Pages" tab (tap or pull) brings the picture back; hiding by itself turns the "Navigation picture" switch off, like a swipe.
- **Texts.** What's new 0.23, How it works (parts "The navigation picture" and "Settings") and "Signs in this app" (the "Pages" tab line) are updated.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.

## 129. Bigger keys with the picture hidden, page groups on the "Pages" tab, a soft tap feel (iPhone and iPad 0.24 build 30)
- **Version.** Before: iPhone and iPad app 0.23 (build 29). Now: 0.24 (build 30). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed and the link version is unchanged.
- **Heading steps aside (iPhone only).** With the iPhone held on its side and the navigation picture hidden, the heading line over the keys (page group · page, for example "Default · Page 1", with the coloured link dot) is not shown, so the keys get its height too. Keys: 96 to 106 points (placeholders, to be filled in after measuring on the simulator).
- **Link dot.** It moves to the top of the narrow column beside the keys (the column with the Mac's app, the lock, the music button and Settings). A tap still says in words what its colour means (section on the link dot, 0.19).
- **Page dots and name.** The page dots under the keys still show which page you are on. The page group's name shows again when the picture comes back.
- **iPad.** No change: the heading stays.
- **Page groups on the "Pages" tab.** A long press (about half a second) on the tab opens a small list of your page groups. A tap on one jumps straight to its first page, without opening the picture. The group you are in says "(here)" after its name. A plain tap on the tab still brings the picture back (section 125).
- **Soft tap feel.** A light buzz when the picture snaps away or comes back by your own swipe, pull or tap on the tab. It follows the switch "Tap buzz" (Settings, Touch; an iPad has no buzz). No buzz when the picture hides by itself (section 127).
- **Texts.** What's new 0.24, How it works (parts "The navigation picture" and the iPhone-on-its-side part) and "Signs in this app" (the link dot and the "Pages" tab lines) are updated.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.

## 130. Page group name and a hint on the "Pages" tab (iPhone and iPad 0.25 build 31)
- **Version.** Before: iPhone and iPad app 0.24 (build 30). Now: 0.25 (build 31). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed and the link version is unchanged.
- **Name on the tab (iPhone).** With the iPhone held on its side and the navigation picture hidden (the heading line has stepped aside since 0.24, section 129), the purple "Pages" tab also shows the name of the page group you are in: under the word "Pages", running up the tab like it, in caption size and lighter white. A long name is shortened with "…". So you still see where you are without the heading.
- **iPad.** No change: the iPad keeps its heading, so its tab shows only "Pages".
- **Hint "Hold for groups".** Small purple words under the bottom of the "Pages" tab. They say that holding the tab opens the list of page groups (section 129).
- **When the hint shows.** For 8 seconds each time the tab appears (the picture hidden by a swipe or by itself). Only the first 3 times. Never again once the list has been used (the tab held and a page group picked).
- **Texts.** What's new 0.25, How it works (part "The navigation picture") and "Signs in this app" (the "Pages" tab line and a new line for the hint) are updated.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.

## 131. Swipe for page groups on the "Pages" tab, brighter hint at night (iPhone and iPad 0.26 build 32)
- **Version.** Before: iPhone and iPad app 0.25 (build 31). Now: 0.26 (build 32). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed and the link version is unchanged.
- **Swipe on the tab.** While the navigation picture is hidden, a swipe up or down on the purple "Pages" tab goes to the next (up) or the previous (down) page group, the same as a swipe up or down on the keys. It lands on the same page as the swipe on the keys does.
- **Same switch.** It follows the Settings switch "Swipe up or down changes page group" (card Touch, identifier "swipeProfiles", stored as "swipeProfiles", on at first). Off there, off on the tab too.
- **Buzz.** A soft buzz goes with each change, following the switch "Tap buzz" (Settings, Touch).
- **Name on the tab.** On an iPhone held on its side the group name on the tab (section 130) changes with the swipe. An iPad's tab shows only "Pages".
- **Unchanged.** A plain tap on the tab still brings the picture back; holding about half a second still opens the list of page groups (section 129); a swipe to the left or right on the tab still pulls the picture out.
- **Hint at night.** The hint "Hold for groups" (section 130) stays the tab's purple by day; with a dark background it is a lighter purple, so it reads well on the dark iPad screen. Its timing (8 seconds, first 3 times, never after the list was used) is unchanged.
- **Texts.** What's new 0.26, How it works (part "The navigation picture") and "Signs in this app" (the "Pages" tab line and the "Hold for groups" line) are updated.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.

## 132. Music button: note in a thin green ring (iPhone and iPad 0.27 build 33)
- **Version.** Before: iPhone and iPad app 0.26 (build 32). Now: 0.27 (build 33). It works with the Mac app as it is (Mac 0.17.1); no Mac update is needed and the link version is unchanged.
- **Before (0.21 to 0.26).** The music note stood alone, with no ring and no fill, 22 pt on the iPad and 19 pt on the iPhone. (Earlier still: a filled green circle, then a light green circle, section 123 and 0.19.1 to 0.20.)
- **Now.** The note sits inside a thin green ring: a 1-pt line in the Settings green at half strength (colour "settings", opacity 0.5), never filled, the same by day and by night, and the same whether music plays or not. Ring 30 pt across on the iPad, 26 pt on the iPhone. The note inside is 18 pt on the iPad and 16 pt on the iPhone (before 22 / 19).
- **Unchanged.** The word under the button: "Music", or "Playing" while something plays. A tap opens the music plate (section 28). Places: bottom left on an iPad on its side, the edge column on an iPhone on its side, top right when held upright. The lock and the gear keep their look (0.21).
- **Sign.** One meaning only: note in a thin green ring = Music. No other mark in the app uses a ring for something else.
- **Texts.** What's new 0.27, How it works (parts "Settings" and "The Mac at a glance and the music button") and "Signs in this app" (the music line) are updated.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.

## 133. Biggest keys: iPad on its side with several pages at once (iPhone and iPad 0.28 build 34; favourites in a gold ring since 0.29, section 134)
- **Version.** Before: iPhone and iPad app 0.27 (build 33). Now: 0.28 (build 34). It works with the Mac app as it is (Mac 0.17.1, build 27); no Mac update is needed and the link version is unchanged.
- **Aim.** The owner's words: keys as big as possible is priority one; nothing may be hidden; the extras stay in sight but small. He picked "layout 5" from a picture.
- **When.** Only an iPad held on its side (wider than tall) with the Settings switch "Several pages at once" on (section 121). Unchanged: the iPhone (one page already fills its height), an iPad held upright, an iPad on its side with the switch off, the Mac app and the link version.
- **Before (0.27).** A large heading on top; the "Pages" tab or the navigation picture at the left; the 4 pages two above two; the favourites row under them; a bottom bar with Settings / Music / Private and the Mac's app pill. On an iPad mini the keys were about 50 pt and the right 40 % of the screen was empty.
- **Now: pages.** The pages fill the screen, two above two, each with its name above it (name height 16 pt, gap 14 pt between pages). The keys stay square: about 93 pt on an iPad mini (before about 50), about 114 pt on a 13-inch iPad.
- **Now: favourites.** The five round favourites (section 126) stand in one more column at the right of the pages, exactly as big as the keys, under the small word "Favourites": three beside the upper pages, two beside the lower pages.
- **Now: "Pages" button.** In the sixth place of that column, under the two lower favourites. A square as big as a key, not filled: card-coloured, purple frame, the purple word "Pages" and the name of the page group under it. A tap opens the navigation picture (section 29) as a small plate over the keys; a tap on a page there goes to it and the plate closes. A hold opens the list of page groups (section 129). The "Pages" tab at the left edge (sections 125 to 131) and the picture beside the keys are not used in this layout. Since 0.30 (section 136) the picture can also be pulled in from the left edge.
- **Now: the thin line.** Everything else is one line 30 pt high under the keys. Left: the green link dot with the word "Mac" beside it and the Mac's app pill. Middle: the heading (page group · page) in small bold type. Right: Settings, Music and Private, each a small mark with its word beside it (before: under it). The Music note keeps its thin green ring, 26 pt here (section 132).
- **Not shown here.** No page dots and no big clock (no free room; the page names above the pages show where you are). The note on what the last tap did, and the battery warning, float for a moment at the top over the keys.
- **Two pages only.** A page group that shows two pages: the pages stand side by side and the favourites plus the "Pages" button stand in a row under them (six places), because that gives bigger keys.
- **No favourites.** Favourites switched off or none set: no extra column; the "Pages" button is a small purple-framed button in the thin line.
- **Swipes.** On the keys as before: sideways = pages, up or down = page group. Since 0.30 (section 136) a swipe that starts within 32 pt of the left edge pulls the navigation picture in instead.
- **Rule in Core.** `BigKeys` in `Core/Sources/DeckMateCore/MapSwipe.swift`: `BigKeys.plan(width:height:gap:pages:favourites:)` returns across, down, the key side and where the extras go (column, row or none). Constants: between = 14, nameHeight = 16, lineHeight = 30.
- **Tests.** One data test `BigKeysTests`; one screen test `testBigKeysOnItsSide` (identifiers `severalPages`, `favouritesColumn` or `favouritesRow`, `pagesKey`, `pagesPlate`, `bigKeysLine`).
- **Signs.** New: the purple-framed square "Pages" = opens the picture of all pages; hold = page groups. It is the same "Pages" as the purple tab (same colour, same word, same two ways to open the picture and the list), in a layout where the tab is not used. A round key is still a favourite.
- **Texts.** What's new 0.28, How it works (parts "Settings", "The navigation picture", "Several pages at once", "The favourites row", "The Mac at a glance and the music button") and "Signs in this app" are updated.
- **Not yet proven.** Nothing here was run on a real iPad.

## 134. Favourites in a gold ring (iPhone and iPad 0.29 build 35)
- **Version.** Before: iPhone and iPad app 0.28 (build 34). Now: 0.29 (build 35). It works with the Mac app as it is (Mac 0.17.1, build 27); no Mac update is needed and the link version is unchanged.
- **Aim.** The owner wanted the favourites to stand out. He picked option 3 of 4 from a picture: "gold ring each".
- **Before (0.28).** The favourites were round keys (section 126) with nothing round them. The small word "Favourites" over the column of the big-keys screen (section 133) was grey.
- **Now: ring.** Every favourite has a thin gold ring outside its key: line 2 pt, or 1.5 pt when the favourite is smaller than 70 pt; the ring stands 3.5 pt outside the key. The keys keep their size; the ring uses the room between the keys. An empty favourite place has the ring too.
- **Where.** Wherever favourites show: the column and the row of the big-keys iPad screen (section 133), the favourites row under the keys (section 25), and the favourites column beside the keys (section 126), on iPad and iPhone.
- **Now: word.** The small word "Favourites" over the column is gold too.
- **Colour.** Gold is a new colour of its own for favourites: day about (0.79, 0.54, 0.05), night lighter (0.95, 0.75, 0.30); in code `PhonePalette.part("favourites")`. It is not the amber of the warning line or of "looking for the Mac".
- **Signs.** Changed: a round key in a gold ring = a favourite (stays in place on every page and page group). Gold means nothing else in the app.
- **Long press.** Not new (Mac 0.5, section 25): a favourite can have a long press, done by holding it half a second; set on the Mac in Set up keys, which draws a small dot on such a key. Mentioned in What's new 0.29 only.
- **Texts.** What's new 0.29, How it works (parts "The favourites row", "Several pages at once", "Settings") and "Signs in this app" are updated.
- **Not yet proven.** Nothing here was run on a real iPhone or iPad.

## 137. Fan keys last 10 minutes; Set up keys window (Mac 0.19)
- **Version.** Before: Mac 0.18 (build 28). Now: Mac 0.19 (build 29), 25 Nov 2026. Link version stays 9; keys-file format stays 3.
- **Before (0.18, section 135).** The Cool and Full keys posted `cool` or `full`; AMS Fan Menu kept the choice as long as its own "For" line said, and with its usual pick "Until I change" that meant for good, until another key was pressed.
- **Now.** Cool and Full ask for 10 minutes. `FanKeys.minutes = 10`; `FanKeys.wish("cool")` is `"cool:600"` (and `"full:600"`), the object of the distributed notification `com.schabbauer.AMSFanMenu.choose`. Automatic stays `"automatic"` with no time. After 10 minutes AMS Fan Menu gives the fans back to the Mac by itself and its choice goes to Automatic; the Automatic key then shows the filled switch mark (same state file and `changed` notification as in section 135). A second press on the same key sends the wish again, so the 10 minutes start afresh.
- **Words.** `FanKeys.keyWords`: on the key "Cool 10 min" and "Full 10 min" (before: "Cool", "Full"). Since 0.20 this is the wording of a key that is OFF; a key that is on shows the minutes left (section 140). `FanKeys.longWords`: in the picker of "Set up keys" and in the Raycast command names "Fans: Cool for 10 minutes" and "Fans: Full for 10 minutes"; "Fans: Automatic" unchanged.
- **Needs.** AMS Fan Menu 0.3.1 or newer (installed 25 Nov 2026). With an older AMS Fan Menu the Cool and Full keys do nothing (it does not understand the time).
- **Tests.** `FanKeysTests.testCoolAndFullLastTenMinutes`.
- **Signs.** None new; the switch mark keeps its meaning (filled = on, outline = off).
- **Set up keys window.** Before: 620 pt high, but the middle column had grown taller over the last versions, so the content was pushed up and down: the top of the left column (the first page group's name) and the first line of the right column were cut off under the title bar and the bottom line with Undo, Redo and Done was pushed out of the window. Now: the window is 1014 pt wide (before 1010: the three columns were 2 pt wider than their room) and up to 840 pt high. Rule `PagePlaces.windowHeight(screen:)`: 840, or the screen's usable height minus 32 pt for the title bar when that is less, never under 560 (on the owner's MacBook as its screen is set on 25 Nov 2026, 1312 x 848 pt with 821 usable: 789 pt, and the whole left column with five page groups fits without scrolling). Check hook, only in a copy started with `--checks`: the notification `com.schabbauer.AMSDeckMate.clickSetup` with "x,y" clicks inside the window (made inside the app, so it needs no permission). Everything starts at the top (`alignment: .top`), the bottom line is always in sight, and the left and the middle column each sit in a vertical scroll view, so a column that does not fit scrolls by itself. Data test `WidePagesTests.testDroppingAPageOntoAPlaceAndTheWindowHeight`.
- **Texts.** What's new 0.19, How it works (parts "Switch key (on or off)", "Set up keys").
- **Not yet proven.** The 10 minutes on real fans; the Stream Deck box.

## 138. Choose which pages show together (Mac 0.19; shown by iPhone and iPad 0.31)
- **Before.** The app alone decided which pages show with "Several pages at once" (section 121 and 124): the page you are on first (top left), then the next pages of the page group in order, going round, then the group's folders. A tap on a page in the navigation picture moved it to the top left and shuffled the other three.
- **Now.** In "Set up keys", left column, under each page group's settings: a box "Several pages at once" with four places numbered 1 to 4: 1 top left, 2 top right, 3 bottom left, 4 bottom right (an iPad on its side); an iPhone shows places 1 and 2. Drag a page or a folder from the row of pages above the keys into a place. Dropping on a taken place replaces it; dragging from one place to another swaps the two. The small cross in the top right corner of a taken place empties that one place (the same cross that takes an app away from "Use with apps" in the same column). The button "Let the app choose" empties all four places (everything as before); it shows only while a place is taken. A taken place shows the page as a small picture of its 15 keys with its name under it; an empty one is a dashed purple frame with "Drag a page here" and "The app chooses" under it; a place a dragged page is over gets a full purple frame. The page names in the row of pages are plain taps now (not buttons) so they can be dragged.
- **Drag rule.** `PagePlaces.page(dropped:in:)`: a dragged page carries `deckpage:` + its id, a dragged place `deckplace:` + 0 to 3; a page of another group, a dragged key or an empty place brings nothing. `DeckProfile.put(_:inPlace:)`: a page that already has a place swaps with the one that was here, so no page stands in two places; `DeckProfile.tidy` keeps exactly four entries. Data test `WidePagesTests.testDroppingAPageOntoAPlaceAndTheWindowHeight`.
- **Presses.** With places the first page shown need not be the page the device is on, so a key of ANY of the pages shown acts from the page it is drawn on (`PhoneServer.pressOnTile`; before, only pages 2 to 4 did).
- **Data.** `DeckProfile.places: [UUID?]`, 4 entries, `nil` = the app fills it. Missing in older files = all `nil` (keys-file format stays 3). A page or folder that no longer exists counts as empty. Each page group has its own. Saved with the keys.
- **Rule.** `Navigator.spread(at:count:in:)`. Placed pages always show in their places. Going to one of them (tap in the navigation picture, a folder key, Back) changes nothing on the screen except which one is the page you are on. Empty places are filled as before, starting with the page you are on (then following pages, then folders). When all places are taken and you go to a page that is not one of them, it shows in place 1 for the moment; your own page comes back there as soon as you go to one of your placed pages again.
- **Link.** The Mac to phone message `tiles(names:)` gained `at: Int?`: which of the pages shown is the page the device is on. Older apps ignore it. The link version stays 9.
- **Tests.** `WidePagesTests.testPlacedPagesStayInTheirPlaces`.
- **Signs.** New: the numbers 1 to 4 in the box mean the place on an iPad on its side (1 top left, 2 top right, 3 bottom left, 4 bottom right).
- **Texts.** What's new 0.19 (Mac) and 0.31 (phone), How it works (new part "Choose which pages show together"; "Several pages at once"), "Signs in this app".
- **Not yet proven.** On a real iPhone or iPad.

## 139. Switch 1 page / 4 pages, pull on the iPhone, blue name (iPhone and iPad 0.31 build 37)
- **Version.** Before: iPhone and iPad app 0.30 (build 36). Now: 0.31 (build 37), 25 Nov 2026. Works with Mac 0.19 (build 29); the blue name and the placed pages need Mac 0.19.
- **Switch on the screen.** Before: "Several pages at once" only in Settings, Showing. Now: on top of the navigation picture (section 29) sits a two-part switch: "4 pages" and "1 page" on an iPad, "2 pages" and "1 page" on an iPhone. The part in full purple is what shows now; a tap on the other part switches at once. It is in every form of the picture: pulled in from the left edge, in the plate of the "Pages" button, and beside the keys when one page shows. It does the same as the Settings switch (which stays; section 121). The keys keep their size (93 pt on an iPad mini with 4 pages).
- **Pull on an iPhone.** Before: with two pages side by side the iPhone had no navigation picture (the keys need the whole width). Now: the pull of section 136, as on the iPad: a finger from the far left edge to the right, the picture (320 pt wide) slides in over the keys, which dim. It goes away with a slide back to the left, a tap beside it, a tap on a page, or by itself after the quiet time set in Settings (section 127 and 128). A thin purple line at the left edge, halfway up, shows where to pull; a tap on it opens the picture too. A swipe that starts at the far left edge never changes the page.
- **iPhone with 2 pages: layout.** Before: on an iPhone on its side the two pages shared the box made for one page (ratio 5 to 4.1), beside the 200-pt panel that holds the navigation picture with one page and was empty with two; a key was 28 pt on an iPhone 17 Pro and the first page's name lay over the word "Mac". Now (`phoneWideKeys`): no panel; the pages fill the width by the big-keys rule `BigKeys.plan` (726 x 337 pt on an iPhone 17 Pro gives two pages side by side, 64-pt keys), the favourites and the "Pages" button stand in one row under them, as big as the keys; the heading line and the column in the strip beside the camera stay; the note on what a key did and the battery warning float over the top of the keys. Data test `BigKeysTests.testTwoPagesFillAnIPhoneOnItsSide`.
- **Pull on an iPhone: details.** `EdgePull.offered(bigKeys:phoneSideways:pages:hasPicture:)` says where the pull exists; the edge zone starts behind the strip beside the camera cut-out (`atEdge(startX:inset:)`, 32 pt + the left safe-area inset, 62 pt on an iPhone 17 Pro); the picture slides in behind that strip (`EdgePull.offset` with the inset added to the margin); the purple line (4 x 56 pt) stands just inside the safe area, between the strip and the first key. Data test `EdgePullTests.testThePullOnAnIPhoneWithTwoPages`.
- **Sample.** The `-sample` launch follows the switch (`LinkClient.setWide`, `sampleWide`), so it can be tried without a Mac.
- **Blue name.** With several pages at once each page has its name above its keys. The name of the page you are on is now blue and bold, the same blue as the frame round that page in the navigation picture; the other names stay grey. (Changed in 0.36, section 152: the names take the colour of their place and the page you are on is bold with a thicker frame.) It uses the `at` value of section 138 (Mac 0.19).
- **Placed pages.** The pages the owner placed on the Mac (section 138) show in their places.
- **Signs.** New: the purple two-part switch (full purple part = what shows now). Changed: the thin purple line now also on an iPhone on its side with 2 pages; the blue name = the page you are on (same meaning as the blue frame in the picture; since 0.36 the blue name is gone, section 152).
- **Texts.** What's new 0.31, How it works (parts "Several pages at once", "The navigation picture" pointer) and "Signs in this app".
- **Not yet proven.** On a real iPhone or iPad.

## 140. The minutes left on the fan key (Mac 0.20; shown by iPhone and iPad 0.32)
- **Version.** Before: Mac 0.19 (build 29). Now: Mac 0.20 (build 30), 25 Nov 2026. The Mac draws the keys, so the iPhone and iPad show the minutes by themselves (no change needed there). Needs AMS Fan Menu 0.3.1 or newer, as before; AMS Fan Menu itself was not changed.
- **Before (0.19, section 137).** The Cool and Full keys always read "Cool 10 min" and "Full 10 min", on or off.
- **Now.** The key of the choice that is ON shows what is left: "Cool · 8 min"; in the last minute "Cool · <1 min". Whole minutes, rounded up, the same count AMS Fan Menu shows. The key that is OFF still reads "Cool 10 min" or "Full 10 min" (what a press gives). A choice that is on without an end (set in AMS Fan Menu itself with "Until I change") reads just "Cool" or "Full". "Automatic" never shows minutes.
- **Redraw.** The key is drawn again when the minute changes, not every second. Deck Mate still looks at AMS Fan Menu's note every 2 seconds (section 135) and at once when Fan Menu says it changed.
- **Own title.** A fan key with a title of its own keeps that title; the live words only show on a key without a title (as before).
- **Signs.** Changed: the words on a fan key. "Cool · 8 min" on the key that is on = minutes left; "Cool 10 min" on a key that is off = what a press gives. The switch mark is unchanged.
- **Texts.** What's new 0.20 (Mac) and 0.32 (phone), How it works ("Switch key (on or off)"), "Signs in this app" (both).
- **Not yet proven.** The full 10 minutes counting down on the key.

## 141. Double press (Mac 0.20; iPhone and iPad 0.32)
- **Version.** Before: a key had its normal action and, since 0.5, a long press (`held`, section 24). Now: Mac 0.20 (build 30) and iPhone and iPad 0.32 (build 38), 25 Nov 2026, a third action: the double press.
- **Model.** One new optional field per key in the keys file: `twice` (an Action, like `held`). Missing or type "none" = no double press (every key at first). Files from before are read unchanged, the keys-file format stays 3, and none of the owner's keys was changed (no key of his has a double press yet). In code: `DeckKey.twice`, `DeckKey.hasTwice`, `DeckKey.action(long:twice:)`.
- **Set up keys.** Right under "Long press" at the bottom of the right column there is "Double press": the same list of things a key can do and the same fields as "Long press". A favourite can have one, and so can a key that only moves around (page, folder, page group).
- **Timing rule.** `TwicePress` (`Core/Navigator.swift`): two presses within a third of a second (0.33 s) are a double press. A key that HAS a double press waits 0.33 s after one press, to see whether a second follows, and then does its normal action. Every key without a double press acts at once, exactly as before. On the box and with the mouse the wait starts when the key is let go (a key with `held` already acts on release, section 24). A double press on a key without `twice` is two presses, one after the other, as before. A long press (0.5 s) still works on a key that has both.
- **Where it counts.** The box's keys, a click on the keys on screen, a tap on the iPhone and iPad (the 15 keys and the favourites; the Mac does the waiting, so an iPhone or iPad app 0.31 gets the double press too with Mac 0.20), the key's letter typed twice while the keys on screen take the keyboard, and links (below).
- **Links.** `amsdeckmate://press?key=<id or words>&twice=1&pass=<pass>` runs the double-press action at once, with no waiting (section 94; like `&hold=1`).
- **Key check.** The check for broken keys also looks at `twice`; its note starts with "Double press: " (like "Long press: ", section 24).
- **Sign.** New: a small white "×2" in a key's top right corner = the key has a double press. It sits to the left of the place of the long-press dot (the dot keeps its one meaning: hold). A key can show both. On the box, the keys on screen and the iPhone and iPad.
- **Texts.** What's new 0.20 and 0.32, How it works (Mac: "Keys on screen", "Set up keys", new part "Double press: a third action", "Press keys from Raycast and by link"; phone: "Settings" (Touch), new part "Double press", "The favourites row"), "Signs in this app" (both).
- **Not yet proven.** The double press on the real Stream Deck box (the owner is away until January 2027); a real finger double-tapping on a real iPhone or iPad with the real Mac.

## 142. What a key does, in words; the pointer note and the Explain button; link version 10 (Mac 0.20; iPhone and iPad 0.32)
- **Version.** Before: nothing said in words what a key would do. Now: Mac 0.20 (build 30) and iPhone and iPad 0.32 (build 38), 25 Nov 2026.
- **Rule.** `KeySays` (`Core/KeySays.swift`): new words for every kind of key, said as what it WILL do: "Opens Safari", "Presses ⌘N", "Fans: Cool for 10 minutes", "Goes to the page “Money”" and so on. Up to three lines per key: tap (on the Mac: click), hold (only when holding does something else, i.e. the key has `held` or acts on hold) and twice (only when the key has a double press, section 141).
- **Mac, the keys on screen.** Resting the pointer on a key for one second shows a small light plate over the other half of the keys that says "Click …", "Hold …" and "Twice …". Moving the pointer away, or a click, removes it. Nothing else about the keys on screen changed.
- **iPhone and iPad, the Explain button.** A new small button "Explain" (a hand-drawn question mark in a ring, with its word) stands with Settings, Music and Private: in the thin line under the keys on the iPad's big-keys screen, in the narrow column beside the keys on an iPhone held on its side, in the top line when held upright (on an iPad at the right, before Music; on an iPhone at the left, beside the Mac dot, because there is no room for a third button at the right). Settings, Music and Private keep their exact places; Explain is added on the side away from the screen's edge. Its own colour is pink (pink means Explain only on the iPhone and iPad).
  - Tap Explain: it turns filled pink (white on pink), every key gets a thin pink frame, and a plate says "Explain is on. Tap a key to read what it does — nothing is pressed. Tap Explain again to leave."
  - Tap a key or a favourite: nothing is pressed. The plate shows the key's words in bold and under them "Tap …", "Hold …" (when holding does something else) and "Twice …" (when it has a double press). Tap key after key. The plate stands at the top of the screen when the key is in the lower half, and at the bottom when the key is in the upper half, so it never covers the key.
  - Tap Explain again: the keys act again. It also ends when Settings opens or the app leaves the screen. It never ends by itself while the owner looks, so a tap meant for reading can never press a key.
  - Swipes (pages, page groups, the pull from the left edge, section 136) work as before while Explain is on.
  - The button only shows while connected to a Mac with 0.20 or later (the Mac sends the words).
- **Link version 10.** `PhoneLink.currentVersion` is 10 (was 9, section 96 and 121). The Mac sends the words of each shown key to a side at link version 10. Old and new work together: an iPhone or iPad 0.31 with Mac 0.20 gets the double press too (the Mac does the waiting) but has no Explain button; an iPhone or iPad 0.32 with a Mac before 0.20 shows no Explain button, because that Mac does not send the words. Keys-file format stays 3.
- **Signs.** New: a small white "×2" (section 141); on the iPhone and iPad a question mark in a ring with the word "Explain", pink = the Explain button, filled pink = Explain is on, and a thin pink frame round every key = Explain is on, a tap reads the key instead of pressing it. Changed: the words on a fan key (section 140). Unchanged: the small white dot = long press.
- **Texts.** What's new 0.20 and 0.32; How it works (Mac: new part "What a key says it does", "Keys on screen"; phone: new part "Explain", "Settings"), "Signs in this app" (both).
- **Not yet proven.** A real finger on a real iPhone or iPad with the real Mac.

## 143. The chip temperature key (Mac 0.21)
- **Version.** Before: Mac 0.20 (build 30); fan keys (section 135) only set the fans. Now: Mac 0.21 (build 31), 25 Nov 2026; iPhone and iPad stay 0.32 (build 38).
- **What.** A key that SHOWS the Mac's chip temperature live in whole degrees as words on its face, "Chip 56°", and opens AMS Fan Menu's large graph window on a press. It is a figure, not a state.
- **Model.** `ActionType.toggle` with `target` `fanmenu:chip` (`ChipKey.target`). Not `fan:` (that prefix means a fan choice, `FanKeys.isFan` is false for it). No new field, keys-file format stays 3; an older Deck Mate sees a switch with an unknown target. In Set up keys, "Switch (on or off)" has an eighth entry "Fans: chip temperature" (`ChipKey.longWords`), after the three fan choices.
- **Contract with AMS Fan Menu 0.6.** The file `~/Library/Application Support/AMS Fan Menu/now.json`, rewritten every 5 seconds while Fan Menu runs, a flat object: `time` (seconds since 1970), `chip` (degrees C, decimal), optional `hottest`, `graphics`, `battery`, `storage`, `case`, `power`, `fans`, `version`. Only `time` and `chip` are read.
- **Reading.** `ChipKey.degrees(file:now:)` (pure, bytes and `now` in): the chip rounded to whole degrees; nil when the file is missing or unreadable, has no `chip` or no `time`, or `time` is more than 30 seconds old (`ChipKey.staleAfter`). `AppModel.lookAtMac` (every 2 seconds, only while a chip key is in the deck) reads it and redraws only when the whole degree changes (`chipDegrees` -> `LiveKeys.chip`).
- **Words.** `ChipKey.keyWords`: "Chip 56°" or "Chip –" (en dash). A title of the owner's own is kept. `KeySays`: "Shows the chip temperature. Click: opens AMS Fan Menu's graphs."; done words "Opened the Fan Menu graph"; lists "Fans: chip temperature".
- **Press.** Posts the distributed notification `com.schabbauer.AMSFanMenu.openGraph` with no object (`ChipKey.openGraph`); opens Fan Menu first (1.5 s later) when it is not running; "AMS Fan Menu is not on this Mac" when not installed. No long press of its own. Key check: same note as a fan key.
- **Look.** Purple (switch), fan drawing (`app-fan`), NO switch mark (`KeyArt`), `action.quiet` always false.
- **iPhone and iPad.** The phone shows the picture and title the Mac sends and presses through the Mac, so it shows "Chip 56°" and works with no phone change; link version stays 10.
- **Signs.** New line in "Signs in this app": "Chip 56°" = a figure, "Chip –" = no fresh reading; the switch mark keeps its one meaning.
- **Tests.** `ChipKeyTests` (two small data tests).
- **Not yet proven.** With a real AMS Fan Menu 0.6; the Stream Deck box.

## 144. The fan speed key (Mac 0.22)
- **Version.** Before: Mac 0.21 (build 31); the chip temperature key (section 143) showed a figure from Fan Menu, but no key showed the fan speed. Now: Mac 0.22 (build 32), 25 Nov 2026; iPhone and iPad stay 0.32 (build 38). Build number raised in both places: `CFBundleVersion` (project.yml and `App/Config/Info.plist`) and `CURRENT_PROJECT_VERSION`.
- **What.** A key that SHOWS the speed of the faster of the Mac's fans live, in turns per minute, as words on its face, "Fans 1,650", and opens AMS Fan Menu's large graph window on a press. A figure, not a state; the twin of the chip key.
- **Model.** `ActionType.toggle` with `target` `fanmenu:fans` (`FanSpeedKey.target`). Not `fan:` (`FanKeys.isFan` is false for it) and not `fanmenu:chip` (`ChipKey.isChip` is false for it). `FanSpeedKey.isFanMenuFigure` is true for both figure keys (icon, key check, done words, no switch mark). No new field, keys-file format stays 3; an older Deck Mate sees a switch with an unknown target. In Set up keys, "Switch (on or off)" has a ninth entry "Fans: fan speed" (`FanSpeedKey.longWords`) after "Fans: chip temperature".
- **Contract with AMS Fan Menu 0.6.** The same `now.json` as section 143. Besides `time` it reads `fans`: a list of numbers, the current speed of each fan in turns per minute (0 = stopped), e.g. `{"time": 1795000000.1, "fans": [1590, 1648], "chip": 68.9}`.
- **Reading.** `FanSpeedKey.speed(file:now:)` (pure): the HIGHER of the fans, rounded to a whole number; nil when the file is missing or unreadable, has no `time`, has no `fans` or an empty list, a fan that is negative, not a number or 100,000 or more, or `time` is more than 30 seconds old (`ChipKey.staleAfter`). `AppModel.lookAtMac` (every 2 seconds) reads the file ONCE when either figure key is in the deck and hands the bytes to both readers; it redraws only when a shown figure changes (`fanSpeed` -> `LiveKeys.fans`).
- **Words.** `FanSpeedKey.keyWords`: "Fans 1,650" (`FanSpeedKey.grouped`: a comma between thousands, fixed, not the Mac's region; 980 reads "Fans 980"), "Fans off" when the speed is 0, "Fans –" (en dash) when nil. A title of the owner's own is kept. `KeySays`: "Shows the fan speed. Click: opens AMS Fan Menu's graphs."; done words "Opened the Fan Menu graph"; lists "Fans: fan speed".
- **Press.** As the chip key (`askChipGraph`): posts `com.schabbauer.AMSFanMenu.openGraph` with no object; opens Fan Menu first (1.5 s later) when it is not running; "AMS Fan Menu is not on this Mac" when not installed. Key check: same note as a fan key. No long press of its own.
- **Look.** Purple (switch), fan drawing (`app-fan`), NO switch mark (`KeyArt`), `action.quiet` always false.
- **Sample deck.** The built-in sample deck (page 4, place 9, next to the chip key) has one; the owner's keys file was not touched, no key was added to his pages.
- **iPhone and iPad.** Unchanged: the phone shows the picture and title the Mac sends and presses through the Mac, so it shows "Fans 1,650" with no phone change; link version stays 10.
- **Signs.** New line in "Signs in this app": "Fans 1,650" = the faster fan's speed, "Fans off" = all stand still, "Fans –" = no fresh reading; the switch mark keeps its one meaning.
- **Tests.** `FanSpeedKeyTests` (three small data tests: the higher fan, no reading is nil, words and sayings).
- **Not yet proven.** With a real AMS Fan Menu 0.6; the Stream Deck box.

## 145. The Training today key (Mac 0.23; iPhone and iPad 0.33)
- **Version.** Before: Mac 0.22 (build 32), iPhone and iPad 0.32 (build 38); no key showed anything from AMS Triathlon Training. Now: Mac 0.23 (build 33) and iPhone and iPad 0.33 (build 39), 26 Nov 2026. His pick: "a key that shows today's training session from AMS Triathlon Training, press for done". Needs AMS Triathlon Training 2.8 or later.
- **Model.** New key kind `training` (`ActionType.training`) with `target` `today`. Rules in `Core/Sources/DeckMateCore/TrainingKeys.swift`, enum `TrainingKeys`; tests `TrainingKeysTests`. Glance name `training:today`. In Set up keys, "What it does" lists "Training today" in the same group as the PARAGON kinds. Keys-file format stays 3; an older Deck Mate keeps a key it does not know as it is (section 85). No key was added to the owner's pages: he places it himself in Set up keys. The built-in sample deck (shown on a Mac without keys of its own) has one.
- **The note.** AMS Triathlon Training 2.8 writes a small "today" note with only: sport, the session's name, planned length, whether it is done, and this week's hours. Deck Mate only reads it; it never writes it.
- **Words on the key** (the same on the Mac's keys on screen, the Stream Deck and the phone, except the "press for done" line):
  - A session to do: the length large ("45 min"), under it "Run · to do". With more than one to do: "Run · to do +1". A session without a planned length: the sport large ("Run"), under it "to do". Colour: the green of AMS Triathlon Training (since 0.28, section 154; until 0.27 teal).
  - On an iPhone where a press will log it: under the length "Run · press for done" instead of "Run · to do".
  - All of today's sessions done: "Done" large, the sport under it (or "2 sessions"); the key turns green.
  - Missed (nothing left to do, at least one missed): "Missed" large, the sport under it; grey-blue.
  - Rest day: "Rest" large, "Rest day" under it; the colour of AMS Triathlon Training (since 0.28; until 0.27 teal).
  - No fresh note: "–" large, "Open Triathlon" under it; grey-blue. Never red.
  - AMS Triathlon Training not on the Mac and no phone has told Deck Mate anything: "No Triathlon".
  - A note in a newer format than Deck Mate knows: "Update Deck Mate".
- **Stale rule.** A note is not fresh when AMS Triathlon Training was not opened today on any device Deck Mate can see, when the note is older than 36 hours, or when its day is not the reader's local today. Then the key shows "–" and "Open Triathlon". It never shows yesterday's session.
- **What a press does** (his choice on 25 Nov 2026, "Log on iPhone, open elsewhere"):
  - In Deck Mate on the iPhone, when AMS Triathlon Training is on that iPhone, the session is today's, to do and has a planned length: the press logs it as done, exactly as planned, the same as the button "Done as planned" in AMS Triathlon Training. AMS Triathlon Training comes to the front on the session's page; that is the confirmation. A second press is harmless.
  - On the Mac, on the Stream Deck, on the iPad, or whenever logging is not possible: the press only opens the session in AMS Triathlon Training, on the device where it was pressed if AMS Triathlon Training is there, else on the Mac. Nothing is changed. Why: only the iPhone can log sessions in AMS Triathlon Training; the Mac and iPad versions cannot.
  - On "–  Open Triathlon": a press opens Today in AMS Triathlon Training. Once it has been opened, the key shows the session (within a minute on the Mac; on the phone when Deck Mate comes to the front again).
  - `KeySays` and Explain say the session's full name, for example "Easy run, 45 min, to do. A press logs it as done in Triathlon Training." or "... A press opens it in Triathlon Training." The Mac's pointer note says "Click".
- **Links.** `amsworkoutsync://done/<session key>` (log), `amsworkoutsync://session/<key>` (open), `amsworkoutsync://today`.
- **Where the key gets its facts, Mac.** The file `today-note.json` in AMS Triathlon Training's own folder: `~/Library/Containers/com.schabbauer.AMSWorkoutSync/Data/Library/Application Support/today-note.json`, read once a minute and only while such a key is on a page. The first time, macOS asks whether AMS Deck Mate may access data from other apps (the same question as for PARAGON's file); the owner must click Allow.
- **Where the key gets its facts, iPhone and iPad.** AMS Triathlon Training keeps the same note in the device's Keychain: service `ams.training.today`, account `v1`, group `D24ENP83QQ.com.schabbauer.AMSWorkoutSync`, this device only, never iCloud. Deck Mate on the phone reads it (read only) when it connects to the Mac, when it comes to the front and once a minute, and tells the Mac over the private line. The Mac draws the key from the newest note it has, its own file or a phone's. So the Stream Deck also shows "Done" after he logged on the iPhone, as long as Deck Mate on the phone was open after it.
- **Link version 11.** `PhoneLink.currentVersion` is 11 (was 10, section 142). Two new messages: `training` (phone to Mac: the phone's note) and `open` (Mac to phone: the link to open for a press on that phone).
- **Three guards on the phone.** The phone opens a link only if (1) it starts with `amsworkoutsync://`, (2) it is within 3 seconds of a press on that phone, and (3) it is in the phone's own note, or is `amsworkoutsync://today`.
- **Old and new.** A Deck Mate on the phone before 0.33 still shows the key (the Mac draws it), but a press there always opens the session on the Mac. A Mac before 0.23 does not know the key kind.
- **Signing, phone.** `Phone/Config/DeckMatePhone.entitlements` may read the Keychain group above. The phone's own group stays first, so the remembered Macs stay.
- **Signs.** New lines in "Signs in this app" (Mac and phone): green "Done" = today's training is done (green as on other keys: good, all fine); the green of AMS Triathlon Training (until 0.27 teal) = to do or rest; grey-blue = nothing fresh ("–") or nothing left to do and one missed ("Missed"); "+1" = one more session today; "–" = nothing fresh to show; "press for done" (iPhone) = a press logs it. Never red.
- **Texts.** What's new Mac 0.23 and phone 0.33; How it works: Mac new part "Training today key" and changed "What a key can do", "What the Mac asks for"; phone new part "Training today"; "Signs in this app" (both).
- **Tests.** `TrainingKeysTests` (small data tests: the words in each case, the stale rule, the press rule per device, the link guards).
- **Not yet proven.** Only signed builds on real devices can show: the Keychain group shared between the two apps on a real iPhone; the file on a real Mac and macOS's question about data from other apps; the links really opening AMS Triathlon Training and the logging taking effect; the real Stream Deck box.

## 136. Pull the navigation picture in from the left edge (iPhone and iPad 0.30 build 36)
- **Version.** Before: iPhone and iPad app 0.29 (build 35). Now: 0.30 (build 36), 25 Nov 2026. It works with the Mac app as it is (Mac 0.18, build 28); no Mac update is needed and the link version is unchanged.
- **Aim.** The owner missed pulling the navigation picture in from the left, which he had before 0.28 in the other layouts (the purple "Pages" tab, section 125). Since 0.28 the big-keys screen (section 133) only had the "Pages" button.
- **When.** Only an iPad held on its side with "Several pages at once" on (2 to 4 pages showing). Unchanged: the iPhone, an iPad held upright, an iPad showing one page, the Mac app and the link version.
- **Open.** A finger slides from the far left edge of the screen to the right; the navigation picture (all page groups with their pages as small pictures, section 29) slides in from the left over the keys and follows the finger. Let go after a third of its width, or flick it: it stays open; otherwise it springs back. It is 320 pt wide and as tall as the screen. The keys behind it are dimmed.
- **Close.** Slide it back to the left, tap the dimmed keys beside it, or tap a page in it (goes to that page and closes). It also closes by itself after the quiet time, following the Settings > Showing switch "Hide the picture by itself" and its "After" time (30 s, 1 min, 2 min; section 127 and 128).
- **Buzz.** A soft buzz when it snaps open or shut by hand; it follows the switch "Tap buzz".
- **Changed: swipes.** A swipe that starts within 32 pt of the left edge pulls the picture in and no longer changes the page. Swipes that start anywhere else on the keys still change page (sideways) or page group (up or down).
- **Unchanged.** The purple-framed "Pages" button (sixth place under the favourites) still opens the picture as a small plate beside it; a hold still lists the page groups. Both show the same picture.
- **Rule in Core.** `EdgePull` in `Core/Sources/DeckMateCore/MapSwipe.swift`: zone = 32 pt. Opening needs a mostly sideways drag to the right that starts in the zone; closing needs a mostly sideways drag anywhere while the picture is open. It reuses `MapSwipe.shownWidth` and `MapSwipe.opensAfter` (section 125).
- **View.** `pagesDrawer` in `Phone/Sources/DeckScreen.swift`, with identifiers `pagesDrawer`, `pagesDrawerShade` (the dimming) and `pagesEdge` (the purple line).
- **Tests.** One data test in `MapSwipeTests` for `EdgePull`.
- **Signs.** New: a thin, short purple line at the left edge of the screen, halfway up = where to pull the navigation picture in (a tap on it opens it too). Purple is the colour of pages: the same purple as the "Pages" tab, the ribbon of the page group you are in and the "Pages" button. It stands in the narrow margin at the edge, so the keys keep their size exactly (93 pt on an iPad mini).
- **Texts.** What's new 0.30, How it works (parts "Tapping keys", "The navigation picture", "Several pages at once") and "Signs in this app" are updated.
- **Not yet proven.** Nothing here was run on a real iPad.

## 135. Fan keys (Mac 0.18)
- **Version.** Before: Mac 0.17.1 (build 27). Now: Mac 0.18 (build 28), 24 Nov 2026. The iPhone and iPad app was 0.29 (build 35) at that time and needed no update: the Mac draws the keys, so the new keys show and work there by themselves. The link version stays 9 and the keys-file format stays 3.
- **What.** Three new choices of the Switch key (section 47): `ActionType.toggle` with `target` `fan:automatic`, `fan:cool` or `fan:full`. In Set up keys, "Switch (on or off)" had four choices (Dark mode, Mute the sound, Keep the Mac awake, Two things in turn); it has seven now ("Fans: Automatic", "Fans: Cool", "Fans: Full"). Rules in `Core/Sources/DeckMateCore/FanKeys.swift`, enum `FanKeys`.
- **Needs.** AMS Fan Menu (version 0.2 or newer), the owner's menu bar app that sets the MacBook's fan speed, installed on this Mac. Deck Mate never touches the fans itself; it only asks AMS Fan Menu.
- **Press.** Posts the distributed notification `com.schabbauer.AMSFanMenu.choose` with the choice word as its object. Automatic: the Mac runs the fans itself. Cool: a middle speed. Full: top speed. The speeds are Fan Menu's own, set there.
- **Fan Menu not open.** The press opens AMS Fan Menu first and posts the notification about 1.5 seconds later. **Not installed:** the press does nothing and the note says "AMS Fan Menu is not on this Mac". After a press the note says "Fans: Cool" (or Automatic, Full).
- **Key check.** While AMS Fan Menu (`com.schabbauer.AMSFanMenu`) is not on this Mac, a fan key counts as a key that cannot work: red corner in Set up keys and "AMS Fan Menu is not on this Mac" (`KeyCheck.problem`).
- **Showing which is on.** The Mac reads `~/Library/Application Support/AMS Fan Menu/state.json` (its `choice` word) every two seconds while any switch key is in use, and at once when the distributed notification `com.schabbauer.AMSFanMenu.changed` arrives. The fan key whose choice is on shows the switch mark of section 47 filled; the other fan keys show it as an outline. Same mark, same meaning as on every switch key; no new sign.
- **Follows Fan Menu.** Within a moment (two seconds at most), also when the choice is changed in Fan Menu's own panel or by its own rules (on battery, a timed choice running out, too hot, sleep). A choice with no key (Quiet, My speed, Follow temperature): no fan key is filled.
- **Second press.** Unlike the other switches, a press on a fan key that is already on changes nothing. To leave Cool, press Automatic (or Full).
- **Reaching the screens.** The "on" state travels to the box, the keys on screen and the iPhone and iPad inside the key's picture, using the existing `quiet` ("lit") flag of a shown key. So the link version does not change.
- **Look.** Purple like every switch key (colour = kind of key). Drawing: a fan with three blades, the same mark AMS Fan Menu shows in the menu bar, from the shared AMS icon library (`app-fan.svg`). One more drawing to pick in Set up keys: 257 files in the app's Icons folder (256 before). Without a title of its own the key says "Automatic", "Cool" or "Full" (0.19: "Cool 10 min", "Full 10 min"; since 0.20 the one that is on shows the minutes left, section 140).
- **Own keys.** Three fan keys were added on free places, nothing moved: page group "AMS Deck", page "Home", bottom row, the first three places (places 11, 12 and 13 counting from 1; index 10, 11, 12): Automatic, Cool, Full. A copy of the keys file from before is in Backups ("deck before fan keys 2026-11-24 2055.json"). Keys: 208 before, 211 now.
- **Tests.** `FanKeysTests`: three more data tests than before.
- **Signs.** None new. The switch mark keeps its one meaning: filled = on, outline = off; on a fan key, "on" means that fan choice is on right now.
- **Texts.** What's new 0.18, How it works (part "Switch key (on or off)", the list of drawings) are updated.
- **Not yet proven.** The Stream Deck box itself (the owner is away until January 2027), and the keys on his real iPhone and iPad.

## 146. A key with a colour of its own (Mac 0.24; iPhone and iPad stay 0.33)
- **Version.** Before: Mac 0.23 (build 33); every key had the colour of its kind and it could not be changed. Now: Mac 0.24 (build 34), 26 Nov 2026. The iPhone and iPad app stays 0.33 (build 39): keys reach the phone as pictures drawn by the Mac, so the phone shows the new colours without a new build. Link version unchanged (11).
- **Aim.** A page group made for one app can wear that app's own colours. Example, added to the owner's keys at the same time (they live in his keys, not in the app): the page group "Steward" (belongs to AMS Financial Steward; one key per part of Steward: Overview, Routine, To decide, Transactions, Report, Budget, Big tickets, Long term, Strategy, Events, Wealth, Pension, Purchase note, Settings, each in that part's colour, plus a key back to AMS Deck) and the page group "Triathlon" (belongs to AMS Triathlon Training: Training today, Today, Plan, Body, Progress, Settings in Triathlon's colours, Body Battery and the Garmin numbers, the Ironman plan, Workouts).
- **Model.** `DeckKey` has a new optional field `colour`: six hex letters "RRGGBB", for example "1F6BCC". Read in `KeyColour` in `Core/Sources/DeckMateCore/KeyColour.swift`: `KeyColour.rgb` (text to red, green, blue; nil when it is not valid), `KeyColour.clean` (tidies the text: no "#", upper case; empty when not valid) and `KeyColour.hex` (the colour as "RRGGBB"). `DeckKey.ownColour` is the colour of its own the key wears, or nil.
- **Which keys offer it.** `DeckAction.colourSpeaks` is true for the kinds whose colour already says something; for them the colour well is not shown and a stored `colour` is ignored. These are: the microphone light, Weather, Due today, PARAGON, Training today, Focus rounds, Body Battery, Garmin number, Mac at a glance (battery, free space, busy), World clock, Free until and Progress bar (part of a row). One colour, one meaning. Signal colours (green, amber, red, grey-blue for old facts) are never replaced.
- **Look.** The key's colour is `ownColour` when it has one and the kind does not speak, else the colour of its kind. The same on the keys on screen, in the pictures for the Stream Deck box and in the pictures sent to the iPhone and iPad.
- **Set up keys.** Beside the Icon: a "Colour" well (Apple's colour picker) and a small button "Kind's colour" that clears the colour. Cancel and Save as for every edit; Escape is Cancel.
- **Stored.** `colour` in the keys file. Encoding skips an empty colour, so a key without one is written exactly as before. The keys file format stays 3; an older Deck Mate ignores the field and shows the colour of the kind.
- **Signs.** One new line in "Signs in this app": a key in a colour that is not one of the kind colours wears the colour of a part of another app (for example Steward's Budget colour); signal colours are never replaced.
- **Texts.** What's new Mac 0.24; How it works: parts "Set up keys" (Colour well) and "Page groups change by themselves" (a paragraph on page groups that wear an app's colours); "Signs in this app"; this section.
- **Not yet proven.** The colours on the real Stream Deck box and on the real iPhone and iPad.

## 147. The Steward: to decide key (Mac 0.25; iPhone and iPad stay 0.33)
- **Version.** Before: Mac 0.24 (build 34); no key showed anything from AMS Financial Steward. Now: Mac 0.25 (build 35), 26 Nov 2026. The iPhone and iPad app stays 0.33 (build 39): keys reach the phone as pictures drawn by the Mac. Link version unchanged (11). Needs AMS Financial Steward 0.21 or later.
- **Model.** New key kind `steward` (`ActionType.steward`) with `target` `waiting`. Rules in `Core/Sources/DeckMateCore/StewardKeys.swift`, enum `StewardKeys`; tests `StewardKeysTests`. In Set up keys, "What it does" lists "Steward: to decide" in the group "At a glance", beside "Training today". Keys-file format stays 3; an older Deck Mate keeps a key it does not know as it is (section 85). No key was added to the owner's pages by the app.
- **`StewardKeys`.** Constants: `target` ("waiting"), `glanceName` ("steward:waiting"), `macFile` ("Library/Containers/com.schabbauer.AMSFinancialSteward/Data/Library/Application Support/deck-note.json", under the home folder), `everySeconds` (60), `staleAfter` (36 hours), `knownFormat` (1), `largest` (4000 bytes: a larger file is not read), `link` ("amsfinancialsteward://open/to-decide"). Functions: `note(from:)` reads the file's bytes to a note or nil; `glance(_:installed:now:)` gives the words and colour of the key; `says` gives the words for the pointer note and Explain; `setupSays` gives the line shown in Set up keys.
- **The note.** AMS Financial Steward 0.21 writes `{"v":1,"written":"<ISO 8601>","waiting":12}`: the format number, the time it counted and the number of bank rows in To decide. ONLY the count and the time: no amounts, no names. Deck Mate only reads it; it never writes it. A note with a higher `v` than `knownFormat`, or with a missing or negative `waiting`, is not used as a number.
- **Words on the key** (the same on the Mac's keys on screen, the Stream Deck and the phone):
  - Rows wait: the number large ("12"), under it "to decide"; amber.
  - Nothing waits: "0" large, under it "all decided"; green.
  - No fresh note (never counted, or `written` older than 36 hours): "–" large, "Open Steward" under it; grey-blue. Never red.
  - AMS Financial Steward not on this Mac (`installed` false): "No Steward".
  - A note in a newer format than `knownFormat`: "–" large, "Update Deck Mate" under it; grey-blue.
- **What a press does.** Opens `amsfinancialsteward://open/to-decide` (AMS Financial Steward at To decide). The same on every state, also on "–" with "Open Steward". On "No Steward" (nothing on this Mac opens the link) the Mac beeps and nothing opens. `StewardKeys.says` (`AppModel.says`) and Explain: for example "12 bank rows wait in Steward’s To decide. A press opens Steward’s To decide." The Mac's pointer note says "Click".
- **Where the key gets its facts.** The file at `macFile`, read once a minute (`everySeconds`) and only while such a key is on a page. The read runs off the main thread in `GlanceWatch` (App/Sources/Glances.swift), like the other glance reads, so a slow disk or a macOS question never stops the app. The first time, macOS may ask whether AMS Deck Mate may access data from other apps (the same question as for PARAGON's and AMS Triathlon Training's files); the owner must click Allow. A refused or missing file counts as no fresh note.
- **Colour.** The colour says something, so `DeckAction.colourSpeaks` includes `.steward` (section 146): no colour well in Set up keys, a stored `colour` is ignored. One colour, one meaning.
- **Own keys (the owner's file, not the app).** On the page group "Steward": the key "To decide" (row 1, third place) is now this kind. On the page group "Triathlon": a new key "New session" (keys ⌘N, in Triathlon's Plan blue) took the place of "Ironman plan", which opened the old Excel file that no longer follows the plan since the plan moved into AMS Triathlon Training on 25 Nov 2026.
- **Signs.** One new line in "Signs in this app": amber = rows wait, green = "0" and "all decided", grey-blue = no fresh count ("–", "Open Steward"); never red.
- **Texts.** What's new Mac 0.25; How it works: new part "Steward: to decide key" and changed "What a key can do", "Set up keys" (colour well list), "What the Mac asks for" and "Signs in this app"; this section.
- **Tests.** `StewardKeysTests` (small data tests: the words in each case, the stale rule, the format check, the size limit, the link).
- **Not yet proven.** Only signed builds on real devices can show: the file on a real Mac and macOS's question about data from other apps; the link really opening AMS Financial Steward at To decide; the real Stream Deck box; the phone and iPad pictures.

## 148. A page group with one page keeps the favourites in place (iPhone and iPad 0.34; Mac stays 0.25)
- **Version.** Before: iPhone and iPad app 0.33 (build 39). Now: 0.34 (build 40), 26 Nov 2026. Mac stays 0.25 (build 35). Link version (11) and keys-file format (3) unchanged. The owner's words: "WTF happened to the Favourites? They have moved position!!"; his pick: "Keep them right".
- **The fault.** With "Several pages at once" on, an iPad on its side shows 4 pages with the favourites and the "Pages" button in a column at the right (sections 138, 139). A page group that shows only one page (the page groups "Steward" and "Triathlon", made on the Mac on 26 Nov) used the one-page screen, where the favourites stood in a column at the left of the keys (a row under them while the navigation picture shows). An iPhone on its side did the same: with 2 pages the favourites stand in a row under them (section 139), with one page they moved.
- **The rule.** `BigKeys.slots(tiles:usual:)` in `Core/Sources/DeckMateCore/MapSwipe.swift`: a group that shows 1 page gets the device's usual count of places (`usual`: iPad 4, iPhone 2); else the number of pages shown. In `DeckScreen`, `slots` feeds `bigKeys`, `phoneWide`, `drawerPlace` and both plans, so the screen, the favourites' place, the "Pages" button and the pull from the left edge all follow the usual layout.
- **Look.** The one page stands in the first place (top left); the other places stay empty. `WideGrid(slots:)` draws an empty place as a clear frame of full size, so the favourites keep their place. The navigation picture is pulled in from the left edge as on the usual screen.
- **Unchanged.** "Several pages at once" off; groups with 2, 3 or 4 pages; an iPad held upright; the iPhone held upright.
- **Signs.** No change (no mark or colour changed its meaning).
- **Texts.** What's new 0.34, How it works (part "Several pages at once"), this section, the header and the history.
- **Tests.** `BigKeysTests.testOnePageKeepsTheUsualPlaces` (small data test: one page gives the usual count on iPad and iPhone; else the number of pages).
- **Not yet proven.** On a real iPhone or iPad.

## 149. Hubs, start screens (Mac 0.26 build 36; iPhone and iPad 0.35 build 41)
- **Version.** Before: Mac 0.25 (build 35), iPhone and iPad 0.34 (build 40). Now: Mac 0.26 (build 36) and iPhone and iPad 0.35 (build 41), 27 Nov 2026.
- **Hub.** A page group can be marked as a Hub. On the Mac, in Set up keys, in the page group's settings: the switch "Hub — a start screen". A Hub is a start screen.
- **The owner's two Hubs.** "Now": where Deck Mate always starts; four pages: Live, My apps, Mac apps, Do. "Life": four pages: Training & health, Money & home, Work & focus, Mac (every one of his apps). The first Hub is Now.
- **iPad on its side, "Several pages at once" on.** A Hub shows all its pages at once (up to four). Any other page group (an app's page) shows ONE page with the biggest keys. The Favourites stay in their column on the right, with the Hub key under them. An app page with more pages: swipe sideways, or press its "More keys" key (last place), for the next one.
- **The Hub key.** It stands under the Favourites, where the "Pages" key was, and only when the keys have a Hub. Without Hubs the "Pages" key stays as before. On an app page it says "Hub" and goes to the first Hub (Now). On a Hub it says "→ Life" or "→ Now" and goes to the other Hub. Holding it lists all page groups, as the "Pages" key did. The navigation picture still comes in with a pull from the far left edge (the thin purple line, section 136).
- **Swipe.** Sideways on a Hub goes to the other Hub.
- **Following the Mac.** Unchanged: an app with its own page group comes to the front, its page shows; another app, the start Hub (Now). A page picked by hand stays while the Mac moves between apps that have no page group.
- **Long press on a Hub.** Holding an app key on a Hub shows that app's page without bringing the app forward on the Mac. It is set per key as its long-press action (section 24).
- **Unchanged.** The iPhone, the Stream Deck box and the Mac's keys on screen: a Hub shows there as a normal page group, one page at a time.
- **Signs.** One new line in "Signs in this app" (Mac and iPhone/iPad guide): the key-sized frame in purple with the word "Hub", "→ Life" or "→ Now": goes to a start screen; hold = all page groups. Purple keeps its one meaning, pages.
- **The owner's keys (an example; they live in his keys file, not in the app).** Rebuilt; a copy of the old ones is in Backups. New: the Hubs Now and Life; the app pages PARAGON, Seedboard, Raycast, Alfred, Notion (WET and Daily Tracking made into one page). Steward, Triathlon and Claude follow the same places: Settings in the bottom row, "More keys" in the last place; the old "AMS Deck" home key is gone (the Hub key does it). Removed at his wish: the old AMS Deck group (Home and its folders), OmniFocus, the Elgato tutorial page.
- **Texts.** What's new Mac 0.26 and iPhone and iPad 0.35; How it works (new part "Hubs: start screens" in both apps; changed "Set up keys", "Page groups change by themselves", "Several pages at once", "Signs in this app"); this section, the header and the history.
- **Not yet proven.** On a real iPhone or iPad and on the real box.

## 150. App keys look like their app (Mac 0.27 build 37; shown by iPhone and iPad 0.36 build 42)
- **Version.** Before: Mac 0.26 (build 36), iPhone and iPad 0.35 (build 41). Now: Mac 0.27 (build 37) and iPhone and iPad 0.36 (build 42), 27 Nov 2026. The Mac draws every key picture, so the box, the keys on the Mac screen and the iPhone and iPad show the same colours; the iPhone and iPad need no part of their own for it.
- **Before.** Every key that opens an app was the colour of its kind, app blue (section 4), with the app's icon in the middle.
- **Now.** Such a key takes the main colour of its app's own icon, read by the Mac from the icon itself (no hand-picking). Examples: a green icon gives a green key, a lilac icon a dark lilac key, a dark blue icon a dark blue key.
- **Which keys.** A key that opens an app; a key that shows an app's own picture (section 4, since 0.9.3); a Raycast key that shows its extension's icon (a music player's green logo gives a dark green key).
- **Making the colour fit.** A light colour is made deeper so the white name stays easy to read. A green-blue (teal) colour is moved to a true green or a true blue (in 0.27 teal stayed the colour of links; since 0.28 teal is gone from the keys, section 154). An icon with almost no colour (black and white) gives a dark graphite key.
- **What keeps its colour.** A key with a colour of its own, set in Set up keys (section 146), keeps its own colour. Keys with a drawn mark (the fan keys, the Live figures, the Do keys) keep the colours they had. Signal colours are never replaced.
- **Setting.** Mac Settings, part "Keys" (section 153): "App keys" with "App colour" (standard) and "Whole icon". With "Whole icon" the app's icon fills the whole key and the name stands on a dark strip at the bottom. The choice changes the box, the Mac screen and the iPhone and iPad together.
- **Older Mac.** An iPhone or iPad with a Mac older than 0.27 keeps the old blue app keys.
- **Signs.** One new line in "Signs in this app" (Mac and phone): an app key in the colour of its app; blue no longer means "app" on its own. The line about coloured tiles now says apps wear the colour of their icon.
- **Texts.** What's new Mac 0.27 and iPhone and iPad 0.36; How it works ("The look of a key", "Set up keys", "Settings", "Signs in this app"); this section.
- **Not yet proven.** On the real box and on a real iPhone or iPad.

## 151. Keys that ask first: press again (Mac 0.27 build 37; iPhone and iPad 0.36 build 42)
- **Before.** Quit all apps, Empty the bin and Eject all disks asked on the Mac in a window (unless set to "without asking", section 71 and the tick "Ask first"); every other key acted at once.
- **The sign.** A key that asks first shows a small light-grey ring in its bottom-left corner. It sits at the bottom left so it is not mixed up with the white dot and the "×2" at the top right.
- **The press.** Press the key once: it turns red and says "Sure?" with "Press again" under it, for 3 seconds. Press it again within the 3 seconds and it does its job. Wait and it goes back to its usual look and nothing happens.
- **Where.** The Stream Deck box, the keys on the Mac screen, the iPhone and iPad, and the favourites: the same on all.
- **Long press and double press.** If the action of a long press or of a double press asks first, the first press shows "Sure?" and "Press again", and the second press does that action.
- **Keys that ask first by themselves.** Quit all apps, Empty the bin, Eject all disks, Lock the Mac, the switch that lets the Mac sleep or keeps it awake (it says "May sleep" or "Awake"), and Raycast's "Hide all apps".
- **The checkbox.** Any key can be set in Set up keys with the checkbox "Ask first — press again to do it". On by itself for the keys above; turn it off to make such a key act at once; turn it on for any other key. Before: only Quit all apps, Empty the bin and Eject all disks had the tick "Ask first", which opened the window; the keys above that were not among those three (Lock, the awake switch, Hide all apps) acted at once.
- **The window.** After "press again", Quit all apps, Empty the bin and Eject all disks no longer also ask in a window on the Mac: one question is enough. A press that comes in by a link (Raycast or a web link, section 94) still asks in the window on the Mac, as before.
- **iPhone and iPad.** The look (ring, red "Sure?" key) is part of the key picture the Mac draws, so it needs the Mac at 0.27; with an older Mac the iPhone and iPad show no ring and still open the question on the Mac.
- **Signs.** Two new lines in "Signs in this app" (Mac and phone): the light-grey ring (bottom left = asks first, press again) and the red "Sure?" key (waiting for your second press, 3 seconds). Red here means waiting, not trouble.
- **Texts.** What's new Mac 0.27 and iPhone and iPad 0.36; How it works (new part "Keys that ask first: press again" in the Mac guide; changed "The look of a key", "Keys on screen", "Set up keys", "Long press", "Double press", "On the Mac keys", "Switch key", "Raycast keys", "Press keys from Raycast and by link", "Tapping keys" on the phone); this section.
- **Not yet proven.** On the real box, and with a real finger on the iPhone or iPad.

## 152. The pages of "Several pages at once" are set apart (iPhone and iPad 0.36 build 42)
- **Before.** The pages stood side by side with only their names above them (section 139). The page you were on had its name blue and bold, the other names grey.
- **Now, standard "Frames".** Each page sits on a pale plate in its own colour with a thin frame of that colour, and its name is in that colour. The colour goes by place: the first page purple, the second blue, the third green, the fourth red (places 1 to 4 of section 138). The page you are on: its name bold and its frame a little thicker.
- **Setting.** iPhone and iPad Settings: "Groups" with "Frames" (standard), "Plates" (each page on a light plain plate) and "Heading lines" (the name in the page's colour with a line under it, no plate). It is remembered on the device.
- **Unchanged.** The navigation picture keeps its blue frame for the page showing now (section 29); the colours of places say which place a page has, not which page you are on, and red here is not trouble.
- **Mac.** No Mac part. The place of a page is the number the Mac sends (section 138); an older Mac than 0.19 sends none.
- **Signs.** In the phone guide: the new line for the frames, plates and heading lines and their colours; the old line "blue name = the page you are on" is replaced.
- **Texts.** What's new iPhone and iPad 0.36, How it works ("Several pages at once", "Settings", "Signs in this app"); this section.
- **Not yet proven.** On a real iPhone or iPad.

## 153. Settings part "Keys" and the version (Mac 0.27 build 37; iPhone and iPad 0.36 build 42)
- **Mac Settings.** A new part "Keys" with one choice, "App keys": "App colour" (standard) or "Whole icon" (section 150).
- **iPhone and iPad Settings.** A new choice "Groups" (section 152).
- **Versions.** Mac 0.27 (build 37); iPhone and iPad 0.36 (build 42); 27 Nov 2026. The link version and the keys-file format are not changed by this text round; check the code for any change there.
- **Texts.** What's new, How it works, this specification and the README name these versions.

## 154. Live keys and link keys in the colour of their app (Mac 0.28 build 38; shown by iPhone and iPad 0.37 build 43)
- **Version.** Before: Mac 0.27 (build 37), iPhone and iPad 0.36 (build 42). Now: Mac 0.28 (build 38), iPhone and iPad 0.37 (build 43), 27 Nov 2026. The Mac draws every key picture (box, Mac screen, iPhone, iPad), so the new key colours need no part of their own on the phone, but need the Mac at 0.28.
- **Before.** A Live key showed teal whenever nothing special was going on: the Garmin keys (Body Battery from 25 to 49, sleep, mobility and the others), the weather and sun keys, and "Training today" while the session is still to do. Every link key was teal (the colour for "Links").
- **Live keys now.** Instead of teal, such a key takes the main colour of the app it opens, read from that app's icon like an app key (section 150): Garmin keys the colour of the AMS Garmin board app's icon (a blue), weather and sun keys Weather's blue, "Training today" the green of AMS Triathlon Training, a "Recent file" key the colour of the app that opens the file.
- **Signal colours do not change.** Green = good or done, amber = waits for you or low, red = bad, grey-blue = no fresh numbers. Example, Body Battery (section 61): 50 and up green; 25 to 49 now the board app's blue (until 0.27 teal); below 25 amber.
- **Link keys now.** A link that an app on the Mac opens (for example a PARAGON or Steward link) wears that app's colour. A link to a website wears the colour of the website's own icon: the Mac fetches the site's icon once, from the site itself (only from that site; nothing else is sent anywhere), keeps it in the folder "Site icons" beside the keys file, and reads its main colour (a video site's red icon gives red). It is fetched again after 30 days. A site with no icon, a key before the icon has arrived, or no internet: raspberry, the new colour for "Links" (until 0.27 teal). The key's drawing does not change, only its colour. A key with a colour of its own (section 146) keeps it.
- **Teal is gone.** The Settings parts "The box" and "First time with the box" (headings and buttons) are raspberry now. On the iPhone and iPad the part colour "box" (`PhonePalette`, in `Phone/Sources/PhoneLook.swift`) and the made-up sample keys are raspberry.
- **Making the colour fit.** As in section 150: a light colour is made deeper so white words read (at least 4.5 to 1); a teal-like colour is moved to a true green or a true blue.
- **Older Mac.** An iPhone or iPad with a Mac older than 0.28 shows the old teal on these keys.
- **Signs.** One new line in "Signs in this app" (Mac and phone): a Live key in the colour of the app it opens = nothing special, with the signal colours listed; one line for raspberry (a link with no icon of its own yet). The lines that said teal or "links teal" are changed.
- **Texts.** What's new Mac 0.28 and iPhone and iPad 0.37; How it works ("The look of a key", "Recent file key", "Weather key", "Garmin number key", "Body Battery key", "Search for the copied text key", "Training today key", "Signs in this app"); this section.
- **Not yet proven.** On the real box and on a real iPhone or iPad.

## 155. Cool and Full for 1 minute on a double press (Mac 0.29 build 39; shown by iPhone and iPad 0.37 build 43)
- **Version.** Before: Mac 0.28 (build 38). Now: Mac 0.29 (build 39), 30 Nov 2026; iPhone and iPad stay 0.37 (build 43). Link version (11) and keys-file format (3) unchanged. The Mac draws every key picture and does the waiting for a double press (section 141), so the phone needs no change.
- **Before.** The Cool and Full keys always asked AMS Fan Menu for 10 minutes (section 137) and had no double press. The Switch key had nine choices.
- **Now.** A single press on the Cool or Full key asks for 10 minutes, as before. A double press asks for 1 minute: `"cool:60"` or `"full:60"`, the object of the distributed notification `com.schabbauer.AMSFanMenu.choose` (same as section 137, only the seconds differ). After the minute AMS Fan Menu gives the fans back to the Mac (Automatic). The owner's pick, 30 Nov 2026.
- **A time of its own.** A fan key target may carry its own minutes: `fan:cool:1` (whole minutes 1 to 600; anything else is no fan key, `FanKeys.isFan` false). `FanKeys.choice(of:)` reads the choice before the second colon. New in `FanKeys`: `target(_:minutes:)` builds it, `oneMinuteTargets` is `["fan:cool:1", "fan:full:1"]`, `minutes(of:)` gives the key's own time, else 10 for Cool and Full, nil for Automatic, `wish(target:)` gives what a press asks for ("automatic", "cool:600", "cool:60"), `targetLongWords(_:)` gives "Cool for 1 minute" (and "Cool for 10 minutes"), `keyWords(target:isOn:left:)` gives "Cool 1 min" while the key is off and the minutes left while it is on (section 140). `KeySays` uses `targetLongWords`: "Fans: Cool for 1 minute". A target with no time (`fan:cool`) still means 10 minutes, so no key already made changes.
- **Set up keys.** "Switch (on or off)" has two more choices: "Fans: Cool for 1 minute" and "Fans: Full for 1 minute" (11 in all instead of 9). Pick one as a key's double press (section 141), or as a key of its own: such a key reads "Cool 1 min" or "Full 1 min".
- **The owner's deck.** The Cool and Full keys on Now › Live (places 4 and 5 counting from 1; keys file "3" and "4"), got the double press "Cool for 1 minute" / "Full for 1 minute". They show the small "×2" and a single press on them waits a third of a second (0.33 seconds), as every double-press key does.
- **Needs.** AMS Fan Menu 0.3.1 or newer (it understands a time). AMS Fan Menu 0.7.2 and 0.7.3 (30 Nov 2026) also got a "1 min" pick in its "For" line and "Cool for 1 min" in its right-click menu.
- **Signs.** None new. The "×2" keeps its one meaning (a double press); the line "Words on a fan key" now also says "Cool 1 min" = a key that gives 1 minute.
- **Tests.** Small data tests in `FanKeysTests` for the time of a target, the wish ("cool:600", "cool:60"), the words and the 1 to 600 limit.
- **Texts.** What's new Mac 0.29; How it works ("Switch key (on or off)", "Signs in this app"); this section.
- **Not yet proven.** The 1 minute on real fans with AMS Fan Menu 0.7.x; the Stream Deck box.

## 156. How it works as a picture course (Mac 0.30 build 40; iPhone and iPad 0.38 build 44)
- Before: `Guide.sections` (76 parts) and `PhoneGuide.sections` (23 parts), long paragraphs, no pictures. Now: `GuideCourse.mac` (21 parts) and `GuideCourse.phone` (13 parts, six shared with the Mac) in Core (`GuideCourse.swift`); the old texts are the appendix at the end of this file.
- A part (`GuidePart`): id, title, heading colour part, optional picture name, circles (`GuideMark`: number and place in points of the picture) and lines. The first as many lines as circles belong to the circles 1, 2, 3 …; the rest are plain lines.
- Pictures: files `guide-<name>-day.png` and `-night.png`, 2 pixels a point. Mac ones are cut from the app's picture mode (`--snapshots`) by `Tools/guide-pictures.py` into `App/Resources/Guide` and `Phone/Resources/Guide` (invented values only). The `phone-*` pictures are simulator screenshots in sample mode (`-sample`).
- Shown by `GuideCourseView` (Mac: `GuideViews.swift`; phone: `PhoneGuideViews.swift`). A click or tap opens the picture bigger. Tall phone pictures show 240 points wide.
- Rule test `GuideCourseTests`: at most 8 lines a part (the signs and settings parts are lists), a line at most 170 characters, circles numbered 1, 2, 3 …, no more circles than lines, and "Change a key" stays among the first four parts.
- What's new is unchanged in form. When a screen shown in a picture changes, run `Tools/guide-pictures.py` again and check the circles' places.

## 157. Contents list in How it works (Mac 0.31 build 41; iPhone and iPad 0.39 build 45)
- Before: the picture course (section 156) was one long page. Now: `GuideCourseView` starts with a contents list (21 rows on the Mac in two columns, 13 on the iPhone/iPad): the part's number, then its title in the part's heading colour. A click or tap scrolls to the part (`ScrollViewReader`, `.id(part.id)` per part, anchor top). Each row has the identifier `guide-contents-<part id>`.
- Each part ends with a small "Back to the top" word that scrolls to the top of the course. No new mark, so "Signs in this app" is unchanged.
- Rule test: every part id is non-empty and unique, so every contents row has a target.

## 158. Marked part and floating "Back to the top" (Mac 0.32 build 42; iPhone and iPad 0.40 build 46)
- Each part reports its top edge in the scroll view (`onGeometryChange`, `.scrollView` space) to `GuideScrollState`. The part in view is the last one whose top is within 60 points of the top; its contents row is bold on a tinted background in the part's colour.
- When the first part's top is more than 40 points above the top (the contents list is out of sight), a capsule "Back to the top" (identifier `guide-back-to-top`) floats at the bottom right of the page and scrolls to the top of the course. It replaces the per-part words of section 157.

## Appendix: the old "How it works" texts (versions up to 0.29 Mac / 0.37 iPhone & iPad)

From 0.30 (Mac) / 0.38 (iPhone and iPad) the in-app guide is a short picture course; every detail lives here and in the sections above.

### Mac app

#### What this app is for

- AMS Deck Mate drives your Stream Deck box with 15 keys straight over its cable. It needs no Elgato app and no subscription.
- It lives in the menu bar at the top of the screen and has no Dock icon. It is for the Mac only.

#### Not yet tried on the real box

- Version 0.1 was built while the box was away. Driving the real box is therefore not yet tried.
- The first real test is planned for January 2027. The keys on screen work without the box and can be used right away.

#### The menu bar

- Click the small icon to open the menu: "Show keys on screen", "Set up keys…", "Page group", "Settings…" and "Quit AMS Deck Mate".
- Under "Page group" you choose "Automatic" or pin one page group by hand.
- The top of the menu tells you what is going on: "Page group: <name>" with "(automatic)" or "(locked)", "iPhone: connected – <name>" or "iPhone: none connected", and a line about the box.
- "Page group for <the app in front>" is a small list of your page groups and "None – use the default". Pick one and that page group shows by itself whenever that app is in front. The app is taken off any other page group, so it belongs to only one.

#### Keys on screen

- "Show keys on screen" opens a small floating window with the same 15 keys as the box. The shortcut is Control-Option-D.
- A click does what pressing the box key does. The window does not take the keyboard away from the app you are working in.
- It stays above other windows, you can drag it anywhere, and it remembers its place.
- The top line shows the page group and page names and a button to set up keys. While "Set up keys" is open the floating keys step aside, and come back when you close it.
- It works without the box, so you can use the keys on a Mac with no box plugged in.
- Three choices in Settings, in the card "Keys on screen". "Show them": "Where I left them" or "At the mouse pointer".
- At the mouse pointer, the keys appear under the pointer each time. Near the edge of the screen they move in until they are whole. The place you drag them to is not remembered then.
- "Hide after a key is pressed" hides the keys after a click on a key that does something on the Mac. A key that only moves around leaves them open.
- "Size": Small, Normal or Large. The window changes size at once.
- Together: press Control-Option-D, the keys appear under the mouse, click one, and they are gone.
- You can also use the keyboard. Right after the keys appear, 1 to 5 press the top row, Q W E R T the middle row and A S D F G the bottom row. These are the same places on every keyboard.
- The left and right arrow keys, or Tab and Shift-Tab, change page. Escape hides the keys.
- New in 0.10: Space or / (or the new magnifier in the top line) opens "Find a key". See the part "Find a key" below.
- After a key that does something on the Mac, the keyboard goes back to the app you were in.
- Since 0.4.1, while the keys on screen have the keyboard, each key shows its letter in a small round mark in its top-left corner: 1 2 3 4 5 on the top row, Q W E R T in the middle and A S D F G at the bottom.
- The letters go away as soon as the keyboard goes back to the app you were in, after a key that does something on the Mac or after a click on the keys. So letters showing means typing works right now.
- The letters show only on the keys on screen, not on the box, the iPhone or in Set up keys.
- A key whose app, file, folder, Raycast command, folder page or page group is gone shows a small red mark in its corner.
- Since 0.5, a key with a long-press action shows a small white dot in its top right corner. Hold the mouse button on it for half a second and the second action runs. Let go sooner and the usual action runs.
- A key with a long-press action acts when you let go of the mouse button, so the Mac can tell a short click from a long one. All other keys act at once, as before.
- New in 0.20: a key can have a double press too (see "Double press: a third action" below). Click twice within a third of a second (0.33 seconds) and the double-press action runs. A key with a double press shows a small white "×2" in its top right corner. Before: no key could have a double press, and two quick clicks were just two clicks.
- A key with a double press waits a third of a second after one click, to see whether a second click follows. Every key without a double press still acts at once, as before.
- New in 0.20: rest the mouse pointer on a key for one second and a small light plate says in words what that key does: "Click …", "Hold …" (only when holding does something else) and "Twice …" (only when the key has a double press). The plate stands over the other half of the keys, so it never covers the key you point at. Move the pointer away, or click, and it goes. Before: nothing showed. Nothing else about the keys on screen changed.
- The favourites row is not shown on the keys on screen. It is for the iPhone and iPad.
- New in 0.16: if another app already uses Control-Option-D, Settings › Keys on screen says in orange: "Control-Option-D is used by another app, so it does not work here. Use the menu bar icon to show the keys." Before: the shortcut simply did nothing.
- New in 0.17: the three small buttons in the top line now read "Search", "Set up" and "Hide". Before: a magnifier, a gear and a cross, with no words. Hide has no cross any more, so the cross means "remove" only, in Set up keys.
- New in 0.27: a click on a key with the light-grey ring in its bottom-left corner asks first: the key turns red and says "Sure?" with "Press again" under it, for 3 seconds. Click it again within the 3 seconds and it does its job. See "Keys that ask first: press again" below.

#### The look of a key

- A key is a flat coloured tile with a white hand-drawn icon and a short title.
- Each kind has its own colour: apps wear the colour of their own icon (since 0.27, see below; before: all blue), links raspberry (since 0.28; before: teal), Raycast red, keyboard shortcuts purple, typed text amber, music and sound green, moving around grey-blue.
- New in 0.28: a link key does not always wear raspberry. A link to one of your apps wears that app's colour; a link to a website wears the colour of the website's own icon (red for a video site). Raspberry is for a link with no icon yet, a site without an icon, or no internet. A Live key that shows nothing special wears the colour of the app it opens (Garmin keys, weather, Training today, Recent file).
- A key that opens an app shows the app's own icon, unless you pick a hand-drawn one.
- Since 0.9.3 a key can also show a picture of its own, for example an app's real icon, instead of a white drawing. This works for any key, also one that opens a web address or a file. The picture has rounded corners like an app icon and sits on the key's usual colour (links: raspberry since 0.28, before teal). If the picture file is gone, the key shows the usual drawing for what it does.
- The pictures are files in the folder "Pictures" beside your keys. The AMS Apps Overview tool puts them there. There is no button to choose a picture in the app yet.
- A key that opens an app and has no words of its own shows the app's name, for example Mail, Safari or Calculator. Words you write on a key always win. This is the same on the box, on the screen and on the iPhone.
- There are 257 hand-drawn icons to pick from. Since 0.9.2 they include a house, arrows in all four directions, and window top half and bottom half next to the left half, right half and full window drawings. Since 0.9.4 there is also a drawer. Since 0.10 there are a microphone and a crossed-out microphone. Since 0.18 there is also a fan with three blades.
- New in 0.10: timer keys are amber, switch keys and Apple Shortcut keys are purple, and an "Open app" key is coloured like any app key (blue until 0.26; since 0.27 the colour of its app). The microphone light is red while a microphone is in use and grey-blue while it is free.
- New in 0.11: the five keys that show something at a glance put the value in large white words where the drawing normally is, with small words under it. See "Keys that show something at a glance" below. Next event and Desk are blue, Weather is teal, Due today is purple, Album cover is green, and Body Battery is green, amber or red by its number. New in 0.12: a glance key can also change its colour with its value. The five new kinds are Garmin number (teal), Mac at a glance (grey-blue), World clock (grey-blue), Sunrise and sunset (amber) and Free until (green or red, by your calendar).
- New in 0.13: "On the Mac" keys are purple like shortcut keys. "Join the meeting" is blue, "Spotify playlist" is green, "Search for the copied text" is teal (since 0.28: raspberry), and "Counter" and "Stopwatch" are amber. Two new drawings to pick: an eject mark and a video camera, so there are 256 to choose from.
- New in 0.14: "PARAGON" keys are purple, like shortcut keys. "Focus rounds (PomoTimer)" keys are amber while nothing runs, then red during a focus step, green during a pause or long break, and amber again during start-up, preparation and cool-down. "Due today" turns red when something is overdue. A "Spotify playlist" key shows the playlist's own cover once it is found.
- New in 0.15: calmer colours. Red is kept for real trouble. The "Focus rounds" key is purple while you focus (before: red); the pause stays green, and start-up, preparation and cool-down stay amber. "Body Battery" is green from 50, teal from 25 to 49 (before: amber; since 0.28 that teal is the blue of the board app's icon) and amber below 25 (before: red). "Stress today" is green when resting, teal when low or medium (medium was amber) and amber when high (before: red). "Resting pulse" shows no colour from 5 beats over your usual (before: amber) and amber from 8 over (before: red). Red stays for: Mac very busy, Mac battery low, free space low and a PARAGON task overdue. A number the watch has not renewed for more than 3 hours turns grey-blue (see "Garmin number key").
- New in 0.16: darker amber and green, so the white words are easier to read. Amber went from 0.73 / 0.47 / 0.06 to 0.62 / 0.38 / 0.04, and green from 0.18 / 0.61 / 0.31 to 0.14 / 0.52 / 0.26. The buttons in Settings use the same green, so they are a little darker too. The headings are as before.
- New in 0.16: "Breathing pacer" is green, like the music keys. "Progress bar" is purple while a focus round runs and amber for a timer. "Now on my plan" is purple, like the other PARAGON keys. An "Often used" key wears the colour and picture of the key it stands for. A Weather key that is more than 2 hours old turns grey-blue (see "Weather key").
- New in 0.27: app keys look like their app. Before: every key that opens an app was the same blue, the colour for "Apps", with the app's icon in the middle. Now: such a key takes the main colour of its app's own icon. The Mac reads that colour from the icon by itself; nobody picks it by hand. A green icon gives a green key, a lilac icon a dark lilac key, a dark blue icon a dark blue key. The same goes for a key that shows an app's own picture (see "Since 0.9.3" above) and for a Raycast key that shows its extension's icon: a music player's green logo gives a dark green key. The box, the keys on the Mac screen and the iPhone and iPad all show it. Blue no longer means "app" on its own.
- New in 0.27, how the colour is made to fit: a light colour is made deeper, so the white name stays easy to read. A green-blue (teal) colour is moved to a true green or a true blue. (In 0.27 teal stayed the colour of links; since 0.28 links are raspberry and teal is gone from the keys.) An icon with almost no colour (black and white) gives a dark graphite key. A key with a colour of its own, set in Set up keys, keeps its own colour. Keys with a drawn mark (the fan keys, the Live figures and the Do keys) keep the colours they had.
- New in 0.27: in Settings, part "Keys", there is a choice "App keys": "App colour" (the standard, as described above) or "Whole icon". With "Whole icon" the app's icon fills the whole key and the name stands on a dark strip at the bottom of it. The choice changes the box, the keys on the Mac screen and the iPhone and iPad together. See "Settings" below.
- New in 0.27: a key that asks first shows a small light-grey ring in its bottom-left corner. See "Keys that ask first: press again" below.

#### Set up keys

- Open it from the menu. Page groups are on the left, under "Page groups": add ("Add a page group"; the new one is named "New page group"), rename, delete, make default, and "Use with apps".
- New in 0.17: the two look-alike "+" buttons now have words. The one beside "Page groups" reads "+ Page group" and the one after the page names reads "+ Page". Before: both were just a "+".
- New in 0.10: the + beside "Page groups" now opens a small list: "Empty page group" and four ready-made ones. See "Ready-made page groups" below. Under the page's buttons there is also "Add an “Open apps” folder". See "Open app keys" below.
- New in 0.11: six more kinds under "What it does": "Next event", "Weather", "Due today", "Album cover", "Body Battery" and "Desk". The Weather key has a field for the town, and the Desk key has the button "Take the desk as it is now" and a list of the apps it holds.
- New in 0.12: five more kinds under "What it does": "Garmin number", "Mac at a glance", "World clock", "Sunrise and sunset" and "Free until". Garmin number and Mac at a glance have a list to pick the number from. World clock and Sunrise and sunset have a field for the town.
- New in 0.13: six more kinds under "What it does": "On the Mac", "Join the meeting", "Spotify playlist", "Search for the copied text", "Counter" and "Stopwatch". "On the Mac" has a list of six choices. "Spotify playlist" has a field for the link, and "Search for the copied text" has a list of five search sites. "Switch (on or off)" has a fourth choice, "Keep the Mac awake".
- New in 0.14: two more kinds under "What it does": "PARAGON" (a menu of four choices: Inbox, Next task, Task from the copied text, Quick note) and "Focus rounds (PomoTimer)" (a menu of five ready-made plans, and a button to read your own templates). "Quit all apps" now fills its list "Stays open" for you, with a button "Take the apps open now".
- New in 0.15: "What it does" is now a button that opens a list with a search field on top and the 42 kinds under 8 coloured headings: Open, Type and press, Music and sound, Time, At a glance, On the Mac, Moving around and Nothing. Before: one long menu of 42 lines. Type a few letters and the list shrinks; a few other words work too, for example "countdown" finds Timer. Return takes the first kind shown. Escape closes the list.
- New in 0.15: drop it on a key. See "Drop it on a key" below.
- New in 0.16: three more kinds under "What it does", so now 45: "Breathing pacer" and "Progress bar (part of a row)" under Time, and "Often used key" under Open. PARAGON has a fifth choice, "Now on my plan". See "Breathing pacer key", "Progress bar across keys", "Often used keys" and "Now on my plan" below.
- New in 0.16: wrong input is said at once. A link key with text that is neither a file nor a web address (for example it has a space) gets a red line: "This is not a web address or a file. Check it for spaces, or choose a file with the button." The key counts as broken. A bare name like "example.com" gets a grey note that it opens as https://example.com.
- New in 0.16: a town (Weather, World clock, Sunrise and sunset) is looked up when you leave the field, press Return or Save. A town that is not found says in red "Town not found. Check the spelling." A found one says in grey, for example "Lisbon, Portugal". With no internet nothing is shown. A Spotify playlist text that is no Spotify link says in red "This is not a Spotify link. In Spotify choose Share › Copy link, then paste it here." An empty field still says "No Spotify link yet".
- New in 0.16: the red close button of Set up keys asks "Save the changes to this key?" when a key is half edited. Save, Don't save, or Cancel, which keeps the window open.
- New in 0.16: "All pages" has a button "Save as PDF…". See "Save your keys as a PDF" below. The menu bar menu has "New key from…" (see below), and Settings › Key use can suggest a key (see "The deck suggests a key").
- New in 0.16: under the page's buttons, next to "Add an “Open apps” folder", there is "Add an “Often used” folder". The ready-made list under the + beside "Page groups" has a fifth page group, "My AMS apps" (see below). In the column of page groups, under "Use with apps", a page group can have hours (see "Hours for a page group").
- In the middle are the 15 keys, with the pages and folders of the page group above them. You can add and delete pages.
- Since 0.5, "All pages" (top right of the Keys column) shows every page group with every page and folder as a small picture of its 15 keys. Under each picture are its name and the number of keys; a folder has the folder mark; the page you are editing has a coloured frame. Click a page to open it for editing. "Back to the keys", or Escape, goes back.
- Click a key to edit it on the right: Title, Icon, Colour and "What it does". For a key that shows a picture, the Icon button says "Own picture". Picking a drawing, or "Automatic", replaces the picture.
- New in 0.24: beside the Icon there is a "Colour" well (Apple's colour picker). Pick a colour and the key wears it on the box, on the screen and on the iPhone and iPad. The small button "Kind's colour" puts the colour of its kind back. Keys whose colour already says something (the microphone light, Weather, Due today, PARAGON, Training today, Steward: to decide, Focus rounds, Body Battery, the Garmin numbers, Mac at a glance, World clock, Free until and the progress bar keys) show no colour well and keep their colour.
- Every edit has Cancel and Save. Escape is Cancel.
- "Clear key" empties a key. "Try it" runs the key.
- Move keys by dragging: drop a key on another place to move it there, or to swap with the key that is there. Drop a key on a page chip at the top to send it to that page, to the same place. A key already there swaps. A folder key takes its folder along.
- Copy and paste: with a key picked, Command-C copies it and Command-V pastes it. The pasted key replaces the picked one. This works when you are not typing in a text field.
- "Duplicate page" (beside Delete page) copies the page and its folders. The copy is named "… copy". "Duplicate page group" (beside Make default) copies the page group. The copy belongs to no app yet.
- Undo and Redo: Command-Z and Shift-Command-Z, or the two buttons in Set up keys. They go back through the last 30 changes for as long as the app runs. The safety copies on disk stay as before.
- A broken key has a red mark in its corner, on the screen and in Set up keys. Pick it and one line tells you what is missing.
- Since 0.5, under "What it does" there is a second picker, "Long press". See "Long press: a second action" below. Under the 15 keys there is a row "Favourites" of 5 places. See "The favourites row" below. New in 0.20: right under "Long press" there is a third picker, "Double press". See "Double press: a third action" below. Its note in the check for broken keys starts with "Double press:".
- New in 0.19: the window is taller and nothing is cut off. Before: it was 620 points high, but the middle column had grown taller than that, so the top of the left column (the name of the first page group) and the first line of the right column were cut off under the title bar, and the bottom line with Undo, Redo and Done was pushed out of the window. Now: the window is up to 840 points high (never taller than the screen allows; 789 on this MacBook as its screen is set today), everything starts at the top, the bottom line with Undo, Redo and Done is always in sight, and the left and middle columns scroll by themselves if a screen is too small for them.
- New in 0.19: in the left column, under each page group's settings, there is a box "Several pages at once". See "Choose which pages show together" below.
- New in 0.26: in the page group's settings there is a switch "Hub — a start screen". It marks the page group as a Hub. See "Hubs: start screens" below.
- New in 0.27: in the key's settings on the right there is a checkbox "Ask first — press again to do it". It is on by itself for Quit all apps, Empty the bin, Eject all disks, Lock the Mac, the Switch key "Keep the Mac awake" and Raycast's "Hide all apps". Turn it off to make such a key act at once. Turn it on for any other key to make it ask first. Before: only Quit all apps, Empty the bin and Eject all disks had a tick "Ask first", and it opened a window. See "Keys that ask first: press again" below.

#### Choose which pages show together

- New in 0.19. An iPad on its side can show 4 pages at once (2 above, 2 below) and an iPhone 2 side by side. This is the setting "Several pages at once" in the iPhone and iPad app. Before: only the app decided which pages. The page you were on always came first (top left), then the next pages of the page group in their order, going round, then the group's folders. So a tap on a page in the navigation picture moved that page to the top left and shuffled the other three. You could not place pages yourself.
- Now: in Set up keys, in the left column under each page group's settings, the box "Several pages at once" has four places, numbered 1 to 4. 1 is top left, 2 is top right, 3 is bottom left and 4 is bottom right, as on an iPad on its side. An iPhone shows places 1 and 2.
- You drag a page, or a folder, from the row of pages above the keys into a place. Dropping on a place that is taken replaces what was there. Dragging from one place to another swaps the two. The small cross in the corner of a place empties that one place. The button "Let the app choose" empties all four places, and then everything is as before.
- Each page group has its own four places. They are saved with the keys. An empty place says "The app chooses" under it.
- The rule: pages you placed always show in their places. Going to one of them (a tap in the navigation picture, a folder key, Back) changes nothing on the screen except which one is "the page you are on". Places you left empty are filled by the app as before, starting with the page you are on.
- When all places are taken and you go to a page that is not one of them, that page shows in place 1 for the moment. Your own page comes back there as soon as you go to one of your placed pages again.
- A page or folder that is gone no longer counts: its place is empty. The box, if it is plugged in, and the keys on screen on the Mac still show just the first page. The iPhone and iPad app 0.31 showed the name of the page you are on in blue; since 0.36 the page you are on is shown by a bold name and a thicker frame (see the iPhone and iPad guide).

#### Long press: a second action

- Every key can have a second action that runs when you hold it. Set it in Set up keys: pick the key, and under "What it does" use the picker "Long press". Choose Nothing, or anything a key can do except "Folder of keys", and fill it in like the normal action.
- A key with a long-press action shows a small white dot in its top right corner: on the box, on the keys on screen and on the iPhone and iPad.
- Hold the key for half a second (0.5 seconds). On the iPhone and iPad a long press gives a stronger buzz. On the Mac's keys on screen, hold the mouse button. On the box, hold the key.
- A long press on a key that has no second action does the usual thing, as if you had tapped.
- New in 0.13: on a Counter key or a Stopwatch key, a long press sets it back to 0. It needs no setting, and the key shows no white dot for it. If you give such a key a long press of your own, that one runs instead.
- On the box and on the Mac's keys on screen, a key with a long-press action acts when you let go: the usual action if you let go early, the second action if you are still holding after half a second. All other keys act at once, as before.
- A long-press action that is broken (for example its app is gone) shows the red corner. In Set up keys the reason starts with "Long press:".
- New in 0.20: the white dot keeps its one meaning, hold. A key with a double press shows a different mark, "×2", beside it. A key can have both. The long press still works on a key that has both: hold it for half a second.
- Not yet tried on the real box. The box is away until January 2027.
- New in 0.27: if the long-press action is one that asks first (for example Quit all apps), holding the key does not do it at once. The key turns red and says "Sure?" with "Press again" under it for 3 seconds, and the second press does that action. See "Keys that ask first: press again".

#### Double press: a third action

- New in 0.20. Every key can have a third action that runs when you press it twice. Before: a key had its usual action and, since 0.5, a long press. Now: a double press as well.
- Set it in Set up keys: pick the key, and right under "Long press" at the bottom of the right column there is "Double press". It offers the same list of things a key can do, and the same fields. "Nothing" means no double press, and that is how every key is at first. No key of yours has a double press yet.
- A key with a double press shows a small white "×2" in its top right corner, to the left of the place of the long-press dot: on the box, on the keys on screen and on the iPhone and iPad. The dot still means only "hold". A key can have both, the "×2" and the dot side by side.
- How to press it: two presses within a third of a second (0.33 seconds). It works on the Stream Deck box's keys, on a click on the keys on screen, on a tap on the iPhone and iPad (the 15 keys and the favourites), and by a link (see "Press keys from Raycast and by link"). While the keys on screen take the keyboard, the key's letter typed twice within a third of a second counts too.
- The price, said plainly: a key that has a double press waits a third of a second after one press, to see whether a second press follows, and only then does its usual thing. Every key without a double press acts at once, exactly as before. On the box and with the mouse the wait starts when you let the key go.
- A double press on a key without one is two presses, one after the other, as before.
- Favourites can have a double press too. So can a key that only moves around (a page, a folder or a page group key).
- A double-press action that is broken (for example its app is gone) shows the red corner. In Set up keys the reason starts with "Double press:".
- Your keys file was not changed by this, and files from before are read as they are. Not yet tried: the double press on the real box, and a real finger double-tapping on the iPhone or iPad with this Mac.
- New in 0.27: if the double-press action is one that asks first, the double press shows "Sure?" and "Press again" as well, and the second press does that action. See "Keys that ask first: press again".

#### Keys that ask first: press again

- New in 0.27. Before: Quit all apps, Empty the bin and Eject all disks asked on the Mac in a window (unless set to "without asking"). Every other key acted at once. Now: any key can ask first, and the question is on the key itself, on every screen the key is on.
- The sign: a key that asks first shows a small light-grey ring in its bottom-left corner. Press it once. It turns red and says "Sure?" with "Press again" under it, for 3 seconds. Press it again within the 3 seconds and it does its job. If you wait, it goes back to its usual look and nothing happens.
- It works the same on the Stream Deck box, on the keys on the Mac screen, on the iPhone and iPad (it needs the iPhone and iPad app 0.36 for the look) and on the favourites. It also works for a long press or a double press whose action asks first: the second press then does that action.
- These keys ask first by themselves: Quit all apps, Empty the bin, Eject all disks, Lock the Mac, the Switch key that lets the Mac sleep or keeps it awake (it says "May sleep" or "Awake"), and Raycast's "Hide all apps".
- Any other key can be set to ask first: in Set up keys, pick the key and tick the new checkbox "Ask first — press again to do it". Turn the checkbox off on one of the keys above and that key acts at once.
- Changed for Quit all apps, Empty the bin and Eject all disks: after "press again" they no longer ask again in a window on the Mac. One question is enough. A press that comes in by a link (from Raycast or a web link) still asks in the window on the Mac, as before.
- The ring and the red "Sure?" key come from the Mac: the iPhone and iPad need this Mac at 0.27 to show them. Not yet tried on the real box.

#### What a key says it does

- New in 0.20. Every kind of key now has words that say what it will do, for example "Opens Safari", "Presses ⌘N", "Fans: Cool for 10 minutes" or "Goes to the page “Money”". Before: nothing said it, and you had to remember or open Set up keys. Up to three lines per key: a tap (on the Mac a click), a hold (only when holding does something else) and twice (only when the key has a double press).
- On the Mac's keys on screen: rest the mouse pointer on a key for one second. A small light plate over the other half of the keys says "Click …", "Hold …" and "Twice …". Move the pointer away, or click, and it goes.
- On the iPhone and iPad (app 0.32) the same words show with the new "Explain" button. The Mac sends them, so the button only shows while the phone is connected to a Mac with 0.20 or later. With an older Mac the button is not there. With an iPhone or iPad app 0.31 and this Mac, everything works, and the phone has no Explain button.

#### The favourites row

- 5 keys that stay in place on every page and in every page group. They show only on the iPhone and iPad, as a row under the 15 keys.
- Set them up on the Mac in Set up keys: under the 15 keys there is a row "Favourites" of 5 places. Click one and edit it like any key: title, icon, what it does, and a long press too.
- A favourite can be anything except a folder or Back. Copy and Paste work on favourites. Dragging does not.
- A favourite that moves to another page or page group moves the place of the iPhone or iPad when it has its own keys, and otherwise the Mac's place.
- The favourites are not shown on the box, which has 15 keys, nor on the Mac's keys on screen.
- On the iPhone and iPad, Settings has a switch "Favourites row" (on at first). The row only shows when at least one favourite is set.
- They need Mac 0.5 and iPhone and iPad 0.7.

#### Broken keys and "Check keys"

- A key is broken when its app, file or folder, Raycast extension, folder page or page group is gone. It gets a red mark in its corner.
- In Settings, "Check keys" has the button "Check all keys". It lists every broken key as "Page group · Page · key: reason".
- Fix a broken key in Set up keys: pick it and choose again what it does.

#### What a key can do

- Open an app. Open a link or a file: web pages, folders and files.
- Raycast: run a Raycast command. Keyboard shortcut: press the keys to record them.
- Type text. Music and sound: play or pause, next, previous, volume up, volume down, mute.
- Folder of keys opens another page of keys, and Back returns. Next page and Previous page move between pages.
- Switch page group changes the page group. Several things in a row runs steps one after another, a third of a second apart, unless you put a "Wait" step between two of them (since 0.10). See "Several things in a row and Wait".
- Since 0.10, six more kinds: "Timer", "Switch (on or off)", "Run an Apple Shortcut", "List to pick from", "Open app" and "Microphone light". That makes 23 kinds of key, instead of 17. See the parts after "Recent file key".
- Since 0.11, six more kinds: "Next event", "Weather", "Due today", "Album cover", "Body Battery" and "Desk". That makes 29 kinds of key, instead of 23. See the parts after "Ready-made page groups".
- Since 0.12, five more kinds: "Garmin number", "Mac at a glance", "World clock", "Sunrise and sunset" and "Free until". That makes 34 kinds of key, instead of 29. See the parts after "Body Battery key".
- Since 0.13, six more kinds: "On the Mac", "Join the meeting", "Spotify playlist", "Search for the copied text", "Counter" and "Stopwatch". That makes 40 kinds of key, instead of 34. "Switch (on or off)" also has a new choice, "Keep the Mac awake". See the parts after "Desk key".
- Since 0.14, two more kinds: "PARAGON" and "Focus rounds (PomoTimer)". That makes 42 kinds of key, instead of 40. "Due today" now counts PARAGON tasks. See "PARAGON keys" and "Focus rounds key" after "Stopwatch key".
- Since 0.15, the 42 kinds are not a long menu any more: "What it does" opens a list with a search field and 8 coloured headings. "Garmin number" has seven numbers to pick from, instead of five.
- Since 0.16, three more kinds: "Breathing pacer", "Progress bar (part of a row)" and "Often used key". That makes 45 kinds of key, instead of 42. PARAGON has a fifth choice, "Now on my plan". See the parts after "PARAGON keys".
- Since 0.23, one more kind: "Training today", in the same group as the PARAGON kinds. It shows today's training session from AMS Triathlon Training. See "Training today key" after "PARAGON keys".
- Since 0.25, one more kind: "Steward: to decide", in the group "At a glance" beside "Training today". It shows how many bank rows wait in AMS Financial Steward's To decide. See "Steward: to decide key" after "Training today key".
- Since 0.7, two more: "Recent app" (the app you used before the one in front) and "Ask AI (copied text)" (opens Raycast AI Chat with your copied text). See the next two parts.
- Since 0.8, two more: "Last copied text" and "Recent file". See the two parts after "Ask AI about copied text".
- Nothing leaves the key empty.
- Since 0.5, every key can have a second action on a long press, and 5 favourite keys stay on every page for the iPhone and iPad.

#### Recent app key

- New in 0.7. In Set up keys, under "What it does", choose "Recent app" and then 1st, 2nd or 3rd.
- The key shows the icon and name of an app you used before the one in front. 1st is the app you used just before this one, 2nd is the one before that, 3rd the one before that.
- The picture changes by itself as you switch apps, on the box, on the keys on screen and on the iPhone and iPad. Press the key and that app comes forward.
- Deck Mate's own windows never count as an app you used.
- The list is remembered when the Mac restarts.
- Until enough apps have been used, the key shows a clock drawing and the word "Recent" in the plain app blue, because it has no app of its own yet.
- Put three of them side by side, set to 1st, 2nd and 3rd, and you have your last three apps.

#### Ask AI about copied text

- New in 0.7. In Set up keys, under "What it does", choose "Ask AI (copied text)".
- Press the key and Raycast AI Chat opens with the text you copied last already filled in. The key is Raycast red, with an AI drawing and the title "Ask AI".
- If nothing is copied, or you copied a picture, AI Chat just opens.
- Very long text is cut at 4,000 characters.
- New in 0.15: a copy that a password manager marked as secret is not used. Before: it was sent to AI Chat like any other text. Now: AI Chat just opens, with nothing filled in.
- Not yet tried against the real Raycast. This is a first version: if the text does not arrive in AI Chat, tell me.

#### Last copied text key

- New in 0.8. In Set up keys, under "What it does", choose "Last copied text" and then 1st, 2nd or 3rd.
- 1st is the text copied just before the current one, 2nd the one before that, 3rd the one before that. The key shows the first words of that text, up to 18 letters.
- Press the key and that text is pasted where your cursor is. It also becomes the text you copied last, so pressing Command-V does the same.
- Deck Mate remembers your last 4 copied texts: the current one and three before it. They are kept in memory only. They are never written to a file and are gone when the app quits.
- A copy that a password manager marks as secret is skipped, so passwords never show on a key. Since 0.15 the keys "Search for the copied text", "Ask AI" and PARAGON "Task from the copied text" skip such copies too.
- Deck Mate only watches what you copy while at least one such key exists in your setup.
- It needs the same one-time Accessibility yes as "Type text".
- The key is amber, like the other keys that type text.
- On the iPhone and iPad the key shows too, drawn by the Mac. The first words of a copied text are visible on the key.
- New in 0.9: a fourth choice, "A list to pick from". The key shows a clipboard drawing and the words "Copied texts".
- Press it and a small list opens at the mouse pointer on the Mac. It shows your earlier copied texts, up to three, each with its first 60 letters.
- Click one and it is pasted where your cursor is, exactly like the 1st, 2nd and 3rd keys.
- Click anywhere else, press the key again, or wait 10 seconds, and the list goes away.
- Pressed from the iPhone, iPad or the box, the list also opens on the Mac, because the choice is made with the mouse.

#### Recent file key

- New in 0.8. In Set up keys, under "What it does", choose "Recent file" and then 1st, 2nd or 3rd.
- 1st is the file you opened last, 2nd the one before that, 3rd the one before that. The key shows the name of the file. Press it and the file opens.
- The list comes from the Mac's own record of opened files. Only the last 7 days count, and only files in your home folder. Folders, apps, hidden files and anything in the Library folder are left out.
- Deck Mate only looks this up while at least one such key exists in your setup.
- The key wears the colour of the app that opens the file (since 0.28; before: teal, like the other keys that open files and links). Until there is a file for its place, it shows "Recent file".
- On the iPhone and iPad the key shows too, drawn by the Mac.

#### Timer key

- New in 0.10. In Set up keys, under "What it does", choose "Timer" and pick the minutes: 1, 2, 3, 5, 10, 15, 20, 25, 30, 45 or 60.
- Press the key and the timer starts. Changed in 0.16: the key counts in whole minutes. While more than 60 seconds are left it says for example "21 min" ("75 min" for an hour or more), at exactly one minute "1:00", and only in the last minute it counts seconds, for example "0:59". Before: it counted every second, for example "4:59". Press again and it stops.
- When the time is up, the Mac plays one soft sound ("Glass", a little quieter than before) and the key says "Done" for one minute, or until you press it. Before 0.16 the sound played twice, 1.2 seconds apart. The end and the word "Done" come on time, as before. A focus round makes no sound in Deck Mate (PomoTimer plays its own). The stopwatch keeps its seconds.
- A key without a title shows "5 min" (or whatever minutes you picked). Words you write on a key win.
- Two keys with the same minutes are the same timer: start one and the other counts down too.
- The key is amber. The countdown shows on the box, on the keys on screen and on the iPhone and iPad.
- A timer is forgotten when Deck Mate quits.

#### Switch key (on or off)

- New in 0.10. In Set up keys, under "What it does", choose "Switch (on or off)". It has three choices, since 0.13 a fourth, "Keep the Mac awake", since 0.18 three more, "Fans: Automatic", "Fans: Cool" and "Fans: Full", since 0.21 an eighth, "Fans: chip temperature", and since 0.22 a ninth, "Fans: fan speed", and since 0.29 two more, "Fans: Cool for 1 minute" and "Fans: Full for 1 minute". That makes eleven.
- New in 0.13: "Keep the Mac awake". While it is on, the Mac and its screen do not go to sleep by themselves. Press again to switch it off. It is off again after AMS Deck Mate quits or the Mac restarts. Without a title the key says "Awake" or "May sleep".
- "Dark mode" switches the Mac between light and dark. The first time, the Mac asks once whether Deck Mate may control "System Events". Choose Allow.
- "Mute the sound" mutes and unmutes the Mac.
- New in 0.18: fan keys. "Fans: Automatic", "Fans: Cool" and "Fans: Full" set the fan speed of your MacBook. For this you need AMS Fan Menu (version 0.2 or newer; since 0.19 version 0.3.1 or newer) on this Mac. Deck Mate never touches the fans itself. It only asks AMS Fan Menu.
- A press asks AMS Fan Menu for that choice. Automatic: the Mac runs the fans itself. Cool: a middle speed. Full: top speed. The speeds are the ones set in AMS Fan Menu.
- If AMS Fan Menu is not open, the press opens it first and asks about a second and a half later. If it is not installed, the press does nothing and the note says "AMS Fan Menu is not on this Mac". After a press the note says, for example, "Fans: Cool". Set up keys also marks a fan key as a key that cannot work while AMS Fan Menu is not on this Mac.
- The fan key of the choice that is on right now shows the small switch mark filled. The other fan keys show it as an outline. It is the same mark as on every switch key. Filled means on, outline means off.
- The keys follow AMS Fan Menu within a moment (about two seconds at most). That is also so when you change the choice in the Fan Menu panel, or when Fan Menu changes it by its own rules (on battery, a timed choice running out, too hot, sleep). If Fan Menu is on a choice that has no key (Quiet, My speed, Follow temperature), no fan key is filled.
- One difference from the other switches: a second press on a fan key that is already on changes nothing. To leave Cool, press Automatic (or Full).
- New in 0.19: Cool and Full last 10 minutes. The Cool key and the Full key ask AMS Fan Menu for 10 minutes. After 10 minutes AMS Fan Menu gives the fans back to the Mac by itself and its choice goes to Automatic, so the Automatic key shows the filled switch mark again. Before (0.18): Cool or Full stayed on as long as the "For" line in AMS Fan Menu said, and with its usual pick "Until I change" that meant for good. The Automatic key is unchanged and has no time.
- A second press on the same Cool or Full key starts the 10 minutes afresh. For this you need AMS Fan Menu 0.3.1 or newer. With an older AMS Fan Menu the Cool and Full keys do nothing.
- New in 0.29: a double press on the Cool or Full key gives 1 minute. Before: the Cool and Full keys always asked AMS Fan Menu for 10 minutes and had no double press. Now: a single press still asks for 10 minutes, and a double press (two clicks within a third of a second) asks for 1 minute. After the minute AMS Fan Menu gives the fans back to the Mac (Automatic), as after 10 minutes. The two keys show the small white "×2", and a single press on them waits a third of a second, as on every key with a double press.
- New in 0.29: in Set up keys, "Switch (on or off)" also offers "Fans: Cool for 1 minute" and "Fans: Full for 1 minute". Pick one as the double press of a key (under "Double press"), or as a key of its own: such a key reads "Cool 1 min" or "Full 1 min" while it is off, and the minutes left while it is on. A fan key can ask for whole minutes from 1 to 600; Set up keys offers 10 and 1. For the 1 minute you need AMS Fan Menu 0.3.1 or newer; an older one does nothing.
- New in 0.20: the fan key that is on shows the minutes left. Before (0.19): the Cool and Full keys always read "Cool 10 min" and "Full 10 min", whether they were on or off. Now: the key of the choice that is on shows what is left, for example "Cool · 8 min", and in the last minute "Cool · <1 min". Whole minutes, rounded up, the same count AMS Fan Menu shows. The key of a choice that is off still reads "Cool 10 min" or "Full 10 min": that is what a press gives.
- A choice that is on with no end (set in AMS Fan Menu itself with "Until I change") reads just "Cool" or "Full". "Automatic" never shows minutes.
- The key is drawn again when the minute changes, not every second. Deck Mate still looks at AMS Fan Menu's note every 2 seconds, as before, and at once when AMS Fan Menu says it changed. A fan key with a title of your own keeps that title: the live words only show on a key without a title. This needs AMS Fan Menu 0.3.1 or newer, as before; AMS Fan Menu itself did not change. The iPhone and iPad need no update for this: the Mac draws the keys.
- A fan key is purple like every switch key. Its drawing is a fan with three blades, the same as AMS Fan Menu shows in the menu bar. Without a title it says "Automatic", "Cool 10 min" or "Full 10 min" while the choice is off (before 0.19: "Cool" and "Full"), and while it is on, the minutes left, for example "Cool · 8 min" (since 0.20). In Set up keys the picker and the Raycast commands read "Fans: Cool for 10 minutes" and "Fans: Full for 10 minutes".
- The iPhone and iPad app need no update. The Mac draws the keys, so the fan keys show and work there by themselves.
- New in 0.22: "Fans: fan speed". Like the chip key, this key is not a switch: it shows how fast the Mac's fans turn, in turns per minute, live, for example "Fans 1,650". With two fans it shows the faster one. "Fans off" means every fan stands still. "Fans –" means there is no fresh reading (AMS Fan Menu is not running, is older than 0.6, or its note is more than 30 seconds old). A press opens the large graph window of AMS Fan Menu (it opens AMS Fan Menu first if it is not running), the same as the chip key. It has no long press of its own. It is purple like every switch key and shows no switch mark, because a speed is not on or off.
- New in 0.21: "Fans: chip temperature". This key is not a switch: it shows the Mac's chip temperature in whole degrees, live, for example "Chip 56°". A press opens the large graph window of AMS Fan Menu (it opens AMS Fan Menu first if it is not running). It needs AMS Fan Menu 0.6 or newer on this Mac, which writes the temperature down every 5 seconds. Without it, or when AMS Fan Menu is not running, the key reads "Chip –" (and a press still asks for the graph). It has no long press of its own. Deck Mate looks every 2 seconds and draws the key again only when the whole degree changes. It is purple like every switch key and shows no switch mark, because a figure is not on or off.
- "Two things in turn": you set what happens when it goes on and what happens when it goes off. The key remembers which one it is, also after a restart.
- The key shows a small switch mark in its top-left corner: filled when on, an outline when off. On a fan key, filled means this fan choice is on right now.
- A key without a title says "Dark" or "Light", "Muted" or "Sound on", "On" or "Off".
- Dark mode and mute follow the Mac also when you change them somewhere else. Mute follows within about two seconds.
- The key is purple.
- New in 0.27: the key "Keep the Mac awake" (the one that says "May sleep" or "Awake") asks first by itself: the first press shows "Sure?" and "Press again" for 3 seconds. Before: it switched at once. Turn off "Ask first — press again to do it" in Set up keys to have it switch at once again.

#### Apple Shortcut key

- New in 0.10. In Set up keys, under "What it does", choose "Run an Apple Shortcut".
- Pick one of the Shortcuts from the Shortcuts app in a list ("Pick a Shortcut…"), or type its name.
- Press the key and that Shortcut runs. The key is purple.
- A key with no Shortcut picked gets the red corner "No Shortcut picked".
- New in 0.16: when a Shortcut fails, the key says so like any failed press, for example "The Shortcut “X” was not found", or "… did not finish" or "… could not be started". Before: no word.

#### List to pick from

- New in 0.10. In Set up keys, under "What it does", choose "List to pick from". One key opens a small list at the mouse pointer.
- Each entry has a name and does one thing: open an app, open a link or a file, run Raycast, press a keyboard shortcut, type text, music and sound, or run an Apple Shortcut.
- Click an entry to run it. A click anywhere else, a second press of the key, or ten seconds puts the list away.
- Tapped on the iPhone or iPad, the list shows on the Mac, because the choice is made with the mouse.
- An entry without a name shows what it does.

#### Open app keys

- New in 0.10. In Set up keys, under "What it does", choose "Open app" and pick 1st to 15th. The key stands for one of the apps that are open right now.
- The apps are in the order they were opened. An app keeps its place while it stays open, and a newly opened app goes to the end.
- The key shows that app's own icon and name. Press it and the app comes forward. With fewer apps open it says "No app".
- Under the page's buttons there is a new button "Add an “Open apps” folder". It puts a folder key on the first empty place of the page. Inside are Back and Open app 1 to 14, so the folder is always a live picture of what is open.
- When the page is full, it says so and changes nothing.

#### Microphone light

- New in 0.10. In Set up keys, under "What it does", choose "Microphone light".
- It shows whether any app is listening to the Mac's microphone right now. Red with a microphone and "Mic in use", or grey-blue with a crossed-out microphone and "Mic free".
- It changes within about two seconds. A press does nothing. It only looks and never changes the microphone.

#### Several things in a row and Wait

- The key "Several things in a row" was already there. New in 0.10 is the step "Wait": half a second, 1, 2, 3, 5 or 10 seconds between two steps. It is for an app that needs a moment to open.
- Without a Wait, steps still run a third of a second apart.
- A Timer, a Switch and "Run an Apple Shortcut" can also be steps.

#### Find a key

- New in 0.10. On the keys on screen, click the magnifier in the top line, or press Space or / while the keys have the keyboard (right after Control-Option-D).
- Type a few letters. Up to six keys from all page groups and pages are listed under the keys, when their title, page or page group holds every word you typed. Titles that start with the word come first. Each shows its place, "Page group · Page".
- Up and down arrows choose. Return, or a click, runs the key and shows its page. Delete takes a letter away. Escape leaves the search, and Escape again hides the keys.
- Keys that only move around (Back, next page, previous page) are not listed.
- While you search, letters go to the search and not to the keys.

#### Key use

- New in 0.10. Settings has a new part, "Key use", in the list on the left.
- Deck Mate counts each press of a key that does something on the Mac: from the box, the keys on screen, the keyboard, the iPhone and the iPad.
- It shows since which day it has counted, "Pressed most" (the five most pressed keys, with their numbers) and "Not pressed in the last 30 days". In the first 30 days that list says "Not pressed since <day>". It is a list for tidying up, each key as "Page group · Page · “Title”".
- Keys that only move around (folders, Back, pages, page group) and the microphone light are not counted.
- Only the number and the time of the last press are kept, in a small file "use.json" beside your keys file on this Mac. It is not part of the iCloud copy.

#### Ready-made page groups

- New in 0.10. In Set up keys, the + beside "Page groups" opens a small list: "Empty page group" and four ready-made ones: Finder, Safari, Notion and Fusion. Each has one page of keyboard-shortcut keys for that app.
- The new page group shows by itself when that app is in front. If another page group already belongs to that app (yours for Notion does), the new one belongs to no app and shows only when you pick it.
- If a page group of that name exists, the new one is named for example "Notion (ready-made)".
- Nothing you have is changed. Undo takes it back.

#### Keys that show something at a glance

- New in 0.11. Five new kinds of key show a value: Next event, Weather, Due today, Album cover and Body Battery. You find them in Set up keys, under "What it does".
- New in 0.12. Eleven more things to show at a glance, as five new kinds of key: Garmin number (five numbers to pick from; seven since 0.15), Mac at a glance (three numbers to pick from), World clock, Sunrise and sunset, and Free until. They are in Set up keys, under "What it does", and they look and work like the five above: the value in large white words where the drawing is, small words under it (your own title replaces the small words), and the drawing until a value is there.
- New in 0.12: a glance key can change its colour with its value, for example green when all is well and red when something needs you. Each part below says when.
- The value stands on the key in large white words, where the drawing normally is, with small words under it. If you gave the key a title, your title replaces the small words.
- Until a value is there, the key shows its drawing.
- They show on the box, on the keys on screen and on the iPhone and iPad (the Mac draws them), so the iPhone and iPad app needs no update.
- Deck Mate only looks things up while at least one key of that kind exists in your setup.

#### Next event key

- New in 0.11. In Set up keys, under "What it does", choose "Next event". The key is blue with a calendar drawing.
- It shows the next event in your calendars that has a time. All-day events are left out. It looks 7 days ahead.
- The large words: "Now" while the event goes on; for example "12 min" in the last hour before it starts; its time, for example "14:30", later today; the weekday, for example "Wed", on another day. On another day the time stands before the title in the small words, for example "09:00 Dentist".
- The small words are the event's title. With no event in the next 7 days the key shows a dash and "No events".
- A press opens the Calendar app. Under "Choose app…" you can pick another app instead, for example Fantastical.
- The first time, the Mac asks once whether AMS Deck Mate may see your calendar. Until then the key says "Press to allow". Choose "Allow Full Access".
- Deck Mate only reads. It never changes an event.
- If you said no, the key says "Calendar not allowed". Change it in System Settings › Privacy & Security › Calendars.
- The key follows changes in your calendar at once, and looks again every minute.
- New in 0.15: events that were cancelled, and events you declined, are left out. Before: a meeting you had declined could show as the next one.

#### Weather key

- New in 0.11. In Set up keys, under "What it does", choose "Weather" and type a town. The key is blue, the colour of the Weather app's icon, with a sun drawing (before 0.28: teal).
- The large words are the temperature in whole degrees Celsius, for example "3°". The small words are the sky in a word or two: Clear, Mostly clear, Partly cloudy, Cloudy, Fog, Drizzle, Rain, Snow, Showers, Snow showers or Thunder.
- Without a town the key says "Set a town".
- You can have several Weather keys with different towns. Give each key the town as its title to tell them apart. The title then shows instead of the sky.
- The weather is asked for again every 20 minutes. A press opens the Mac's Weather app.
- New in 0.11.1. Hold a Weather key down (a long press, half a second) to give it another town. A small window "Weather key" opens on the Mac with a field for the town. Type one, or pick one of up to six towns you used before from the list in the same field. Save (Return) or Cancel (Escape). The key shows the new town's weather within a few seconds. Undo in Set up keys takes it back.
- New in 0.12: the same long press now works for World clock and Sunrise and sunset keys too. The small window is now called "Town for this key" instead of "Weather key", and its list offers the towns you used on any of these three kinds of key.
- It works from the box, from the keys on screen (hold the mouse button) and from the iPhone and iPad (a long press there). The window always opens on the Mac; the iPhone and iPad say "Type the town on the Mac".
- If the Weather key has a long press of its own (set in Set up keys), that long press is kept instead. A Weather key does not show the small white dot for this; the dot still means a long press of your own. Like every key with a long press, a Weather key acts when you let go, so a short press opens Weather on release.
- Privacy: the free weather service Open-Meteo gets the town's name once, to find its place. After that it gets only that place (its position on the map). Nothing else about you goes out. There is no account and no key, and the Mac asks nothing.
- New in 0.16: a temperature that is more than 2 hours old turns the key grey-blue and the small words say for example "As of 14:20". Before: an old temperature stayed on the key for ever with no sign. A town you type in Set up keys is checked at once (see "Set up keys").

#### Due today key

- New in 0.11, changed in 0.14. In Set up keys, under "What it does", choose "Due today (PARAGON)". The key is purple with a tick drawing.
- Before (0.11 to 0.13): the key counted OmniFocus tasks, only while OmniFocus was open. Now: it counts the tasks in PARAGON that are due today. Your tasks are in PARAGON.
- The large words are the number of PARAGON tasks due today. When some are overdue, the small words say how many, for example "2 overdue", and the key turns red. Otherwise the small words say "Due today".
- A press opens Today in PARAGON.
- The numbers come from the small file PARAGON writes for its own widget, read every 60 seconds. They are as fresh as PARAGON's last reload on this Mac. See "PARAGON keys".
- A "Due today" key you already have changes by itself. There is nothing to set up. The question the Mac asked about controlling OmniFocus is not needed any more.
- Deck Mate only counts. It never changes a task.

#### Album cover key

- New in 0.11. In Set up keys, under "What it does", choose "Album cover". The key is green.
- It shows the cover of the song Spotify plays, filling the whole key, with the song's name on a dark band at the bottom. Until a cover is there it shows a music note.
- A press plays or pauses, like the other music keys. It needs the Mac's Accessibility yes, the same one as the shortcut, text and music keys.
- The cover appears with the next song change after Deck Mate starts, because Spotify only says what plays when something changes. Before that the key says "Nothing playing".
- The picture comes from Spotify's own open look-up, by the song's name only. Nothing about you is sent, and the Mac asks nothing.
- A podcast, an advert or a local file shows the song's name with the music note.
- Covers are kept in memory only.
- New in 0.16: when a cover could not be found, the key looks again at the next change of song. Before: it never looked again.

#### Body Battery key

- New in 0.11. In Set up keys, under "What it does", choose "Body Battery". The key has a battery drawing.
- The large words are your latest Body Battery, from your AMS Garmin Bridge Board, which runs on this Mac from login. The small words say "Body Battery".
- Changed in 0.15: the key is green from 50, teal from 25 to 49 (before: amber) and amber below 25 (before: red). Since 0.28 the 25 to 49 colour is the blue of the AMS Garmin board app's icon, no longer teal. It is grey-blue while there is no number.
- It asks again every 10 minutes. A press opens the board in the browser.
- Nothing leaves the Mac, and the Mac asks nothing.
- New in 0.15: when the board does not answer twice in a row, the key shows "–" and "Board off". Before: it fell back to its plain drawing, and a press opened a browser error. Now a press starts the AMS Garmin Bridge Board app, and the key asks again 8 seconds later. One missed answer keeps the numbers and asks again after a minute.
- New in 0.15: a number the watch has not renewed for more than 3 hours turns grey-blue, and its small words say "As of 06:29" (the time of the watch's last sync).

#### Garmin number key

- New in 0.12. In Set up keys, under "What it does", choose "Garmin number" and pick one of seven numbers from the list (five before 0.15). The key wears the blue of the AMS Garmin board app's icon (before 0.28: teal) unless it says otherwise below.
- All seven come from your AMS Garmin Bridge Board, which runs on this Mac from login, the same place the Body Battery key gets its number. One look at the board feeds all the keys and Body Battery. It asks again every 10 minutes. Nothing leaves the Mac, and the Mac asks nothing.
- New in 0.15: when the board does not answer twice in a row, these keys show "–" and "Board off" (before: they fell back to their plain look, and a press opened a browser error). A press then starts the AMS Garmin Bridge Board app, and the keys ask again 8 seconds later. One missed answer keeps the numbers and asks again after a minute.
- New in 0.15: steps, stress, resting pulse and Body Battery that the watch has not renewed for more than 3 hours turn grey-blue, and their small words say "As of 06:29" (the time of the watch's last sync).
- "Steps today": your steps so far, for example "8 412", with "Steps today" under it. The key turns green once you have reached your step goal for the day.
- "Sleep last night": the hours and minutes, for example "7:24", with Garmin's own word for the night under it, for example "Good". If the watch was not worn, the key shows a dash and "No sleep recorded".
- "Resting pulse": today's resting pulse, with "Resting pulse" under it. It is compared with the average of your last 7 days. From 5 beats over it, the small words say for example "+6 over usual", with no colour (before: amber). From 8 over it, the key turns amber (before: red).
- "Stress today": today's average stress number, with Garmin's own steps in words under it: up to 25 "Resting" (green), up to 50 "Low stress" (the board app's blue; before 0.28: teal), up to 75 "Medium stress" (the board app's blue; before: amber), above that "High stress" (amber; before: red).
- "Workouts, 7 days": how many workouts you did in the last seven days, with the hours under it, for example "7 days · 15 h".
- New in 0.15, "Days since the gym": "today" on a gym day, otherwise the number of days, with "Days since the gym" under it.
- New in 0.15, "Gym, 7 days": how many gym sessions in the last seven days, with the minutes. The key is green when there was at least one. Both gym numbers come from the sessions of the gym app that the Garmin board reads. Until the gym app has shared them, the keys show "–" and "No gym data yet".
- A press opens the board in the browser.

#### Mac at a glance key

- New in 0.12. In Set up keys, under "What it does", choose "Mac at a glance" and pick one of three numbers from the list. The key is grey-blue unless it says otherwise below.
- The Mac looks every 5 seconds, and only while such a key exists in your setup. The Mac asks nothing and nothing leaves the Mac.
- "Mac battery": the charge, for example "73%", with "Mac battery" under it, or "Charging" while the cable is in. Green from 40 %, amber from 20 %, red below. A Mac without a battery says "No battery". A press opens Battery in System Settings.
- "Free space": the room left on the Mac's disk, for example "212 GB" ("8.4 GB" under ten, "1.2 TB" from a thousand), with "Free space" under it. The key turns amber under 25 GB or when a tenth is free, and red under 10 GB or when a twentieth is free. A press opens Storage in System Settings.
- "Mac busy light": how hard the Mac's processors work, in steps of 5 %, for example "35%", so the key does not flicker. Under it: "Mac calm"; from 60 % "Mac busy" (amber); from 85 % "Mac very busy" (red). A press opens Activity Monitor.

#### World clock key

- New in 0.12. In Set up keys, under "What it does", choose "World clock" and type a town. The key is grey-blue with a globe drawing.
- The large words are the time there, for example "14:05". The town stands under it. When it is another day there than here, the small words say "tomorrow" or "yesterday" instead. The key follows the time every minute.
- You can have several World clock keys with different towns. Without a town the key says "Set a town".
- Privacy: the free service Open-Meteo gets the town's name once, to find its time zone. After that nothing goes out. The Mac asks nothing.
- New in 0.16: if the town search gives no time zone for a town, none is stored. Before: the Mac's own zone was kept for that town for ever, so the clock could be wrong.
- A press opens the Mac's Clock. Hold the key down to give it another town (see "Weather key").

#### Sunrise and sunset key

- New in 0.12. In Set up keys, under "What it does", choose "Sunrise and sunset" and type a town. The key is amber with a sunrise drawing.
- It shows whichever comes next, on the town's own clock: the large words are the time, for example "16:42", and under it "Sunset" (or "Sunrise").
- The times are asked for again every 6 hours. Privacy: Open-Meteo gets the town's name once, to find its place. After that it gets only that place, on the map. The Mac asks nothing.
- A press opens the Mac's Weather. Hold the key down to give it another town (see "Weather key").

#### Free until key

- New in 0.12. In Set up keys, under "What it does", choose "Free until". It uses your calendars, like "Next event".
- While an event goes on, the key is red: "Busy" with "until 15:00" under it.
- Before the next event of today that has a time, the key is green: how long you are free, for example "1 h 20" or "45 min", with "Free until 14:30" under it.
- With nothing more today, the key is green and says "Free" with "Rest of the day" under it. All-day events are left out.
- It needs the same yes as "Next event" to see your calendar. The Mac asks once, at the first press of either key, and until then the key says "Press to allow". Deck Mate only reads and never changes an event.
- The key follows changes in your calendar at once and looks again every minute. A press opens Calendar, or the app you chose with "Choose app…".
- New in 0.15: cancelled events and events you declined are left out. Before: a declined meeting could make you look busy.

#### Desk key

- New in 0.11. In Set up keys, under "What it does", choose "Desk". The key is blue with a window drawing. Without a title it says "Desk".
- The button "Take the desk as it is now" remembers the apps that have a window on screen right now: up to 8 apps, the front window of each, with its place and size. Small panels (under 200 × 150) are left out, and so are Deck Mate's own windows.
- The list shows each app with its window size, for example "Safari · 1200 × 800", and a button to take one out.
- A press opens every app of the desk and puts each one's front window back in its place and size. It waits up to about 8 seconds for an app that is still opening.
- It needs the Mac's Accessibility yes, the same one the shortcut, text and music keys use. The Mac asks at the first press if it was never given.
- A Desk key also works as a long press and as a step of "Several things in a row".
- A desk whose app is no longer on this Mac is marked as broken: "An app of the desk is not on this Mac". A desk with nothing in it says "No windows taken yet".

#### On the Mac keys

- New in 0.13. In Set up keys, under "What it does", choose "On the Mac" and pick one of six things from the list. The key is purple, like a shortcut key.
- "Lock the Mac" locks the screen. Since 0.27 it asks first with "press again"; before: it locked at once. You need your password or Touch ID to get back in.
- "Show the desktop" moves all windows aside so the desktop shows. A second press brings them back.
- "Quit all apps" quits every open app except the Finder, AMS Deck Mate itself and the apps you list under "Stays open". Use the button "Add app…" to add one; each has a remove button. New in 0.14: the list starts filled with the apps open at that moment (without the Finder and Deck Mate, which always stay), and the button "Take the apps open now" fills it again; remove what should quit. A key you already have is not changed by itself. Before 0.27 it asked first in a window on the Mac that named the apps, for example "Quit 6 apps?" with Quit and Cancel. Since 0.27 it asks with "press again" (see "Keys that ask first: press again") and the window is gone. An app with unsaved work still asks you itself.
- "Empty the bin" asks first. Before 0.27 it asked in a window that said how many things are in the bin, for example "12 things will be gone for good. This cannot be undone." with Empty and Cancel. Since 0.27 it asks with "press again" and the window is gone. If your Finder is set to warn before emptying, the Finder still asks once more after that. Turn off "Ask first — press again to do it" to see only the Finder's question. With an empty bin the key says so and does nothing. The first press makes the Mac ask once whether AMS Deck Mate may control the Finder. Choose Allow.
- "Eject all disks" asks first. Before 0.27 it asked in a window that named the disks, for example "Eject 2 disks?" with Eject and Cancel. Since 0.27 it asks with "press again" and the window is gone. It ejects every plugged-in disk, card, stick and disk picture. It never ejects the Mac's own disk and never a share on another computer. A disk that is still in use stays, and the key tells you which one. With no disk plugged in, it says so.
- Before 0.27, for "Quit all apps", "Empty the bin" and "Eject all disks" there was a tick "Ask first" (on at first). Since 0.27 it is the checkbox "Ask first — press again to do it", on by itself for these three and also for "Lock the Mac". You can turn it off, and the key then acts at once.
- Until 0.26, when one of these three was pressed from the iPhone or iPad, the question opened on the Mac; since 0.27 the key on the iPhone or iPad shows "Sure?" and "Press again" itself. Changed in 0.16 (the window of 0.16 to 0.26): in the questions of "Quit all apps", "Empty the bin" and "Eject all disks", Return and Escape both cancel. Before: Return did it. The action itself needs a click on its button.
- "Paste as plain text" pastes the text you copied without its font, size and colour. It needs the Mac's Accessibility yes, like shortcut keys. It still pastes a copy that a password manager marked as secret, because a paste stays on the Mac.

#### Join the meeting key

- New in 0.13. In Set up keys, under "What it does", choose "Join the meeting". The key is blue.
- A press opens the video link of your meeting. It takes the meeting that starts within ten minutes. If there is none, the one going on now. If there is none, the next one within a day.
- It finds links of Zoom, Microsoft Teams, Google Meet, Webex, FaceTime, Whereby, Jitsi and GoTo, in the event's link, its place or its notes. If no link is found, the key says so.
- It uses the same calendar yes as "Next event". It only reads and never changes an event.
- New in 0.15: cancelled events and events you declined are left out. Before: a declined meeting could be the one it joined.

#### Spotify playlist key

- New in 0.13. In Set up keys, under "What it does", choose "Spotify playlist" and paste a Spotify link. The key is green.
- The link can be a playlist, an album, an artist, a song or a podcast. In Spotify, use Share, then Copy link.
- A press starts it playing in Spotify. The first press makes the Mac ask once whether AMS Deck Mate may control Spotify. Choose Allow.
- A key without a proper Spotify link shows the red corner of a broken key.
- New in 0.14: the key shows the cover. Before: a green key with headphones. Now: once a link is pasted, the key shows the playlist's (or album's, artist's, song's or podcast's) own cover across the whole key. It is fetched once from Spotify's public look-up, the same one the Album cover key uses. Only the link is sent. The cover is kept.
- A key with a picture or a drawing you chose yourself keeps yours. With no internet, the headphones stay until it works.

#### Search for the copied text key

- New in 0.13. In Set up keys, under "What it does", choose "Search for the copied text". The key is raspberry, the colour for links (before 0.28: teal).
- A press opens your browser with a search for the text you copied last. Choose the search site: Google (at first), DuckDuckGo, Bing, Wikipedia or YouTube.
- A copied web address opens as it is. Of a long text only the first 300 letters are searched. If nothing is copied, nothing happens. New in 0.15: a copy that a password manager marked as secret counts as nothing copied: the Mac beeps and nothing is searched.
- The text goes only to the search site you picked.

#### Counter key

- New in 0.13. In Set up keys, under "What it does", choose "Counter". The key is amber.
- Every press counts one more, shown as a large number on the key. It stops at 99,999.
- Hold the key down (a long press) to set it back to 0.
- The number is kept when the Mac restarts. Each counter key has its own number.

#### Stopwatch key

- New in 0.13. In Set up keys, under "What it does", choose "Stopwatch". The key is amber.
- A press starts it and the key shows the time running. Another press pauses it. The next press goes on.
- Hold the key down (a long press) to set it back to 0.
- It keeps running when AMS Deck Mate restarts. Each stopwatch key has its own time.

#### PARAGON keys

- New in 0.14. In Set up keys, under "What it does", choose "PARAGON" and pick one of four things from the menu (five since 0.16: see "Now on my plan"). The key is purple, like a shortcut key.
- "Inbox": the large words are the number of lines waiting in PARAGON's Inbox, with "Inbox" under it. A press opens PARAGON's Inbox.
- "Next task": the key shows the first task on PARAGON's list, the same one PARAGON's widget shows first. The large words say when it is due, for example "today" or "2 days over"; the task's own words stand small underneath. An overdue task turns the key red. A press opens that task's note in PARAGON. With nothing on the list the key says "Nothing next".
- "Task from the copied text": a press puts the text you copied last into PARAGON's Inbox as a task. PARAGON does not come to the front. If nothing is copied, or what you copied is not text, the Mac beeps and nothing is saved. New in 0.15: a copy that a password manager marked as secret counts as nothing copied: the Mac beeps and nothing is saved.
- "Quick note": a press opens a small window on the Mac, "Note for PARAGON", with one text field and Cancel and Save. Return saves and Escape cancels. Save puts the words into PARAGON's Inbox as a note line. PARAGON does not come to the front. Pressed from the iPhone or iPad, the window opens on the Mac.
- Where the numbers come from: each time PARAGON on the Mac reloads its notes, it writes a small file for its own widget. Deck Mate only reads that file, every 60 seconds. It never opens your notes folder and writes nothing there.
- So the numbers are as fresh as PARAGON's last reload on this Mac. If the file is from an earlier day, the key shows "–" and "Open PARAGON"; a press opens PARAGON, which writes the file anew. If PARAGON is not on this Mac, the key says "No PARAGON".
- Adding a task or a note uses PARAGON's own capture link, so nothing had to change in PARAGON. The Mac asks nothing new for these keys.
- Not changed: Deck Mate never reads or changes a task by itself. It only counts, shows and adds.
- New in 0.16: if PARAGON's little file carries a format number that is higher than Deck Mate knows (it knows 1; a missing number counts as 1), every PARAGON key and "Due today" show "–" and "Update Deck Mate" instead of wrong numbers. PARAGON itself has not been changed yet: it needs one small line for this in its next build, and until then the check never fires.

#### Training today key

- New in 0.23. In Set up keys, under "What it does", choose "Training today" (it stands in the same group as the PARAGON kinds). The key shows today's training session from AMS Triathlon Training. It needs AMS Triathlon Training 2.8 or later, opened at least once that day. A press opens the session in AMS Triathlon Training. On an iPhone it can also log the session as done (see below).
- What the key says. A session to do: the planned length in large words, for example "45 min", and under it the sport and "to do", for example "Run · to do". With more than one session to do: "Run · to do +1" (one more waits). A session with no planned length: the sport in large words, for example "Run", and "to do" under it. The key wears the green of AMS Triathlon Training's icon (before 0.28: teal).
- All of today's sessions are done: "Done" in large words, the sport under it (or "2 sessions"), and the key turns green. Missed (nothing left to do, at least one missed): "Missed" in large words, the sport under it, and the key is grey-blue. A rest day: "Rest" in large words and "Rest day" under it, in the colour of AMS Triathlon Training (before 0.28: teal).
- No fresh facts: "–" in large words and "Open Triathlon" under it, grey-blue. This is so when AMS Triathlon Training was not opened today on any device Deck Mate can see, when its note is more than 36 hours old, or when the note is from another day. The key never shows yesterday's session, and it is never red.
- Two more cases. "No Triathlon": AMS Triathlon Training is not on this Mac and no iPhone has told Deck Mate anything. "Update Deck Mate": the note is in a newer format than this Deck Mate knows.
- What a press does. On the iPhone, in Deck Mate, when AMS Triathlon Training is on that iPhone and the session is today's, still to do and has a planned length: the press logs it as done, exactly as planned, the same as the button "Done as planned" in AMS Triathlon Training. AMS Triathlon Training comes to the front on the session's page, and that is your confirmation. On an iPhone the key then says "Run · press for done" under the length instead of "Run · to do". A second press is harmless.
- On the Mac, on the Stream Deck, on the iPad, and whenever logging is not possible, a press only opens the session in AMS Triathlon Training: on the device where you pressed, if AMS Triathlon Training is there, else on the Mac. Nothing is changed. The reason: only the iPhone can log sessions in AMS Triathlon Training. The Mac and iPad versions cannot.
- On the key "–" with "Open Triathlon", a press opens the Today page of AMS Triathlon Training. Once it has been opened, the key shows the session: within a minute on the Mac, and on the phone when Deck Mate comes to the front again.
- The pointer note on the keys on screen, and "Explain" on the iPhone and iPad, say the session's full name, for example "Easy run, 45 min, to do. A press opens it in Triathlon Training." (on an iPhone that can log it: "… A press logs it as done in Triathlon Training.").
- Where the key gets its facts. AMS Triathlon Training writes a small "today" note with only: the sport, the session's name, the planned length, whether it is done, and this week's hours. Deck Mate only reads it. On the Mac it reads the file "today-note.json" in AMS Triathlon Training's own folder, once a minute, and only while such a key is on a page. The first time, the Mac asks whether AMS Deck Mate may access data from other apps. Click Allow (it is the same question as for PARAGON's file).
- On an iPhone or iPad, AMS Triathlon Training keeps the same note in the device's Keychain, in a group that both apps share, for this device only and never in iCloud. Deck Mate on the phone reads it when it connects to the Mac, when it comes to the front and once a minute, and tells the Mac over the private line. The Mac draws the key from the newest note it has, its own file or a phone's. So the Stream Deck also shows "Done" after you logged on the iPhone, as long as Deck Mate on the phone was open after it.
- For a press on the phone, the Mac answers with the link to open. The phone opens a link only if it starts with "amsworkoutsync://", only within 3 seconds of a press on that phone, and only if the link is in the phone's own note (or is the Today page).
- Older apps: a Deck Mate on the phone before 0.33 still shows the key (the Mac draws it), but a press there always opens the session on the Mac. A Mac before 0.23 does not know this kind of key.
- Your keys file keeps its format (3). The key is saved as the kind "training" with the target "today". An older Deck Mate keeps a key it does not know as it is. No key was added to your pages: place it yourself in Set up keys. (The built-in sample deck, shown on a Mac without keys of its own, has one.)
- Not changed: Deck Mate never changes anything in AMS Triathlon Training by itself. It reads the note, and it logs a session only when you press the key on the iPhone.

#### Steward: to decide key

- New in 0.25. In Set up keys, under "What it does", choose "Steward: to decide" (it stands in the group "At a glance", beside "Training today"). The key shows how many bank rows wait in AMS Financial Steward's To decide. It needs AMS Financial Steward 0.21 or later, opened at least once in the last 36 hours. A press opens AMS Financial Steward at To decide.
- What the key says. Rows wait: the number in large figures, for example "12", and "to decide" under it. The key is amber. Nothing waits: "0" in large figures and "all decided" under it, and the key turns green.
- No fresh count: "–" in large words and "Open Steward" under it, grey-blue. This is so when Steward has not counted for 36 hours, or never. The key never shows an old number as if it were fresh, and it is never red.
- Two more cases. "No Steward": AMS Financial Steward is not on this Mac. "–" with "Update Deck Mate": the note is in a newer format than this Deck Mate knows.
- On the key "–" with "Open Steward", a press opens AMS Financial Steward at To decide as well. Once Steward has counted, the key shows the number: within a minute.
- The pointer note on the keys on screen, and "Explain" on the iPhone and iPad, say it in words, for example "12 bank rows wait in Steward’s To decide. A press opens Steward’s To decide." On "No Steward" a press only beeps.
- Where the key gets its facts. AMS Financial Steward 0.21 leaves a tiny note with ONLY the count and the time: no amounts, no names. Deck Mate only reads it. On the Mac it reads the file "deck-note.json" in AMS Financial Steward's own folder, once a minute, and only while such a key is on a page. The first time, the Mac may ask whether AMS Deck Mate may access data from other apps. Click Allow (it is the same question as for the files of PARAGON and AMS Triathlon Training). The key never writes there.
- The colour says something (amber, green, grey-blue), so this key shows no colour well in Set up keys, like the other glance keys (see "Set up keys").
- The iPhone and iPad show the key as a picture drawn by the Mac, so they need no update. A press there is carried out by the Mac.
- Your keys file keeps its format (3). The key is saved as the kind "steward" with the target "waiting". An older Deck Mate keeps a key it does not know as it is. No key was added to your pages by the app: place it yourself in Set up keys. (In the owner's own keys, the key "To decide" on the page group "Steward" is this key.)
- Not changed: Deck Mate never changes anything in AMS Financial Steward. It reads the count and opens the app.

#### Focus rounds key

- New in 0.14. In Set up keys, under "What it does", choose "Focus rounds (PomoTimer)". The key is amber while nothing runs.
- The menu offers PomoTimer's five ready-made plans: Classic Pomodoro (2 + 3 + 25 + 5 + 25 + 5 minutes), Four Pomodoros, Deep Work 50/10, Short Burst and Single Pomodoro. Your own templates come after the button "Read my templates from a PomoTimer backup file…". Choose the backup file PomoTimer saves. It is read once and kept in Deck Mate. Press the button again after you change templates in PomoTimer.
- A press opens AMS PomoTimer in the browser and starts that template there. The key counts along: the step's name ("Pomodoro", "Pause") and the minutes and seconds left. Changed in 0.15: it is purple during focus steps (before: red), green during pauses and long breaks, and amber during start-up, preparation and cool-down. At the end it shows "Done" for 60 seconds.
- While it runs, a press brings PomoTimer back to the front. A long press stops the count on the key. It does not stop PomoTimer.
- Only one focus run at a time. It goes on after Deck Mate restarts.
- Good to know: the key counts by itself from the moment of the press. If you pause or skip a step in PomoTimer, the key does not know. A template set to wait between steps in PomoTimer runs ahead on the key.
- The session lands in PomoTimer's history as always. Nothing had to change in PomoTimer.

#### Drop it on a key

- New in 0.15. In Set up keys, drag an app, a file or a folder from the Finder, or a web address from the browser, onto an EMPTY key. The key is made for you and opens for editing.
- An app gives an app key with the app's icon and name. A file or a folder gives a key named after it. A web address gives a link key named after the website.
- A key that already does something is never replaced by a drop. Only empty keys take one.
- Command-Z takes a drop back. Before 0.15 a key had to be filled in by hand: pick "What it does", then find the app or file.

#### Press keys from Raycast and by link

- New in 0.15. In Settings there is a new part, "Raycast and links". Before: a key could only be pressed from the box, the keys on screen, the iPhone, the iPad and the keyboard. Now it can also be pressed from Raycast, and by a link.
- Deck Mate keeps a folder of small commands: one for every key that has words and does something. Keys that only move around (Back, folders, page keys) get none. The folder is written again whenever your keys change.
- Once Raycast knows the folder, every key can be found and pressed by its name in Raycast. It is listed under "Deck Mate · <page group> › <page>". Raycast learns the folder once: in Raycast, open Settings › Extensions › Script Commands › Add Directories and choose it. Settings has the button "Show the folder".
- A key pressed this way does its job wherever it sits. The keys on screen and the box do not move, except for a "Switch page group" key, which does switch.
- Links also exist, for your own use: press a key, show a page group, and show or hide the keys on screen.
- New in 0.20: a key that has a double press can be pressed twice from outside too. In a link, add "&twice=1" to the press link: it runs the double-press action at once, with no waiting. Before: only the usual action and, with "&hold=1", the long press could be pressed this way.
- Every link carries this Mac's own pass: a random word made on this Mac. So a web page or another program cannot press your keys.
- Pressed this way, "Quit all apps", "Empty the bin" and "Eject all disks" still always ask first in a window on the Mac, as before, also when the key says "without asking".
- A switch in the same part of Settings turns the whole thing off. The folder of commands then goes away.
- New in 0.16: Apple's Shortcuts app can press keys too. See "Actions for Apple's Shortcuts app".

#### Breathing pacer key

- New in 0.16. In Set up keys, under "What it does" and the heading Time, choose "Breathing pacer". The key is green, like the music keys.
- Before the first press it shows its drawing and the word "Breathe". A press starts a round. A second press stops it.
- While it runs, a white rounded column fills from the bottom while you breathe in and empties while you breathe out. The small words say "Breathe in" or "Breathe out". The key changes once a second.
- After the last breath the key goes back quietly. There is no sound, no "Done" and no numbers.
- In Set up keys you choose the rhythm: 4 in · 6 out (at first), 4 · 4, 5 · 5 or 4 in · 8 out. And the number of breaths: 6 (at first), 10 or 20.
- It shows on the box, on the keys on screen and on the iPhone and iPad (the Mac draws it). The round is kept in memory only, so it is gone when the app quits.

#### Progress bar across keys

- New in 0.16. In Set up keys, under "What it does" and the heading Time, choose "Progress bar (part of a row)". Put several of them side by side and they make one bar.
- The bar fills from left to right with the whole focus round that runs (purple). With no focus round it fills with the timer that ends last (amber). With nothing running the parts are empty: dark, with a thin outline.
- When a bar key is picked, Set up keys shows the button "Fill this row with the bar". It turns the EMPTY places of that row into bar parts and numbers them. A key that is there is never replaced.
- A key is redrawn only when its whole percent changes, so the bar costs almost nothing.

#### Often used keys

- New in 0.16. In Set up keys, under "What it does" and the heading Open, choose "Often used key" and pick "1 (most)", 2, 3, 4 or 5.
- The key shows the picture and words of the key you press most (1), second most (2), and so on, and a press presses that real key. The press is counted for the real key. Before it has one, it shows its drawing and the word "Not yet".
- Only keys pressed in the last 30 days count, the one with the most presses first. Folders, Back, page keys, page group switches, other often used keys and keys that only show something are left out.
- The button "Add an “Often used” folder" (under the "Add an “Open apps” folder" button) puts a folder key "Often used" on the first free place. Inside are Back and five often used keys. A full page says so and changes nothing.

#### Now on my plan

- New in 0.16. In Set up keys, under "What it does", choose "PARAGON" and then "Now on my plan". The key is purple, with the short title "My plan".
- During a block of your plan the large words are the end time, for example "14:30", and the small words say "until <name>". Between blocks the large words are the next block's start and the small words its name.
- With nothing more planned the key says "Free" and "Nothing more planned".
- A press opens Today in PARAGON.
- It reads the plan from PARAGON's own little file, like the other PARAGON keys, and shares their limits (see "PARAGON keys").

#### New key from…

- New in 0.16. In the menu bar menu, "New key from…" offers up to three choices with their names: "App: <name>" (the app in front), "Link: <web address>" (a web address you copied; a copy a password manager marked secret is never used) and "File: <name>" (the file you opened last; only offered while a "Recent file" key exists somewhere).
- With nothing to offer the line is grey and says "Nothing to make a key from yet".
- The key goes on the first empty place of the page showing now. Command-Z in Set up keys takes it back. A full page says "This page is full." and nothing is changed.

#### The deck suggests a key

- New in 0.16. In Settings › Key use, one calm card sits on top: "A key for <app>?" with "You used it on 9 of the last 14 days and it has no key." (the numbers are an example).
- "Add a key" (full colour) makes the key and says where it went, for example "Added as key N on …". "Not this one" (quiet) is remembered for good.
- The rule: the app you used on the most days, at least 5 of the last 14. Never an app that has a key, is a favourite or has its own page group, and never Deck Mate or the Finder.
- Deck Mate counts only the days, in a small file "apps.json" beside the keys file. No badge and no notification appear anywhere.

#### Save your keys as a PDF

- New in 0.16. In Set up keys, "All pages" has the button "Save as PDF…".
- The file shows every page group with its pages as small pictures and names, on A4 pages with page numbers. The suggested name is "Deck Mate keys.pdf". The file opens afterwards.

#### Hours for a page group

- New in 0.16. In Set up keys, in the column of page groups, under "Use with apps", tick "Show at these hours" and set from and to. At first it says 06:00 to 09:00. The time may pass midnight.
- The grey words say: "In these hours it shows instead of the default page group, for apps that have no page group of their own. An app’s own page group, and one you picked by hand, always stay."
- Deck Mate looks when the front app changes, once a minute, and at wake. "Duplicate page group" does not copy the hours.

#### Dimming the box in the evening

- New in 0.16. In Settings › The box, under Brightness, tick "Dim in the evening" (off at first).
- Then it says "From 21:30 to 07:00" (you can change both; the time may pass midnight) and an "Evening brightness" slider from 5 to 100, at first 20 %. In those hours the box takes the evening brightness.
- Deck Mate looks once a minute, at start, at wake and when a setting changes.
- Not yet tried on the real box.

#### Actions for Apple's Shortcuts app

- New in 0.16. Apple's Shortcuts app now has three actions from Deck Mate: "Press a Deck Mate key", "Show a Deck Mate page group" and "Show or hide the Deck Mate keys on screen".
- "Press a Deck Mate key" lets you pick the key from a list of the keys that have words and do something. Each is shown as "page group › page". "Show a Deck Mate page group" does not lock it.
- "Quit all apps", "Empty the bin" and "Eject all disks" always ask first, in a window on the Mac.
- When the switch in Settings › Raycast and links is off, the actions say: "Pressing keys from outside is switched off. Switch it on in AMS Deck Mate: Settings › Raycast and links › “Keys can be pressed from Raycast and by link”."
- Not yet tried from the Shortcuts app itself.

#### My AMS apps

- New in 0.16. The + beside "Page groups" in Set up keys has a new ready-made page group, "My AMS apps – 12 link keys".
- Its keys: AMS Tidy Bar (show or hide, show, hide, arrange), Shopping (scan, trip), PARAGON (Inbox, Today, Overdue, Review, Plan) and Seedboard (opens the app).
- Left out because those apps have no such link: PARAGON's start and close the day, Shortcut Overview and Apps Overview.
- It follows the same rules as the other ready-made page groups: nothing you have is changed, and Undo takes it back.

#### Raycast keys

- A folder of Raycast commands is a good start: one key "Raycast" that opens a page with Back and your favourite commands.
- Pick a command from a list. It holds the commands of the Raycast extensions on this Mac, found by itself, and 16 of Raycast's own.
- A command from an extension now shows that extension's own icon, taken from the extension installed on this Mac. Raycast's own commands keep the hand-drawn drawings.
- Two of Raycast's own links were corrected: AI Chat and Search Quicklinks. The other built-in links could not be checked from this Mac. If one does not work, use "Copy Deeplink" in Raycast and paste it.
- Or paste any Raycast link: in Raycast select a command, press Command-K and choose "Copy Deeplink".
- A script command goes on a key by its name, and an AI command by its name.
- "Run quietly" runs a command without bringing Raycast forward.
- The first time a key runs a command, Raycast asks once. Choose "Always open command".
- Raycast has no door for quicklinks and snippets from outside. Use "Open a link" for a quicklink and "Type text" for a snippet.
- New in 0.16: a key whose Raycast command is no longer on this Mac shows a red corner and says "This Raycast command is not on this Mac". Before: nothing happened when you pressed it. Raycast's own commands, script commands and AI links are never marked this way.
- New in 0.27: Raycast's "Hide all apps" asks first by itself (the first press shows "Sure?" and "Press again" for 3 seconds). Before: it acted at once. Turn the checkbox "Ask first — press again to do it" off in Set up keys to change that. A Raycast key that shows its extension's icon now takes the main colour of that icon (see "The look of a key").

#### Hubs: start screens

- New in 0.26. A Hub is a start screen. Any page group can be marked as a Hub: in Set up keys, in the page group's settings (left column), use the new switch "Hub — a start screen". Before: there was no such switch.
- Your keys now have two Hubs. "Now" is where Deck Mate always starts: four pages, Live, My apps, Mac apps and Do. "Life" has four pages too: Training & health, Money & home, Work & focus and Mac, which holds every one of your apps.
- On an iPad held on its side with "Several pages at once" on, a Hub shows all its pages at once (up to four). Any other page group, for example an app's page, shows ONE page with the biggest keys. The Favourites stay in their column on the right, with the Hub key under them. An app page with more pages: swipe sideways, or press its "More keys" key (it stands in the last place), to get to the next one.
- The Hub key stands under the Favourites, where the "Pages" key was, and only when your keys have a Hub. Without Hubs the "Pages" key stays as before. On an app page it says "Hub" and goes to the first Hub (Now). On a Hub it says "→ Life" or "→ Now" and goes to the other Hub. Hold it for the list of all page groups, as you did with the "Pages" key. The navigation picture still comes in with a pull from the far left edge (the thin purple line).
- Swipe sideways on a Hub and you are on the other Hub.
- Following the Mac is unchanged. An app with its own page group comes to the front: its page shows. Another app comes to the front: the start Hub (Now) shows. A page you picked by hand stays while you move between apps that have no page group of their own.
- Hold an app key on a Hub and you see that app's page, without bringing the app forward on the Mac. This is set for each key as its long-press action (see "Long press: a second action").
- The iPhone, the Stream Deck box and the Mac's keys on screen are unchanged. A Hub shows there as a normal page group, one page at a time.
- Your keys were rebuilt for this (an example, not a feature of the app; it lives in your keys file, and a copy of your old keys is in Backups). New: the Hubs Now and Life, and the app pages PARAGON, Seedboard, Raycast, Alfred and Notion (WET and Daily Tracking are now one page). The pages Steward, Triathlon and Claude follow the same places: Settings in the bottom row and "More keys" in the last place. The old "AMS Deck" home key is gone, because the Hub key does its work. Removed at your wish: the old AMS Deck group (Home and its folders), OmniFocus and the Elgato tutorial page.
- The iPad parts are in the iPhone and iPad app 0.35 (build 41).

#### Page groups change by themselves

- New in 0.26: Hubs are start screens (see "Hubs: start screens"). Another app than one with its own page group shows the start Hub (Now). Following the Mac is otherwise unchanged.
- When an app that belongs to a page group comes to the front, the keys change to that page group. Any other app shows the default page group.
- A page group you pick by hand stays while you move between apps that share a group. It changes when you go to an app with another group.
- New in 0.24: a page group made for one app can wear that app's own colours, by giving its keys colours of their own (see "Set up keys"). Example: a page group "Steward" for AMS Financial Steward, with one key for each part of Steward in that part's colour, and a page group "Triathlon" for AMS Triathlon Training. They show by themselves when that app is in front, like any page group that belongs to an app.
- Picking a page group in the menu locks it: a small lock shows beside its name on the keys on screen (since 0.4.2), and it stays until you choose "Automatic". You can switch the automatic change off in Settings.
- Since 0.7.1: when you swipe up or down on the keys of the iPhone or iPad, that device shows the next or previous page group, but it does not lock it. The Mac goes back to following the app in front, and if a group was locked, the swipe unlocks it. Picking a group in the iPhone's or iPad's Settings, or tapping a page in the navigation picture, still locks. This needs the iPhone or iPad app at 0.10.1; with an older app a swipe still locks.

#### Bringing over your Elgato keys

- At first start the app reads the keys from Elgato's app for the 15-key box: apps, links, shortcuts, typed text, music keys, folders, pages, several-things keys and which app a page group belongs to.
- Left out are the Zoom profile, the two Final Cut profiles, and keys of kinds Deck Mate does not have. A folder that would be left empty is left out too.
- Elgato's files are only read, never changed. Elgato's pictures are not taken over: every key is redrawn in the new look.
- "Bring over again" in Settings repeats it. It asks first, and your current setup is kept as a safety copy.

#### The box

- Plug it in and the keys light up. Settings shows "Connected" with the box's name and serial number, and a brightness slider.
- Elgato's own app should be quit while Deck Mate drives the box, because both apps would otherwise draw on the keys. (Before 0.15 this said it must be quit, because only one can hold it. That is not proven.)
- Settings warns you when Elgato's app is running and has a "Quit Elgato's app" button.
- When Deck Mate quits, the box goes back to the Elgato logo.
- New in 0.15, not yet tried on the real box: after the Mac or its screen wakes, the brightness and all 15 pictures are sent again. Before: nothing was sent again, so a box that went dark could stay dark.
- New in 0.16, saving power: keys that nobody sees rest. One clock wakes only when a key needs a new picture. Seconds tick only while the page showing now has a timer, focus, stopwatch, breathing or bar key, or an iPhone or iPad is connected. Otherwise it looks once a minute and at the end of a timer. App names are remembered, not looked up for every picture. A 25-minute timer changes its picture 84 times, instead of 1,500.
- New in 0.16: the check every 4 seconds (may it press keys, does Elgato's app run) and the look every 5 seconds for the iPhone's music plate pause while the Mac's screen sleeps, and run once at wake.
- New in 0.16: every small script the app runs (dark mode, mute, Spotify, the Finder's bin, eject) has a time limit of 5 seconds (60 seconds for the Finder's "empty the bin", so its own question can be answered) and runs away from the app's main work. Before: Spotify, the Finder and the calendar could wait behind each other. The Mac's volume for the iPhone's music plate is read directly, not by a script every 5 seconds.
- New in 0.16: typed text keeps emoji whole (it is cut only between whole characters), and a long text no longer holds the app up. When you quit, the app waits at most 1 second for a box that does not answer. Before: no limit.

#### First time with the box

- This part of Settings is for the first day with the real box, which is not yet tried.
- Step 1: quit Elgato's app. Step 2: plug the box in. Step 3: if the Mac asks for Input Monitoring, allow it.
- It shows the box's answer in plain words, and a button to show the box diary (the box log), in case something does not work.
- New in 0.15: the box diary also notes the last digits of the box's serial number, the first picture sent (its size, and whether it was sent) and the first key heard (which place, down or up). It also says what to do if no key press shows up.

#### On your iPhone

- Deck Mate for the iPhone shows the same 15 keys as the box, in the same places and with the same pictures. It follows the page group and page the Mac shows, so it changes when the app in front changes.
- Tap a key on the iPhone and the Mac does it, exactly as if you had pressed it on the box. The keys on the Mac screen do not hide because of a tap on the iPhone.
- The iPhone finds your Mac by itself when both are on the same Wi-Fi: at home, in a hotel, or with the Mac on your iPhone's hotspot. Without a shared Wi-Fi it also tries to reach the Mac directly, like AirDrop, but that is not proven yet.
- The first time, the Mac asks: "“iPhone name” wants to use your keys. Allow?" and shows a 4-digit number. The iPhone shows the same number. Choose Allow only if both numbers are the same. After that the Mac remembers the iPhone. If you choose Don't Allow, the iPhone shows "Ask again".
- Allow takes a click with the mouse: Return and Escape both mean "Don’t Allow".
- Since 0.8 the link between the Mac and the iPhone or iPad is private: everything is scrambled from the first moment, so on a shared Wi-Fi nobody can listen in or press your keys. Mac 0.8 needs the iPhone and iPad app at 0.11 or later.
- The pictures are drawn by the Mac, so keys that open an app show the real app icon.
- New in 0.4 (the Mac must be at 0.4 too): the keys sit low on the iPhone, near your thumb, with the place line on top. Swipe left or right on the keys to change page. Small dots under the keys show which page you are on. There are no dots inside a folder or when there is one page.
- Tap the top line (the name of the page group) for a menu: "Automatic", or hold one of the page groups, the same as the Mac's menu.
- A key you press lights up on the iPhone, whether you pressed it on the box, on the keys on the Mac screen or on the iPhone.
- After a tap, a short note at the bottom says what ran, for example "Opened Mail" or "Raycast: Clipboard history". If the Mac could not do it, the note is red with a warning drawing, for example "The app is not on this Mac" or "The Mac has not allowed key presses yet".
- The iPhone screen follows day and night: light grey by day, dark by night. The keys stay as drawn.
- After 20 seconds of "Looking for your Mac…" a card explains: turn on Personal Hotspot on the iPhone and pick the iPhone in the Mac's Wi-Fi menu. It has the button "Open Settings" and a close (x) button that hides the hint.
- If the iPhone says "Looking for your Mac…": check that the Mac app is open, that Wi-Fi and Bluetooth are on, that the iPhone is close to the Mac, and that Local Network is allowed for Deck Mate in the iPhone's Settings, Privacy & Security, Local Network.
- New in 0.7 (the Mac at 0.7 and the iPhone or iPad app at 0.9): the Mac tells a connected iPhone or iPad when its screen goes to sleep and when it wakes. With the switch "Dark while the Mac sleeps" in the iPhone's or iPad's Settings (on at first), the device goes black with a small moon and "Mac asleep", may lock itself, and brightens when the Mac wakes. One tap shows the keys again. The "Recent app" and "Ask AI" keys show and work on the iPhone and iPad too, drawn by the Mac.
- New in 0.5 (the Mac at 0.5 and the iPhone or iPad app at 0.7 together): own keys, the favourites row, the Mac at a glance and the music strip (today a small music button; see below). See the next part.
- New in 0.15 (the Mac at 0.15 and the iPhone or iPad app at 0.17): the Mac sends only the keys that look different. With a running timer, stopwatch or focus round, one small picture arrives each second, instead of all fifteen (about 300 KB). The iPhone or iPad asks "are you there?" every 5 seconds and the Mac answers. The Mac closes the line of an iPhone or iPad it has not heard from for 20 seconds, and the device then looks for the Mac again. With the app at 0.16, everything works as before.
- New in 0.17 (the Mac at 0.17 and the iPhone or iPad app at 0.19): "Several pages at once", for using the iPhone or iPad without the box. With the switch on in the phone's Settings, Showing, the iPhone shows 2 pages side by side (30 keys) and the iPad 4 pages (60 keys), each with its page name above it. The first page is the page you are on; the others are the next pages of the same page group. It goes round: after the last page it continues with the first. In a folder, the folder shows first and its own top page is not repeated. A page without a name shows as "Page 2", "Page 3" and so on. (Since 0.17.1 folders can fill empty spots, see below.) A tap on any key does what that key does. The Mac sends all of them: it understands link version 9 (the new, longer way the Mac and the phone talk). With an older phone, everything works as before. The box, if it is plugged in, keeps showing just the first page, and so do the keys on screen on the Mac. New in 0.17.1 (the Mac at 0.17.1 and the iPhone or iPad app at 0.19.1): when the page group has fewer top pages than the device shows, its folders fill the empty spots, in their order in Set up keys; so "AMS Deck", with only the page Home and some folders, shows Home, Apps, Tutorials and Raycast on an iPad (before: only Home). A Back key on a folder shown this way goes to the page the folder belongs to, which then becomes the first page. The phone also arranges the pages in whichever way gives the biggest keys (2 pages on an iPad sit one above the other, 3 pages may sit two above one). The Mac decides which pages show, so this needs the Mac at 0.17.1. New in 0.19: you can place the pages yourself in Set up keys, see "Choose which pages show together" above.

#### On your iPhone and iPad, 0.5

- My own keys. In Settings on the iPhone or iPad, the new card "Keys" is at the top. "Follow the Mac" is as before: it shows the page group and page the Mac shows. "My own keys": pick a page group, and the iPhone or iPad then moves through that group on its own: pages, folders and Back, at its own place.
- With own keys, the Mac's keys on screen and the box stay where they are. A tap on the iPhone still makes the Mac do what the key says. Keys pressed elsewhere do not light up on a device with its own keys.
- Swipe up or down, or use the menu in the top line, to change your own page group. It is remembered on the device. With own keys there is no lock and no "Automatic" in that menu. If the group you picked is gone, the default group shows.
- The Mac keeps one place for each connected device, for as long as it is connected. After it connects again, the device starts at the first page of its group.
- The favourites row: 5 keys under the 15 that stay on every page and every page group. A switch "Favourites row" in Settings (on at first). It shows only when at least one favourite is set.
- Long press works on the iPhone and iPad too: hold a key with a white dot for half a second. You feel a stronger buzz.
- New in 0.20: the double press works on the iPhone and iPad too: tap a key with a "×2" twice within a third of a second. The Mac does the waiting, so an iPhone or iPad app 0.31 gets the double press too.
- New in 0.20 (Mac) with the iPhone and iPad app 0.32: a button "Explain" on the phone says in words what a key does, without pressing it. The Mac sends the words, so the button needs this Mac at 0.20. See "What a key says it does" below.
- Mac at a glance. Today (since the app 0.14) the iPhone or iPad shows one small pill with the name of the app in front on the Mac, for example "Safari". The Mac's battery was dropped from it. A switch "Mac at a glance" in Settings (on at first).
- Music button. Since the app 0.13 there is one small round music button, beside the settings button, that opens a plate with song and artist, play or pause, next, quieter, the volume in percent, and louder. One tap on quieter or louder moves the volume by 6 points. It works with Spotify and Apple Music. A switch "Music button" in Settings (on at first). Before, this was a strip above the keys.
- The plate says "Nothing playing yet" until the next change of song or pause after the Mac app has started, because the Mac hears about it from the player only when something changes.
- Play or pause and next use the same one-time Accessibility permission on the Mac as music keys. Volume needs no permission.
- The Mac looks at its volume every 5 seconds, but only while such a device is connected.
- Older versions. These new parts need the Mac at 0.5 and the iPhone or iPad app at 0.7. An iPhone or iPad at 0.7 with an older Mac works as before: its Settings say "Needs AMS Deck Mate 0.5 on the Mac" in the Keys card, and the new parts stay hidden. A Mac at 0.5 with an older iPhone app works as before, and the white dot still shows on the key pictures.
- Not yet tried: long press on the real box, long press on the real iPhone and iPad, and play or pause from the strip.
- New in 0.6 (the Mac at 0.6 and the iPad app at 0.8): on an iPad held on its side, the keys sit on the right and a navigation picture on the left shows every page group with every page and folder as a small picture of its 15 keys. Tap one and the keys go there. When the iPad follows the Mac, the Mac goes there too and that page group is locked until you choose "Automatic". With own keys only the iPad's own place moves. A switch "Navigation picture" in the Keys card in Settings turns it off. The Mac draws the pictures. With an older Mac it stays hidden.

#### The iPhone card in Settings

- In the Mac's Settings there is a card "iPhone".
- The checkbox "Let an iPhone use these keys" is on to start with. Switch it off and no iPhone can use your keys.
- Under it you see the iPhone that is connected right now, and the list of allowed iPhones. "Forget" next to one takes the permission back. That iPhone has to ask again.
- Since 0.8, every iPhone and iPad that used the Mac before has to be allowed once more, with one click on the Mac. After that it is as before.
- The first time, the Mac may ask to "find devices on local networks". That is this feature. Answer Allow.
- New in 0.15: strangers on the same Wi-Fi. A device you have not allowed is asked about once per connection (before: again and again). At most 3 such devices are connected at once, and at most 2 wait to be asked about. A stranger's line is closed after 30 seconds, unless you are being asked about it right now. The window "wants to use your keys" closes by itself when that device goes away. After three "Don't Allow" within 10 minutes, nobody new is asked about for a while. The Mac reads nothing larger than a few lines of text from a phone. Your own iPhone and iPad, already allowed, always find room.
- New in 0.15: a hidden door is closed. Before, the app had a door meant for checks, through which other programs on the Mac could press keys by a message. The app as you use it now listens to nothing of the kind.
- New in 0.16: the secret of each allowed iPhone or iPad now lives in the Mac's Keychain (its safe for passwords), one entry for each device, instead of in the app's settings. The names stay in the settings. It moves over by itself and never shows a password window. If the Keychain cannot be used, the secret stays where it was and a note goes into the box diary. "Forget" removes it. Not yet proven across a future new build of the app.

#### Signs in this app

- Marks and colours on the keys, the keys on screen and the screens of this app, each with one meaning. If you meet a mark that is not here, it is a bug.
- Small red triangle in a key's top right corner: that key is broken. Its app, file, folder, Raycast command, folder page or page group is gone. "Check keys" lists it.
- Small white dot in a key's top right corner: the key has a long-press action. Hold it for half a second.
- Small white "×2" in a key's top right corner (new in 0.20): the key has a double press. Press it twice within a third of a second. It sits to the left of the place of the dot, and a key can show both.
- Small round white mark with a letter or number in a key's top left corner (1 to 5, Q to T, A to G): the key can be pressed with that letter right now. It shows only on the keys on screen and only while they have the keyboard.
- White frame round a key in "Set up keys": the key you are editing.
- Small lock in the top line of the keys on screen: the page group is locked. It stays until you choose "Automatic" in the menu.
- Words in the top line of the keys on screen: "Search" (find a key by its name), "Set up" (opens Set up keys) and "Hide" (closes the keys on screen and takes nothing away). They are words, not pictures. Hide has no cross.
- Numbers 1 to 4 in the box "Several pages at once" in Set up keys: the place on an iPad on its side (1 top left, 2 top right, 3 bottom left, 4 bottom right). An iPhone shows 1 and 2. They are places, not a count.
- Cross in Set up keys (beside an app, a page or a key): remove it. The cross means "remove" and nothing else anywhere in this app.
- "+ Page group" (beside "Page groups") adds a page group. "+ Page" (after the page names) adds a page to the page group you are in. They are two different buttons with two different words.
- Words with a degree sign on a key, "Chip 56°" (new in 0.21): the Mac's chip temperature in whole degrees, read from AMS Fan Menu. "Chip –" means there is no fresh reading (AMS Fan Menu is not running, or is older than 0.6). It is a figure, not a switch, so this key has no switch mark; the switch mark keeps its one meaning, filled = on, outline = off.
- Words with a number on a key, "Fans 1,650" (new in 0.22): the speed of the faster fan in turns per minute, read from AMS Fan Menu. "Fans off" = every fan stands still. "Fans –" = there is no fresh reading (AMS Fan Menu is not running, or is older than 0.6). It is a figure, not a switch, so this key has no switch mark either; the switch mark keeps its one meaning, filled = on, outline = off.
- Green "Done" on a "Training today" key (new in 0.23): all of today's training sessions are done. Green is used here as on the other keys, for good and all fine. A key in the green of AMS Triathlon Training = a session to do or a rest day (before 0.28: teal). Grey-blue key = nothing fresh to show ("–" and "Open Triathlon", never yesterday's session) or nothing left to do and one missed ("Missed"). It is never red.
- "+1" behind the words on a "Training today" key, "Run · to do +1" (new in 0.23): one more session waits today. "–" in large words: nothing fresh to show, a press opens AMS Triathlon Training.
- Amber, green or grey-blue on a "Steward: to decide" key (new in 0.25): amber = bank rows wait in To decide (the number in large figures), green = "0" and "all decided", grey-blue = no fresh count ("–" and "Open Steward", or no count for 36 hours). It is never red.
- Words on a fan key (changed in 0.20): "Cool · 8 min" on the key that is on means the minutes left; "Cool 10 min" on a key that is off means what a press gives; "Cool 1 min" is a key that gives 1 minute (new in 0.29). "Cool" alone means on with no end. A fan key with a small "×2" gives 1 minute on a double press (new in 0.29).
- Key-sized frame in purple with the word "Hub", "→ Life" or "→ Now" (new in 0.26; iPad held on its side with "Several pages at once" on, under the Favourites): goes to a start screen. "Hub" on an app page goes to the first Hub (Now); "→ Life" or "→ Now" on a Hub goes to the other Hub. Hold it for the list of all page groups. Purple means pages in this app, and it still does.
- Warning triangle in Set up keys: something on that key needs your attention, with the reason beside it.
- Coloured tiles: apps in the colour of their own icon (since 0.27; before: blue), links raspberry (since 0.28; before: teal) or, for a link to an app or a website, the colour of that app or of the site's icon, Raycast red, shortcuts and switches purple, typed text and timers amber, music and sound green, moving around grey-blue. A colour that changes with a value (Body Battery, Stress, Focus rounds, Free until, Mac at a glance) is explained in the part for that key. Red on a key means real trouble only.
- A key in a colour that is not one of the kind colours above (new in 0.24; since 0.27 an app key too wears its app's colour): it wears a colour of its own, usually the colour of a part of another app, for example the colour of Budget in AMS Financial Steward. Signal colours (green, amber, red, and grey-blue for old facts) are never replaced by a colour of your own.
- A Live key in the colour of the app it opens (new in 0.28; before: teal) = nothing special is going on. The Garmin keys wear the blue of the AMS Garmin board app, weather and sun keys Weather's blue, "Training today" the green of AMS Triathlon Training, "Recent file" the colour of the app that opens the file. The signal colours stay: green = good or done, amber = waits for you or low, red = bad, grey-blue = no fresh numbers.
- Raspberry key (new in 0.28; before: teal) = a link with no icon of its own yet: a website with no icon, an icon that has not arrived, or no internet. A link to one of your apps wears that app's colour; a link to a website wears the colour of its icon.
- Grey-blue number on a glance key: the number is old (a Garmin number more than 3 hours old, a Weather key more than 2 hours old).
- Small dot beside a name in Settings: green or tick-like means allowed or on, red means not allowed or off. The words beside it say which.
- Link dot on the iPhone and iPad: green means connected to the Mac, amber means looking for the Mac or waiting for it to allow this device, red means the Mac said no. A small lock beside it means the line is private. These are shown on the iPhone, not on the Mac.
- Small light-grey ring in a key's bottom-left corner (new in 0.27): the key asks first. Press it once, then press again within 3 seconds. It sits in the bottom-left corner, so it is never mixed up with the white dot and the "×2" at the top right.
- Red key with the word "Sure?" and "Press again" under it (new in 0.27): the key is waiting for your second press, for 3 seconds. Press it again and it does its job; do nothing and it goes back and nothing happens. Red here means "waiting for you", not trouble.
- An app key in the colour of its app, for example green, dark lilac or graphite (new in 0.27): the colour is read from the app's own icon and says which app it is. It is not a signal. Blue no longer means "app" on its own.

#### What the Mac asks for

- Accessibility, once, for keys that press a keyboard shortcut, type text, paste a last copied text or control music and sound. Settings shows whether it is allowed and has an "Allow…" button.
- The Mac may also ask for Input Monitoring when the box is first plugged in.
- New in 0.11: "Next event" makes the Mac ask once whether Deck Mate may see your calendar (Allow Full Access; it only reads). "Due today" made the Mac ask once whether Deck Mate may control OmniFocus (until 0.13; not needed since 0.14). The "Desk" key and the "Album cover" key use the Accessibility yes. Weather, Album cover and Body Battery ask the Mac nothing.
- New in 0.12: nothing new is asked. "Free until" uses the same calendar yes as "Next event". The Garmin, Mac at a glance, World clock and Sunrise and sunset keys ask the Mac nothing.
- New in 0.13: "Join the meeting" uses the same calendar yes as "Next event" and only reads. "Empty the bin" makes the Mac ask once whether Deck Mate may control the Finder. "Spotify playlist" makes the Mac ask once whether Deck Mate may control Spotify. "Paste as plain text" uses the Accessibility yes. Choose Allow each time. The other new keys ask the Mac nothing.
- New in 0.14: nothing new is asked. The PARAGON keys and "Due today" only read a small file of PARAGON and open PARAGON. "Focus rounds" opens PomoTimer in the browser. "Due today" no longer needs the question about controlling OmniFocus. A "Spotify playlist" cover only needs the internet.
- New in 0.15: nothing new is asked. "Raycast and links" asks the Mac nothing; Raycast itself asks once about the folder you add.
- New in 0.16: nothing new is asked. The Keychain move shows no password window. The new keys (Breathing pacer, Progress bar, Often used, Now on my plan) ask the Mac nothing, and nor does the first run of Apple's Shortcuts actions.
- New in 0.23: the "Training today" key reads one more small file of another app, "today-note.json" of AMS Triathlon Training. The first time, the Mac asks whether AMS Deck Mate may access data from other apps (the same question as for PARAGON's file). Choose Allow. The key never writes there.
- New in 0.25: the "Steward: to decide" key reads one more small file of another app, "deck-note.json" of AMS Financial Steward (only the count of rows and the time). The first time, the Mac may ask whether AMS Deck Mate may access data from other apps (the same question as for the other two files). Choose Allow. The key never writes there.

#### Settings

- Open it from the menu. It has three tabs: "Settings", "How it works" and "What's new".
- Since 0.4 "Settings" is a short list on the left with one part at a time on the right, instead of one long page. The parts are: The box, First time with the box, Keys on screen, iPhone, Page groups, Check keys, Key use (new in 0.10), Raycast and links (new in 0.15), Keys (new in 0.27), This Mac, From Elgato and Where it is kept.
- They hold the box and brightness, change page group with the app in front, the keys on screen (where they show, hide after a key, size), the iPhone card, open at login, permissions, bring over again and the check for broken keys.
- The version number, Quit and Done stay at the bottom.
- New in 0.16, no new parts, but new lines in old ones: the box's evening dimming in "The box"; the warning about Control-Option-D in "Keys on screen"; the card "A key for <app>?" at the top of "Key use"; and in "Where it is kept" the words about the key pictures in the iCloud copy.
- New in 0.17, no new parts: the iPhone card is unchanged. The Mac now understands link version 9 (several pages at once on an iPhone or iPad); nothing to switch on here.
- "Open at login" (in "This Mac"): while it is on, the Mac opens AMS Deck Mate every time you log in. New in 0.16.1: the app also keeps a second, separate start order with the Mac, called the keeper. It opens the app at every login even if the Mac's own login list fails, and it opens the app again by itself if it ever stops unexpectedly (usually within a second; the Mac may wait up to 10 seconds). Before, the app stayed gone until you opened it by hand, and so did the box, the keys on screen, the Raycast commands and the iPhone link.
- If you quit the app yourself with "Quit", it stays closed until you open it or until the next login. Switching "Open at login" off takes the keeper away too. At every start the app checks that the keeper is in place and puts it back if it is missing.
- If you open the app by hand while "Open at login" is on, it closes and comes back about a second later. That is normal: it hands itself over to the keeper so it is always protected. A link that opened the app in that very moment (for example a Raycast command while the app was closed) is not carried over, so press it once more.
- In System Settings, General, Login Items & Extensions, AMS Deck Mate now shows in two places: under "Open at Login" and under "Allow in the Background". Leave both on. The first time, the Mac may show a note "AMS Deck Mate added items that can run in the background". That is the keeper.
- New in 0.27: a new part "Keys" with one choice, "App keys": "App colour" (standard) or "Whole icon". With "App colour" a key that opens an app takes the main colour of its app's icon, with the icon in the middle and the name below. With "Whole icon" the app's icon fills the whole key and the name stands on a dark strip at the bottom. Before: every app key was the same blue. The choice changes the box, the keys on the Mac screen and the iPhone and iPad together. A key with a colour of its own keeps it in both choices.

#### Where things are kept

- Your setup is one file on this Mac, in the folder "AMS Deck Mate" inside Application Support.
- Each save first keeps the previous file as a safety copy in a "Backups" folder beside it. Before 0.15 only the newest 20 were kept, so an hour of editing pushed out yesterday's state, and copies with names of their own took up some of the 20. Now three things are kept: the newest 20; plus the last copy of each of the last 30 days; plus a copy that ordinary saving never pushes out, made just before a page group or a page is deleted, before Elgato's keys are brought over, and before an earlier state is put back. The newest 10 of these are kept; their names start "deck kept". Copies with other names are never removed.
- Since 0.8, Settings, "Where your setup is kept", has a button "Bring back an earlier state…". It opens a list of the safety copies, newest first, each with its date and time and for example "3 page groups · 47 keys". Pick one and choose "Bring back", or Cancel (Escape is Cancel).
- Before it brings one back, your setup as it is now is kept as a safety copy, and Undo (Command-Z) also takes it back.
- New in 0.9: once a week the Mac also puts a copy of your keys file into iCloud Drive, in a folder called "AMS Deck Mate". Each copy is named by its day, for example "deck 2026-11-16.json". If this Mac is lost or broken, your keys are still there.
- The newest 8 copies are kept, about two months. Older ones are removed.
- In Settings, "Where your setup is kept", there is a switch "Keep a weekly copy in iCloud Drive" (on at first), a line "Last copy: <date and time>" (or "No copy yet") and a button "Copy now".
- The first time, the Mac asks once whether AMS Deck Mate may use iCloud Drive. Choose Allow.
- If iCloud Drive is not switched on on this Mac, Settings says so and nothing is copied.
- "Bring back an earlier state…" now also lists the iCloud copies, marked "iCloud".
- Only the keys file and, since 0.16, the key pictures go to iCloud Drive. Your copied texts and the permissions for iPhones never do.
- If your keys file is damaged, Deck Mate now repairs itself at start. It brings back the newest safety copy that can be read, keeps the damaged file in the Backups folder as "damaged <date>.json", and shows a message saying which copy (date and time) it brought back. If no copy can be read, it starts with empty keys and says so.
- New in 0.15: when no copy on the Mac can be read, the damaged file is also repaired from the weekly copy in iCloud Drive. Before: the iCloud copies were listed but never used for repair. A Mac with no keys file at all, for example a new Mac, takes the newest weekly iCloud copy by itself and says so at the start.
- New in 0.15: a keys file that can be read but holds no page group at all (an emptied file) now counts as damaged and is repaired. Before: it was taken as an empty setup and saved over.
- New in 0.15: an older app with a newer file. A key of a kind this version does not know shows as empty and does nothing, but it is written back exactly as it was, so a newer Deck Mate finds it again. Before: it was turned into an empty key for good. The file's format number is now 2 and is never lowered. When the file is from a newer Deck Mate, the app says so at the start.
- The box diary in "~/Library/Logs/AMS Deck Mate" is trimmed at each start: when it has more than 1,000 lines, only the last 500 are kept.
- New in 0.16: a failed save says so. A window "The last change could not be saved" says: "The last change to your keys could not be saved. Your keys keep working, and Deck Mate tries again with every change." It comes once for each run of failures, a note goes into the box diary, and the next good save clears it. Before: a failed save went unseen.
- New in 0.16: the weekly iCloud copy also holds the key pictures, in a folder "Pictures" inside the iCloud folder (only new or changed files go). Before: only the keys file was copied, so a key picture was lost with a Mac. Missing pictures come back, never over a picture that is there, with "Bring back an earlier state…" from an iCloud copy, with the self-repair from iCloud, and at the start on a new Mac.
- What a restore does not bring back: how often keys were pressed, counters, stopwatches and a running focus round, the allowed iPhones, the locked page group, window places, recent apps, switch states, and the Settings choices that are kept outside the keys file.
- New in 0.16: the file's format number is now 3, instead of 2, because a page group can have hours and the box an evening brightness. It is never lowered. An older Deck Mate that meets the new file keeps saying at its start that the file is from a newer one.
- Apart from the weekly iCloud Drive copy, which holds the keys and their pictures, nothing leaves your Mac.

### iPhone and iPad app

#### What this app is for

- Deck Mate shows the keys of your Mac's Stream Deck on the iPhone: the same 15 keys, in the same places and with the same pictures. Since 0.7 it can also show a row of 5 favourites, the app in front on the Mac, and what is playing on the Mac.
- Tap a key and your Mac does it, exactly as if you had pressed it on the box.
- It needs the AMS Deck Mate app open on your Mac.

#### Settings

- Open Settings with the gear. It is at the top right; since 0.13, with the iPad held on its side, it is at the bottom left; since 0.16, with the iPhone held on its side, it is in a narrow column to the right of the keys, at the bottom corner. Every choice applies at once and is remembered on this iPhone or iPad. Done closes Settings. Since 0.7 the first part is "Keys".
- Keys (since 0.7, at the top): "Follow the Mac" (as before) or "My own keys", and then, in the row "Page group", you pick a page group. See "My own keys" below. With an older Mac this card says "Needs AMS Deck Mate 0.5 on the Mac" and the new parts stay hidden.
- Showing (since 0.18; before in Keys): a switch "Navigation picture" (on at first). It shows the page groups and pages as small pictures on the left of an iPad or iPhone held on its side (iPhone since 0.10). Since 0.20 a swipe to the left on the picture turns this switch off, and the purple "Pages" tab (or a tap on it) turns it on again; the switch always shows the same state. Since 0.22 a second switch right under it (called "Hide the picture by itself" since 0.23, before "Hide the picture after a minute"; on at first) hides the picture by itself when the device is on its side and nothing has been touched for a while; off, the picture stays until you swipe it away. New in 0.23: while that switch is on, a choice "After" under it sets the quiet time: 30 seconds, 1 minute (as before, the starting choice) or 2 minutes. It needs a Mac at 0.6. The note about holding a key for its long-press action now stands under Touch.
- Look, Background: Day and night (light by day, dark by night, as before), Always dark, Night blue, Forest, Plum, Rust or Slate. The colours are deep, calm shades and the words turn light on them.
- Look, A colour for each page group (under Background): every page group from your Mac is listed with its own choice, "Same as background" (at first) or one of the colours. When that group shows, the background takes its colour, so you see at a glance which one is up. It needs a Mac at 0.4 or later, because the list comes from the Mac. Before a Mac is connected the list says so.
- Look, Key shape: Rounded (as before), Square or Pillow (very round corners).
- Look, Gaps between keys: Narrow, Normal (as before) or Wide.
- Look, Key size: Largest (as before) or A bit smaller (about 85 %, with more air around the keys).
- Look, Where the keys sit: Bottom (as before), Middle or Top.
- Clock, Clock above the keys (off at first): a large clock with the date in the free space above the keys. It only shows when there is room: on an iPad on its side there is room above the keys (not since 0.28 with "Several pages at once" on: the keys use that room); on an iPhone on its side there is none.
- Clock, Resting clock: Never (at first), or after 2, 5 or 10 minutes without a touch. The keys then fade away and only a large dimmed clock with the date shows, like a desk clock. New in 0.18: the screen gets dim too, to about a quarter of the brightness you had (never below 5 %), and the keys are not drawn meanwhile. One tap anywhere brings the keys and your brightness back; that tap presses no key. Your brightness also comes back when you leave the app.
- Clock, Rest sooner in the evening (new in 0.18, off at first): with its From and To times (21:30 and 07:00 at first; the time may pass midnight). Between them the resting clock comes after 1 minute without a touch, whatever Resting clock says, also when it says Never.
- Touch, Tap buzz (on at first): the small buzz when a key is tapped. An iPad has no buzz.
- Touch, Click sound (off at first): a soft click when a key is tapped. It follows the silent switch and the volume of the device.
- Touch, Hold a key for half a second for its long-press action (keys with a small dot have one).
- Touch, Tap a key twice within a third of a second for its double-press action (keys with a small "×2" have one; new in 0.32).
- Touch, the button "Explain" (new in 0.32): tap it, then tap a key to read what it does, without pressing it. See "Explain" below.
- Touch, Swipe up or down changes page group (on at first). When it is off, a swipe up or down does nothing. Swiping left or right for pages always works.
- Showing, "What ran" note (on at first): the short note at the bottom after a tap. New in 0.18: a key that did not work always shows its red note, also when this switch is off. Since 0.11 it also shows the short note "Mac is back" when the Mac wakes from sleep, so the same switch hides both.
- Showing, Page dots (on at first): the small dots under the keys. Since 0.28 there are none on an iPad held on its side with "Several pages at once" on (no room; the page names stand above the pages).
- Groups (new in 0.36, standard "Frames"): how the pages shown side by side look: "Frames" (each page on a pale plate in its own colour with a thin frame), "Plates" (each on a light plain plate) or "Heading lines" (the name in the page's colour with a line under it, no plate). See "Several pages at once". Showing, Several pages at once (new in 0.19, off at first): on the iPhone 2 pages side by side, on the iPad 4 pages. Since 0.28 an iPad held on its side has its own layout with it on, with the biggest keys. See "Several pages at once" below. It needs a Mac at 0.17; with an older Mac the switch says so.
- Showing, Keep the screen awake while connected (on at first). When it is off, the screen sleeps as usual.
- Showing, Dark while the Mac sleeps (on at first, since 0.9): when the Mac's screen goes to sleep, this screen goes black with a small moon and "Mac asleep". See "Dark while the Mac sleeps" below. Needs a Mac at 0.7.
- Showing, Warn when the battery is low (on at first): when the iPhone or iPad is at 20 % or less and not charging, a small amber line such as "Battery 18 % – plug in" shows centred under the heading, and also under the resting clock. It goes away when charging or above 20 %.
- Showing, Favourites row (on at first; since 0.18 in Showing, before in Keys): the row of 5 round favourite keys under the 15 keys (since 0.21 a column on the left beside the "Pages" tab, while the navigation picture is hidden on a device held on its side; since 0.28 also a column at the right of the pages on an iPad held on its side with "Several pages at once" on). Since 0.29 every favourite has a thin gold ring round it. It only shows when at least one favourite is set on the Mac. Needs a Mac at 0.5.
- Showing, Mac at a glance (on at first; since 0.18 in Showing): the name of the app in front on the Mac, as one small pill at the bottom middle, in the same green as the settings gear (since 0.13 a pill; since 0.14 without the battery; since 0.15 green instead of blue). Needs a Mac at 0.5.
- Showing, Music button (on at first; since 0.18 in Showing): one small button: a green music note inside a thin green ring (since 0.27; the ring is never filled). With the iPad on its side it is at the bottom left (since 0.28, with "Several pages at once" on, at the right end of the thin line under the keys, beside Settings and Private); with the iPhone on its side it is in the narrow column beside the keys, second from the bottom. Tap it for a small plate that shows what is playing on the Mac, with buttons. Needs a Mac at 0.5.
- New in 0.19: the small lock, music and gear buttons have a tiny word under them ("Private", "Music", "Settings"), and the coloured link dot has the word "Mac" under it (a tap still says in words what its colour means). See "Signs in this app".
- Your Mac: shows which Mac is used, with "Forget this Mac" (see below). This part is unchanged.

#### Finding your Mac

- It finds your Mac by itself when both are on the same Wi-Fi: at home, in a hotel, or with the Mac on your iPhone's hotspot. Without a shared Wi-Fi it also tries to reach the Mac directly, like AirDrop, but that is not proven yet.
- Wi-Fi must be on, on the iPhone and on the Mac. Some hotel networks keep devices apart; then put the Mac on your iPhone's hotspot.
- The first time, the iPhone may ask to find devices on your local network. Choose Allow.
- On an iPad: put the iPad and the Mac on the same Wi-Fi, for example both on your iPhone's hotspot (an iPad without mobile data has no hotspot of its own).

#### Allowing the iPhone

- The first time, the Mac asks: "“iPhone name” wants to use your keys. Allow?" and shows a 4-digit number. This iPhone or iPad shows the same number. Choose Allow on the Mac only if both numbers are the same.
- After that the Mac remembers your iPhone and the keys appear by themselves. An iPad is asked the same way, once, and appears in the Mac's "iPhone" part in Settings by its name.
- Since 0.11 the link to the Mac is private: everything is scrambled from the first moment, so on a shared Wi-Fi (hotel, café) nobody can listen in or press your keys. The number is there so nobody can sit in between.
- Every iPhone and iPad has to be allowed once more after the update (one click on the Mac). The app 0.11 only talks to a Mac at 0.8 or later. With an older Mac it says "Update AMS Deck Mate on your Mac". An older app with the new Mac sees "said no".
- Since 0.12, while this device is connected, a small lock drawing says the line to the Mac is private. Since 0.15 it is the same green as the settings gear and a little larger. Held upright it sits beside the status dot at the top left. Held on its side it sits in the line with the settings gear and the music button (gear, music, lock): on the iPad at the bottom left, and since 0.16 on the iPhone in a narrow column to the right of the keys, at the bottom, above the music button and the gear. A tap on it shows a small card: "Private line: nobody else on the Wi-Fi can read your keys or press them." A tap on the dot shows the connection card with the same sentence. The dot itself is the same green as the gear when connected, amber while looking or waiting, red when the Mac said no.
- If the Mac was told Don't Allow, the iPhone shows "Ask again". Tap it and the Mac asks once more.
- New in 0.18: while it waits for you to click Allow, after 30 seconds the card adds a line: wake the Mac and look for the window "… wants to use your keys", with a button "Ask again" that asks the Mac once more.
- New in 0.18: the permission your Mac gave this device is now kept in the device's safe store (the Keychain), only on this device, and moves there by itself; you are not asked to allow again. "Forget this Mac" removes it there too.
- New in 0.18: when the Mac is away but still listed, the app looks again after 1, 2, 4, 8, 15 and then every 30 seconds, instead of every second. It is back to 1 second when a line worked, when you return to the app, with Ask again, and when the Mac shows up again.
- New in 0.17: the line "Update AMS Deck Mate on your Mac" only comes up when the Mac was reached and did not answer two tries in a row. A sleeping Mac or a Wi-Fi blip no longer brings it up. "Ask again", and coming back to the app, start the count afresh.

#### Tapping keys

- A tap on a key makes the Mac do it. The keys on the Mac's own screen do not hide because of your tap.
- A key that opens a folder, goes back or moves to another page changes the keys on the iPhone and on the Mac together.
- A key that opens an app shows the real app icon, and its name when it has no words of its own. The Mac draws all the pictures.
- The iPhone keeps its screen on while it is connected, except while the Mac sleeps (since 0.9, see "Dark while the Mac sleeps"). It works upright and sideways.
- On an iPad (since 0.5) the keys are large, low and centred, in all four ways round; since 0.5.1 they grow as far as the screen or window allows. On a newer iPad the app can open as a floating window: make it large once with the window's green button (or drag its corner) and the iPad remembers it. Everything else works the same.
- Since 0.4 the 15 keys sit low on the screen, near your thumb, with the place line on top.
- Held on its side (since 0.10), the iPhone puts the note on what a key did and the navigation picture in a panel on the left, so the keys get the whole height on the right and are much larger. Before 0.16 the top line (status dot and page group name) stood in that panel too, above the picture. Since 0.16 the top line stands in one line in the middle above the keys, with the status dot right in front of it, in the free room that was already there, so the keys keep their size and place. Also since 0.16 the pill with the app in front, the lock, the music button and the settings gear sit in one narrow column to the right of the keys, in the empty strip by the screen's edge: the pill at the top, in line with the top keys, turned on its side; the lock, music button and gear at the bottom, in line with the bottom keys, one above the other with the gear lowest, in the corner. The keys keep their size and place, and the left panel holds only the navigation picture, which now starts at the very top and uses the whole height of the panel (a low battery line or the note on what a key did, when shown, still appear above it). If the iPhone is turned the other way, with the camera cut-out on the right, the column moves to the free strip at the left edge of the screen, so nothing hides behind the cut-out. In 0.13 to 0.15 these buttons sat at the bottom of the left panel, which cut the picture short; before 0.13 the music button and the gear were in the top line. New in 0.24: while the navigation picture is hidden, the heading line over the keys (page group · page, with the coloured link dot) steps aside, so the keys get its height too: from 96 to 106 points. The link dot moves to the top of the narrow column beside the keys, above the Mac app, lock, music button and gear, and a tap on it still says in words what its colour means. The page dots under the keys still show which page you are on, and the page group's name shows again when the picture comes back. An iPad keeps its heading (since 0.28, with "Several pages at once" on, an iPad on its side shows it small and bold in the thin line under the keys).
- Swipe left or right on the keys for the next or previous page. Small dots under the keys show which page you are on. There are no dots inside a folder or when there is one page, and none on an iPad held on its side with "Several pages at once" on (since 0.28; the page names above the pages show where you are). Since 0.30, on that iPad screen, a swipe that starts at the far left edge (within 32 points) pulls the navigation picture in instead and does not change the page.
- A key you press lights up, whether you pressed it here, on the box or on the Mac's screen.
- After a tap a short note at the bottom says what ran, for example "Opened OmniFocus" or "Raycast: Clipboard history". If the Mac could not do it, the note is red with a warning drawing and always shows, for example "The app is not on this Mac" or "The Mac has not allowed key presses yet".
- The screen follows day and night: light grey by day, dark by night. The keys stay as drawn.
- These new parts need the AMS Deck Mate app at 0.4 on your Mac. The parts new in 0.7 (own keys, long press, favourites, Mac at a glance, music button) need it at 0.5.
- New in 0.36 (needs the Mac at 0.27): a key that asks first shows a small light-grey ring in its bottom-left corner. Tap it once: it turns red and says "Sure?" with "Press again" under it, for 3 seconds. Tap it again within the 3 seconds and it does its job; wait and it goes back and nothing happens. It is the same for the favourites, and for a long press or a double press whose action asks first (the second press then does that action). Quit all apps, Empty the bin, Eject all disks, Lock, the switch that lets the Mac sleep or keeps it awake and Raycast's "Hide all apps" ask first by themselves; on the Mac, in Set up keys, any key can be set to ask first. Before: Quit all apps, Empty the bin and Eject all disks opened a question on the Mac.
- New in 0.36 (needs the Mac at 0.27): a key that opens an app has the colour of its app's icon (a green icon gives a green key, a lilac icon a dark lilac key). Before: every such key was the same blue. A light colour is made deeper, a green-blue is moved to a true green or blue and a black-and-white icon gives a dark graphite key. On the Mac, Settings, Keys, "App keys" can be set to "Whole icon": the icon then fills the whole key with the name on a dark strip at the bottom. The Mac draws the keys, so the iPhone and iPad show whatever the Mac chose. With an older Mac the keys keep the old blue.

#### Page groups follow the Mac

- The iPhone shows the page group and page the Mac shows. When the app in front on the Mac changes and the page group changes with it, the iPhone changes too.
- To use a different page group, open Settings and use the row "Page group" in the Keys card (since 0.10). Its chips are "Automatic" and one chip for each page group, the same as the Mac's menu. A group you pick locks: it stays until you choose "Automatic", and a small lock drawing shows on its chip. The name at the top is only a heading; tapping it does nothing. You can also change it on the Mac, or tap a key that switches page group.
- Swipe up or down on the keys to look at the next or previous page group. Since 0.10.1 this does not lock it: you stay on "Automatic", and the next time a different app comes forward on the Mac, the keys follow that app again. If a group was locked before the swipe, the swipe unlocks it. Only picking a group in Settings, or tapping a page in the navigation picture, locks. Needs the Mac app at 0.7.1; with an older Mac app a swipe still locks, as it did in 0.5.1 to 0.10.

#### My own keys

- In Settings, the card "Keys" at the top has two choices. "Follow the Mac" is as before: this iPhone or iPad shows the page group and page the Mac shows.
- "My own keys": pick a page group in the row "Page group". This iPhone or iPad then moves through that group on its own: pages, folders and Back, at its own place.
- The Mac's keys on screen and the box stay where they are, and the Mac still does what the tapped key says. Keys pressed elsewhere do not light up here.
- Swipe up or down on the keys, or use the row "Page group" in Settings, to change your own page group. It is remembered on this device. With own keys there is no lock and no "Automatic" chip in that row. If the group you picked is gone, the default group shows.
- The Mac keeps one place for each connected device, for as long as it is connected. After it connects again, the device starts at the first page of its group.
- Needs the AMS Deck Mate app at 0.5 on the Mac. With an older Mac, the Keys card says "Needs AMS Deck Mate 0.5 on the Mac" and the app follows the Mac as before.

#### The navigation picture

- On an iPad or an iPhone held on its side (wider than tall; the iPhone since 0.10), the keys sit on the right and, in the panel on the left, a picture shows every page group with every one of its pages and folders as a small picture of its 15 keys, with the page's name under it.
- The page showing now has a blue frame. Since 0.16 each page group sits in its own framed panel: its name is white bold words on a full-colour ribbon across both small pages, purple for the page group you are in and grey-blue for the others, and the panel behind the pages is softly tinted in the same colour. Before 0.16 the name was a plain small word above the pages, purple or grey. The list scrolls when it is long.
- Tap a small page and the keys go there. When the iPad follows the Mac, the Mac goes there too and that page group is locked until you choose "Automatic" in Settings, Keys, row "Page group". With "My own keys", only the iPad's own place moves, and the page group you picked is remembered.
- An iPad or iPhone held upright shows no picture, because there is no room.
- In Settings, the switch "Navigation picture" in the Showing card (on at first) turns it off.
- New in 0.20, only with the device on its side: swipe to the left on the navigation picture to hide it. The picture follows your finger and slides off to the left, and the keys grow into the room it leaves, live, as you drag (they grow when the width is what holds them back: on an iPad without the favourites row, from about 210 to about 246 points, about a sixth bigger. With the favourites row on, and on an iPhone, the keys are already as tall as the screen allows, so they keep their size and the picture simply makes room). Let go and it springs away by itself; let go early (less than a third of the way, and no quick flick) and it springs back open.
- When it is hidden, a thin purple tab stands at the left edge, as tall as the keys, with the word "Pages" running up it and a small grip mark. Tap the tab, or pull it to the right: the picture follows your finger out again, the keys shrink back, and it springs into place. The tab is the same purple as the ribbon of the page group you are in. Since 0.22 the word "Pages" is bigger (15-point bold type, before 12-point) and the tab is 28 points wide (before 22). Since 0.21 the tab is exactly as tall as the keys, its top and bottom in line with them, on the iPhone too (before, on the iPhone it ran the whole height of the left side, from the top of the screen).
- New in 0.21: while the picture is hidden and the favourites row is on, the favourites stand in a column of five round keys right next to the tab (see "The favourites row"), and the 15 keys grow. On an iPhone the tab also sits about 12 points closer to the screen's left edge, and the favourites column and the keys sit right next to it (before, the keys stood in the middle with a wide gap after the tab).
- Swipes on the keys still change pages; only a swipe on the picture or on the tab hides or shows it. The swipe is the same as the Settings switch "Navigation picture": it turns that switch on or off, so it is remembered after the app closes.
- New in 0.22: the picture also hides by itself. With the device on its side, after one minute in which nothing on the screen was touched, it slides away with the same spring as a swipe, the favourites move into the column and the keys grow. Any touch anywhere starts the minute again. Tap or pull the "Pages" tab to bring it back; it hides again after the next quiet minute. Hiding by itself turns the "Navigation picture" switch off too, so it stays hidden after the app is closed until you bring it back. In Settings, Showing, the switch "Hide the picture after a minute" (on at first) turns this off.
- New in 0.23: you can pick the quiet time. In Settings, Showing, under the switch "Hide the picture by itself" (before 0.23 "Hide the picture after a minute"), the choice "After" offers 30 seconds, 1 minute (as before, the starting choice) or 2 minutes. It shows only while the switch is on. Also new: when the picture hides by itself (not when you swipe it away), the "Pages" tab nudges twice: it moves a little to the right and back two times, and its purple turns lighter for a moment, about a second and a half in all, so you see where the picture went. No glow, no sound. A swipe by hand does not nudge the tab.
- New in 0.24: hold the "Pages" tab for about half a second and a small list of your page groups opens. Tap one to jump straight to its first page, without opening the picture. The group you are in says "(here)" after its name. A plain tap on the tab still brings the picture back.
- Also new in 0.24: a soft tap feel, a light buzz, when the picture snaps away or comes back by your own swipe, pull or tap on the tab. It follows the switch "Tap buzz" in Settings, Touch (an iPad has no buzz). When the picture hides by itself there is no buzz.
- Also new in 0.24, iPhone only, held on its side with the picture hidden: the heading line over the keys steps aside, so the keys get its height too (96 to 106 points). The link dot moves to the top of the narrow column beside the keys and still says in words what its colour means when tapped. The page dots still show your page; the page group's name shows again when the picture comes back. An iPad keeps its heading.
- New in 0.25: on an iPhone held on its side with the picture hidden, the "Pages" tab also shows the name of the page group you are in, small and in lighter white, under the word "Pages" and running up the tab like it, so you still see where you are without the heading. A long name is shortened with "…". An iPad keeps its heading, so its tab shows only "Pages".
- Also new in 0.25: a small purple hint "Hold for groups" under the bottom of the "Pages" tab says that holding the tab opens the list of page groups. It shows for 8 seconds each time the tab appears (the picture hidden by a swipe or by itself), the first 3 times only, and never again once you have used the list (held the tab and picked a page group).
- New in 0.26: swipe up or down on the "Pages" tab (picture hidden) to go to the next or previous page group: up = the next one, down = the one before, the same as swiping up or down on the keys. It follows the Settings switch "Swipe up or down changes page group" (Touch): off there, off on the tab too. A soft buzz goes with it (switch "Tap buzz"), and on an iPhone the group's name on the tab changes with it. A tap still brings the picture back, holding still opens the list, and a swipe left or right still pulls the picture out. Also new: the hint "Hold for groups" is a lighter purple on a dark background, so it reads well at night.
- On an iPhone, while the picture is hidden, the battery warning line and the note on what a key did move over the keys, at the top in the middle.
- Since 0.13, on an iPad held on its side, the navigation picture is as tall as the keys: its top edge is in line with the top row of keys and its bottom edge with the bottom row of keys. Before, it started right under the top line, higher than the keys, and ran down past the page dots. When there are more pages than fit, it scrolls as before.
- Since 0.16, on an iPhone held on its side, the navigation picture uses the whole height of the left panel, because the app pill, lock, music button and gear moved to a narrow column to the right of the keys and the heading moved above the keys. It is about 54 points taller than with the heading above it, so more page groups show without scrolling. While the picture is hidden (since 0.24) the heading is gone as well, so the keys use that height too.
- New in 0.28: on an iPad held on its side with "Several pages at once" on, the picture does not stand beside the keys and there is no "Pages" tab at the left edge. The purple-framed "Pages" button among the favourites opens the picture as a small plate over the keys instead: tap a page there to go to it, and the plate closes. Hold the button for the list of page groups, as on the tab. New in 0.30: you can also slide a finger from the far left edge of the screen to the right, and the picture slides in over the keys; see "Several pages at once".
- Needs the AMS Deck Mate app at 0.6 on the Mac. With an older Mac the picture stays hidden. Not yet tried on a real iPhone held on its side.

#### Several pages at once

- New in 0.19: "Several pages at once", for using the iPhone or iPad without the Stream Deck box. Switch it on in Settings, Showing (off at first).
- With it on, the iPhone shows 2 pages side by side (10 keys across by 3 down, 30 keys) and the iPad shows 4 pages (two above and two below, 60 keys). Each page has its own small name above it.
- The first page is the page you are on, as before. The others follow in the page group's order and it goes round: after the last page it continues with the first, so you see as many pages as fit (2 or 4), or fewer when the page group has fewer top pages. In a folder, the folder shows first and its own top page is not repeated. A page without a name shows as "Page 2", "Page 3" and so on. New in 0.19.1: folders fill the empty spots. When the page group has fewer top pages than the iPhone (2) or iPad (4) shows, its folders fill the rest, in their order in Set up keys. Example: "AMS Deck" has only the page Home plus folders, so the iPad shows Home, Apps, Tutorials and Raycast (4 pages, 60 keys; before 0.19.1 only Home, 15 keys). A Back key on a folder shown this way goes to the page the folder belongs to, and that page becomes the first one.
- New in 0.19.1: bigger keys. The pages are arranged in whichever way gives the biggest keys: 2 pages on an iPad sit one above the other, and 3 pages may sit two above one. Before: always side by side (2 pages) or two above and two below (4 pages). On an iPad, "Notion" (2 pages) has keys of about 110 points instead of about 75, about half as big again.
- A tap on any key does what that key does, as if you had pressed it on its own page. A key that opens a folder or another page moves the view: that page becomes the first one.
- A swipe sideways moves one page on, as before. The favourites row and the navigation picture still show when they are on. The Stream Deck box, if it is plugged in, keeps showing just the first page.
- It needs the Mac at 0.17. With an older Mac the switch says so (its note says it needs the Mac at 0.17) and the phone shows one page as before. Folders filling the empty spots and the bigger keys need the Mac at 0.17.1; with Mac 0.17 the pages show as in 0.19.
- New in 0.28, only an iPad held on its side with "Several pages at once" on: a layout of its own, made for the biggest keys. The 4 pages fill the screen, two above two, each with its name above it. The keys stay square. On an iPad mini they are about 93 points (before about 50); on a 13-inch iPad about 114.
- New in 0.30, only in that same layout: pull the navigation picture in from the left edge. Slide a finger from the far left edge of the screen to the right and the picture (all page groups with their pages as small pictures) slides in from the left over the keys, following your finger. Let go after a third of its width, or flick it, and it stays open; otherwise it springs back. It is 320 points wide and as tall as the screen, and the keys behind it are dimmed while it is open. Close it by sliding it back to the left, by tapping the dimmed keys beside it, or by tapping a page in it (you go to that page and it closes). It also closes by itself after the quiet time, following the switch "Hide the picture by itself" and its time "After" in Settings, Showing. A soft buzz tells you when it snaps open or shut by hand (it follows "Tap buzz"). A thin, short purple line at the left edge of the screen, halfway up, shows where to pull; a tap on it opens the picture too. It stands in the narrow margin at the edge, so the keys keep their size (about 93 points on an iPad mini). A swipe that starts at the far left edge (within 32 points of it) now pulls the picture in and no longer changes the page; swipes that start anywhere else on the keys still change page (sideways) or page group (up or down). The purple-framed "Pages" button works as before and shows the same picture.
- Since 0.29 the five favourites have a thin gold ring round each, and the word "Favourites" is gold; the ring uses the room between the keys, so the keys keep their size.
- The 5 round favourites stand in one more column at the right of the pages, exactly as big as the keys, under the small word "Favourites": three beside the upper pages, two beside the lower pages. In the sixth place of that column, under the two lower favourites, is the "Pages" button: a square as big as a key, not filled, with a purple frame, the purple word "Pages" and the name of your page group under it. Tap it and the navigation picture opens as a small plate over the keys; tap a page there to go to it and the plate closes. Hold it for the list of page groups. The "Pages" tab at the left edge and the picture beside the keys are not used in this layout; since 0.30 the picture can also be pulled in from the left edge (see above).
- Everything else is one thin line, 30 points high, under the keys: at the left the green dot with the word "Mac" beside it and the Mac's app pill; in the middle the heading (page group · page) in small bold type; at the right Settings, Music and Private, each a small mark with its word beside it. The Music note keeps its thin green ring (26 points here). Nothing is hidden. There are no page dots and no big clock in this layout; the page names above the pages say where you are. The note on what the last tap did, and the battery warning, float for a moment at the top over the keys.
- With only two pages showing (a page group with two pages), the two pages stand side by side and the favourites and the "Pages" button stand in a row under them (six places), because that gives bigger keys. With the favourites switched off, or none set, there is no extra column and the "Pages" button is a small purple-framed button in the thin line. Swipes on the keys work as before: sideways for pages, up or down for the page group.
- Not changed: the iPhone, an iPad held upright, and an iPad on its side with "Several pages at once" off. Not yet tried on a real iPhone or iPad.
- New in 0.34: a page group with only one page keeps this screen. Before: it switched to the one-page screen and the favourites jumped to the left of the keys (or under them). Now: its page stands in the first place (top left), the other places stay empty, and the favourites and the "Pages" button stay where they always are: on an iPad on its side in the column at the right, on an iPhone on its side in the row under the pages. The picture is still pulled in from the left edge. The empty places are clear frames as big as a page, so nothing moves. With "Several pages at once" off, nothing changed.
- New in 0.31: a switch between 1 page and 4 pages on the screen itself. Before: only in Settings, Showing, "Several pages at once". Now: on top of the navigation picture sits a two-part switch: "4 pages" and "1 page" on an iPad, "2 pages" and "1 page" on an iPhone. The part in full purple is what shows now; a tap on the other part switches at once. It is there in every form of the navigation picture: pulled in from the left edge, in the plate of the "Pages" button, and beside the keys when one page shows. It does the same as the switch in Settings, which stays. The keys keep their size (93 points on an iPad mini with 4 pages).
- New in 0.31: on an iPhone held on its side with 2 pages, pull the navigation picture in from the left edge, the same pull as on the iPad since 0.30. Before: with two pages side by side the iPhone had no navigation picture at all, because the keys need the whole width. Now: slide a finger from the far left edge to the right and the picture (320 points wide) slides in over the keys, which dim. It goes away with a slide back to the left, a tap beside it, a tap on a page, or by itself after the quiet time set in Settings. A thin purple line at the left edge, halfway up, shows where to pull; a tap on it opens the picture too. A swipe that starts at the far left edge never changes the page.
- New in 0.31: an iPhone held on its side with 2 pages fills its width. The two pages stand side by side with no strip beside them (64-point keys on an iPhone 17 Pro; before: 28), and the favourites stand in a row under them with the "Pages" button at its end.
- New in 0.31 (changed in 0.36): the name above the page you are on was blue and bold, the same blue as the frame round that page in the navigation picture, and the other names stayed grey. Since 0.36 the pages are set apart by colour and the page you are on is shown by a bold name and a thicker frame; see the line below.
- New in 0.31: pages you placed on the Mac show in their places. In the Mac app, Set up keys has a box "Several pages at once" with four places (1 top left, 2 top right, 3 bottom left, 4 bottom right; an iPhone shows 1 and 2). A page you put there always shows there. Going to another of your placed pages changes only which name is bold. Empty places are filled as before, starting with the page you are on. This needs the Mac at 0.19; with an older Mac everything works as before.
- New in 0.35: on an iPad held on its side, a Hub shows all its pages at once (up to four), and any other page group shows one page with the biggest keys; the "Pages" button becomes the Hub key when the keys have a Hub. See "Hubs: start screens".
- New in 0.36: the pages set apart. Before: the pages stood side by side with only their names above them, and the page you were on had its name blue and bold. Now (the standard, "Frames"): each page sits on a pale plate in its own colour, with a thin frame of that colour, and its name is in that colour. The colours go by place: the first page purple, the second blue, the third green, the fourth red. The page you are on: its name is bold and its frame a little thicker.
- New in 0.36: Settings has a choice "Groups" with three looks. "Frames" (the standard, as above). "Plates": each page on a light plain plate. "Heading lines": the name in the page's colour with a line under it, no plate. The choice is remembered on this iPhone or iPad. It only changes the pages shown side by side in "Several pages at once" (2 on an iPhone, 4 on an iPad).

#### Hubs: start screens

- New in 0.35 (it needs the Mac at 0.26). A Hub is a start screen. On the Mac, a page group is marked as a Hub in Set up keys, with the switch "Hub — a start screen". Your keys now have two: "Now" (where Deck Mate always starts: four pages, Live, My apps, Mac apps and Do) and "Life" (four pages: Training & health, Money & home, Work & focus and Mac, which holds every one of your apps).
- iPad held on its side with "Several pages at once" on: a Hub shows all its pages at once (up to four). Any other page group, an app's page, shows ONE page with the biggest keys. The Favourites stay in their column on the right, with the Hub key under them. An app page with more pages: swipe sideways, or press its "More keys" key (it stands in the last place), to get to the next one.
- The Hub key stands under the Favourites, where the "Pages" button was, and only when your keys have a Hub. Without Hubs the "Pages" button stays as before. On an app page it says "Hub" and goes to the first Hub (Now). On a Hub it says "→ Life" or "→ Now" and goes to the other Hub. Hold it for the list of all page groups, as you did with the "Pages" button. The navigation picture still comes in with a pull from the far left edge (the thin purple line).
- Swipe sideways on a Hub and you are on the other Hub.
- Following the Mac is unchanged. An app with its own page group comes to the front on the Mac: its page shows. Another app: the start Hub (Now). A page you picked by hand stays while the Mac moves between apps that have no page group of their own.
- Hold an app key on a Hub and you see that app's page, without bringing the app forward on the Mac. This is set on the Mac, for each key, as its long-press action.
- The iPhone is unchanged: a Hub shows there as a normal page group, one page at a time. The Stream Deck box and the Mac's keys on screen are unchanged too.

#### Long press

- A key with a small white dot in its top right corner has a second action. Hold the key for half a second and the second action runs. You feel a stronger buzz.
- A long press on a key without a dot does the usual thing, as if you had tapped.
- You set the second action on the Mac, in Set up keys, under "What it does", in the picker "Long press".
- A broken long-press action shows the red corner, and the Mac says "Long press: <reason>".
- Needs the AMS Deck Mate app at 0.5 on the Mac. Not yet tried on a real iPhone or iPad.

#### Double press

- New in 0.32. A key with a small white "×2" in its top right corner has a third action. Tap the key twice within a third of a second (0.33 seconds) and the double-press action runs. It works on the 15 keys and on the favourites.
- The "×2" sits to the left of the place of the long-press dot. The dot still means only "hold". A key can have both.
- The price, said plainly: a key that has a double press waits a third of a second after one tap, to see whether a second tap follows, and only then does its usual thing. Every key without a double press acts at once, as before. The Mac does the waiting, so an iPhone or iPad app 0.31 gets the double press too, from a Mac at 0.20.
- A double tap on a key without a "×2" is two taps, one after the other, as before. A long press still works on a key that has both.
- You set the double press on the Mac, in Set up keys, under "What it does", in the picker "Double press" (right under "Long press"). Before 0.32 there was no double press. A broken double-press action shows the red corner, and the Mac says "Double press: <reason>".
- Needs the AMS Deck Mate app at 0.20 on the Mac. Not yet tried with a real finger on a real iPhone or iPad.

#### Explain

- New in 0.32. The button "Explain" says in words what a key does, without pressing it. It is a small question mark in a thin pink ring with its word under it. It stands with Settings, Music and Private, and those keep their exact places. Explain is added on the side away from the screen's edge.
- Where: on the iPad's big-keys screen, in the thin line under the keys. On an iPhone held on its side, in the narrow column beside the keys. Held upright, in the top line (on an iPad at the right, before Music; on an iPhone at the left, beside the Mac dot, where there is room).
- Tap Explain. It turns filled pink (white on pink), every key gets a thin pink frame, and a plate says: "Explain is on. Tap a key to read what it does — nothing is pressed. Tap Explain again to leave."
- Tap a key (or a favourite). Nothing is pressed. The plate shows the key's words in bold, and under them "Tap …", "Hold …" (only when holding does something else) and "Twice …" (only when the key has a double press). Tap key after key.
- The plate stands at the top of the screen when the key is in the lower half, and at the bottom when the key is in the upper half, so it never covers the key.
- To leave, tap Explain again, and the keys act again. It also ends when Settings opens or the app leaves the screen. It never ends by itself while you look, so a tap meant for reading can never press a key.
- Swipes work as before while Explain is on: pages, page groups and the pull from the left edge.
- The button only shows while the phone is connected to a Mac with AMS Deck Mate 0.20 or later, because the Mac sends the words. With an older Mac there is no Explain button. Pink means Explain only, on the iPhone and iPad.
- Not yet tried with a real finger on a real iPhone or iPad.

#### Training today

- New in 0.33. A key "Training today" shows today's training session from AMS Triathlon Training. You place it on the Mac, in Set up keys, under "What it does", in the same group as the PARAGON kinds. It needs AMS Triathlon Training 2.8 or later, opened at least once that day, and the Mac app at 0.23 or later.
- What the key says. A session to do: the planned length in large words, for example "45 min", and under it "Run · to do" (with more to do: "Run · to do +1"). With no planned length: the sport in large words and "to do" under it. The key wears the green of AMS Triathlon Training (needs the Mac at 0.28; before: teal).
- All of today's sessions done: "Done", the sport under it (or "2 sessions"), green. Missed (nothing left to do, at least one missed): "Missed", the sport under it, grey-blue. A rest day: "Rest" and "Rest day", in the colour of AMS Triathlon Training (needs the Mac at 0.28; before: teal).
- No fresh facts: "–" and "Open Triathlon", grey-blue. This is so when AMS Triathlon Training was not opened today on any device Deck Mate can see, or its note is more than 36 hours old, or it is from another day. The key never shows yesterday's session and is never red. "No Triathlon": AMS Triathlon Training is not on the Mac and no phone has told Deck Mate anything. "Update Deck Mate": the note is in a newer format than Deck Mate knows.
- Press for done, on the iPhone. When AMS Triathlon Training is on this iPhone and the session is today's, still to do and has a planned length, the key says "Run · press for done" under the length. A tap logs the session as done, exactly as planned, the same as the button "Done as planned" in AMS Triathlon Training. AMS Triathlon Training comes to the front on the session's page, and that is your confirmation. To come back, switch to Deck Mate yourself. A second tap is harmless.
- On the iPad, or whenever logging is not possible, a tap only opens the session in AMS Triathlon Training: on this device if AMS Triathlon Training is here, else on the Mac. Nothing is changed. The reason: only the iPhone can log sessions in AMS Triathlon Training. On "–" with "Open Triathlon", a tap opens the Today page of AMS Triathlon Training; when you come back to Deck Mate, the key shows the session.
- Explain (see "Explain") says the session's full name, for example "Easy run, 45 min, to do. A press logs it as done in Triathlon Training." On the iPad: "… A press opens it in Triathlon Training."
- Where the key gets its facts. AMS Triathlon Training keeps a small "today" note in this device's Keychain, in a group that both apps share (this device only, never in iCloud). It holds only the sport, the session's name, the planned length, whether it is done and this week's hours. Deck Mate reads it and never changes it. It reads it when it connects to the Mac, when it comes to the front and once a minute, and tells the Mac over the private line. The Mac draws the key from the newest note it has. So the Stream Deck also shows "Done" after you logged on the iPhone, as long as Deck Mate was open after it.
- The phone opens a link of AMS Triathlon Training only if it starts with "amsworkoutsync://", only within 3 seconds of a tap on this phone, and only if the link is in this phone's own note (or is the Today page).
- Old and new together: this app 0.33 needs the Mac app at 0.23 or later for this key. With an older Mac the key does not exist. A Deck Mate on the phone before 0.33 still shows the key with a Mac at 0.23, but a tap there always opens the session on the Mac.
- Not yet tried on a real iPhone, with the real Keychain group and the real AMS Triathlon Training.

#### The favourites row

- 5 keys that stay in place on every page and in every page group. They show as a row under the 15 keys. Since 0.21 they are round, in the row and everywhere else, so a round key always means a favourite and a rounded square is one of the 15 keys. They work as before: tap, or hold for the long press.
- New in 0.21, only with the device on its side and the navigation picture hidden: the row moves into a column of five round keys on the left, right next to the purple "Pages" tab, in the same order as the row (the first favourite at the top). The 15 keys then use three rows only and grow: on an iPad from about 179 to about 220 points, on an iPhone from about 68 to about 96 points. The favourites in the column are smaller than the 15 keys (about 128 points on an iPad, about 54 on an iPhone; five of them are as tall as three keys). Show the picture again and the favourites go back to the row under the keys. The move is animated, together with the picture.
- New in 0.29: every favourite has a thin gold ring round it, a little outside the key, so you see at once which keys are favourites. The ring shows wherever favourites show (the row, the column beside the keys, the column and row of the big-keys iPad screen), and on an empty favourite place too. The keys keep their size. Gold is only for favourites.
- You set them on the Mac, in Set up keys, in the row "Favourites" under the 15 keys. A favourite can be anything except a folder or Back, and it can have a long press too (and, since 0.32, a double press).
- A favourite that moves to another page or page group moves your own place when this device has its own keys, and otherwise the Mac's place.
- New in 0.28, only an iPad held on its side with "Several pages at once" on: the five round favourites stand in one column at the right of the pages, exactly as big as the keys (about 93 points on an iPad mini), each in a thin gold ring (since 0.29) that stands just outside the key, under the small word "Favourites" (gold since 0.29): three beside the upper pages, two beside the lower ones, and the purple "Pages" button in the sixth place. With only two pages showing they stand in a row under the pages instead.
- The row only shows when at least one favourite is set. In Settings, the switch "Favourites row" (on at first) turns it off.
- Needs the AMS Deck Mate app at 0.5 on the Mac.

#### The Mac at a glance and the music button

- Mac at a glance: one small pill at the bottom middle of the screen (since 0.28, on an iPad held on its side with "Several pages at once" on, at the left of the thin line under the keys, beside the green dot and the word "Mac"), with the name of the app in front on the Mac, for example "Safari". Since 0.15 the words and the pill are the same green as the settings gear (before, blue words on a light blue pill). It no longer shows the Mac's battery (0.13 had a second, green pill for it; it was removed in 0.14). With the iPhone held on its side (since 0.16), the pill sits at the top of the narrow column to the right of the keys, in line with the top keys, turned on its side so it reads from top to bottom. In 0.13 to 0.15 it sat in the left panel, above the buttons.
- Music button: a small green music note inside a thin green ring, with its word under it (since 0.27 the thin ring is back; it is never filled; 0.21 to 0.26: no ring at all). Held upright it is at the top right, beside the settings button. Since 0.13, with the iPad held on its side, it is at the bottom left, under the navigation picture. Since 0.16, with the iPhone held on its side, it is in the narrow column to the right of the keys, at the bottom, between the lock above and the gear below; in 0.13 to 0.15 it was at the bottom of the left panel. Since 0.27 the note sits inside a thin green ring: a 1-point line in the Settings green at half strength, never filled, the same by day and by night, and the same whether music plays or not (0.21 to 0.26: the note alone, with no ring; 0.19.1 to 0.20: a light green filled circle behind it). The ring is 30 points across on an iPad and 26 on an iPhone; the note inside is 18 and 16 points. While something is playing, the word under it says "Playing" instead of "Music". Tap it and a small plate opens with the song and artist playing on the Mac (Spotify and Apple Music), buttons for play or pause, next, quieter and louder, and the Mac's volume in percent. The plate has a solid background. Tap outside the plate to close it. One tap on quieter or louder moves the volume by 6 points.
- Until the next change of song or pause after the Mac app has started, the plate says "Nothing playing yet". The Mac hears about the song from the player only when something changes.
- Play or pause and next use the same one-time Accessibility permission on the Mac as music keys. Volume needs none. Play or pause is not yet tried.
- The Mac looks at its battery and volume every 5 seconds, but only while such a device is connected.
- Both have a switch in Settings ("Mac at a glance" and "Music button", on at first). Both need the AMS Deck Mate app at 0.5 on the Mac.

#### Dark while the Mac sleeps

- New in 0.9. When the Mac's screen goes to sleep, or the Mac sleeps, this iPhone or iPad goes black with a small moon drawing and the words "Mac asleep".
- While it is dark the screen is allowed to lock itself like normal. It no longer keeps itself awake.
- New in 0.18: after a tap that shows the keys, the screen stays awake until 2 minutes after your last touch; then the dark screen and the normal auto-lock come back. If the Mac sleeps and its line is then lost for 10 minutes (switched off), the screen stops saying "Mac asleep" and says it is looking for the Mac.
- When the Mac wakes, the screen brightens by itself. One tap on it shows the keys again.
- A switch "Dark while the Mac sleeps" in Settings, under Showing (on at first), turns it off. Then nothing changes: the keys stay and the screen stays awake as before.
- It needs the AMS Deck Mate app at 0.7 on the Mac. With an older Mac nothing changes.
- New in 0.11: when the Mac wakes from sleep, a short note "Mac is back" shows on the key screen. It uses the same switch as the "what ran" note, so hiding that note hides this one too. It works with a Mac at 0.7 or later.

#### Recent app and Ask AI keys

- Two new kinds of key, set up on the Mac (0.7), show and work here too. The Mac draws them.
- "Recent app" shows the icon and name of an app you used before the one in front on the Mac: 1st, 2nd or 3rd. The picture changes by itself as you switch apps on the Mac. Tap it and the Mac brings that app forward. Until enough apps have been used it shows a clock and "Recent".
- "Ask AI" opens Raycast AI Chat on the Mac with the text you last copied there already filled in. Not yet tried against the real Raycast.
- Since Mac 0.8, two more kinds of key show and work here too, drawn by the Mac.
- "Last copied text" (1st, 2nd or 3rd) shows the first words of a text you copied on the Mac, up to 18 letters. Those first words are visible on the key, so take care when others can see your screen. Tap it and the Mac pastes that text where its cursor is.
- "Recent file" (1st, 2nd or 3rd) shows the name of a file you opened lately on the Mac. Tap it and the Mac opens the file.
- Since Mac 0.9, "Last copied text" has a fourth choice, "A list to pick from". The key shows a clipboard drawing and "Copied texts". Tap it and a small list of your earlier copied texts opens on the Mac, at its mouse pointer. You choose there with the Mac's mouse, not on this screen.

#### Raycast keys

- A key that runs a Raycast command works from the iPhone like any other key. The command runs on the Mac.
- You set up keys on the Mac, in "Set up keys". The iPhone shows what you set up there.

#### Signs in this app

- Marks and colours in this app, each with one meaning. If you meet a mark that is not here, it is a bug.
- Coloured dot at the top (the link to the Mac), with the word "Mac" under it (since 0.28, on an iPad held on its side with "Several pages at once" on, in the thin line under the keys with the word beside it): green means connected to your Mac; amber means looking for the Mac or waiting for it to allow this iPhone or iPad; red means the Mac said no. Tap it for the words. New in 0.24: on an iPhone held on its side with the navigation picture hidden, it sits at the top of the narrow column beside the keys.
- Small lock ("Private"; since 0.28, in the thin line with its word beside it, in that layout): the line to the Mac is private, so nobody else on the Wi-Fi can read your keys or press them. Upright it sits beside the link dot; on its side it sits in the column beside the keys. Tap it for the words.
- Note in a thin green ring ("Music" under it) = Music; a tap opens what is playing on the Mac. Since 0.27 the ring is a thin line, never filled, the same by day and by night; it does not change when music plays, only the word under it says "Playing" instead of "Music". (0.21 to 0.26: the note alone, no ring.)
- Round gear ("Settings"): opens Settings. Everyone knows the gear; it now also has a tiny word under it.
- Small white dot in a key's top right corner: the key has a long-press action. Hold it for half a second.
- Small white "×2" in a key's top right corner (new in 0.32): the key has a double press. Tap it twice within a third of a second. It sits to the left of the place of the dot; a key can show both.
- Question mark in a thin pink ring with the word "Explain" (new in 0.32; pink means Explain only): the Explain button. Filled pink: Explain is on. A thin pink frame round every key: Explain is on, and a tap reads the key instead of pressing it.
- Green "Done" on a "Training today" key (new in 0.33, needs Mac 0.23): all of today's training sessions are done. Green is used as on the other keys, for good and all fine. The green of AMS Triathlon Training = a session to do or a rest day (needs the Mac at 0.28; before: teal). Grey-blue = nothing fresh to show ("–" and "Open Triathlon") or nothing left to do and one missed ("Missed"). Never red.
- "+1" behind the words on that key, "Run · to do +1" (new in 0.33): one more session waits today. "press for done" (new in 0.33, iPhone only): a tap logs the session as done in AMS Triathlon Training.
- Words on a fan key (changed in 0.32, needs Mac 0.20): "Cool · 8 min" on the key that is on means the minutes left; "Cool 10 min" on a key that is off means what a press gives. "Cool" alone means on with no end. The Mac draws these words.
- Small red corner on a key: that key is broken on the Mac. The note at the bottom says why.
- Red note with a warning drawing at the bottom: a key did not work. It always shows.
- Amber line with a warning drawing under the heading, such as "Battery 18 % – plug in": this iPhone or iPad is at 20 % or less and not charging.
- Small dots under the keys: one for each page. The filled one is the page you are on. None inside a folder or when there is one page, and none on an iPad held on its side with "Several pages at once" on (since 0.28).
- Two-part purple switch on top of the navigation picture (new in 0.31): "4 pages" and "1 page" on an iPad, "2 pages" and "1 page" on an iPhone. The part in full purple is what shows now; a tap on the other part switches. It is the same as the switch "Several pages at once" in Settings.
- Blue frame in the navigation picture: the page showing now (this is the navigation picture only; the pages shown side by side use bold names and a thicker frame since 0.36). Purple ribbon over a page group's pages: the page group you are in; grey-blue: the others.
- Thin purple tab at the left edge with the word "Pages" and a small grip mark (since 0.20): the navigation picture is hidden. Tap it, or pull it to the right, to show the picture again. Its purple is the same as the ribbon of the page group you are in. Since 0.21 it is exactly as tall as the keys, on the iPhone too. Since 0.22 the word is bigger and the tab wider; the picture also hides by itself after a quiet minute, and this tab brings it back. New in 0.23: when the picture has just hidden itself, the tab nudges twice to the right and back and its purple turns lighter for about a second and a half, to show where the picture went (a swipe by hand does not do this); the quiet time can be 30 seconds, 1 minute or 2 minutes. New in 0.24: hold the tab for about half a second and a small list of your page groups opens; tap one to jump to its first page without bringing the picture back (the group you are in says "(here)"). A light buzz tells you when the picture snaps away or comes back by your own swipe, pull or tap (it follows the switch "Tap buzz"). New in 0.25: on an iPhone held on its side the tab also shows the name of your page group under the word "Pages", small and in lighter white (cut short with "…" when long); an iPad's tab shows only "Pages". New in 0.26: swipe up or down on the tab for the next or previous page group (up = next); it follows the switch "Swipe up or down changes page group" and gives a soft buzz.
- Thin, short purple line at the left edge of the screen, halfway up (new in 0.30 on an iPad held on its side with "Several pages at once" on; since 0.31 also on an iPhone held on its side with 2 pages): it shows where to pull the navigation picture in from the left. Slide a finger from the edge to the right, or tap the line. Its purple is the same as the "Pages" tab, the ribbon of the page group you are in and the "Pages" button: purple means pages.
- Small purple words "Hold for groups" under the bottom of the "Pages" tab (since 0.25): a hint that holding the tab opens the list of your page groups. It shows for 8 seconds each time the tab appears, the first 3 times only, and stops for good once you have used the list. New in 0.26: by day it is the tab's purple, on a dark background a lighter purple.
- Round key in a gold ring: a favourite (round since 0.21, gold ring since 0.29; gold means nothing else in the app). One of the 5 favourites, in the row under the keys or, with the navigation picture hidden and the device on its side, in the column beside the "Pages" tab; since 0.28, on an iPad held on its side with "Several pages at once" on, in the column at the right of the pages. Tap it to run it; hold it for the long press. A rounded square key is one of the 15 keys.
- Square with a purple frame, not filled, with the purple word "Pages" and your page group's name under it (since 0.28; iPad held on its side, "Several pages at once" on): opens the navigation picture as a small plate over the keys; tap a page there to go to it. Hold it for the list of page groups. It is the same "Pages" as the purple tab at the left edge in other layouts. Since 0.30 the picture can also be pulled in from the far left edge in this layout (see the thin purple line). With favourites off it is a small purple-framed button in the thin line.
- Square with a purple frame, not filled, with the purple word "Hub", "→ Life" or "→ Now" (new in 0.35; iPad held on its side with "Several pages at once" on, under the Favourites, where the "Pages" button was, and only when the keys have a Hub): goes to a start screen. "Hub" on an app page goes to the first Hub (Now); "→ Life" or "→ Now" on a Hub goes to the other Hub. Hold it for the list of all page groups. Purple means pages in this app, and it still does.
- Small name above each page when "Several pages at once" is on: the name of that page. Since 0.36 each page has the colour of its place: purple (first), blue (second), green (third), red (fourth). These colours say which place a page has, not which page you are on, and red here is not trouble. The page you are on has a bold name and a frame a little thicker. Before 0.36 (since 0.31): the name in blue and bold was the page you are on and the other names were grey.
- Green pill at the bottom: the name of the app in front on the Mac.
- Black screen with a small moon and "Mac asleep": the Mac's screen is asleep. One tap shows the keys.
- Large dimmed clock with the date: the resting clock. One tap brings the keys back.
- Page on a pale plate with a thin frame in its own colour, name in the same colour (new in 0.36, standard "Frames"; shown when "Several pages at once" is on): the colour is the page's place, first purple, second blue, third green, fourth red. Bold name and a thicker frame: the page you are on. With the Settings choice "Plates" each page sits on a light plain plate; with "Heading lines" the name has a line under it and there is no plate.
- Small light-grey ring in a key's bottom-left corner (new in 0.36, needs the Mac at 0.27): the key asks first. Tap it once, then tap again within 3 seconds.
- Red key with the word "Sure?" and "Press again" under it (new in 0.36, needs the Mac at 0.27): the key is waiting for your second tap, for 3 seconds. Tap again and it does its job; do nothing and it goes back and nothing happens. Red here means "waiting for you", not trouble.
- An app key in the colour of its app (new in 0.36, needs the Mac at 0.27): green, dark lilac, graphite and so on, taken from the app's own icon. Before: all app keys were blue. Blue no longer means "app" on its own.
- A key in the colour of the app it opens, with a Live figure (new in 0.37, needs the Mac at 0.28; before: teal) = nothing special is going on: Garmin keys wear the blue of the AMS Garmin board app, weather Weather's blue, Training today the green of AMS Triathlon Training. Signal colours stay: green = good or done, amber = waits for you or low, red = bad, grey-blue = no fresh numbers.
- A link key in the colour of an app or of a website's icon, or raspberry (new in 0.37, needs the Mac at 0.28; before: all links were teal): raspberry means a link with no icon of its own yet. Teal no longer shows on any key.

#### Forget and ask again

- In the iPhone's Settings you see which Mac it uses. "Forget this Mac" makes the iPhone start fresh and ask the Mac again.
- On the Mac, the card "iPhone" in Settings lists the allowed iPhones. "Forget" takes the permission back. That iPhone then shows "Ask again".
- On the Mac, the checkbox "Let an iPhone use these keys" switches all of this on or off.

#### When it says "Looking for your Mac…"

- Check that the AMS Deck Mate app is open on your Mac, in the menu bar at the top.
- Check that Wi-Fi and Bluetooth are on, on the iPhone and on the Mac.
- Bring the iPhone close to the Mac.
- On the iPhone open Settings, Privacy & Security, Local Network, and make sure Deck Mate is switched on.
- On the Mac, in Deck Mate's Settings, the checkbox "Let an iPhone use these keys" must be on.
- After 20 seconds a card appears: turn on Personal Hotspot on the iPhone and pick the iPhone in the Mac's Wi-Fi menu. The button "Open Settings" takes you to the iPhone's Settings. The close (x) button hides the card.
- New in 0.17: a tap on a key while the app is looking for the Mac now says "Looking for your Mac". Before, the tap just vanished.

#### When the line goes quiet

- New in 0.17, with a Mac at 0.15. The app asks the Mac "are you there?" every 5 seconds, and the Mac answers.
- When nothing at all comes back for 12 seconds, the app stops saying Connected and looks for the Mac again. Before, after a change of Wi-Fi or when the Mac dropped off the Wi-Fi, it could say Connected for ever while taps went nowhere.
- A sleeping Mac is not given up on. The dark "Mac asleep" screen stays as it was.
- Only the keys that look different travel now. With a running timer, only that one key's picture arrives each second, instead of all fifteen. That saves battery and Wi-Fi.
- With an older Mac app, everything works as before.
