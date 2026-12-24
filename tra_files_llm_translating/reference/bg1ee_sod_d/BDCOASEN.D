// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCOASEN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCOASEN~

IF ~  Global("bd_plot","global",395)
Name("COALITION SENTRY 2",Myself)
~ THEN BEGIN 0 // from:
  SAY #67367 /* ~И-исцеление! Мне нужно... ох...~ */
  IF ~~ THEN DO ~Kill(Myself)
~ EXIT
END

IF ~  Global("bd_plot","global",395)
Name("COALITION SENTRY 1",Myself)
~ THEN BEGIN 1 // from:
  SAY #67368 /* ~Больше наступающих с севера освободителей!~ */
  IF ~~ THEN DO ~EscapeAreaObject("npc_exit")
~ EXIT
END

IF ~  RandomNum(9,1)
AreaCheck("bd3000")
~ THEN BEGIN 2 // from:
  SAY #44021 /* ~Это герой Врат Балдура! Пропустить друга.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,2)
AreaCheck("bd3000")
~ THEN BEGIN 3 // from:
  SAY #44022 /* ~Рад встрече, герой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,3)
AreaCheck("bd3000")
Global("bd_taller","locals",0)
~ THEN BEGIN 4 // from:
  SAY #44023 /* ~Будь осторожен, если решишь покинуть лагерь. В лесу опасно.~ */
  IF ~~ THEN DO ~SetGlobal("bd_taller","locals",1)
~ EXIT
END

IF ~  RandomNum(9,3)
AreaCheck("bd3000")
Global("bd_taller","locals",1)
~ THEN BEGIN 5 // from:
  SAY #44022 /* ~Рад встрече, герой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,4)
AreaCheck("bd3000")
~ THEN BEGIN 6 // from:
  SAY #44024 /* ~Будьте осторожны, <PRO_SIRMAAM>. Вы же не хотите, чтобы Освободительный поход напал на вас.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,5)
AreaCheck("bd3000")
~ THEN BEGIN 7 // from:
  SAY #44025 /* ~Лучше остаться в лагере. Тут безопаснее.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,6)
AreaCheck("bd3000")
~ THEN BEGIN 8 // from:
  SAY #44026 /* ~Освободительный поход что-то задумал. Я уверен в этом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,7)
AreaCheck("bd3000")
~ THEN BEGIN 9 // from:
  SAY #44027 /* ~Рад тебя видеть.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,8)
AreaCheck("bd3000")
~ THEN BEGIN 10 // from:
  SAY #44028 /* ~Будь проклята эта Каэлар. Я то я тут себе отморожу нижние части.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,9)
AreaCheck("bd3000")
~ THEN BEGIN 11 // from:
  SAY #44029 /* ~Остерегайся Освободительного похода. Они подлые маленькие негодяи. И энтузиасты.~ */
  IF ~~ THEN EXIT
END
