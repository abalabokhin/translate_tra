// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IMOEN25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IMOEN25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #64547 /* ~He... he's talking about *me*, isn't he? Part of my soul will bring him back to life too.~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 27
END

IF ~~ THEN BEGIN 1 // from:
  SAY #64549 /* ~I'm not as "sweet" as you think, Sarevok. And you don't deserve a second chance at life! You killed Gorion!~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 28
END

IF ~~ THEN BEGIN 2 // from:
  SAY #64552 /* ~Nor would you get it! I... I don't know, <CHARNAME>. He doesn't deserve life. But... if it's important... I'll give up part of my soul. You saved mine from Bodhi; you shouldn't have to sacrifice again.~ */
  IF ~~ THEN REPLY #64569 /* ~If you're certain, then do it. This is important.~ */ EXTERN ~SAREV25A~ 29
  IF ~~ THEN REPLY #64572 /* ~Your own sacrifice will not be forgotten, Imoen.~ */ EXTERN ~SAREV25A~ 29
  IF ~~ THEN REPLY #64574 /* ~No, Imoen. I won't allow you to give up part of your soul for me.~ */ EXTERN ~SAREV25A~ 31
  IF ~~ THEN REPLY #64575 /* ~Forget it. Neither of us is giving Sarevok anything. I don't trust him.~ */ EXTERN ~SAREV25A~ 32
END

IF ~~ THEN BEGIN 3 // from:
  SAY #64578 /* ~I would lay down my life for <CHARNAME>, and more. In an instant. Always. Maybe one day, "brother," you'll understand what that means.~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 30
END

IF ~~ THEN BEGIN 4 // from:
  SAY #64584 /* ~It's just... just a spark, like he said. You saved me, <CHARNAME>. You came for me in Spellhold, and you killed Bodhi. If this needs to be done, then I want to do it. I owe you, no matter what you say.~ */
  IF ~~ THEN REPLY #64586 /* ~I didn't save your soul just to have you give it up, even part of it.~ */ EXTERN ~SAREV25A~ 31
  IF ~~ THEN REPLY #64587 /* ~I said no, and I meant it.~ */ EXTERN ~SAREV25A~ 31
  IF ~~ THEN REPLY #64589 /* ~If... if you're certain... then all right.~ */ EXTERN ~SAREV25A~ 29
  IF ~~ THEN REPLY #64591 /* ~Never mind. Neither of us is giving up anything to Sarevok.~ */ EXTERN ~SAREV25A~ 32
END

IF ~~ THEN BEGIN 5 // from:
  SAY #64649 /* ~No more worthy than you, "brother." And I've learned things since we last met that you couldn't begin to dream of.~ [IMOE2524] */
  IF ~~ THEN EXTERN ~SAREV25A~ 36
END

IF ~~ THEN BEGIN 6 // from:
  SAY #64655 /* ~So why don't you go back to being just dead and stop bothering us? I hope <CHARNAME> leaves you to rot!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #64705 /* ~Hmph. You'd better. I don't... feel any differently, though. Somehow I thought I would.~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 41
END

IF ~~ THEN BEGIN 8 // from:
  SAY #64708 /* ~You weren't *sure* that it would work?! I knew it. You were bluffing the whole time!~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 42
END

IF ~~ THEN BEGIN 9 // from:
  SAY #64786 /* ~Take you with us?! So you can betray us, stab us in the back? Why would we ever want you with us, Sarevok?~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 54
END

IF ~~ THEN BEGIN 10 // from:
  SAY #65878 /* ~No! No, Gorion, don't say those things! Please!~ */
  IF ~~ THEN EXTERN ~HGWRA01~ 13
END

IF ~~ THEN BEGIN 11 // from:
  SAY #66129 /* ~Umm... not to be rude or anything, but I'm rather glad you didn't...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #67749 /* ~I know it's hard when you learn your father was a god of pure evil. You just have to find a way to deal with it... I did. Eventually. ~ */
  IF ~!IsValidForPartyDialog("Cernd")~ THEN EXTERN ~SARBHA02~ 2
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 2
END

IF ~~ THEN BEGIN 13 // from:
  SAY #67822 /* ~If I could have gotten rid of it voluntarily, I would have done it a long time ago. *shudder* Take it... I don't want it. I never wanted it.~ */
  IF ~~ THEN EXTERN ~FINSOL01~ 8
END

IF ~~ THEN BEGIN 14 // from:
  SAY #67825 /* ~You mean me, don't you? You're talking about the part of me that's... the taint. The powers I've developed.~ */
  IF ~~ THEN EXTERN ~FINSOL01~ 7
END

IF ~~ THEN BEGIN 15 // from:
  SAY #67917 /* ~So... it's finally come down to this, has it? After all we've been through, right from Candlekeep and Baldur's Gate, through Irenicus and Bodhi and their plans... I wonder what Gorion would say now?~ [IMOE2527] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #67918 /* ~Me... I... I'll miss you, if you go. You're more than a <PRO_BROTHERSISTER> to me... I owe you everything. But who wouldn't want to see the planes? Who wouldn't want to see this through to the proper end?~ */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialog("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
END

IF ~~ THEN BEGIN 17 // from:
  SAY #67932 /* ~Ewww! That's disgusting. I don't even want to imagine Bhaal mating with one of those overgrown monsters.~ */
  IF ~~ THEN EXTERN ~SARMEL01~ 44
END

