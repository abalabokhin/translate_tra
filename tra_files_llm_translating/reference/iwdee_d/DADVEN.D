// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DADVEN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADVEN~

IF ~  GlobalGT("SPRITE_IS_DEADYUAN_CULTIST","GLOBAL",14)
~ THEN BEGIN 0 // from:
  SAY #18918 /* ~Well met. Thanks for saving me. I thought we were done for. Is there anything I can do to repay you?~ */
  IF ~~ THEN REPLY #18920 /* ~Could you watch over us while we sleep? It's a long hike up to the mountainside.~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
  IF ~~ THEN REPLY #18921 /* ~How did you wind up here?~ */ GOTO 1
  IF ~~ THEN REPLY #18922 /* ~Not right now. Thanks.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #18919 /* ~We were traveling in the back of a caravan when we were set upon by a group of people in white robes. We could hear hissing and screaming coming from all around. We bloodied ourselves and played dead before they came for us. This is where we wound up.~ */
  IF ~~ THEN REPLY #18924 /* ~Interesting. Can you watch over us while we sleep?~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
  IF ~~ THEN REPLY #18925 /* ~Hmm. Farewell.~ */ EXIT
END

IF ~  GlobalLT("SPRITE_IS_DEADYUAN_CULTIST","GLOBAL",15)
~ THEN BEGIN 2 // from:
  SAY #26430 /* ~I can't talk right now. There are more snake creatures hiding somewhere nearby. Please, help us defeat them.~ */
  IF ~~ THEN EXIT
END
