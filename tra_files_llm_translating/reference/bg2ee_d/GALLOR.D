// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GALLOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GALLOR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 15 11 10 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8593 /* ~If you aren't the owner, who is? I doubt they would appreciate you lounging in their home. ~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8595 /* ~Sod off. If you ain't got legal call to this place, then I'll come and go as I please.~ */
  IF ~~ THEN REPLY #8607 /* ~Haer'Dalis, I blame you for this damnably hummable song playing again and again in my head, over and over. You are really quite a marvelous tunesmith, not to mention a clever mimic and talented mime.~ [VICONI54] */ GOTO 2
  IF ~~ THEN REPLY #8608 /* ~Viconia, do you truly think that because you are bewitching in appearance and have the throaty voice of the most expensive courtesan in King Wingding's House of Earthly delights...~ [HAERDA45] */ GOTO 3
  IF ~~ THEN REPLY #8609 /* ~Men better than you have walked across lava to kiss a dog who's licked my hand, actor.~ */ GOTO 5
  IF ~Global("HelpCharleston","GLOBAL",0)
~ THEN REPLY #8610 /* ~Valygar, do you realize you have twigs in your hair? Dirt under your fingernails and mud on your boots? You're a filthy mess. Ha! How can I be discreet? Take a bath.~ [VICONI46] */ GOTO 6
  IF ~Global("HelpCharleston","GLOBAL",1)
~ THEN REPLY #8625 /* ~This Fennecia certainly claims to know a lot about this place.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0 4.0 5.0
  SAY #8596 /* ~I'd say he'd have no business knowin' me. Fennecia says the cadder left his wife to rot and took off. I's just a gutterlad, but I knows duty to family!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 5.1
  SAY #8597 /* ~My mistress of the Gray Wastes is not deserving of her reputation. There are no hatreds too petty, Keldorn, as to compel forgiveness. And as I'm certain you're well aware, all pains are hidden.~ [VICONI52] */
  IF ~~ THEN REPLY #8611 /* ~And your point, Viconia? We're all filthy. We're all unwashed and tired and hungry. Shut up and tell someone who cares.~ [VALYGA44] */ GOTO 2
  IF ~~ THEN REPLY #8612 /* ~Fennecia? Who is she and where can I find her? I would like to speak with her.~ */ GOTO 5
  IF ~~ THEN REPLY #8613 /* ~What would this Fennecia know? Maybe the man just had important duties to take care of.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #8598 /* ~Shows what you know. He ran out on this place, wife and all! Fennecia says he's livin' in the woods now! I's on the street, but I still knows where my family be.~ */
  IF ~~ THEN REPLY #8614 /* ~I bet you do. You look to be a real provider. ~ */ GOTO 2
  IF ~~ THEN REPLY #8615 /* ~Fennecia? Should I know that name? What link does she have to this place?~ */ GOTO 6
  IF ~~ THEN REPLY #8616 /* ~What would this Fennecia know? Who does she claim to be?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.2 3.1 4.2
  SAY #8599 /* ~Stay your hostility, paladin. I seek no conflict with you or your order. I've witnessed your sargh and streeaka firsthand. My humblest apologies, suliss.~ */
  IF ~~ THEN REPLY #8617 /* ~It must be crushing to your flimsy spirit that once you soared with eagles on wings crafted by angels and now you're but a sad urchin, covered in dust of an earth you once rode wind above.~ [VICONI55] */ GOTO 2
  IF ~~ THEN REPLY #8618 /* ~Yes, you look like a real family man here in your filth and poverty.~ */ GOTO 3
  IF ~Global("HelpCharleston","GLOBAL",0)
~ THEN REPLY #8619 /* ~Who is this Fennecia? Can I speak with her?~ */ GOTO 6
  IF ~Global("HelpCharleston","GLOBAL",1)
~ THEN REPLY #8626 /* ~You look especially qualified to judge a man's worth to his family.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 1.3 4.1 5.2
  SAY #8600 /* ~Come and go... just like the owner. 'Cept he never come back. Some kinda nature freak, loved his animals more than his family, Fennecia says.~ */
  IF ~~ THEN DO ~SetGlobal("HelpGallor","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.4 5.3
  SAY #8601 /* ~Add another slight to the Order and you'll not reckon her secrets in the world of the living. Do you understand me, witch? Not a word in my direction. EVER.~ */
  IF ~~ THEN DO ~SetGlobal("HelpGallor","GLOBAL",1)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 15 11 10 even though they appear after this state */
~NumDeadLT("CharleDig",6)
!Dead("Charleston")
Global("HelpGallor","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #8602 /* ~Tree-hugger, I've a question for you: "If a tree falls in the forest, does anybody care?"~ [VICONI53] */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 15 11 10 even though they appear after this state */
~NumDeadGT("CharleDig",5)
Dead("Charleston")
PartyHasItem("MISC48")
Global("HelpGallor","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #8603 /* ~You've a nerve, Viconia. Anger and pain is your home, and a woeful, cold place it must be. My brothers celebrate life, renewal, seasons, the parliament of trees, and the splendor of nature's bounty.~ [CERND45] */
  IF ~~ THEN DO ~GiveGoldForce(900)
SetGlobal("HelpGallor","GLOBAL",2)
TakePartyItem("MISC48")
ReputationInc(-2)
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #9021 /* ~Come now, it wouldn't do for you to keep us here. Your master is waiting for us. Get Deril and be quick about it. You know how he loves company.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 11 // from:
  SAY #9022 /* ~You will move your carcass and get Deril right quick. I will not wait a second longer than I have to! I'd hate to ruin his carpets with your sorry lifeblood!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 15 even though they appear after this state */
~NumDeadGT("CharleDig",5)
Dead("Charleston")
!PartyHasItem("MISC48")
Global("HelpGallor","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #1186 /* ~That would solve nothing, and would abandon Imoen to her fate. No, if we were captured before, then we can be captured again, so we must secure ourselves here.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #14377 /* ~I was just on my way out, thank you.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #14378 /* ~I was just on my way out, thank you.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #2 ~False()~ THEN BEGIN 15 // from:
  SAY #14379 /* ~I would offer to put ye up if I could, but I've a full house. 'Tis a dismal place, but ye could always stay at the Copper Coronet. Rooms there are cheap enough, I hear.~ */
  IF ~~ THEN DO ~~ EXIT
END
