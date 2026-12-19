// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDRIKKO.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDRIKKO~

IF ~~ THEN BEGIN 0 // from:
  SAY #89975 /* ~The fruit imparts a holy vigor to those who are worthy.~ */
  IF ~~ THEN REPLY #90047 /* ~A vigor, you say? That is intriguing.~ */ EXTERN ~OHDZARA~ 12
  IF ~  !PartyHasItem("ohdsigil")
~ THEN REPLY #90050 /* ~I fear I'm not worthy. More to the point, I fear what the apples might do if eaten by someone who's not worthy.~ */ EXTERN ~OHDZARA~ 10
  IF ~  PartyHasItem("ohdsigil")
~ THEN REPLY #90050 /* ~I fear I'm not worthy. More to the point, I fear what the apples might do if eaten by someone who's not worthy.~ */ GOTO 1
  IF ~~ THEN REPLY #90053 /* ~I've enough vigor as it is. Some would say I've too much.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #89979 /* ~Of course you are worthy. Your sigil marks you as a champion of Tyr.~ */
  IF ~~ THEN REPLY #90115 /* ~Even so, I believe I shall pass.~ */ GOTO 2
  IF ~~ THEN REPLY #90116 /* ~I believe I've more than enough vigor to do me right now. Perhaps I'll come have a bite later.~ */ EXTERN ~OHDZARA~ 11
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #90117 /* ~You're very observant. Go observe something else.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #90117 /* ~You're very observant. Go observe something else.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #90118 /* ~As you wish.~ */
  IF ~~ THEN EXTERN ~OHDZARA~ 11
END

IF ~~ THEN BEGIN 3 // from: 0.3 1.3 4.2
  SAY #90121 /* ~Forgive me, <PRO_SIRMAAM>. I meant no offense.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #90122 /* ~I'm not sure I like your tone.~ */
  IF ~~ THEN REPLY #90126 /* ~I didn't mean to offend. Forgive me.~ */ EXTERN ~OHDZARA~ 13
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #90127 /* ~Then I suggest you seek conversation with someone your ears find more pleasing.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #90127 /* ~Then I suggest you seek conversation with someone your ears find more pleasing.~ */ GOTO 3
  IF ~~ THEN REPLY #90128 /* ~I'm damn sure you're not going to like what happens next.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1 4.3
  SAY #90123 /* ~I don't want to fight you, <PRO_RACE>. But if I must, you'll find me ready.~ */
  IF ~~ THEN DO ~ActionOverride("OHDZARA",Enemy())
Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORN25J~ 182
END

IF ~~ THEN BEGIN 6 // from:
  SAY #89975 /* ~The fruit imparts a holy vigor to those who are worthy.~ */
  IF ~~ THEN REPLY #90047 /* ~A vigor, you say? That is intriguing.~ */ EXTERN ~DORN25J~ 187
  IF ~  !PartyHasItem("ohdsigil")
~ THEN REPLY #90050 /* ~I fear I'm not worthy. More to the point, I fear what the apples might do if eaten by someone who's not worthy.~ */ EXTERN ~OHDZARA~ 17
  IF ~  PartyHasItem("ohdsigil")
~ THEN REPLY #90050 /* ~I fear I'm not worthy. More to the point, I fear what the apples might do if eaten by someone who's not worthy.~ */ GOTO 7
  IF ~~ THEN REPLY #90053 /* ~I've enough vigor as it is. Some would say I've too much.~ */ EXTERN ~DORN25J~ 187
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #89979 /* ~Of course you are worthy. Your sigil marks you as a champion of Tyr.~ */
  IF ~~ THEN EXTERN ~OHDZARA~ 18
END
