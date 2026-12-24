// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SURGEO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SURGEO~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #824 /* ~Не часто встретишь путников в этих диких местах.~ */
  IF ~~ THEN GOTO 2
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #825 /* ~Кажется, тебе снова понадобились мои способности.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #826 /* ~Если пожелаешь, я могу вылечить тебя, для этого у меня достаточно навыков.~ */
  IF ~  HPPercentLT(MostDamagedOf(Myself),100)
~ THEN REPLY #830 /* ~Это было бы очень кстати.~ */ GOTO 4
  IF ~~ THEN REPLY #831 /* ~Мне не нужно лечение, старик.~ */ GOTO 3
  IF ~  Global("SurgeonStory","GLOBAL",0)
~ THEN REPLY #832 /* ~Конечно, мне нужно лечение, но сперва расскажи, кто ты такой?~ */ DO ~SetGlobal("SurgeonStory","GLOBAL",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #827 /* ~Если таково твое желание, я ухожу.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 5.0
  SAY #828 /* ~Не двигайся и позволь мне делать свою работу.~ */
  IF ~~ THEN DO ~ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #829 /* ~Можешь называть меня Хирургом. Я исцеляю других в качестве покаяния за то, что натворил в прошлом. Многие погибли из-за моего глупого милосердия. У меня есть брат, злой человек по имени Даваэорн. Он всё еще жив, потому что я оказался слишком слаб духом, чтобы убить его, когда у меня была возможность. От его рук погибли многие, включая... включая нашего отца. Я слышал, что он пришел в этот регион, и надеюсь однажды встретиться с ним, чтобы исправить свою прошлую ошибку. Ты, похоже, странствуешь в поисках приключений. Быть может, тебе еще предстоит сразиться с моим братом. Возможно, я принимаю желаемое за действительное, но вот возьми, это поможет тебе в борьбе с теми, кто использует магию.~ */
  IF ~~ THEN DO ~GiveItem("POTN34",LastTalkedToBy)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(Myself),CLERIC_CURE_LIGHT_WOUNDS)
EscapeArea()
~ GOTO 4
END
