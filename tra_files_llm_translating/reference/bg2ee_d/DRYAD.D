// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRYAD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRYAD~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #694 /* ~I can't wait.~ */
  IF ~~ THEN REPLY #5005 /* ~Ray of Enfeeblement~ */ GOTO 3
  IF ~~ THEN REPLY #5006 /* ~Minor Spell Deflection~ */ GOTO 9
  IF ~~ THEN REPLY #5007 /* ~Spell Thrust~ */ DO ~SetGlobal("AskedDryad","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 9.1
  SAY #695 /* ~I did say he was a necromancer, didn't I? As I understand it, Lavok felt that tampering with the veil that separates life from death was his prerogative.~ [VALYGA52] */
  IF ~~ THEN REPLY #5008 /* ~Detect Illusion~ */ GOTO 11
  IF ~~ THEN REPLY #5010 /* ~Enchanted Weapon~ */ DO ~SetGlobal("AskedDryad","GLOBAL",2)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #696 /* ~The old family was, yes. They continued to practice Lavok's magics long after he left, but my particular branch was not interested in such pursuits.~ */
  IF ~~ THEN REPLY #5011 /* ~Secret Word~ */ GOTO 12
  IF ~~ THEN REPLY #5013 /* ~Minor Sequencer~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.0 9.0
  SAY #697 /* ~They left in disgust, watching from afar as the old family crumbled over the years. And then my family inherited what little of Lavok's fortune was left.~ */
  IF ~~ THEN JOURNAL #5014 /* ~A spectator and his chest are rarely parted

The spectator beholder seems determined to guard his chest, though he would admit that he guards the chest itself and not what's inside. That's all I could get out of him. Perhaps someone wiser could convince him to help us out.~ */ GOTO 13
END

IF ~~ THEN BEGIN 4 // from: 2.1 9.2
  SAY #699 /* ~~ */
  IF ~~ THEN DO ~SetGlobal("SPRITE_IS_DEADCDryad","GLOBAL",1)
EscapeArea()
~ JOURNAL #5017 /* ~Finding Irenicus in Hell

The demon I encountered has explained much. This plane was once the realm controlled by Bhaal, and my heritage means that I hold a certain amount of power over it. So does Irenicus, however, since he remains in possession of most of my soul. I don't quite understand, but the great doorway in this place "represents" the path to my own soul... the other piece that the mage holds. So long as Irenicus holds that piece, we are tethered... it is what drew me down here, and is the reason why neither of us is fully dead or alive.

By finding the Tears of Bhaal, I will be able to open the doorway and face Irenicus. And then, I suppose, I must take all of my soul back. What will happen then, I can only wonder.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #700 /* ~Before you know it, you've spent your life in the library, having never seen the light of day, never truly lived. Believe me, I know this only too well.~ */
  IF ~~ THEN EXTERN ~CALDO~ 10
END

