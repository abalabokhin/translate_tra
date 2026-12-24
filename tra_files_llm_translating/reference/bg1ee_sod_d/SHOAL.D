// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOAL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1974 /* ~Пожалуйста, ты ведь поможешь мне? Я одна на этой пустынной суше, и кто знает, что может таиться в этих лесах.~ */
  IF ~~ THEN REPLY #1978 /* ~Идем со мной, так безопаснее!~ */ GOTO 2
  IF ~~ THEN REPLY #1979 /* ~Ты будешь только задерживать меня.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #1975 /* ~Тогда, может быть, поцелуй на прощание? Сомневаюсь, что мы встретимся снова.~ */
  IF ~  !IsGabber(Player1)
RandomNum(2,2)
~ THEN REPLY #1980 /* ~Никогда не откажусь от поцелуя хорошенькой девушки.~ */ DO ~VerbalConstant(Myself,15)
ReallyForceSpellRES("SHOAL1",LastTalkedToBy)
Enemy()
~ EXIT
  IF ~  !IsGabber(Player1)
RandomNum(2,1)
~ THEN REPLY #1980 /* ~Никогда не откажусь от поцелуя хорошенькой девушки.~ */ DO ~VerbalConstant(Myself,15)
ReallyForceSpellRES("SHOAL",LastTalkedToBy)
Enemy()
~ EXIT
  IF ~  IsGabber(Player1)
~ THEN REPLY #1980 /* ~Никогда не откажусь от поцелуя хорошенькой девушки.~ */ DO ~VerbalConstant(Myself,15)
ReallyForceSpellRES("SHOAL1",LastTalkedToBy)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #1981 /* ~Это не по мне. Мы же едва знакомы.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #1976 /* ~Прекрасно! Как насчет поцелуя в знак моей признательности?~ */
  IF ~  !IsGabber(Player1)
RandomNum(2,2)
~ THEN REPLY #1982 /* ~Никогда не откажусь от поцелуя хорошенькой девушки.~ */ DO ~VerbalConstant(Myself,15)
ReallyForceSpellRES("SHOAL1",LastTalkedToBy)
Enemy()
~ EXIT
  IF ~  !IsGabber(Player1)
RandomNum(2,1)
~ THEN REPLY #1982 /* ~Никогда не откажусь от поцелуя хорошенькой девушки.~ */ DO ~VerbalConstant(Myself,15)
ReallyForceSpellRES("SHOAL",LastTalkedToBy)
Enemy()
~ EXIT
  IF ~  IsGabber(Player1)
~ THEN REPLY #1982 /* ~Никогда не откажусь от поцелуя хорошенькой девушки.~ */ DO ~VerbalConstant(Myself,15)
ReallyForceSpellRES("SHOAL1",LastTalkedToBy)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #1983 /* ~Это не по мне. Мы же едва знакомы.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.3 2.3
  SAY #1977 /* ~Мне действительно жаль, но я настаиваю!~ */
  IF ~  !IsGabber(Player1)
RandomNum(2,2)
~ THEN DO ~VerbalConstant(Myself,15)
ReallyForceSpellRES("SHOAL1",LastTalkedToBy)
Enemy()
~ EXIT
  IF ~  !IsGabber(Player1)
RandomNum(2,1)
~ THEN DO ~VerbalConstant(Myself,15)
ReallyForceSpellRES("SHOAL",LastTalkedToBy)
Enemy()
~ EXIT
  IF ~  IsGabber(Player1)
~ THEN DO ~VerbalConstant(Myself,15)
ReallyForceSpellRES("SHOAL1",LastTalkedToBy)
Enemy()
~ EXIT
END

