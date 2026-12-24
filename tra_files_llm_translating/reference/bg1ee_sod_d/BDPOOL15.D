// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL15.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL15~

IF ~  RandomNum(14,1)
~ THEN BEGIN 0 // from:
  SAY #62862 /* ~Я хочу есть.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,2)
~ THEN BEGIN 1 // from:
  SAY #62863 /* ~Мы шли так долго. Мама иногда несла меня, но я шел столько, сколько мог.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,3)
~ THEN BEGIN 2 // from:
  SAY #62864 /* ~Это будет наш новый дом. Я хочу вернуть старый.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,4)
~ THEN BEGIN 3 // from:
  SAY #62865 /* ~Хотелось бы вернуться в наш старый дом. Там остался мой плюшевый тараск.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,5)
~ THEN BEGIN 4 // from:
  SAY #62866 /* ~Здесь так много людей. Ненавижу шум.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,6)
~ THEN BEGIN 5 // from:
  SAY #62867 /* ~Папа сказал не беспокоиться, мы найдем что-нибудь на ужин сегодня.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,7)
~ THEN BEGIN 6 // from:
  SAY #62868 /* ~Здесь ночью не видно звезд, как на ферме.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,8)
~ THEN BEGIN 7 // from:
  SAY #62869 /* ~Я хочу поиграть с другими детьми!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,9)
~ THEN BEGIN 8 // from:
  SAY #62870 /* ~Надеюсь, я увижу своих друзей снова.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,10)
~ THEN BEGIN 9 // from:
  SAY #62871 /* ~Иногда во сне я вижу, как снова горит мой дом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,11)
~ THEN BEGIN 10 // from:
  SAY #62872 /* ~Когда мы ночевали в лагере, я слышала вой волков и всякие страшные звуки. Мне это не понравилось.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,12)
~ THEN BEGIN 11 // from:
  SAY #62873 /* ~Мы в безопасности? Навсегда?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
~ THEN BEGIN 12 // from:
  SAY #62874 /* ~Я не понимаю, почему мы ушли из дома. Мама сказала, что нас заставили злые люди.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
~ THEN BEGIN 13 // from:
  SAY #62875 /* ~У меня нога болит.~ */
  IF ~~ THEN EXIT
END
