// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DORN25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DORN25J~

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",17)
~ THEN BEGIN 0 // from:
  SAY #83156 /* ~I can think of few more appropriate places to meet my end, <CHARNAME>—but I'd rather not meet it yet.~ */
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
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~VALYG25J~ 24
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEI25J~ 47
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 1
END

IF ~  AreaCheck("OH4220")
Global("OHR_FINALE","GLOBAL",24)
~ THEN BEGIN 1 // from:
  SAY #83251 /* ~We took care of the hard part.~ */
  IF ~~ THEN EXTERN ~OHRDWS01~ 11
  IF ~  StateCheck("OHRDWS01",STATE_REALLY_DEAD)
~ THEN EXTERN ~OHRDWS02~ 6
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~HAERD25J~ 17
END

IF ~~ THEN BEGIN 2 // from:
  SAY #83273 /* ~If you'd really like to know, I've some theories I could share with you.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 158
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #82717 /* ~For myself!~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 5
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSC25J~ 15
END

IF ~~ THEN BEGIN 4 // from:
  SAY #82701 /* ~Try it, Sharran! I'll chop your mountain down with the side of my hand!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("DornToBLovetalks","GLOBAL",2)
~ THEN BEGIN 5 // from:
  SAY #96863 /* ~We are partners, are we not? ~ */
  IF ~~ THEN REPLY #96815 /* ~We're far more than that, I think.~ */ DO ~IncrementGlobal("DornToBLovetalks","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #96816 /* ~Lovers, not partners. ~ */ DO ~IncrementGlobal("DornToBLovetalks","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #96817 /* ~Call it what you will.~ */ DO ~IncrementGlobal("DornToBLovetalks","GLOBAL",1)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2
  SAY #96864 /* ~I once predicted you would become a power in the realms... and I was right.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #96865 /* ~I have stood by you and fought by your side. We have become lovers and more. ~ */
  IF ~~ THEN REPLY #96818 /* ~Much more.~ */ GOTO 8
  IF ~~ THEN REPLY #96819 /* ~Much to my astonishment. But somehow... so we have.~ */ GOTO 8
  IF ~~ THEN REPLY #96820 /* ~What do you want?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #96866 /* ~I would be more than your lover, <CHARNAME>. I would be your sworn brother, an avatar of your will in the realms.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #96867 /* ~Will you grant me this boon, <CHARNAME>? Will you share with me your glory?~ */
  IF ~~ THEN REPLY #96821 /* ~It will be yours.~ */ GOTO 10
  IF ~~ THEN REPLY #96822 /* ~That's a lot to ask for, Dorn.~ */ GOTO 11
  IF ~~ THEN REPLY #96823 /* ~You're mad, half-orc.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0 11.0 12.0
  SAY #96868 /* ~We WILL make our mark upon the realms, <CHARNAME>. I promise you that.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1 9.2
  SAY #96869 /* ~I simply ask you to share your power with me. Is that not what partners do?~ */
  IF ~~ THEN REPLY #96824 /* ~I suppose. Fine, then. You will have it.~ */ GOTO 10
  IF ~~ THEN REPLY #96825 /* ~Not these partners.~ */ GOTO 12
  IF ~~ THEN REPLY #96826 /* ~This is what you wanted all along, wasn't it? I was nothing to you but a means to an end.~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #96870 /* ~Then you do not truly love me. What is it? Do you love me, or do you distrust me?~ */
  IF ~~ THEN REPLY #96827 /* ~If it will make you happy, Dorn, I will share what power I can.~ */ GOTO 10
  IF ~~ THEN REPLY #96828 /* ~I can't. I'm sorry.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #96871 /* ~You are not the <PRO_MANWOMAN> I thought you were. We are finished, you and I. ~ */
  IF ~~ THEN DO ~SetGlobal("DornRomanceActive","GLOBAL",3)
SetGlobal("OHD_romancerejected","GLOBAL",1)
RealSetGlobalTimer("OHD_rejected_timer","GLOBAL",ONE_DAY)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.2
  SAY #96872 /* ~I thought you more than that. Much more.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #96873 /* ~I see now I was wrong. We are finished, you and I. ~ */
  IF ~~ THEN DO ~SetGlobal("DornRomanceActive","GLOBAL",3)
SetGlobal("OHD_romancerejected","GLOBAL",1)
RealSetGlobalTimer("OHD_rejected_timer","GLOBAL",ONE_DAY)
~ EXIT
END

IF ~  Global("DornToBLovetalks","GLOBAL",4)
~ THEN BEGIN 16 // from:
  SAY #96874 /* ~The time is almost upon us. We will face Amelyssan, and you will take your rightful place as a new power in the realms.~ */
  IF ~~ THEN REPLY #96829 /* ~Let's just get this over with.~ */ DO ~IncrementGlobal("DornToBLovetalks","GLOBAL",1)
~ GOTO 18
  IF ~~ THEN REPLY #96830 /* ~WE will take our rightful place as a power in the realms. ~ */ DO ~IncrementGlobal("DornToBLovetalks","GLOBAL",1)
~ GOTO 17
  IF ~~ THEN REPLY #96831 /* ~Yes. I will. ~ */ DO ~IncrementGlobal("DornToBLovetalks","GLOBAL",1)
~ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #96875 /* ~Of course.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 16.0 16.2 17.0
  SAY #96876 /* ~How do you feel?~ */
  IF ~~ THEN REPLY #96832 /* ~I am eager to see this done.~ */ GOTO 19
  IF ~~ THEN REPLY #96833 /* ~Worried. A little anxious. ~ */ GOTO 20
  IF ~~ THEN REPLY #96834 /* ~A little peckish. I could use a sandwich right about now.~ */ GOTO 22
  IF ~~ THEN REPLY #96835 /* ~Relieved. This has been a long time coming.~ */ GOTO 21
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #96877 /* ~As am I. It will be a good fight.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #96878 /* ~Do not be. We WILL get what we deserve.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 18.3
  SAY #96879 /* ~It has.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 18.2
  SAY #96880 /* ~Your levity is misplaced, as usual.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 19.0 20.0 21.0 22.0
  SAY #96881 /* ~Remember what you feel at this moment. What happens next will shape the fate of the realms.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #96882 /* ~Do not forget what you have promised me, <CHARNAME>. ~ */
  IF ~~ THEN REPLY #96836 /* ~I won't. We shall wield a power supreme.~ */ GOTO 25
  IF ~~ THEN REPLY #96837 /* ~I can't give you that sort of power, Dorn.~ */ GOTO 26
  IF ~~ THEN REPLY #96838 /* ~I'm sorry, Dorn. I can't give you what you want.~ */ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 24.0 26.0
  SAY #96883 /* ~A force like none the realms have seen before.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 26 // from: 24.1
  SAY #96884 /* ~You WILL grant me the power you have promised, my love. Or I will take it from you.~ */
  IF ~~ THEN REPLY #96839 /* ~Hah! That's my man. Don't worry, Dorn: I will share it when the time comes.~ */ GOTO 25
  IF ~~ THEN REPLY #96840 /* ~You'll try. And then you'll die.~ */ GOTO 53
END

IF ~~ THEN BEGIN 27 // from: 24.2 28.2 29.2 30.1
  SAY #96885 /* ~What?! I give you my love and devotion, and this is how you repay me?~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 28 // from: 25.0
  SAY #96886 /* ~<CHARNAME> of Candlekeep. Bhaalspawn. Will you bleed for love of me?~ */
  IF ~~ THEN REPLY #96841 /* ~I will.~ */ GOTO 29
  IF ~~ THEN REPLY #96842 /* ~You would have me cut myself?~ */ GOTO 30
  IF ~~ THEN REPLY #96843 /* ~No. I'm sorry, Dorn. I can't do it.~ */ GOTO 27
END

IF ~~ THEN BEGIN 29 // from: 28.0 30.0
  SAY #96887 /* ~There. Now say the words.~ */
  IF ~~ THEN REPLY #96844 /* ~Dorn of clan Il-Khan. Scourge of the Sword Coast. Will you bleed for love of me?~ */ GOTO 31
  IF ~~ THEN REPLY #96845 /* ~Dorn Il-Khan, blah blah blah, cut yourself and bleed on me. ~ */ GOTO 32
  IF ~~ THEN REPLY #96846 /* ~I... I can't. I'm sorry.~ */ GOTO 27
END

IF ~~ THEN BEGIN 30 // from: 28.1
  SAY #96888 /* ~Take the knife, <CHARNAME>. ~ */
  IF ~~ THEN REPLY #96847 /* ~Very well.~ */ GOTO 29
  IF ~~ THEN REPLY #96848 /* ~Forget it, Dorn. This isn't happening.~ */ GOTO 27
END

IF ~~ THEN BEGIN 31 // from: 29.0
  SAY #96889 /* ~I will. ~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 32 // from: 29.1
  SAY #96890 /* ~You would make a mockery of a sacred rite of binding?~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 33 // from: 31.0
  SAY #96891 /* ~Now clasp my hand in yours.~ */
  IF ~  Gender(Player1,MALE)
~ THEN GOTO 34
  IF ~  Gender(Player1,FEMALE)
~ THEN GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #96892 /* ~Hear me, Amelyssan! <CHARNAME> and I are bonded, blood brothers, companions, and lovers!~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 33.1
  SAY #96893 /* ~Hear me, Amelyssan! <CHARNAME> and I are bonded in blood, companions and lovers!~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 34.0 35.0
  SAY #96894 /* ~Do you feel the ground shake beneath you? You should, for WE ARE COMING FOR YOU!~ */
  IF ~~ THEN REPLY #96849 /* ~You can run, but you can't hide, you misbegotten harlot!~ */ GOTO 37
  IF ~~ THEN REPLY #96850 /* ~That's a bit much, don't you think?~ */ GOTO 38
  IF ~~ THEN REPLY #96851 /* ~I love you.~ */ GOTO 39
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #96895 /* ~Hah! She will indeed. Let us go, then, my love. The future is ours for the taking.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from: 36.1
  SAY #96896 /* ~She should quake before us.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 39 // from: 36.2
  SAY #96897 /* ~And I you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.0
  SAY #96898 /* ~Let us go, my love. The future is ours for the taking. ~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHD_saradushtalk","GLOBAL",1)
