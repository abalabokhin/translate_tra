// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VALYG25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VALYG25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #65918 /* ~<CHARNAME> has brought me no pain, spirit. Quite the contrary.~ */
  IF ~~ THEN EXTERN ~HGWRA01~ 24
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66029 /* ~N-no! No, I... I can't accept this! I won't go through this again! <CHARNAME>, please... make it stop! I can't bear this!~ */
  IF ~~ THEN REPLY #66030 /* ~Gorion, stop this! He doesn't deserve this!~ */ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #66031 /* ~Enough! I won't let this continue!~ */ EXTERN ~HGWRA01~ 25
  IF ~CheckStatGT(Player1,16,WIS)~ THEN REPLY #66032 /* ~Don't believe it, Valygar! It's a lie!~ */ EXTERN ~HGWRA01~ 25
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67930 /* ~You wish to face the taint of Bhaal forever? It will eat away at you... if you do not embrace it willingly. Make your own destiny would be my advice... do not rest in your sire's shadow.~ [VALY2517] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68007 /* ~So the time of your victory has finally arrived... and now you must decide whether to leave this world and your mortality behind forever. Not a simple decision, <CHARNAME>. Or is it?~ */
  IF ~~ THEN REPLY #68008 /* ~What do you think I should do, Valygar?~ */ GOTO 4
  IF ~~ THEN REPLY #68009 /* ~I don't want to leave you behind, Valygar. I love you.~ */ GOTO 9
  IF ~~ THEN REPLY #68010 /* ~I'm sorry. I feel I have to see this through. I have to accept my birthright.~ */ GOTO 10
  IF ~~ THEN REPLY #68011 /* ~No, it isn't that simple at all.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.3
  SAY #68012 /* ~I'm not very qualified to advise you, <CHARNAME>. I've never been very comfortable with power. The thought of attracting the attention of other gods, some who might be jealous, would not sit very well with me.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 9.0 10.0
  SAY #68013 /* ~But I know that you'll make the best decision. You always have in the past, and I trust that you always will in the future. You laugh at me for such confidence, but I believe it. You are unique beyond anyone I have ever encountered.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #68014 /* ~If you stay with me, I can only offer the solace of my company. I would love to continue our journeys together... there is much that we could still do, many places we could go.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #68015 /* ~But if you leave, that doesn't mean I will love you any less, <CHARNAME>. I will remember you, and hope that the power you gain will make you happy.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #68016 /* ~If you've taught me anything, it's that power isn't something to always fear. I only hope that the life you choose isn't one you regret. As for me... our time together has been worth everything.~ */
  IF ~~ THEN EXTERN ~FINSOL01~ 28
END

IF ~~ THEN BEGIN 9 // from: 3.1
  SAY #68017 /* ~I love you as well. I wouldn't blame you for not wanting the power and the taint of your sire... but I would ask you to reconsider if you were to refuse it simply to remain with me, <CHARNAME>.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 10 // from: 3.2
  SAY #68018 /* ~Truly? I could not see myself deciding the same. To attract the attention of the gods with such power would not sit well with me, although the idea of exploring the planes is attractive, I'll admit.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 11 // from:
  SAY #68074 /* ~Then this is goodbye, <CHARNAME>. I wish you well, my love. With luck, we will meet again.~ */
  IF ~~ THEN EXTERN ~FINSOL01~ 33
END

IF ~~ THEN BEGIN 12 // from:
  SAY #68075 /* ~You... will stay a mortal, after all of this? Then I cannot wait for our journey to begin, my love. Our new future awaits.~ */
  IF ~~ THEN EXTERN ~FINSOL01~ 33
END

IF ~~ THEN BEGIN 13 // from:
  SAY #70416 /* ~Just another wizard lusting after power... and not caring who gets killed in the process. I've seen this far too often to be surprised anymore—but it still disgusts me!~ */
  IF ~~ THEN EXTERN ~GORAPR~ 11
END