IF ~~ THEN BEGIN 18 // from:
  SAY #68088 /* ~Good luck, <CHARNAME>. I'll miss ya... although somehow I just know we'll see each other again. Maybe I'll getcha out of trouble again... ya never know!~ [IMOE2526] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 11
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 20
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 18
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 20
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 18
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68091 /* ~So you're going to stay a mortal? Wow, after all that, we're going to end up on the road again! Must feel good, though, to have your own future ahead of you again, though. No?~ [IMOE2525] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #68092 /* ~It'll be the first time we'll be able to pick our path since we left Candlekeep! I can't wait!~ */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 12
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 21
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 19
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 21
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 19
END

IF ~~ THEN BEGIN 21 // from:
  SAY #70383 /* ~I bet the front gate isn't the only way in, <CHARNAME>. Even Candlekeep had some hidden back doors.~ */
  IF ~~ THEN EXTERN ~AMBAR01~ 19
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 3
END

IF ~~ THEN BEGIN 22 // from:
  SAY #70395 /* ~I wonder, <CHARNAME>... was that monk a captured spy, or was he here for some other reason? I guess we'll never know—a death that awful can't be undone.~ */
  IF ~~ THEN EXIT
  IF ~IsValidForPartyDialog("Sarevok")~ THEN EXTERN ~SAREV25J~ 9
END

IF ~~ THEN BEGIN 23 // from:
  SAY #70421 /* ~I'm not sure whether to be impressed by your unshakeable devotion to duty or appalled at your complete lack of initiative.~ */
  IF ~~ THEN EXTERN ~GORIMP01~ 8
END

IF ~~ THEN BEGIN 24 // from:
  SAY #70437 /* ~Why do I get the feeling this ghost's sense of duty is going to make things harder for us, <CHARNAME>?~ */
  IF ~~ THEN EXTERN ~FSSPIR2~ 2
END

IF ~~ THEN BEGIN 25 // from:
  SAY #70442 /* ~Ahhh... I knew this was coming! Everybody's always giving us tests, challenges, and trials. You'd think someone would trust us just on reputation by now!~ */
  IF ~~ THEN DO ~TriggerActivation("Tran3024",TRUE)
TriggerActivation("Tran3025",TRUE)
TriggerActivation("Tran3026",TRUE)
TriggerActivation("Exit3024",FALSE)
TriggerActivation("Exit3025",FALSE)
TriggerActivation("Exit3026",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #70443 /* ~Sarevok! What are you doing here?! Get away from us!~ */
  IF ~True()~ THEN EXTERN ~SAREV25A~ 68
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 4
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 3
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEI25J~ 27
END

IF ~~ THEN BEGIN 27 // from:
  SAY #70512 /* ~Oooo, I have a bad feeling about this...~ */
  IF ~True()~ THEN EXIT
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 5
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 9
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 16
END

IF ~~ THEN BEGIN 28 // from:
  SAY #70517 /* ~I didn't see *you* piping up with any useful information either, so keep your big yap shut! Jeez. Let's just go and try to find a way outta here, okay?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #70534 /* ~I don't believe it! You knew about Demogorgon! You sent us in there to be trapped forever!~ */
  IF ~~ THEN EXTERN ~GORODR1~ 35
END

IF ~~ THEN BEGIN 30 // from:
  SAY #70535 /* ~"Your foolishness can be forgiven"? Hmph. He's just askin' for trouble now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from:
  SAY #70551 /* ~Uh-oh. You've *got* to be asking yourself what the stakes would be in a game some demon would want to play with you. Wouldn't you?~ */
  IF ~~ THEN EXTERN ~GORCAMB~ 18
END

IF ~~ THEN BEGIN 32 // from:
  SAY #71627 /* ~Ooo, an archmage! I like the sound of that! But you forgot beautiful. All of the sorceresses in Winthrop's books were beautiful and terrible. Watch, see? See how I flip my hair and glare at you... don't I look evil?~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 33 // from:
  SAY #72568 /* ~I admit I'm no cheese expert, but have you taken a good whiff of your pets recently? I don't know anyone who'd put something with the stench of this place in their mouth. ~ */
  IF ~~ THEN EXTERN ~BAZEYE01~ 10
  IF ~IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOME25J~ 39
END

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",18)
~ THEN BEGIN 34 // from:
  SAY #83179 /* ~<CHARNAME>! He's too powerful! We can't stay here!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",19)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 137
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 2
END

IF ~~ THEN BEGIN 35 // from:
  SAY #82997 /* ~Um, aren't we technically trespassing?~ */
  IF ~~ THEN EXTERN ~KORGA25J~ 23
END

IF ~~ THEN BEGIN 36 // from:
  SAY #82764 /* ~You really are a cook, aren't you?~ */
  IF ~~ THEN EXTERN ~OHRKILLI~ 11
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 37 // from:
  SAY #92228 /* ~You always take me to such interesting places. Someday, I hope one of them isn't filled with people trying to kill us.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYG25J~ 27
  IF ~  IfValidForPartyDialogue("nalia")
~ THEN EXTERN ~NALIA25J~ 14
  IF ~  IfValidForPartyDialogue("mazzy")
~ THEN EXTERN ~MAZZY25J~ 13
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGA25J~ 26
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 18
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~JAHEI25J~ 49
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN EXTERN ~EDWIN25J~ 14
  IF ~  IfValidForPartyDialogue("cernd")
~ THEN EXTERN ~CERND25J~ 9
  IF ~  IfValidForPartyDialogue("aerie")
~ THEN EXTERN ~AERIE25J~ 37
END

IF ~  Dead("OHHDECOY")
AreaCheck("OH7300")
!Global("OHH_decoydead","OH7300",2)
~ THEN BEGIN 38 // from:
  SAY #85675 /* ~Are dead liches supposed to do that?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_decoydead","OH7300",2)
~ EXIT
  IF ~  IsValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 223
  IF ~  IsValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 17
END
