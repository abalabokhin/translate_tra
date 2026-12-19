// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AEWERE5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AEWERE5~

IF ~~ THEN BEGIN 0 // from:
  SAY #41019 /* ~Indeed. I readily agree.~ */
  IF ~~ THEN EXTERN ~AEWERE6~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41021 /* ~Oh, just because you are bitter about being too weak to lead, you question everyone that follows as they should.~ */
  IF ~~ THEN EXTERN ~AEWERE4~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41032 /* ~Oh, you cannot. The only thing in their tails is what they sat in yesterday. Filthy things.~ */
  IF ~~ THEN EXTERN ~AEWERE6~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41034 /* ~That's it, I'm going to kill him.~ */
  IF ~~ THEN EXTERN ~AEWERE4~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41044 /* ~Finally.~ */
  IF ~~ THEN EXTERN ~AEWERE6~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41046 /* ~You really tick me off, you know?~ */
  IF ~~ THEN EXTERN ~AEWERE6~ 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41048 /* ~Oooh, now I've really got to kill something.~ */
  IF ~~ THEN DO ~ActionOverride("aewere1",ForceSpell(Myself,WEREWOLF_CHANGE))
ActionOverride("aewere2",ForceSpell(Myself,WEREWOLF_CHANGE))
ActionOverride("aewere3",ForceSpell(Myself,WEREWOLF_CHANGE))
ActionOverride("aewere4",ForceSpell(Myself,WEREWOLF_CHANGE))
ActionOverride("aewere6",ForceSpell(Myself,WEREWOLF_CHANGE))
ReallyForceSpell(Myself,WEREWOLF_CHANGE)~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #41052 /* ~He refuses to hunt? That's not his decision; he should follow the will of the pack.~ */
  IF ~~ THEN EXTERN ~AEWERE6~ 4
END
