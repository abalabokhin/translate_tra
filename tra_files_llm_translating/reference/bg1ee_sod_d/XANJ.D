// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : XANJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~XANJ~

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16679 /* ~Вся эта миссия с самого начала была обречена на провал. Считай, что мой долг выплачен, <PRO_GIRLBOY>, поскольку так оно и есть.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #16680 /* ~Хотя мое пребывание с тобой оказалось бесплодным, зато мы неплохо повеселились. Возможно, я даже не откажусь поучаствовать вместе с тобой еще в одном обреченном на неудачу приключении, если тебе когда-нибудь понадобятся мои выдающиеся таланты.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("XanP")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28170 /* ~Ты меня имеешь в виду, полурослик?~ [NEE2C] */
  IF ~~ THEN EXTERN ~NEMEKLIN~ 3
END

IF ~  Global("AdoyLeft","OH2010",2)
~ THEN BEGIN 3 // from:
  SAY #28171 /* ~Согласно законам вероятности, это было не случайно. Негодяй сбежал, так и не наградив нас.~ [NES21] */
  IF ~~ THEN EXTERN ~NEERAJ~ 150
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28312 /* ~Еще один неуклюжий великан с мечом присоединился к нам, чтобы замедлить наш окончательный путь к поражению. О, боги.~ */
  IF ~~ THEN EXTERN ~DORN~ 16
  IF ~  InParty("JAHEIRA")
~ THEN EXTERN ~JAHEIJ~ 9
END

IF ~~ THEN BEGIN 5 // from:
  SAY #30387 /* ~Мы уже повержены. К чему всё это?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 96
END

IF ~~ THEN BEGIN 6 // from:
  SAY #30534 /* ~Даже если бы мне пришлось...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 147
END

IF ~~ THEN BEGIN 7 // from:
  SAY #30387 /* ~Мы уже повержены. К чему всё это?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 187
END

IF ~~ THEN BEGIN 8 // from:
  SAY #30534 /* ~Даже если бы мне пришлось...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 238
END
