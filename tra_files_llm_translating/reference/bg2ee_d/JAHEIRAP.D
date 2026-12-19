// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JAHEIRAP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JAHEIRAP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #15401 /* ~*yawn*... I'm... I live to see the Earthmother's dawn once more? Then... then you have succeeded. Excellent. And Ployer? What of him?~ */
  IF ~~ THEN REPLY #15403 /* ~He will not bother you further, of that I am certain. Let's go.~ */ GOTO 1
  IF ~~ THEN REPLY #15404 /* ~He is not important. I am glad you are well.~ */ GOTO 2
  IF ~~ THEN REPLY #15405 /* ~Enough of that, we've things to do and I've no more time to waste on this. Let's go.~ */ GOTO 3
  IF ~~ THEN REPLY #15406 /* ~Dead and gone. ~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15407 /* ~Indeed. I am glad to be rid of his foul curse. Odd bit of magic that. Onward then. I am fit for travel.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #15408 /* ~I have you to thank, I assume. Of course I do. You have proven quite the friend. Shall we... continue our adventures? I believe I am fit for travel.~ */
  IF ~~ THEN REPLY #15424 /* ~Let's go then. There is much left to see. ~ */ GOTO 5
  IF ~~ THEN REPLY #15425 /* ~Fine, fine, we have much lost time to make up for.~ */ GOTO 6
  IF ~~ THEN REPLY #15426 /* ~It might be best if you waited here for a time. You still look a bit on the weak side.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #15409 /* ~I am sorry to have caused you all this trouble. I shall just have them kill me outright in the future. Do not say a word. Let us go.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #15410 /* ~Good riddance. I should have done such years ago when I discovered him and his network. Harper justice for the wicked. Shall we go? I am fit for travel.~ */
  IF ~~ THEN REPLY #15421 /* ~Good. We shall leave immediately. ~ */ GOTO 5
  IF ~~ THEN REPLY #15422 /* ~Let's get moving then. I have already wasted enough time.~ */ GOTO 6
  IF ~~ THEN REPLY #15423 /* ~It might be better if you waited here for a time. You still seem a little weak.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 2.0 4.0
  SAY #15478 /* ~It is good to be back in the company of friends, is it not, <CHARNAME>? I did miss being able to partake in the camaraderie.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.1 4.1
  SAY #15485 /* ~I am ready and willing, and I thank you for not indulging my illness. Weak I may have been, but I'll not have anyone coddle me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.2 4.2
  SAY #15493 /* ~That might be best, though I shall not impose upon my druidic brethren further. I shall wait at the Harper base within Athkatla. Yes, that would be best.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 73 72 66 even though they appear after this state */
~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)
Global("JaheiraHarperPlot","GLOBAL",2)
~ THEN BEGIN 8 // from:
  SAY #15508 /* ~There you are! I—I missed you while I was gone. I—I mean... well, I am glad to see you. I must tell you, however, that we must go to the Harper Hold in Athkatla.~ [JAHEIRE2] */
  IF ~~ THEN DO ~SetGlobal("JaheiraHarperPlot","GLOBAL",3)
~ GOTO 10
END

IF WEIGHT #4 /* Triggers after states #: 73 72 66 even though they appear after this state */
~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)
Global("JaheiraHarperPlot","GLOBAL",2)
~ THEN BEGIN 9 // from:
  SAY #16040 /* ~Hail there! I said I would return, and I have. Sorry to have kept you waiting, but there were things I had to take care of. Now that we have met once again, there is something I must ask of you. We must go... we must go to the Harper Hold in Athkatla.~ [JAHEIRE3] */
  IF ~~ THEN DO ~SetGlobal("JaheiraHarperPlot","GLOBAL",3)
~ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.0 9.0
  SAY #16153 /* ~I have been asked to bring you, and we must go soon. They will allow us to pass the wards of the door, but I must be with you, and I must be conscious.~ */
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN REPLY #16176 /* ~If that is what you wish, then that is what we will do. I trust your judgment, Jaheira. You know you needn't ask me twice. Welcome back to the party, and to my side.~ */ GOTO 11
  IF ~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)
~ THEN REPLY #16184 /* ~I will follow if you deem it necessary. Welcome back, by the way.~ */ GOTO 12
  IF ~GlobalGT("LyrosJob","GLOBAL",0)
