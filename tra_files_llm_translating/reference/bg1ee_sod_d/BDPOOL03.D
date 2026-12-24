// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL03.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL03~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62672 /* ~Посмотрите, сколько беженцев слоняются вокруг без дела. Я говорю - дайте им работу. Пусть, вот, канализацию чистят.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62673 /* ~Нет времени разговаривать. Сегодня у меня куча поручений.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62674 /* ~В этом году слишком много дождей, а в прошлом году было слишком мало. Опять мы, видать, прогневили богов.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62675 /* ~У тебя есть лодка? Ты выглядишь так, как будто тебе нужен хороший капитан.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62676 /* ~Я приберегаю свое золото для особого удовольствия. Сегодня вечером я направляюсь в «Три старых бочонка» за кружкой медовухи.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62677 /* ~Хорошего дня, <PRO_SIRMAAM>. Должен же он настать.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62678 /* ~Два моих друга на севере присоединились к Освободительному походу. И я знаю почему. Что ещё делать, когда ферма разорилась?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62679 /* ~Город скоро лопнет от этих беженцев. Сегодня утром мне потребовалось три часа, чтобы добраться от гавани до храма.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62680 /* ~Мои суставы ноют. Это к дождю, запомни мои слова.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62681 /* ~Сегодня утром фермер привёз в город свежие яйца на продажу. Я люблю свежие яйца. Вы похожи на того, кому нужно несколько свежих яиц.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62682 /* ~Эй! Смотри, куда идёшь! Или кровавый герой считает, мы должны целовать землю, где он прошёл...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62683 /* ~Так много людей потеряло свои дома и любимых. Мне жаль всех этих беженцев. Но всё же, я не дал бы им ни единой монеты.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62684 /* ~Говорят, что в твоих венах течет кровь Баала, не так ли? Да. Тогда, уходи.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62685 /* ~Здание железного трона забито сотнями этих беженцев. Я мог бы надеть некоторые тряпки и побродить вокруг здания, посмотреть, получу ли я бесплатный обед.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62686 /* ~Ты говорил со мной? Мне нечего сказать тебе.~ */
  IF ~~ THEN EXIT
END
