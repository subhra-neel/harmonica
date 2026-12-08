# Harmonica Coach

A practice app for 10-hole diatonic and 12-hole chromatic harmonicas. It runs entirely in the browser: nothing is uploaded, and microphone audio stays on the device.

## What it does
- **Learn**: 33 lessons in five levels (Beginner to Master) covering single notes, melodies, chords, progressions, bends and slide technique, with tips for each lesson.
- **Play & wait**: the app shows each note or chord and waits until you play it, with hints.
- **Focus mode** (⛶): full screen practice that shows only the bar being played (plus 1–3 bars ahead), large, and moves along by itself in Play, Play & wait and Perform. Bar ◀ ▶, arrow keys or a swipe flip bars by hand; the screen stays on.
- **Perform**: play along into the microphone after a one-bar count-in. You get a score, stars, pitch, timing and steadiness meters, specific tips, a note-by-note list, and a replay of your attempt.
- **Songs**: turn MIDI files (songs, keyboard, drums) or solo harmonica recordings into tabs. Fix detected notes, loop sections, slow down, and save songs.
- **Free play**: shows which hole, note or chord you are playing and how in tune you are.
- **Import**: MIDI and MusicXML (.mxl/.musicxml, e.g. from MuseScore, with lyrics and chord symbols); chord sheets and text guitar tabs pasted from sites like Ultimate Guitar, or opened as text PDFs; or type your own chord bars.
- Songs stay in the key of the original recording (melodies only move by octaves), with optional backing from the song's other tracks and chord names over the melody.
- Tab style as numbers (4 / -4) or arrows (↑4 / ↓4), any harmonica key, time signatures, speed trainer, print and download.

## Put it online with GitHub Pages
1. Create a public repository on GitHub.
2. Upload these files to the root of the repository: index.html, manifest.webmanifest, sw.js, version.json, icon-192.png, icon-512.png, README.md.
3. Settings > Pages > Deploy from a branch > main, / (root) > Save.
4. After a minute it is live at https://YOUR-USERNAME.github.io/REPOSITORY-NAME/

## Install on a tablet or phone
- Android (Chrome): open the link, menu (three dots) > Install app.
- iPad / iPhone (Safari): open the link, Share > Add to Home Screen.

## Releasing an update
Edit files in `_personal/` only. Change the version number in `_personal/index.html` (APP_VERSION), `_personal/sw.js` (VERSION) and `_personal/version.json`, then push. The public store copy in the root is rebuilt automatically.

### New in 3.5
- Chord sheets copied from a PDF whose line breaks got lost (chords running into the lyrics) are put back together automatically.
- **Match the key to a recording** (Song settings): pick the song's mp3 and the app moves the tabs to the recording's key. Chord sheets are often written in an easier key or for a guitar capo.
- A chord sheet has no melody. To get the tune, hum, whistle or sing it into a voice recorder and open it with **🎙 Recording of one tune**.

### New in 3.6
- **Full songs (singer with band)**: the recording import now follows the main tune through the whole song (up to 8 minutes) instead of picking out a few clean notes, and finds the song's tempo and beat. Intro and solo parts give the lead instrument's line. A picker lets you say whether the recording is solo or a full song (or let the app decide).
- Solo harmonica, humming or singing still gives the most exact notes.

### New in 3.7
- **Help → Fixing a wrong note**: an animated walk-through of the piano roll (select a note, ♭/♯, Earlier/Later, Delete, Undo, Play from here).
- **Long silences** (under the bars): Keep / Shorten to 1 bar / Remove. Bars where the tune rests are taken out for Play, Play & wait and Perform. When the song's backing band plays along, the original timing is kept so you stay in time with it.

### New in 3.8
- **Song mp3: the whole tune or just the singing.** In Songs, under the recording button, pick *From a full song, take: The whole tune / Just the singing*. Just the singing keeps the parts that move like a voice (vibrato, slides, notes between the keys) and leaves out keyboards, guitars and other steady instruments. If little singing is found (instruments louder than the voice), the app says so.
- Tip: combine *Just the singing* with *Long silences: Shorten* for a compact practice version.

