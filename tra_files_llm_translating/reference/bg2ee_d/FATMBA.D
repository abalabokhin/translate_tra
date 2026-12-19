// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FATMBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FATMBA~

IF ~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #13983 /* ~I wish me wife would up an' get back from Trademeet. The hussy i' such a kobold, she never lets me spend so much as a copper without her permission. How's a workin' man supposed to live, aye?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 1 // from:
  SAY #13984 /* ~I heard one o' th' Morninglord's priests was speakin' against Lehtinan's slatterns an' disappeared a few days later!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(4,2)
~ THEN BEGIN 2 // from:
  SAY #13985 /* ~My cousin is a wizard, poor chap. He moved to Baldur's Gate so the cowled ones wouldn't bother him.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(4,3)
~ THEN BEGIN 3 // from:
  SAY #13986 /* ~My wife and I could not even attend our church yesterday morn. It seems Brother Keelan has just up and vanished. How very strange that he would leave without telling anyone.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(4,4)
~ THEN BEGIN 4 // from:
  SAY #13988 /* ~I've done complained an' complained about th' crime in this city gettin' out o' hand, but nobody listens to bloody ol' me, does they?~ */
  IF ~~ THEN DO ~~ EXIT
END
