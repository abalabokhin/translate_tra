// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CAUTER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CAUTER~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19261 /* ~Эй, ты воите<SONDAUGHTER>, волшебн<MANWOMAN> или охотн<MANWOMAN> за всякими монстрами, а?~ */
  IF ~~ THEN REPLY #19262 /* ~Не важно, владею ли я оружием или магией, но на моем счету далеко не один, и не два убитых монстра. А почему ты спрашиваешь?~ */ GOTO 1
  IF ~~ THEN REPLY #19263 /* ~Нет, сэр, я просто путешествую, прихватив в дорогу оружие.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19264 /* ~Дороги усеяны бандитами всех видов и мастей, но хуже всего эти чудовищные хобгоблины! Сделай нам всем одолжение, вспори им брюхо!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19265 /* ~Мы все путешествуем, но немногие так хорошо вооружены, как ты. Да, именно поэтому я и остаюсь в безопасных пределах этого города и не осмеливаюсь выходить так далеко, как ты. Доброго тебе пути, и убивай этих долбаных бандитов там, где встретишь!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #19266 /* ~Долбаные бандиты заставляют меня отсиживаться за этими проклятыми стенами, когда мне уже пора уезжать.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
