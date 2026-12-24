// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDM07.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDM07~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #50247 /* ~Она может одурачена, но она не глупа. Она начинает подозревать, я хочу сказать.~ */
  IF ~~ THEN EXTERN ~BDDM08~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #50250 /* ~Постой... что-то тут не так.~ */
  IF ~~ THEN REPLY #50251 /* ~И не только что-то, мерзость. Но ненадолго.~ */ EXTERN ~BDDM08~ 1
  IF ~~ THEN REPLY #50252 /* ~Да здравствует Каэлар, Сияющая Леди.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #50253 /* ~Не бери в голову, брат.~ */ GOTO 2
  IF ~  !CheckStatGT(Player1,17,CHR)
~ THEN REPLY #50253 /* ~Не бери в голову, брат.~ */ EXTERN ~BDDM08~ 1
  IF ~~ THEN REPLY #50255 /* ~Отойди в сторону, маг. Отойди в сторону или будешь отолкнут в сторону.~ */ EXTERN ~BDDM08~ 1
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #50258 /* ~Как проходит работа?~ */
  IF ~~ THEN REPLY #50259 /* ~Достаточно хорошо.~ */ GOTO 5
  IF ~~ THEN REPLY #50260 /* ~Взгляни сам. Меня ждут в другом месте.~ */ GOTO 3
  IF ~  Global("BDSDD350_SACRIFICE","GLOBAL",1)
~ THEN REPLY #50262 /* ~Наша армия пустоты растёт с каждой минутой.~ */ GOTO 5
  IF ~~ THEN REPLY #50263 /* ~До сих пор шло без каких-либо проблем, но у меня плохое предчувствие, что скоро этому придёт конец...~ */ EXTERN ~BDDM08~ 1
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #50268 /* ~Конечно, конечно. Иди своей дорогой, мы не будем задерживать тебя.~ */
  IF ~~ THEN DO ~ActionOverride("bddm08",EscapeArea())
ActionOverride("bddm09",EscapeArea())
CreateVisualEffectObject("spsdimpa","bdhalata")
ActionOverride("bdhalata",DestroySelf())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #50269 /* ~Что ж. Я должен признать, что эти слова, я никогда не думал, что услышу в этом месте. Кто ты?~ */
  IF ~~ THEN EXTERN ~BDDM08~ 1
END

IF ~~ THEN BEGIN 5 // from: 2.0 2.2
  SAY #50270 /* ~Керриун должна быть довольна собой. Иди своей дорогой. Мы не будем задерживать тебя.~ */
  IF ~~ THEN DO ~ActionOverride("bddm08",EscapeArea())
ActionOverride("bddm09",EscapeArea())
CreateVisualEffectObject("spsdimpa","bdhalata")
ActionOverride("bdhalata",DestroySelf())
EscapeArea()
~ EXIT
END