IF ~Dead("Caldo")
Dead("Krumm")
Global("AskedDryad","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #701 /* ~Nalia, dearie, you remind me so much of Cletus Bifflelips, my second cousin, thrice removed. ~ [JANJAN59] */
  IF ~~ THEN DO ~GiveItem("POTN20",LastTalkedToBy)
AddexperienceParty(500)
ReputationInc(1)
EscapeAreaDestroy(5)
~ JOURNAL #16557 /* ~Finding Irenicus in Hell

I encountered a demon who told me that the two paths I see before me will both lead to the Tear of Bhaal... but that the path I take will affect another. It then summoned an innocent victim... someone completely unknown to me plucked unknowing from another place. I suppose the path I take will have a bearing directly on the man, and I will have to make a choice as to which way I go. But why? He says that the path to his left will require me to sacrifice for the innocent. If I go to his right, I will need not sacrifice anything.~ */ EXIT
END

IF ~Dead("Caldo")
Dead("Krumm")
Global("AskedDryad","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #702 /* ~You wouldn't think so, yet here we are. You see, Cletus had a propensity for bouts of violent projectile vomiting. We'd call him, Cletus the Room Clearer Bifflelips.~ */
  IF ~~ THEN DO ~GiveItem("POTN08",LastTalkedToBy)
AddexperienceParty(500)
ReputationInc(1)
EscapeAreaDestroy(5)
~ JOURNAL #16557 /* ~Finding Irenicus in Hell

I encountered a demon who told me that the two paths I see before me will both lead to the Tear of Bhaal... but that the path I take will affect another. It then summoned an innocent victim... someone completely unknown to me plucked unknowing from another place. I suppose the path I take will have a bearing directly on the man, and I will have to make a choice as to which way I go. But why? He says that the path to his left will require me to sacrifice for the innocent. If I go to his right, I will need not sacrifice anything.~ */ EXIT
END

IF ~Dead("Caldo")
Dead("Krumm")
Global("AskedDryad","GLOBAL",2)
~ THEN BEGIN 8 // from:
  SAY #703 /* ~Now just bear with me for a moment, Nalia. You see, it was after one such bout that Cletus, feeling quite ill, took a painful stroll down to the local witch-woman, in the vague hope that she might have a cure for his problem.~ */
  IF ~~ THEN DO ~GivePartyGold(20)
AddexperienceParty(300)
EscapeAreaDestroy(5)
~ JOURNAL #5017 /* ~Finding Irenicus in Hell

The demon I encountered has explained much. This plane was once the realm controlled by Bhaal, and my heritage means that I hold a certain amount of power over it. So does Irenicus, however, since he remains in possession of most of my soul. I don't quite understand, but the great doorway in this place "represents" the path to my own soul... the other piece that the mage holds. So long as Irenicus holds that piece, we are tethered... it is what drew me down here, and is the reason why neither of us is fully dead or alive.

By finding the Tears of Bhaal, I will be able to open the doorway and face Irenicus. And then, I suppose, I must take all of my soul back. What will happen then, I can only wonder.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.1
  SAY #5009 /* ~Hold Undead~ */
  IF ~~ THEN REPLY #5012 /* ~What have you to report?~ [ARAN10] */ GOTO 3
  IF ~~ THEN REPLY #5015 /* ~Teleport Field~ */ DO ~SetGlobal("AskedDryad","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #5016 /* ~Spider Spawn~ */ GOTO 4
END

IF ~~ THEN BEGIN 10 // from:
  SAY #5036 /* ~I think that goes without saying.~ [NALIA50] */
  IF ~~ THEN DO ~SetGlobal("SPRITE_IS_DEADCDryad","GLOBAL",1)
EscapeArea()
~ JOURNAL #5017 /* ~Finding Irenicus in Hell

The demon I encountered has explained much. This plane was once the realm controlled by Bhaal, and my heritage means that I hold a certain amount of power over it. So does Irenicus, however, since he remains in possession of most of my soul. I don't quite understand, but the great doorway in this place "represents" the path to my own soul... the other piece that the mage holds. So long as Irenicus holds that piece, we are tethered... it is what drew me down here, and is the reason why neither of us is fully dead or alive.

By finding the Tears of Bhaal, I will be able to open the doorway and face Irenicus. And then, I suppose, I must take all of my soul back. What will happen then, I can only wonder.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.0
  SAY #5037 /* ~If I had wanted your tutelage, surely I would have asked for it!~ */
  IF ~~ THEN JOURNAL #5014 /* ~A spectator and his chest are rarely parted

The spectator beholder seems determined to guard his chest, though he would admit that he guards the chest itself and not what's inside. That's all I could get out of him. Perhaps someone wiser could convince him to help us out.~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 2.0
  SAY #5038 /* ~I know, Yoshimo. I'm not angry with you, really... I'm just nervous. I would feel very guilty if I set off a trap by accident. ~ */
  IF ~~ THEN JOURNAL #5014 /* ~A spectator and his chest are rarely parted

The spectator beholder seems determined to guard his chest, though he would admit that he guards the chest itself and not what's inside. That's all I could get out of him. Perhaps someone wiser could convince him to help us out.~ */ GOTO 15
END

IF ~false()~ THEN BEGIN 13 // from: 3.0
  SAY #5039 /* ~I will try not to disappoint.~ */
  IF ~~ THEN DO ~MoveToPoint([3236.2157])
~ EXIT
END

IF ~false()~ THEN BEGIN 14 // from: 11.0
  SAY #5040 /* ~Tell me, how did you get into adventuring? It is a dangerous business, as you well know. Any one of us could die without even a moment's notice.~ [YOSHIM58] */
  IF ~~ THEN DO ~MoveToPoint([3236.2157])
~ EXIT
END

IF ~false()~ THEN BEGIN 15 // from: 12.0
  SAY #5041 /* ~I did not so much get into adventuring as it was forced upon me. ~ */
  IF ~~ THEN DO ~MoveToPoint([3236.2157])
~ EXIT
END
