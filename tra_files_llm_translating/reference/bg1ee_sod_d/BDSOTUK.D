// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSOTUK.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSOTUK~

IF ~~ THEN BEGIN 0 // from:
  SAY #45807 /* ~В атаку! Убить их! ~ */
  IF ~  CheckStatGT(Player1,9,CHR)
~ THEN REPLY #45808 /* ~Пожалуйста, умоляю тебя, не заставляй меня тебя уничтожать!~ */ GOTO 1
  IF ~  !CheckStatGT(Player1,9,CHR)
~ THEN REPLY #45808 /* ~Пожалуйста, умоляю тебя, не заставляй меня тебя уничтожать!~ */ EXTERN ~BDWORIS~ 1
  IF ~  CheckStatGT(Player1,9,CHR)
~ THEN REPLY #45809 /* ~Нет! Не убивайте его! Поговорите с ним! Вы обнаружите, что это довольно одаренный собеседник, если вы просто дадите ему шанс!~ */ GOTO 1
  IF ~  !CheckStatGT(Player1,9,CHR)
~ THEN REPLY #45809 /* ~Нет! Не убивайте его! Поговорите с ним! Вы обнаружите, что это довольно одаренный собеседник, если вы просто дадите ему шанс!~ */ EXTERN ~BDWORIS~ 1
  IF ~~ THEN REPLY #45810 /* ~Мертвые могут умереть снова, фантом? Давайте выясним?~ */ EXTERN ~BDWORIS~ 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #45812 /* ~Стойте! Существо говорит, как живой <PRO_RACE>.~ */
  IF ~~ THEN REPLY #45813 /* ~Не зря, уверяю вас. Теперь ты меня понимаешь? Если да, скажите мне, кем вы были в жизни? Что привело вас к этому печальному обстоятельству?~ */ EXTERN ~BDLITILA~ 1
  IF ~~ THEN REPLY #45814 /* ~Утвердительный ответ! Наконец кто-то заметил. Это было довольно долго.~ */ EXTERN ~BDLITILA~ 1
  IF ~~ THEN REPLY #45815 /* ~Что вы хотите от меня, духи?~ */ EXTERN ~BDLITILA~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #45817 /* ~Я слышу твой голос... вы попадаете в поле зрения. ~ */
  IF ~~ THEN REPLY #45818 /* ~Спасибо, M'хиин. Дух, теперь ты меня понимаешь? Скажи мне, кем ты был в жизни.~ */ DO ~AddXPObject("mkhiin",500)
~ EXTERN ~BDLITILA~ 1
  IF ~~ THEN REPLY #45819 /* ~Наконец-то, ты говоришь здраво. Более или менее. Кто ты?~ */ EXTERN ~BDLITILA~ 1
  IF ~~ THEN REPLY #45820 /* ~Что ты хочешь от нас, дух?~ */ EXTERN ~BDLITILA~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #45821 /* ~Я слышу твой голос... вы попадаете в поле зрения. ~ */
  IF ~~ THEN REPLY #45822 /* ~Дух, теперь ты меня понимаешь? Скажи мне, кем ты был в жизни.~ */ EXTERN ~BDLITILA~ 1
  IF ~~ THEN REPLY #45819 /* ~Наконец-то, ты говоришь здраво. Более или менее. Кто ты?~ */ EXTERN ~BDLITILA~ 1
  IF ~~ THEN REPLY #45820 /* ~Что ты хочешь от нас, дух?~ */ EXTERN ~BDLITILA~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66094 /* ~Я не помню. Это было так давно... так давно.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #45832 /* ~Мы оказались в темном пространстве. Я помню, как связывал руки, чтобы мы не потеряли друг друга. Когда мы увидели свечение гриба, мы направились к нему.~ */
  IF ~~ THEN REPLY #43201 /* ~Продолжай.~ */ EXTERN ~BDWORIS~ 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #45857 /* ~Наши останки лежат у твоих ног. Если ты найдёшь способ добраться до Плана Фуги, положи то, что осталось от нас на тропу, чтобы мы могли пройти дальше.~ */
  IF ~~ THEN REPLY #45858 /* ~Я помогу вам обрести покой. Даю вам слово на этот счёт.~ */ EXTERN ~BDWORIS~ 6
  IF ~~ THEN REPLY #45859 /* ~Конечно. Если бы я наткнулся на портал в загробную жизнь, я бы с радостью тебя впустил.~ */ EXTERN ~BDWORIS~ 6
  IF ~~ THEN REPLY #45860 /* ~Если это то, что потребуется, чтобы заставить тебя замолчать, я найду способ, чтобы это произошло.~ */ EXTERN ~BDWORIS~ 6
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #45861 /* ~У меня есть идея получше - если я уничтожу тебя сейчас, ты найдешь покой раньше.~ */ EXTERN ~BDGLINTJ~ 78
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #45861 /* ~У меня есть идея получше - если я уничтожу тебя сейчас, ты найдешь покой раньше.~ */ EXTERN ~BDWORIS~ 1
END
