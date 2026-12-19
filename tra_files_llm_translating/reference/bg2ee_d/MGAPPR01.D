// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MGAPPR01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MGAPPR01~

IF ~~ THEN BEGIN 0 // from:
  SAY #40827 /* ~Cowards. I have found others that appreciate me now.~ */
  IF ~~ THEN EXTERN ~MGTEOS01~ 29
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41729 /* ~Uhh, will there be a test on this?~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41731 /* ~Little useless trinket enchantment. ~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41734 /* ~Yeah, instruction on how to waste your talents.~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41740 /* ~Stow it, Nara. I say we try our hand at making wands of death! ZeeOWWW! That'll show 'em.~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41742 /* ~That was just a slip of the wrist, and you know it.~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41748 /* ~Yes! Now we can really cut loose!~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #41751 /* ~Big stuff, big stuff, big stuff!~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #41753 /* ~Big stuff, big stuff, BIG STUFF!~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 8
END

IF ~~ THEN BEGIN 9 // from:
  SAY #41755 /* ~BIG STUFF, BIG STUFF, BIG STUFF!~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41757 /* ~WOO HOO!~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 8
END

IF ~~ THEN BEGIN 11 // from:
  SAY #41759 /* ~What, what, what?~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 9
END

IF ~~ THEN BEGIN 12 // from:
  SAY #41761 /* ~Yes! Big stuff!~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 10
END

IF ~~ THEN BEGIN 13 // from:
  SAY #41766 /* ~Ohhh, this is going to be sooo good! Now, if I could just figure out if I am holding the tome upside-down or not. Eh, what's the difference. I know your magic words. Klaatu, Barada, Ni*cough*do. That's close enough.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #41768 /* ~There's a little something I like to call "the Wand of the Apprenti"! When used, it randomly shoots fire, ice, or lightning. Very nasty. Materials will cost 1,000 gold.~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 10
END

IF ~~ THEN BEGIN 15 // from:
  SAY #41774 /* ~Yes! Consider it done!~ */
  IF ~RandomNumGT(100,0)
RandomNumLT(100,86)
~ THEN EXTERN ~MGAPPR02~ 15
  IF ~RandomNumGT(100,85)
RandomNumLT(100,101)
~ THEN EXTERN ~MGAPPR02~ 21
END

IF ~InPartySlot(LastTalkedToBy,0)
!GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")
OR(2)
Global("Apprenti","GLOBAL",1)
Global("Apprenti","GLOBAL",4)~ THEN BEGIN 16 // from:
  SAY #41789 /* ~Yes, <PRO_SIRMAAM>, one Wand of the Apprenti coming right up. Simple, easy, and I really hope it works.~ */
  IF ~~ THEN REPLY #41792 /* ~You mean you haven't done this before?~ */ GOTO 19
  IF ~~ THEN REPLY #41793 /* ~Whatever. Just don't blow the place up.~ */ GOTO 20
END

IF ~InPartySlot(LastTalkedToBy,0)
!GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")
OR(2)
Global("Apprenti","GLOBAL",2)
Global("Apprenti","GLOBAL",5)~ THEN BEGIN 17 // from:
  SAY #41790 /* ~Working on your little dagger, just like you said. I'm sure it will be cute.~ */
  IF ~~ THEN EXIT
END

IF ~InPartySlot(LastTalkedToBy,0)
!GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")
OR(2)
Global("Apprenti","GLOBAL",3)
Global("Apprenti","GLOBAL",6)~ THEN BEGIN 18 // from:
  SAY #41791 /* ~One ring of protection coming up. Yes, <PRO_SIRMAAM>, you'll be nice and safe and bored.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.0
  SAY #41794 /* ~What? No. That's kinda what apprentice means, isn't it? Anyway, I'm sure it will be fine. Just you wait.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 16.1
  SAY #41795 /* ~Heh, no problem. This is little baby-magic. Wait until we do the good stuff.~ */
  IF ~~ THEN EXIT
END

IF ~!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 21 // from:
  SAY #41796 /* ~Sorry, but I don't bother talking to people I don't have to. <CHARNAME> is my teacher. It's <PRO_HIMHER> or nothing.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #41814 /* ~We completely kicked that wand's a...~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 29
END

IF ~~ THEN BEGIN 23 // from:
  SAY #41815 /* ~...and this one's for Grandma, who said I'd never amount to anything more than a butter knife!~ [SSWORD49] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #41819 /* ~Yes, yes, <PRO_HESHE> already knows it's got <PRO_HISHER> name on it, you teacher's pet.~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 20
END

IF ~~ THEN BEGIN 25 // from:
  SAY #41821 /* ~Yeah, it's really got a bite to it.~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 21
END

IF ~~ THEN BEGIN 26 // from:
  SAY #41823 /* ~You just wanted it to fail because it wasn't your stupid dagger.~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 22
END

IF ~~ THEN BEGIN 27 // from:
  SAY #41825 /* ~My name is Habib!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #41834 /* ~Oh, and I suppose you choosing an inferior ruby had nothing to do with it!~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 28
END

IF ~~ THEN BEGIN 29 // from:
  SAY #41837 /* ~We learned not to let her choose the ruby.~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 35
END

IF ~~ THEN BEGIN 30 // from:
  SAY #41839 /* ~It was Nara's fault. She spent too long on the hilt. I had no time to work the blade properly.~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 29
END

IF ~~ THEN BEGIN 31 // from:
  SAY #41841 /* ~Now see here! I... I know what I was doing!~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 35
END

