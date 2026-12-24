// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RASHAD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RASHAD~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2180 /* ~Кто ты? Что ты здесь делаешь?~ */
  IF ~~ THEN REPLY #2186 /* ~Мне известно, кто ты.~ */ GOTO 1
  IF ~  Global("EltanPoison","GLOBAL",1)
~ THEN REPLY #2187 /* ~Сдавайся немедленно. Я знаю, что это ты отравлял герцога.~ */ GOTO 1
  IF ~~ THEN REPLY #2188 /* ~Я здесь, чтобы защитить герцога.~ */ GOTO 2
  IF ~~ THEN REPLY #2189 /* ~Я тоже не пойму, чего это меня сюда занесло.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #2181 /* ~Значит, ты теперь знаешь правду, мясо. Это тебе не поможет. СТРАЖА! Прежде, чем моя стража прибудет сюда, я сам с тобой разделаюсь.~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 0.3
  SAY #2182 /* ~Тупая обезьяна. Прийти сюда было твоей последней ошибкой. СТРАЖА! Давай-ка посмотрим, как твои хваленые навыки устоят против того, кто рожден убийцей.~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2183 /* ~Ты что, преследуешь меня, мясо?! Напрасно ты думаешь, что я стану для тебя легкой добычей.~ */
  IF ~  Global("TalkedToScar","GLOBAL",1)
~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #2184 /* ~Так значит, это от тебя столько неприятностей. Тебе, наверное, огорчишься услышав о том, как погиб твой приятель Скар. Он так упоительно кричал перед смертью. Уверен, ты будешь вопить не хуже.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2185 /* ~Тебе не победить. Нас много... очень много. Ты сдохнешь, мясо.~ */
  IF ~~ THEN DO ~Kill(Myself)
~ EXIT
END