~ THEN REPLY #16185 /* ~What is it they wish from us? They have been nothing but cold to me in the past. Can you tell me anything?~ */ GOTO 45
  IF ~~ THEN REPLY #16186 /* ~I'll not go traipsing off at their beck and call. What do they want? If they cannot tell me on my own time, why should I go to them?~ */ GOTO 46
  IF ~Global("LyrosJob","GLOBAL",0)
~ THEN REPLY #16192 /* ~Harpers? What would they want with me? Can you tell me nothing?~ */ GOTO 45
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #16210 /* ~I thank you, and I... I will tell you what I can when it is time. I am sorry... I am sorry to ask this of you, but it is my duty to do so. Come, let us go.~ */
  IF ~~ THEN DO ~SetGlobalTimer("HarperHold","LOCALS",TWO_DAYS)
SetGlobal("CloseHarperDoors","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4840 /* ~Summoned to the Harper Hold

Jaheira has returned to the group, and has told me that she has been summoned to the Harper compound in Athkatla... and that I am to go there as well. I have agreed to do so, even though I am not told their reason, and Jaheira says we must go quickly. The compound is in the Docks District of the city.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1 45.0
  SAY #16212 /* ~Thank you, I am glad to be back in your company. I only wish it were not under such circumstances. Come, we must go. I will explain more when it is time. ~ */
  IF ~~ THEN DO ~SetGlobalTimer("HarperHold","LOCALS",TWO_DAYS)
SetGlobal("CloseHarperDoors","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4840 /* ~Summoned to the Harper Hold

Jaheira has returned to the group, and has told me that she has been summoned to the Harper compound in Athkatla... and that I am to go there as well. I have agreed to do so, even though I am not told their reason, and Jaheira says we must go quickly. The compound is in the Docks District of the city.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 73 72 66 even though they appear after this state */
~  OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)
OR(3)
Global("JaheiraCursed","GLOBAL",0)
Global("JaheiraCursed","GLOBAL",8)
Global("JaheiraCursed","GLOBAL",10)
Global("JaheiraHarperPlot","GLOBAL",0)
Global("KickedOut","LOCALS",1)
ReputationGT(Player1,5)
~ THEN BEGIN 13 // from:
  SAY #17707 /* ~It is about time you returned; I have been waiting here for who knows how long! We'd best get back together and get moving; I'll not serve nature or my fallen comrades by sitting about here.~ [JAHEIRE4] */
  IF ~~ THEN REPLY #17710 /* ~Right you are. Let's go.~ */ GOTO 15
  IF ~~ THEN REPLY #17711 /* ~Sorry, but I don't want to rejoin with you just yet.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #17712 /* ~Your loss, to be sure. I'll be here or in the vicinity. I want to be sure you can find me. We are bound on the same course, though different paths.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #17713 /* ~Good and done. We should make all speed to our destination. ~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 73 72 66 even though they appear after this state */
~  OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)
OR(3)
Global("JaheiraCursed","GLOBAL",0)
Global("JaheiraCursed","GLOBAL",8)
Global("JaheiraCursed","GLOBAL",10)
Global("JaheiraHarperPlot","GLOBAL",0)
Global("KickedOut","LOCALS",1)
ReputationLT(Player1,6)
~ THEN BEGIN 16 // from:
  SAY #17714 /* ~You have returned to my company, but I no longer know you. Tales of your deeds have spread before you... and the Harpers have kept certain tabs on you at all times. You will find no quarter here! Justice will take you!~ [JAHEIRE5] */
  IF ~~ THEN DO ~CreateCreatureObject("jahei1",Myself,0,0,0)
CreateCreatureObject("jahei2",Myself,0,0,0)
CreateCreatureObject("jahei3",Myself,0,0,0)
CreateCreatureObject("jahei4",Myself,0,0,0)
Enemy()
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 73 72 66 even though they appear after this state */
~False()~ THEN BEGIN 17 // from:
  SAY #17715 /* ~I—I had hoped to see you again. I... ah, that is, it is good to see you well! I have heard good things... for the most part at least. Shall we team once more? You and I both have much left to do.~ [JAHEIRH9] */
  IF ~~ THEN REPLY #17716 /* ~I am glad to see you, Jaheira. I was hoping that you would... would consider traveling with me again.~ */ GOTO 18
  IF ~~ THEN REPLY #17717 /* ~I have need of your skills again, Jaheira. Would you come back to my group?~ */ GOTO 19
  IF ~~ THEN REPLY #17718 /* ~It will have to wait, Jaheira, I don't need you in the group just yet.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #17735 /* ~I will, but only as a comrade in arms. Perhaps there was a chance for more, but no longer. It is for the best; we have friends to avenge.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #17737 /* ~For... yes, for the sake of the group. We have friends to avenge and should get to it. Other... other things will wait. Yes, I will come with you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 17.2
  SAY #17739 /* ~Yes... yes, it is best to move on. I will be here or near here if you should change your mind, but I think we will always be separate in some measure now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 73 72 66 even though they appear after this state */
