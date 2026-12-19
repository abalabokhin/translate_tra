// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GAELAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GAELAN~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20855 /* ~Coo! You'd be the one I be looking for if I not be mistaken. <CHARNAME> be yer name, aye?~ [GAELEN02] */
  IF ~~ THEN REPLY #20856 /* ~Well, I'm afraid you are mistaken.~ */ DO ~SetGlobalTimer("ImoenDream1","GLOBAL",ONE_DAY)
~ GOTO 1
  IF ~~ THEN REPLY #20857 /* ~Yes, I am <PRO_HESHE>. What is it that you want?~ */ DO ~SetGlobalTimer("ImoenDream1","GLOBAL",ONE_DAY)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20858 /* ~That so? I was thinkin' me sources of information infallible. Well, I suppose ye won't be wantin' any information on the young woman arrested by the Cowled Wizards when ye first came to Athkatla... ah?~ [GAELEN08] */
  IF ~~ THEN REPLY #20859 /* ~That's correct. I've no interest in that.~ */ GOTO 3
  IF ~~ THEN REPLY #20860 /* ~You're speaking of Imoen? What do you know of her?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20861 /* ~ 'Tis not what I want, but what I can be doin' for ye. You might be wanting information about a young lass arrested by the wizards on your arrival here, aye?~ [GAELEN07] */
  IF ~~ THEN REPLY #20862 /* ~You're talking about Imoen? What do you know about her?~ */ GOTO 5
  IF ~~ THEN REPLY #20864 /* ~I'd rather know who you are first before I deal with you.~ */ GOTO 7
  IF ~~ THEN REPLY #20865 /* ~Excuse me, I don't have time to deal with you right now.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #20866 /* ~Well now, that be right amazing. I thought you'd at least want to know about the wizard that kept you prisoner. I have the wrong person completely?~ [GAELEN10] */
  IF ~~ THEN REPLY #20868 /* ~I have already said that you have the wrong person. Why pester me?~ */ GOTO 72
  IF ~~ THEN REPLY #20869 /* ~You know something about that wizard? Well, now you've piqued my interest.~ */ GOTO 10
  IF ~~ THEN REPLY #48020 /* ~The wrong person completely, though I might be willing to listen to you anyway.~ */ GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 1.1 19.0
  SAY #20870 /* ~Aha! So I does have you correctly! Cooo! An' here I thought I be talkin' to a complete stranger. Ah, wipin' me brow, I am. Heh!~ [GAELEN11] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 4.0
  SAY #20871 /* ~Now... Imoen, aye, that be her name. Young lass made the misfortune o' castin' a spell or two in a city that frowns on such business. Bad timin', it was. You be thinking you wants to find her, then?~ [GAELEN12] */
  IF ~~ THEN REPLY #20872 /* ~Of course I want to find her! What do you know?~ */ GOTO 11
  IF ~~ THEN REPLY #20873 /* ~I'm not really all that interested. I was just curious, is all.~ */ GOTO 6
  IF ~~ THEN REPLY #20874 /* ~I'd rather know who I'm dealing with first.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 2.2 5.1
  SAY #20876 /* ~Well then, so be it. The wizard who was arrested with her, though... ye were kept in his dungeon like a rat, eh? Maybe ye's have a question or two. Maybe ye wants to find 'im?~ [GAELEN13] */
  IF ~~ THEN REPLY #20877 /* ~Actually, yes, I would very much like to find that wizard.~ */ GOTO 10
  IF ~~ THEN REPLY #20878 /* ~I would rather know who I am dealing with first.~ */ GOTO 7
  IF ~~ THEN REPLY #20879 /* ~No, I've no interest in the wizard either. Why pester me?~ */ GOTO 72
END

IF ~~ THEN BEGIN 7 // from: 2.1 5.2 6.1 10.1 19.1
  SAY #20880 /* ~Well, bless me for bein' an idiot if I haven't gone and forgotten me manners. My name be Gaelan Bayle. Ye needn't stretch your brain thinkin'—I be sure it's a name ye haven't heard.~ [GAELEN14] */
  IF ~!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Nalia")~ THEN GOTO 8
  IF ~IsValidForPartyDialog("Yoshimo")~ THEN EXTERN ~YOSHJ~ 59
  IF ~!IsValidForPartyDialog("Yoshimo")
IsValidForPartyDialog("Jan")~ THEN EXTERN ~JANJ~ 111
  IF ~!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIAJ~ 249
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #20888 /* ~You be a different matter... You be renown enough that someone might be willin' to find this Imoen for ye, or maybe this wizard who held ye. Either way, they both went to the same place.~ [GAELEN15] */
  IF ~~ THEN REPLY #20889 /* ~How do you know all of this?~ */ GOTO 11
  IF ~~ THEN REPLY #20890 /* ~Very well. Tell me what you know.~ */ GOTO 11
  IF ~~ THEN REPLY #20891 /* ~Why pester me with this? I don't know you, and I'm sure I don't want to.~ */ GOTO 72
END

IF ~~ THEN BEGIN 9 // from: 19.2
  SAY #20892 /* ~As ye wishes. If'n ye be happening to turn into the right person, eh, do be dropping by here and speak to me once again. I be the friendly sort.~ [GAELEN16] */
  IF ~~ THEN DO ~SetGlobal("RefusedGaelan","GLOBAL",1)
