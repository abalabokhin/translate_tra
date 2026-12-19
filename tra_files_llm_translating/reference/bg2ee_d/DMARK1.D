// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DMARK1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMARK1~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #22398 /* ~Might ye wish to take a look at some wares o' mine? I can offer them at a mighty fine price... Come, take a look.~ */
  IF ~~ THEN REPLY #22399 /* ~All right, let me see what you have.~ */ GOTO 1
  IF ~~ THEN REPLY #22400 /* ~I've no interest in your stolen goods.~ */ GOTO 2
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45665 /* ~Perhaps you could answer a few questions for me instead.~ */ GOTO 5
  IF ~ReactionGT(LastTalkedToBy(),14)~ THEN REPLY #22401 /* ~Begone, thief! Run, or I'll have your hide!~ */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy(),15)~ THEN REPLY #22405 /* ~Begone, thief! Run, or I'll have your hide!~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22402 /* ~An excellent choice.~ */
  IF ~~ THEN DO ~StartStore("dmark",LastTalkedToBy())
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #22403 /* ~A man has to make a living, my friend.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #22404 /* ~I would not run about threatenin' the locals... there be no guards here to save ye. But I'll do as ye say... for now.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.4 5.3
  SAY #22406 /* ~Ye should be wary who ye threaten! Come, boys... we have trouble here!~ */
  IF ~~ THEN DO ~Enemy()
CreateCreatureObject("spmugg",Myself,0,0,0)
CreateCreatureObject("spmugg",Myself,0,0,0)
CreateCreatureObject("spmugg",Myself,0,0,0)~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #45666 /* ~I suppose I could at that. But information is not my usual trade. Give me... mmm, let's say 50 gold... and I'll be more than happy to tell ye what I know.~ */
  IF ~PartyGoldGT(49)~ THEN REPLY #45667 /* ~Very well... 50 gold it is.~ */ DO ~TakePartyGold(50)
~ GOTO 6
  IF ~PartyGoldLT(50)~ THEN REPLY #45668 /* ~I don't have 50 gold to give you, I'm afraid.~ */ GOTO 7
  IF ~ReactionGT(LastTalkedToBy(),14)~ THEN REPLY #45669 /* ~You'll answer my questions or meet your end, thief!~ */ GOTO 8
  IF ~ReactionLT(LastTalkedToBy(),15)~ THEN REPLY #45670 /* ~You'll answer my questions or meet your end, thief!~ */ GOTO 4
  IF ~~ THEN REPLY #45671 /* ~Never mind, then.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #45673 /* ~Let's see, now... ten, twenty, thirty... ah, yes. All here. Very well then, <PRO_SIRMAAM>. What is it that you wish to know?~ */
  IF ~~ THEN REPLY #45674 /* ~What do you know about the Shadow Thieves?~ */ GOTO 10
  IF ~~ THEN REPLY #45675 /* ~I've heard about a war between the Shadow Thieves and another guild. What do you know about that?~ */ GOTO 13
  IF ~~ THEN REPLY #45676 /* ~A friend has been taken captive by the Cowled Wizards... do you know where they keep their prisoners?~ */ GOTO 17
  IF ~~ THEN REPLY #45678 /* ~Forget it, I'll be on my way.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #45679 /* ~Then you likely can't buy me goods either. So be it, me poor <PRO_MANWOMAN>... we can be talkin' once you've some coin in yer pocket.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.2
  SAY #45685 /* ~Ehhh... I've no wish to be on bad terms with ye, me good <PRO_MANWOMAN>. There be no need to wave yer weapons, heh. Ehhh... what is it ye wish to know?~ */
  IF ~~ THEN REPLY #45687 /* ~What do you know about the Shadow Thieves?~ */ GOTO 10
  IF ~~ THEN REPLY #45688 /* ~I've heard about a war between the Shadow Thieves and another guild. What do you know about that?~ */ GOTO 13
  IF ~~ THEN REPLY #45689 /* ~A friend has been taken captive by the Cowled Wizards... do you know where they keep their prisoners?~ */ GOTO 17
  IF ~~ THEN REPLY #45690 /* ~Forget it, I'll be on my way.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 5.4 6.3 8.3 12.2 16.2 18.2
  SAY #45692 /* ~As ye wish. I'll be here should ye decide ye're in need of me services.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.0 8.0 16.0 18.0
  SAY #45699 /* ~Heh. I know plenty of 'em. They rule the docks... if not the city itself. I hear the Grandmaster o' the Shadow Thieves sits on the Council of Six, in fact.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #45705 /* ~But they be more than a single guild... Renal the Bloodscalp heads all o' the guilds and be the man to speak to if ye wish to deal with the Shadow Thieves.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #45706 /* ~His guild be here in the docks. But ye'll not be able to get in. Either ye meet with one who can arrange an introduction, or ye're lost. ~ */
  IF ~~ THEN REPLY #45708 /* ~I've heard about a war between the Shadow Thieves and another guild. What do you know about that?~ */ GOTO 13
  IF ~~ THEN REPLY #45709 /* ~A friend has been taken captive by the Cowled Wizards... do you know where they keep their prisoners?~ */ GOTO 17
  IF ~~ THEN REPLY #45711 /* ~I'll be going now.~ */ GOTO 9
END

IF ~~ THEN BEGIN 13 // from: 6.1 8.1 12.0 18.1
  SAY #45712 /* ~Hmm. Aye, there be another guild recruitin' thieves to stand against the Shadow Thieves. It be unbelievable, but they may have a chance as well.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #45713 /* ~Blood has already been taken on either side, an' it will be a full-out war soon enough, I think, if it isn't one already.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #45714 /* ~There must be some terrible power behind this other guild. No ordinary group o' muggers could stand against the Shadow Thieves for more 'an a heartbeat.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #45715 /* ~An' if ye're thinkin' of contacting this guild, I can't. Me friends say if they wish t' contact ye, someone will appear out o' the mist itself to talk to ye. ~ */
  IF ~~ THEN REPLY #45716 /* ~What do you know about the Shadow Thieves?~ */ GOTO 10
  IF ~~ THEN REPLY #45717 /* ~A friend has been taken captive by the Cowled Wizards... do you know where they keep their prisoners?~ */ GOTO 17
  IF ~~ THEN REPLY #45718 /* ~I'll be going now.~ */ GOTO 9
END

IF ~~ THEN BEGIN 17 // from: 6.2 8.2 12.1 16.1
  SAY #45719 /* ~Now that be a secret that the Cowled Wizards share with no one. Only the wizards 'emselves would know... and the council, though no one knows who they be.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #45720 /* ~Aside from them two, no one knows. But a powerful ally could find out, aye? Like the Shadow Thieves. Or maybe this other guild, if ye be of risky bent.~ */
  IF ~~ THEN REPLY #45721 /* ~What do you know about the Shadow Thieves?~ */ GOTO 10
  IF ~~ THEN REPLY #45722 /* ~I've heard about a war between the Shadow Thieves and another guild. What do you know about that?~ */ GOTO 13
  IF ~~ THEN REPLY #45723 /* ~I'll be going now.~ */ GOTO 9
END
