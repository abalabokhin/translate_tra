// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUBBM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUBBM~

IF ~  Global("bd_bridge_plot","bd2000",2)
~ THEN BEGIN 0 // from:
  SAY #37038 /* ~Проклятье, я пытаюсь! Сдерживайте их — мне нужно больше времени, чтобы закончить призыв!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridge_plot","bd2000",3)
AddJournalEntry(59771,QUEST)
Enemy()
SetGlobalTimer("bd_cast","locals",9)
SpellNoDecRES("bdsumfir",Myself)
~ EXIT
  IF ~  Difficulty(EASY)
~ THEN DO ~SetGlobal("bd_bridge_plot","bd2000",3)
AddJournalEntry(59771,QUEST)
Enemy()
RemoveSpell(WIZARD_MIRROR_IMAGE)
ApplySpell(Myself,WIZARD_MIRROR_IMAGE)
RemoveSpell(WIZARD_PROTECTION_FROM_NORMAL_WEAPONS)
ApplySpell(Myself,WIZARD_PROTECTION_FROM_NORMAL_WEAPONS)
RemoveSpell(WIZARD_MINOR_GLOBE_OF_INVULNERABILITY)
ApplySpell(Myself,WIZARD_MINOR_GLOBE_OF_INVULNERABILITY)
SetGlobalTimer("bd_cast","locals",9)
SpellNoDecRES("bdsumfir",Myself)
~ EXIT
  IF ~  DifficultyGT(EASY)
~ THEN DO ~SetGlobal("bd_bridge_plot","bd2000",3)
AddJournalEntry(59771,QUEST)
Enemy()
RemoveSpell(WIZARD_SPIRIT_ARMOR)
ApplySpell(Myself,WIZARD_SPIRIT_ARMOR)
RemoveSpell(WIZARD_IMPROVED_INVISIBILITY)
ApplySpell(Myself,WIZARD_IMPROVED_INVISIBILITY)
RemoveSpell(WIZARD_MIRROR_IMAGE)
ApplySpell(Myself,WIZARD_MIRROR_IMAGE)
RemoveSpell(WIZARD_PROTECTION_FROM_NORMAL_WEAPONS)
ApplySpell(Myself,WIZARD_PROTECTION_FROM_NORMAL_WEAPONS)
RemoveSpell(WIZARD_MINOR_GLOBE_OF_INVULNERABILITY)
ApplySpell(Myself,WIZARD_MINOR_GLOBE_OF_INVULNERABILITY)
SetGlobalTimer("bd_cast","locals",9)
SpellNoDecRES("bdsumfir",Myself)
~ EXIT
END
