// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDSSEN7.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDSSEN7~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #66971 /* ~Никто не может войти или выйти из лагеря. Каэлар призвала нас подготовиться к битве, и мы не можем подвергаться риску проникновения шпионов или разведчиков внутрь.~ */
  IF ~  PartyHasItem("BDMISC04")
~ THEN REPLY #66972 /* ~Посмотри, у меня есть эта печать. Предоставь мне вход.~ */ GOTO 1
  IF ~  GlobalGT("bd_sentry_pass","bd4000",2)
~ THEN REPLY #66973 /* ~Но я был в лагере раньше. Кто-нибудь поручится за меня.~ */ GOTO 1
  IF ~~ THEN REPLY #66974 /* ~Тогда прощай.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #66975 /* ~Сожалею. Приказы приходят непосредственно от Сияющей Леди, и по одному из них заклинатели наложили магический барьер на запирающий брус ворот. Я не могу впустить тебя, даже если захочу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #66976 /* ~На вашем пути.~ */
  IF ~~ THEN EXIT
END
