// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PILAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PILAR~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #15507 /* ~Если не желаешь угостить девушку выпивкой, скатертью дорога.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #15508 /* ~Ты путешественн<MANWOMAN>? Так сразу и не скажешь... Не знаю, куда ты направляешься, но если будешь во Вратах Балдура, держи ухо востро с Гелдехаром, старым гномом-священником. Он хитрее, чем старый змей. У него до сих пор находится мое старинное кольцо, которое я бы очень хотела вернуть. Кстати, если до тебя не дошло... это был намек.~ */
  IF ~~ THEN JOURNAL #15800 /* ~За кружкой пенистого пива в гостинице «Дружеская рука» полуэльфийка Пилар предупредила меня насчет Гелдехара, старого гнома-священника из Врат Балдура. У него до сих пор находится ее старинное кольцо, и она пообещала, что не останется в долгу, если я смогу вернуть ей это кольцо.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #15509 /* ~Спасибо за пиво, простофиля.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #15510 /* ~Уже довелось побывать во Вратах Балдура? Будь осторожнее с Гелдехаром, если встретишь его...~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15511 /* ~Благодарю за помощь! Позволь я надену это кольцо. Как давно это было...~ */
  IF ~~ THEN DO ~AddexperienceParty(100)
~ EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #15512 /* ~Отлично сработано. Вот, позволь дать тебе взамен другое кольцо.~ */
  IF ~~ THEN DO ~AddexperienceParty(500)
ReputationInc(1)
~ EXIT
END

IF ~  False()
~ THEN BEGIN 6 // from:
  SAY #15513 /* ~Что ж, прекрасно. Пусть тупость работает против тупицы.~ */
  IF ~~ THEN EXIT
END