~ THEN BEGIN 41 // from:
  SAY #96899 /* ~Yaga-Shura dead, a city burning, and you well on your way to victory. This is no contest; it is a slaughter. Our enemies fall before us.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_saradushtalk","GLOBAL",2)
RealSetGlobalTimer("DornToBLovetalksTimer","GLOBAL",5400)
~ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #96900 /* ~This is a glorious day.~ */
  IF ~~ THEN REPLY #96852 /* ~A lucky one, you mean.~ */ GOTO 43
  IF ~~ THEN REPLY #96853 /* ~I can think of a few good ways to celebrate...~ */ GOTO 44
  IF ~~ THEN REPLY #96854 /* ~Glorious? I think not.~ */ GOTO 45
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #96901 /* ~More than lucky. ~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 44 // from: 42.1
  SAY #96902 /* ~As can I. ~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 45 // from: 42.2
  SAY #96903 /* ~Are you not pleased, my love? ~ */
  IF ~~ THEN REPLY #96855 /* ~I just—this wasn't what I expected.~ */ GOTO 48
  IF ~~ THEN REPLY #96856 /* ~A city destroyed and its inhabitants dead? Oh, yes. I'm thrilled. ~ */ GOTO 46
  IF ~~ THEN REPLY #96857 /* ~Only a madman could find pleasure in this.~ */ GOTO 47
END

IF ~~ THEN BEGIN 46 // from: 45.1
  SAY #96904 /* ~So you should be.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 45.2
  SAY #96905 /* ~A madman, am I? You will regret your words, <CHARNAME>! ~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 43.0 44.0 45.0 46.0
  SAY #96906 /* ~This is our destiny, <CHARNAME>. I have never been more sure of it. ~ */
  IF ~~ THEN REPLY #96858 /* ~Nor have I. Whatever Bhaalspawn remain will fall before me. I WILL claim the power that is my birthright.~ */ GOTO 49
  IF ~~ THEN REPLY #96859 /* ~I'm glad one of us is feeling confident.~ */ GOTO 50
  IF ~~ THEN REPLY #96860 /* ~We'll see.~ */ GOTO 51
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #96907 /* ~You are magnificent. ~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 50 // from: 48.1
  SAY #96908 /* ~It is a certainty. ~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 51 // from: 48.2
  SAY #96909 /* ~Indeed we will, my love. ~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 49.0 50.0 51.0
  SAY #96910 /* ~The others are not awake yet... let us TRULY celebrate this great victory.~ */
  IF ~~ THEN REPLY #96861 /* ~I'm game if you are... ~ */ DO ~ClearAllActions()
StartCutSceneMode()
FadeToColor([20.0],0)
Wait(2)
FadeFromColor([20.0],0)
Wait(2)
SmallWait(1)
EndCutSceneMode()
~ EXIT
  IF ~~ THEN REPLY #96862 /* ~Later. We've a long day ahead of us first.~ */ EXIT
END

IF ~~ THEN BEGIN 53 // from: 26.1 27.0 32.0
  SAY #96911 /* ~If you will not share your power with me, <CHARNAME>, I will take it!~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()
~ EXIT
END

IF ~  Global("OHD_romancerejected","GLOBAL",2)
~ THEN BEGIN 54 // from:
  SAY #96911 /* ~If you will not share your power with me, <CHARNAME>, I will take it!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_romancerejected","GLOBAL",3)
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 55 // from:
  SAY #98517 /* ~A dark fate? I think you mean a glorious one.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 56 // from:
  SAY #98520 /* ~Mind yourself, taleteller, or you'll find yourself in darkness's embrace. I'll hear no more of this "dark fate" nonsense.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 57 // from:
  SAY #95203 /* ~Hahah! At last the time has come. Fulfill your destiny, <CHARNAME>! Become the new god of murder and usher in a new age of chaos and destruction!~ [OH95203] */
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
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 1
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 3
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 0
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 0
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 0
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 2
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 0
  IF ~  IfValidForPartyDialogue("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHR_FinSol","GLOBAL",1)
~ EXTERN ~RASAA25J~ 76
  IF ~  IfValidForPartyDialogue("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHR_FinSol","GLOBAL",1)
~ EXTERN ~RASAA25J~ 81
END

IF ~~ THEN BEGIN 58 // from:
  SAY #95206 /* ~Yes! The time has come, <CHARNAME>! Fulfill our destinies! Become the new god of murder, and together we will usher in an age of chaos and destruction!~ [OH95206] */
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
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 1
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 3
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 0
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 0
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 0
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 2
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 0
  IF ~  IfValidForPartyDialogue("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHR_FinSol","GLOBAL",1)
~ EXTERN ~RASAA25J~ 76
  IF ~  IfValidForPartyDialogue("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHR_FinSol","GLOBAL",1)
~ EXTERN ~RASAA25J~ 81
END

IF ~~ THEN BEGIN 59 // from:
  SAY #100192 /* ~YES! Take what is rightfully yours! Take the power, become a god, and know that I, Dorn Il-Khan, am the first and most devoted worshipper of <CHARNAME>, <PRO_LADYLORD> of Murder!~ */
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
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 18
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 4
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 6
  IF ~  IfValidForPartyDialogue("Rasaad")
Global("OHR_PCGod","GLOBAL",0)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_PCGod","GLOBAL",1)
~ EXTERN ~RASAA25J~ 84
END

IF ~~ THEN BEGIN 60 // from:
  SAY #100193 /* ~<CHARNAME>! You have the power of a god at your fingertips and you do not take it? Hmm. I would call you a fool—but you'd be a greater fool still to have left my side. I am... pleased with your decision.~ */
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
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 19
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 5
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 7
  IF ~  IfValidForPartyDialogue("Rasaad")
Global("OHR_PCNotGod","GLOBAL",0)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_PCNotGod","GLOBAL",1)
~ EXTERN ~RASAA25J~ 85
END

IF ~~ THEN BEGIN 61 // from:
  SAY #99050 /* ~I'll show you pain, wraith. The Bhaalspawn will not harm me.~ */
  IF ~~ THEN EXTERN ~HGWRA01~ 24
END

IF ~  Global("OHD_wraith","GLOBAL",1)
~ THEN BEGIN 62 // from:
  SAY #99051 /* ~Kryll? But I saw you die—I broke your neck. What trickery is this?~ */
  IF ~~ THEN EXTERN ~OHDKRYLL~ 0
END

IF ~~ THEN BEGIN 63 // from:
  SAY #99052 /* ~Aye. And then you betrayed me and left me to die!~ */
  IF ~~ THEN EXTERN ~OHDKRYLL~ 1
END

IF ~~ THEN BEGIN 64 // from:
  SAY #99053 /* ~Do not call me that. ~ */
  IF ~~ THEN EXTERN ~OHDKRYLL~ 2
END

IF ~~ THEN BEGIN 65 // from:
  SAY #99054 /* ~You got what you deserved.~ */
  IF ~~ THEN EXTERN ~OHDKRYLL~ 3
END

IF ~~ THEN BEGIN 66 // from:
  SAY #99055 /* ~No! No, I—I did not—~ */
  IF ~~ THEN REPLY #99062 /* ~You didn't know, Dorn!~ */ DO ~SetGlobal("OHD_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99063 /* ~No more, Gorion! This is beyond cruelty!~ */ DO ~SetGlobal("OHD_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99064 /* ~Do not speak to him that way, specter.~ */ DO ~SetGlobal("OHD_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99065 /* ~It's not real, Dorn! It's a lie!~ */ DO ~SetGlobal("OHD_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
END

IF ~  Global("OHD_bollard","OH5500",1)
~ THEN BEGIN 67 // from:
  SAY #89870 /* ~That man there—he seems familiar. Where do I know him from...?~ [OH89870] */
  IF ~~ THEN REPLY #89922 /* ~While I normally encourage pausing to reflect, this isn't the best time for it.~ */ DO ~SetGlobal("OHD_bollard","OH5500",2)
~ EXIT
  IF ~  CheckStatGT(Player1,13,INT)
~ THEN REPLY #89923 /* ~Oh, crap. It's Bollard Firejaw.~ */ DO ~SetGlobal("OHD_bollard","OH5500",2)
~ GOTO 68
  IF ~  CheckStatLT(Player1,14,INT)
~ THEN REPLY #89924 /* ~Best not hang around and figure out where you've met before. Whoever he is, I doubt it's a cherished memory.~ */ DO ~SetGlobal("OHD_bollard","OH5500",2)
~ EXIT
  IF ~~ THEN REPLY #89925 /* ~Ignore him. We've got more important things to worry about than some sorry choirboy.~ */ DO ~SetGlobal("OHD_bollard","OH5500",2)
~ EXIT
END

