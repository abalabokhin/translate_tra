// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FERGUS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FERGUS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15265 /* ~Prelate Wessalen~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~NumTimesTalkedTo(0)~ THEN BEGIN 1 // from:
  SAY #15269 /* ~I'm afraid I can't afford to help you out, Garoll.~ */
  IF ~~ THEN DO ~SetGlobal("FERGUS1","GLOBAL",1)
~ JOURNAL #15784 /* ~Drizzt Do'Urden joins the fight

I encountered the famed ranger, Drizzt Do'Urden, and several of his companions on the way back from the Forest of Tethir. I managed to get him to agree to join in my fight against Bodhi. He will meet me in the catacombs beneath the Graveyard District when I am ready to face the vampire.~ */ EXIT
END

IF WEIGHT #2 ~False()~ THEN BEGIN 2 // from:
  SAY #15273 /* ~I'm friendly enough, when I choose to be. One can't be too careful when meeting strangers.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~Global("FERGUS1","GLOBAL",1)
PartyHasItem("RING16")
~ THEN BEGIN 3 // from:
  SAY #15274 /* ~Well, I can't help you out there. Excuse me.~ */
  IF ~~ THEN DO ~TakePartyItem("RING16")
SetGlobal("FERGUS1","GLOBAL",2)
AddexperienceParty(800)
ReputationInc(1)
~ EXIT
END

IF WEIGHT #4 ~False()
~ THEN BEGIN 4 // from:
  SAY #15282 /* ~Lehtinan, you servsh all thosh who have coin aplenty, aye? He 'as grippersh in th' back, I hearsh, to wagersh on. A real fightsh, wish blood an' all!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 even though they appear after this state */
~True()
~ THEN BEGIN 5 // from:
  SAY #15283 /* ~(Garoll! Be wary!)~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~Global("FERGUS1","GLOBAL",2)~ THEN BEGIN 6 // from:
  SAY #15284 /* ~Err, oh, aye. Mayhapsh ye should be ashkin' Lehtinan for yourshelf, if 'at's whatsh ye be wantin'. *burp* I 'ave little enough coin myshelf to 'ave ever indulged.~ */
  IF ~~ THEN EXIT
END
