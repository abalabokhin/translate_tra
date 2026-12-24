// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDLORDDU.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDLORDDU~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #69912 /* ~Эй вы! ...Да вы! Хотите заработать немного? Моему слуге нужна помощь, а не то он растеряет половину моих вещей по дороге к поместью. Если это произойдет, я упаду в обморок.~ */
  IF ~~ THEN REPLY #69913 /* ~Боюсь, что вашему человеку придется нести скарб одному, милорд. У меня есть дело к Каэлар Аргент.~ */ GOTO 1
  IF ~~ THEN REPLY #69914 /* ~Я знаю лучший способ помочь вашему слуге. Облегчите его ношу, оставив здесь все свое золото, и тот сундук, который он несет, тоже.~ */ GOTO 1
  IF ~~ THEN REPLY #69915 /* ~Прикуси свой язык, дурень, пока я не вырезал его из твоего рта.~ */ GOTO 1
  IF ~~ THEN REPLY #69916 /* ~Боюсь, я больше не могу тратить на тебя время.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #69917 /* ~Ну, я никогда...! Я пытаюсь помочь кому-то, и что я получаю в ответ? Чалмерс! Задайте этому мерзавцу знатную всбучку!~ */
  IF ~~ THEN EXTERN ~BDCHALME~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #69919 /* ~Куда ты направился, Чалмерс? ...Чалмерс? ЧАЛМЕРС!~ */
  IF ~~ THEN DO ~SetGlobal("BD_URE9","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #69920 /* ~Фи! Впрочем, убирайся.~ */
  IF ~~ THEN DO ~SetGlobal("BD_URE9","GLOBAL",4)
~ EXIT
END
