// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JAN25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JAN25A~

IF ~Global("JanSummoned","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #65345 /* ~Oh? Is it that time already?~ [JANJ2520] */
  IF ~~ THEN REPLY #65346 /* ~You don't seem very surprised, Jan.~ */ DO ~SetGlobal("JanSummoned","GLOBAL",2)~ GOTO 1
  IF ~~ THEN REPLY #65348 /* ~That's all you have to say? Did you know you were coming?~ */ DO ~SetGlobal("JanSummoned","GLOBAL",2)~ GOTO 1
  IF ~~ THEN REPLY #65347 /* ~It's time to join me, yes. But no idiocy from you, gnome.~ */ DO ~SetGlobal("JanSummoned","GLOBAL",2)~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #65349 /* ~Well, it's like my Uncle Spanky used to say... there's just no point in wetting your pants and screaming if you suddenly find yourself on another plane. Especially if you're dead. What kind of a start to the afterlife would that be? Better to just look like you know what you're doing and impress the hell out of everyone. Of course, Uncle Spanky didn't often follow his own advice. He was once laughed off of Mount Celestial by a pair of mischievous planetars, I hear. (Bastards!)~ */
  IF ~~ THEN REPLY #65350 /* ~Good to see you too, Jan. I need your help.~ */ GOTO 3
  IF ~~ THEN REPLY #65351 /* ~All right, all right, enough. I need your help, Jan.~ */ GOTO 3
  IF ~~ THEN REPLY #65352 /* ~Not more of your horrid stories. Listen, gnome, get in the party and keep your mouth shut for once.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.2
  SAY #65353 /* ~Oh, is this how it's going to be? Insult the poor gnome and then tell him to get in the party? Hmph. Like I haven't anything better to do. Well, okay, so maybe I haven't. Turnip market's gone all to heck... might as well hook up with you again.~ */
  IF ~~ THEN REPLY #65354 /* ~Fine. Let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65355 /* ~Wait here for a while, then. I'll deal with you later.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1
  SAY #65356 /* ~Time for a little adventure, is it? I figured as much. I saw some ogres down in Amn capture a poor Bhaalspawn... a kobold, that one. My, but that Bhaal got around, didn't he? Anyway, they were stewing him in a big iron pot, and I thought to myself, "Jan, my boy, that's adventure you're smelling."~ */
  IF ~~ THEN REPLY #65358 /* ~That's horrible!~ */ GOTO 5
  IF ~~ THEN REPLY #65357 /* ~Okay, let's go then.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65359 /* ~Just wait here for a while, then. I'll deal with you later.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.2 6.1
  SAY #65360 /* ~Always willing to wait around in a good pocket plane. Plenty of places to explore, lots of loose pocket change. See you later. Send for turnips if you have the time.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([2262.1309])
Face(14)~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #65361 /* ~Not as horrible as the stew. Very bland. No salt.~ */
  IF ~~ THEN REPLY #65362 /* ~That reminds me of that turnip beer-cake you foisted on me at Ma Jansen's place.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #65363 /* ~Well, that happens to be Aunt Petunia's special recipe, my dear <PRO_MANWOMAN>, and I'll thank you not to disparage it. I bet she could make something a mite tastier out of a Bhaalspawn kobold too, given the chance. Now are we going or what?~ */
  IF ~~ THEN REPLY #65364 /* ~Certainly. Let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65365 /* ~Not just yet. Wait here awhile.~ */ GOTO 4
END

IF ~Global("JanSummoned","GLOBAL",2)~ THEN BEGIN 7 // from:
  SAY #65366 /* ~Well, I've found six coppers, an old chicken leg, and a full deck of cards so far. Quite the messy pocket plane you have here. Is it time to travel, or are you in for a wicked game of canasta?~ [JANJ2522] */
  IF ~~ THEN REPLY #65367 /* ~It's time to travel. Let's go.~ */ DO ~JoinParty()~ EXIT
  IF ~~ THEN REPLY #65368 /* ~Actually, just wait here a while longer.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #65369 /* ~Solitaire it is. See you later.~ */
  IF ~~ THEN EXIT
END