### New in 3.9
- Indian sargam note names (Settings → My harmonica → Note names, or the quick "Names" switch under the tabs): Western, Sargam, or Both.
- Capital = shuddha (Sa Re Ga Ma Pa Dha Ni), small = komal (re ga dha ni), ` on Ma = tivra. Dot below = mandra saptak, dot above = taar, two dots = one octave further.
- Full (Sa Re Ga) or short (S R G) labels. Sa follows the harmonica key by default (C harp: Sa = C), or can be set to any note.
- Works across tab cards, the harmonica chart, piano roll, tab sheet, chord names, Play & wait hints, coaching feedback and Free play.

### New in 3.10 / 3.11
- Type chords in sargam in **Build your own chord bars** and **Paste a chord sheet**: `Sa | Re | Dham Ma | Pa7`. Sa = your harmonica key (or the Sa set in Settings).
- Capital = shuddha, small = komal (`re ga dha ni`), `Ma`` = tivra (`M`a`, `Ma'` and `Ma#` also work). Suffix straight after the name (`Gam`, `Pa7`, `Remaj7`); `Dha m` with a space also works in chord bars. Slash bass: `Sa/Ga`.
- Rule: **one letter = Western chord** (`C`, `G`, `g`, `am` all work), **full name = sargam** (`Sa`, `Ga`, `ga`, `Dha`, `dha`, `Ma`). Short sargam letters (S, R, M, d, m) are not used. You can mix both.
- The chord buttons above the box show and insert chords in your chosen note names.

### New in 3.12
- **10-hole chromatic** added as a harmonica type (Settings → Type, the player, and the welcome screen). Solo tuning, the same layout as the first 10 holes of a 12-hole: C4 to F6, F♯6 with the slide button.
- Notes above the 10-hole range move down an octave automatically. All chromatic lessons fit on 10 holes. Drum rhythm tabs move the hole-11 tom to hole 10.
- The app now remembers which harmonica you chose.

### New in 3.13
- Each harmonica type remembers its own key. Example: Special 20 in B, Easttop T10-40 in C and EAP-12 in C. Switch type and the key follows. Chromatics start in C.

### New in 3.14: riyaz tools
- **Raag & alankar practice** (Learn): 14 raags (Bilawal, Yaman, Bhupali, Hamsadhwani, Durga, Khamaj, Desh, Kafi, Bhimpalasi, Bhairav, Bhairavi, Asavari, Todi, Malkauns) with Carnatic names. Patterns: aaroh–avroh, pairs, groups of 3 and 4, leaps of a third, turns. Range: madhya, from mandra Pa, or two octaves. Shows every swara as a tab on your harmonica (amber = bend, red = not available), lets you choose which hole Sa sits on, and opens the practice in the player.
- **Tanpura drone** (Free play): tuned to your harmonica's Sa, first string Pa / Ma / Ni / Sa, three pitches, three pluck speeds, volume. Keeps playing in other screens with a small Stop button.
- **Long-note timer** (Free play): while listening, times how long you hold a note within 20 cents, with your record.
- **Bend trainer** (Free play, diatonic): every bend on your harp, a reference tone, a meter from the unbent note to the target, a green zone to hold, clean-bend count and longest hold per bend.

### New in 4.0: a Yousician-style redesign
- **Home is a lesson path**: levels with lesson circles, 0–3 stars on each, the next lesson glowing with START. At the top: day streak, today's practice minutes against your daily goal, and total stars. Tap a lesson for its card: Learn the notes, Play for stars, or Listen first.
- **New play screen** for lessons, raags and songs: notes slide toward a play line (blue = blow, orange = draw, pink = bend, purple = chord), turn green or red as you play, and the harmonica strip lights the hole with "Breathe in/out · hole 4". Three modes: 👂 Listen, 🐢 Learn (waits for each note) and 🎤 Play (in time, scored). Count-in, "Perfect!/Great" feedback with streaks, live stars, and a results card with stars, notes hit, pitch, timing and steadiness. Speed, tanpura and options (loop, metronome, section, tab sheet, save) sit under the play button.
- **Four tabs**: Home, Songs (My songs first, then tiles to add a song), Practice (tiles for Raag & alankar, Tanpura riyaz, Bend trainer, Free play) and Me (progress, daily goal, harmonica and settings).
- The full tab sheet and editor are still there: ⋯ → Tab sheet & editor on the play screen.

### New in 4.1: more drills and lessons
- 35 new lessons on the path (39 diatonic, 29 chromatic), each tagged Drill, Song, Chords or Skill.
- Drills: long notes for tone, moving between holes, quarter/eighth-note rhythm, tonguing, scale in thirds, train-rhythm chord chugging, chord/single-note switching, low holes, the full low octave with bends, half-step bends in rhythm, bend wobble (vibrato), thirds at speed, the high octave (holes 7–10), arpeggios, and on chromatic: slide half steps, D major, the upper chromatic scale.
- Sargam alankars in the path: Sa Re Ga / Re Ga Ma … (3/4) and Sa Re Ga Ma / Re Ga Ma Pa …
- New songs (public domain): Hot Cross Buns, Jingle Bells, When the Saints Go Marching In, Amazing Grace, and Ode to Joy in D on chromatic.
- New tips for tone, rhythm, tonguing, alankars, vibrato, low and high holes and arpeggios. Chromatic lessons stay within holes 1–10 so they fit the 10-hole too.
