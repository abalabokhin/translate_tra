// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BEELOO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BEELOO~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1879 /* ~Hey, turnip boy!~ */
  IF ~~ THEN EXTERN ~JANJ~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1880 /* ~Who else, dear cousin? I see that you've gathered some formidable friends since I've last seen you.~ */
  IF ~~ THEN EXTERN ~JANJ~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #1882 /* ~Back in the circus. Judge didn't think elephants had the right to choose in a custody battle. Poor Jeffery. Nailed me with a theft charge, too. Just got out of prison. ~ */
  IF ~~ THEN EXTERN ~JANJ~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1883 /* ~No. They should hire a better locksmith. Listen, Jan, you haven't come by the house for a long time. We've been looking for you.~ */
  IF ~~ THEN EXTERN ~JANJ~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1884 /* ~It's Lissa. She's staying with us now.~ */
  IF ~~ THEN EXTERN ~JANJ~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #1885 /* ~You should talk to her yourself. I promised to give you the message, but I have to go. Been dodging bounty hunters for days. Farewell, cousin. See you soon.~ */
  IF ~~ THEN DO ~SetGlobal("JanLissaPlot","GLOBAL",2)
EscapeArea()
~ EXTERN ~JANJ~ 5
END