IF ~InPartySlot(LastTalkedToBy,0)
!GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")
OR(2)
Global("Apprenti","GLOBAL",7)
Global("Apprenti","GLOBAL",8)~ THEN BEGIN 32 // from:
  SAY #41866 /* ~Wow. this sure is... exciting. Next, I shall make the broom dance. Be still, my heart.~ */
  IF ~~ THEN EXIT
END

IF ~InPartySlot(LastTalkedToBy,0)
!GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")
OR(2)
Global("Apprenti","GLOBAL",9)
Global("Apprenti","GLOBAL",10)~ THEN BEGIN 33 // from:
  SAY #41867 /* ~When are we going to risk it all? This is easy stuff!~ */
  IF ~~ THEN EXIT
END

IF ~InPartySlot(LastTalkedToBy,0)
!GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")
OR(2)
Global("Apprenti","GLOBAL",11)
Global("Apprenti","GLOBAL",12)~ THEN BEGIN 34 // from:
  SAY #41868 /* ~I love this. I feel like Elminster when the magic arcs through my hands. Sure, they are numb for a few hours, but it's still great.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #41877 /* ~A blind, one-armed monkey could do this again.~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 62
END

IF ~~ THEN BEGIN 36 // from:
  SAY #41880 /* ~Egad, I'm going to puke.~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 62
END

IF ~~ THEN BEGIN 37 // from:
  SAY #41882 /* ~And I'm amazed at how we manage to stand ourselves, what with us being cowards. ~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 62
END

IF ~~ THEN BEGIN 38 // from:
  SAY #41884 /* ~Quit making excuses. What it boils down to is that we stink. ~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 62
END

IF ~~ THEN BEGIN 39 // from:
  SAY #41885 /* ~Boom. My ears are still ringing. Unpleasant. Very unpleasant. More so for her, I guess...~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 61
END

IF ~~ THEN BEGIN 40 // from:
  SAY #41888 /* ~I think she sneezed. Gotta be it. Couldn't have been... anything else.~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 62
END

IF ~~ THEN BEGIN 41 // from:
  SAY #41889 /* ~Couldn't take the pressure, I guess. Yeah, it must have been something she did. Something.~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 62
END

IF ~~ THEN BEGIN 42 // from:
  SAY #41890 /* ~We... uh... couldn't take a break for a bit? We're moving pretty... pretty quick here.~ */
  IF ~~ THEN EXTERN ~MGAPPR02~ 65
END

IF ~~ THEN BEGIN 43 // from:
  SAY #41898 /* ~Whoa! That's crazy talk! You are out of your mind! I like a challenge, but I also like living! Do you know the power involved in that?~ */
  IF ~Dead("mgappr03")~ THEN EXTERN ~MGAPPR02~ 70
  IF ~!Dead("mgappr03")~ THEN EXTERN ~MGAPPR03~ 41
END

IF ~~ THEN BEGIN 44 // from:
  SAY #41910 /* ~Yeah, I guess it was a fun time. I... aw shucks, I don't do goodbyes well. ~ */
  IF ~!Dead("mgappr03")~ THEN EXTERN ~MGAPPR03~ 42
  IF ~Dead("mgappr03")~ THEN EXTERN ~MGAPPR02~ 74
END

IF ~OR(3)
Global("Poormage","GLOBAL",1)
Global("Poormage","GLOBAL",2)
Global("Poormage","GLOBAL",3)~ THEN BEGIN 45 // from:
  SAY #41923 /* ~Come on with the gold, <CHARNAME>. We can't wait forever.~ */
  IF ~~ THEN EXIT
END

IF ~InPartySlot(LastTalkedToBy,0)
!GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")
GlobalGT("Apprenti","GLOBAL",12)
GlobalLT("Apprenti","GLOBAL",21)~ THEN BEGIN 46 // from:
  SAY #41963 /* ~All this trouble for a robe. Dangerous perhaps, but hardly interesting.~ */
  IF ~~ THEN EXIT
END

IF ~InPartySlot(LastTalkedToBy,0)
!GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")
GlobalGT("Apprenti","GLOBAL",20)
GlobalLT("Apprenti","GLOBAL",25)~ THEN BEGIN 47 // from:
  SAY #41964 /* ~This is a fine task for a final project. I certainly hope the ring functions properly. ~ */
  IF ~~ THEN EXIT
END

IF ~  InPartySlot(LastTalkedToBy,0)
!GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")
GlobalGT("Apprenti","GLOBAL",28)
GlobalLT("Apprenti","GLOBAL",31)
~ THEN BEGIN 48 // from:
  SAY #41965 /* ~This is stretching our luck, even for me. I really don't even understand half of the conjuring I'm doing. Perhaps this was a mistake.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 49 // from:
  SAY #42917 /* ~Duh. We'd be dead. ~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 50
END

IF ~~ THEN BEGIN 50 // from:
  SAY #42923 /* ~Yeah, thanks, I guess. I owe you one.~ */
  IF ~~ THEN EXTERN ~MGAPPR03~ 51
END

IF ~~ THEN BEGIN 51 // from:
  SAY #42936 /* ~Ahh, stow it, fat man. This is no time to be celebrating.~ */
  IF ~~ THEN EXTERN ~MGBILL01~ 17
END

IF ~GlobalTimerExpired("ApprentiBuildTimer","GLOBAL")~ THEN BEGIN 52 // from:
  SAY #61250 /* ~The task is completed. Please talk to Morul.~ */
  IF ~~ THEN EXIT
END

IF ~Global("AllGoingToDie","GLOBAL",1)~ THEN BEGIN 53 // from:
  SAY #61255 /* ~Powerful magic is exciting, but... but I worry that things may get out of control. Oh well, what's the worse that could happen?~ */
  IF ~~ THEN EXIT
END
