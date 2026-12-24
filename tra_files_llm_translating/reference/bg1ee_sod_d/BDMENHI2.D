// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMENHI2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMENHI2~

IF ~  Global("BDMENHI2_Rune","GLOBAL",0)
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
~ THEN REPLY #43162 /* ~Сафана, ты довольно-таки очаровательна. Может ты попробуешь спеть менгиру?~ */ EXTERN ~BDSAFANJ~ 43
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #56061 /* ~Баэлот, ты за словом в карман не полезешь. Может, попробуешь спеть менгиру?~ */ EXTERN ~BDBAELOJ~ 9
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
~ THEN REPLY #43162 /* ~Сафана, ты довольно-таки очаровательна. Может ты попробуешь спеть менгиру?~ */ EXTERN ~BDSAFANJ~ 43
  IF ~  IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #56061 /* ~Баэлот, ты за словом в карман не полезешь. Может, попробуешь спеть менгиру?~ */ EXTERN ~BDBAELOJ~ 9
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.3 0.5 1.0 1.2 1.4 6.3 7.0
  SAY #56246 /* ~(Гул менгира становится громче.)~ [ACT_01] */
  IF ~~ THEN DO ~ClearAllActions()
CreateVisualEffectObject("SPPOWRWT",Myself)
SetGlobal("BDMENHI2_Rune","GLOBAL",1)
IncrementGlobal("bd_menhir_plot","global",1)
~ GOTO 4
  IF ~  Global("bd_menhir_edwin","bd1000",0)
See("edwin")
IsValidForPartyDialogue("edwin")
~ THEN DO ~ClearAllActions()
CreateVisualEffectObject("SPPOWRWT",Myself)
SetGlobal("BDMENHI2_Rune","GLOBAL",1)
IncrementGlobal("bd_menhir_plot","global",1)
SetGlobal("bd_menhir_edwin","bd1000",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2 0.4 1.1 1.3
  SAY #43169 /* ~(Ты слышишь слабый, но приятный голос в своей голове.)~ */
  IF ~~ THEN GOTO 6
END

IF ~  Global("BDMENHI2_Rune","GLOBAL",1)
~ THEN BEGIN 4 // from: 2.0 2.1
  SAY #43164 /* ~(Менгир издает приятный звук, его руны начинают слабо светиться. Кажется, что он активировался.)~ [ACT_01] */
  IF ~~ THEN DO ~ClearAllActions()
TriggerActivation("menhir2",FALSE)
EscapeAreaDestroy(5)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.6 1.5
  SAY #43167 /* ~(Менгир издает непрерывный низкий гул.)~ */
  IF ~~ THEN DO ~ClearAllActions()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #43170 /* ~Один бард вопит, в то время как второй бард бормочет, а третий стоит рядом и вздыхает. Кто эти менестрели?~ */
  IF ~~ THEN REPLY #43171 /* ~Мне кажется, что это «гнев, безумие и печаль».~ */ GOTO 7
  IF ~~ THEN REPLY #43172 /* ~Двое любовников борются за руку дамы?~ */ GOTO 8
  IF ~~ THEN REPLY #43173 /* ~Мужчина, который ползает на четвереньках, как младенец и... нет, не то.~ */ GOTO 8
  IF ~~ THEN REPLY #43174 /* ~Ветер, дующий на дерево рядом с рекой.~ */ DO ~SetGlobal("bd_menhir_riddle_won","global",1)
~ GOTO 2
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #43175 /* ~Эдвин, есть идеи?~ */ EXTERN ~BDEDWINJ~ 2
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #43176 /* ~Динахейр, ты знаешь ответ?~ */ EXTERN ~BDDYNAHJ~ 53
  IF ~~ THEN REPLY #43177 /* ~Я не знаю.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #43180 /* ~(В твое голове звучит голос.) Неожиданный ответ, но тем не менее он правильный.~ */
  IF ~~ THEN DO ~SetGlobal("bd_menhir_riddle_won","global",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 8 // from: 6.1 6.2 6.6
  SAY #43181 /* ~(В твое голове звучит голос.) Ответ не дан. Поплатись за это плотью.~ */
  IF ~~ THEN DO ~ClearAllActions()
CreateVisualEffectObject("CALLLIGH",Myself)
SetGlobal("BDMENHI2_Rune","GLOBAL",1)
IncrementGlobal("bd_menhir_plot","global",1)
IncrementGlobal("bd_ach_menhir","global",1)
ApplyDamage(LastTalkedToBy,10,CRUSHING)
~ EXIT
END
