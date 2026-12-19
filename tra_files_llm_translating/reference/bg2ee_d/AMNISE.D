// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMNISE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMNISE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7281 /* ~I will not suffer your taunts, woman! You know well I despise this form!~ [EDWINW44] */
  IF ~PartyGoldGT(99)
~ THEN REPLY #7400 /* ~There is harmony in nature, and all things are balanced in the end. Perhaps, Edwin, you are now as you should be.~ [JAHEIR52] */ GOTO 1
  IF ~PartyGoldGT(199)
~ THEN REPLY #7401 /* ~And you would suggest this based upon what?! As a CONSTANTLY pontificating servant of nature, you must know my transformation was unnatural!~ [EDWINW45] */ GOTO 2
  IF ~~ THEN REPLY #7402 /* ~Perhaps, though you never did strike me as particularly manly. Perhaps nature has just been slow in this regard. ~ */ DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7280 /* ~What is the matter, Edwin? You look as though you chafe within your very skin. Oh, wait. That is because you ARE chafing within your very skin. Hm! How thoughtless of me to remind you.~ [JAHEIR51] */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7399 /* ~That I do, pretty, pretty Edwin. That I do.~ */
  IF ~~ THEN DO ~TakePartyGold(200)
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #7403 /* ~I see. So, by your logic, you shall be suddenly changing into a large male wildebeest any day now? Or have I misunderstood?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8911 /* ~Ah, I am not fooling anyone. The leftovers of hardships that I should not be dwelling on. You speak a lot of sense when you wish to, <CHARNAME>. I thank you.~ */
  IF ~~ THEN EXIT
END
