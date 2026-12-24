// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BAELOTHJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BAELOTHJ~

IF ~  Global("BA_BALDUR","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #31941 /* ~Обычно я стремился быть в центре внимания, но теперь я отношусь к этому иначе.~ [bab131] */
  IF ~~ THEN DO ~SetGlobal("BA_BALDUR","LOCALS",2)
~ EXIT
END

IF ~  Global("BA_NASHKEL","LOCALS",1)
~ THEN BEGIN 1 // from:
  SAY #31942 /* ~Стой, бестолочь с умственным дефектом! Хватай лопату. Пару часов копания, и мы в Андердарке.~ [bab132] */
  IF ~~ THEN DO ~SetGlobal("BA_NASHKEL","LOCALS",2)
~ EXIT
END

IF ~  Global("BA_FAI","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #31943 /* ~Пристанище жалких разинь! Что это на нас нашло, раз мы приперлись в такую непристойную хибару?~ [bab133] */
  IF ~~ THEN DO ~SetGlobal("BA_FAI","LOCALS",2)
~ EXIT
END

IF ~  Global("BA_IRON_THRONE","LOCALS",1)
~ THEN BEGIN 3 // from:
  SAY #31944 /* ~Вот это... ЭТО мне нравится. Надо немедленно снять тут комнату!~ [bab134] */
  IF ~~ THEN DO ~SetGlobal("BA_IRON_THRONE","LOCALS",2)
~ EXIT
END

IF ~  Global("BA_CLOAKWOOD","LOCALS",1)
~ THEN BEGIN 4 // from:
  SAY #31945 /* ~Тут есть какие-нибудь эльфы, или как? Меня не будут мучить угрызения совести, если я распылю пару этих несносных псов, но у них есть отвратная привычка нападать большим числом.~ [bab135] */
  IF ~~ THEN DO ~SetGlobal("BA_CLOAKWOOD","LOCALS",2)
~ EXIT
END

IF ~  Global("BA_CANDLEKEEP","LOCALS",1)
~ THEN BEGIN 5 // from:
  SAY #31946 /* ~Тьфу, скопище ничтожных напыщенных тугодумов. Неудивительно, что жители поверхности никогда ничего не затевают... слишком заняты изучением древних рукописей. Где чутье? Где азарт?~ [bab136] */
  IF ~~ THEN DO ~SetGlobal("BA_CANDLEKEEP","LOCALS",2)
~ EXIT
END

IF ~  Global("BA_CATACOMBS","LOCALS",1)
~ THEN BEGIN 6 // from:
  SAY #31947 /* ~Если мне не изменяет память, «камень раздавит ящерицу». Больше никогда этого не забуду.~ [bab137] */
  IF ~~ THEN DO ~SetGlobal("BA_CATACOMBS","LOCALS",2)
~ EXIT
END

IF ~  Global("BA_UNDERCITY","LOCALS",1)
~ THEN BEGIN 7 // from:
  SAY #31948 /* ~Подземный Город? Что ж, полагаю, отсюда до дома рукой подать.~ [bab138] */
  IF ~~ THEN DO ~SetGlobal("BA_UNDERCITY","LOCALS",2)
~ EXIT
END

IF ~  Global("BA_BHAAL_TEMPLE","LOCALS",1)
~ THEN BEGIN 8 // from:
  SAY #31949 /* ~Лучше бы этот озверевший здоровяк, которого мы собираемся побить, был завершением этой мелкой авантюры. Пора сосредоточиться на том, чтобы, НАКОНЕЦ, ДОСТАВИТЬ МЕНЯ ДОМОЙ.~ [bab139] */
  IF ~~ THEN DO ~SetGlobal("BA_BHAAL_TEMPLE","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #32160 /* ~Если честно, Дорн... Ты можешь придраться к чему угодно.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 265
END
