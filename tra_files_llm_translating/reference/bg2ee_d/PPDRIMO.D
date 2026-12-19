// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDRIMO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDRIMO~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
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

IF ~!See("ppbhaal")~ THEN BEGIN 4 // from: 3.0
  SAY #44844 /* ~Go and lead the beast here. It is your only chance... and my last...~ [PPDRIM05] */
  IF ~~ THEN UNSOLVED_JOURNAL #7253 /* ~The transformation and the dream

I have found Imoen in my dream. Perhaps it is the real Imoen somehow, or perhaps it is something else that I see as Imoen. Regardless, all she would say is that I must go and find the "Bhaal creature"... what she described as my instinct... and bring it to her so that we may fight it together. If I fight it alone, win or lose, I will be killed.~ */ EXIT
END

IF ~See("ppbhaal")~ THEN BEGIN 5 // from:
  SAY #44845 /* ~Now! It is in my sight! I will add my will to yours! He has shown me... how to make it vulnerable!~ [PPDRIM06] */
  IF ~~ THEN DO ~SetGlobal("AsylumPlot","GLOBAL",30)~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #44898 /* ~Something is wrong... I... no... not again! Not again! AughHHHHH!~ [PPDRIM07] */
  IF ~~ THEN DO ~SetGlobal("AsylumPlot","GLOBAL",31)
StartCutSceneMode()
StartCutScene("Cut41i")~ UNSOLVED_JOURNAL #7252 /* ~The transformation and the dream

With Imoen's help, I have defeated Bhaal... my instinct. It was incredulous, but told me at the same time that my soul was weak and that it was gone... all that was left within me was my instinct. At the same time as it died, so did Imoen... perhaps that part of me that was my soul. I do not know.

And then I awoke.~ */ EXIT
END
