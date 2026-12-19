// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOMELESS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOMELESS~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #24843 /* ~I wonder if me home be in there?~ */
  IF ~~ THEN REPLY #24844 /* ~Huh? What do you mean?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #24845 /* ~Well now, this thing just went and appeared over me little home. I wonder if me home be inside? Maybe we should take a hammer and chisel and open it up and see.~ */
  IF ~~ THEN REPLY #24846 /* ~Has nobody tried that?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #24847 /* ~No, I don't think... oh, yes. I reckon someone did do just that a couple o' weeks ago. Zapped into a pile o' ashes quicker than ye could blink.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #24848 /* ~On second thought, mebbe I won't be hammerin' away at it anytime soon. Sure does miss me home, though.~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 4 // from:
  SAY #24849 /* ~Well, this is a puzzle, it is. Me home has t' be in there somewhere.~ */
  IF ~~ THEN EXIT
END
