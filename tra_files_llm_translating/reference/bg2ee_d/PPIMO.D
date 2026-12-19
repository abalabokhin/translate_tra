// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPIMO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPIMO~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #44837 /* ~I... I can see you there... Wait... and we can win...~ [PPDRIM01] */
  IF ~~ THEN REPLY #44838 /* ~Imoen? Are you all right?~ */ GOTO 1
  IF ~~ THEN REPLY #44839 /* ~How do we get out of here, Imoen?~ */ GOTO 1
  IF ~~ THEN REPLY #44840 /* ~What are you doing here? Last I saw, you were incapacitated.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #44841 /* ~Shhh... Before the shadows return to me, I have seen what is to come... One alone cannot fight...~ [PPDRIM02] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #44842 /* ~Together we must battle your instinct... Alone, you would fall whether you win or lose... but here, in my sight... we can defeat it.~ [PPDRIM03] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #44843 /* ~Lead the creature here—lead it to me—and we shall fight it together. Together... he does not expect us together... but he has shown me how...~ [PPDRIM04] */
  IF ~~ THEN GOTO 4
END

IF ~False()~ THEN BEGIN 4 // from: 3.0
  SAY #44844 /* ~Go and lead the beast here. It is your only chance... and my last...~ [PPDRIM05] */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 5 // from:
  SAY #44845 /* ~Now! It is in my sight! I will add my will to yours! He has shown me... how to make it vulnerable!~ [PPDRIM06] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #44898 /* ~Something is wrong... I... no... not again! Not again! AughHHHHH!~ [PPDRIM07] */
  IF ~~ THEN EXIT
END
