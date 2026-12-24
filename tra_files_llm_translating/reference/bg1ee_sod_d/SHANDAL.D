// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHANDAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHANDAL~

IF ~  NumTimesTalkedTo(0)
ReputationLT(Player1,4)
RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #22755 /* ~Стой! Не двигайся и ничего не делай! Больше ты никому не причинишь вреда! Я Шандалар, и это поселение под моей защитой! Сейчас ты предстанешь перед правосудием в моем лице!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumTimesTalkedTo(0)
ReputationLT(Player1,4)
RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #22757 /* ~Мерзав<MALEFEMALE> с гнусными замыслами! Сейчас ты столкнешься с гневом защитника города! Я Шандалар и... я тебя знаю? НЕТ! Я бы никогда не связался с та... ты выглядишь очень знакомо. НЕТ, у тебя выше рост и зубы не такие острые! Твой маскарад не обманет меня! Предстань же перед правосудием!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumTimesTalkedTo(0)
ReputationLT(Player1,4)
RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #22758 /* ~Эй, ты! Стой на месте и предстань перед правосудием! Я Шандалар, и я должен защищать эту деревню, если больше некому! Таким, как ты, здесь не рады! Тебе стоило бы держаться подальше отсюда!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumTimesTalkedTo(0)
ReputationLT(Player1,4)
RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #22759 /* ~Стой, путн<MANWOMAN>! В этом месте не потерпят твоего зла, проступков или соперничества! Я это сказал? Видимо, да, потому что я Шандалар, и я должен защищать это место, если больше никто не может. Или не хочет. Руки в ноги и за дело!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  HPPercentLT(MostDamagedOf,25)
RandomNum(4,1)
~ THEN BEGIN 4 // from:
  SAY #22760 /* ~Как бы хорошо у меня ни получалось указать тебе твое место, боюсь, у меня нет времени обойтись с твоим трупом по полной справедливости. Уверен, я набросал в костер много дров, так что вернусь позже. Не собираюсь из-за тебя пропускать свой ужин!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  HPPercentLT(MostDamagedOf,25)
RandomNum(4,2)
~ THEN BEGIN 5 // from:
  SAY #22761 /* ~Ты заплатишь за свои... постой! На вершине вон того дерева есть что-то блестящее! Я вернусь позже, чтобы покончить с тобой! А тебе за это время лучше раскаяться!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  HPPercentLT(MostDamagedOf,25)
RandomNum(4,3)
~ THEN BEGIN 6 // from:
  SAY #22762 /* ~Я бы прикончил тебя, но у меня есть более важные дела! Клюнула рыба побольше, чем такая мелочь, как ты!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  HPPercentLT(MostDamagedOf,25)
RandomNum(4,4)
~ THEN BEGIN 7 // from:
  SAY #22763 /* ~Стоп, стоп, СТОП... у меня что-то в глазу. Погоди... погоди... проклятые ресницы! Знал бы, не отращивал бы их так. Я вернусь позже, чтобы прикончить тебя, помяни мое слово!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
