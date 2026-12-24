// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFFMAD2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFFMAD2~

IF ~  Global("BD_BREAKING_CURFEW","BD0030",0)
~ THEN BEGIN 0 // from:
  SAY #61038 /* ~Здесь не на что смотреть. Иди своей дорогой. ~ */
  IF ~~ THEN EXTERN ~BDKIERAN~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #61055 /* ~Пламенный Кулак разберётся с этим. Ступай отсюда.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #61067 /* ~Да-да, верно. Пойдём, парни. Давайте лучше побьём какого-нибудь попрошайку. Его жизнь никого не заботит.~ */
  IF ~~ THEN DO ~SetGlobal("BD_BREAKING_CURFEW","BD0030",3)
ActionOverride("Flaming Fist XX",EscapeArea())
ActionOverride("Flaming Fist X1",EscapeArea())
ActionOverride("Flaming Fist X2",EscapeArea())
~ EXIT
END
