// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BYESLI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BYESLI~

IF ~~ THEN BEGIN 0 // from:
  SAY #14510 /* ~Шахты были там изначально! И я не виноват в том, что сделал с ними Железный Трон!~ [YESLK27] */
  IF ~~ THEN EXTERN ~BKAGAI~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14511 /* ~Было бы неплохо время от времени жертвовать несколько золотых. Благосклонность богов того стоит.~ [YESLK28] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14512 /* ~Ты предаешь наши традиции за золото. Все дворфы — одна большая семья, но ты к ней не относишься.~ [YESLK29] */
  IF ~~ THEN EXTERN ~BKAGAI~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14513 /* ~Золото приходит и уходит, а дружба остается. Думаю, тебе стоит доброжелательнее относиться к окружающим.~ [YESLK30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14514 /* ~Мне и без тебя многое пришлось пережить. Исчезни.~ [YESLK31] */
  IF ~~ THEN EXTERN ~BKAGAI~ 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14571 /* ~Было бы неплохо время от времени жертвовать несколько золотых. Благосклонность богов того стоит.~ [YESLK28] */
  IF ~~ THEN EXTERN ~BKAGAI~ 9
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14572 /* ~Золото приходит и уходит, а дружба остается. Думаю, тебе стоит доброжелательнее относиться к окружающим.~ [YESLK30] */
  IF ~~ THEN EXTERN ~BKAGAI~ 10
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14573 /* ~Ты предаешь наши традиции за золото. Все дворфы — одна большая семья, но ты к ней не относишься.~ [YESLK29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14574 /* ~Ты предаешь наши традиции за золото. Все дворфы — одна большая семья, но ты к ней не относишься.~ [YESLK29] */
  IF ~~ THEN EXTERN ~BKAGAI~ 3
END

IF ~  InteractingWith("Kagain")
RandomNum(7,1)
~ THEN BEGIN 9 // from:
  SAY #14197 /* ~Было бы неплохо время от времени жертвовать несколько золотых. Благосклонность богов того стоит.~ [YESLK28] */
  IF ~~ THEN EXTERN ~BKAGAI~ 11
END

IF ~  InteractingWith("Kagain")
RandomNum(7,2)
~ THEN BEGIN 10 // from:
  SAY #14198 /* ~Было бы неплохо время от времени жертвовать несколько золотых. Благосклонность богов того стоит.~ [YESLK28] */
  IF ~~ THEN EXTERN ~BKAGAI~ 12
END

IF ~~ THEN BEGIN 11 // from:
  SAY #14633 /* ~Золото приходит и уходит, а дружба остается. Думаю, тебе стоит доброжелательнее относиться к окружающим.~ [YESLK30] */
  IF ~~ THEN EXTERN ~BKAGAI~ 13
END

IF ~  InteractingWith("Kagain")
RandomNum(7,3)
~ THEN BEGIN 12 // from:
  SAY #14632 /* ~Золото приходит и уходит, а дружба остается. Думаю, тебе стоит доброжелательнее относиться к окружающим.~ [YESLK30] */
  IF ~~ THEN EXTERN ~BKAGAI~ 14
END

IF ~  InteractingWith("Kagain")
RandomNum(7,4)
~ THEN BEGIN 13 // from:
  SAY #14635 /* ~Золото приходит и уходит, а дружба остается. Думаю, тебе стоит доброжелательнее относиться к окружающим.~ [YESLK30] */
  IF ~~ THEN EXTERN ~BKAGAI~ 15
END

IF ~~ THEN BEGIN 14 // from:
  SAY #14638 /* ~Шахты были там изначально! И я не виноват в том, что сделал с ними Железный Трон!~ [YESLK27] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #14639 /* ~Шахты были там изначально! И я не виноват в том, что сделал с ними Железный Трон!~ [YESLK27] */
  IF ~~ THEN EXTERN ~BKAGAI~ 16
END

IF ~~ THEN BEGIN 16 // from:
  SAY #14641 /* ~Ты предаешь наши традиции за золото. Все дворфы — одна большая семья, но ты к ней не относишься.~ [YESLK29] */
  IF ~~ THEN EXTERN ~BKAGAI~ 4
END

IF ~  InteractingWith("Kagain")
RandomNum(7,5)
~ THEN BEGIN 17 // from:
  SAY #16363 /* ~Дал на-гора шестнадцать тонн, а итог каков? Зря прожитый день и куча долгов.~ [YESLK25] */
  IF ~~ THEN EXTERN ~BKAGAI~ 2
END

IF ~  InteractingWith("Kagain")
RandomNum(7,6)
~ THEN BEGIN 18 // from:
  SAY #16364 /* ~Дал на-гора шестнадцать тонн, а итог каков? Зря прожитый день и куча долгов.~ [YESLK25] */
  IF ~~ THEN EXTERN ~BKAGAI~ 5
END

IF ~  InteractingWith("Kagain")
RandomNum(7,7)
~ THEN BEGIN 19 // from:
  SAY #16365 /* ~Мой отец был шахтером. А моя мать трудилась в шахте еще до него.~ [YESLK23] */
  IF ~~ THEN EXTERN ~BKAGAI~ 6
END

IF ~  InteractingWith("Kagain")
~ THEN BEGIN 20 // from:
  SAY #16366 /* ~Мой отец был шахтером. А моя мать трудилась в шахте еще до него.~ [YESLK23] */
  IF ~~ THEN EXTERN ~BKAGAI~ 7
END
