// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PTHRAL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PTHRAL01~

IF ~NumTimesTalkedTo(0)
!Global("ThrallOrb","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #37009 /* ~Strangers...? Here? No! Go, strangers! We cannot control our actions so long as we wear these cursed collars!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #37012 /* ~We... we... attack them! Attack them and kill them all!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Aerie")~ THEN DO ~DialogueInterrupt(FALSE)
Attack(LastSeenBy(Myself))~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~DialogueInterrupt(FALSE)
Attack(LastSeenBy(Myself))~ EXTERN ~KELDORJ~ 226
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Jaheira")~ THEN DO ~DialogueInterrupt(FALSE)
Attack(LastSeenBy(Myself))~ EXTERN ~JAHEIRAJ~ 492
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Mazzy")~ THEN DO ~DialogueInterrupt(FALSE)
Attack(LastSeenBy(Myself))~ EXTERN ~MAZZYJ~ 185
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Aerie")~ THEN DO ~DialogueInterrupt(FALSE)
Attack(LastSeenBy(Myself))~ EXTERN ~AERIEJ~ 173
END
