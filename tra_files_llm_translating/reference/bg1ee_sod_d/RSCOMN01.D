// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSCOMN01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSCOMN01~

IF ~~ THEN BEGIN 0 // from:
  SAY #28870 /* ~Эй, тогда кем ты себя возомнил? Каким-то рукопашным бойцом? Давай, попробуй меня ударить. Я тебя вызываю!~ [RSA109] */
  IF ~~ THEN EXTERN ~RASAAD~ 9
END

IF ~~ THEN BEGIN 1 // from:
  SAY #28871 /* ~А, вот оно как, значит? Ты тут кренделя ногами выписываешь, прикидываешься крутым парнем, а на самом деле ты просто трус, верно?~ [RSA111] */
  IF ~~ THEN EXTERN ~RASAAD~ 10
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28872 /* ~О, понятно. Ты какой-то лукавый жрец, который просто делает вид, что умеет драться, а на самом деле попрошайничает, да?~ [RSA113] */
  IF ~~ THEN EXTERN ~RASAAD~ 11
END

IF ~~ THEN BEGIN 3 // from:
  SAY #28873 /* ~Да, да. Оставь это для храмовой школы, парень. Если не собираешься ни с кем драться, я не стану больше тратить на тебя время.~ [RSA115] */
  IF ~~ THEN REPLY #28874 /* ~Молодец, Расаад. Я восхищаюсь теми, кто не отступается от своих принципов, даже перед лицом невежества.~ */ DO ~EscapeArea()
~ EXTERN ~RASAAD~ 12
  IF ~~ THEN REPLY #28875 /* ~Думаю, просветление не приносит столько монет, как хороший кулачный бой, а, Расаад?~ */ DO ~EscapeArea()
~ EXTERN ~RASAAD~ 13
  IF ~~ THEN REPLY #28876 /* ~Ты собираешься принять его вызов, лысая башка? Или всё это только слова?~ */ EXTERN ~RASAAD~ 14
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28877 /* ~Десять золотых! Иди-ка сюда, монах.~ [RSA119] */
  IF ~~ THEN EXTERN ~RASAAD~ 15
END

IF ~  GlobalGT("BURLY_KO","AR4800",0)
~ THEN BEGIN 5 // from:
  SAY #28878 /* ~Ох... что это такое меня срубило?~ [RSA221] */
  IF ~~ THEN REPLY #28879 /* ~Превосходно! За такое не жалко отдать 10 золотых.~ */ DO ~TakePartyGold(10)
~ EXTERN ~RASAAD~ 16
  IF ~~ THEN REPLY #28880 /* ~Мне еще никогда не доводилось видеть, чтобы кто-то двигался так быстро. Возможно, в этих монахах Солнечной Души что-то есть.~ */ DO ~TakePartyGold(10)
~ EXTERN ~RASAAD~ 16
  IF ~~ THEN REPLY #28881 /* ~Не могу сказать, что ты просветил его, Расаад, но ты точно заТЕМНил его взгляд.~ */ DO ~TakePartyGold(10)
~ EXTERN ~RASAAD~ 16
END

IF ~~ THEN BEGIN 6 // from:
  SAY #28882 /* ~Кто ты? И как я оказался здесь на земле?~ [RSA223] */
  IF ~~ THEN EXTERN ~RASAAD~ 17
END

IF ~~ THEN BEGIN 7 // from:
  SAY #28883 /* ~Мамочка, я бегу домой!~ [RSA225] */
  IF ~~ THEN DO ~EscapeArea()
~ EXTERN ~RASAAD~ 18
END
