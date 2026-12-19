// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GERETH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GERETH~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #25018 /* ~Eh? Perhaps your eyes are better than mine. Do you see any salamander dust here?~ */
  IF ~~ THEN REPLY #25019 /* ~Er... no, I don't.~ */ GOTO 1
  IF ~~ THEN REPLY #25020 /* ~What do you need salamander dust for?~ */ GOTO 2
  IF ~~ THEN REPLY #25022 /* ~Why not just ask the storekeeper?~ */ GOTO 3
  IF ~~ THEN REPLY #25023 /* ~Excuse me, I have to go.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0 3.1 5.0
  SAY #25026 /* ~Titmice and tarnations! I was sure I saw some here the last time! Did somebody sneeze when I wasn't looking? *grumble*...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.2
  SAY #25029 /* ~Hmmm... you're not a Cowled Wizard, are you? Hmmm... mmm... it's for soup. Yes, that's it. Salamander soup. For my, er, children... and things. *grumble* Do you see it or not?~ */
  IF ~~ THEN REPLY #25036 /* ~No, I don't see any here.~ */ GOTO 1
  IF ~~ THEN REPLY #25037 /* ~Why not just ask the storekeeper if he has any?~ */ GOTO 3
  IF ~~ THEN REPLY #25038 /* ~Sorry, I have to go.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.1
  SAY #25030 /* ~Ribald? We are not on speaking terms. He tried to charge me three coppers for a bottle of pitch and a clutch of mice tails. Out-RAGEOUS! I won't speak to him until he apologizes.~ */
  IF ~~ THEN REPLY #25031 /* ~How do you buy anything here, then?~ */ GOTO 5
  IF ~~ THEN REPLY #25032 /* ~Well, I don't see any salamander dust here, sorry.~ */ GOTO 1
  IF ~~ THEN REPLY #25033 /* ~Oh... what do you need salamander dust for?~ */ GOTO 2
  IF ~~ THEN REPLY #25034 /* ~Sorry... I have to go.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 2.2 3.3 5.2
  SAY #25035 /* ~Flowerpots and fornication! An old man asks for some help from a younger, and what does he get? Attitude! *grumble*...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #25039 /* ~Very quietly. *grumble* Now, look! Is it too much for an old man to ask? Do you see any bloody salamander dust or not? Hmph!~ */
  IF ~~ THEN REPLY #25040 /* ~Er... no, I don't see anything here.~ */ GOTO 1
  IF ~~ THEN REPLY #25041 /* ~Why... hmmm... yes. Yes, I do. Waaaaay over at the other side of the store there.~ */ GOTO 6
  IF ~~ THEN REPLY #25042 /* ~I don't have time for this. So long.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #25043 /* ~Ooo! Really?~ */
  IF ~~ THEN DO ~MoveToPoint([577.370])~ EXIT
END

IF ~True()
~ THEN BEGIN 7 // from:
  SAY #30081 /* ~Mmmm. Hmmm. Eh? Away with you, vagrant! Can you not see that I am trying to decide on a purchase of utmost magnitude?!~ */
  IF ~~ THEN EXIT
END