SetGlobalTimer("BrusRemind","GLOBAL",TWO_DAYS)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.1 3.2 6.0
  SAY #20893 /* ~Ah, yes! The fellow who was bein' such a problem for the Cowled Wizards to apprehend, eh? Ye'd be interested in findin' this man, then?~ [GAELEN17] */
  IF ~~ THEN REPLY #20894 /* ~Yes, of course I would. Tell me what you know of him.~ */ GOTO 11
  IF ~~ THEN REPLY #20896 /* ~I'd rather know who I'm dealing with first.~ */ GOTO 7
  IF ~~ THEN REPLY #20895 /* ~My interests are none of your business. Why are you pestering me?~ */ GOTO 72
END

IF ~~ THEN BEGIN 11 // from: 5.0 8.0 8.1 10.0
  SAY #20897 /* ~Coo! I knows very little meself, me <PRO_LADYLORD>. I can, however, link ye up with a group that knows. Or can be findin' out.~ [GAELEN18] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 73.0
  SAY #20900 /* ~But this be not the best place to hold such a dialogue. I be having a place that would suit far better. It be just a short walk from here.~ [GAELEN19] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #20902 /* ~Why don't I take you there right now? Unless you have some reason for not wantin' to come along?~ [GAELEN20] */
  IF ~~ THEN REPLY #20903 /* ~How do I know that this isn't some kind of trap?~ */ GOTO 15
  IF ~~ THEN REPLY #20906 /* ~Yes, show me to your home.~ */ GOTO 16
  IF ~~ THEN REPLY #20907 /* ~I don't have much time for this right now.~ */ GOTO 17
  IF ~~ THEN REPLY #20909 /* ~I have more questions for you.~ */ GOTO 18
END

IF ~~ THEN BEGIN 14 // from:
  SAY #20913 /* ~That's a bleedin' shame, it is. I'd be interested in it, were I you. But I shan't hold it against ye. If ye change your mind, I'll be here waitin'.~ [GAELEN21] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #20914 /* ~Hah! I have no interest in settin' up a trap. It be more profitable to serve. I will speak no more... Come with me, and you can decide whether to enter me house.~ [GAELEN22] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut42a")
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #20915 /* ~Coo! Come with me then!~ [GAELEN23] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut42a")
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.2
  SAY #20917 /* ~Well, I'll show you where the house is, and you can come back when you have the time.~ [GAELEN24] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut42a")
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 13.3
  SAY #20919 /* ~I canna answer more questions here, me <PRO_LADYLORD>. Follow me and I will be answerin' all ye pleases at my place.~ [GAELEN25] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut42a")
~ EXIT
END

IF ~Global("RefusedGaelan","GLOBAL",1)
Global("Linvail","GLOBAL",0)~ THEN BEGIN 19 // from:
  SAY #20922 /* ~Well, if'n it ain't <CHARNAME>, come an' changed <PRO_HISHER> mind. Or 'ave I got the name right?~ */
  IF ~~ THEN REPLY #20923 /* ~Yes, you've got it right.~ */ GOTO 4
  IF ~~ THEN REPLY #20925 /* ~Yes, but I'd like to know who you are.~ */ GOTO 7
  IF ~~ THEN REPLY #20924 /* ~No. Excuse me.~ */ GOTO 9
END

IF ~Global("Attacked","LOCALS",1)
~ THEN BEGIN 20 // from:
  SAY #20926 /* ~Ye're more of a fool than I be thinkin', me <PRO_LADYLORD>. I'll be back anon when ye have more of a cooled head!~ */
  IF ~~ THEN DO ~SetGlobal("GaelanMove2","GLOBAL",1)
SetGlobalTimer("GaelanSpawn","GLOBAL",ONE_DAY)
EscapeArea()
~ EXIT
END

IF ~Global("GaelanMove","GLOBAL",3)
Global("Linvail","GLOBAL",0)~ THEN BEGIN 21 // from:
  SAY #20927 /* ~Coo! It's good t' be seeing ye once again, me <PRO_LADYLORD>! I see that ye were able to keep up with me all right, eh? I was afraid I'd lost ye there, heh...~ [GAELEN26] */
  IF ~~ THEN REPLY #20928 /* ~I kept up just fine. Now tell me what all this is about.~ */ DO ~SetGlobal("GaelanMove","GLOBAL",4)
~ GOTO 22
  IF ~~ THEN REPLY #48030 /* ~I find where I need to be just fine. Have you something to say to me or not?~ */ DO ~SetGlobal("GaelanMove","GLOBAL",4)
~ GOTO 22
  IF ~~ THEN REPLY #59430 /* ~I'm in a hurry. I've got to hunt for a mage called Irenicus.~ */ DO ~SetGlobal("GaelanMove","GLOBAL",4)
~ GOTO 22
  IF ~~ THEN REPLY #59431 /* ~Don't dawdle. I have to find Imoen and make sure she's all right.~ */ DO ~SetGlobal("GaelanMove","GLOBAL",4)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1 21.2 21.3
  SAY #20929 /* ~Aye, I'll be doing that as quick as ye blink. I tell ye straight that I know a powerful group that can be helping ye. They can be findin' the wizard and the young woman both, they can.~ [GAELEN27] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #20863 /* ~But they can be doin' far better than the tellin', my friend. They can also effect the rescue of your lass to boot.~ [GAELEN28] */
  IF ~~ THEN REPLY #20930 /* ~They can rescue Imoen? Of course I'm interested!~ */ GOTO 24
  IF ~~ THEN REPLY #20931 /* ~I've little fondness for her, but I probably should get Imoen back.~ */ GOTO 24
  IF ~~ THEN REPLY #20933 /* ~Just what is this organization, anyway?~ */ GOTO 25
  IF ~~ THEN REPLY #59432 /* ~The mage named Irenicus is my main concern.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1 23.3
  SAY #20934 /* ~Ah, good, but you should know that it requires my friends to cross the Cowled Wizards. Not something ye would be able to do on yer own. Tsk.~ */
  IF ~~ THEN REPLY #20936 /* ~I see. And what might this sort of help cost me?~ */ GOTO 26
  IF ~~ THEN REPLY #20937 /* ~All I need is to know where she is. I can handle the rest on my own.~ */ GOTO 27
  IF ~~ THEN REPLY #48034 /* ~Who is this group, exactly?~ */ GOTO 25
  IF ~~ THEN REPLY #59434 /* ~As soon as I find out where Irenicus is I can take care of everything on my own.~ */ GOTO 27
