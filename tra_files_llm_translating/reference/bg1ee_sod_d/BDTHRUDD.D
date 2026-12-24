// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTHRUDD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTHRUDD~

IF ~  Global("bd_dsc_trolls_plot","bd4000",0)
~ THEN BEGIN 0 // from:
  SAY #38213 /* ~Помогите нам!~ */
  IF ~~ THEN DO ~SetGlobal("bd_dsc_trolls_plot","bd4000",1)
~ EXTERN ~BDMORRUK~ 0
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN DO ~SetGlobal("bd_dsc_trolls_plot","bd4000",1)
~ EXTERN ~BDMKHIIJ~ 103
END

IF ~~ THEN BEGIN 1 // from:
  SAY #38219 /* ~Пожалуйста. Ты убил Гнарга. Освободи нас и мы поможем тебе сокрушить его друзей.~ */
  IF ~~ THEN DO ~ActionOverride("cutspy",DestroySelf())
AddJournalEntry(59804,INFO)
~ EXIT
END