IF ~~ THEN BEGIN 68 // from: 67.1
  SAY #89871 /* ~Who?~ [OH89871] */
  IF ~~ THEN REPLY #89926 /* ~He was a priest. You killed him.~ */ GOTO 69
  IF ~~ THEN REPLY #89927 /* ~I'll tell you later. We've got to get out of here.~ */ GOTO 71
  IF ~~ THEN REPLY #89928 /* ~A priest you murdered.~ */ GOTO 72
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #89872 /* ~I've killed a lot of priests.~ [OH89872] */
  IF ~~ THEN REPLY #89929 /* ~The Temple of the Radiant Heart. There was a wedding. You don't remember this?~ */ GOTO 70
  IF ~~ THEN REPLY #89930 /* ~If you want to live to kill more, then move!~ */ EXIT
  IF ~~ THEN REPLY #89931 /* ~This may be the one who kills you.~ */ GOTO 72
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #89875 /* ~Hrmm... I remember him now.~ [OH89875] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 71 // from: 68.1
  SAY #89877 /* ~I'll take your word for it.~ [OH89877] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from: 68.2 69.2
  SAY #89879 /* ~Curse the luck! I need to silence him before he recognizes me and raises an alarm.~ [OH89879] */
  IF ~~ THEN REPLY #89932 /* ~No, we need to get out of here before he recognizes you.~ */ EXIT
  IF ~~ THEN REPLY #89933 /* ~Quiet and subtle isn't your strong suit, Dorn. Are you sure you're up for this?~ */ EXIT
  IF ~~ THEN REPLY #89934 /* ~Do it quickly.~ */ EXIT
END

