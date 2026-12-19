// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICON25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICON25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #65917 /* ~I have no objection to pain, fool. I would stand by <CHARNAME> regardless.~ */
  IF ~~ THEN EXTERN ~HGWRA01~ 24
END

IF ~~ THEN BEGIN 1 // from:
  SAY #65995 /* ~This is an attempt at manipulation? Bringing an image of my brother before me?~ */
  IF ~~ THEN EXTERN ~LOVEONE3~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #65997 /* ~Dalninuk... my little brother. You were never much of a drow. I used to... No... no, you cannot be him. It is a lie.~ */
  IF ~~ THEN EXTERN ~LOVEONE3~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #65999 /* ~No! Nau! Valas... I... we were surrounded; I had no choice...~ */
  IF ~~ THEN EXTERN ~LOVEONE3~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66001 /* ~Nau! Enough! Ssussun pholor dos! <CHARNAME>, I cannot take this! Make it stop!~ */
  IF ~~ THEN REPLY #66002 /* ~Valas, this wasn't her fault! Stop this!~ */ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #66003 /* ~Stop, Gorion! She doesn't deserve this!~ */ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #66004 /* ~Enough! I won't allow this to continue!~ */ EXTERN ~HGWRA01~ 25
  IF ~  CheckStatGT(Player1,16,WIS)
~ THEN REPLY #66005 /* ~Don't you believe it, Viconia! It's a lie!~ */ EXTERN ~HGWRA01~ 25
END

IF ~~ THEN BEGIN 5 // from:
  SAY #67769 /* ~How amusing you surface-dwellers can be. Instead of reveling in the pleasures of the flesh, you insist on shaming yourselves into guilt over your dalliances. Foolish rivvin!~ */
  IF ~~ THEN EXTERN ~SARTEM01~ 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #67925 /* ~How glorious to finally have the opportunity to grasp your birthright! To take up the reins of power as they are meant to be!~ [VICO2511] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #67926 /* ~Fail to do so and the only point to your having come this far will be to have fought off all those who sought to stop you. There is only one path... take it and perhaps I will even be the first of your clerics one day! Think of it!~ */
  IF ~  True()
