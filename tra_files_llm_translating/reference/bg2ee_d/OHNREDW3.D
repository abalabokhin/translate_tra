// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNREDW3.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNREDW3~

IF ~  NumberOfTimesTalkedTo(0)
Global("ohn_gladiator_fight","oh6300",0)
~ THEN BEGIN 0 // from:
  SAY #93223 /* ~Now this is a fight, don't you think?~ */
  IF ~~ THEN EXTERN ~OHNREDW4~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #93225 /* ~Desperation. Lanneth pays them next to nothing. I told him I'd give him a big sack of gold if he beat the minotaur. Watch that beast go!~ */
  IF ~~ THEN DO ~SetGlobal("ohn_gladiator_fight","oh6300",1)
Face(E)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
Global("ohn_gladiator_fight","oh6300",5)
~ THEN BEGIN 2 // from:
  SAY #93275 /* ~...And then Ghallus brought his axe down, and it was over.~ */
  IF ~~ THEN DO ~SetGlobal("ohn_gladiator_fight","oh6300",6)
~ EXTERN ~OHNREDW4~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #93278 /* ~Is that insolence I detect in your voice?~ */
  IF ~~ THEN EXTERN ~OHNTHKNI~ 1
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 4 // from:
  SAY #93282 /* ~Back to your cups, sellsword.~ */
  IF ~~ THEN EXIT
END
