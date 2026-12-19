// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RUMAR01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RUMAR01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #38517 /* ~What?! Blast! And here I thought scaring those poor fools with Umar's name would prevent them from sticking their noses here until I was done setting up my demesne.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #38518 /* ~Obviously, I was wrong. But I will not allow intruders here, fool! I claim this place! It's mine! Mine!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END
