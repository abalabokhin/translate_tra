// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : UTOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~UTOR~

IF ~~ THEN BEGIN 0 // from:
  SAY #3242 /* ~О, от меня тебе никакой пользы не будет. Я буду сидеть тут с моими блестяшками и смотреть, как они сверкают.~ */
  IF ~~ THEN REPLY #3243 /* ~Эм... что тебе известно о пропавших?~ */ GOTO 1
  IF ~~ THEN REPLY #3244 /* ~Где ты был, когда исчезла последняя жертва?~ */ GOTO 2
  IF ~~ THEN REPLY #3245 /* ~Спасибо за твою, э-э... помощь. До свидания.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.2
  SAY #3246 /* ~Я знаю, мои блестяшки сверкают. Мне их друзья подарили. Друзья, они ушли и не вернулись. Мне грустно, но они сверкают, и мне хорошо.~ */
  IF ~~ THEN REPLY #3252 /* ~Спасибо за твою, э-э... помощь. До свидания.~ */ GOTO 3
  IF ~~ THEN REPLY #3253 /* ~Где ты был, когда исчезла последняя жертва?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #3247 /* ~О! Я помню! Всюду темно, а остроконечные звезды сияли в моих блестяшках. Друзья провели здесь одну ночь и ушли следующей. Другой друг их увел.~ */
  IF ~~ THEN REPLY #3249 /* ~Другой друг? Что еще за другой друг?~ */ GOTO 3
  IF ~~ THEN REPLY #3250 /* ~Спасибо за твою, э-э... помощь. До свидания.~ */ GOTO 3
  IF ~~ THEN REPLY #3251 /* ~Эм... что тебе известно о пропавших?~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.0 2.0 2.1
  SAY #3248 /* ~Я не люблю грустные разговоры. Я пойду, посижу с моими блестяшками.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8738 /* ~С тобой приятно дружить. Мне нравится твой нос, он милый.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8739 /* ~Я не хочу сейчас разговаривать. Я пойду, посижу с моими блестяшками.~ */
  IF ~~ THEN EXIT
END
