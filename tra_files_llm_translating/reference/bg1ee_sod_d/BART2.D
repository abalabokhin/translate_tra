// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART2~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #337 /* ~Дела сейчас идут плохо, а тут еще эта ярмарка прямо на востоке от города. Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~~ THEN REPLY #15057 /* ~Да.~ */ DO ~StartStore("tav4809",LastTalkedToBy(Myself))
~ JOURNAL #5815 /* ~К востоку от Нашкеля сейчас проходит карнавал. Там собирается много народу.~ */ EXIT
  IF ~~ THEN REPLY #15058 /* ~Нет.~ */ JOURNAL #5815 /* ~К востоку от Нашкеля сейчас проходит карнавал. Там собирается много народу.~ */ EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #338 /* ~Если добыча руды снизится еще больше, мы все окажемся в богадельне. Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~  GlobalLT("chapter","GLOBAL",3)
~ THEN REPLY #15057 /* ~Да.~ */ DO ~StartStore("tav4809",LastTalkedToBy(Myself))
~ JOURNAL #26864 /* ~Неприятности в регионе
Просто удивительно, как нехватка железа повлияла на всех не только ростом цен, но и доступностью самих товаров, начиная от обычного плуга и заканчивая латными доспехами. Куда бы я ни пришел, везде жители раздражены и напуганы тем, что может ожидать их дальше.~ */ EXIT
  IF ~  GlobalLT("chapter","GLOBAL",3)
~ THEN REPLY #15058 /* ~Нет.~ */ JOURNAL #26864 /* ~Неприятности в регионе
Просто удивительно, как нехватка железа повлияла на всех не только ростом цен, но и доступностью самих товаров, начиная от обычного плуга и заканчивая латными доспехами. Куда бы я ни пришел, везде жители раздражены и напуганы тем, что может ожидать их дальше.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN REPLY #15057 /* ~Да.~ */ DO ~StartStore("tav4809",LastTalkedToBy(Myself))
~ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN REPLY #15058 /* ~Нет.~ */ EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #339 /* ~Остерегайся лесов, что к западу отсюда, <GIRLBOY>, я слышал рассказы об ограх и безумцах, которые там обитают. Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~~ THEN REPLY #15057 /* ~Да.~ */ DO ~StartStore("tav4809",LastTalkedToBy(Myself))
~ JOURNAL #5816 /* ~Бармен говорил что-то об ограх и безумцах к западу от Нашкеля.~ */ EXIT
  IF ~~ THEN REPLY #15058 /* ~Нет.~ */ JOURNAL #5816 /* ~Бармен говорил что-то об ограх и безумцах к западу от Нашкеля.~ */ EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #340 /* ~Из-за долбаной писанины Воло мои доходы сократились вдвое! Я с ним еще поговорю с глазу на глаз, когда встречусь! Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~~ THEN REPLY #15057 /* ~Да.~ */ DO ~StartStore("tav4809",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15058 /* ~Нет.~ */ EXIT
END
