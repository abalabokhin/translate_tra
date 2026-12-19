// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6ELHAN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6ELHAN2~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #58889 /* ~Well, I thank you for coming.~ [ELHAN102] */
  IF ~~ THEN REPLY #58895 /* ~It's not like I had a choice.~ */ DO ~EraseJournalEntry(57515)
SetGlobalTimer("EllesimeDream1","GLOBAL",TWO_DAYS)
~ GOTO 1
  IF ~~ THEN REPLY #58896 /* ~Oh please! I get the feeling I am just not welcome here.~ */ DO ~EraseJournalEntry(57515)
SetGlobalTimer("EllesimeDream1","GLOBAL",TWO_DAYS)
~ GOTO 2
  IF ~~ THEN REPLY #58897 /* ~Yes, yes. Pleasantries aside, what is it that you want?~ */ DO ~EraseJournalEntry(57515)
SetGlobalTimer("EllesimeDream1","GLOBAL",TWO_DAYS)
~ GOTO 3
  IF ~~ THEN REPLY #58898 /* ~Thank you for proving friendly. I was not looking forward to another fight.~ */ DO ~EraseJournalEntry(57515)
SetGlobalTimer("EllesimeDream1","GLOBAL",TWO_DAYS)
~ GOTO 4
  IF ~~ THEN REPLY #58899 /* ~So... who are you, and why should I listen to you?~ */ DO ~EraseJournalEntry(57515)
SetGlobalTimer("EllesimeDream1","GLOBAL",TWO_DAYS)
~ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #58901 /* ~I agree. You still don't. Realizing that will make things easier. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #58902 /* ~You are not. Do not look to me to be your friend or confidant. I seek very specific things from you. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #58903 /* ~You will mourn the loss of these "pleasantries" very soon. I am not here to pamper you.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #58905 /* ~Yes, well, I am here to determine exactly what it is you *were* looking for. A battle may yet be warranted.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #58924 /* ~Exactly the same question I was going to put to you, though I am in a better position to make demands, I think.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 1.0 2.0 3.0 4.0 5.0
  SAY #58925 /* ~I shall keep this brief, as I have little time to waste on you. A few questions are all I need regardless.~ */
  IF ~~ THEN REPLY #58926 /* ~You will get no answers from me if I am to be your prisoner. ~ */ GOTO 7
  IF ~~ THEN REPLY #58927 /* ~Ask what you will. I have nothing to hide from you.~ */ GOTO 8
  IF ~~ THEN REPLY #58928 /* ~This is ALL a waste of time! Irenicus remains free while I am stuck here!~ */ GOTO 9
  IF ~~ THEN REPLY #58929 /* ~I will cooperate. I suspect we are after the same person. I seek Irenicus.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #58930 /* ~I would advise you to answer truthfully and completely. No answer is an answer in itself, placing you firmly in league with our enemies.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.1 7.0 9.0
  SAY #58931 /* ~I will ask some things of you, and you will speak what you know. My sages will detect any falsehood. They are very good at that sort of thing.~ */
  IF ~  OR(4)
Dead("Viconia")
!InParty("Viconia")
!See("Viconia")
StateCheck("Viconia",STATE_SLEEPING)
~ THEN GOTO 10
  IF ~  !Dead("VICONIA")
InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
~ THEN GOTO 23
END

IF ~~ THEN BEGIN 9 // from: 6.2 6.3
  SAY #58932 /* ~I was told that perhaps you might know something of that person, and I am very interested in learning exactly what. ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 8.0 23.0
  SAY #58933 /* ~Now then, something simple and direct to begin with. You emerged from the home of the drow. Were you fleeing, or are you in league with them?~ */
  IF ~~ THEN REPLY #58934 /* ~I was fleeing their dark realm.~ */ EXTERN ~C6WARSA1~ 0
  IF ~~ THEN REPLY #58935 /* ~If that means hating you, then yeah, I'm in league with them. ~ */ EXTERN ~C6WARSA1~ 1
  IF ~~ THEN REPLY #58936 /* ~Neither. Any association with them was a means to an end. My goals are separate.~ */ EXTERN ~C6WARSA1~ 0
  IF ~~ THEN REPLY #58937 /* ~I left them bloody and battered. I did not flee. ~ */ EXTERN ~C6WARSA1~ 0
  IF ~  !Dead("VICONIA")
InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
~ THEN REPLY #58982 /* ~Oh sure, I have Viconia, don't I? That means I *must* be a servant of the drow.~ */ EXTERN ~C6WARSA1~ 1
END

IF ~~ THEN BEGIN 11 // from:
  SAY #58942 /* ~A truth. Well, a good start. You are currently not an ally of the drow. This tells me nothing of your motives though. ~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 12 // from:
  SAY #58943 /* ~A lie, and had I believed it, your death would be certain. You are fortunate my sages can see through such games. ~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #58944 /* ~So you are not an ally of the drow. That is fortunate, though it does not tell me of your current goals.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 11.0 13.0
  SAY #58946 /* ~Let us continue. A name, then, that you may know something of. Irenicus. Do you know of him?~ */
  IF ~~ THEN REPLY #58947 /* ~No idea who you are talking about.~ */ EXTERN ~C6WARSA1~ 2
  IF ~~ THEN REPLY #58948 /* ~Of course. He is the reason that I have come all this way.~ */ EXTERN ~C6WARSA1~ 3
  IF ~~ THEN REPLY #58949 /* ~I battled my way through the Underdark seeking his black heart! Yes, I know him!~ */ EXTERN ~C6WARSA1~ 4
  IF ~~ THEN REPLY #58950 /* ~My business with Irenicus is my own concern.~ */ EXTERN ~C6WARSA1~ 3
