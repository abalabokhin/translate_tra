// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BMERCH1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BMERCH1~

IF ~NumTimesTalkedTo(0)
!Dead("Bdock1")
!StateCheck("Bdock1",STATE_SLEEPING)
!Dead("Bdock2")
!StateCheck("Bdock2",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #26313 /* ~Work faster, you useless dogs! Faster, I say! We shall never have the ships loaded on time if you continue to be so lazy!~ [BMRCH101] */
  IF ~~ THEN EXTERN ~BDOCK1~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #26317 /* ~Never! I'll not lose a commission because of you damnable ogres! WORK FASTER, I SAY!~ [BMRCH102] */
  IF ~~ THEN EXTERN ~BDOCK2~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #26321 /* ~Don't force me to get the whip out, you moronic twits! Keep loading, I say! KEEP LOADING!~ */
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~BDOCK2~ 1
  IF ~IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIEJ~ 64
  IF ~!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZYJ~ 132
END

IF ~Dead("Bdock2")
Dead("Bdock1")~ THEN BEGIN 3 // from:
  SAY #26326 /* ~Why... thank you, citizens, for saving me from those mongrels. To think I actually thought it was a good idea to keep them as strong deckhands. Ah well... a reward for your trouble.~ */
  IF ~!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")~ THEN DO ~AddexperienceParty(6500)
GivePartyGold(200)
EscapeArea()
~ EXIT
  IF ~IsValidForPartyDialog("Nalia")~ THEN DO ~AddexperienceParty(6500)
GivePartyGold(200)
EscapeArea()~ EXTERN ~NALIAJ~ 239
  IF ~!IsValidForPartyDialog("Nalia")
IsValidForPartyDialog("Jaheira")~ THEN DO ~AddexperienceParty(6500)
GivePartyGold(200)
EscapeArea()~ EXTERN ~JAHEIRAJ~ 365
  IF ~!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Viconia")~ THEN DO ~AddexperienceParty(6500)
GivePartyGold(200)
EscapeArea()~ EXTERN ~VICONIJ~ 45
END
