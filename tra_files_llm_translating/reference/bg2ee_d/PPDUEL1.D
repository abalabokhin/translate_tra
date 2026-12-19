// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDUEL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDUEL1~

IF ~!Dead("ppduel2")
NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #46066 /* ~You'll pay, you will. I'll see to it!~ */
  IF ~~ THEN DO ~SetGlobal("firstspoke","LOCALS",1)~ EXTERN ~PPDUEL2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46068 /* ~I've never been so insulted in all my born days. You, sir, are a rotter!~ */
  IF ~~ THEN EXTERN ~PPDUEL2~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46072 /* ~Quite all right from my standpoint. His commentary on my lineage demands blood.~ */
  IF ~~ THEN EXTERN ~PPDUEL2~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #46075 /* ~I'll do you for that, right straight I will.~ */
  IF ~~ THEN EXTERN ~PPDUELC~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #46078 /* ~He means he'll make sure I don't get in trouble for killing your sorry posterior.~ */
  IF ~~ THEN EXTERN ~PPDUEL2~ 4
END

IF ~Dead("ppduel2")~ THEN BEGIN 5 // from:
  SAY #46106 /* ~Culture will defeat you loutish brutes each and every time. ~ */
  IF ~~ THEN DO ~ActionOverride("ppduelc",EscapeArea())
EscapeArea()~ EXTERN ~PPDUELC~ 2
END
