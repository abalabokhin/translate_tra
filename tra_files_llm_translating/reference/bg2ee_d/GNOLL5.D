// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GNOLL5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GNOLL5~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5110 /* ~No, he was not. I have no desire to become like a dead god of murder. I have my own life to live and my own path to choose. Those fell powers can die with Bhaal.~ */
  IF ~~ THEN REPLY #5111 /* ~As you wish, <CHARNAME>. Thank you for sharing your story with me.~ */ GOTO 2
  IF ~~ THEN REPLY #5112 /* ~Why else would a powerful mage take on such a responsibility? Maybe he saw power within you. Power that he thought should be watched.~ */ DO ~TakePartyGold(50)
~ EXIT
  IF ~~ THEN REPLY #5113 /* ~I do have a unique heritage. However, Gorion was too good of a man to see me as some sort of experiment. Bhaal is dead, and it is unlikely that his power lives on in his children.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 2.0
  SAY #5114 /* ~I tire of this conversation. Let us continue our travels, Yoshimo.~ */
  IF ~~ THEN DO ~SetGlobal("GnollFightOver","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #5115 /* ~It merely seems odd that a powerful mage would take on such a responsibility. Maybe he saw power within you. Power that he thought should be watched.~ */
  IF ~~ THEN REPLY #5116 /* ~I do have a unique heritage. However, Gorion was too good of a man to see me as some sort of experiment. Bhaal is dead, and it is unlikely that his power lives on in his children.~ */ GOTO 1
  IF ~~ THEN REPLY #5117 /* ~I tire of this conversation. Let us continue our travels, Yoshimo.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #5118 /* ~Would you? Can you not harness the powers?~ */
  IF ~~ THEN DO ~Attack(StrongestOf)
ActionOverride(StrongestOf,Attack("Gnoll5"))
~ EXIT
END

IF ~HPLT(StrongestOf,5)
Global("GnollFightOver","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #6947 /* ~You are a wizard and a healer! Can you not peel this wretched skin? (She has driven me to it; I will debase myself if I must.) Please, Aerie, I am... on my knees!~ */
  IF ~~ THEN DO ~SetGlobal("GnollFightOver","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~HPLT(Myself,20)
Global("GnollFightOver","GLOBAL",0)
~ THEN BEGIN 5 // from:
  SAY #6948 /* ~He he he. Looks like you're in some trouble. And by the way, nice rack.~ */
  IF ~~ THEN DO ~AddexperienceParty(500)
ChangeEnemyAlly(Myself,NEUTRAL)
SetGlobal("GnollFightOver","GLOBAL",2)
~ EXIT
END