END

IF ~~ THEN BEGIN 15 // from:
  SAY #58956 /* ~Oh, that is unfortunate. You choose to lie about your knowledge and possible association with a fiend and a criminal. Foolish.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 17.0
  SAY #58964 /* ~Shall we try to determine how much you know, how far your association goes? Are you in league with Irenicus?~ */
  IF ~~ THEN REPLY #58968 /* ~Oh sure, I've chased him through the Underdark because I am in league with him.~ */ EXTERN ~C6WARSA1~ 5
  IF ~~ THEN REPLY #58969 /* ~No, I seek his greasy black heart on a pike, and I grow tired of you delaying it!~ */ EXTERN ~C6WARSA1~ 4
  IF ~~ THEN REPLY #58970 /* ~No, I am not. He is our common enemy.~ */ EXTERN ~C6WARSA1~ 6
END

IF ~~ THEN BEGIN 17 // from:
  SAY #58965 /* ~So you admit to knowledge of a fiend and criminal. I will have to push this further. Perhaps you are a window to his plans.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 18 // from:
  SAY #58967 /* ~Well, that is somewhat reassuring. Your bloodlust certainly illustrates your true feelings about him. ~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 19 // from:
  SAY #58975 /* ~You lie out of jest, I assume. Perhaps I should dismiss my sages and let you hang yourself? No more games, if you please. I don't have time for them.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 20 // from:
  SAY #58978 /* ~I am glad to hear as such. My guards have better things to do than be waiting to execute you.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 19.0
  SAY #58979 /* ~Nevertheless, I am glad to know you share no association with Irenicus. Such a relationship would have meant your death.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 18.0 20.0 21.0
  SAY #58980 /* ~This has put me more at ease. Whatever manner of creature you are, we are on the same side in this instance at least.~ */
  IF ~~ THEN REPLY #58983 /* ~Oh, I am *so* glad you are happy. Can I go now?~ */ GOTO 24
  IF ~~ THEN REPLY #58984 /* ~It is as I told you. Why wouldn't you believe me to begin with?~ */ GOTO 24
  IF ~~ THEN REPLY #58985 /* ~Are we done then? No offense, but I have things I must do. ~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 8.1
  SAY #58981 /* ~They will pay close attention to your next statement, especially since you are already damned for having a drow traveling with you.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 24 // from: 22.0 22.1 22.2
  SAY #58986 /* ~You are certainly less of a threat than I first imagined, but do not think you are welcome yet. This area is still at risk, and I will not take chances.~ */
  IF ~  OR(2)
!InParty("hexxat")
Dead("hexxat")
OR(4)
Dead("Viconia")
!InParty("Viconia")
!See("Viconia")
StateCheck("Viconia",STATE_SLEEPING)
~ THEN GOTO 26
  IF ~  OR(2)
!InParty("hexxat")
Dead("hexxat")
!Dead("VICONIA")
InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
~ THEN GOTO 25
  IF ~  InParty("hexxat")
!Dead("hexxat")
OR(2)
!InParty("viconia")
!Dead("viconia")
~ THEN GOTO 86
  IF ~  InParty("hexxat")
!Dead("hexxat")
InParty("viconia")
!Dead("viconia")
~ THEN GOTO 87
END

IF ~~ THEN BEGIN 25 // from: 24.1
  SAY #58987 /* ~Especially since there is still the matter of the drow you bring with you. I will return to her later, rest assured.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.0 25.0 86.0 87.0
  SAY #58988 /* ~For now, I will apprise you of the situation, and you will realize why travel in this area is to be restricted. ~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #58990 /* ~You might have received a warmer welcome, but Irenicus has triggered the strongest of emotions where'er he has trod.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #58991 /* ~He has stepped beyond all bounds of decency, and our very city is under the weight of his thumb. Suldanessellar is simply gone.~ */
  IF ~  !IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
~ THEN GOTO 29
  IF ~  IsValidForPartyDialogue("NALIA")
~ THEN EXTERN ~NALIAJ~ 289
  IF ~  IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("NALIA")
~ THEN EXTERN ~MINSCJ~ 185
  IF ~  IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("NALIA")
!IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~CERNDJ~ 122
  IF ~  Global("OH_elhan","GLOBAL",0)
IsValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OH_elhan","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 604
  IF ~  Global("OH_elhan","GLOBAL",0)
IsValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OH_elhan","GLOBAL",1)
~ EXTERN ~RASAADJ~ 786
  IF ~  Global("OH_elhan","GLOBAL",0)
IsValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OH_elhan","GLOBAL",1)
~ EXTERN ~NEERAJ~ 132
  IF ~  Global("OH_elhan","GLOBAL",0)
