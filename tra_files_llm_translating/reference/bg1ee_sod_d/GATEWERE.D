// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GATEWERE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GATEWERE~

IF ~  Global("Kaishas1","GLOBAL",0)
!Dead("karoug")
~ THEN BEGIN 0 // from:
  SAY #21184 /* ~Не слишком разумно уходить без разрешения нашей предводительницы.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27052 /* ~Таинственный остров
Местные жители советуют мне сначала поговорить с их предводительницей, прежде чем бродить в округе.~ */ EXIT
END

IF ~  Global("Kaishas1","GLOBAL",1)
!Dead("karoug")
~ THEN BEGIN 1 // from:
  SAY #21185 /* ~Удачи, <GIRLBOY>. Пусть эти волкоподобные твари падут, как травинки под твоей косой. Когда вернешься в деревню, я буду здесь же, чтобы поприветствовать тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("Kaishas1","GLOBAL",1)
Dead("karoug")
~ THEN BEGIN 2 // from:
  SAY #21186 /* ~Приветствую тебя, победите<SONDAUGHTER> волкоподобных тварей! Мои обязанности здесь больше не нужны. Теперь ворота всегда будут открыты!~ */
  IF ~~ THEN EXIT
END