END

IF ~~ THEN BEGIN 25 // from: 23.2 24.2
  SAY #20940 /* ~This I cannot tell ye. Rest ye fine that they be willin' to help... and havin' enough power to challenge the Cowled Wizards. That all ye be needin' to know.~ */
  IF ~~ THEN REPLY #20941 /* ~I see. And how much might such assistance cost me?~ */ GOTO 26
  IF ~~ THEN REPLY #20942 /* ~All I need is to know where Imoen is. I can handle the rest myself.~ */ GOTO 27
  IF ~~ THEN REPLY #59441 /* ~As soon as I find out where Irenicus is I can take care of everything on my own.~ */ GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 24.0 25.0 27.0 41.0
  SAY #20944 /* ~It may seem to be costly, but think of the danger in crossin' the Cowled Wizards. A fair price, if ye think about it. It be 20,000 gold pieces for their help.~ */
  IF ~~ THEN REPLY #20945 /* ~20,000 gold pieces! That's an outrageous sum!~ */ UNSOLVED_JOURNAL #96385 /* ~To find Irenicus and Imoen, I must enlist the help of Gaelan Bayle's allies, but first I must raise the ridiculous sum of 20,000 gp. I don't know who these allies are or how they might help, but it seems I have no other choice. Gaelan suggested visiting the Copper Coronet and seeing if anyone needs the help of an adventurer.

When I have the money, I am to return to Gaelan's house in the slums.~ */ GOTO 29
  IF ~~ THEN REPLY #20946 /* ~Is there no way to lower the cost?~ */ UNSOLVED_JOURNAL #96385 /* ~To find Irenicus and Imoen, I must enlist the help of Gaelan Bayle's allies, but first I must raise the ridiculous sum of 20,000 gp. I don't know who these allies are or how they might help, but it seems I have no other choice. Gaelan suggested visiting the Copper Coronet and seeing if anyone needs the help of an adventurer.

When I have the money, I am to return to Gaelan's house in the slums.~ */ GOTO 30
  IF ~~ THEN REPLY #20947 /* ~All I need to know is where Imoen is. I can handle the rest on my own.~ */ UNSOLVED_JOURNAL #96385 /* ~To find Irenicus and Imoen, I must enlist the help of Gaelan Bayle's allies, but first I must raise the ridiculous sum of 20,000 gp. I don't know who these allies are or how they might help, but it seems I have no other choice. Gaelan suggested visiting the Copper Coronet and seeing if anyone needs the help of an adventurer.

When I have the money, I am to return to Gaelan's house in the slums.~ */ GOTO 27
  IF ~PartyGoldGT(19999)
~ THEN REPLY #20948 /* ~Very well, here it is.~ */ DO ~AddXPObject(Player1,45000)
AddXPObject(Player2,45000)
AddXPObject(Player3,45000)
AddXPObject(Player4,45000)
AddXPObject(Player5,45000)
AddXPObject(Player6,45000)
TakePartyGold(20000)
DestroyGold(20000)
~ UNSOLVED_JOURNAL #96385 /* ~To find Irenicus and Imoen, I must enlist the help of Gaelan Bayle's allies, but first I must raise the ridiculous sum of 20,000 gp. I don't know who these allies are or how they might help, but it seems I have no other choice. Gaelan suggested visiting the Copper Coronet and seeing if anyone needs the help of an adventurer.

When I have the money, I am to return to Gaelan's house in the slums.~ */ GOTO 31
  IF ~PartyGoldLT(20000)
~ THEN REPLY #20949 /* ~I don't have that much money... how am I supposed to raise such a fare?~ */ UNSOLVED_JOURNAL #96385 /* ~To find Irenicus and Imoen, I must enlist the help of Gaelan Bayle's allies, but first I must raise the ridiculous sum of 20,000 gp. I don't know who these allies are or how they might help, but it seems I have no other choice. Gaelan suggested visiting the Copper Coronet and seeing if anyone needs the help of an adventurer.

When I have the money, I am to return to Gaelan's house in the slums.~ */ GOTO 32
  IF ~~ THEN REPLY #59442 /* ~As soon as I find out where Irenicus is I can take care of everything on my own.~ */ UNSOLVED_JOURNAL #96385 /* ~To find Irenicus and Imoen, I must enlist the help of Gaelan Bayle's allies, but first I must raise the ridiculous sum of 20,000 gp. I don't know who these allies are or how they might help, but it seems I have no other choice. Gaelan suggested visiting the Copper Coronet and seeing if anyone needs the help of an adventurer.

When I have the money, I am to return to Gaelan's house in the slums.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 24.1 24.3 25.1 25.2 26.2 26.5 29.1 29.4 30.1 30.5 33.2 33.6 41.1
  SAY #20951 /* ~Ye might think this, but I be tellin' it isn't true. Without my organization, there be nothing ye could do. Choose, then, if ye be wanting their help or nay.~ */
  IF ~~ THEN REPLY #20954 /* ~How much is this "help" going to cost me?~ */ GOTO 26
  IF ~~ THEN REPLY #20955 /* ~Very well. I do want their help in rescuing Imoen, then.~ */ GOTO 33
