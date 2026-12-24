// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DANDAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DANDAL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18660 /* ~Эй ты, стой!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18661 /* ~Извини за беспокойство, но я должен предупредить тебя об опасности, которой ты подвергаешь себя. Вокруг полно монстров с собачьими головами. Советую тебе вернуться в Нашкель, там безопаснее.~ */
  IF ~~ THEN REPLY #18664 /* ~Спасибо за предостережение.~ */ GOTO 2
  IF ~~ THEN REPLY #18665 /* ~Вообще-то я путешествую в поисках приключений. Я здесь, чтобы помочь. Может, расскажешь, что происходит в этой местности?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.1
  SAY #18666 /* ~Всего тебе хорошего.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #18667 /* ~Сейчас нам нужны все, кто может держать оружие. Если хочешь узнать, куда идти, просто ступай на северо-запад. Там будут шахты. Эмерсон скажет тебе, что сейчас нет нужды в искателях приключений, но не слушай его. Нам необходимы все, кого мы сможем найти.~ */
  IF ~~ THEN REPLY #18670 /* ~Что-нибудь еще?~ */ GOTO 4
  IF ~~ THEN REPLY #18671 /* ~Спасибо за помощь.~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #18673 /* ~Ну, есть тут один сумасшедший парень. По-моему, он называет себя Призмом. Он делает скульптуру на склоне утеса. Думаю, он не в себе. Еще увидимся.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
