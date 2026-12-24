// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ERLIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ERLIN~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #14221 /* ~Оставь <HISHER>, Энна. Похоже, <HESHE> знает, что ищет, видно, на этой ферме не утаишь секретов.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #14222 /* ~Во имя проклятий Бешабы, что случилось с моей Энной?! Это всё ты!~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #14232 /* ~Это частные владения. Мы не любим, когда поблизости кто-то околачивается.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #14233 /* ~Если ты ищешь неприятностей, незнаком<MALEFEMALE>, будут тебе неприятности. Талос! Миркул! Малар! Взять его, мальчики!~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #14234 /* ~Судя по твоему виду, курица тебе пригодилась бы. Вот тебе одна, <BROTHERSISTER>, совершенно бесплатно.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #14235 /* ~Ты плохо слышишь, наверное?.. Я же сказал, это частные владения.~ */
  IF ~~ THEN EXIT
END
