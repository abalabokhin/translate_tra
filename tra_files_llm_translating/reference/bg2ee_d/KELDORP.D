// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KELDORP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KELDORP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 23 19 15 11 6 even though they appear after this state */
~  Global("KickedOut","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #10704 /* ~Greetings, greetings! I wasn't sure I should see your face again, but the gods work in mysterious ways, don't they? What brings you to the Radiant Heart today?~ [KELDORA6] */
  IF ~~ THEN REPLY #10707 /* ~I am here to learn more of your Order, Keldorn, if you would be so kind.~ */ GOTO 34
  IF ~~ THEN REPLY #10713 /* ~Leave me be. I shall find my own way about.~ */ GOTO 3
  IF ~~ THEN REPLY #10714 /* ~I have come to petition, once again, for your service. I appears my journey might yet take me further than I had first assumed, and I could use your sword and blessings at my side.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 35.0
  SAY #10715 /* ~Due to the nature of our calling, so few paladins live to see their fortieth year... but the Radiant Heart accepts nothing less, <CHARNAME>.~ */
  IF ~~ THEN REPLY #10717 /* ~Well, I could use some of that wisdom right now, Keldorn. Have you the freedom to travel once more at my side?~ */ GOTO 2
  IF ~~ THEN REPLY #10719 /* ~So the Radiant Heart is sort of a retirement home for paladins who have passed their prime, is that it?~ */ GOTO 3
  IF ~~ THEN REPLY #10720 /* ~Thank you, old friend. It has been enlightening.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0
  SAY #10716 /* ~If it is to be at your side once more, then I will gladly make your present cause my own, m'<LADYLORD>.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #10721 /* ~Now I remember why I liked you so much. Now excuse me, but I have some other tasks to perform. The Radiant Heart is always open to you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #10722 /* ~And thank you for stopping by. It is always good to see old friends. Now, if you'll forgive me, I have some other tasks that must be attended to. Come again when you have the time.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #10723 /* ~I don't know what trouble you've decided to bring here, <CHARNAME>, but I'd advise you not to start.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("KeldornLeave","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #10727 /* ~You have come at last! I have been in such a state of agitation and— Please, I need the help of a good friend such as yourself, someone who will not judge me for my weaknesses in this.~ [KELDORA1] */
  IF ~~ THEN REPLY #10735 /* ~What? What is wrong? How can I help you?~ */ DO ~SetGlobal("MariaFight","LOCALS",2)
SetGlobal("KeldornEstate","GLOBAL",1)
SetGlobal("Leona","GLOBAL",1)
SetGlobal("LadyMaria","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #10740 /* ~I chose you for your strength, Keldorn, and now you claim weakness. If you are in trouble, take it to your Order. I want nothing to do with it.~ */ DO ~SetGlobal("MariaFight","LOCALS",2)
SetGlobal("KeldornEstate","GLOBAL",1)
SetGlobal("Leona","GLOBAL",1)
SetGlobal("LadyMaria","GLOBAL",1)
~ GOTO 14
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #10742 /* ~In... in my absence, my wife has been sleeping with another man. Law demands that Sir William be hung and Maria imprisoned, but I... I cannot! I have told no one else of my shame, but something must be done!~ */
  IF ~~ THEN REPLY #10746 /* ~Slow down, Keldorn, everything's going to be okay. Perhaps we should confront Sir William about the matter before we make any rash decisions.~ */ GOTO 8
  IF ~~ THEN REPLY #10749 /* ~The truth is sometimes harsh, Keldorn, and justice brutal, but without them we are only lies and lawlessness.~ */ GOTO 9
  IF ~~ THEN REPLY #10751 /* ~Perhaps you should talk with her under calmer circumstances.~ */ GOTO 10
  IF ~~ THEN REPLY #10752 /* ~I say we apply a justice of our own and kill the bastard. Who is he, anyway?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.3 10.1
  SAY #10753 /* ~Sir William of Thorpe... He is a good man—at least I always thought so until... until now. Come, let us seek out this viper at the Mithrest Inn in Waukeen's Promenade and see what sense we can make of it.~ */
  IF ~~ THEN DO ~SetGlobal("LadyMaria","GLOBAL",2)
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ UNSOLVED_JOURNAL #34663 /* ~Keldorn wishes to visit his wife and family

Keldorn is full of grief at discovering that his wife has been spending time with another man. He cannot talk to her... but he can join me in tracking down this Sir William of Thorpe and confronting him. Keldorn said that Sir William frequents the Mithrest, an inn in Waukeen's Promenade.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1 10.0
  SAY #10759 /* ~You... you are right. I shall present myself before the courts, but I shall do so alone. I shall return here in three hours' time and, if the gods are willing, this nightmare shall all be over.~ */
  IF ~~ THEN DO ~SetGlobal("LadyMaria","GLOBAL",2)
SetGlobal("KeldornLeave","GLOBAL",2)
SetGlobal("WilliamDead","GLOBAL",1)
SetGlobalTimer("KeldornGuild","GLOBAL",THREE_HOURS)
SetGlobal("KeldornSpawnGuild","GLOBAL",0)
EscapeArea()
~ UNSOLVED_JOURNAL #34662 /* ~Keldorn wishes to visit his wife and family

Keldorn's wife has betrayed him by spending her time with another man... a crime that can only be answered by imprisonment. Keldorn wishes to handle the grave task alone... he will return to the Most Noble Order of the Radiant Heart building in three hours or so, and I can meet him there then.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #10767 /* ~There are no calmer circumstances! To see her face would drive me to madness, <CHARNAME>. To be in her presence... You mean well, but it is not an option.~ */
  IF ~~ THEN REPLY #10768 /* ~Then we have little choice but to give our testimony to the courts. Come, I shall be at your side and lend further credence to your charge.~ */ GOTO 9
  IF ~~ THEN REPLY #10769 /* ~Then let us bestow some justice of our own upon Sir William. He has challenged your honor, and that cannot go without a response.~ */ GOTO 8
END

IF WEIGHT #1 ~  Global("KeldornLeave","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #10770 /* ~...The deed is done. My Lady Maria rots in some dungeon's depths, and Sir William of Thorpe swings at the end of a well-tied rope. All I have left is the church, and perhaps that is all I ever had. Will you have me join you again, m'<PRO_LADYLORD>?~ [KELDORA2] */
  IF ~~ THEN REPLY #10771 /* ~I think it would be better if... if you stayed with your Order right now, Keldorn. Now might not be the best of times to be placing yourself in the way of mortal danger.~ */ DO ~SetGlobal("LadyMaria","GLOBAL",4)
~ GOTO 12
  IF ~~ THEN REPLY #10772 /* ~I am not one to abandon friends in their time of need. Come, and journey with us.~ */ DO ~SetGlobal("LadyMaria","GLOBAL",4)
~ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #10773 /* ~True, too true... Aye then, there is work I must attend to here, so attend to it I shall. Thank you... for your friendship.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34660)
EraseJournalEntry(34661)
EraseJournalEntry(34662)
EraseJournalEntry(34663)
EraseJournalEntry(34664)
EraseJournalEntry(34665)
EraseJournalEntry(34666)
EraseJournalEntry(34667)
EraseJournalEntry(48002)
EraseJournalEntry(48003)
SetGlobal("KeldornLeave","GLOBAL",0)
~ SOLVED_JOURNAL #48017 /* ~Keldorn wishes to visit his wife and family

Keldorn's wife had betrayed him by spending time with another man during his absences... and while he might feel otherwise, the only proper thing for Keldorn to do was to bring both her and her lover to justice.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #10774 /* ~Thank you, my friend. I pray I shall not disappoint you. Come, let us not talk further of this dark day.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34660)
EraseJournalEntry(34661)
EraseJournalEntry(34662)
EraseJournalEntry(34663)
EraseJournalEntry(34664)
EraseJournalEntry(34665)
EraseJournalEntry(34666)
EraseJournalEntry(34667)
EraseJournalEntry(48002)
EraseJournalEntry(48003)
SetGlobal("KickedOut","LOCALS",0)
SetGlobal("KeldornLeave","GLOBAL",0)
JoinParty()
~ SOLVED_JOURNAL #48017 /* ~Keldorn wishes to visit his wife and family

Keldorn's wife had betrayed him by spending time with another man during his absences... and while he might feel otherwise, the only proper thing for Keldorn to do was to bring both her and her lover to justice.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 6.1
  SAY #10775 /* ~Augh! I cannot bear the shame of it all, spurned by love and friend alike. A curse on all your heads as surely as one has been placed on mine!~ */
  IF ~~ THEN DO ~EscapeAreaMove("AR0602",-1,-1,N)
~ EXIT
END

IF WEIGHT #2 ~  Global("KeldornLeave","GLOBAL",3)
~ THEN BEGIN 15 // from:
  SAY #10776 /* ~Hello.~ [KELDORA3] */
  IF ~~ THEN REPLY #10777 /* ~Not feeling very talkative then, are you?~ */ GOTO 16
  IF ~~ THEN REPLY #10778 /* ~So you met with Sir William?~ */ GOTO 16
  IF ~~ THEN REPLY #10779 /* ~And hello to you too, old friend.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 15.2
  SAY #10780 /* ~Sir William is dead... My Lady Maria left an hour ago. She took the girls with her when she left... All I have left is my Order, and even it seems hollow today...~ */
  IF ~~ THEN REPLY #10781 /* ~...Maybe we should give you a little time to yourself.~ */ GOTO 17
  IF ~~ THEN REPLY #10782 /* ~If it would help, you are welcome to join with us again.~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #10784 /* ~...Maybe.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34660)
EraseJournalEntry(34661)
EraseJournalEntry(34662)
EraseJournalEntry(34663)
EraseJournalEntry(34664)
EraseJournalEntry(34665)
EraseJournalEntry(34666)
EraseJournalEntry(34667)
EraseJournalEntry(48002)
EraseJournalEntry(48003)
SetGlobal("KeldornFamilyGone","GLOBAL",1)
SetGlobal("KeldornLeave","LOCALS",0)
~ SOLVED_JOURNAL #48018 /* ~Keldorn wishes to visit his wife and family

Keldorn took vengeance upon the man with whom his wife had betrayed him. As a result, Maria has left Keldorn and taken her children with him. The knight is devastated, obviously... but claims he is ready to return to my company so he can forget about these events.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #10785 /* ~I want to forget this day. I want to wipe it from my mind forever. Help me do that.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34660)
EraseJournalEntry(34661)
EraseJournalEntry(34662)
EraseJournalEntry(34663)
EraseJournalEntry(34664)
EraseJournalEntry(34665)
EraseJournalEntry(34666)
EraseJournalEntry(34667)
EraseJournalEntry(48002)
EraseJournalEntry(48003)
SetGlobal("KeldornFamilyGone","GLOBAL",1)
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ SOLVED_JOURNAL #48018 /* ~Keldorn wishes to visit his wife and family

Keldorn took vengeance upon the man with whom his wife had betrayed him. As a result, Maria has left Keldorn and taken her children with him. The knight is devastated, obviously... but claims he is ready to return to my company so he can forget about these events.~ */ EXIT
END

IF WEIGHT #3 ~  Global("KeldornLeave","GLOBAL",4)
~ THEN BEGIN 19 // from:
  SAY #10794 /* ~I am the bearer of good news! Lady Maria and I have made our peace! Once I am no longer honor-bound to your cause, I shall settle down with my family on our estate and submit my resignation to the Order!~ [KELDORA4] */
  IF ~~ THEN REPLY #10802 /* ~I will not keep you from them. Go, with my blessing.~ */ GOTO 20
  IF ~~ THEN REPLY #10813 /* ~I am glad. Take a day away from your service to me and spend it with your family. ~ */ GOTO 21
  IF ~~ THEN REPLY #10816 /* ~Then I shall try to release you from my service as soon as possible. ~ */ GOTO 22
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #10819 /* ~I promised my daughters that I would take them to the circus. Little did I know the chance would come so soon... Fare thee well, <CHARNAME>. Your kindness shall not be forgotten.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34660)
EraseJournalEntry(34661)
EraseJournalEntry(34662)
EraseJournalEntry(34663)
EraseJournalEntry(34664)
EraseJournalEntry(34665)
EraseJournalEntry(34666)
EraseJournalEntry(34667)
EraseJournalEntry(48002)
EraseJournalEntry(48003)
SetGlobal("KeldornLeave","LOCALS",6)
SetGlobal("KeldornFamilyGone","GLOBAL",1)
EscapeAreaMove("AR0602",-1,-1,N)
~ SOLVED_JOURNAL #48014 /* ~Keldorn returns to his wife and family

After discovering that his wife, Maria, had taken up with another man during his long absences, Keldorn came to the conclusion that he was to blame and sought a reconciliation with her. I chose not to stand in the way of the knight leaving my company and instead spending time repairing his relationship with his family.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.1
  SAY #10833 /* ~I... I had promised my daughters that I would take them to the circus. Little did I know that the chance would come so soon, m'<LADYLORD>. Thank you... I will be waiting for you at my estate tomorrow.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34660)
EraseJournalEntry(34661)
EraseJournalEntry(34662)
EraseJournalEntry(34663)
EraseJournalEntry(34664)
EraseJournalEntry(34665)
EraseJournalEntry(34666)
EraseJournalEntry(34667)
EraseJournalEntry(48002)
EraseJournalEntry(48003)
SetGlobal("LadyMaria","GLOBAL",5)
SetGlobal("KeldornLeave","GLOBAL",5)
SetGlobal("KeldornFamilyGone","GLOBAL",1)
SetGlobal("KeldornSpawnEstate","GLOBAL",1)
SetGlobalTimer("KeldornSpawnEstateTimer","GLOBAL",ONE_DAY)
EscapeAreaMove("AR0602",-1,-1,N)
~ SOLVED_JOURNAL #48015 /* ~Keldorn returns to his wife and family

After discovering that his wife, Maria, had taken up with another man during his long absences, Keldorn decided that it was he who was at fault... and sought a reconciliation. Keldorn promised to resign from the Order, and I urged him to spend a day with his family, rebuilding their relationship... after which Keldorn told me that I could find him at his estate once again.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 19.2
  SAY #10835 /* ~I would like that, <CHARNAME>. Come, let us not dally here a moment more.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34660)
EraseJournalEntry(34661)
EraseJournalEntry(34662)
EraseJournalEntry(34663)
EraseJournalEntry(34664)
EraseJournalEntry(34665)
EraseJournalEntry(34666)
EraseJournalEntry(34667)
EraseJournalEntry(48002)
EraseJournalEntry(48003)
SetGlobal("LadyMaria","GLOBAL",5)
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ SOLVED_JOURNAL #48016 /* ~Keldorn returns to his wife and family

After discovering that his wife, Maria, had taken up with another man during his long absences, Keldorn came to the decision that it was he who was to blame. He has reconciled with his wife, promising that his mission with me shall be his last and that after he returns, he shall resign from the Order... a promise which she has accepted.~ */ EXIT
END

IF WEIGHT #4 ~  Global("KeldornLeave","GLOBAL",5)
~ THEN BEGIN 23 // from:
  SAY #10836 /* ~Greetings! I was wondering when you might come.~ [KELDORA5] */
  IF ~~ THEN REPLY #10838 /* ~Are you ready?~ */ GOTO 25
  IF ~~ THEN REPLY #10839 /* ~How was your day?~ */ GOTO 27
END

IF ~~ THEN BEGIN 24 // from:
  SAY #10840 /* ~Sir William is a good man, <CHARNAME>, and I think I'd even go so far as to call him a friend... even if you think it odd. Now let us continue your quest, that I might return here all the sooner.~ */
  IF ~~ THEN REPLY #10842 /* ~Certainly. Have you everything you need?~ */ GOTO 25
  IF ~~ THEN REPLY #10843 /* ~Actually, Keldorn, I've been thinking... The quest for Imoen is my own, and I have no right to force it upon a good friend against his will... You need to be here with your family.~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 23.0 24.0 27.0
  SAY #10844 /* ~I have everything I can bring with me, if that is what you mean. Come, let us go.~ */
  IF ~~ THEN DO ~SetGlobal("KeldornLeave","GLOBAL",99)
SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.1 27.1
  SAY #10845 /* ~If that is your wish... I would be grateful for it... Take care, <CHARNAME>, and travel with the blessings of the gods.~ */
  IF ~~ THEN DO ~SetGlobal("KeldornLeave","GLOBAL",99)
SetGlobal("KickedOut","LOCALS",0)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 23.1
  SAY #10848 /* ~I felt... I felt like a husband again, like a father. It was good, <CHARNAME>. Very good... Now let us rescue your Imoen, that I might return here all the sooner.~ */
  IF ~~ THEN REPLY #10852 /* ~Certainly. Have you everything you need?~ */ GOTO 25
  IF ~~ THEN REPLY #10853 /* ~Actually, Keldorn, I've been thinking... The quest for Imoen is my own, and I have no right to force it upon a good friend against his will... You need to be here with your family.~ */ GOTO 26
END

IF ~~ THEN BEGIN 28 // from: 30.1
  SAY #38932 /* ~If you wish me to leave your service, so be it. I shall return to the Order and see if they require my service. That is where I shall be if you have need of me.~ */
  IF ~  !AreaCheck("AR0602")
!AreaCheck("AR0603")
!AreaCheck("AR0410")
!AreaCheck("AR0411")
!AreaCheck("AR0412")
!AreaCheck("AR0413")
!AreaCheck("AR0414")
!AreaCheck("AR1512")
!AreaCheck("AR1513")
!AreaCheck("AR1514")
!AreaCheck("AR1515")
!AreaCheck("AR1516")
!AreaCheck("AR1501")
!AreaCheck("AR1502")
!AreaCheck("AR1503")
!AreaCheck("AR1504")
!AreaCheck("AR1505")
!AreaCheck("AR1506")
!AreaCheck("AR1507")
!AreaCheck("AR1508")
!AreaCheck("AR1509")
!AreaCheck("AR1510")
!AreaCheck("AR1511")
!AreaCheck("AR2100")
!AreaCheck("AR2101")
!AreaCheck("AR2102")
!AreaCheck("AR2200")
!AreaCheck("AR2202")
!AreaCheck("AR2203")
!AreaCheck("AR2204")
!AreaCheck("AR2205")
!AreaCheck("AR2206")
!AreaCheck("AR2207")
!AreaCheck("AR2208")
!AreaCheck("AR2209")
!AreaCheck("AR2210")
!AreaCheck("AR2300")
!AreaCheck("AR2400")
!AreaCheck("AR2401")
!AreaCheck("AR2402")
!AreaCheck("AR2900")
!AreaCheck("AR2901")
!AreaCheck("AR2902")
!AreaCheck("AR2903")
!AreaCheck("AR2904")
!AreaCheck("AR2905")
!AreaCheck("AR2906")
~ THEN REPLY #49759 /* ~We'll meet you there if we have need of your services.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0903",644,501,S)
~ EXIT
  IF ~  !AreaCheck("AR0301")
!AreaCheck("AR0302")
!AreaCheck("AR0303")
!AreaCheck("AR0304")
!AreaCheck("AR0305")
!AreaCheck("AR0306")
!AreaCheck("AR0307")
!AreaCheck("AR0509")
!AreaCheck("AR0510")
!AreaCheck("AR0511")
!AreaCheck("AR1102")
!AreaCheck("AR1107")
!AreaCheck("AR0801")
!AreaCheck("AR0803")
!AreaCheck("AR1300")
!AreaCheck("AR1301")
!AreaCheck("AR1302")
!AreaCheck("AR1303")
!AreaCheck("AR0604")
!AreaCheck("AR0605")
!AreaCheck("AR0606")
!InWatchersKeep()
~ THEN REPLY #49760 /* ~You can't go there. Why don't you just wait right here, and if we need you again, we'll come back for you?~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #38935 /* ~If you no longer require my assistance, I will return to my family. I am sure they would understand if you needed my service in the future. I will be there if you do.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
SetGlobal("KeldornSpawnEstate","GLOBAL",1)
SetGlobalTimer("KeldornSpawnEstateTimer","GLOBAL",ONE_DAY)
LeaveParty()
EscapeAreaMove("AR0602",-1,-1,N)
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 33 even though they appear after this state */
~  Global("KickedOut","LOCALS",0)
~ THEN BEGIN 30 // from:
  SAY #48316 /* ~I trust you wish to continue our journey?~ [KELDORA8] */
  IF ~~ THEN REPLY #48317 /* ~Yes, let's get back to our travels.~ */ GOTO 31
  IF ~~ THEN REPLY #48318 /* ~No, it would be best if we went separate ways for now.~ */ GOTO 28
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #48321 /* ~It is best. There is much to do.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #48322 /* ~Then I take my leave of you lot. I am sure we would have come to blows had we traveled much further. You are sliding down a path I cannot condone. Farewell.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
SetLeavePartyDialogueFile()
LeaveParty()
EscapeAreaMove("AR0602",-1,-1,N)
~ EXIT
END

IF WEIGHT #6 ~  HappinessLT(Myself,-299)
~ THEN BEGIN 33 // from:
  SAY #48511 /* ~Your evil ways disgust me. You should tread carefully from now on.~ [KELDORA7] */
  IF ~~ THEN DO ~EscapeAreaMove("AR0602",-1,-1,N)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 0.0
  SAY #60887 /* ~Certainly, though it is not so much a question of kindness as one of pride—one of my many failings, I fear.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #60888 /* ~The Most Noble Order of the Radiant Heart is among the most prestigious of knightly orders. It honors not only distinguished service but also the venerability and wisdom of age.~ */
  IF ~~ THEN GOTO 1
END
