// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : INNKE3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~INNKE3~

IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8352 /* ~Приветствую! Полагаю, мне не нужно напоминать тебе о правилах поведения, которые нужно соблюдать, находясь гостинице «Клинок и звезды». Можешь не сомневаться, твое пребывание здесь будет мирным и спокойным.~ */
  IF ~~ THEN REPLY #15404 /* ~Какие услуги здесь предоставляются?~ */ DO ~StartStore("inn0105",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15405 /* ~Я постараюсь соблюдать эти «правила».~ */ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8353 /* ~Здравствуй. Надеюсь, ты будешь хорошо себя вести, находясь здесь? Мы несколько менее терпимы к несдержанным гостям, чем в большинстве... соседних разнузданных заведений.~ */
  IF ~~ THEN REPLY #15406 /* ~Какие услуги здесь предоставляются?~ */ DO ~StartStore("inn0105",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15408 /* ~Да, я отличаюсь несдержанностью, так что лучше я пойду отсюда.~ */ EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #8354 /* ~Скажу прямо, мы здесь не обслуживаем несдержанных гостей, так что если будешь беспокоить кого-то из клиентов, нам придется попросить тебя уйти. Если станешь давить на кого-нибудь, мы «проводим» тебя до дверей. Уверен, ради всеобщего блага, ты не допустишь этого.~ */
  IF ~~ THEN REPLY #15409 /* ~Какие услуги здесь предоставляются?~ */ DO ~StartStore("inn0105",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15410 /* ~Если будешь грубить, я распрощаюсь с этим местом!~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8355 /* ~Добро пожаловать снова. В гостинице «Клинок и звезды» готовы предоставить всё, что может тебе понадобится.~ */
  IF ~~ THEN DO ~StartStore("inn0105",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8357 /* ~Боюсь, таким, как ты, здесь не место. Уходи, пока охрана не выставила тебя.~ */
  IF ~~ THEN EXIT
END
