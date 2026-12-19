// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MONKEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MONKEN~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7410 /* ~Are the flowers not beautiful this time of year? Perhaps a little late in the blooming, but still...~ [CERND53] */
  IF ~PartyGoldGT(0)
~ THEN REPLY #7411 /* ~What?! What are you getting at?! I know you are talking about me, so speak it plain!~ [EDWINW46] */ DO ~TakePartyGold(1000000)
SetGlobal("BribeEnforcer","GLOBAL",1)
Shout(2)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #7412 /* ~Perhaps your new form has made you more sensitive, though not in a way I call improvement. I meant nothing. It is my wont to talk of nature and her gifts.~ */ DO ~Shout(1)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #16356 /* ~Oy! Oy! That sounds like a bleedin' challenge, it does. I've no fear of ye, dolly <PRO_GIRLBOY>. How about it, then, aye? Ye want to fight?~ */ GOTO 3
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #7413 /* ~Mace +2~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9154 /* ~Truly... I am married. I have a beautiful wife and two daughters. They are the joy of my life.~ [KELDOR64] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #16357 /* ~Oh, "sir," is it? Ha ha! I was right, ye're a bleedin' coward! Admit it!~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END