IF ~  Global("ShoalHit","GLOBAL",1)
Global("LastBug","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #1986 /* ~Нет! Это уже не смешно! Я не заслуживаю смерти за это! Это мои действия, но не мои намерения! Я могу делать лишь то, что приказывает мне мой господин!~ */
  IF ~  Global("ShoalKis","GLOBAL",1)
~ THEN REPLY #1987 /* ~Воскреси, кого ты убила и объясни свои действия, иначе я продолжу!~ */ DO ~SetGlobal("ShoalHit","GLOBAL",2)
SetGlobal("LastBug","GLOBAL",1)
~ GOTO 5
  IF ~  Global("ShoalKis","GLOBAL",0)
~ THEN REPLY #1988 /* ~Объяснись, иначе пойдешь на удобрения для моего сада.~ */ DO ~SetGlobal("ShoalHit","GLOBAL",2)
SetGlobal("LastBug","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #1989 /* ~Ты говоришь это, чтобы спасти свою шкуру! Тебе не одурачить меня! Умри и воссоединись с водами!~ */ DO ~SetGlobal("ShoalHit","GLOBAL",2)
SetGlobal("LastBug","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #1990 /* ~Меня бы здесь вообще не было, но моя накидка в руках огра Дрота. Он повелевает моей сущностью, так что мне приходится ему подчиняться. Какое-то время это было забавно, но совсем недолго. Я не хочу больше причинять тебе вред, но если он пожелает этого, мне придется. Я ничего не могу поделать.~ */
  IF ~~ THEN REPLY #1991 /* ~Тогда я сделаю всё возможное, чтобы освободить тебя из его лап.~ */ GOTO 6
  IF ~~ THEN REPLY #1992 /* ~Такова твоя судьба, и с этим я оставлю тебя.~ */ GOTO 7
  IF ~~ THEN REPLY #1993 /* ~Ложь и обман! Я не верю тебе! Ты умрешь от моей руки!~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #1994 /* ~О, это может быть интересно... Да, сделай это.~ */
  IF ~  Global("ShoalKis","GLOBAL",1)
~ THEN DO ~ClearAllActions()
ChangeEnemyAlly(Myself,NEUTRAL)
ForceSpell(Myself,SHOAL_REVIVE)
CreateCreatureObjectDoor("droth",Myself,0,0,0)
~ EXIT
  IF ~  Global("ShoalKis","GLOBAL",0)
~ THEN DO ~ClearAllActions()
ChangeEnemyAlly(Myself,NEUTRAL)
CreateCreatureObjectDoor("droth",Myself,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #1995 /* ~Тогда лучше тебе уйти прямо сейчас. Дрот уже близко, и у нас с тобой могут возникнуть неприятности.~ */
  IF ~~ THEN DO ~ClearAllActions()
ChangeEnemyAlly(Myself,NEUTRAL)
CreateCreatureObjectDoor("droth",Myself,0,0,0)
~ EXIT
END

IF ~  Global("ShoalLeaving","GLOBAL",0)
Dead("Droth")
~ THEN BEGIN 8 // from:
  SAY #1996 /* ~Именем родных вод, я снова обрела свободу! Прошу прощения, что покидаю тебя так быстро, но я не хочу оставаться на этой твердой земле ни на секунду. Это была забавная игра, но она давно уже утратила новизну. Спасибо тебе, прощай!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("ShoalLeaving","GLOBAL",1)
AddexperienceParty(750)
CreateVisualEffectObject("shoal",Myself)
SmallWait(3)
VerbalConstant(Myself,15)
DestroySelf()
~ EXIT
END

IF ~  Global("ShoalLeaving","GLOBAL",1)
Dead("Droth")
~ THEN BEGIN 9 // from:
  SAY #1997 /* ~Оставь меня в покое, глупая сухопутная рыба.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #1999 /* ~Это не моя вина, огр Дрот. Я оказалась слабее.~ */
  IF ~~ THEN EXTERN ~DROTH~ 1
END

IF ~~ THEN BEGIN 11 // from:
  SAY #2000 /* ~Как скажешь, так и будет.~ */
  IF ~~ THEN REPLY #2008 /* ~По какому праву ты держишь в плену это создание, огр? Верни то, что ей принадлежит.~ */ EXTERN ~DROTH~ 2
  IF ~~ THEN REPLY #2009 /* ~Я лишь хочу уйти с миром. Отпусти меня, и никто не пострадает.~ */ EXTERN ~DROTH~ 3
  IF ~~ THEN REPLY #2010 /* ~Ты со своей лживой сообщницей больше никому не причинишь вреда, огр!~ */ EXTERN ~DROTH~ 4
END

IF ~~ THEN BEGIN 12 // from:
  SAY #20728 /* ~Оставь меня в покое, глупая сухопутная рыба.~ */
  IF ~~ THEN EXIT
END