IF ~~ THEN BEGIN 73 // from:
  SAY #89894 /* ~One death is enough for most, priest!~ [OH89894] */
  IF ~~ THEN DO ~ActionOverride("OHDBOLL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 74 // from:
  SAY #89903 /* ~Speak for yourself, <CHARNAME>.~ [OH89903] */
  IF ~~ THEN EXTERN ~OHDBOLL~ 2
END

IF ~~ THEN BEGIN 75 // from:
  SAY #89918 /* ~I can't believe that worked.~ [OH89918] */
  IF ~~ THEN REPLY #89950 /* ~I'm a little surprised myself.~ */ GOTO 76
  IF ~~ THEN REPLY #89951 /* ~Shut up and walk.~ */ GOTO 77
  IF ~~ THEN REPLY #89952 /* ~There's no fool greater than a holy fool.~ */ GOTO 78
END

IF ~~ THEN BEGIN 76 // from: 75.0
  SAY #89919 /* ~Let's begone from this place quickly, before we have any other unexpected reunions.~ [OH89919] */
  IF ~~ THEN DO ~SetGlobal("OHD_bollreturns","OH5500",1)
ActionOverride("OHDBOLL",EscapeAreaDestroy(5))
~ EXIT
END

IF ~~ THEN BEGIN 77 // from: 75.1
  SAY #89920 /* ~Mind your place, <PRO_RACE>. I'm not your servant.~ [OH89920] */
  IF ~~ THEN DO ~SetGlobal("OHD_bollreturns","OH5500",1)
ActionOverride("OHDBOLL",EscapeAreaDestroy(5))
~ EXIT
END

IF ~~ THEN BEGIN 78 // from: 75.2
  SAY #89921 /* ~Truer words were never spoken—certainly not in this place.~ [OH89921] */
  IF ~~ THEN DO ~SetGlobal("OHD_bollreturns","OH5500",1)
ActionOverride("OHDBOLL",EscapeAreaDestroy(5))
~ EXIT
END

IF ~~ THEN BEGIN 79 // from:
  SAY #89782 /* ~Taste the Abyss, planetar!~ [OH89782] */
  IF ~~ THEN DO ~Shout(310)
ActionOverride("OHDPLANL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 80 // from:
  SAY #89696 /* ~We aren't here to listen to some god's toady wax on about the joys of divine servitude, <CHARNAME>...~ [OH89696] */
  IF ~~ THEN EXTERN ~OHDPLANL~ 20
END

IF ~~ THEN BEGIN 81 // from:
  SAY #89697 /* ~I'm with you, <CHARNAME>.~ [OH89697] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 82 // from:
  SAY #89699 /* ~On the other hand, one of those sigils would come in handy...~ [OH89699] */
  IF ~~ THEN DO ~SetGlobal("OHD_said_sigil_handy","OH5500",1)
~ EXTERN ~OHDPLANL~ 21
END

IF ~  Global("OHD_gateearly","OH5500",1)
~ THEN BEGIN 83 // from:
  SAY #89678 /* ~Are you truly going to return through the gateway before our work is finished? We only get one shot at this, <CHARNAME>.~ [OH89678] */
  IF ~~ THEN REPLY #89684 /* ~The scroll. Right. I forgot.~ */ DO ~SetGlobal("OHD_gateearly","OH5500",0)
~ EXIT
  IF ~~ THEN REPLY #89685 /* ~Remind me again why we're here?~ */ DO ~SetGlobal("OHD_gateearly","OH5500",0)
~ GOTO 84
  IF ~~ THEN REPLY #89686 /* ~I'm sorry, Dorn, but I'm leaving this place behind.~ */ DO ~SetGlobal("OHD_gateearly","OH5500",0)
~ GOTO 85
END

IF ~~ THEN BEGIN 84 // from: 83.1
  SAY #89679 /* ~We must erase my name from the Scroll of Retribution, else avenging planetars will continue to plague us. I imagine that Tyr does not look kindly upon those that defile his realm. We must hurry before he or something else takes notice.~ [OH89679] */
  IF ~~ THEN REPLY #79687 /* ~In fairness, these people were just trying to kill me.~ */ EXIT
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #89688 /* ~All right. Hey, while we're here, can we go check out Mount Celestia? I hear they have some solars you wouldn't believe poking around up there.~ */ GOTO 87
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #89688 /* ~All right. Hey, while we're here, can we go check out Mount Celestia? I hear they have some solars you wouldn't believe poking around up there.~ */ EXTERN ~NEERA25J~ 6
  IF ~~ THEN REPLY #89689 /* ~This is your burden to bear, Dorn. I'm leaving.~ */ GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 83.2 84.3
  SAY #89680 /* ~I... see. I always worked better alone anyway. Hrmm. I won't pretend to be upset about our parting, <CHARNAME>. I doubt we will see each other again.~ [OH89680] */
  IF ~~ THEN REPLY #89690 /* ~Wait—I've changed my mind.~ */ GOTO 86
  IF ~~ THEN REPLY #89691 /* ~Farewell, Dorn Il-Khan.~ */ DO ~AddJournalEntry(89694,INFO)
LeaveParty()
EscapeAreaDestroy(5)
~ EXIT
END

IF ~~ THEN BEGIN 86 // from: 85.0
  SAY #89681 /* ~Very well then. Let's get going... the innocence of this place produces a stench that hangs in my nostrils.~ [OH89681] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 87 // from: 84.1
  SAY #89683 /* ~Now is not the time.~ [OH89683] */
  IF ~~ THEN REPLY #89693 /* ~Let's go, then.~ */ EXIT
END

IF ~~ THEN BEGIN 88 // from:
  SAY #89668 /* ~I shall. Make sure not to fall behind.~ [OH89668] */
  IF ~~ THEN DO ~ActionOverride("OHDSWORD",DestroySelf())
~ EXIT
END

IF ~~ THEN BEGIN 89 // from:
  SAY #89669 /* ~You knew we'd find little welcome here, <CHARNAME>. Better this than the alternative.~ [OH89669] */
  IF ~~ THEN DO ~ActionOverride("OHDSWORD",DestroySelf())
~ EXIT
END

IF ~~ THEN BEGIN 90 // from:
  SAY #89670 /* ~Agreed.~ [OH89670] */
  IF ~~ THEN DO ~ActionOverride("OHDSWORD",DestroySelf())
~ EXIT
END

IF ~~ THEN BEGIN 91 // from:
  SAY #93035 /* ~<CHARNAME>! What is happening here?~ [OH93035] */
  IF ~~ THEN REPLY #93039 /* ~You are paying for your crimes, Dorn.~ */ GOTO 93
  IF ~~ THEN REPLY #93040 /* ~They must have learned what we did.~ */ GOTO 92
  IF ~~ THEN REPLY #93041 /* ~Isn't it obvious?~ */ GOTO 94
END

IF ~~ THEN BEGIN 92 // from: 91.1
  SAY #93036 /* ~Curse your incompetence! I should have been the one to hold the quill.~ [OH93036] */
  IF ~~ THEN EXTERN ~OHDPLANJ~ 1
END

IF ~~ THEN BEGIN 93 // from: 91.0
  SAY #93037 /* ~You didn't remove my name from the Scroll? I'll have your head for this!~ [OH93037] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 94 // from: 91.2
  SAY #93038 /* ~You left my name in the Scroll of Retribution? You treacherous bastard, I'll see you to the Abyss in pieces for this!~ [OH93038] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHD_inscribed_azothet","GLOBAL",3)
~ THEN BEGIN 95 // from:
  SAY #93000 /* ~A word, <CHARNAME>?~ [OH93000] */
  IF ~~ THEN REPLY #93026 /* ~What can I do for you, Dorn?~ */ DO ~SetGlobal("OHD_inscribed_azothet","GLOBAL",4)
~ GOTO 96
  IF ~~ THEN REPLY #93015 /* ~Can it wait?~ */ DO ~SetGlobal("OHD_inscribed_azothet","GLOBAL",4)
~ GOTO 97
  IF ~~ THEN REPLY #93027 /* ~Not now, Dorn.~ */ DO ~SetGlobal("OHD_inscribed_azothet","GLOBAL",4)
~ GOTO 98
END

IF ~~ THEN BEGIN 96 // from: 95.0 97.0 98.0
  SAY #93001 /* ~I would have you know that I— I—~ [OH93001] */
  IF ~~ THEN REPLY #93017 /* ~Are you all right?~ */ GOTO 99
  IF ~~ THEN REPLY #93028 /* ~You don't look so good, Dorn. Worse than usual, I mean.~ */ GOTO 99
  IF ~~ THEN REPLY #93019 /* ~Spit it out.~ */ GOTO 99
END

IF ~~ THEN BEGIN 97 // from: 95.1
  SAY #93002 /* ~It cannot.~ [OH93002] */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 98 // from: 95.2
  SAY #93003 /* ~Now, <CHARNAME>.~ [OH93003] */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 99 // from: 96.0 96.1 96.2
  SAY #93004 /* ~Something has happened. My powers, they are diminished!~ [OH93004] */
  IF ~~ THEN GOTO 110
  IF ~  Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN EXTERN ~OHDSWORD~ 2
END

IF ~~ THEN BEGIN 100 // from:
  SAY #93043 /* ~Azothet is dead. I am a blackguard no more.~ [OH93043] */
  IF ~~ THEN GOTO 111
  IF ~  Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN EXTERN ~OHDSWORD~ 3
END

IF ~~ THEN BEGIN 101 // from:
  SAY #93006 /* ~I am free. For the first time in—I know not how long—Dorn Il-Khan is free.~ [OH93006] */
  IF ~~ THEN REPLY #93020 /* ~Enjoy it, my friend. You've earned it.~ */ GOTO 102
  IF ~~ THEN REPLY #93021 /* ~I sense the Scroll of Retribution at work.~ */ GOTO 103
  IF ~~ THEN REPLY #93022 /* ~Use it well.~ */ GOTO 102
END

IF ~~ THEN BEGIN 102 // from: 101.0 101.2
  SAY #93007 /* ~I did not do it alone. I'll not forget how you assisted me in Lunia. You will be rewarded, I promise you.~ [OH93007] */
  IF ~~ THEN DO ~RemovePaladinHood()
~ EXIT
  IF ~  Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN EXTERN ~OHDSWORD~ 4
END

IF ~~ THEN BEGIN 103 // from: 101.1
  SAY #93008 /* ~Hah! Our names will be remembered in legend, <CHARNAME>! The gods themselves do our bidding!~ [OH93008] */
  IF ~~ THEN GOTO 104
END

IF ~~ THEN BEGIN 104 // from: 103.0
  SAY #93009 /* ~I'll not forget how you assisted me in Lunia. You will be rewarded, <CHARNAME>, I promise you that.~ [OH93009] */
  IF ~~ THEN DO ~RemovePaladinHood()
~ EXIT
  IF ~  Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN EXTERN ~OHDSWORD~ 4
END

IF ~  Global("OHD_inscribed_urgothoz","GLOBAL",3)
~ THEN BEGIN 105 // from:
  SAY #93000 /* ~A word, <CHARNAME>?~ [OH93000] */
  IF ~~ THEN REPLY #93014 /* ~What is it, Dorn?~ */ DO ~SetGlobal("OHD_inscribed_urgothoz","GLOBAL",4)
~ GOTO 106
  IF ~~ THEN REPLY #93015 /* ~Can it wait?~ */ DO ~SetGlobal("OHD_inscribed_urgothoz","GLOBAL",4)
~ GOTO 107
  IF ~~ THEN REPLY #93016 /* ~Not right now, Dorn.~ */ DO ~SetGlobal("OHD_inscribed_urgothoz","GLOBAL",4)
~ GOTO 108
END

IF ~~ THEN BEGIN 106 // from: 105.0 107.0 108.0
  SAY #93001 /* ~I would have you know that I— I—~ [OH93001] */
  IF ~~ THEN REPLY #93017 /* ~Are you all right?~ */ GOTO 109
  IF ~~ THEN REPLY #93018 /* ~You don't look so good, Dorn. I mean, you never look good, but right now you look even worse than usual.~ */ GOTO 109
  IF ~~ THEN REPLY #93019 /* ~Spit it out.~ */ GOTO 109
END

IF ~~ THEN BEGIN 107 // from: 105.1
  SAY #92002 /* ~I'll do it myself if you'd like. Just give me some ink and sand.~ */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 108 // from: 105.2
  SAY #92003 /* ~Never mind. I'll do it myself.~ */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 109 // from: 106.0 106.1 106.2
  SAY #93004 /* ~Something has happened. My powers, they are diminished!~ [OH93004] */
  IF ~~ THEN GOTO 110
  IF ~  Global("OHD_azothet_sword","GLOBAL",1)
~ THEN EXTERN ~OHDSWORD~ 5
END

IF ~~ THEN BEGIN 110 // from: 99.0 109.0
  SAY #93005 /* ~Ur-Gothoz is dead. I am a blackguard no more.~ [OH93005] */
  IF ~~ THEN GOTO 111
  IF ~  Global("OHD_azothet_sword","GLOBAL",1)
~ THEN EXTERN ~OHDSWORD~ 6
END

IF ~~ THEN BEGIN 111 // from: 100.0 110.0
  SAY #93006 /* ~I am free. For the first time in—I know not how long—Dorn Il-Khan is free.~ [OH93006] */
  IF ~~ THEN REPLY #93020 /* ~Enjoy it, my friend. You've earned it.~ */ GOTO 112
  IF ~~ THEN REPLY #93021 /* ~I sense the Scroll of Retribution at work.~ */ GOTO 113
  IF ~~ THEN REPLY #93022 /* ~Use it well.~ */ GOTO 112
END

IF ~~ THEN BEGIN 112 // from: 111.0 111.2
  SAY #93007 /* ~I did not do it alone. I'll not forget how you assisted me in Lunia. You will be rewarded, I promise you.~ [OH93007] */
  IF ~~ THEN DO ~RemovePaladinHood()
~ EXIT
  IF ~  Global("OHD_azothet_sword","GLOBAL",1)
~ THEN EXTERN ~OHDSWORD~ 7
END

IF ~~ THEN BEGIN 113 // from: 111.1
  SAY #93008 /* ~Hah! Our names will be remembered in legend, <CHARNAME>! The gods themselves do our bidding!~ [OH93008] */
  IF ~~ THEN GOTO 114
END

IF ~~ THEN BEGIN 114 // from: 113.0
  SAY #93009 /* ~I'll not forget how you assisted me in Lunia. You will be rewarded, <CHARNAME>, I promise you that.~ [OH93009] */
  IF ~~ THEN DO ~RemovePaladinHood()
~ EXIT
  IF ~  Global("OHD_azothet_sword","GLOBAL",1)
~ THEN EXTERN ~OHDSWORD~ 7
END

IF ~~ THEN BEGIN 115 // from:
  SAY #93010 /* ~Silence, Azothet! You serve me now—don't ever forget that.~ [OH93010] */
  IF ~~ THEN DO ~RemovePaladinHood()
~ EXIT
END

IF ~~ THEN BEGIN 116 // from:
  SAY #92602 /* ~Saemon Havarian, dead at an angel's hand. The Scroll of Retribution has done its work.~ [OH92602] */
  IF ~~ THEN REPLY #92611 /* ~Remember, that could very easily be us lying there.~ */ DO ~AddJournalEntry(93044,INFO)
~ GOTO 117
  IF ~~ THEN REPLY #92612 /* ~Well. That's mildly unsettling.~ */ DO ~AddJournalEntry(93044,INFO)
~ GOTO 119
  IF ~~ THEN REPLY #92613 /* ~If the gods only knew, eh, Dorn?~ */ DO ~AddJournalEntry(93044,INFO)
~ GOTO 118
END

IF ~~ THEN BEGIN 117 // from: 116.0
  SAY #92603 /* ~But it isn't, <CHARNAME>. The strong survive, as always.~ [OH92603] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 118 // from: 116.2
  SAY #92604 /* ~Someday they will, <CHARNAME>. I'll tell them myself, as they kneel before me.~ [OH92604] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 119 // from: 116.1
  SAY #92605 /* ~Unsettling, <CHARNAME>? Nay. Call it poetic, or glorious, or at the least, amusing.~ [OH92605] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHD_gromnir","AR5002",1)
~ THEN BEGIN 120 // from:
  SAY #92253 /* ~Hold, <CHARNAME>. I recognize that half-orc. When I first heard the name, I suspected as much—but this confirms it. An elder cousin of mine sits before us.~ [OH92253] */
  IF ~~ THEN REPLY #92271 /* ~You're related to Gromnir, a Bhaalspawn?~ */ GOTO 121
END

IF ~~ THEN BEGIN 121 // from: 120.0
  SAY #92254 /* ~We are merely of the same tribe. Our blood relation is less... clear now that I know of his lineage. But I warn you, <CHARNAME>: While our human blood made both Gromnir and me outcasts in our own tribe, he was always different. He took to slaughter a little too eagerly. ~ [OH92254] */
  IF ~~ THEN GOTO 122
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 7
END

IF ~~ THEN BEGIN 122 // from: 121.0
  SAY #92256 /* ~That I, of all people, say this should tell you something of Gromnir's depravity. He celebrated his victories in excessive and disgusting fashion—and bear in mind, I was told this by someone whose mouth was stuffed with raw pig fat at the time. The shamans didn't know what to do with him. He was eventually cast out.~ */
  IF ~~ THEN REPLY #92272 /* ~The blood of Bhaal courses through his veins; I know all too well what it can drive someone to do.~ */ GOTO 123
END

IF ~~ THEN BEGIN 123 // from: 122.0
  SAY #92257 /* ~I as well, <CHARNAME>. I as well.~ [OH92257] */
  IF ~~ THEN DO ~SetGlobal("OHD_gromnir","AR5002",2)
~ EXIT
END

IF ~  Global("OHD_gromnir","AR5002",3)
~ THEN BEGIN 124 // from:
  SAY #92259 /* ~Things are starting to unravel. If Gromnir makes an attempt on our lives, I will not stay my hand.~ [OH92259] */
  IF ~~ THEN REPLY #92274 /* ~You would stand against your own cousin?~ */ GOTO 125
END

IF ~~ THEN BEGIN 125 // from: 124.0
  SAY #92260 /* ~Without hesitation. Family has little value for me, and Gromnir has always been a poor brawler. Even now he holds his weapon foolishly, with a carelessly weak grip. Cutting him down will be a simple matter.~ [OH92260] */
  IF ~~ THEN DO ~SetGlobal("OHD_gromnir","AR5002",4)
SetGlobal("OHD_gromnir_talk","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHDGROM1")
~ EXIT
END

IF ~  Global("OHD_gromnir_talk","GLOBAL",3)
~ THEN BEGIN 126 // from:
  SAY #92262 /* ~Gromnir was less of a pushover than I had anticipated, and yet he was still a fool to stand against us.~ [OH92262] */
  IF ~  !IfValidForPartyDialogue("sarevok")
~ THEN REPLY #92275 /* ~How does it feel to have slain your own kin?~ */ DO ~SetGlobal("OHD_gromnir_talk","GLOBAL",4)
~ GOTO 127
  IF ~  IfValidForPartyDialogue("sarevok")
~ THEN REPLY #92275 /* ~How does it feel to have slain your own kin?~ */ DO ~SetGlobal("OHD_gromnir_talk","GLOBAL",4)
~ EXTERN ~SAREV25J~ 22
END

IF ~~ THEN BEGIN 127 // from: 126.0
  SAY #92264 /* ~Hrmm. It is... strange. Family is of little consequence as far as I am concerned, and I have spurned closer relations in the past. And yet... <CHARNAME>, why does one surround themselves with allies, as you have with me?~ [OH92264] */
  IF ~~ THEN REPLY #92276 /* ~So that I may lead them on adventures the likes of which they will never see again.~ */ GOTO 128
  IF ~~ THEN REPLY #92277 /* ~For protection. There is safety in numbers.~ */ GOTO 129
  IF ~~ THEN REPLY #92278 /* ~I need their strength to accomplish my goals.~ */ GOTO 130
  IF ~~ THEN REPLY #92279 /* ~For companionship. The journey is long, and stories mixed with backtalk are the lifeblood of a traveler.~ */ GOTO 132
END

IF ~~ THEN BEGIN 128 // from: 127.0
  SAY #92266 /* ~Truly? I can say that you have indeed done so, then. But I have no interest in excitement for its own sake, or in entertaining lesser beings. If that is why you lead this motley band, then perhaps you and I are more different than I thought.~ [OH92266] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 129 // from: 127.1
  SAY #92267 /* ~Hrmm. A rare showing of wisdom. You are powerful, <CHARNAME>. More powerful than I, though I am loath to admit it. Yet still you seek protection. I... believe I understand. A battle won with crushing victory is more satisfying than the one you lose by the width of a hair.~ [OH92267] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 130 // from: 127.2
  SAY #92268 /* ~Yes! They are but tools, tools to be used! Exploited! You and I, we are artisans of destruction. We create art each time our swords are drawn. Those who would follow you are merely brushes used to create masterpieces.~ [OH92268] */
  IF ~~ THEN REPLY #92280 /* ~But Dorn, you follow me. Are you a tool to be used?~ */ GOTO 131
END

IF ~~ THEN BEGIN 131 // from: 130.0
  SAY #92269 /* ~Hah! <CHARNAME>, you and I know better than that.~ [OH92269] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 132 // from: 127.3
  SAY #92270 /* ~You fear the calls of the night, the glowing eyes that gaze upon you from the darkness while you make camp? You disappoint me, <CHARNAME>. What tales worth hearing have your companions shared? Marital woes? Their god hasn't looked upon them kindly in the last while? Feh! Yours is a tale of deities and demons, of divinity itself! That you would turn an ear to the mewlings of such mundane creatures disgusts me.~ [OH92270] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHD_homeagain_dorn","OH5400",1)
~ THEN BEGIN 133 // from:
  SAY #92244 /* ~Hah! We've done a great thing this day, <CHARNAME>. We have defied the gods themselves and triumphed! I can scarcely believe it, but the divine blood spattered upon my hands is proof enough.~ [OH92244] */
  IF ~~ THEN REPLY #92249 /* ~I wish that I could be as happy about that as you seem to be. We prevailed today, but the gods have long memories.~ */ GOTO 134
  IF ~~ THEN REPLY #92250 /* ~Not a bad day, to be sure. It won't be easy to top it.~ */ GOTO 136
  IF ~~ THEN REPLY #92251 /* ~What we achieved was more than a great thing. It is the stuff of legends.~ */ GOTO 135
END

IF ~~ THEN BEGIN 134 // from: 133.0
  SAY #92245 /* ~Hrmm. Let them come. They had a scroll with my name on it, but I've got a sword with theirs.~ [OH92245] */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 135 // from: 133.2 134.0
  SAY #92246 /* ~Mark my words, <CHARNAME>. A day is coming when the gods themselves will tremble to hear our names. I can feel it. This is only the beginning... friend.~ [OH92246] */
  IF ~~ THEN DO ~AddJournalEntry(92252,INFO)
SetGlobal("OHD_homeagain_dorn","OH5400",2)
~ EXIT
END

IF ~~ THEN BEGIN 136 // from: 133.1
  SAY #92247 /* ~Have a little faith... friend. I'm sure we'll think of something.~ [OH92247] */
  IF ~~ THEN DO ~AddJournalEntry(92252,INFO)
SetGlobal("OHD_homeagain_dorn","OH5400",2)
~ EXIT
END

IF ~~ THEN BEGIN 137 // from:
  SAY #92216 /* ~Damn you, <CHARNAME>! And damn me for letting you lead me to my doom!~ [OH92216] */
  IF ~~ THEN DO ~SetGlobal("OHD_timeout","OH5500",2)
SetGlobal("OHD_LuniaHostile","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 138 // from:
  SAY #92203 /* ~You'll know it twice as well soon, fool!~ [OH92203] */
  IF ~~ THEN DO ~SetGlobal("OHD_bollreturns","OH5500",3)
~ EXIT
END

IF ~~ THEN BEGIN 139 // from:
  SAY #92108 /* ~"Would" defile it? We HAVE defiled it, you silver-scaled vermin.~ [OH92108] */
  IF ~~ THEN REPLY #92148 /* ~We don't have time for this, Dorn. If they close the portals, we'll have no way to escape!~ */ GOTO 141
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #92149 /* ~If we do this, we do it quickly. Anyone who falls gets left behind. Understood?~ */ EXTERN ~OHDDIXTH~ 8
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #92149 /* ~If we do this, we do it quickly. Anyone who falls gets left behind. Understood?~ */ GOTO 145
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #92150 /* ~And we're about to defile it some more.~ */ EXTERN ~OHDDIXTH~ 6
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #92150 /* ~And we're about to defile it some more.~ */ GOTO 145
END

IF ~~ THEN BEGIN 140 // from:
  SAY #92117 /* ~Don't talk to these silver-scaled vermin, <CHARNAME>. Kill them!~ [OH92117] */
  IF ~~ THEN REPLY #92151 /* ~We don't have time for this, Dorn. If they close the portals, we'll have no way to escape!~ */ GOTO 141
  IF ~~ THEN REPLY #92153 /* ~If we do this, we do it quickly. Anyone who falls gets left behind. Understood?~ */ EXTERN ~OHDDIXTH~ 8
  IF ~~ THEN REPLY #92153 /* ~If we do this, we do it quickly. Anyone who falls gets left behind. Understood?~ */ GOTO 145
  IF ~~ THEN REPLY #92154 /* ~After you, half-orc.~ */ GOTO 145
END

IF ~~ THEN BEGIN 141 // from: 139.0 140.0
  SAY #92118 /* ~Count your blessings, snakes!~ [OH92118] */
  IF ~~ THEN DO ~ActionOverride("OHDDIXTH",Enemy())
ActionOverride("OHDDDOLR",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 142 // from:
  SAY #92130 /* ~Die for Ur-Gothoz, dragon!~ [OH92130] */
  IF ~~ THEN DO ~ActionOverride("OHDDIXTH",Enemy())
ActionOverride("OHDDDOLR",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 143 // from:
  SAY #92131 /* ~Dragon's blood for my patron, Azothet!~ [OH92131] */
  IF ~~ THEN DO ~ActionOverride("OHDDIXTH",Enemy())
ActionOverride("OHDDDOLR",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 144 // from:
  SAY #92136 /* ~From Lunia to the Abyss, Tyr-lover!~ [OH92136] */
  IF ~~ THEN DO ~ActionOverride("OHDDIXTH",Enemy())
ActionOverride("OHDDDOLR",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 145 // from: 139.2 139.4 140.2 140.3
  SAY #92109 /* ~Any who fall get left behind. Agreed?~ [OH92109] */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 6
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 10
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICON25J~ 50
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 19
  IF ~  IfValidForPartyDialogue("haerdalis")
~ THEN EXTERN ~HAERD25J~ 19
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN EXTERN ~EDWIN25J~ 16
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 14
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGA25J~ 27
END

IF ~  Global("OHD_planetar","OH5400",1)
~ THEN BEGIN 146 // from:
  SAY #89622 /* ~Hold, <CHARNAME>! Something appears!~ [OH89622] */
  IF ~~ THEN DO ~SetGlobal("OHD_planetar","OH5400",2)
~ EXIT
END

IF ~~ THEN BEGIN 147 // from:
  SAY #89626 /* ~That's precisely what it is.~ [OH89626] */
  IF ~~ THEN EXTERN ~OHDPLANJ~ 9
END

IF ~~ THEN BEGIN 148 // from:
  SAY #89629 /* ~With me, <CHARNAME>! Help me drive this prancing cockatiel back to Lunia!~ [OH89629] */
  IF ~~ THEN DO ~ActionOverride("OHDPLANJ",Enemy())
~ EXIT
END

IF ~  Global("OHD_planetar","OH5400",7)
~ THEN BEGIN 149 // from:
  SAY #89631 /* ~We have triumphed... for the moment. Planetars are implacable foes. As long as my name is in this Scroll of Retribution, she and her kind will keep on coming, in greater and greater numbers.~ [OH89631] */
  IF ~~ THEN REPLY #89646 /* ~Things will only get worse from here.~ */ DO ~SetGlobal("OHD_planetar","OH5400",8)
EraseJournalEntry(90346)
AddJournalEntry(90346,QUEST_DONE)
AddJournalEntry(89660,QUEST)
AddJournalEntry(89658,INFO)
~ GOTO 150
  IF ~~ THEN REPLY #89647 /* ~And now my name's going in the Scroll. Great.~ */ DO ~SetGlobal("OHD_planetar","OH5400",8)
EraseJournalEntry(90346)
AddJournalEntry(90346,QUEST_DONE)
AddJournalEntry(89660,QUEST)
AddJournalEntry(89658,INFO)
~ GOTO 156
  IF ~~ THEN REPLY #89648 /* ~There must be a way to erase our names from the Scroll.~ */ DO ~SetGlobal("OHD_planetar","OH5400",8)
EraseJournalEntry(90346)
AddJournalEntry(90346,QUEST_DONE)
AddJournalEntry(89660,QUEST)
AddJournalEntry(89658,INFO)
~ GOTO 151
END

IF ~~ THEN BEGIN 150 // from: 149.0
  SAY #89632 /* ~They will, until our names are removed from the scroll.~ [OH89632] */
  IF ~~ THEN REPLY #89649 /* ~Is that even possible?~ */ GOTO 156
  IF ~~ THEN REPLY #89650 /* ~Where is the Scroll kept?~ */ GOTO 151
  IF ~~ THEN REPLY #89651 /* ~What are you suggesting, here, Dorn?~ */ GOTO 158
END

IF ~~ THEN BEGIN 151 // from: 149.2 150.1
  SAY #89633 /* ~Most likely in Lunia.~ [OH89633] */
  IF ~  OR(3)
PartyHasItem("ohdsw2hb")
PartyHasItem("ohdsw2hc")
PartyHasItem("ohdsw2hd")
~ THEN EXTERN ~OHDSWORD~ 10
  IF ~  !PartyHasItem("ohdsw2hb")
!PartyHasItem("ohdsw2hc")
!PartyHasItem("ohdsw2hd")
~ THEN GOTO 156
END

IF ~~ THEN BEGIN 152 // from:
  SAY #89635 /* ~You are being uncharacteristically helpful, Azothet.~ [OH89635] */
  IF ~~ THEN EXTERN ~OHDSWORD~ 11
END

IF ~~ THEN BEGIN 153 // from:
  SAY #89636 /* ~You are being uncharacteristically helpful, Ur-Gothoz.~ [OH89636] */
  IF ~~ THEN EXTERN ~OHDSWORD~ 11
END

IF ~~ THEN BEGIN 154 // from: 155.0 156.2
  SAY #89638 /* ~What I'm suggesting is that we go to war, <CHARNAME>. We go to war with Heaven.~ [OH89638] */
  IF ~~ THEN DO ~SetGlobal("ohd_portalon","OH5400",1)
~ EXIT
END

IF ~~ THEN BEGIN 155 // from:
  SAY #89639 /* ~With this feather from the planetar's wing, I can open a portal to Lunia any time I wish.~ [OH89639] */
  IF ~~ THEN GOTO 154
END

IF ~~ THEN BEGIN 156 // from: 149.1 150.0 151.1
  SAY #89640 /* ~We have a feather from the planetar's wing. That should enable us to open a portal to Lunia.~ [OH89640] */
  IF ~~ THEN REPLY #89655 /* ~And what do we do then?~ */ GOTO 157
  IF ~~ THEN REPLY #89656 /* ~Isn't Lunia the exact place we should be avoiding at all costs?~ */ GOTO 158
  IF ~~ THEN REPLY #89657 /* ~You suggest we attack the gods in their place of power?~ */ GOTO 154
END

IF ~~ THEN BEGIN 157 // from: 156.0
  SAY #89641 /* ~Then, <CHARNAME>? Then we go to war. We go to war with Heaven.~ [OH89641] */
  IF ~~ THEN DO ~SetGlobal("ohd_portalon","OH5400",1)
~ EXIT
END

IF ~~ THEN BEGIN 158 // from: 150.2 156.1
  SAY #89642 /* ~Not if we want to clear our names from the Scroll of Retribution. Not if we want to live.~ [OH89642] */
  IF ~~ THEN DO ~SetGlobal("ohd_portalon","OH5400",1)
~ EXIT
END

IF ~~ THEN BEGIN 159 // from:
  SAY #92101 /* ~Come and try it! The gods can always use more martyrs!~ [OH92101] */
  IF ~~ THEN DO ~SetGlobal("OHD_gods_damned_martyrs","OH5500",2)
~ EXIT
END

IF ~  Global("OHD_finished_comments","OH5500",1)
~ THEN BEGIN 160 // from:
  SAY #92099 /* ~There, it is done. Our mission is finished, and we should move quickly to leave. Cut down all who oppose us!~ [OH92099] */
  IF ~~ THEN DO ~SetGlobal("OHD_finished_comments","OH5500",2)
~ EXIT
END

IF ~~ THEN BEGIN 161 // from:
  SAY #91387 /* ~And my name is the last you'll ever hear!~ [OH91387] */
  IF ~~ THEN DO ~ActionOverride("OHDRDEF",Enemy())
ActionOverride("OHDNAIMA",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 162 // from:
  SAY #91970 /* ~Get ready to eat your own fingers, scribe.~ [OH91970] */
  IF ~~ THEN DO ~ActionOverride("OHDRDEF",Enemy())
ActionOverride("OHDNAIMA",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 163 // from:
  SAY #91974 /* ~To the Abyss with you, secretary!~ [OH91974] */
  IF ~~ THEN DO ~ActionOverride("OHDRDEF",Enemy())
ActionOverride("OHDNAIMA",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 164 // from:
  SAY #91425 /* ~Enough blather! I'll see you dead!~ [OH91425] */
  IF ~~ THEN EXTERN ~OHDRDEF~ 22
END

IF ~~ THEN BEGIN 165 // from:
  SAY #91425 /* ~Enough blather! I'll see you dead!~ [OH91425] */
  IF ~~ THEN EXTERN ~OHDRDEF~ 22
END

IF ~~ THEN BEGIN 166 // from:
  SAY #91434 /* ~I'll not let this sanctimonious cretin stand between us and the scroll!~ [OH91434] */
  IF ~~ THEN DO ~AddJournalEntry(91526,INFO)
ActionOverride("OHDRDEF",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 167 // from:
  SAY #91438 /* ~Death to the righteous!~ [OH91438] */
  IF ~~ THEN DO ~AddJournalEntry(91526,INFO)
ActionOverride("OHDRDEF",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 168 // from:
  SAY #91462 /* ~No excuses! Die for your wretched god!~ [OH91462] */
  IF ~~ THEN DO ~AddJournalEntry(91526,INFO)
ActionOverride("OHDRDEF",Enemy())
Attack("OHDNAIMA")
~ EXIT
END

IF ~~ THEN BEGIN 169 // from:
  SAY #91465 /* ~Die as you lived, righteous and blind fools!~ [OH91465] */
  IF ~~ THEN DO ~AddJournalEntry(91526,INFO)
ActionOverride("OHDRDEF",Enemy())
Attack("OHDNAIMA")
~ EXIT
END

IF ~~ THEN BEGIN 170 // from:
  SAY #91467 /* ~Die as you lived, righteous and blind!~ [OH91467] */
  IF ~~ THEN DO ~AddJournalEntry(91526,INFO)
ActionOverride("OHDRDEF",Enemy())
Attack("OHDNAIMA")
~ EXIT
END

IF ~  Global("OHD_playerkillstree","OH5500",3)
~ THEN BEGIN 171 // from:
  SAY #90142 /* ~Mine must be the hand that corrupts this tree!~ [OH90142] */
  IF ~~ THEN REPLY #90158 /* ~Dorn, please. Leave this to me.~ */ DO ~SetGlobal("OHD_playerkillstree","OH5500",4)
~ EXIT
  IF ~~ THEN REPLY #90159 /* ~You idiot, you're going to get us killed!~ */ DO ~SetGlobal("OHD_playerkillstree","OH5500",4)
~ EXIT
  IF ~~ THEN REPLY #90160 /* ~I told you I'd take care of it.~ */ DO ~SetGlobal("OHD_playerkillstree","OH5500",4)
~ EXIT
END

IF ~  Global("OHD_playerkillstree","OH5500",5)
Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN BEGIN 172 // from:
  SAY #90143 /* ~YES! Ur-Gothoz is pleased!~ [OH90143] */
  IF ~~ THEN REPLY #90161 /* ~I'm glad to hear it, but I'd be even more glad if NOBODY ELSE heard it.~ */ GOTO 174
  IF ~~ THEN REPLY #90162 /* ~I can't tell you how terribly happy I am for him. Let's get out of here before someone notices what you've done.~ */ GOTO 177
  IF ~~ THEN REPLY #90163 /* ~Dorn, I swear, if we make it out of Lunia, you and I are going to have words about this.~ */ GOTO 178
END

IF ~  Global("OHD_playerkillstree","OH5500",5)
Global("OHD_azothet_patron","GLOBAL",1)
~ THEN BEGIN 173 // from:
  SAY #90144 /* ~YES! Azothet's delight knows no bounds!~ [OH90144] */
  IF ~~ THEN REPLY #90161 /* ~I'm glad to hear it, but I'd be even more glad if NOBODY ELSE heard it.~ */ GOTO 174
  IF ~~ THEN REPLY #99391 /* ~I can't tell you how terribly happy I am for her. Let's get out of here before someone notices what you've done.~ */ GOTO 177
  IF ~~ THEN REPLY #90163 /* ~Dorn, I swear, if we make it out of Lunia, you and I are going to have words about this.~ */ GOTO 178
END

IF ~~ THEN BEGIN 174 // from: 172.0 173.0
  SAY #90145 /* ~I care not! All that matters is my patron's pleasure!~ [OH90145] */
  IF ~~ THEN DO ~SetGlobal("OHD_playerkillstree","OH5500",6)
~ EXIT
END

IF ~~ THEN BEGIN 175 // from:
  SAY #90148 /* ~What Ur-Gothoz wills!~ [OH90148] */
  IF ~~ THEN DO ~ActionOverride("OHDZARA",Enemy())
ActionOverride("OHDRIKKO",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 176 // from:
  SAY #90149 /* ~Whatever my patron, Azothet, desires!~ [OH90149] */
  IF ~~ THEN DO ~ActionOverride("OHDZARA",Enemy())
ActionOverride("OHDRIKKO",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 177 // from: 172.1 173.1
  SAY #90150 /* ~Very well!~ [OH90150] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 178 // from: 172.2 173.2
  SAY #90151 /* ~If you would challenge me, <CHARNAME>, do it here and now.~ [OH90151] */
  IF ~~ THEN DO ~SetGlobal("OHD_playerkillstree","OH5500",8)
~ EXIT
END

IF ~~ THEN BEGIN 179 // from:
  SAY #90154 /* ~Die for Ur-Gothoz!~ [OH90154] */
  IF ~~ THEN DO ~ActionOverride("OHDZARA",Enemy())
ActionOverride("OHDRIKKO",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 180 // from:
  SAY #90155 /* ~I shed her blood for you, Azothet!~ [OH90155] */
  IF ~~ THEN DO ~ActionOverride("OHDZARA",Enemy())
ActionOverride("OHDRIKKO",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 181 // from:
  SAY #90113 /* ~I would.~ [OH90113] */
  IF ~~ THEN EXTERN ~OHDZARA~ 8
END

IF ~~ THEN BEGIN 182 // from:
  SAY #90124 /* ~Let's see how ready you are, fool!~ [OH90124] */
  IF ~~ THEN DO ~ActionOverride("OHDZARA",Enemy())
ActionOverride("OHDRIKKO",Enemy())
~ EXIT
END

IF ~  Global("OHD_dornkillstree","OH5500",2)
~ THEN BEGIN 183 // from:
  SAY #90105 /* ~It is done.~ [OH90105] */
  IF ~  !Global("OHD_azothet_sword","GLOBAL",1)
!Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN REPLY #90110 /* ~Good. Let's get out of here before anyone realizes.~ */ DO ~SetGlobal("OHD_dornkillstree","OH5500",3)
~ EXIT
  IF ~  OR(2)
Global("OHD_azothet_sword","GLOBAL",1)
Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN REPLY #90110 /* ~Good. Let's get out of here before anyone realizes.~ */ DO ~SetGlobal("OHD_dornkillstree","OH5500",3)
~ EXTERN ~OHDSWORD~ 12
  IF ~~ THEN REPLY #90111 /* ~Are you sure? Nothing's happening.~ */ DO ~SetGlobal("OHD_dornkillstree","OH5500",3)
~ GOTO 185
  IF ~  !Global("OHD_azothet_sword","GLOBAL",1)
!Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN REPLY #90112 /* ~Excellent.~ */ DO ~SetGlobal("OHD_dornkillstree","OH5500",3)
~ EXIT
  IF ~  OR(2)
Global("OHD_azothet_sword","GLOBAL",1)
Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN REPLY #90112 /* ~Excellent.~ */ DO ~SetGlobal("OHD_dornkillstree","OH5500",3)
~ EXTERN ~OHDSWORD~ 12
END

IF ~~ THEN BEGIN 184 // from:
  SAY #90107 /* ~I like you where you are, demon.~ [OH90107] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 185 // from: 183.2
  SAY #90108 /* ~It will, and soon. We'd best be away from here before that happens.~ [OH90108] */
  IF ~  !Global("OHD_azothet_sword","GLOBAL",1)
!Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN EXIT
  IF ~  OR(2)
Global("OHD_azothet_sword","GLOBAL",1)
Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN EXTERN ~OHDSWORD~ 12
END

IF ~~ THEN BEGIN 186 // from:
  SAY #90109 /* ~We'd best be on our way before anyone realizes what has happened.~ [OH90109] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 187 // from:
  SAY #89984 /* ~Might I have a word in private, <CHARNAME>?~ [OH89984] */
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN REPLY #90056 /* ~Of course, Dorn.~ */ GOTO 190
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN REPLY #90056 /* ~Of course, Dorn.~ */ GOTO 191
  IF ~~ THEN REPLY #90058 /* ~Later, Dorn.~ */ GOTO 188
  IF ~~ THEN REPLY #90060 /* ~Say your piece, Dorn.~ */ GOTO 189
END

IF ~~ THEN BEGIN 188 // from: 187.2
  SAY #89986 /* ~NOW, <CHARNAME>.~ [OH89986] */
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN REPLY #90062 /* ~Very well, if you insist.~ */ GOTO 190
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN REPLY #90062 /* ~Very well, if you insist.~ */ GOTO 191
END

IF ~~ THEN BEGIN 189 // from: 187.3
  SAY #89989 /* ~In private, <CHARNAME>.~ [OH89989] */
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN REPLY #90062 /* ~Very well, if you insist.~ */ GOTO 190
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN REPLY #90062 /* ~Very well, if you insist.~ */ GOTO 191
END

IF ~~ THEN BEGIN 190 // from: 187.0 188.0 189.0
  SAY #89991 /* ~Ur-Gothoz demands the tree's corruption.~ [OH89991] */
  IF ~~ THEN REPLY #90066 /* ~And how does he propose you accomplish this?~ */ GOTO 193
  IF ~~ THEN REPLY #90068 /* ~If he wants the tree corrupted, he can damn well come do it himself.~ */ GOTO 192
  IF ~~ THEN REPLY #90069 /* ~Ur-Gothoz demands too much.~ */ GOTO 192
END

IF ~~ THEN BEGIN 191 // from: 187.1 188.1 189.1
  SAY #89994 /* ~Azothet commands me to destroy the tree.~ [OH89994] */
  IF ~~ THEN REPLY #90070 /* ~She what? How are you supposed to manage that?~ */ GOTO 193
  IF ~~ THEN REPLY #90071 /* ~Azothet can take a flying leap into the Abyss.~ */ GOTO 192
  IF ~~ THEN REPLY #90072 /* ~Azothet is more eager to see you perish than I expected.~ */ GOTO 192
END

IF ~~ THEN BEGIN 192 // from: 190.1 190.2 191.1 191.2
  SAY #89996 /* ~I must do as my patron bids.~ [OH89996] */
  IF ~~ THEN REPLY #90073 /* ~Of course. How will you do the deed?~ */ GOTO 193
  IF ~  Global("OHD_azothet_sword","GLOBAL",1)
!Global("OHD_urgothoz_sword","GLOBAL",1)
~ THEN REPLY #90074 /* ~How many times must I hear this song before you tire of singing it?~ */ GOTO 194
  IF ~  Global("OHD_urgothoz_sword","GLOBAL",1)
!Global("OHD_azothet_sword","GLOBAL",1)
~ THEN REPLY #90074 /* ~How many times must I hear this song before you tire of singing it?~ */ GOTO 195
  IF ~~ THEN REPLY #90075 /* ~You're a damned fool, Dorn. You should have had done with patrons once and for all in the great tree.~ */ GOTO 196
END

IF ~~ THEN BEGIN 193 // from: 190.0 191.0 192.0 194.0 195.0
  SAY #89998 /* ~A divine sword plunged into the tree's base should get the job done.~ [OH89998] */
  IF ~~ THEN REPLY #90076 /* ~You go get a sword. I'm going to take advantage of the divine flesh.~ */ DO ~SetGlobal("OHD_dornkillstree","OH5500",1)
~ EXIT
  IF ~~ THEN REPLY #90077 /* ~Fortunately, there's plenty of those around. Unfortunately, you're going to use one to corrupt a holy tree and get us both killed.~ */ GOTO 204
END

IF ~~ THEN BEGIN 194 // from: 192.1
  SAY #90000 /* ~As many times as Ur-Gothoz requires.~ [OH90000] */
  IF ~~ THEN GOTO 193
END

IF ~~ THEN BEGIN 195 // from: 192.2
  SAY #90002 /* ~For as long as she commands me, I'll sing as many verses as Azothet deems fit.~ [OH90002] */
  IF ~~ THEN GOTO 193
END

IF ~~ THEN BEGIN 196 // from: 192.3
  SAY #90005 /* ~You call me a fool, <CHARNAME>?~ [OH90005] */
  IF ~~ THEN REPLY #90078 /* ~Of course not, Dorn. Why would I ever do that?~ */ GOTO 204
  IF ~~ THEN REPLY #90079 /* ~I call myself a fool for ever coming to this place. But I'd rather live as a fool than die as one like your patron proposes.~ */ GOTO 200
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,13,CHR)
~ THEN REPLY #90080 /* ~Lower your voice or I'll call you a dead fool.~ */ GOTO 197
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,12,CHR)
~ THEN REPLY #90080 /* ~Lower your voice or I'll call you a dead fool.~ */ GOTO 198
END

IF ~~ THEN BEGIN 197 // from: 196.2
  SAY #98216 /* ~You dare speak to me thus? The only thing you'll call me is your killer!~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 198 // from: 196.3
  SAY #90007 /* ~Count yourself lucky we are where we are, <PRO_RACE>. ~ [OH90007] */
  IF ~~ THEN REPLY #90081 /* ~Yeah, I don't think that's going to happen. Now let's find the Scroll and do what we came here to do.~ */ GOTO 199
  IF ~~ THEN REPLY #90082 /* ~It's your good fortune, Dorn.~ */ GOTO 207
END

IF ~~ THEN BEGIN 199 // from: 198.0
  SAY #90010 /* ~We shall—after I deal with the tree.~ [OH90010] */
  IF ~~ THEN DO ~SetGlobal("OHD_dornkillstree","OH5500",1)
~ EXIT
END

IF ~~ THEN BEGIN 200 // from: 196.1
  SAY #90012 /* ~Do as you will, <PRO_RACE>. Leave the tree to me.~ [OH90012] */
  IF ~~ THEN REPLY #90083 /* ~I can't let you do that, Dorn.~ */ GOTO 201
  IF ~~ THEN REPLY #90084 /* ~No. I'll do it.~ */ GOTO 203
  IF ~~ THEN REPLY #90085 /* ~Finish it quickly, and please, for once in your misbegotten life, try not to call attention to yourself.~ */ GOTO 208
END

IF ~~ THEN BEGIN 201 // from: 200.0
  SAY #90014 /* ~You think you can stop me?~ [OH90014] */
  IF ~~ THEN REPLY #90086 /* ~I think I must.~ */ GOTO 202
  IF ~~ THEN REPLY #90087 /* ~You're as subtle as an umber hulk in an antiques shop. Let me handle the tree.~ */ GOTO 203
  IF ~~ THEN REPLY #90088 /* ~I think you're going to get us killed.~ */ GOTO 204
END

IF ~~ THEN BEGIN 202 // from: 201.0 204.2
  SAY #90019 /* ~Damn you, <CHARNAME>! This wasn't how I wanted things to end.~ [OH90019] */
  IF ~~ THEN REPLY #90089 /* ~Wait, we don't have to end things like this.~ */ GOTO 207
  IF ~~ THEN REPLY #90090 /* ~Fine. Have at thee, Dorn Il-Khan!~ */ DO ~LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 203 // from: 200.1 201.1
  SAY #90022 /* ~I knew there was a reason I liked you, <CHARNAME>.~ [OH90022] */
  IF ~~ THEN DO ~AddJournalEntry(90095,INFO)
SetGlobal("OHD_playerkillstree","OH5500",1)
SetGlobal("OHD_treereminder","OH5500",1)
SetGlobalTimer("OHD_treereminder_timer","OH5500",300)
~ EXIT
END

IF ~~ THEN BEGIN 204 // from: 193.1 196.0 201.2
  SAY #90025 /* ~Damn it, <CHARNAME>, as a babe at your mother's teat, I doubt you whined so much.~ [OH90025] */
  IF ~~ THEN REPLY #90091 /* ~I never knew my mother, Dorn. Go, do what you're going to do, and be quick about it.~ */ GOTO 205
  IF ~~ THEN REPLY #90092 /* ~Well, why would I? As a babe with a teat, I was probably in good spirits.~ */ GOTO 206
  IF ~~ THEN REPLY #90093 /* ~You go too far, half-orc.~ */ GOTO 202
END

IF ~~ THEN BEGIN 205 // from: 204.0
  SAY #90028 /* ~I will be.~ [OH90028] */
  IF ~~ THEN DO ~AddJournalEntry(90095,INFO)
SetGlobal("OHD_dornkillstree","OH5500",1)
~ EXIT
END

IF ~~ THEN BEGIN 206 // from: 204.1
  SAY #90032 /* ~Keep that image in mind and be silent a moment while I deal with the silver tree.~ [OH90032] */
  IF ~~ THEN DO ~AddJournalEntry(90095,INFO)
SetGlobal("OHD_dornkillstree","OH5500",1)
~ EXIT
END

IF ~~ THEN BEGIN 207 // from: 198.1 202.0
  SAY #90034 /* ~When we're out of this place, you and I are going to talk about this, <CHARNAME>. But right now, I've other matters to attend to.~ [OH90034] */
  IF ~~ THEN DO ~AddJournalEntry(90095,INFO)
SetGlobal("OHD_dornkillstree","OH5500",1)
~ EXIT
END

IF ~~ THEN BEGIN 208 // from: 200.2
  SAY #90036 /* ~I'll see what I can do.~ [OH90036] */
  IF ~~ THEN DO ~AddJournalEntry(90095,INFO)
SetGlobal("OHD_dornkillstree","OH5500",1)
~ EXIT
END

IF ~  Global("OHD_treereminder","OH5500",2)
~ THEN BEGIN 209 // from:
  SAY #90038 /* ~<CHARNAME>. When are you going to deal with the tree?~ [OH90038] */
  IF ~~ THEN DO ~SetGlobal("OHD_treereminder","OH5500",3)
SetGlobalTimer("OHD_treereminder_timer","OH5500",300)
~ EXIT
END

IF ~  Global("OHD_treereminder","OH5500",4)
~ THEN BEGIN 210 // from:
  SAY #90039 /* ~My patron grows impatient, <CHARNAME>. The tree must be corrupted, now.~ [OH90039] */
  IF ~~ THEN DO ~SetGlobal("OHD_treereminder","OH5500",5)
SetGlobalTimer("OHD_treereminder_timer","OH5500",300)
~ EXIT
END

IF ~  Global("OHD_treereminder","OH5500",6)
~ THEN BEGIN 211 // from:
  SAY #90040 /* ~Damn your lying tongue, <CHARNAME>! I'll kill the tree myself.~ [OH90040] */
  IF ~~ THEN DO ~SetGlobal("OHD_treereminder","OH5500",7)
SetGlobal("OHD_dornkillstree","OH5500",1)
~ EXIT
END

IF ~~ THEN BEGIN 212 // from:
  SAY #85443 /* ~Enough! No more words. Let the killing commence!~ */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_z","OH7300",1)
SetGlobal("OHH_phreya","OH7300",2)
~ EXIT
END

IF ~~ THEN BEGIN 213 // from:
  SAY #85461 /* ~I'll tear your web to shreds!~ */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya","OH7300",2)
~ EXIT
END

IF ~  Global("OHH_necroticcomment","OH7300",1)
InParty("hexxat")
~ THEN BEGIN 214 // from:
  SAY #85598 /* ~The necrotic barrier rips and tears at your living flesh. Only something already dead can cross this barrier.~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 209
END

IF ~~ THEN BEGIN 215 // from:
  SAY #85600 /* ~It wouldn't.~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 210
END

IF ~  Global("OHH_necroticcomment","OH7300",1)
!InParty("hexxat")
~ THEN BEGIN 216 // from:
  SAY #85614 /* ~A necrotic barrier. The living cannot pass through here.~ */
  IF ~~ THEN REPLY #85618 /* ~Are you sure?~ */ DO ~SetGlobal("OHH_necroticcomment","OH7300",2)
AddJournalEntry(86490,INFO)
~ GOTO 217
  IF ~~ THEN REPLY #85619 /* ~There must be a way to get through.~ */ DO ~SetGlobal("OHH_necroticcomment","OH7300",2)
AddJournalEntry(86490,INFO)
~ GOTO 218
  IF ~~ THEN REPLY #85620 /* ~There must be something we can do to disrupt the barrier.~ */ DO ~SetGlobal("OHH_necroticcomment","OH7300",2)
AddJournalEntry(86490,INFO)
~ GOTO 219
END

IF ~~ THEN BEGIN 217 // from: 216.0
  SAY #85615 /* ~Feel free to test it and find out for yourself.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 218 // from: 216.1
  SAY #85616 /* ~There is. But dying would defeat the purpose of this venture.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 219 // from: 216.2
  SAY #85617 /* ~Undoubtedly. But we might spend the rest of eternity figuring out what it is.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 220 // from:
  SAY #85766 /* ~It can—if it knows the penalty for treachery is greater than doing what it promises.~ */
  IF ~~ THEN EXTERN ~OHHKORK~ 9
END

IF ~~ THEN BEGIN 221 // from:
  SAY #85767 /* ~Just say the word, <CHARNAME>...~ */
  IF ~~ THEN EXTERN ~OHHKORK~ 9
END

IF ~~ THEN BEGIN 222 // from:
  SAY #86276 /* ~You've accomplished much. You cannot deny it.~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 286
END

IF ~  Global("OHH_hexxatdeadcomments","GLOBAL",1)
~ THEN BEGIN 223 // from:
  SAY #86292 /* ~There's nothing here to mourn. She got what she desired, and that's the end of it.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatdeadcomments","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 224 // from:
  SAY #102317 /* ~We will kill him, woman, but fret not—you'll not live to see it!~ */
  IF ~True()~ THEN EXTERN ~HGNYA01~ 30
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 7
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 18
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 7
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 13
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 316
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 43
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 247
END

IF ~~ THEN BEGIN 225 // from:
  SAY #102321 /* ~A worthy ally, if not a particularly trustworthy one.~ */
  IF ~True()~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~KELDO25J~ 5
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~HAERD25J~ 6
  IF ~IsValidForPartyDialog("Jaheira")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~JAHEI25J~ 30
  IF ~IsValidForPartyDialog("Valygar")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~VALYG25J~ 15
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 250
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 45
END