IsValidForPartyDialogue("dorn")
~ THEN DO ~SetGlobal("OH_elhan","GLOBAL",1)
~ EXTERN ~DORNJ~ 837
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #58993 /* ~It has only been concealed, but we cannot penetrate the magics that have hidden it. We are forced to remain here, pestered by drow while supplies falter.~ */
  IF ~~ THEN REPLY #58997 /* ~Drow that were incited by Irenicus and the bargains he made in the Underdark.~ */ EXTERN ~C6WARSA1~ 7
  IF ~~ THEN REPLY #58998 /* ~I see. You were likely drawn out to protect the temple that now lacks a guardian.~ */ EXTERN ~C6WARSA1~ 7
  IF ~~ THEN REPLY #58999 /* ~He bears some great hatred for this city and someone named Ellesime?~ */ EXTERN ~C6WARSA1~ 7
  IF ~~ THEN REPLY #59004 /* ~What has this to do with me?~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from:
  SAY #59000 /* ~It would seem your travels have given you quite a bit of insight into the plans Irenicus has made. I wonder if you might be of service to us.~ */
  IF ~~ THEN REPLY #59007 /* ~Possibly, but only if you call off your little sages. I have proven trustworthy.~ */ GOTO 31
  IF ~~ THEN REPLY #59008 /* ~I wonder if you will stop your sages examining every word I say! It's annoying!~ */ GOTO 31
  IF ~~ THEN REPLY #59009 /* ~I might be. If you think you can trust me.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 29.3 30.0 30.1 30.2
  SAY #59005 /* ~You obviously bear no love for Irenicus, making you the enemy of our enemy. Classically speaking, this might make you our friend.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #59006 /* ~And even if you are not, you cannot reach Irenicus without helping us. He is untouchable, save for one possibility.~ */
  IF ~~ THEN DO ~EraseJournalEntry(55435)
EraseJournalEntry(55458)
~ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #59010 /* ~Within the temple was an artifact of great power: the Rhynn Lanthorn. It is an ancient lantern, etched with the oldest of runes. ~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 35.0
  SAY #59011 /* ~Someone stole the relic when the temple fell to the drow. Obviously, it was a servant of Irenicus capitalizing on the chaos of the battle.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 33.0
  SAY #59013 /* ~The Lanthorn is attuned to the elven nation, and no magic can bar its return to elven lands. We could simply walk to Suldanessellar if we had possession of it.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 36 // from: 34.0 37.0
  SAY #59020 /* ~We have not been able to determine where the thief went, despite the best efforts of our sages. It makes me think that the Lanthorn is no longer in elven territory.~ */
  IF ~~ THEN REPLY #59031 /* ~It must have been Bodhi. Only she would have been trusted with such a thing.~ */ DO ~SetGlobal("ToldElhanAboutBodhi","GLOBAL",1)
~ EXTERN ~C6WARSA2~ 8
  IF ~~ THEN REPLY #59032 /* ~I don't know who it was for sure, but I might be able to look outside elven territory for you.~ */ EXTERN ~C6WARSA1~ 8
  IF ~~ THEN REPLY #59033 /* ~I think it might have been Bodhi, Irenicus's sister. I know her stomping grounds well.~ */ DO ~SetGlobal("ToldElhanAboutBodhi","GLOBAL",1)
~ EXTERN ~C6WARSA2~ 8
  IF ~  Global("BacktalkToElhan","LOCALS",0)
~ THEN REPLY #59034 /* ~What's it worth to you to find out?~ */ DO ~SetGlobal("BacktalkToElhan","LOCALS",1)
~ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.3
  SAY #59036 /* ~Your life. You may not be in league with Irenicus, but if you choose not to help, you ally yourself with him through inaction. As I said, we cannot take chances.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 38 // from:
  SAY #59046 /* ~Bodhi... hmm, you may know more than we about this situation after all. I propose we exchange our services. ~ */
  IF ~~ THEN REPLY #59050 /* ~I have reservations about this. Why does Irenicus hate you and your city?~ */ GOTO 40
  IF ~~ THEN REPLY #59051 /* ~No, I propose you tell me what in blazes Irenicus has against you people?~ */ GOTO 40
  IF ~~ THEN REPLY #59052 /* ~I propose you volunteer as much information as you have taken from me!~ */ GOTO 40
  IF ~~ THEN REPLY #59062 /* ~It would help if I knew what was really going on here.~ */ GOTO 40
END

IF ~~ THEN BEGIN 39 // from:
  SAY #59053 /* ~Perhaps you will be able to help in our search after all. You seem to know much about Irenicus and who might be working for him. I propose a trade of service.~ */
  IF ~~ THEN REPLY #59055 /* ~I have reservations about this. Why does Irenicus hate you and your city?~ */ GOTO 40
  IF ~~ THEN REPLY #59056 /* ~No, I propose you tell me what in blazes Irenicus has against you people?~ */ GOTO 40
  IF ~~ THEN REPLY #59057 /* ~I propose you volunteer as much information as you have taken from me!~ */ GOTO 40
  IF ~~ THEN REPLY #59061 /* ~It would help if I knew what was really going on here.~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 38.0 38.1 38.2 38.3 39.0 39.1 39.2 39.3
  SAY #59058 /* ~I cannot say more than I have. Perhaps if I had access to the city, I would have insight, but as it stands, I am in the same situation you are.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #59059 /* ~The attack came without warning, born in the mind of a human we did not know. This was not in the realm of possibility, and it remains as such. ~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #59060 /* ~He has dealt with drow, defiled our temple, and violated our city. His name is to be spit and spoken of as rarely as possible. He is all that elves are not!~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #59063 /* ~If you know how to find the treacherous servant of this fiend, I suggest that you do it. You seek Irenicus; we seek Irenicus. To help us is to help yourself.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #59065 /* ~Find the Lanthorn. Seek outside elven lands in whatever location you think an important servant of Irenicus would be. Only then will we reach this man.~ */
  IF ~~ THEN REPLY #59066 /* ~I will need supplies, and I might need help facing Bodhi.~ */ DO ~SetGlobal("ToldElhanAboutBodhi","GLOBAL",1)