IF ~~ THEN BEGIN 14 // from:
  SAY #70433 /* ~Save your story, Jan. Now is the time to let our blades speak for us.~ */
  IF ~~ THEN EXTERN ~JAN25J~ 14
END

IF ~~ THEN BEGIN 15 // from:
  SAY #70485 /* ~Well, if he can carry his weight in battle as well as he looks, I have no problem with it. Let's just go... this *place* worries me far more than this Sarevok of yours.~ */
  IF ~True()~ THEN EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 5
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 6
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEI25J~ 30
END

IF ~~ THEN BEGIN 16 // from:
  SAY #70514 /* ~Very helpful now, Imoen. Perhaps you could have expressed your keen intuition a little earlier.~ */
  IF ~~ THEN EXTERN ~IMOEN25J~ 28
END

IF ~~ THEN BEGIN 17 // from:
  SAY #70529 /* ~You abused us sorely, priest. You sent us in as your sacrificial lambs and didn't even warn us. I would not be surprised if <CHARNAME> ended your life as a result.~ */
  IF ~~ THEN EXTERN ~GORODR1~ 36
END

IF ~~ THEN BEGIN 18 // from:
  SAY #70560 /* ~It figures. Crocodile tears. Let's tear that useless thing from her chest again and be done with it!~ */
  IF ~~ THEN EXTERN ~HGNYA01~ 30
END

IF ~~ THEN BEGIN 19 // from:
  SAY #71639 /* ~I would prefer that you not mention me at all, writer. Not that you'll listen. You rumormongers never do.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 20 // from:
  SAY #72358 /* ~I've put up with a lot, <CHARNAME>... but you murdering this innocent woman is too much! I won't just stand by and watch it happen! Any who are foes of evil, join your blades to mine!~ */
  IF ~~ THEN DO ~ActionOverride("Keldorn",LeaveParty())
ActionOverride("Keldorn",Enemy())
ActionOverride("Mazzy",LeaveParty())
ActionOverride("Mazzy",Enemy())
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",Enemy())
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",Enemy())
ActionOverride("Valygar",LeaveParty())
ActionOverride("Valygar",Enemy())~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #72446 /* ~This just proves what I've said all along... the only good wizard is a dead wizard.~ */
  IF ~~ THEN EXTERN ~SARKIS01~ 26
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 11
END

IF ~~ THEN BEGIN 22 // from:
  SAY #72449 /* ~I don't mind slaying this wizard, but the idea of slaughtering the countess in cold blood churns my stomach.~ */
  IF ~~ THEN EXTERN ~SARKIS01~ 34
  IF ~IsValidForPartyDialog("Keldorn")
~ THEN EXTERN ~KELDO25J~ 15
  IF ~IsValidForPartyDialog("Mazzy")
~ THEN EXTERN ~MAZZY25J~ 10
  IF ~IsValidForPartyDialog("Jaheira")
~ THEN EXTERN ~JAHEI25J~ 42
  IF ~  IfValidForPartyDialogue("Anomen")
Alignment("Anomen",MASK_GOOD)
~ THEN EXTERN ~ANOME25J~ 36
END

IF ~~ THEN BEGIN 23 // from:
  SAY #72574 /* ~Another wizard who cares nothing about the consequences of his mad experiments on the rest of the world. Am I the only one not surprised by this?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",17)
~ THEN BEGIN 24 // from:
  SAY #83159 /* ~I'm damned if I'll meet my end here in this plane of dark magic.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",18)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
~ EXIT
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~HAERD25J~ 16
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 17
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~AERIE25J~ 36
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~JAN25J~ 20
END

IF ~~ THEN BEGIN 25 // from:
  SAY #83266 /* ~As am I. Let us leave this place, and find another where magic doesn't foul my nose and tongue.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 156
END

IF ~~ THEN BEGIN 26 // from:
  SAY #82276 /* ~Nor do I. These crystals sound like the darkest kind of magic.~ */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 16
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 27 // from:
  SAY #92240 /* ~That was not a place mortals should walk, <CHARNAME>. I hope you know what you've done this day.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
END
