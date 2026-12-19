// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHANDAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHANDAL~

IF ~NumTimesTalkedTo(0)
ReputationLT(LastTalkedToBy,4)
RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #22755 /* ~I cannot do this. I must decline.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~NumTimesTalkedTo(0)
ReputationLT(LastTalkedToBy,4)
RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #22757 /* ~If you cannot follow instruction, then you are of no use! You are out of the guild and, as there is no such thing as an ex-Shadow Thief, you are dead as well!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~NumTimesTalkedTo(0)
ReputationLT(LastTalkedToBy,4)
RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #22758 /* ~There is no evidence, and you have exposed yourself! Consider yourself a dead <PRO_MANWOMAN>! Come to me, shadows! Kill this traitor!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~NumTimesTalkedTo(0)
ReputationLT(LastTalkedToBy,4)
RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #22759 /* ~Your reward? It should be an honor just to be asked. However, since the task is dangerous, I will have something waiting for you when you return.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~HPPercentLT(MostDamagedOf,25)
RandomNum(4,1)
~ THEN BEGIN 4 // from:
  SAY #22760 /* ~That will more than suffice. Consider the fool dead!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~HPPercentLT(MostDamagedOf,25)
RandomNum(4,2)
~ THEN BEGIN 5 // from:
  SAY #22761 /* ~Not sufficient. I demand more!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~HPPercentLT(MostDamagedOf,25)
RandomNum(4,3)
~ THEN BEGIN 6 // from:
  SAY #22762 /* ~I must refuse. I will not stoop to murder.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~HPPercentLT(MostDamagedOf,25)
RandomNum(4,4)
~ THEN BEGIN 7 // from:
  SAY #22763 /* ~Hmm... you are the one who returned Renfeld to us, yes? Greetings to you again, then. Is there something that you need?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
