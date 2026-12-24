// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPETR05.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPETR05~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #56620 /* ~В камне было так тихо... и мирно. Но ужасно. Пожалуйста, позволь мне вознаградить тебя. Я только хотела бы дать больше.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
IncrementGlobal("BD_PET_SAVED","MYAREA",1)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #56621 /* ~Мир теперь кажется мне таким ярким и шумным.~ */
  IF ~~ THEN EXIT
END
