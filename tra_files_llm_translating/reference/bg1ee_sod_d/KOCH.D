// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KOCH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KOCH~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #14298 /* ~Удаление одного из членов группы. От кого именно необходимо избавиться?~ */
  IF ~~ THEN REPLY #14299 /* ~Киван~ */ EXTERN ~KIVAN~ 12
  IF ~~ THEN REPLY #14300 /* ~Киван~ */ EXTERN ~KIVAN~ 11
  IF ~~ THEN REPLY #14301 /* ~Алора~ */ EXTERN ~ALORA~ 13
  IF ~~ THEN REPLY #14302 /* ~Алора~ */ EXTERN ~ALORA~ 14
  IF ~~ THEN REPLY #14303 /* ~Минск~ */ EXTERN ~MINSC~ 17
  IF ~~ THEN REPLY #14304 /* ~Минск~ */ EXTERN ~MINSC~ 16
  IF ~~ THEN REPLY #14305 /* ~Динахейр~ */ EXTERN ~DYNAHE~ 29
  IF ~~ THEN REPLY #14306 /* ~Динахейр~ */ EXTERN ~DYNAHE~ 31
  IF ~~ THEN REPLY #14307 /* ~Йеслик~ */ EXTERN ~YESLIC~ 7
  IF ~~ THEN REPLY #14308 /* ~Йеслик~ */ EXTERN ~YESLIC~ 8
  IF ~~ THEN REPLY #14310 /* ~Коран~ */ EXTERN ~CORAN~ 15
  IF ~~ THEN REPLY #14311 /* ~Коран~ */ EXTERN ~CORAN~ 16
  IF ~~ THEN REPLY #14312 /* ~Аянтис~ */ EXTERN ~AJANTI~ 10
  IF ~~ THEN REPLY #14313 /* ~Аянтис~ */ EXTERN ~AJANTI~ 11
  IF ~~ THEN REPLY #14314 /* ~Кхалид~ */ EXIT
  IF ~~ THEN REPLY #14315 /* ~Кхалид~ */ EXIT
  IF ~~ THEN REPLY #14316 /* ~Джахейра~ */ EXIT
  IF ~~ THEN REPLY #14317 /* ~Джахейра~ */ EXIT
  IF ~~ THEN REPLY #14318 /* ~Гаррик~ */ EXTERN ~GARRIC~ 12
  IF ~~ THEN REPLY #14319 /* ~Гаррик~ */ EXTERN ~GARRIC~ 13
  IF ~~ THEN REPLY #14320 /* ~Сафана~ */ EXTERN ~SAFANA~ 15
  IF ~~ THEN REPLY #14321 /* ~Сафана~ */ EXTERN ~SAFANA~ 16
  IF ~~ THEN REPLY #14322 /* ~Фалдорн~ */ EXTERN ~FALDOR~ 7
  IF ~~ THEN REPLY #14323 /* ~Фалдорн~ */ EXTERN ~FALDOR~ 8
  IF ~~ THEN REPLY #14324 /* ~Бранвен~ */ EXTERN ~BRANWE~ 5
  IF ~~ THEN REPLY #14325 /* ~Бранвен~ */ EXTERN ~BRANWE~ 6
  IF ~~ THEN REPLY #14326 /* ~Квейл~ */ EXTERN ~QUAYLE~ 8
  IF ~~ THEN REPLY #14327 /* ~Квейл~ */ EXTERN ~QUAYLE~ 9
  IF ~~ THEN REPLY #14328 /* ~Ксан~ */ EXTERN ~XAN~ 9
  IF ~~ THEN REPLY #14329 /* ~Ксан~ */ EXTERN ~XAN~ 10
  IF ~~ THEN REPLY #14330 /* ~Ски~ */ EXIT
  IF ~~ THEN REPLY #14331 /* ~Ски~ */ EXIT
  IF ~~ THEN REPLY #14332 /* ~Элдот~ */ EXIT
  IF ~~ THEN REPLY #14333 /* ~Элдот~ */ EXIT
  IF ~~ THEN REPLY #14334 /* ~Кзар~ */ EXIT
  IF ~~ THEN REPLY #14335 /* ~Кзар~ */ EXIT
  IF ~~ THEN REPLY #14336 /* ~Монтарон~ */ EXIT
  IF ~~ THEN REPLY #14337 /* ~Монтарон~ */ EXIT
  IF ~~ THEN REPLY #14338 /* ~Тиакс~ */ EXTERN ~TIAX~ 9
  IF ~~ THEN REPLY #14339 /* ~Тиакс~ */ EXTERN ~TIAX~ 10
  IF ~~ THEN REPLY #14340 /* ~Кагайн~ */ EXTERN ~KAGAIN~ 13
  IF ~~ THEN REPLY #14341 /* ~Кагайн~ */ EXTERN ~KAGAIN~ 14
  IF ~~ THEN REPLY #14342 /* ~Шар-Тил~ */ EXTERN ~SHARTE~ 15
  IF ~~ THEN REPLY #14343 /* ~Шар-Тил~ */ EXTERN ~SHARTE~ 16
  IF ~~ THEN REPLY #14344 /* ~Эдвин~ */ EXIT
  IF ~~ THEN REPLY #14350 /* ~Эдвин~ */ EXIT
  IF ~~ THEN REPLY #14351 /* ~Викония~ */ EXTERN ~VICONI~ 12
  IF ~~ THEN REPLY #14352 /* ~Викония~ */ EXTERN ~VICONI~ 13
END
