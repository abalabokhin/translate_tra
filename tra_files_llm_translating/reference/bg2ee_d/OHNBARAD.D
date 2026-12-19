// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNBARAD.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNBARAD~

IF ~  AreaCheck("OH6300")
GlobalLT("OHNSUB11","OH6300",2)
~ THEN BEGIN 0 // from:
  SAY #93120 /* ~Me cats... I must see them! Let me out, <CHARNAME>! Let me out!~ [OH93120] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6300")
Global("OHNSUB11","OH6300",2)
GlobalGT("ohn_barad_plot","GLOBAL",2)
~ THEN BEGIN 1 // from:
  SAY #93123 /* ~Me cats! Me cats need me! How long has it been since they were fed?! I need to get back to the Hidden Refuge NOW.~ [OH93123] */
  IF ~~ THEN DO ~IncrementGlobal("OHN_WM_FREED","GLOBAL",1)
AddexperienceParty(5000)
FadeFromColor([30.0],0)
MoveBetweenAreas("OH6200",[895.660],SEE)
~ EXIT
END

IF ~  AreaCheck("OH6300")
Global("OHNSUB11","OH6300",2)
GlobalLT("ohn_barad_plot","GLOBAL",3)
~ THEN BEGIN 2 // from:
  SAY #93124 /* ~My... cats. I'm never going to see them again, am I? They wouldn't... know me anyway. Not after all I've been through... I... ~ [OH93124] */
  IF ~~ THEN DO ~Kill(Myself)
~ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_barad_plot","global",0)
~ THEN BEGIN 3 // from:
  SAY #87997 /* ~Wh-what? Oh. Greetings.~ [OH87997] */
  IF ~~ THEN REPLY #87998 /* ~What's wrong? You seem to be looking for something.~ */ DO ~SetGlobal("ohn_barad_plot","global",1)
~ GOTO 4
  IF ~~ THEN REPLY #88000 /* ~Greetings. I have some questions for you.~ */ GOTO 5
  IF ~~ THEN REPLY #88001 /* ~Sorry to bother you. I must be going.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0 5.1
  SAY #88002 /* ~Looking? Yes, I am looking for something. Somebody, in fact. Somebodies, to be most accurate of all: Abby, Connie, Alter, Divine, Chanticleer, Eevo, Lucy, and Nector. Seen them about?~ [OH88002] */
  IF ~~ THEN REPLY #88004 /* ~These people are your friends? They are lost?~ */ GOTO 7
  IF ~~ THEN REPLY #88005 /* ~No, I've not met any people with those names.~ */ GOTO 7
  IF ~~ THEN REPLY #88007 /* ~No. Sorry to bother you, but I must go.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #88008 /* ~Sorry, I have too many questions to deal with at the moment. Questions like... Why did they leave? Why won't they come back? What did I do wrong? It was my magic, wasn't it? Oh, WHERE ARE THEY?~ [OH88008] */
  IF ~~ THEN REPLY #88010 /* ~Who are you talking about?~ */ DO ~SetGlobal("ohn_barad_plot","global",1)
~ GOTO 6
  IF ~~ THEN REPLY #88011 /* ~I'm sorry, are you looking for something?~ */ DO ~SetGlobal("ohn_barad_plot","global",1)
~ GOTO 4
  IF ~~ THEN REPLY #88013 /* ~Sorry to bother you. I must be going.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #88015 /* ~Abby, Connie, Alter, Divine, Chanticleer, Eevo, Lucy, and Nector, of course. Who do you THINK I was talking about?~ [OH88015] */
  IF ~~ THEN REPLY #88017 /* ~These people are your friends?~ */ GOTO 7
  IF ~~ THEN REPLY #88018 /* ~You're right, it should have been very clear to me.~ */ GOTO 9
  IF ~~ THEN REPLY #88013 /* ~Sorry to bother you. I must be going.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0 4.1 6.0 14.0
  SAY #88020 /* ~They aren't PEOPLE! They're very different from people. They're wise and fast, beautiful, soft, and agile.~ [OH88020] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 9.0
  SAY #88022 /* ~My cats. My sweet little babies.~ [OH88022] */
  IF ~~ THEN REPLY #88024 /* ~You're missing your cats? Perhaps I can do something. Tell me more about you.~ */ GOTO 10
  IF ~~ THEN REPLY #88026 /* ~I'm sorry to hear you've lost track of your cats. What happened?~ */ GOTO 12
  IF ~~ THEN REPLY #88028 /* ~I see. Well, I should be going. Good luck to you.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 6.1 14.1
  SAY #88030 /* ~Insolent mockery! They never talked to me that way, did they? They were too polite for that—not to mention wise, fast, beautiful, soft, and agile.~ [OH88030] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 8.0 12.0
  SAY #88031 /* ~Argh. I'm Barad Ding. Me father was Barbauld Ding. Me mother was Esmera Ding, née Dang. Born and raised in Amn, discovered my wild magic at the age of thirty-three, employed for forty-two years as a tax clerk in the Government District, great dislike for rhubarb. Most importantly: MY CATS ARE MISSING.~ [OH88031] */
  IF ~~ THEN REPLY #88032 /* ~Thank you. Now, what happened?~ */ GOTO 12
  IF ~~ THEN REPLY #88033 /* ~Very well. What can I do to aid you?~ */ GOTO 13
  IF ~~ THEN REPLY #88035 /* ~Never mind. I should be going.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 8.2 10.2 12.2
  SAY #88037 /* ~Wait, wait! Sorry if I was rude earlier! Help me—if you happen to pass through the Wild Forest—and you'll have to, yes?—please keep an eye out for them. There are eight. Just take this food and lure them to you. If you bring all eight back, I'll give you a reward.~ [OH88037] */
  IF ~~ THEN REPLY #88039 /* ~Very well. Goodbye, Barad.~ */ DO ~SetGlobal("ohn_barad_plot","global",2)