END

IF ~~ THEN BEGIN 28 // from: 41.3
  SAY #20958 /* ~If that be what ye truly wantin', then I canna be faultin' ye. I shall remain here, however, awaitin' when ye be changing yer mind.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 26.0 30.0 33.0
  SAY #20959 /* ~Outrageous, is it? 'Tis a lot, but ye ask me friends to go against the wishes of th' Cowled Wizards. I told ye it not be a thing to be done lightly.~ */
  IF ~~ THEN REPLY #20960 /* ~Is there no way to lower the cost?~ */ GOTO 30
  IF ~~ THEN REPLY #20962 /* ~Just tell me where Imoen is, then, and I'll handle the rest on my own.~ */ GOTO 27
  IF ~  PartyGoldGT(19999)
~ THEN REPLY #20966 /* ~I see. Well, here it is then.~ */ DO ~AddXPObject(Player1,45000)
AddXPObject(Player2,45000)
AddXPObject(Player3,45000)
AddXPObject(Player4,45000)
AddXPObject(Player5,45000)
AddXPObject(Player6,45000)
TakePartyGold(20000)
DestroyGold(20000)
~ GOTO 31
  IF ~  PartyGoldLT(20000)
~ THEN REPLY #20968 /* ~I do not have that much money... how am I supposed to raise it?~ */ GOTO 32
  IF ~~ THEN REPLY #59444 /* ~All I need to know is where Irenicus is. I'll take it from there.~ */ GOTO 27
END

IF ~~ THEN BEGIN 30 // from: 26.1 29.0 33.1
  SAY #20970 /* ~None. It be 20,000 gp or me friends canna be helping ye.~ */
  IF ~~ THEN REPLY #20971 /* ~Well, I think it is an outrageous amount!~ */ GOTO 29
  IF ~~ THEN REPLY #20972 /* ~Just tell me where Imoen is, then, and I'll handle the rest on my own.~ */ GOTO 27
  IF ~PartyGoldGT(19999)
~ THEN REPLY #20977 /* ~I see. Well, here it is then.~ */ DO ~AddXPObject(Player1,45000)
AddXPObject(Player2,45000)
AddXPObject(Player3,45000)
AddXPObject(Player4,45000)
AddXPObject(Player5,45000)
AddXPObject(Player6,45000)
TakePartyGold(20000)
DestroyGold(20000)
~ GOTO 31
  IF ~PartyGoldLT(20000)
~ THEN REPLY #20979 /* ~I do not have that much... how am I supposed to raise such an amount?~ */ GOTO 32
  IF ~~ THEN REPLY #48047 /* ~It's too much to ask when I don't even know who will be getting it.~ */ GOTO 74
  IF ~~ THEN REPLY #59446 /* ~I just need to know where Irenicus is. I'll take it from there.~ */ GOTO 27
END

IF ~~ THEN BEGIN 31 // from: 26.3 29.2 30.2 33.3
  SAY #20981 /* ~Ah! Ye be havin' it, already, does ye? A great an' good thing it is. I will tell ye of the man who can be helpin' ye.~ [GAELEN31] */
  IF ~~ THEN DO ~EraseJournalEntry(96385)
AddJournalEntry(96385,QUEST_DONE)
AddJournalEntry(96437,QUEST)
IncrementChapter("")
SetGlobal("ShadowWork","GLOBAL",1)
SetGlobal("WorkingForAran","GLOBAL",1)
~ GOTO 53
END

IF ~~ THEN BEGIN 32 // from: 26.4 29.3 30.3 33.4
  SAY #20982 /* ~I am sure ye have spent as much in the past and will again. Surely there be work in the city for ye. Or perhaps some of yer expensive goods to sell?~ */
  IF ~~ THEN REPLY #20987 /* ~Where can I sell some goods?~ */ GOTO 38
  IF ~~ THEN REPLY #20988 /* ~Very well, I'll be back with the money.~ */ GOTO 39
  IF ~~ THEN REPLY #48036 /* ~It's too much to ask when I don't even know who will be getting it.~ */ GOTO 74
END

IF ~~ THEN BEGIN 33 // from: 27.1 41.2
  SAY #20990 /* ~Ye has the 20,000 gold pieces as a payment for it, then?~ */
  IF ~~ THEN REPLY #20991 /* ~20,000 gold pieces! That's an outrageous sum!~ */ GOTO 29
  IF ~~ THEN REPLY #20992 /* ~Is there no way to lower the cost?~ */ GOTO 30
  IF ~~ THEN REPLY #20993 /* ~All I need to know is where Imoen is. I can handle the rest on my own.~ */ GOTO 27
  IF ~PartyGoldGT(19999)
~ THEN REPLY #20994 /* ~Very well, here it is.~ */ DO ~AddXPObject(Player1,45000)
AddXPObject(Player2,45000)
AddXPObject(Player3,45000)
AddXPObject(Player4,45000)
AddXPObject(Player5,45000)
AddXPObject(Player6,45000)
TakePartyGold(20000)
DestroyGold(20000)
~ GOTO 31
  IF ~PartyGoldLT(20000)
~ THEN REPLY #20995 /* ~I don't have that much... how am I supposed to raise such a fare?~ */ GOTO 32
  IF ~~ THEN REPLY #20996 /* ~It's too much to ask when I don't even know who will be getting it.~ */ GOTO 74
  IF ~~ THEN REPLY #59570 /* ~I just need to know where Irenicus is. I'll take it from there.~ */ GOTO 27
END

