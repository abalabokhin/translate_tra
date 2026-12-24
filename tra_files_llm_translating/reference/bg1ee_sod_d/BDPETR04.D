// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPETR04.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPETR04~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #56617 /* ~Спасибо, что освободил меня, незнакомец. Я бы хотел поблагодарить тебя, но Освободительный поход отнял всё, что у меня было, так что просто спасибо за это. Надеюсь, это что-то для тебя значит... а для меня значит очень многое.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
IncrementGlobal("BD_PET_SAVED","MYAREA",1)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #56618 /* ~Рад видеть тебя снова, друг.~ */
  IF ~~ THEN EXIT
END
