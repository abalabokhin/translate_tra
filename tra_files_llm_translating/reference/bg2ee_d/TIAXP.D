// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TIAXP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TIAXP~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #15899 /* ~I was wrong in insulting you, Arnolinus. Please accept my most humble apology.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #15900 /* ~Come, come. Don't hold a grudge with me; I meant nothing. I really would like to see your stock of armor.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #15901 /* ~Fine, you dwarven lout. I've no need to deal with you either.~ */
  IF ~~ THEN REPLY #15902 /* ~Bah! Again! Ye being adding insult to insult! Arnolinus is being outraged!~ */ DO ~~ GOTO 4
  IF ~~ THEN REPLY #15903 /* ~Tavern Drunk~ */ DO ~~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #15904 /* ~All right, I'm leaving.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #15905 /* ~Begone! Begone is saying Arnolinus!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16654 /* ~I will show you to your room, my lady. Please follow me.~ */
  IF ~~ THEN DO ~~ EXIT
END