IF ~~ THEN BEGIN 34 // from:
  SAY #20974 /* ~I know of a bare few things, me <PRO_LADYLORD>, but I be thinkin' these may earn you some quick coin if ye be willing.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #20997 /* ~When I was last in the Copper Coronet, I remember a man tellin' of trouble in Trademeet. Perhaps ye should speak to the boy if ye have nae already.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #20998 /* ~Come to thinkin' of it, there's always work in the Coronet for those seekin' adventure and mercenary work of one kind or another. Ask about there.~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #20999 /* ~Other than that, there's always be a bit o' intrigue with the thieves near the Docks District. Perhaps try hirin' yourself out to one of the guilds.~ */
  IF ~~ THEN REPLY #21000 /* ~You mentioned selling some of my goods... Where is a good place to do it?~ */ GOTO 38
  IF ~~ THEN REPLY #21001 /* ~Very well, I'll be back with the coin.~ */ GOTO 39
  IF ~~ THEN REPLY #21002 /* ~Never mind, I'll look for aid elsewhere.~ */ GOTO 40
  IF ~~ THEN REPLY #48039 /* ~It's too much to ask when I don't even know who will be getting it.~ */ GOTO 74
END

IF ~~ THEN BEGIN 38 // from: 32.0 37.0 75.0
  SAY #21003 /* ~Coo! There be many places to sell as well as buy. Arledrian upstairs is as good as any. He may have a few items you need as well, I think.~ */
  IF ~~ THEN REPLY #21005 /* ~Very well, I'll be back with the money.~ */ GOTO 39
  IF ~~ THEN REPLY #21006 /* ~Is there no help to be found elsewhere?~ */ GOTO 40
  IF ~~ THEN REPLY #48040 /* ~That seems like quite a lot to spend on people unknown to me.~ */ GOTO 74
END

IF ~~ THEN BEGIN 39 // from: 32.1 37.1 38.0 75.1
  SAY #21007 /* ~Aye, I'll wait for it.~ */
  IF ~~ THEN GOTO 70
END

IF ~~ THEN BEGIN 40 // from: 37.2 38.1 75.2
  SAY #21008 /* ~There be no aid elsewhere. Raise the coin or nay, ye'll come back, and I'll be waitin'. Ye may want to speak to Arledrian upstairs, to help ye out. Good luck.~ */
  IF ~~ THEN GOTO 70
END

IF ~Global("ShadowWork","GLOBAL",0)
Global("Linvail","GLOBAL",0)
~ THEN BEGIN 41 // from:
  SAY #21009 /* ~Good business to ye once again, me <PRO_LADYLORD>. I trust that ye have been changing yer mind, aye?~ */
  IF ~~ THEN REPLY #21010 /* ~I would like to know how much aid from your friends will cost me.~ */ GOTO 26
  IF ~~ THEN REPLY #21011 /* ~I would prefer it if you just told me where Imoen was. I can handle the rest.~ */ GOTO 27
  IF ~~ THEN REPLY #21012 /* ~Yes, I have changed my mind. I would like your help.~ */ GOTO 33
  IF ~~ THEN REPLY #21013 /* ~No, I haven't. Excuse me.~ */ GOTO 28
END

IF ~Global("Linvail","GLOBAL",0)
Global("ShadowWork","GLOBAL",1)
PartyGoldLT(5000)
Global("BodiWork","GLOBAL",0)
~ THEN BEGIN 42 // from:
  SAY #21014 /* ~Coo! 'Tis grand to be seeing ye again, my friend <CHARNAME>. Ye have barely begun to put together yer coin, though... is there aught that ye be needin' help with?~ */
  IF ~~ THEN REPLY #21015 /* ~I need more help finding work. Do you know of anything?~ */ GOTO 43
  IF ~~ THEN REPLY #21016 /* ~No, thanks, I'll be back.~ */ GOTO 48
  IF ~Global("ImTooSexyForThisBrus","GLOBAL",1)
~ THEN REPLY #49835 /* ~Brus mentioned that you had a new deal to offer. What is it?~ */ GOTO 84
END

IF ~~ THEN BEGIN 43 // from: 42.0 49.0 50.0 60.0
  SAY #21017 /* ~Hm. I can scarce be thinking of more than I have already told ye, me <PRO_LADYLORD>. There are a few places one can be going to find work, I do think.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #21018 /* ~Are ye sure ye tried the Copper Coronet? I remember a boy from Umar Hills looking for help, and a messenger from Trademeet as well. There are others, surely.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #21019 /* ~I remember seeing a girl named Nalia too... she be lookin' for mercenaries to aid her. If ye have not helped her, I think she be at the Copper Coronet too.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #21020 /* ~The churches need aid too, they do. Sometimes they work against each other, an' with this strange Unseeing Eye business, they may need aid there too, aye?~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #21021 /* ~I can be thinking of naught else, me <PRO_LADYLORD>. I am sure there must be work for an adventurer such as ye. Best be on it as well. Good business to ye.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 48 // from: 42.1 49.1 50.1
  SAY #21022 /* ~As ye be wishing, I'll wait here for ye.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Linvail","GLOBAL",0)
Global("ShadowWork","GLOBAL",1)
PartyGoldGT(4999)
PartyGoldLT(15000)
Global("BodiWork","GLOBAL",0)
~ THEN BEGIN 49 // from:
  SAY #21023 /* ~Greetings to ye, me <PRO_LADYLORD>. I see ye're a fair way into gatherin' the fee for me friends, aye? A good thing, too. Is there somethin' that ye be needin'?~ */
  IF ~~ THEN REPLY #21024 /* ~I need more help finding work. Do you know of anything?~ */ GOTO 43
  IF ~~ THEN REPLY #21025 /* ~I don't think so. I'll be on my way.~ */ GOTO 48
  IF ~Global("ImTooSexyForThisBrus","GLOBAL",1)
