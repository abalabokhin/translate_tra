// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBWOOSH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBWOOSH~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #71114 /* ~(Ничто на потолке пещеры не указывает на какую-либо непрочность, которая была бы заметна, но, если верить Каменной Лозе, поместив бочонок «БУМ!» здесь, можно создать разрушительную брешь в защите освободителей.)~ */
  IF ~  Alignment(Player1,MASK_GENEUTRAL)
~ THEN REPLY #71115 /* ~Установить бочонок «БУМ!» здесь.~ */ DO ~SetGlobal("bd_set_explosives","GLOBAL",1)
DisplayStringHead("Eyex",56555)
AddJournalEntry(56558,QUEST)
AddXPObject(Player1,4000)
AddXPObject(Player2,4000)
AddXPObject(Player3,4000)
AddXPObject(Player4,4000)
AddXPObject(Player5,4000)
AddXPObject(Player6,4000)
ActionOverride("bdredxcontainer",TakePartyItem("BDBWOOSH"))
TriggerActivation("BDREDX",TRUE)
TriggerActivation("Eyex_place",FALSE)
AmbientActivate("Bwoosh_spot_visual",FALSE)
ApplySpellRES("bdspace",Myself)
~ EXIT
  IF ~  !Alignment(Player1,MASK_GENEUTRAL)
~ THEN REPLY #71115 /* ~Установить бочонок «БУМ!» здесь.~ */ DO ~SetGlobal("bd_set_explosives","GLOBAL",1)
DisplayStringHead("Eyex",56555)
AddJournalEntry(56559,QUEST)
AddXPObject(Player1,4000)
AddXPObject(Player2,4000)
AddXPObject(Player3,4000)
AddXPObject(Player4,4000)
AddXPObject(Player5,4000)
AddXPObject(Player6,4000)
ActionOverride("bdredxcontainer",TakePartyItem("BDBWOOSH"))
TriggerActivation("BDREDX",TRUE)
TriggerActivation("Eyex_place",FALSE)
AmbientActivate("Bwoosh_spot_visual",FALSE)
ApplySpellRES("bdspace",Myself)
~ EXIT
  IF ~~ THEN REPLY #71116 /* ~Оставить бочонок у себя, по крайней мере пока.~ */ DO ~TriggerActivation("Eyex_place",TRUE)
~ EXIT
END