~Global("JaheiraHarperPlot","GLOBAL",3)
AreaCheck("AR0300")
!InParty(Myself)
!Dead("Galvarey")
~ THEN BEGIN 21 // from:
  SAY #17750 /* ~It is about time you followed. Please, we should not keep them waiting any longer. The Harpers bid me to bring you here and expect me to do so. I will join the group once more, and we will go inside.~ [JAHEIRE6] */
  IF ~~ THEN REPLY #17753 /* ~I will enter on my own. I don't need the coddling of anyone.~ */ GOTO 22
  IF ~~ THEN REPLY #17754 /* ~That will be fine. I would appreciate having one of their own stand by me, though I still don't know why I am needed here.~ */ GOTO 47
  IF ~~ THEN REPLY #17755 /* ~I don't intend to see them at all. Join my party once more, and we will forget all about them.~ */ GOTO 48
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #17775 /* ~I... won't allow that. No, it is best if I am with you. You will not get a fair heari... eh... What I mean is they will respect you more if I vouch for you.~ */
  IF ~~ THEN REPLY #17780 /* ~Then I will not see them. ~ */ GOTO 48
  IF ~~ THEN REPLY #17781 /* ~Then join the group and we will proceed inside.~ */ GOTO 47
END

IF WEIGHT #10 /* Triggers after states #: 49 73 72 66 even though they appear after this state */
~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)
Global("JaheiraHarperPlot","GLOBAL",0)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 23 // from:
  SAY #18654 /* ~This group is yours to reform as you see fit, though dropping me for another does not seem like the wisest choice. I will abide by your decision though.~ [JAHEIRE9] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #18763 /* ~I cannot stay here, however. I will probably be in Athkatla, as the Harpers have a base of sorts within. If you can find it, that's where I'll be.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0300",1257,3007,14)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #18767 /* ~Perhaps... this will be for the best. I will try to find assistance from my fellow druids, southwest of Trademeet. They will be able to help, I am sure.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #18770 /* ~If you find Ployer in the meantime, be sure to kill him once for me. I would very much appreciate it.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF WEIGHT #11 /* Triggers after states #: 49 73 72 66 even though they appear after this state */
~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)
Global("JaheiraHarperPlot","GLOBAL",0)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 27 // from:
  SAY #18772 /* ~This... this is unexpected. I had thought we were closer than simple group comrades. Not that I doubt you, but should I leave the group, I doubt things will be the same between us.~ [JAHEIRF1] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #18776 /* ~I do not wish to leave your... company. Certainly you must still want me around? You have said as much, even if not using those exact words.~ */
  IF ~~ THEN REPLY #18779 /* ~Of course, Jaheira, please stay. I do not wish you to leave; it was just a word misspoken.~ */ GOTO 29
  IF ~~ THEN REPLY #18780 /* ~This is not easy, but I feel it is necessary. Perhaps I will come and collect you later.~ */ GOTO 30
  IF ~~ THEN REPLY #18781 /* ~You are mistaken. This is the best move for the group as a whole, and I will not be swayed.~ */ GOTO 31
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #18783 /* ~I am glad of this. I have... I have high hopes for what we will accomplish in the future. ~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 28.1 67.1 69.1
  SAY #18785 /* ~You may, but it will not be the same. I will likely be in Athkatla, near the Harper Hold that is there. Take your time in finding me.~ */
  IF ~~ THEN DO ~SetGlobal("JaheiraRomanceActive","GLOBAL",3)
SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0300",1257,3007,14)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 28.2
  SAY #18788 /* ~I see. If this is the way it shall be... I will probably be in Athkatla, near the Harper Hold. You may seek me there, though it matters little.~ */
  IF ~~ THEN DO ~SetGlobal("JaheiraRomanceActive","GLOBAL",3)
SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0300",1257,3007,14)
~ EXIT
END

IF WEIGHT #12 /* Triggers after states #: 49 73 72 66 even though they appear after this state */
~  !AreaCheck("AR0300")
OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)
GlobalGT("JaheiraHarperPlot","GLOBAL",0)
GlobalLT("HarperFight","GLOBAL",1)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 32 // from:
  SAY #18793 /* ~This is not wise. We should be making all haste to the Harper Hold in Athkatla. I... I do not look forward to the trip, so I will not force you to go, but it would be best if you complied.~ [JAHEIRF2] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #18797 /* ~I will await your arrival at the Hold. They will have my assurances that you are on your way. Do not make a liar of me.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0300",1257,3007,14)
~ EXIT
END

IF WEIGHT #13 /* Triggers after states #: 49 73 72 66 even though they appear after this state */
~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)
GlobalGT("JaheiraHarperPlot","GLOBAL",0)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 34 // from:
  SAY #18798 /* ~I fear the actions of my fellow Harpers may have colored your view of me. I assure you I wish to be in no other place than by your side. ~ [JAHEIRF3] */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #18819 /* ~Have I... have I made a mistake investing my time in you? I doubt I will see you in the same fashion if I can be cast aside as any other party member.~ */
  IF ~~ THEN REPLY #18822 /* ~I wish you to stay here, by my side.~ */ GOTO 37
  IF ~~ THEN REPLY #18823 /* ~What more would you be? I think it best that you leave, at least for a time.~ */ GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.1
  SAY #18824 /* ~I... I see. Then I was foolish. I will not... show such weakness again. I will be at the Harper Hold in Athkatla. I look forward... I will await you there.~ */
  IF ~~ THEN DO ~SetGlobal("JaheiraRomanceActive","GLOBAL",3)
SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0300",1257,3007,14)
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.0
  SAY #18825 /* ~Then I will stay. Please do not suggest such things again. We must make haste to the Harper Hold in Athkatla. They will not wait forever.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF WEIGHT #14 /* Triggers after states #: 49 73 72 66 even though they appear after this state */
~OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN BEGIN 38 // from: 63.1
  SAY #18826 /* ~I... I beg your pardon? I may have misheard your decision; you... you wish me to leave? But... I wish to be no other place than here, with... with you. I could not come back if I am wrong. Tell me you have misspoken. ~ [JAHEIRF4] */
  IF ~~ THEN REPLY #18827 /* ~It was not my intent that you should go. Stay; I would have you nowhere else.~ */ GOTO 39
  IF ~~ THEN REPLY #18828 /* ~I have not. It would be best if you left the group for a time.~ */ GOTO 40
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #18829 /* ~That is good to know. I have few others to turn to now and I... I value our time together.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.1
  SAY #18830 /* ~Curse me for a fool then. Why I thought... I will not show such weakness again. So be it; I will venture off on my own.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #18831 /* ~I am not sure where I will go. Goodbye, <CHARNAME>. I do not think we will meet again.~ */
  IF ~~ THEN DO ~SetGlobal("JaheiraRomanceActive","GLOBAL",3)
EscapeArea()~ EXIT
END

IF WEIGHT #15 /* Triggers after states #: 49 73 72 66 even though they appear after this state */
~OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)
~ THEN BEGIN 42 // from: 63.2
  SAY #18832 /* ~What? You cannot mean— I stood by you through a very difficult time; I have turned my back on many of my own brethren! Am I to be cast aside like any other member of the group? I'm not sure I could return after something like this.~ [JAHEIRF5] */
  IF ~~ THEN REPLY #18833 /* ~Then don't go. I value the contribution you make and don't want you to leave.~ */ GOTO 43
  IF ~~ THEN REPLY #18834 /* ~I would not ask you to. I think it best that you leave the group.~ */ GOTO 44
END

IF ~~ THEN BEGIN 43 // from: 42.0 63.0
  SAY #18835 /* ~I thank you. I have a lot invested in this group, and I should not like to leave just yet.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 42.1
  SAY #18836 /* ~I see. Well, I will not waste my breath arguing. I will go... I cannot go to the Harpers here. I will go... where? Goodbye, <CHARNAME>, I doubt we shall meet again.~ */
  IF ~~ THEN DO ~SetGlobal("JaheiraRomanceActive","GLOBAL",3)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 10.2 10.4
  SAY #24789 /* ~I cannot say. Please, rejoin with me and go there. It is very important.~ */
  IF ~~ THEN REPLY #24790 /* ~Very well, join with me.~ */ GOTO 12
  IF ~~ THEN REPLY #24791 /* ~No, I don't think I will.~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 10.3 45.1
  SAY #24792 /* ~If you do not wish to come now, then I will wait for you there. Please, do not take long. This is important. I will be at the Harper Hold in Athkatla.~ */
  IF ~~ THEN DO ~EscapeAreaMove("AR0300",1257,3007,14)