~ THEN REPLY #49836 /* ~Brus mentioned that you had a new deal to offer. What is it?~ */ GOTO 84
END

IF ~~ THEN BEGIN 50 // from:
  SAY #21029 /* ~Coo! I see ye're almost there, but not quite, aye? Is there somethin' that ye needed from me?~ */
  IF ~~ THEN REPLY #21030 /* ~I need more help finding work. Do you know of anything?~ */ GOTO 43
  IF ~~ THEN REPLY #21031 /* ~I don't think so. I'll be on my way.~ */ GOTO 48
END

IF ~Global("Linvail","GLOBAL",0)
Global("ShadowWork","GLOBAL",1)
PartyGoldGT(14999)
Global("BodiWork","GLOBAL",0)
~ THEN BEGIN 51 // from: 60.1 61.1
  SAY #21032 /* ~Coo! Ye be already above 15,000 and need go no further. My masters changed their hearts, and they will accept 15,000 alone. It is a competitive rate, I think.~ */
  IF ~~ THEN REPLY #21033 /* ~Yes, here you go.~ */ DO ~EraseJournalEntry(96385)
AddJournalEntry(96385,QUEST_DONE)
AddJournalEntry(96437,QUEST)
EraseJournalEntry(34183)
EraseJournalEntry(34187)
AddXPObject(Player1,45000)
AddXPObject(Player2,45000)
AddXPObject(Player3,45000)
AddXPObject(Player4,45000)
AddXPObject(Player5,45000)
AddXPObject(Player6,45000)
TakePartyGold(15000)
DestroyGold(15000)
SetGlobal("WorkingForAran","GLOBAL",1)
~ SOLVED_JOURNAL #47537 /* ~Collect the fee for Gaelan Bayle

I have given Gaelan Bayle the gold he asked for, and in return he has given me a key which will admit me to see the head of the Athkatlan Shadow Thieves. I am to go to the thieves' guild, it seems, and use the key on a secret entrance which is immediately to the right as I enter. ~ */ GOTO 53
  IF ~~ THEN REPLY #21034 /* ~No, I'm not ready to go just yet. I'll be back.~ */ GOTO 52
  IF ~Global("ImTooSexyForThisBrus","GLOBAL",1)
~ THEN REPLY #49838 /* ~Brus mentioned a new deal. Is that the change he spoke of? ~ */ GOTO 84
END

IF ~~ THEN BEGIN 52 // from: 51.1 60.3 86.1
  SAY #21035 /* ~Well, as ye wishes. I can be standing here a bit longer, I can.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 53 // from: 31.0 51.0 86.0
  SAY #21036 /* ~Very good. Just so you be knowing, you be goin' to the Shadowmaster, Aran Linvail. Step carefully, me <PRO_LADYLORD>; the Shadowmaster does not suffer fools gladly.~ [GAELEN32] */
  IF ~~ THEN GOTO 65
END

IF ~Global("TalkedToBodi","GLOBAL",1)
Global("Linvail","GLOBAL",0)~ THEN BEGIN 54 // from:
  SAY #21037 /* ~Ye've been seen with dangerous folk... dangerous folk indeed. I be asking ye a question, and ye be answerin' it truthfully or be sufferin' the consequences.~ [GAELEN30] */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #21038 /* ~This person ye was seen with... have ye joined forces with her?~ */
  IF ~Global("BodiWork","GLOBAL",1)
~ THEN REPLY #21039 /* ~Yes, I have.~ */ GOTO 56
  IF ~Global("BodiWork","GLOBAL",0)
~ THEN REPLY #21040 /* ~Yes, I have.~ */ GOTO 58
  IF ~Global("BodiWork","GLOBAL",1)
~ THEN REPLY #21041 /* ~No, I haven't.~ */ GOTO 57
  IF ~Global("BodiWork","GLOBAL",0)
~ THEN REPLY #21042 /* ~No, I haven't.~ */ GOTO 59
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #21043 /* ~Well, then. Learn what happens to fools who double-cross the Shadow Thieves!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 57 // from: 55.2
  SAY #21044 /* ~Liar! Ye were a fool to return here, and even more a fool to double-cross the Shadow Thieves!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 58 // from: 55.1
  SAY #21045 /* ~Eh? I have a spell here that be saying that ye be lying. This is no time to be tellin' Gaelan jokes, me <PRO_LADYLORD>. No time indeed!~ */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 59 // from: 55.3
  SAY #21046 /* ~Coo! Good! It is good to be seeing that there are those who tell the truth, even here in this city, aye?~ */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 58.0 59.0
  SAY #21047 /* ~I am satisfied that ye have not joined the wench. Be wary o' her, me <PRO_LADYLORD>. She's a dangerous one. Is there somethin' that ye be needin' then, aye?~ */
  IF ~PartyGoldLT(20000)
~ THEN REPLY #21050 /* ~I need more help finding work. Do you know of anything?~ */ GOTO 43
  IF ~PartyGoldGT(19999)
~ THEN REPLY #21051 /* ~I have the money now.~ */ GOTO 51
  IF ~~ THEN REPLY #21053 /* ~Bodhi said the Shadow Thieves are behind the "assistance" you give. Is it true?~ */ GOTO 64
  IF ~PartyGoldLT(20000)
~ THEN REPLY #21052 /* ~No, not right now. I shall return.~ */ GOTO 52
END

