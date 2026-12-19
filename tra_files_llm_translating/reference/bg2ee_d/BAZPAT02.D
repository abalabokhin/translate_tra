// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BAZPAT02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BAZPAT02~

IF ~~ THEN BEGIN 0 // from:
  SAY #72400 /* ~Yeah.~ */
  IF ~~ THEN EXTERN ~BAZPAT03~ 0
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #72408 /* ~I am Nanoc the Barbarian! I was raised in the harsh lands of the North and am immune to your pathetic civilized ways. With steel in hand, I walk amongst unknown dangers! Always, I am victori...~ */
  IF ~~ THEN REPLY #72410 /* ~Sure you are, Nanoc. This conversation is over.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #72411 /* ~What did I say?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #72420 /* ~Worry not, elf. Nanoc will protect you!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut244a")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #72432 /* ~(But Tim is terrible. Remember the kobold king? He cast one spell, then hid behind a rock while we had to slay everyone!)~ */
  IF ~~ THEN EXTERN ~BAZPAT03~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #72434 /* ~(I can shrug off a blow that would fell a normal man! Unfettered by your civilized ways, I...)~ */
  IF ~~ THEN EXTERN ~BAZPAT01~ 12
END

IF ~~ THEN BEGIN 6 // from:
  SAY #72443 /* ~I bid you a "farewell" suitably unfettered by civilization.~ */
  IF ~~ THEN DO ~ClearAllActions()
ActionOverride("bazpat01",EscapeArea())
ActionOverride("bazpat03",EscapeArea())
EscapeArea()
~ EXIT
END
