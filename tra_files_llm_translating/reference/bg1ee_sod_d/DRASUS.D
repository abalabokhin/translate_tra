// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DRASUS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DRASUS~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17924 /* ~Вытаскивай свои кинжалы и заклинания, посмотрим, кто кого! Не стоило тебе переходить дорогу нашим нанимателям, так что дальше ты уже не пройдешь, <GIRLBOY>. Я должен был догадаться, что всякие лентяи, по типу охотников за головами, не справятся с этим заданием. Я всегда говорил, никогда не нужно доверять этому второсортному сброду!~ */
  IF ~~ THEN REPLY #17925 /* ~Тебе лучше отступить, если не хочешь проблем!~ */ GOTO 1
  IF ~~ THEN REPLY #17926 /* ~А хочешь знать, что я всегда говорю? «Всегда убивай болтливых», — вот что я всегда говорю.~ */ GOTO 2
  IF ~~ THEN REPLY #17927 /* ~Думаю, ты будешь не против обсудить это? Нет смысла в кровопролитии.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #17928 /* ~Я прекрасно знаю, чего хочу! Мы собираемся убить тебя и получить большую кучу золота. Я бы даже сказал, что это будет отлично. Мои ребята тоже считают, что это будет отлично. И твое мнение не в счет!~ */
  IF ~~ THEN DO ~ActionOverride("REZDAN",Enemy())
ActionOverride("KYSUS",Enemy())
ActionOverride("GENTHORE",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #17929 /* ~ХА! Неплохо сказано! Я сделаю из твоей головы куклу и заставлю ее повторять эти слова снова и снова, пока мы будем упиваться медовухой! Жизнь прекрасна, знаешь ли?~ */
  IF ~~ THEN DO ~ActionOverride("REZDAN",Enemy())
ActionOverride("KYSUS",Enemy())
ActionOverride("GENTHORE",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #17930 /* ~Нет смысла проливать кровь? Да кровопролитие просто необходимо! Мы ждали этого весь день! Ты слишком умело сражаешься, и поэтому мы здесь, чтобы остановить тебя. Ты же не думаешь, что нас позвали давить клопов, верно?~ */
  IF ~~ THEN DO ~ActionOverride("REZDAN",Enemy())
ActionOverride("KYSUS",Enemy())
ActionOverride("GENTHORE",Enemy())
Enemy()
~ EXIT
END