AddJournalEntry(94453,QUEST)
GiveItemCreate("ohnfood",Player1,10,0,0)
~ EXIT
  IF ~~ THEN REPLY #88040 /* ~Perhaps. Farewell.~ */ DO ~SetGlobal("ohn_barad_plot","global",2)
AddJournalEntry(94453,QUEST)
GiveItemCreate("ohnfood",Player1,10,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.1 10.0
  SAY #88042 /* ~There were cats in the area when we settled here. I began feeding them. Soon, I had a small colony! It was wonderful, and they seemed to love me as much as I loved them. But then—curse my luck! A wild surge from one of my spells sent them scattering. I've called and called, but they do not come.~ [OH88042] */
  IF ~~ THEN REPLY #88043 /* ~I'd like to help you. But tell me something about yourself first.~ */ GOTO 10
  IF ~~ THEN REPLY #88044 /* ~I will do what I can to find them.~ */ GOTO 13
  IF ~~ THEN REPLY #88045 /* ~I see. That is too bad, Barad. Farewell.~ */ GOTO 11
END

IF ~~ THEN BEGIN 13 // from: 10.1 12.1
  SAY #88046 /* ~Wonderful! There are eight, and they can only be in one place now—the Wild Forest. Just take this food and lure them to you. If you bring all eight back, I'll give you a reward. I, um, apologize if I was rude earlier.~ [OH88046] */
  IF ~~ THEN REPLY #88048 /* ~Think nothing of it. Farewell, Barad. I will return with your cats.~ */ DO ~AddJournalEntry(94453,QUEST)
SetGlobal("ohn_barad_plot","global",2)
GiveItemCreate("ohnfood",Player1,10,0,0)
~ EXIT
  IF ~~ THEN REPLY #88049 /* ~I'll consider doing this, but don't count on it. Goodbye.~ */ DO ~AddJournalEntry(94453,QUEST)
SetGlobal("ohn_barad_plot","global",2)
GiveItemCreate("ohnfood",Player1,10,0,0)
~ EXIT
  IF ~~ THEN REPLY #88051 /* ~Be grateful that I choose to overlook your rudeness. Farewell.~ */ DO ~AddJournalEntry(94453,QUEST)
SetGlobal("ohn_barad_plot","global",2)
GiveItemCreate("ohnfood",Player1,10,0,0)
~ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_barad_plot","global",1)
~ THEN BEGIN 14 // from:
  SAY #88052 /* ~You again! Look, I need some help. I'll give you a reward; just—find them, please! Find Abby, Connie, Alter, Divine, Chanticleer, Eevo, Lucy, and Nector!~ [OH88052] */
  IF ~~ THEN REPLY #88054 /* ~Who are these people, and why do you need to find them?~ */ DO ~SetGlobal("ohn_barad_plot","global",2)
~ GOTO 7
  IF ~~ THEN REPLY #88055 /* ~You are incredibly annoying, you know that? It's no wonder your friends fled from you.~ */ DO ~SetGlobal("ohn_barad_plot","global",2)
~ GOTO 9
  IF ~~ THEN REPLY #88057 /* ~I am sorry. I cannot help you right now.~ */ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_barad_plot","global",2)
GlobalLT("ohn_found_cats","oh6100",8)
~ THEN BEGIN 15 // from:
  SAY #88058 /* ~Have ye found them yet?~ [OH88058] */
  IF ~~ THEN REPLY #88060 /* ~We're still working on it. What should we do again?~ */ GOTO 16
  IF ~~ THEN REPLY #88061 /* ~We've run out of cat food.~ */ GOTO 17
  IF ~~ THEN REPLY #88063 /* ~No, sorry to bother you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #88064 /* ~I've lost eight cats, and it's likely they're roaming about the Wild Forest. You can lure them into your bag with this food—if you need more, just ask. ~ [OH88064] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #88066 /* ~There you are, then. But be careful! I don't have an endless supply.~ [OH88066] */
  IF ~~ THEN DO ~GiveItemCreate("ohnfood",Player1,10,0,0)
~ EXIT
END

IF ~  AreaCheck("OH6100")
Global("ohn_barad_plot","global",2)
GlobalGT("ohn_found_cats","oh6100",7)
~ THEN BEGIN 18 // from:
  SAY #88068 /* ~Praise be to Sharess, you've found me cats! Oh, thank you! Just in time for them to eat, too. Come here, Abby, Connie, Alter, Divine, Chanticleer, Eevo, Lucy, and Nector! And Dings—I can't forget Dings.~ [OH88068] */
  IF ~~ THEN REPLY #88070 /* ~But I only found eight cats! Who's Dings?~ */ DO ~SetGlobal("ohn_barad_plot","global",3)
TakePartyItemAll("ohnfood")
~ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #88072 /* ~Oh, Dings rather likes my wild surges, which is why the surge that scared the others didn't scare him. That and he's attached to the camp's food storage: That's how he got his name. Telana thought we had rats, but one night she saw Dings abscond with a dried fish. "It's Ding's!" she yelled out, meaning one of my cats. The name stuck.~ [OH88072] */
  IF ~~ THEN REPLY #88073 /* ~I see. Well, I am happy to have helped reunite you.~ */ GOTO 22
  IF ~~ THEN REPLY #88074 /* ~Interesting. Bringing you all together again has made me feel very heroic.~ */ GOTO 20
  IF ~~ THEN REPLY #88075 /* ~Enough. You mentioned something about a reward?~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #88076 /* ~As it should!~ [OH88076] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 19.2
  SAY #88077 /* ~Yes, I did.~ [OH88077] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 19.0
  SAY #88078 /* ~We are happy too. So happy!~ [OH88078] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 20.0 21.0 22.0
  SAY #88079 /* ~I'd like to give you this magic bell collar. Dings used to wear it, but I think it'll fit you just fine. Oh, don't give me that look—it IS powerful, and it WILL fit you. Try it on and you'll see.~ [OH88079] */
  IF ~~ THEN DO ~GiveItemCreate("OHNCOLL",Player1,3,0,0)
~ GOTO 28
  IF ~  Class(Player1,MAGE_ALL)
~ THEN DO ~GiveItemCreate("OHNCOLL",Player1,3,0,0)
~ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.1
  SAY #88080 /* ~I can sense you're not convinced. Well, I gave you the collar—I could, I suppose, give you the cat. Dings is a wonderful animal, but I feel he is destined for greater things than the Hidden Refuge—perhaps he is destined to journey with you?~ [OH88080] */
  IF ~~ THEN GOTO 25
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JANJ~ 201
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGANJ~ 246
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSCJ~ 259
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 552
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #88085 /* ~Well, what do you say?~ [OH88085] */
  IF ~~ THEN REPLY #88086 /* ~Yes, I'll take Dings. Thank you!~ */ GOTO 26
  IF ~~ THEN REPLY #88087 /* ~No. Taking a cat with me is a terrible idea.~ */ GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #88088 /* ~Goodbye then, Dings! May the larders always be full and the mice always fat wherever your travels take you! Take good care of him, <CHARNAME>.~ [OH88088] */
  IF ~~ THEN DO ~AddJournalEntry(94454,QUEST)
SetGlobal("ohn_barad_plot","global",4)
GiveItemCreate("ohndings",Player1,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #88089 /* ~Well, I'm not sorry that he is going to stay here with the rest of us, but I think you've made a very poor decision!~ [OH88089] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 23.0 27.0
  SAY #88090 /* ~That's all, then. After they've eaten, I'm going to have a VERY long conversation with these eight vagabonds... Farewell, and may all your efforts be as handsomely rewarded.~ [OH88090] */
  IF ~~ THEN DO ~EraseJournalEntry(94453)
EraseJournalEntry(94454)
AddJournalEntry(94455,QUEST_DONE)
~ EXIT
END

IF ~  AreaCheck("OH6100")
OR(2)
Global("ohn_barad_plot","global",3)
Global("ohn_barad_plot","global",5)
~ THEN BEGIN 29 // from:
  SAY #88091 /* ~You return. The cats are happy as can be, unless I touch their back paws or forget to feed them. If only people were as easy and pleasant to be around.~ [OH88091] */
  IF ~~ THEN GOTO 32
END

IF ~  AreaCheck("OH6100")
Global("ohn_barad_plot","global",4)
~ THEN BEGIN 30 // from:
  SAY #88091 /* ~You return. The cats are happy as can be, unless I touch their back paws or forget to feed them. If only people were as easy and pleasant to be around.~ [OH88091] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0 41.0
  SAY #88092 /* ~And how is Dings? Has he been a valuable member of your group?~ [OH88092] */
  IF ~~ THEN REPLY #88093 /* ~He's been nice to have around, but I think he misses his home.~ */ GOTO 33
  IF ~~ THEN REPLY #88094 /* ~This little monster has been terrorizing the rodents of Amn and bringing me their remains. You need to take him back.~ */ GOTO 33
  IF ~~ THEN REPLY #88095 /* ~Yes, he's doing quite well.~ */ GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 29.0 33.0 34.0
  SAY #88096 /* ~Oh, there's Lucy begging again. I must be off. May your road be dogless and your footsteps small and dainty, <CHARNAME>.~ [OH88096] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from: 31.0 31.1
  SAY #88097 /* ~Is that so? Well, don't expect any great favors from ME again. There you are, Dings. Come back home, have you? And what is that in your mouth? A gift, for me? I'm grateful—I'll add it to my little collection.~ [OH88097] */
  IF ~~ THEN DO ~EraseJournalEntry(94453)
EraseJournalEntry(94454)
AddJournalEntry(94456,QUEST_DONE)
SetGlobal("ohn_barad_plot","global",5)
TakePartyItem("ohndings")
~ GOTO 32
END

IF ~~ THEN BEGIN 34 // from: 31.2
  SAY #88098 /* ~That's wonderful to hear. ~ [OH88098] */
  IF ~~ THEN GOTO 32
END

IF ~  AreaCheck("OH6200")
Global("OHN_BARAD_FINALE","LOCALS",0)
~ THEN BEGIN 35 // from:
  SAY #93516 /* ~I came back and my cats were nearly skin and bones! Did no one think to feed them while I was away?! Some hero YOU are.~ [OH93516] */
  IF ~~ THEN REPLY #93517 /* ~Sorry, Barad! I saw no sign of them. If I had, I would have done something.~ */ DO ~SetGlobal("OHN_BARAD_FINALE","LOCALS",1)
~ GOTO 36
  IF ~~ THEN REPLY #93518 /* ~I hope you're not serious.~ */ DO ~SetGlobal("OHN_BARAD_FINALE","LOCALS",1)
~ GOTO 37
  IF ~~ THEN REPLY #93519 /* ~Consider yourself lucky they live at all, you miserable wretch.~ */ DO ~SetGlobal("OHN_BARAD_FINALE","LOCALS",1)
~ GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #93520 /* ~Well, I SUPPOSE I can forgive you, what with my rescue. W-what do you think, Lucy? Chanticleer? Ha! They purr. If they can forgive you, so can I.~ [OH93520] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 37 // from: 35.1
  SAY #93521 /* ~Serious? Of course I'm serious! There's nothing more serious than cats in all the world. Now look: Nector yowling at you, and Eevo's back's all arched and bristling. THEY don't appreciate being taken lightly.~ [OH93521] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 38 // from: 35.2
  SAY #93522 /* ~You're the wretch! What a thing to say! There, did you see that? Alter's tail just got all bushy, and she growled—and there's Divine hissing and spitting at you fiercer than any demon.~ [OH93522] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 36.0 37.0 38.0
  SAY #93523 /* ~Now off with you. The cats and I have some catching up to do.~ [OH93523] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_BARAD_FINALE","LOCALS",1)
!Global("ohn_barad_plot","global",4)
~ THEN BEGIN 40 // from:
  SAY #93524 /* ~Haven't you already had enough thanks around here? Leave me be!~ [OH93524] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_BARAD_FINALE","LOCALS",1)
Global("ohn_barad_plot","global",4)
~ THEN BEGIN 41 // from:
  SAY #88091 /* ~You return. The cats are happy as can be, unless I touch their back paws or forget to feed them. If only people were as easy and pleasant to be around.~ [OH88091] */
  IF ~~ THEN GOTO 31
END
