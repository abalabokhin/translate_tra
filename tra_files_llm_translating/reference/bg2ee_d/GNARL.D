// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GNARL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GNARL~

IF ~NumTimesTalkedTo(0)
!Dead("Hairtooth")
~ THEN BEGIN 0 // from:
  SAY #683 /* ~The character will not rush into combat. If an enemy attacks the character, <PRO_HESHE> will defend <PRO_HIMHER>self, preferring ranged weapons over melee. (<script>)~ */
  IF ~~ THEN EXTERN ~HAIRTO~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #684 /* ~PASSIVE :~ */
  IF ~PartyGoldGT(99)
~ THEN REPLY #6982 /* ~Blasted Netherese sense of humor! No doubt this is why they all went extinct so long ago! Shut up! Shut up, I say!~ */ DO ~TakePartyGold(100)
~ GOTO 3
  IF ~~ THEN REPLY #6983 /* ~No! No! My moment of greatest need! I plead you remain! I beg of you! Sweet merciful warriors! Virtuous crusaders! Clever cutpurses! Please!~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #685 /* ~RANGED :~ */
  IF ~~ THEN EXTERN ~HAIRTO~ 5
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #686 /* ~The character will attack any enemy when <PRO_HESHE> sees them with the missile weapon <PRO_HESHE> is most proficient with. The character will try to keep <PRO_HISHER> distance from enemies, but if <PRO_HESHE>'s attacked in melee combat, <PRO_HESHE> will switch to a melee weapon. (<script>)~ */
  IF ~~ THEN DO ~AddexperienceParty(250)
~ EXTERN ~HAIRTO~ 3
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #687 /* ~So, Valygar, how do you like being a ranger?~ [JANJAN47] */
  IF ~~ THEN EXTERN ~HAIRTO~ 4
END

IF ~True()
~ THEN BEGIN 5 // from:
  SAY #6987 /* ~Such a temperament! Fire in her belly and not afraid to spit in an eye! It reminds me of the fighting women of my homeland! Ah, sweet lady, you bring me tears.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
