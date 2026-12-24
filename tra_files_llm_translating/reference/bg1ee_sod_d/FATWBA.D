// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FATWBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FATWBA~

IF ~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #13989 /* ~Я бы с радостью осталась и болтала с тобой весь день, но я лишусь своей юношеской жизнерадостности, если пропущу обед.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #13990 /* ~Какие отвратительные манеры! Этого практически достаточно, чтобы испортить кому-нибудь... аппетит.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #13991 /* ~Боюсь, я мало чего смогу тебе сообщить, однако нам ОБЯЗАТЕЛЬНО нужно пообедать. Не понимаю, почему мы до сих пор этого не сделали.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,3)
~ THEN BEGIN 3 // from:
  SAY #13992 /* ~Может, у меня и есть немного лишнего веса, но ты, доходяга, совсем как палка какая-то. Смотри, а то воткну тебя куда-нибудь.~ */
  IF ~~ THEN EXIT
END
