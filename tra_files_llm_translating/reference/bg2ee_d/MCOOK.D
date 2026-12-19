// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MCOOK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MCOOK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #3377 /* ~The final battle with Bodhi

Bodhi has turned Aerie into a vampire! Or... or very nearly. The process may not have been completed in the short time Bodhi has had her. Hopefully, something can be done or I will have lost her. Perhaps the elven war sage might know some way of restoration... or Elhan...~ */
  IF ~~ THEN EXTERN ~FECOOK~ 0
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #7080 /* ~Righteous Magic
(Alteration)

Level: 5
Sphere: Combat 
Range: 0
Duration: 1 round/level 
Casting Time: 9 
Area of Effect: The caster 
Saving Throw: None 

This is a powerful combat spell that enhances the priest's physical prowess, transforming <PRO_HIMHER> into a juggernaut of destruction. The effect adds 1 temporary Hit Point per level of the caster, adds 1 point of Strength every 3 levels of the caster (to a maximum of 25), and causes every successful hit to inflict maximum damage. The effects last for the duration of the spell or until dispelled.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 2 // from:
  SAY #9187 /* ~Aye, parrot, aye... 'Tis because they're all trying to sell me something!~ [HAERDA64] */
  IF ~~ THEN EXIT
END