IF ~~ THEN BEGIN 61 // from:
  SAY #21054 /* ~Either ye wants the help or ye don't. There is nothing else in Athkatla that can be helping ye. So does ye have the coin to pay for our help or nay?~ */
  IF ~~ THEN REPLY #21055 /* ~No, I don't have the fee right now.~ */ GOTO 62
  IF ~~ THEN REPLY #21056 /* ~Yes, I do.~ */ GOTO 51
  IF ~~ THEN REPLY #21057 /* ~I've no interest in working with the Shadow Thieves!~ */ GOTO 63
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #21058 /* ~Well, ye'll receive help nowhere else. I'll be waitin' here until ye does have the fee then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 63 // from: 61.2
  SAY #21059 /* ~As ye wish, but the witch will nae take ye, I reckon, and there's no help elsewhere. I shall be sittin' here until ye change yer mind and collects the fee, aye?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 64 // from: 60.2
  SAY #33211 /* ~It is, me <LADYLORD>... 'tis something I thought ye'd have put together yeself. The Shadow Thieves work in secret, ye understand... 'tis nothing personal.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 65 // from: 53.0
  SAY #36461 /* ~Here, a key to the Shadowmaster. Find the secret door on the first level of the Shadow Thieves' guild in the docks, an orange brick building west of the area entrance.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0 87.0
  SAY #36462 /* ~Remember, it's northwest in the Docks District. As unlikely as it seems, the Shadow Thieves will prove to be the least of all evils you will encounter.~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Edwin")~ THEN DO ~SetGlobal("Linvail","GLOBAL",1)
GiveItem("MISC4S",[PC])~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("Linvail","GLOBAL",1)
GiveItem("MISC4S",[PC])~ EXTERN ~KELDORJ~ 141
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Yoshimo")~ THEN DO ~SetGlobal("Linvail","GLOBAL",1)
GiveItem("MISC4S",[PC])~ EXTERN ~YOSHJ~ 61
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Yoshimo")
IsValidForPartyDialog("Jaheira")~ THEN DO ~SetGlobal("Linvail","GLOBAL",1)
GiveItem("MISC4S",[PC])~ EXTERN ~JAHEIRAJ~ 385
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Anomen")~ THEN DO ~SetGlobal("Linvail","GLOBAL",1)
GiveItem("MISC4S",[PC])~ EXTERN ~ANOMENJ~ 212
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Edwin")~ THEN DO ~SetGlobal("Linvail","GLOBAL",1)
GiveItem("MISC4S",[PC])~ EXTERN ~EDWINJ~ 64
  IF ~Global("OH_gaelan","GLOBAL",0)
IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OH_gaelan","GLOBAL",1)
SetGlobal("Linvail","GLOBAL",1)
GiveItem("MISC4S",[PC])~ EXTERN ~NEERAJ~ 129
  IF ~Global("OH_gaelan","GLOBAL",0)
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OH_gaelan","GLOBAL",1)
SetGlobal("Linvail","GLOBAL",1)
GiveItem("MISC4S",[PC])~ EXTERN ~HEXXATJ~ 602
  IF ~Global("OH_gaelan","GLOBAL",0)
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OH_gaelan","GLOBAL",1)
SetGlobal("Linvail","GLOBAL",1)
GiveItem("MISC4S",[PC])~ EXTERN ~RASAADJ~ 785
END

IF ~Global("Linvail","GLOBAL",1)~ THEN BEGIN 67 // from:
  SAY #36463 /* ~Now, there's no reason for ye t' be hangin' around me here. Ye has business with the Shadowmaster, and ye've paid for it well.~ */
  IF ~Global("TalkedLinvail","GLOBAL",0)~ THEN GOTO 68
  IF ~Global("TalkedLinvail","GLOBAL",1)~ THEN GOTO 69
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #36464 /* ~As I said, the secret door ye're lookin' for is in a closet just to the right o' the door when ye enters the Shadow Thieves' guild. Use the key to open it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 69 // from: 67.1
  SAY #36465 /* ~Me, my business with ye is done. I hope ye finds wot ye're lookin' for. A pearl to ye, m'<LADYLORD>.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 70 // from: 39.0 40.0
  SAY #47107 /* ~Brus'll be waiting for ye outside. He's me nephew, an' he'll show you to the Copper Coronet. Ye'll find work easily enough there, ye will.~ */
  IF ~  OR(8)
Class(Player1,FIGHTER)
Class(Player1,FIGHTER_MAGE)
Class(Player1,FIGHTER_CLERIC)
Class(Player1,FIGHTER_THIEF)
Class(Player1,FIGHTER_MAGE_THIEF)
Class(Player1,FIGHTER_DRUID)
Class(Player1,FIGHTER_MAGE_CLERIC)
Kit(Player1,Blackguard)
~ THEN GOTO 76
  IF ~OR(3)
Class(Player1,THIEF)
Class(Player1,MAGE_THIEF)
Class(Player1,CLERIC_THIEF)~ THEN GOTO 77
  IF ~OR(2)
Class(Player1,MAGE)
Class(Player1,CLERIC_MAGE)~ THEN GOTO 78
  IF ~OR(2)
Class(Player1,CLERIC)
Class(Player1,CLERIC_RANGER)~ THEN GOTO 79
  IF ~  !Kit(Player1,Blackguard)
Class(Player1,PALADIN)~ THEN GOTO 80
  IF ~Class(Player1,RANGER)~ THEN GOTO 81
  IF ~Class(Player1,BARD)~ THEN GOTO 82
  IF ~Class(Player1,DRUID)~ THEN GOTO 83
END