~ UNSOLVED_JOURNAL #4841 /* ~Summoned to the Harper Hold

Jaheira has returned to the group, and has told me that she has been summoned to the Harper compound in Athkatla... and that I am to go there as well. I am not to be told why, apparently... and Jaheira refused to tell me. She left, in fact, to go there immediately and warned me that it would be best if I went to the compound as quickly as possible, where she would wait. The whole thing smacks of the usual Harper scheming.~ */ EXIT
END

IF ~~ THEN BEGIN 47 // from: 21.1 22.1
  SAY #24793 /* ~Good. This will make things easier for every one. ~ */
  IF ~~ THEN DO ~JoinParty()
~ UNSOLVED_JOURNAL #47980 /* ~Summoned to the Harper Hold

I have found Jaheira once again at the Harper Hold in Athkatla, and she has rejoined the party so that we may go together to present ourselves before the Harpers... for what reason, I still do not know.~ */ EXIT
END

IF ~~ THEN BEGIN 48 // from: 21.2 22.0
  SAY #24794 /* ~No, no, no, you must go in. I cannot leave here until you agree to do so. Return when you will be more reasonable.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 73 72 66 even though they appear after this state */
~Global("TerminselSpawn","GLOBAL",2)
~ THEN BEGIN 49 // from:
  SAY #27134 /* ~What are you doing? Why are you here?~ [JAHEIRE7] */
  IF ~~ THEN REPLY #27138 /* ~Your troubles are my troubles, Jaheira, and you will not face them alone!~ */ DO ~SetGlobal("TerminselSpawn","GLOBAL",3)
~ GOTO 50
  IF ~~ THEN REPLY #27139 /* ~I've lost too many important things, Jaheira, I'll not lose you as well.~ */ DO ~SetGlobal("TerminselSpawn","GLOBAL",3)
~ GOTO 50
  IF ~~ THEN REPLY #27140 /* ~I'll not let these bastard Harpers take you, Jaheira! I'll not let them beat me!~ */ DO ~SetGlobal("TerminselSpawn","GLOBAL",3)
~ GOTO 51
  IF ~~ THEN REPLY #27141 /* ~No reason. I was passing by and I... uh... thought I would look in on you.~ */ DO ~SetGlobal("TerminselSpawn","GLOBAL",3)
~ GOTO 54
END

IF ~~ THEN BEGIN 50 // from: 49.0 49.1
  SAY #27142 /* ~<CHARNAME>, you magnificent bastard! I would kill you for following me if I were not so glad to see you!~ */
  IF ~~ THEN REPLY #27147 /* ~Jaheira, I don't care that... what? Glad? I thought you wanted this?~ */ GOTO 53
  IF ~~ THEN REPLY #27148 /* ~Make up your mind! Is this your wish or not? I thought you would be mad.~ */ GOTO 53
END

IF ~~ THEN BEGIN 51 // from: 49.2
  SAY #27181 /* ~Is it always about winning, <CHARNAME>? Am I the simple treasure at the end of your trek? Would a golden chalice serve just as well? Or a sword?~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #27184 /* ~Regardless, there are no Harpers here. None that act with sanction, anyway. They have made no effort to hide their motives from me; I was bait for you.~ */
  IF ~~ THEN REPLY #27208 /* ~But we are in the Harper Hold. They would let it be misused like this?~ */ GOTO 55
  IF ~~ THEN REPLY #27223 /* ~Is there such dissension in the ranks that this place could be taken over?~ */ GOTO 55
END

IF ~~ THEN BEGIN 53 // from: 50.0 50.1 54.0 54.1
  SAY #27193 /* ~I wanted to atone with the Harpers, but these are not they. I think revenge is more a factor here. The true Harpers have abandoned this garish place.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 54 // from: 49.3
  SAY #27215 /* ~"Passing by"? Athkatla? I see. Well, thank you for... thank you for following me, even if you are only "passing by."~ */
  IF ~~ THEN REPLY #27216 /* ~Then you are glad to see me? Make up your mind.~ */ GOTO 53
  IF ~~ THEN REPLY #27217 /* ~I thought you would be mad if I followed. I thought you wanted this.~ */ GOTO 53
