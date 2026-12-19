// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SERVAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SERVAN~

IF ~~ THEN BEGIN 0 // from:
  SAY #7480 /* ~Power Word, Sleep~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #7481 /* ~Power Word, Sleep
(Conjuration/Summoning)

Level: 2
Range: 90 ft.
Duration: 5 rounds
Casting Time: 1
Area of Effect: 1 creature
Saving Throw: None

When a wizard calls upon a Power Word, Sleep spell, <PRO_HESHE> causes a comatose slumber to come upon 1 creature (other than undead and certain other creatures specifically excluded from the spell's effects). The creature targeted must have less than 20 Hit Points and gets no Saving Throw. Magically sleeping opponents can be attacked with substantial bonuses. The Sleep effect will last for 5 rounds. This spell has no effect on creatures with more than 20 Hit Points.~ */
  IF ~~ THEN REPLY #7485 /* ~Edwin, you've a manner that makes each of us feel beautiful and appreciated.~ [YOSHIM57] */ GOTO 2
  IF ~~ THEN REPLY #7486 /* ~That's only love, warmth, and candor for you and your red-robed ilk, Edwin.~ */ GOTO 3
  IF ~~ THEN REPLY #7487 /* ~Well, all pilgrimages must start somewhere, no? I look forward to the ruin... will be a delightful change from your company, Red Wizard.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #7482 /* ~Yoshimo, every man has his follies and mistakes. In your case, those are the most interesting and trustworthy attributes you possess. (You are shiftier than me, and I don't trust myself.)~ [EDWIN54] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #7483 /* ~Somewhere in you, something terrible gathers and grows. (Can I spot kindred, or can I spot kindred?)~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #7484 /* ~As you make your pilgrimage, Yoshimo, there will be ruin and cruel intention. Of this I am certain.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #7488 /* ~Familiars cannot enter areas without party members.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9088 /* ~My... my mother used to tell me such stories about the terrible things that come out in the night. But... oh, you must think me foolish...~ [AERIE20] */
  IF ~~ THEN EXIT
END
