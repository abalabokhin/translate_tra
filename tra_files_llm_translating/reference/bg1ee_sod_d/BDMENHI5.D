// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMENHI5.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMENHI5~

IF ~  Global("BDMENHI5_Rune","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #43156 /* ~(Менгир издает непрерывный низкий гул.)~ */
  IF ~~ THEN REPLY #43157 /* ~Ух, привет? Ты понимаешь меня?~ */ GOTO 1
  IF ~  !Class(LastTalkedToBy,BARD)
CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #43158 /* ~(Прогудеть менгиру.)~ */ GOTO 2
  IF ~  !Class(LastTalkedToBy,BARD)
!CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #43158 /* ~(Прогудеть менгиру.)~ */ GOTO 3
  IF ~  !Class(LastTalkedToBy,BARD)
CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #43159 /* ~(Спеть менгиру.)~ */ GOTO 2
  IF ~  !Class(LastTalkedToBy,BARD)
!CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #43159 /* ~(Спеть менгиру.)~ */ GOTO 3
  IF ~  Class(LastTalkedToBy,BARD)
~ THEN REPLY #43160 /* ~(Спеть песню барда менгиру.)~ */ GOTO 2
  IF ~~ THEN REPLY #43161 /* ~Вернусь в другой раз.~ */ GOTO 5
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #43162 /* ~Сафана, ты довольно-таки очаровательна. Может ты попробуешь спеть менгиру?~ */ EXTERN ~BDSAFANJ~ 47
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #56061 /* ~Баэлот, ты за словом в карман не полезешь. Может, попробуешь спеть менгиру?~ */ EXTERN ~BDBAELOJ~ 12
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #43156 /* ~(Менгир издает непрерывный низкий гул.)~ */
  IF ~  !Class(LastTalkedToBy,BARD)
CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #43158 /* ~(Прогудеть менгиру.)~ */ GOTO 2
  IF ~  !Class(LastTalkedToBy,BARD)
!CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #43158 /* ~(Прогудеть менгиру.)~ */ GOTO 3
  IF ~  !Class(LastTalkedToBy,BARD)
CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #43159 /* ~(Спеть менгиру.)~ */ GOTO 2
  IF ~  !Class(LastTalkedToBy,BARD)
!CheckStatGT(LastTalkedToBy,15,CHR)
~ THEN REPLY #43159 /* ~(Спеть менгиру.)~ */ GOTO 3
  IF ~  Class(LastTalkedToBy,BARD)
~ THEN REPLY #43160 /* ~(Спеть песню барда менгиру.)~ */ GOTO 2
  IF ~~ THEN REPLY #43161 /* ~Вернусь в другой раз.~ */ GOTO 5
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #43162 /* ~Сафана, ты довольно-таки очаровательна. Может ты попробуешь спеть менгиру?~ */ EXTERN ~BDSAFANJ~ 47
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #56061 /* ~Баэлот, ты за словом в карман не полезешь. Может, попробуешь спеть менгиру?~ */ EXTERN ~BDBAELOJ~ 12
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.3 0.5 1.0 1.2 1.4
  SAY #56246 /* ~(Гул менгира становится громче.)~ [ACT_01] */
  IF ~~ THEN DO ~ClearAllActions()
CreateVisualEffectObject("SPPOWRWT",Myself)
SetGlobal("BDMENHI5_Rune","GLOBAL",1)
IncrementGlobal("bd_menhir_plot","global",1)
~ GOTO 4
  IF ~  Global("bd_menhir_edwin","bd1000",0)
See("edwin")
IsValidForPartyDialogue("edwin")
~ THEN DO ~ClearAllActions()
CreateVisualEffectObject("SPPOWRWT",Myself)
SetGlobal("BDMENHI5_Rune","GLOBAL",1)
IncrementGlobal("bd_menhir_plot","global",1)
SetGlobal("bd_menhir_edwin","bd1000",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2 0.4 1.1 1.3
  SAY #43186 /* ~(Гул менгира превращается в отвратительный треск.)~ [CASTB] */
  IF ~~ THEN DO ~ClearAllActions()
CreateVisualEffectObject("CALLLIGH",Myself)
SetGlobal("BDMENHI5_Rune","GLOBAL",1)
IncrementGlobal("bd_menhir_plot","global",1)
IncrementGlobal("bd_ach_menhir","global",1)
ApplySpell(LastTalkedToBy,WIZARD_LIGHTNING_BOLT)
~ EXIT
END

IF ~  Global("BDMENHI5_Rune","GLOBAL",1)
~ THEN BEGIN 4 // from: 2.0 2.1
  SAY #43164 /* ~(Менгир издает приятный звук, его руны начинают слабо светиться. Кажется, что он активировался.)~ [ACT_01] */
  IF ~~ THEN DO ~ClearAllActions()
TriggerActivation("menhir5",FALSE)
EscapeAreaDestroy(5)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.6 1.5
  SAY #43167 /* ~(Менгир издает непрерывный низкий гул.)~ */
  IF ~~ THEN DO ~ClearAllActions()
~ EXIT
END