END

IF ~~ THEN BEGIN 55 // from: 52.0 52.1
  SAY #27226 /* ~Normally they would not allow it, but this place looks deserted by true Harpers since Galvarey's death. I'll wager it was too garish.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 53.0 55.0
  SAY #27232 /* ~Notice the lack of spectral harpists? They were here at one time, and they would not leave their post unless it was no longer to be guarded. ~ */
  IF ~~ THEN REPLY #27235 /* ~Then we are free of their meddling.~ */ GOTO 57
  IF ~~ THEN REPLY #27236 /* ~But it IS guarded, just not by Harpers. Our fighting is not done.~ */ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0 56.1
  SAY #27190 /* ~We may still be hunted. I must ask Dermin if I see him again. He told me to come here, so I need to know if his allegiance has changed or not.~ */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #27240 /* ~Those we kill in self-defense may look like Harper allies, even if they are not. We have no choice, and I will not feel guilty over this tangled web anymore.~ */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #27245 /* ~Let's get out of here, but take care: If their tactics are as simple as their motives, then you may have been allowed to pass. Our exit may be treacherous.~ */
  IF ~~ THEN REPLY #27250 /* ~Then we will go together. Rejoin and... and walk with me.~ */ GOTO 60
  IF ~~ THEN REPLY #27251 /* ~You will have to wait here. I have no room for you at the moment.~ */ GOTO 61
END

IF ~~ THEN BEGIN 60 // from: 59.0 61.1
  SAY #27248 /* ~I am glad too. We will talk later, <CHARNAME>.~ */
  IF ~~ THEN DO ~EraseJournalEntry(20671)
EraseJournalEntry(47985)
JoinParty()
~ SOLVED_JOURNAL #22928 /* ~The return to Harper Hold

I have rejoined Jaheira at the Harper Hold... and she was happy to see me, relaying that the Harpers there were no longer truly Harpers. She is unaware of the full plot, but the lack of the specters on the second floor meant that this was a mere splinter group bent on revenge, and having killed them to free Jaheira from their clutches does not weigh on my heart.~ */ EXIT
END

IF ~~ THEN BEGIN 61 // from: 59.1
  SAY #27252 /* ~I have nowhere left to go if not with you. You would leave me here with a likely ambush waiting outside?~ */
  IF ~~ THEN REPLY #27255 /* ~I am sorry, Jaheira. I have to abandon you here.~ */ GOTO 62
  IF ~~ THEN REPLY #27256 /* ~Of course not! What was I thinking? I am glad to have you here... with me.~ */ GOTO 60
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #27257 /* ~Then... then this is goodbye. For all your words, they were right. Goodbye, <CHARNAME>. I will not be seeing you again.~ */
  IF ~~ THEN DO ~EraseJournalEntry(20671)
EraseJournalEntry(47985)
EscapeArea()~ SOLVED_JOURNAL #34231 /* ~The return to Harper Hold

I met up with Jaheira at the Harper Hold, and she relayed to me that the Harpers there were not truly Harpers anymore... the lack of the specters on the second floor attested to this. She suggested that perhaps this was a splinter group seeking revenge, but was not sure.

I was willing to take her out of the place, but not to have her rejoin my group. Disappointed and perhaps angry that I would leave her in a trap, she left to escape on her own. I doubt I will see her again.~ */ EXIT
END

IF ~~ THEN BEGIN 63 // from:
  SAY #48284 /* ~Shall we travel as before?~ */
  IF ~~ THEN REPLY #48286 /* ~Yes, Let's get going.~ */ GOTO 43
  IF ~~ THEN REPLY #48287 /* ~No, I think we should split up for now.~ */ GOTO 38
  IF ~~ THEN REPLY #48288 /* ~No, I think we should split up for now.~ */ GOTO 42
  IF ~~ THEN REPLY #48301 /* ~No, I think we should split up for now.~ */ GOTO 64
  IF ~~ THEN REPLY #48305 /* ~No, I think we should split up for now.~ */ GOTO 65
END

