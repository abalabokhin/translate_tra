// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : URCHIN1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~URCHIN1~

IF ~See("Viconia")
InParty("Viconia")
RandomNum(2,1)
Global("urchin1viconia","AR0400",0)
~ THEN BEGIN 0 // from:
  SAY #14218 /* ~Look, look! Tha' elven lady has all black skin! Did somebody set ye on fire, elf lady?~ */
  IF ~~ THEN DO ~SetGlobal("urchin1viconia","AR0400",1)~ EXIT
END

IF ~See("Mazzy")
InParty("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
RandomNum(2,2)
Global("urchin1mazzy","AR0400",0)
~ THEN BEGIN 1 // from:
  SAY #14469 /* ~Wow, this hairy lady's no taller than me!~ */
  IF ~~ THEN DO ~SetGlobal("urchin1mazzy","AR0400",1)~ EXTERN ~MAZZYJ~ 64
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14227 /* ~Eeek! The hairy lady's scaring me!~ */
  IF ~~ THEN EXIT
END

IF ~See("Korgan")
InParty("Korgan")
!StateCheck("Korgan",STATE_SLEEPING)
RandomNum(2,1)
Global("urchin1korgan","AR0400",0)~ THEN BEGIN 3 // from:
  SAY #14231 /* ~Ye sure are an ugly dwarf. Ye stink, too. Don' dwarves take their baths?~ */
  IF ~~ THEN DO ~SetGlobal("urchin1korgan","AR0400",1)~ EXTERN ~KORGANJ~ 13
END

IF ~RandomNum(4,1)~ THEN BEGIN 4 // from:
  SAY #14304 /* ~Me pa warned me o' people like you!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)~ THEN BEGIN 5 // from:
  SAY #14325 /* ~Me pa says ye must liquor yer boots before ye travel, aye?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)~ THEN BEGIN 6 // from:
  SAY #14282 /* ~Thhhhppppt! Nyah nyah!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
See("urchin2")
!Dead("urchin2")
!StateCheck("urchin2",STATE_SLEEPING)~ THEN BEGIN 7 // from:
  SAY #14470 /* ~They is always takin' people from here to th' Coronet. I saws 'em do it once, an' they had 'em all in chains, they did.~ */
  IF ~~ THEN EXTERN ~URCHIN2~ 6
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14472 /* ~I am not! They does it late at night, they does! Right from 'ere! I was playin' and I saw it!~ */
  IF ~~ THEN EXTERN ~URCHIN2~ 7
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14474 /* ~How should I knows, aye? Maybe ol' Lehtinan puts 'em in 'is 'ouse special, he does! Hah!~ */
  IF ~~ THEN EXTERN ~URCHIN2~ 8
END