IF ~~ THEN BEGIN 71 // from: 76.0 77.0 78.0 79.0 80.0 81.0 82.0 83.0
  SAY #47108 /* ~Fare ye well, then... an' give me greetings to Lehtinan if ye happens by 'im, heh...~ */
  IF ~~ THEN DO ~IncrementChapter("")
SetGlobal("ShadowWork","GLOBAL",1)
SetGlobal("BrusShow2","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 72 // from: 3.0 6.2 8.2 10.2
  SAY #48024 /* ~ 'Tis not a pestering that I wish. I merely thought you might be an inquisitive sort. My sources said as much, and they are seldom wrong.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #48027 /* ~Am I wrong, thinking you might want some particulars about the town? Or about why certain things happen as they do? Or how to find lost friends and enemies?~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 74 // from: 30.4 32.2 33.5 37.3 38.2
  SAY #48038 /* ~You might think so, but the offer I make is good whether you act on it now or not. You will come to see the reasonable nature of it, I am sure.~ */
  IF ~!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")~ THEN GOTO 75
  IF ~IsValidForPartyDialog("Yoshimo")~ THEN EXTERN ~YOSHJ~ 60
  IF ~!IsValidForPartyDialog("Yoshimo")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 384
  IF ~!IsValidForPartyDialog("Yoshimo")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 114
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #48041 /* ~Spend not a coin now, then. Seek your fortune about the town, but remember that here is where your help is. Strangers are not always to be feared. ~ */
  IF ~~ THEN REPLY #48043 /* ~You mentioned selling some of my goods... Where is a good place to do it?~ */ GOTO 38
  IF ~~ THEN REPLY #48044 /* ~Very well, I'll be back with the money.~ */ GOTO 39
  IF ~~ THEN REPLY #48046 /* ~Is there no help to be found elsewhere?~ */ GOTO 40
END

IF ~~ THEN BEGIN 76 // from: 70.0
  SAY #48049 /* ~There was a girl in the Copper Coronet by the name of Nalia. She might have some work for a fighting <PRO_MANWOMAN> like yourself.~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 77 // from: 70.1
  SAY #48050 /* ~You should try Renal Bloodscalp for some employment. He's 'round the docks in the Shadow Thieves' guild building. Tell them I sent you.~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 78 // from: 70.2
  SAY #48051 /* ~There was some fellow named Madeen looking for adventurers. Don't know much about him, but he's at the Government District if you're interested.~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 79 // from: 70.3
  SAY #48052 /* ~You might try the Temple District if you are looking for employment. A <PRO_MANWOMAN> of faith like yourself could do well there.~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 80 // from: 70.4
  SAY #48053 /* ~There might be employment for you in the Copper Coronet. A Lord Jierdan was inquiring about you, I think.~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 81 // from: 70.5
  SAY #48054 /* ~If you need work, I remember a boy from the Umar Hills looking for help. I think he was wandering the central park of the Government District.~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 82 // from: 70.6
  SAY #48055 /* ~I'd check the Five Flagons in the Bridge District if you are looking for bardic work. There's a playhouse downstairs. ~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 83 // from: 70.7
  SAY #48056 /* ~You may want to head south of Trademeet. I hear there is a druid grove down that way. Talk to Flydian in the City Gates District.~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 84 // from: 42.2 49.2 51.2
  SAY #49839 /* ~Aye, 15,000 gold. They wish to speed proceedings along, for your benefit and theirs. They want to keep the relationship with you as friendly as possible.~ */
  IF ~PartyGoldLT(15000)
~ THEN GOTO 85
  IF ~PartyGoldGT(14999)
~ THEN GOTO 86
END

IF ~~ THEN BEGIN 85 // from: 84.0
  SAY #49841 /* ~So ye be sure to return when you've the full 15,000. We can be good friends, the lot of us. We're on the same side in this, whether ye know it or not.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 86 // from: 84.1
  SAY #49842 /* ~So there is the final tally. Are you happy with the price? We are certainly the least offensive ally you could choose in this matter.~ */
  IF ~~ THEN REPLY #49844 /* ~I'll pay the 15,000 right now.~ */ DO ~EraseJournalEntry(96385)
AddJournalEntry(96385,QUEST_DONE)
AddJournalEntry(96437,QUEST)
EraseJournalEntry(34183)
EraseJournalEntry(34187)
AddXPObject(Player1,45000)
AddXPObject(Player2,45000)
AddXPObject(Player3,45000)
AddXPObject(Player4,45000)
AddXPObject(Player5,45000)
AddXPObject(Player6,45000)
TakePartyGold(15000)
DestroyGold(15000)
SetGlobal("WorkingForAran","GLOBAL",1)
~ SOLVED_JOURNAL #47537 /* ~Collect the fee for Gaelan Bayle

I have given Gaelan Bayle the gold he asked for, and in return he has given me a key which will admit me to see the head of the Athkatlan Shadow Thieves. I am to go to the thieves' guild, it seems, and use the key on a secret entrance which is immediately to the right as I enter. ~ */ GOTO 53
  IF ~~ THEN REPLY #49845 /* ~I'm not ready to do this yet. ~ */ GOTO 52
END

IF ~~ THEN BEGIN 87 // from: 88.0
  SAY #58129 /* ~Don't be looking at me funny; I've done what I promised. Yes, I'm a Shadow Thief, but as Aran Linvail will tell you, we are on the same side in this matter.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 88 // from:
  SAY #58130 /* ~The door will be found in a closet... immediately to the right of the guild's door as ye enters. Go, then—Aran Linvail will be expecting ye.~ [GAELEN34] */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 89 // from:
  SAY #58131 /* ~This invisible ring cannot be removed from its owner. ~ */
  IF ~~ THEN EXIT
END