~ GOTO 45
  IF ~~ THEN REPLY #59067 /* ~His servant may be more than I can handle. I will need whatever help you can give.~ */ GOTO 45
  IF ~~ THEN REPLY #59068 /* ~And what can you do for me to aid in this? ~ */ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0 44.1 44.2
  SAY #59077 /* ~We cannot march on human territory. As great as our problems are, they would only get worse if we appeared to be sending agents into the cities of Amn. ~ */
  IF ~  !IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("ANOMEN")
~ THEN GOTO 46
  IF ~  IsValidForPartyDialogue("JAN")
~ THEN EXTERN ~JANJ~ 169
  IF ~  IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("JAN")
~ THEN EXTERN ~MAZZYJ~ 183
  IF ~  IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~EDWINJ~ 155
  IF ~  IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~MINSCJ~ 204
  IF ~  IsValidForPartyDialogue("ANOMEN")
!IsValidForPartyDialogue("JAN")
!IsValidForPartyDialogue("MAZZY")
!IsValidForPartyDialogue("EDWIN")
!IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~ANOMENJ~ 295
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #59079 /* ~You have traveled extensively; return to the groups you have already encountered and ask their aid. I am sure you will find some among them to help you. ~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0 50.0
  SAY #59084 /* ~They need not know the nature of the emergency, only that a great evil must be routed. The less who know of the shame brought by Irenicus, the better.~ */
  IF ~  Global("ElhanWater","LOCALS",0)
~ THEN REPLY #59085 /* ~Can you help with special supplies? Holy water and stakes come to mind.~ */ DO ~EraseJournalEntry(97341)
EraseJournalEntry(97340)
AddJournalEntry(97342,QUEST)
SetGlobal("ElhanWater","LOCALS",1)
SetGlobal("AskedElhanForHolyWater","GLOBAL",1)
~ UNSOLVED_JOURNAL #57914 /* ~The elven city requires my aid

Elhan has requested my service none too subtly. To reach Irenicus, I must first help the elves gain entry to their own city, Suldanessellar. Irenicus has hidden it using illusion magics of some sort that defy dispelling. If we are to regain access, I have to retrieve the Rhynn Lanthorn, an artifact lantern that is attuned to the elven nation. Elhan believes that someone powerful that follows Irenicus stole it from the desecrated elven temple, and I have a very clear idea just who that might be. I will not receive help from the elves in tracking her, even though I am certain I am familiar with her old stomping ground. Elhan has advised that he cannot follow with his battalions for risk of causing an even larger incident, this time with paranoid human forces. He suggested that I seek out allies among the groups I have already met within human territories.~ */ GOTO 48
  IF ~  Global("ElhanWater","LOCALS",0)
~ THEN REPLY #59087 /* ~I will do what I can, though Bodhi is very strong. Have you holy water and stakes?~ */ DO ~EraseJournalEntry(97341)
EraseJournalEntry(97340)
AddJournalEntry(97342,QUEST)
SetGlobal("ElhanWater","LOCALS",1)
SetGlobal("ToldElhanAboutBodhi","GLOBAL",1)
SetGlobal("AskedElhanForHolyWater","GLOBAL",1)
~ UNSOLVED_JOURNAL #57914 /* ~The elven city requires my aid

Elhan has requested my service none too subtly. To reach Irenicus, I must first help the elves gain entry to their own city, Suldanessellar. Irenicus has hidden it using illusion magics of some sort that defy dispelling. If we are to regain access, I have to retrieve the Rhynn Lanthorn, an artifact lantern that is attuned to the elven nation. Elhan believes that someone powerful that follows Irenicus stole it from the desecrated elven temple, and I have a very clear idea just who that might be. I will not receive help from the elves in tracking her, even though I am certain I am familiar with her old stomping ground. Elhan has advised that he cannot follow with his battalions for risk of causing an even larger incident, this time with paranoid human forces. He suggested that I seek out allies among the groups I have already met within human territories.~ */ GOTO 48
  IF ~  Global("ElhanWater","LOCALS",0)
~ THEN REPLY #59101 /* ~I will get by without your help, then. ~ */ DO ~SetGlobal("ElhanWater","LOCALS",1)
~ GOTO 51
  IF ~  Global("ElhanShame","LOCALS",0)
~ THEN REPLY #59102 /* ~Shame? What shame has he caused you?~ */ DO ~SetGlobal("ElhanShame","LOCALS",1)
~ GOTO 50
END