~ THEN EXTERN ~FINSOL01~ 28
  IF ~  IfValidForPartyDialogue("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 3
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 11
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~AERIE25J~ 9
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~JAHEI25J~ 9
  IF ~  IfValidForPartyDialogue("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 2
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 10
END

IF ~~ THEN BEGIN 8 // from:
  SAY #67966 /* ~Victory comes to you at long last, my ssinssrigg. It has been an epic struggle, worthy of many tales. You must be pleased... although your choice now cannot be an easy one.~ [VICO2510] */
  IF ~  Alignment("Viconia",MASK_EVIL)
~ THEN REPLY #67967 /* ~What do you think I should do, Viconia?~ */ GOTO 9
  IF ~  !Alignment("Viconia",MASK_EVIL)
~ THEN REPLY #67968 /* ~What do you think I should do, Viconia?~ */ GOTO 14
  IF ~  Alignment("Viconia",MASK_EVIL)
~ THEN REPLY #67969 /* ~I don't want to leave you behind, Viconia. I love you.~ */ GOTO 9
  IF ~  !Alignment("Viconia",MASK_EVIL)
~ THEN REPLY #67970 /* ~I don't want to leave you behind, Viconia. I love you.~ */ GOTO 14
  IF ~  Alignment("Viconia",MASK_EVIL)
~ THEN REPLY #67971 /* ~I feel as if I should see this through and accept my birthright.~ */ GOTO 9
  IF ~  !Alignment("Viconia",MASK_EVIL)
~ THEN REPLY #67972 /* ~I feel as if I should see this through and accept my birthright.~ */ GOTO 14
  IF ~  Alignment("Viconia",MASK_EVIL)
~ THEN REPLY #67973 /* ~No, it isn't easy.~ */ GOTO 9
  IF ~  !Alignment("Viconia",MASK_EVIL)
~ THEN REPLY #67974 /* ~No, it isn't easy.~ */ GOTO 14
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.2 8.4 8.6
  SAY #67975 /* ~I should expect that you would take the power offered by your blood. To do anything else would be an expression of maudlin weakness... and I expect far more from you, <CHARNAME>.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #67976 /* ~I knew once that our relationship was an impossible one and have allowed myself to since be swayed otherwise. But it still holds true. Even you know this now, correct?~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #67977 /* ~If you gave up your heritage, what would we do? Where would we go? What if it was not satisfactory for you... would you not blame me in the end for keeping you from your power?~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #67978 /* ~I will not be responsible for that. As much as part of me might wish you to remain with me, my ssinssrigg... I will be just as pleased to know that you have achieved the power you deserved.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 17.0
  SAY #67979 /* ~It is not easy for my kind to admit such things, so let me just say it now and be done with it. I love you, <CHARNAME>. You are a magnificent male, worthy beyond all measure. Now choose as you should.~ */
  IF ~~ THEN EXTERN ~FINSOL01~ 28
END

IF ~~ THEN BEGIN 14 // from: 8.1 8.3 8.5 8.7
  SAY #67980 /* ~Once, there would have been no question as to what I thought you should do. If power exists, it exists to be taken. To do otherwise is to show weakness and invite death.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #67981 /* ~But... I am not the same drow that I once was. You have planted questions in my head, made me think about my life on the surface. I have changed considerably, thanks to your interference.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #67982 /* ~And this is not necessarily a bad thing. I changed my mind about our relationship, after all. You have brought me much joy... a quality I did not know I was even capable of.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #67983 /* ~I trust that you will make the decision that is right for you. That is not my worry. I would only regret if we parted ways, and I did not... thank you sufficiently. For all you have done.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 18 // from:
  SAY #68079 /* ~Yes... go on to your greater destiny, my ssinssrigg. Be a terror of a power. Be remembered by us all!~ [VICO2523] */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXTERN ~FINSOL01~ 33
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68080 /* ~I think it is a mistake, my foolish ssinssrigg, to give up such power! But... I look forward to a life with you. Perhaps we will be a good thing, you and I... yes?~ [VICO2522] */
  IF ~~ THEN EXTERN ~FINSOL01~ 33
END

IF ~~ THEN BEGIN 20 // from:
  SAY #70391 /* ~See the markings on this rivvil, <CHARNAME>? I have seen the Handmaidens inflict similar defilements on their victims. His death is most permanent—and his last moments most unpleasant.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Sarevok")
~ THEN EXTERN ~SAREV25J~ 9
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN25J~ 22
END

IF ~~ THEN BEGIN 21 // from:
  SAY #70411 /* ~A demon prince is not to be taken lightly, <CHARNAME>... perhaps it would be best to seal this creature in its prison without facing its wrath.~ */
  IF ~~ THEN EXTERN ~GORAPP1~ 11
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERND25J~ 4
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEI25J~ 24
END

IF ~~ THEN BEGIN 22 // from:
  SAY #70436 /* ~No doubt this spirit's misguided sense of duty will make our task more difficult.~ */
  IF ~~ THEN EXTERN ~FSSPIR2~ 2
END

IF ~~ THEN BEGIN 23 // from:
  SAY #70438 /* ~Did I not tell you, <CHARNAME>? Duty gets in our way once more!~ */
  IF ~~ THEN DO ~TriggerActivation("Tran3024",TRUE)
TriggerActivation("Tran3025",TRUE)
TriggerActivation("Tran3026",TRUE)
TriggerActivation("Exit3024",FALSE)
TriggerActivation("Exit3025",FALSE)
TriggerActivation("Exit3026",FALSE)
~ EXIT
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN25J~ 25
END

IF ~~ THEN BEGIN 24 // from:
  SAY #70475 /* ~An admirable effort, if wasted. Without immortality, it will only be a quick trip to return to the grave. Even quicker if <CHARNAME> gives the word, perhaps. ~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 39
END

IF ~~ THEN BEGIN 25 // from:
  SAY #70481 /* ~A foolish gamble, iblith. Had you caused harm to this one... not even your time in Hell would compare to the sufferings I would have visited upon you.~ */
  IF ~~ THEN EXTERN ~SAREV25A~ 42
END

IF ~~ THEN BEGIN 26 // from:
  SAY #70503 /* ~There is... something in this place, abbil. A most disturbing presence. Walk carefully and trust nothing.~ */
  IF ~~ THEN EXTERN ~GORDEMO~ 2
END

IF ~~ THEN BEGIN 27 // from:
  SAY #70540 /* ~So we were to be sacrificed because you were too lazy and weak to do your own task? I say kill him now, <CHARNAME>. Kill them all and let them consider it a lesson learned for crossing you.~ */
  IF ~~ THEN EXTERN ~GORODR1~ 54
END

IF ~~ THEN BEGIN 28 // from:
  SAY #70552 /* ~Do not wet yourself, iblith. I have no inclination of hurting you. If you... I said stand still! Be still, I say! Calm yourself or I shall give you a reason to cringe! I have questions!~ */
  IF ~~ THEN EXTERN ~GORMAD1~ 10
END

IF ~~ THEN BEGIN 29 // from:
  SAY #71321 /* ~I find it strange you should be so intrigued by this... girl's... rather common offer.~ */
  IF ~~ THEN REPLY #71322 /* ~You're right, Viconia... you fulfill all my desires. I don't need this prostitute.~ */ EXTERN ~SARPRO01~ 3
  IF ~~ THEN REPLY #71323 /* ~You aren't the only fish in the sea, Viconia. I like to dip my line in to test the waters now and then.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.1
  SAY #71324 /* ~If it amuses you, go with this trollop, <CHARNAME>. I am certain it will only make you appreciate me all the more.~ */
  IF ~~ THEN EXTERN ~SARPRO01~ 12
END

IF ~~ THEN BEGIN 31 // from:
  SAY #71344 /* ~As a drow, I have no objection to you tasting the passion of another... but this seems like more than a simple sex for money exchange, <CHARNAME>. Be wary of this one.~ */
  IF ~~ THEN EXTERN ~SARPROVF~ 1
END

IF ~~ THEN BEGIN 32 // from:
  SAY #71450 /* ~It galls me to think those darthiir who scamper away in terror are related to my own kind.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGA25J~ 12
END

IF ~~ THEN BEGIN 33 // from:
  SAY #71640 /* ~Hmm. A worthy description, perhaps, though the other drow you mention is nothing compared to me and deserves no mention when I am the topic of discussion. But it is *your* manuscript, yes?~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 34 // from:
  SAY #72431 /* ~Be wary of this one, <CHARNAME>. I come from a world of deceit, lies, and betrayals. I suspect this Kiser would be most comfortable in my homeland.~ */
  IF ~~ THEN EXTERN ~SARKIS01~ 37
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSC25J~ 12
END

IF ~  False()
Global("ohr_viconia_leaves","locals",0)
~ THEN BEGIN 35 // from:
  SAY #84755 /* ~We've come a long way together, <CHARNAME>, but the path you're on—I cannot walk it any further.~ */
  IF ~~ THEN REPLY #84756 /* ~You would leave me?~ */ DO ~SetGlobal("ohr_viconia_leaves","locals",1)
~ GOTO 36
  IF ~~ THEN REPLY #84757 /* ~What? Why not? Oh, right, the Shar-worshipping thing. Ugh.~ */ DO ~SetGlobal("ohr_viconia_leaves","locals",1)
~ GOTO 37
  IF ~~ THEN REPLY #84758 /* ~Seriously? But this is where things get entertaining.~ */ DO ~SetGlobal("ohr_viconia_leaves","locals",1)
~ GOTO 39
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #84759 /* ~You leave me little choice.~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 35.1 36.0 39.0
  SAY #84760 /* ~I cannot knowingly take up arms against those who worship my own goddess.~ */
  IF ~~ THEN REPLY #84761 /* ~Then I guess this is where we part ways.~ */ GOTO 38
  IF ~~ THEN REPLY #84762 /* ~I'll not lose you over this.~ */ GOTO 40
  IF ~~ THEN REPLY #84763 /* ~I don't respond well to ultimatums.~ */ GOTO 41
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #84764 /* ~Oh. I had hoped... It does not matter what I hoped. Goodbye, <CHARNAME>.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 39 // from: 35.2
  SAY #84765 /* ~For you, perhaps.~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 40 // from: 37.1
  SAY #84766 /* ~Then come with me, back to Athkatla or at least away from this madness.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 0
END

IF ~~ THEN BEGIN 41 // from: 37.2
  SAY #84767 /* ~I had hoped to avoid making one. But that is no longer possible. What will it be? Me, or this?~ */
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84768 /* ~You, of course.~ */ EXTERN ~RASAA25J~ 0
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84768 /* ~You, of course.~ */ GOTO 42
  IF ~  InParty("rasaad")
~ THEN REPLY #84769 /* ~I'll always have a special place in my heart for you, Viconia. But I cannot abandon Rasaad now.~ */ GOTO 43
  IF ~~ THEN REPLY #84770 /* ~It's a dwarven stronghold, Viconia. You can hardly expect me to turn back now.~ */ GOTO 43
END

IF ~~ THEN BEGIN 42 // from: 41.1
  SAY #84772 /* ~Let us go, then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 43 // from: 41.2 41.3
  SAY #84773 /* ~Then you abandon me. I would say farewell, <CHARNAME>—but I wouldn't mean it.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 44 // from:
  SAY #82106 /* ~Too far, <CHARNAME>. Too far by far. I cannot stand beside a <PRO_MANWOMAN> who seeks to kill a priest of Shar. You may as well plunge the dagger in my breast.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 96
END

IF ~~ THEN BEGIN 45 // from:
  SAY #82111 /* ~Then this is where we go our separate ways. May you find happiness in the company of this dithering simpleton.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXTERN ~RASAA25J~ 98
END

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",18)
~ THEN BEGIN 46 // from:
  SAY #83179 /* ~<CHARNAME>! He's too powerful! We can't stay here!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",19)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 137
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 2
END

IF ~~ THEN BEGIN 47 // from:
  SAY #82097 /* ~Wait! I am one of you! I am a servant of Shar!~ */
  IF ~~ THEN EXTERN ~OHRSHR21~ 1
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",1)
~ THEN EXTERN ~OHRSHR21~ 2
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",2)
~ THEN EXTERN ~OHRSHR21~ 3
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 48 // from:
  SAY #92223 /* ~We are returned. I shall think long and hard before I follow you anywhere ever again, <CHARNAME>.~ */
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
  IF ~  IfValidForPartyDialogue("imoen2")
~ THEN EXTERN ~IMOEN25J~ 37
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 244
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 13
  IF ~  IfValidForPartyDialogue("haerdalis")
~ THEN EXTERN ~HAERD25J~ 18
END

IF ~~ THEN BEGIN 49 // from:
  SAY #92187 /* ~You have doomed us all, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 0
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 9
END

IF ~~ THEN BEGIN 50 // from:
  SAY #92115 /* ~You have doomed us all, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 6
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 10
END

IF ~  Global("OHH_culak","OH7300",1)
~ THEN BEGIN 51 // from:
  SAY #85562 /* ~Shar's shadow hide me from these eyes of Lolth...~ */
  IF ~~ THEN EXTERN ~OHHCULAK~ 0
END

IF ~  Global("OHH_viccomment","OH7300",2)
~ THEN BEGIN 52 // from:
  SAY #85768 /* ~Your employer should be pleased, Hexxat.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_viccomment","OH7300",3)
~ EXTERN ~HEXXA25J~ 260
END
