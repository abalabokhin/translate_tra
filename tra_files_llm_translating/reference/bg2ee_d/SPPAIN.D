// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SPPAIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SPPAIN~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #33371 /* ~What is it you wish in this place? Quickly state your purpose and leave, before I take away the chance.~ */
  IF ~~ THEN REPLY #33586 /* ~What is this place? ~ */ GOTO 1
  IF ~~ THEN REPLY #33587 /* ~And just what will you do? I had thought this Bodhi's domain.~ */ GOTO 2
  IF ~~ THEN REPLY #33588 /* ~Come away quickly, before these spiders attack! I will protect you!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #33589 /* ~Like typical surface-dwellers, you will think this odd, but I have created a sanctuary. Here, the eight-legged can prosper beneath the city, away from fearful eyes.~ */
  IF ~~ THEN REPLY #33590 /* ~A sanctuary for spiders? Are you insane?~ */ GOTO 4
  IF ~~ THEN REPLY #33591 /* ~Why would you care so much for their well-being?~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.0
  SAY #33592 /* ~She has made claim to this place, but there is more than enough room for others. I serve as a guard of sorts, in exchange for her cooperation. She finds my charges useful.~ */
  IF ~~ THEN REPLY #33593 /* ~They will be of no use if the spiders get to them.~ */ GOTO 5
  IF ~~ THEN REPLY #33594 /* ~What is this place that you have built? ~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #33595 /* ~Will you now? No, I think I will rely on the spiders to protect me from you. There is no need for us to fight though. If Bodhi has let you in here, then we are allies.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #33644 /* ~No, it is the murderers of these fine beasts that are insane. Even as we speak, these creatures are hunted down, more out of fear than any actual damage they might do.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #33645 /* ~My charges ARE the spiders. I keep them safe and tend their webs. Still, there is much I cannot do, and they are hunted even now, out of fear and suspicion.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 1.1
  SAY #33646 /* ~Someone must. Even now, they are hunted as they move about in the sewers. It is because of fear and suspicion, nothing more.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 2.1
  SAY #33647 /* ~It is a place of sanctuary for the eight-legged, though it is not enough. Even now, they are hunted in the sewers, more out of fear than anything.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 4.0 5.0 6.0 7.0
  SAY #33596 /* ~Perhaps you could be of some use. If you help me, I would allow you passage here as you wish. Let me tell you what I require.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #33597 /* ~I am a hivemaster druid, and this is the "grove" that I have chosen to build. It is haven for the spiders, but it is not enough. They die most tragically at the hands of louts and hooligans.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #33648 /* ~The people you see in here are some of them. They are... serving... the spiders here until they redeem themselves for their crimes. I see it as fitting penance. I cannot stop them all though.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #33649 /* ~There have always been losses, but now there are even more. The workers of the city have found some fell weapon that smites the spiders most unfairly. ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #33650 /* ~I need you to get it and bring it here. I will dispose of it and restore the balance beneath the city. If there are too few spiders, then the vermin will rise up. The exterminators do not think of this.~ */
  IF ~InParty("Viconia")
See("Viconia")~ THEN EXTERN ~VICONIJ~ 25
  IF ~OR(2)
!InParty("Viconia")
!See("Viconia")
~ THEN REPLY #33657 /* ~I will help you.~ */ GOTO 15
  IF ~~ THEN REPLY #33658 /* ~I will not help. I have no love for spiders.~ */ GOTO 17
END

IF ~~ THEN BEGIN 13 // from:
  SAY #33652 /* ~Hmm... I see you have among you one who appreciates the majesty of the arachnid. How do you come to be here, drow? I cannot show my face above, and I am only half dark elf.~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 26
END

IF ~~ THEN BEGIN 14 // from:
  SAY #33654 /* ~Ahh, even here comes the dark-elven purity. Fine, I will not address you, but you agree that the spiders must be protected.~ */
  IF ~~ THEN REPLY #33655 /* ~We shall help you.~ */ GOTO 15
  IF ~~ THEN REPLY #33656 /* ~We will not help. ~ */ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 12.1 14.0
  SAY #33659 /* ~Good. Then go, and find the accursed blade that kills my charges. I would go myself, but my half-drow blood would be my death if I were seen. ~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #33660 /* ~The blade is called Spider's Bane, and it is in the hands of the workers that clean the ducts and sewers. They lodge next to the prison, on its north side. Go.~ */
  IF ~OR(2)
!InParty("Jaheira")
!See("Jaheira")~ THEN DO ~SetGlobal("SentByPaina","GLOBAL",1)~ EXIT
  IF ~InParty("Jaheira")
See("Jaheira")~ THEN DO ~SetGlobal("SentByPaina","GLOBAL",1)~ EXTERN ~JAHEIRAJ~ 292
END

IF ~~ THEN BEGIN 17 // from: 12.2 14.1
  SAY #33661 /* ~No? NO?! Again I meet apathy! Again I face ignorance! Those underground will not bear this anymore! If you are not willing to help, then you are as guilty of murder as these fools here!~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #33662 /* ~Even Bodhi cares not whether I and the spiders live or die! Well, I will stand it no longer! You will face my creatures! You will feed them! You will serve!~ */
  IF ~~ THEN DO ~ActionOverride("spbene",ReallyForceSpell(Myself,SPIDER_CHANGE))
ActionOverride("SPPhil",ReallyForceSpell(Myself,SPIDER_CHANGE))
ActionOverride("SPSamar",ReallyForceSpell(Myself,SPIDER_CHANGE))
ActionOverride("SPTredd",ReallyForceSpell(Myself,SPIDER_CHANGE))
Enemy()~ EXIT
END

IF ~False()~ THEN BEGIN 19 // from:
  SAY #33664 /* ~Do not return without the accursed blade called Spider's Bane. Look in the building north of the prison. This is a simple task.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 20 // from:
  SAY #33665 /* ~You return, and you have the evil blade that has slain so many! From the look of it, you have also broken it! My gratitude you have! It shall trouble no more the eight-legged kin.~ */
  IF ~~ THEN DO ~TakePartyItem("SW2H13")
SetGlobal("ReturnedSpiderBane","LOCALS",1)~ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #33666 /* ~Here, I have little to give, but you may find this useful. Take it and go. We are concluded in our business.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 22 // from:
  SAY #33667 /* ~Leave us! You have aided, but your welcome is strained. Do not disturb the sanctuary I have built!~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 23 // from:
  SAY #36466 /* ~You will fall here, interloper! I did not build this sanctuary for you to tear it down in passing! Feel the wrath of the arachnids, of the divine eight-legged!~ */
  IF ~!InParty("Viconia")
!See("Viconia")~ THEN GOTO 25
  IF ~InParty("Viconia")
!Dead("Viconia")~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.1
  SAY #36467 /* ~That you have a drow in your party is all the more galling! Does the bitch support the killing of spiders? No wonder she walks the surface! You will all die!~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 23.0 24.0
  SAY #37640 /* ~Stop your feeding, my spiders! New victims await! Protect your home! ~ */
  IF ~~ THEN DO ~ActionOverride("SPBene",ReallyForceSpell(Myself,SPIDER_CHANGE))
ActionOverride("SPPhil",ReallyForceSpell(Myself,SPIDER_CHANGE))
ActionOverride("SPSamar",ReallyForceSpell(Myself,SPIDER_CHANGE))
ActionOverride("SPTredd",ReallyForceSpell(Myself,SPIDER_CHANGE))
Enemy()
~ EXIT
END