IF ~~ THEN BEGIN 48 // from: 47.0 47.1
  SAY #59096 /* ~I have such things. The water is exceptionally potent and will prove effective against those that wronged the temple. The wrath of the Seldarine is in each vial.~ */
  IF ~~ THEN DO ~GiveItemCreate("miscAU",LastTalkedToBy,3,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
~ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #59097 /* ~It sounds as though you know the nature of the creature you must face. Your service is now doubly appreciated. ~ */
  IF ~  Global("ElhanShame","LOCALS",0)
~ THEN REPLY #59098 /* ~Before I go, what did you say about shame? What shame has Irenicus caused you?~ */ DO ~SetGlobal("ElhanShame","LOCALS",1)
~ GOTO 52
  IF ~~ THEN REPLY #59099 /* ~I'm sure it is. I will set to my task immediately.~ */ GOTO 53
  IF ~~ THEN REPLY #59100 /* ~And I will appreciate being out from under your bootheel. ~ */ GOTO 53
  IF ~~ THEN REPLY #59123 /* ~I still have reservations about this, but I have little choice.~ */ GOTO 53
END

IF ~~ THEN BEGIN 50 // from: 47.3
  SAY #59103 /* ~It is not your concern. His deeds will be apparent when we reach him. Until then, you should begin your task.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 51 // from: 47.2
  SAY #59105 /* ~As you wish, though I have set aside some special supplies that you may find of use. Holy water from our temple and stakes from the trees around it. ~ */
  IF ~~ THEN REPLY #59106 /* ~Thank you, I was about to ask for just that.~ */ DO ~GiveItemCreate("miscAU",LastTalkedToBy,3,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
~ GOTO 56
  IF ~~ THEN REPLY #59107 /* ~And why do you think I need such things? Do you know what I go to face?~ */ DO ~GiveItemCreate("miscAU",LastTalkedToBy,3,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
~ GOTO 57
  IF ~~ THEN REPLY #59108 /* ~Yes, yes, everything but your actual physical presence. I am oh so grateful.~ */ DO ~GiveItemCreate("miscAU",LastTalkedToBy,3,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
~ GOTO 56
  IF ~~ THEN REPLY #59113 /* ~What were you saying about the shame he has caused?~ */ DO ~GiveItemCreate("miscAU",LastTalkedToBy,3,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
GiveItemCreate("misc6W",LastTalkedToBy,0,0,0)
~ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 49.0 51.3 56.0
  SAY #59112 /* ~It is not your concern. His deeds will be apparent when we reach him. Until then, you should begin your task.~ */
  IF ~~ THEN REPLY #59116 /* ~I will begin immediately.~ */ GOTO 53
  IF ~~ THEN REPLY #59117 /* ~I appreciate being out from under your bootheel.~ */ GOTO 53
  IF ~~ THEN REPLY #59118 /* ~I still have reservations about this, but I have little choice.~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 49.1 49.2 49.3 52.0 52.1 52.2 56.1 56.2 56.3
  SAY #59126 /* ~We have talked long. I will make sure the guards know you are free to come and go. ~ */
  IF ~  OR(2)
!InParty("hexxat")
Dead("hexxat")
OR(4)
Dead("Viconia")
!InParty("Viconia")
!See("Viconia")
StateCheck("Viconia",STATE_SLEEPING)
~ THEN GOTO 54
  IF ~  OR(2)
!InParty("hexxat")
Dead("hexxat")
!Dead("VICONIA")
InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
~ THEN GOTO 55
  IF ~  InParty("hexxat")
!Dead("hexxat")
OR(2)
!InParty("viconia")
!Dead("viconia")
~ THEN GOTO 89
  IF ~  InParty("hexxat")
!Dead("hexxat")
InParty("viconia")
!Dead("viconia")
~ THEN GOTO 88
END

IF ~~ THEN BEGIN 54 // from: 53.0 90.0
  SAY #59127 /* ~All speed to you, <CHARNAME>.~ */
  IF ~~ THEN DO ~ActionOverride("c6warsa1",ReallyForceSpell(Myself,DRYAD_TELEPORT))
ActionOverride("c6warsa2",ReallyForceSpell(Myself,DRYAD_TELEPORT))
SetGlobal("ElhanFinishedSpeaking","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 53.1
  SAY #59129 /* ~Unfortunately, I must bring up a final point of contention. I said I would return to the drow, and now is the time. I will not allow her to accompany you.~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 118
END

IF ~~ THEN BEGIN 56 // from: 51.0 51.2 57.0
  SAY #59130 /* ~I'm sure. Is there anything else?~ */
  IF ~  Global("ElhanShame","LOCALS",0)
~ THEN REPLY #59131 /* ~You spoke of shame. What shame has he caused you?~ */ DO ~SetGlobal("ElhanShame","LOCALS",1)
~ GOTO 52
  IF ~~ THEN REPLY #59132 /* ~I still have reservations about this, but I have little choice.~ */ GOTO 53
  IF ~~ THEN REPLY #59133 /* ~Nothing, I will simply appreciate being out from under your bootheel.~ */ GOTO 53
  IF ~~ THEN REPLY #59134 /* ~I will set to my task with all speed.~ */ GOTO 53
END

IF ~~ THEN BEGIN 57 // from: 51.1
  SAY #59136 /* ~You must be prepared for anything. The cause is too important, the peril too great for carelessness. You were about to ask for some sort of help, I am certain.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 58 // from:
  SAY #59138 /* ~You are an unhealthy risk. I will not allow it.~ */
  IF ~~ THEN REPLY #59139 /* ~Well, just kill her then. That will solve your little problem.~ */ EXTERN ~VICONIJ~ 119
  IF ~~ THEN REPLY #59140 /* ~I cannot do this without the group I am familiar with. She must go with me.~ */ GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.1
  SAY #59141 /* ~Very well, there is one way that I will allow her to partake in our plans. She must first swear loyalty to you and your cause, <CHARNAME>.~ */
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("CERND")
~ THEN EXTERN ~VICONIJ~ 120
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEIRAJ~ 512
  IF ~  IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~KORGANJ~ 180
  IF ~  IsValidForPartyDialogue("MINSC")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~MINSCJ~ 205
  IF ~  IsValidForPartyDialogue("CERND")
!IsValidForPartyDialogue("JAHEIRA")
!IsValidForPartyDialogue("KORGAN")
!IsValidForPartyDialogue("MINSC")
~ THEN EXTERN ~CERNDJ~ 133
END

IF ~~ THEN BEGIN 60 // from:
  SAY #59142 /* ~And she must agree to a geas. That is the only way.~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 121
END

IF ~~ THEN BEGIN 61 // from:
  SAY #59143 /* ~Such talk does not endear me to you. Do you agree or do you not?~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 122
END

IF ~~ THEN BEGIN 62 // from:
  SAY #59144 /* ~With the casting of this spell, all my doubt is removed. Viconia, you are bound to the task, and I fear no treachery. Let death be the threat if I am wrong.~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #59145 /* ~<CHARNAME>, I wish you well in your goals. All Suldanessellar depends upon your success.~ */
  IF ~~ THEN DO ~ForceSpell("Viconia",FLASHY_1)
ActionOverride("c6warsa1",ReallyForceSpell(Myself,DRYAD_TELEPORT))
ActionOverride("c6warsa2",ReallyForceSpell(Myself,DRYAD_TELEPORT))
SetGlobal("ElhanFinishedSpeaking","GLOBAL",1)
~ EXIT
END

IF ~  Global("ElvenCityTree","GLOBAL",0)
~ THEN BEGIN 64 // from:
  SAY #59146 /* ~You return. All has been relatively quiet here. I believe the drow were mostly satisfied with the destruction of our temple. They have made no further serious advancement. Yet.~ [ELHAN110] */
  IF ~  PartyHasItem("c6lantho")
~ THEN GOTO 66
  IF ~  !PartyHasItem("c6lantho")
~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.1
  SAY #59147 /* ~My sages detect no artifact. You have not secured the Lanthorn yet? Remember, I suggested getting help from those you met in your travels if you are in need.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 66 // from: 64.0
  SAY #59148 /* ~You have the Lanthorn! It is in the hands of the murderous vampire Bodhi no longer! I feel the tide of this crisis is certainly changing.~ */
  IF ~~ THEN REPLY #59151 /* ~Yes, Bodhi... but you claimed you did not know who stole the Lanthorn...~ */ GOTO 67
  IF ~~ THEN REPLY #59152 /* ~Yes, and she talked a lot before I killed her. You have been withholding information.~ */ GOTO 69
  IF ~  Global("ToldElhanAboutBodhi","GLOBAL",0)
~ THEN REPLY #59153 /* ~I never mentioned that name to you. You said you did not know who took the Lanthorn.~ */ GOTO 67
  IF ~  Global("ToldElhanAboutBodhi","GLOBAL",1)
~ THEN REPLY #59189 /* ~How do you know that? I mentioned her name, but never said she was a vampire. ~ */ GOTO 68
  IF ~~ THEN REPLY #59190 /* ~Yes, and she said a lot before she fell. I don't suppose you'd know what she said?~ */ GOTO 69
END

IF ~~ THEN BEGIN 67 // from: 66.0 66.2
  SAY #59149 /* ~You must have made mention of it. You obviously had some idea who it might have been. We questioned you for quite a while, you recall.~ */
  IF ~  Global("ToldElhanAboutBodhi","GLOBAL",0)
~ THEN REPLY #59192 /* ~Yes, I recall, but I *never* said her name to you. You knew about her. Why lie?~ */ GOTO 70
  IF ~~ THEN REPLY #59193 /* ~Possible, but I never said she was a vampire. Why lie about knowing of her?~ */ GOTO 68
  IF ~  Global("ToldElhanAboutBodhi","GLOBAL",0)
~ THEN REPLY #59194 /* ~Liar! I am through being used! Why have you lied to me about knowing her?!~ */ GOTO 70
  IF ~~ THEN REPLY #59195 /* ~Stop trying to lie to me! I never said anything about her being a vampire!~ */ GOTO 68
  IF ~~ THEN REPLY #59201 /* ~This is ridiculous. Bodhi knew you well enough, though she was not flattering.~ */ GOTO 69
END

IF ~~ THEN BEGIN 68 // from: 66.3 67.1 67.3
  SAY #59150 /* ~Perhaps not, but you did ask for holy water and stakes. One needs only put two and two together to make the correct assumption.~ */
  IF ~  Global("AskedElhanForHolyWater","GLOBAL",0)
~ THEN REPLY #59196 /* ~Except I *never* asked for water or stakes. *You* offered them. Why are you lying?~ */ GOTO 70
  IF ~~ THEN REPLY #59197 /* ~That is quite the reach in logic. Come now, should I go into detail about what Bodhi said?~ */ GOTO 69
  IF ~~ THEN REPLY #59198 /* ~Ridiculous. Why bother with this dance? I know you are hiding something. Bodhi was clear on this.~ */ GOTO 69
  IF ~  Global("AskedElhanForHolyWater","GLOBAL",0)
~ THEN REPLY #59199 /* ~Liar! You offered those things to me! I DID NOT ASK for them. What are you hiding? ~ */ GOTO 70
END

IF ~~ THEN BEGIN 69 // from: 66.1 66.4 67.4 68.1 68.2
  SAY #59191 /* ~Anything said by her or the Exile, Irenicus, must be treated as suspect! You would do well not to repeat their tales to those that do not need to know them!~ */
  IF ~~ THEN REPLY #59203 /* ~So, Irenicus is now "the Exile." That's not a name for a stranger. Perhaps I should ask around.~ */ GOTO 71
  IF ~~ THEN REPLY #59204 /* ~It's awfully hard to know what not to say when I don't know what it is I shouldn't say!~ */ GOTO 71
  IF ~~ THEN REPLY #59205 /* ~Damn it, Elhan! I'm not lifting a finger until I know what is going on!~ */ GOTO 71
  IF ~~ THEN REPLY #59209 /* ~I can't help if I don't know what is behind all of this, Elhan. Talk to me.~ */ GOTO 71
END

IF ~~ THEN BEGIN 70 // from: 67.0 67.2 68.0 68.3
  SAY #59200 /* ~This Bodhi is not known to any elf! Neither is the Exile, Irenicus! They do not exist in our eyes, and you would benefit by shutting yours to them as well!~ */
  IF ~~ THEN REPLY #59206 /* ~So, Irenicus is now "the Exile." That's not a name for a stranger. Perhaps I should ask around.~ */ GOTO 71
  IF ~~ THEN REPLY #59207 /* ~It's awfully hard to know what not to say when I don't know what it is I shouldn't say!~ */ GOTO 71
  IF ~~ THEN REPLY #59208 /* ~Damn it, Elhan! I'm not lifting a finger until I know what is going on!~ */ GOTO 71
  IF ~~ THEN REPLY #59210 /* ~I can't help if I don't know what is behind all of this, Elhan. Talk to me.~ */ GOTO 71
  IF ~  PartyHasItem("miscbn")
~ THEN REPLY #59218 /* ~Elhan! I've the half-vampire body of Jaheira here because of you! You'll tell me now!~ */ GOTO 76
  IF ~  PartyHasItem("miscbl")
~ THEN REPLY #59219 /* ~Elhan! I've the half-vampire body of Aerie here because of you! You'll tell me now!~ */ GOTO 76
  IF ~  PartyHasItem("miscbo")
~ THEN REPLY #59220 /* ~Elhan! I've the half-vampire body of Viconia here because of you! You'll tell me now!~ */ GOTO 76
  IF ~  PartyHasItem("miscbm")
~ THEN REPLY #59221 /* ~Elhan! I've the half-vampire body of Anomen here because of you! You'll tell me now!~ */ GOTO 76
END

IF ~~ THEN BEGIN 71 // from: 69.0 69.1 69.2 69.3 70.0 70.1 70.2 70.3
  SAY #59202 /* ~No! This is... This is not for you to know.~ */
  IF ~  !Race(Player1,ELF)
~ THEN GOTO 73
  IF ~  Race(Player1,ELF)
~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.1 76.1
  SAY #59211 /* ~Even though you are an elf, you are an outsider. This should not be known to you or anyone. It is a shame we had buried.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 71.0 72.0 76.0
  SAY #59212 /* ~I can't tell you, <CHARNAME>. It is not my place to do so. The Exiles, this Irenicus and Bodhi, are criminals. Their crime was great, their punishment greater.~ */
  IF ~~ THEN REPLY #59213 /* ~And so he has returned for some sort of revenge. I fail to see the great shame in this.~ */ GOTO 74
  IF ~~ THEN REPLY #59214 /* ~That tells me nothing. Talking to you is a waste of time. ~ */ GOTO 74
  IF ~~ THEN REPLY #59215 /* ~So a great evil befell you with these outsiders, so what? ~ */ GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0 73.1 73.2
  SAY #59216 /* ~You do not understand, and I am not prepared to make you. If you wish to know more, you'll have to talk to one of those involved. ~ */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #59217 /* ~Demin the high priestess, she will tell you. We will have to breach the city to find her. Fortunately, my sages have instructed me in the use of the Lanthorn.~ */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 76 // from: 70.4 70.5 70.6 70.7
  SAY #59222 /* ~I am sorry for your loss, but this is not for you to know! Perhaps one of my sages can help you, but...~ */
  IF ~  !Race(Player1,ELF)
~ THEN GOTO 73
  IF ~  Race(Player1,ELF)
~ THEN GOTO 72
END

IF ~~ THEN BEGIN 77 // from:
  SAY #59223 /* ~Demin may also be able to help with your fallen friend, though I don't know. I have never heard talk about a cure for partially turned vampires.~ */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 78 // from: 79.0
  SAY #59224 /* ~Follow, <CHARNAME>, we must let the Lanthorn lead us to Suldanessellar. I can only hope that the Exile will have left us a city to find. ~ */
  IF ~~ THEN DO ~EraseJournalEntry(97343)
AddJournalEntry(97344,QUEST)
EraseJournalEntry(57914)
SetGlobal("ElvenCityTree","GLOBAL",1)
StartCutSceneMode()
StartCutSceneEx("cut50a",FALSE)
~ SOLVED_JOURNAL #57958 /* ~The elven city requires my aid

The Rhynn Lanthorn will now guide us into Suldanessellar. The majority of Elhan's elves will have to remain here to rout the drow, meaning I will be left to deal with Irenicus and whatever he has unleashed upon the city. Elhan has still not revealed the origins of Irenicus's hatred towards the elves and has shed little light on why he refers to the mage as "the Exile," saying only that the crime was great, the punishment greater. Irenicus must have done something especially abhorrent to the elves. Once in the city, I will see if the high priestess Demin has any more information, if the city is intact at all.~ */ EXIT
END

IF ~~ THEN BEGIN 79 // from: 75.0 77.0
  SAY #59225 /* ~We must go, but most of my elves must remain to hold the drow. We must not be struggling on two fronts when we face what is in the city.~ */
  IF ~~ THEN GOTO 78
END

IF ~  Global("ElvenCityTree","GLOBAL",1)
~ THEN BEGIN 80 // from:
  SAY #59226 /* ~It is here. I can feel it. The Lanthorn is almost buzzing; there can be no mistake. Stand back, and I shall make the way clear!~ [ELHAN112] */
  IF ~~ THEN DO ~AddXPObject(Player1,74500)
AddXPObject(Player2,74500)
AddXPObject(Player3,74500)
AddXPObject(Player4,74500)
AddXPObject(Player5,74500)
AddXPObject(Player6,74500)
SetGlobal("ElvenCityTree","GLOBAL",2)
StartCutSceneMode()
StartCutSceneEx("cut50c",FALSE)
~ EXIT
END

IF ~  Global("ElvenCityTree","GLOBAL",2)
~ THEN BEGIN 81 // from:
  SAY #59227 /* ~Ahh, sweet Suldanessellar. I have been away too long. I must determine what Irenicus has done within the city.~ [ELHAN111] */
  IF ~  !Race(Player1,ELF)
~ THEN GOTO 82
  IF ~  Race(Player1,ELF)
~ THEN GOTO 84
END

IF ~~ THEN BEGIN 82 // from: 81.0
  SAY #59228 /* ~Walk with reverence when you step. You are going where precious few outside of the elven community have even seen.~ */
  IF ~~ THEN DO ~ActionOverride("SUELFW1",EscapeAreaObject("DOOR01"))
ActionOverride("SUELFW2",EscapeAreaObject("DOOR01"))
ActionOverride("SUELFW9",EscapeAreaObject("DOOR01"))
ActionOverride("SUELFW10",EscapeAreaObject("DOOR01"))
EscapeAreaObject("DOOR01")
~ EXIT
END

IF ~~ THEN BEGIN 83 // from: 84.0
  SAY #59229 /* ~Follow me within, and we shall determine the extent of the damage. I shall meet you on the other side of this passage. Do not tarry.~ */
  IF ~  OR(4)
Dead("Viconia")
!InParty("Viconia")
!See("Viconia")
StateCheck("Viconia",STATE_SLEEPING)
~ THEN DO ~ActionOverride("SUELFW1",EscapeAreaObject("DOOR01"))
ActionOverride("SUELFW2",EscapeAreaObject("DOOR01"))
ActionOverride("SUELFW9",EscapeAreaObject("DOOR01"))
ActionOverride("SUELFW10",EscapeAreaObject("DOOR01"))
EscapeAreaObject("DOOR01")
~ EXIT
  IF ~  !Dead("Viconia")
InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)
~ THEN GOTO 85
END

IF ~~ THEN BEGIN 84 // from: 81.1
  SAY #59230 /* ~I'll wager that it has been long since you have indulged your elven nature. Welcome home. ~ */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 85 // from: 83.1
  SAY #59231 /* ~Keep that drow of yours under guard. None of her kind has seen the beauty of an elven city since their fall. I would blindfold her if I could. Others would put her eyes out.~ */
  IF ~~ THEN DO ~ActionOverride("SUELFW1",EscapeAreaObject("DOOR01"))
ActionOverride("SUELFW2",EscapeAreaObject("DOOR01"))
ActionOverride("SUELFW9",EscapeAreaObject("DOOR01"))
ActionOverride("SUELFW10",EscapeAreaObject("DOOR01"))
EscapeAreaObject("DOOR01")
~ EXIT
END

IF ~~ THEN BEGIN 86 // from: 24.2
  SAY #102521 /* ~Especially since there is still the matter of the vampire you bring with you. I will return to her later, rest assured.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 87 // from: 24.3
  SAY #102520 /* ~Especially since there is still the matter of the vampire and the drow you travel with. I will return to them later, rest assured.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 88 // from: 53.3
  SAY #102374 /* ~Unfortunately, I must bring up a final point of contention. I refer of course to the drow and the vampire. They cannot accompany you.~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 304
END

IF ~~ THEN BEGIN 89 // from: 53.2
  SAY #102375 /* ~Unfortunately, I must bring up a final point of contention. I said I would return to the vampire. I will not allow her to accompany you.~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 304
END

IF ~~ THEN BEGIN 90 // from:
  SAY #102380 /* ~We are.~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 91 // from:
  SAY #102381 /* ~There is also the matter of the drow.~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 118
END
