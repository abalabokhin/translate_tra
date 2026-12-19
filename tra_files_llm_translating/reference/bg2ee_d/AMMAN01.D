// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMMAN01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMMAN01~

IF ~RandomNum(5,1)
!ReputationLT(LastTalkedToBy,7)~ THEN BEGIN 0 // from:
  SAY #67172 /* ~More mercenaries come in every day. Like we don't have enough already.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)
!ReputationLT(LastTalkedToBy,7)~ THEN BEGIN 1 // from:
  SAY #67175 /* ~Don't you believe a word anyone says. Balthazar is no child of Bhaal. He hates them! All of them! I heard the man say it himself, I did!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)
!ReputationLT(LastTalkedToBy,7)~ THEN BEGIN 2 // from:
  SAY #67186 /* ~Esamon and his smugglers once stole a valuable idol from inside the monastery itself! At least, that's what I've heard.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)
!ReputationLT(LastTalkedToBy,7)~ THEN BEGIN 3 // from:
  SAY #71682 /* ~You have to be careful around those mercenaries. They don't care about us... they'll kill us if they've a mind to!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)
!ReputationLT(LastTalkedToBy,7)~ THEN BEGIN 4 // from:
  SAY #71683 /* ~I'm told we can expect an attack any day now. Some say an army of giants will descend upon us. I hear it's to be illithids and dark elves. Either way, I don't know how Balthazar's going to protect us.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationLT(LastTalkedToBy,7)~ THEN BEGIN 5 // from:
  SAY #73790 /* ~Oh! You... you are that powerful stranger from... that they were... ah... excuse me...~ */
  IF ~~ THEN DO ~ApplySpellRES("runrun",Myself)
RunAwayFrom(LastTalkedToBy,45)~ EXIT
END
