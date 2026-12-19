// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DAMBERE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAMBERE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("Talk_Ambere","GLOBAL",0)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 0 // from:
  SAY #21878 /* ~Hnnn...? Well, now... aren't *you* a sight for tired eyes... a new face in Lonelywood, and such a *handsome* one, too. What's your name?~ */
  IF ~~ THEN REPLY #21879 /* ~I'm <GABBER>... who are you?~ */ DO ~SetGlobal("Know_Ambere","GLOBAL",1)
SetGlobal("Talk_Ambere","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #21880 /* ~By the gods... the smell of wine is strong about you, woman. Let your drink rest for a bit, and tell me your name.~ */ DO ~SetGlobal("Know_Ambere","GLOBAL",1)
SetGlobal("Talk_Ambere","GLOBAL",1)
~ GOTO 2
END

IF WEIGHT #1 ~  Global("Talk_Ambere","GLOBAL",0)
Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 1 // from:
  SAY #21881 /* ~Hnnn...? Who are *you*?~ */
  IF ~~ THEN REPLY #21879 /* ~I'm <GABBER>... who are you?~ */ DO ~SetGlobal("Know_Ambere","GLOBAL",1)
SetGlobal("Talk_Ambere","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #21880 /* ~By the gods... the smell of wine is strong about you, woman. Let your drink rest for a bit, and tell me your name.~ */ DO ~SetGlobal("Know_Ambere","GLOBAL",1)
SetGlobal("Talk_Ambere","GLOBAL",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 1.0 1.1
  SAY #21883 /* ~Am-bere Dunn... just Ambere will do... how did you get here? Are you here with one of the caravans?~ */
  IF ~  Global("Know_Tybald","GLOBAL",1)
~ THEN REPLY #21884 /* ~Ambere Dunn... are you Tybald's wife?~ */ GOTO 3
  IF ~  Global("Know_Hailee","GLOBAL",1)
~ THEN REPLY #21885 /* ~You're Hailee's mother?~ */ GOTO 15
  IF ~~ THEN REPLY #21886 /* ~I arrived only recently... and the journey was a difficult one. I've come because of the barbarian threat.~ */ GOTO 21
  IF ~~ THEN REPLY #21887 /* ~How long have you been drinking?~ */ GOTO 19
  IF ~~ THEN REPLY #21888 /* ~I must take my leave, Ambere. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 23.1 26.0 27.0
  SAY #21889 /* ~Tybald's wife...?! Ha! I sleep under his roof at times, but am I his *wife*? In name only... Ha! May his innards freeze and his body be buried in one of his barrels...~ */
  IF ~~ THEN REPLY #21890 /* ~You sound like you bear little love for your husband.~ */ GOTO 4
  IF ~~ THEN REPLY #21891 /* ~I... see. Can you tell me anything of the barbarian threat?~ */ GOTO 21
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #21893 /* ~I bear NO love for that scarecrow of a man. He dragged me here, to the North, to NOWHERE, so he could try to make a few coppers, and I could freeze and die... what a *fool* I was.~ */
  IF ~~ THEN REPLY #21894 /* ~If your life here is such a burden, why don't you leave?~ */ GOTO 5
  IF ~~ THEN REPLY #21895 /* ~I don't think I can help you with your family... can you tell me anything of the barbarian threat?~ */ GOTO 21
  IF ~~ THEN REPLY #21888 /* ~I must take my leave, Ambere. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #21897 /* ~You think I haven't *tried*?! What do YOU know—the caravans aren't running now, and every man I bed promises to take me south... then leaves me here...~ */
  IF ~~ THEN REPLY #21899 /* ~Are you willing to get away from your family and this town so much you would give your body to a stranger?~ */ GOTO 6
  IF ~~ THEN REPLY #21900 /* ~And how many more do you plan to bed to leave here?~ */ GOTO 6
  IF ~~ THEN REPLY #21895 /* ~I don't think I can help you with your family... can you tell me anything of the barbarian threat?~ */ GOTO 21
  IF ~~ THEN REPLY #21888 /* ~I must take my leave, Ambere. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 20.0
  SAY #21903 /* ~I would sleep with a *garrison* if it meant warmer climes and an escape from this frigid hell.~ */
  IF ~~ THEN REPLY #21904 /* ~Have you no *shame*, woman?! What happened to drive you to such a state?~ */ GOTO 7
  IF ~  Gender(LastTalkedToBy,MALE)
Global("Screwed_Ambere","GLOBAL",0)
~ THEN REPLY #21905 /* ~Hmmm. If you have a room where we could be alone, then perhaps we can come to an arrangement.~ */ GOTO 24
  IF ~~ THEN REPLY #21906 /* ~Your weakness *sickens* me. If you would escape, then you should have the strength to do so. If not, you deserve your fate.~ */ GOTO 11
  IF ~~ THEN REPLY #21888 /* ~I must take my leave, Ambere. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #21908 /* ~My husband, that fool, Tybald, brought us here to the North, promising a "bright new future." Now years have passed, yet he *still* labors in his shop. My daughter is a wild thing... more wolf than girl.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #21909 /* ~This is NOT what I wished of my life, and I would do anything to leave it and start anew.~ */
  IF ~~ THEN REPLY #21910 /* ~So you have decided to become every man's thing in the hopes they can promise you something more? You are truly a fool to surrender yourself twice.~ */ GOTO 11
  IF ~~ THEN REPLY #21911 /* ~Your presence here only harms your family... you should leave at once. They will survive, and most likely prosper, without you.~ */ GOTO 9
  IF ~~ THEN REPLY #21912 /* ~Then you are the one who must change your life... and looking for others to change it will only dig you deeper.~ */ GOTO 11
  IF ~~ THEN REPLY #21888 /* ~I must take my leave, Ambere. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #21914 /* ~But... there are no caravans... I can't go alone... perhaps I... could leave with you? I'd be no trouble, I'd... I could... I just couldn't leave by myself...~ */
  IF ~  CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #21915 /* ~My heart bleeds for you—you would gladly leave your family alone, but you cannot bear to be alone yourself? If you truly want to leave, then find the strength and *do* so.~ */ DO ~SetGlobal("Ambere_Family","GLOBAL",1)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18518)
AddJournalEntry(23781,INFO)
~ GOTO 10
  IF ~~ THEN REPLY #21916 /* ~I can't help you. I'm here about the barbarian threat, nothing more.~ */ GOTO 21
  IF ~~ THEN REPLY #21917 /* ~If I were in your position, I would at least make the attempt. Farewell, Ambere.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #21918 /* ~How *dare* you raise your voice to me?! You—I should—I... I *will* leave, then. I'll leave this filthy little town and prove you wrong!~ */
  IF ~~ THEN REPLY #21919 /* ~That is all I ask. Farewell, Ambere.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.2 8.0 8.2
  SAY #21920 /* ~Y... You don't know what it is like...~ */
  IF ~  Global("Screwed_Ambere","GLOBAL",0)
Global("Screwed_Ambere","GLOBAL",0)
CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #21921 /* ~You have an honest husband that does honest work, a beautiful daughter, and a home far removed from the mess of cities to the south, and you claim you *suffer*?~ */ GOTO 12
  IF ~~ THEN REPLY #21922 /* ~I have no desire to speak of this anymore. I'm here about the barbarian threat, nothing more.~ */ GOTO 21
  IF ~~ THEN REPLY #21923 /* ~Granted, I do not... but if I were in your position, I would at least try to improve my situation. Farewell, Ambere.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #21924 /* ~You talk nonsense... my husband makes coppers, barely enough to save from month to month, and my daughter is wilder than the barbarians...~ */
  IF ~~ THEN REPLY #21925 /* ~So your husband makes enough to save, and your daughter has the strength of a barbarian... how can you spit on such blessings? Go to your family; they need you, and you need them.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #21926 /* ~I... it is too *late* for such things. Too much damage has been done...~ */
  IF ~~ THEN REPLY #21927 /* ~Your place is with your family... it is *not* too late. Find your strength and go to them.~ */ DO ~SetGlobal("Ambere_Family","GLOBAL",2)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,18523)
AddJournalEntry(32002,INFO)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #21928 /* ~I... will try.~ */
  IF ~~ THEN REPLY #21919 /* ~That is all I ask. Farewell, Ambere.~ */ DO ~SetGlobal("Move_Ambere","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 2.1 23.2 26.1 27.1
  SAY #21929 /* ~Hailee? That thrice-damned girl! Can't a day go by without that brat getting herself into trouble?! Entirely too much of her idiot father in her...~ */
  IF ~  Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #21930 /* ~I met Hailee by the town well... your son is trapped inside the well and needs your help.~ */ DO ~SetGlobal("Hailee_Joke","GLOBAL",3)
AddJournalEntry(23563,QUEST)
~ GOTO 16
  IF ~~ THEN REPLY #21931 /* ~"Thrice-damned"? Hailee is *your* daughter, isn't she?~ */ GOTO 18
  IF ~~ THEN REPLY #21932 /* ~Never mind. What can you tell me of the barbarian threat to Lonelywood?~ */ GOTO 21
  IF ~~ THEN REPLY #21887 /* ~How long have you been drinking?~ */ GOTO 19
  IF ~~ THEN REPLY #21888 /* ~I must take my leave, Ambere. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #21935 /* ~Oh, my *son*? Ha! Fell hard for one of her little lies, did you?~ */
  IF ~~ THEN REPLY #21938 /* ~Lies? What do you mean?~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #21941 /* ~I *have* no son, yet the brat will tell every traveler who steps into Lonelywood her brother's "fallen in the well," just to put the fear into them.~ */
  IF ~~ THEN REPLY #21942 /* ~Sounds like Hailee could use a mother's hand to guide her away from such things.~ */ GOTO 18
  IF ~~ THEN REPLY #21943 /* ~I... see. What can you tell me of the barbarian threat to Lonelywood?~ */ GOTO 21
  IF ~~ THEN REPLY #21887 /* ~How long have you been drinking?~ */ GOTO 19
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 15.1 17.0
  SAY #22008 /* ~Not mine! I may have birthed her, but I'll have nothing to do with her or her idiot father... by the Hells, how did we even start *talking* about this?~ */
  IF ~~ THEN REPLY #22009 /* ~Let's discuss it no longer, then—I wanted to ask you about the barbarian threat instead.~ */ GOTO 21
  IF ~~ THEN REPLY #21887 /* ~How long have you been drinking?~ */ GOTO 19
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 2.3 15.3 17.2 18.1 26.3
  SAY #22022 /* ~Not long... I was just nursing this until you came in the door. Would you care for some? I think there's more stored in one of the upper rooms...~ */
  IF ~  Gender(LastTalkedToBy,MALE)
Global("Screwed_Ambere","GLOBAL",0)
~ THEN REPLY #22025 /* ~Hmmm. I think I would like to sample some of this wine... and whatever else comes *with* the wine.~ */ GOTO 20
  IF ~~ THEN REPLY #22027 /* ~Not at the moment. I wanted to speak to you about the barbarian threat.~ */ GOTO 21
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0 23.0
  SAY #22029 /* ~That *could* be arranged, stranger... provided when you leave Lonelywood, I travel with you.~ */
  IF ~~ THEN REPLY #22031 /* ~Are you willing to get away from your family and this town so much you would give your body to a stranger?~ */ GOTO 6
  IF ~~ THEN REPLY #22033 /* ~A small price for chasing away the chill of the road, I think. Very well, let's see this room.~ */ DO ~SetGlobal("Screwed_Ambere","GLOBAL",1)
ReputationInc(-1)
FadeToColor([0.0],0)
FadeFromColor([0.0],0)
AddJournalEntry(23562,INFO)
~ EXIT
  IF ~~ THEN REPLY #22046 /* ~No, the price is too high... I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 2.2 3.1 4.1 5.2 9.1 11.1 15.2 17.1 18.0 19.1 26.2 27.2
  SAY #22047 /* ~Wh... *threat*...? Ha! There's no *threat*! The worst that could happen is the Northmen could burn this wretched little town to the ground... best thing that could happen to the place, if you ask me.~ */
  IF ~~ THEN REPLY #22048 /* ~You would be *pleased* if this town... your home... burned to the ground?~ */ GOTO 22
  IF ~~ THEN REPLY #22049 /* ~Do you care nothing for your home... or your family?~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #22050 /* ~Pleased? Nay, *blessed*, for then there would be nothing trapping any of us here.~ */
  IF ~~ THEN REPLY #22051 /* ~Indeed? If the barbarians attacked, they would butcher everyone in this town, including your family.~ */ GOTO 23
  IF ~~ THEN REPLY #22052 /* ~I... must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.1 22.0
  SAY #22053 /* ~My family? We are already dead—another death will not matter... now, *enough* of this talk of barbarians and this damn town... if you won't have a drink, then leave me to mine.~ */
  IF ~  Gender(LastTalkedToBy,MALE)
Global("Screwed_Ambere","GLOBAL",0)
~ THEN REPLY #22054 /* ~Hmmm. I think I would care for some wine... and whatever else comes *with* the wine.~ */ GOTO 20
  IF ~  Global("Know_Tybald","GLOBAL",1)
~ THEN REPLY #22055 /* ~In a moment... you're Tybald's wife, correct?~ */ GOTO 3
  IF ~  Global("Know_Hailee","GLOBAL",1)
~ THEN REPLY #472 /* ~Are you Hailee's mother?~ */ GOTO 15
  IF ~~ THEN REPLY #21519 /* ~I will take my leave, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 6.1
  SAY #22058 /* ~I have a room... can... can you take me south with you, then? Take me from this wretched place?~ */
  IF ~~ THEN REPLY #22059 /* ~All in good time, Ambere... but I make no promises. First, let us see if you *deserve* to be taken from here. Let us retire to your bedchambers.~ */ DO ~SetGlobal("Screwed_Ambere","GLOBAL",1)
ReputationInc(-1)
FadeToColor([0.0],0)
FadeFromColor([0.0],0)
AddJournalEntry(23562,INFO)
~ EXIT
  IF ~~ THEN REPLY #22046 /* ~No, the price is too high... I must take my leave. Farewell.~ */ EXIT
END

IF WEIGHT #2 ~  GlobalGT("Talk_Ambere","GLOBAL",0)
GlobalGT("Ambere_Family","GLOBAL",1)
~ THEN BEGIN 25 // from:
  SAY #22061 /* ~Your words struck me deeply, stranger. For your sake... for my family's sake... I will try to make things better within this household.~ */
  IF ~~ THEN REPLY #21919 /* ~That is all I ask. Farewell, Ambere.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 27 even though they appear after this state */
~  GlobalGT("Talk_Ambere","GLOBAL",0)
~ THEN BEGIN 26 // from:
  SAY #22063 /* ~Hnnn...? You again?~ */
  IF ~  Global("Know_Tybald","GLOBAL",1)
~ THEN REPLY #22075 /* ~Are you Tybald's wife?~ */ GOTO 3
  IF ~  Global("Know_Hailee","GLOBAL",1)
~ THEN REPLY #21885 /* ~You're Hailee's mother?~ */ GOTO 15
  IF ~~ THEN REPLY #22079 /* ~I wanted to ask you about the barbarian threat.~ */ GOTO 21
  IF ~~ THEN REPLY #21887 /* ~How long have you been drinking?~ */ GOTO 19
  IF ~~ THEN REPLY #22081 /* ~I didn't mean to disturb you, Ambere. Farewell.~ */ EXIT
END

IF WEIGHT #3 ~  GlobalGT("Talk_Ambere","GLOBAL",0)
Global("Screwed_Ambere","GLOBAL",1)
~ THEN BEGIN 27 // from:
  SAY #22082 /* ~Hnn...? Have you come to take me away, then?~ */
  IF ~  Global("Know_Tybald","GLOBAL",1)
~ THEN REPLY #22075 /* ~Are you Tybald's wife?~ */ GOTO 3
  IF ~  Global("Know_Hailee","GLOBAL",1)
~ THEN REPLY #21885 /* ~You're Hailee's mother?~ */ GOTO 15
  IF ~~ THEN REPLY #22085 /* ~In time—I wanted to ask you about the barbarian threat first.~ */ GOTO 21
  IF ~~ THEN REPLY #22086 /* ~Not yet, Ambere. Farewell.~ */ EXIT
END