IF ~~ THEN BEGIN 64 // from: 63.3
  SAY #48295 /* ~Then I will go to the Harper Hold in Athkatla. Much must be done to make people respect the reputation of the Harpers again. I will be there if you seek me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 65 // from: 63.4
  SAY #48296 /* ~Then I take my leave. I do not like the way you have been leaning lately, and no doubt we would have eventually fought. I bid you farewell.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("JaheiraVampire","GLOBAL",5)
~ THEN BEGIN 66 // from:
  SAY #56599 /* ~You have saved me, and I am in your debt once more. I am... I am glad you risked so much to come for me.~ [JAHEIRE8] */
  IF ~~ THEN REPLY #56618 /* ~I could do no other. Your loss would have been unbearable, Jaheira.~ */ DO ~EraseJournalEntry(32084)
EraseJournalEntry(32085)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(11864)
EraseJournalEntry(15710)
EraseJournalEntry(6589)
SetGlobal("JaheiraVampire","GLOBAL",6)
~ SOLVED_JOURNAL #22924 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Jaheira forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Jaheira not only to life, but has removed the vampiric curse from her as well. ~ */ GOTO 69
  IF ~~ THEN REPLY #56619 /* ~I am just glad I survived this stupidity. Hopefully, you never let it happen again.~ */ DO ~EraseJournalEntry(32084)
EraseJournalEntry(32085)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(11864)
EraseJournalEntry(15710)
EraseJournalEntry(6589)
SetGlobal("JaheiraVampire","GLOBAL",6)
~ SOLVED_JOURNAL #22924 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Jaheira forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Jaheira not only to life, but has removed the vampiric curse from her as well. ~ */ GOTO 67
  IF ~~ THEN REPLY #56620 /* ~I had to. You are valuable to the party... and to me.~ */ DO ~EraseJournalEntry(32084)
EraseJournalEntry(32085)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(11864)
EraseJournalEntry(15710)
EraseJournalEntry(6589)
SetGlobal("JaheiraVampire","GLOBAL",6)
~ SOLVED_JOURNAL #22924 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Jaheira forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Jaheira not only to life, but has removed the vampiric curse from her as well. ~ */ GOTO 69
END

IF ~~ THEN BEGIN 67 // from: 66.1
  SAY #56617 /* ~I see. Very well, I shall be on my guard. Do we continue now? There are more important things to do than sit here talking about things that... don't matter.~ */
  IF ~~ THEN REPLY #56623 /* ~Yes, let's get moving.~ */ GOTO 68
  IF ~~ THEN REPLY #56624 /* ~I don't need you in the group at the moment. Perhaps I will get you later.~ */ GOTO 30
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #56625 /* ~Very well. Let's waste no more time.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 69 // from: 66.0 66.2
  SAY #56626 /* ~I... I would say as much about you, <CHARNAME>. I will stand at your side as long as I am able... if you will have me there and return the favor.~ */
  IF ~~ THEN REPLY #56627 /* ~Most definitely, Jaheira. Come, we must be going. There is still much to do.~ */ GOTO 70
  IF ~~ THEN REPLY #56628 /* ~Well, actually, I have no room for you at the moment. Perhaps I will come for you later.~ */ GOTO 30
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #56629 /* ~I shall enjoy some quiet time once this is done. We have had very little time to speak...~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 71 // from: 70.0
  SAY #56630 /* ~I'm sorry, I should not be so swept up in this. Let's go.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF WEIGHT #1 ~Global("KickedOut","LOCALS",0)
HappinessLT(Myself,-290)
OR(2)
Global("JaheiraRomanceActive","GLOBAL",1)
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN BEGIN 72 // from:
  SAY #61170 /* ~I would have expected better from you, <CHARNAME>! You have let yourself fall too far... and I will accompany you no further. We will not meet again.~ */
  IF ~~ THEN DO ~SetGlobal("JaheiraRomanceActive","GLOBAL",3)
EscapeArea()~ EXIT
END

IF WEIGHT #2 ~Global("KickedOut","LOCALS",0)
HappinessLT(Myself,-290)
OR(2)
Global("JaheiraRomanceActive","GLOBAL",0)
Global("JaheiraRomanceActive","GLOBAL",3)~ THEN BEGIN 73 // from:
  SAY #61171 /* ~So. Your darker desires win over you fully. I have seen enough. Should we meet again, it shall be as opponents and naught else, <CHARNAME>.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
