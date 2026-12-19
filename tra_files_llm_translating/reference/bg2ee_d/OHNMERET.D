// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNMERET.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNMERET~

IF ~  NumberOfTimesTalkedTo(0)
AreaCheck("AR0500")
Global("OHN_PLOT","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #87952 /* ~No! Stay back! I've got a knife! I won't go with you!~ [OH87952] */
  IF ~~ THEN DO ~SetGlobal("ohn_mereth_plot","global",1)
~ EXTERN ~OHNLANNE~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #87980 /* ~You're lying! My mother isn't with you; she's... she's... ~ [OH87980] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("OHNCUT1A")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #87987 /* ~What's going on? Who are you?~ [OH87987] */
  IF ~~ THEN EXTERN ~NEERA~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #87989 /* ~Is this a trick? Are you trying to hurt me?~ [OH87989] */
  IF ~~ THEN EXTERN ~OHNLANNE~ 1
END

IF ~  Global("ohn_mereth_plot","global",1)
~ THEN BEGIN 4 // from:
  SAY #90250 /* ~Hi there! You're friends with Telana, right? I'm Mereth.~ [OH90250] */
  IF ~~ THEN REPLY #90251 /* ~Hello, Mereth. Yes, we are.~ */ DO ~SetGlobal("ohn_mereth_plot","global",2)
~ GOTO 7
  IF ~~ THEN REPLY #90252 /* ~I know her, yes.~ */ DO ~SetGlobal("ohn_mereth_plot","global",2)
~ GOTO 6
  IF ~~ THEN REPLY #90253 /* ~I have met her. What of it?~ */ DO ~SetGlobal("ohn_mereth_plot","global",2)
~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.2 6.0 7.0
  SAY #90254 /* ~Telana... she's been real good to me since I came here.~ [OH90254] */
  IF ~~ THEN REPLY #90255 /* ~I'm sure she has. She seems a pleasant sort.~ */ GOTO 8
  IF ~~ THEN REPLY #90256 /* ~That's nice, but I should be going.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #90257 /* ~You, um, don't know her that good yet? I like her. Definitely more than Hayes. Anyway... ~ [OH90257] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #90258 /* ~I'm her friend too! Hayes is NOT my friend, though. Don't tell Telana, but he is mean. Anyway... ~ [OH90258] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #90259 /* ~Yes. I like Mironda, too. She's funny! There aren't many other girls in the camp, except for Kirik's mom... and she always seems sad. Kirik is a boy, but he's fun anyway. I'm glad he's here.~ [OH90259] */
  IF ~~ THEN GOTO 10
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 80
END

IF ~~ THEN BEGIN 9 // from:
  SAY #90261 /* ~Oh yeah! You're the one with pink hair. Th-thank you.~ [OH90261] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.0 9.0 20.0
  SAY #90262 /* ~I... I really miss my mom, though.~ [OH90262] */
  IF ~~ THEN REPLY #90263 /* ~I understand. I never knew my mother, and I... lost my father. The one who raised me, anyway. My other father is gone too, I suppose.~ */ GOTO 11
  IF ~~ THEN REPLY #90264 /* ~I am sorry for your loss, child.~ */ GOTO 12
  IF ~~ THEN REPLY #90265 /* ~It will pass.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #90266 /* ~Hey, I didn't know my dad, and you didn't know your mom. So we're kind of the same, you and me!~ [OH90266] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 10.1 10.2
  SAY #90267 /* ~Oh... Um... Okay.~ [OH90267] */
  IF ~~ THEN GOTO 13
END

IF ~  Global("ohn_mereth_plot","global",2)
~ THEN BEGIN 13 // from: 11.0 12.0
  SAY #90268 /* ~You know what? My mom gave me a hairband that was hers. Her hair was SO pretty and long. Much longer than mine. I... I lost it. Right before I came here. I wish I could have it back.~ [OH90268] */
  IF ~~ THEN REPLY #90269 /* ~I will look for it, Mereth. If I find it, I'll bring it back to you.~ */ DO ~SetGlobal("ohn_mereth_plot","global",3)
~ GOTO 14
  IF ~~ THEN REPLY #90270 /* ~I could try to get it for you.~ */ DO ~SetGlobal("ohn_mereth_plot","global",3)
~ GOTO 14
  IF ~~ THEN REPLY #90271 /* ~Wishes rarely come true.~ */ DO ~SetGlobal("ohn_mereth_plot","global",3)
~ GOTO 18
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1
  SAY #90272 /* ~Really?! That would be great!~ [OH90272] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 18.0
  SAY #90273 /* ~Before I disappeared, I was where the big bridge is in the city. I think I lost it near some boxes close to where that witch chased me.~ [OH90273] */
  IF ~~ THEN REPLY #90274 /* ~There were many crates in that part of the Bridge District. I'll look for it there.~ */ GOTO 16
  IF ~~ THEN REPLY #90275 /* ~Perhaps it will turn up, then.~ */ GOTO 16
  IF ~~ THEN REPLY #90276 /* ~It likely belongs to some street urchin now.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 17.0
  SAY #90277 /* ~I hope you find it and bring it back. I think you will... Bye!~ [OH90277] */
  IF ~~ THEN DO ~AddJournalEntry(94465,QUEST)
~ EXIT
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~ANOMENJ~ 351
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 429
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSCJ~ 258
  IF ~  IfValidForPartyDialogue("KELDORN")
~ THEN EXTERN ~KELDORJ~ 289
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 81
END

IF ~~ THEN BEGIN 17 // from: 15.2
  SAY #90278 /* ~Street urchin? What's THAT?!~ [OH90278] */
  IF ~~ THEN REPLY #93725 /* ~An unlucky child. Unluckier than you, even. They have no one to watch out for them.~ */ GOTO 16
END

IF ~~ THEN BEGIN 18 // from: 13.2
  SAY #90279 /* ~I know... I wish for Mama to come back every night. It never happens. But maybe you could make this one little wish come true?!~ [OH90279] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 19 // from:
  SAY #100046 /* ~It's you again! Hi!~ [OH100046] */
  IF ~~ THEN REPLY #100047 /* ~Hello, Mereth. How are you?~ */ GOTO 20
  IF ~~ THEN REPLY #100048 /* ~Sorry, child. I must be going.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #100049 /* ~I'm good. Mironda and Telana are so nice... ~ [OH100049] */
  IF ~~ THEN GOTO 10
END

IF ~  OR(2)
Global("ohn_mereth_plot","global",3)
Global("ohn_mereth_plot","global",4)
!PartyHasItem("ohnhairb")
~ THEN BEGIN 21 // from:
  SAY #91731 /* ~Hello! Did you find it yet? Did you find my hairband?~ [OH91731] */
  IF ~~ THEN REPLY #91732 /* ~I have not found it yet, Mereth, but I will.~ */ GOTO 22
  IF ~~ THEN REPLY #91733 /* ~No, I did not.~ */ GOTO 22
  IF ~~ THEN REPLY #91734 /* ~No, and I do not intend to.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1
  SAY #91735 /* ~Oh—well, keep looking! I had a dream you found it. I put it on, and then my hair was as long as Mama's!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.2
  SAY #91736 /* ~Oh... I had a dream you found it. I put it on, and then my hair was as long as Mama's. It was just a dream, wasn't it?~ [OH91736] */
  IF ~~ THEN EXIT
END

IF ~  Global("ohn_mereth_plot","global",4)
PartyHasItem("ohnhairb")
~ THEN BEGIN 24 // from:
  SAY #91737 /* ~You have it! You've found Mama's hairband! That's it for sure... Thank you so much.~ [OH91737] */
  IF ~~ THEN REPLY #91738 /* ~You're welcome, Mereth. I am glad you have it once again.~ */ GOTO 26
  IF ~~ THEN REPLY #91739 /* ~Of course.~ */ GOTO 26
  IF ~~ THEN REPLY #91740 /* ~I'm not sure why I did it, but I did. Now run off.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.2
  SAY #91741 /* ~Wait, wait! ~ [OH91741] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.0 24.1 25.0
  SAY #91742 /* ~I... have something for you, too. Mama said it would keep me safe away from home. It's a horse—isn't it pretty? Now I have a home, here with Telana and the others. You can have it, because I know you're never home.~ [OH91742] */
  IF ~~ THEN REPLY #91743 /* ~A little necklace with a wooden horse pendant. It's charming, Mereth, but why don't you keep it?~ */ DO ~TakePartyItem("ohnhairb")
GiveItemCreate("ohnamul2",Player1,1,0,0)
SetGlobal("ohn_mereth_plot","global",5)
~ GOTO 27
  IF ~~ THEN REPLY #91744 /* ~Oh! That is so lovely! Thank you so much. I'm sure it will keep me safe.~ */ DO ~TakePartyItem("ohnhairb")
GiveItemCreate("ohnamul2",Player1,1,0,0)
SetGlobal("ohn_mereth_plot","global",5)
~ GOTO 28
  IF ~~ THEN REPLY #91745 /* ~Hmm. What's this? The horse disguises an amulet... Very well, Mereth. This is a suitable gift.~ */ DO ~TakePartyItem("ohnhairb")
GiveItemCreate("ohnamul2",Player1,1,0,0)
SetGlobal("ohn_mereth_plot","global",5)
~ GOTO 29
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #91746 /* ~Mama always said it was better to give than to receive. I want you to have it.~ [OH91746] */
  IF ~~ THEN REPLY #91747 /* ~In that case, thank you.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 26.1 27.0
  SAY #91748 /* ~You're welcome! ~ [OH91748] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 26.2
  SAY #91750 /* ~I'm glad you like it!~ [OH91750] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 28.0 29.0
  SAY #91751 /* ~My hair'll grow as long and beautiful as Mama's now. Even if it doesn't, it's nice... just nice to have it. I'm going to show Telana. Maybe she can wear it sometimes, too.~ [OH91751] */
  IF ~~ THEN DO ~EraseJournalEntry(94465)
EraseJournalEntry(94466)
AddJournalEntry(94467,QUEST_DONE)
~ EXIT
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 82
END

IF ~  Global("ohn_mereth_plot","global",5)
~ THEN BEGIN 31 // from:
  SAY #91752 /* ~Thank you again, <CHARNAME>. I'm so happy with my hairband. Do you think my hair's getting longer? I think so!~ [OH91752] */
  IF ~~ THEN REPLY #91753 /* ~Oh, I DO think so. It's very pretty, Mereth, and longer than ever.~ */ GOTO 32
  IF ~~ THEN REPLY #91754 /* ~Looks about the same to me.~ */ GOTO 33
  IF ~~ THEN REPLY #91755 /* ~It looks even shorter than the last time I saw it.~ */ GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #91756 /* ~Thank you! Kirik gets bored when I talk about it, so I'm glad I can talk about it with you. Bye!~ [OH91756] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from: 31.1
  SAY #91757 /* ~Oh really? Hmph. Mironda said it would grow no matter what. Maybe it just doesn't grow very fast, though. Oh well... Bye!~ [OH91757] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from: 31.2
  SAY #91758 /* ~Hey! That's not very nice. You sound like Hayes! ~ [OH91758] */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("OHN_PLOT","GLOBAL",6)
Global("ohn_mereth_plot","global",6)
~ THEN BEGIN 35 // from:
  SAY #91696 /* ~I'm scared! Everyone's gone. Just like Mama.~ [OH91696] */
  IF ~~ THEN REPLY #91697 /* ~Don't be afraid, Mereth. We'll do what we can to find your friends.~ */ GOTO 36
  IF ~~ THEN REPLY #91698 /* ~I understand you're frightened. I am too.~ */ GOTO 38
  IF ~~ THEN REPLY #91699 /* ~Tragedy follows tragedy. Such is the way of the world.~ */ GOTO 39
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #91700 /* ~You will—you will.~ [OH91700] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0 38.0 39.0
  SAY #91701 /* ~You found my hairband—I thought I lost that forever. Take the pink-hair lady with you, too! She's good at magic.~ [OH91701] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 83
END

IF ~~ THEN BEGIN 38 // from: 35.1
  SAY #91703 /* ~No! You can't be! You're brave and strong. You can fight those wizards and get my friends back.~ [OH91703] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 39 // from: 35.2
  SAY #91704 /* ~Tragedy? That's... bad things? Well, I think you can beat the tragedy, get those wizards, and save everyone!~ [OH91704] */
  IF ~~ THEN GOTO 37
END

IF ~  GlobalGT("OHN_PLOT","GLOBAL",5)
AreaCheck("OH6200")
Global("OHN_MERETH_FINALE","LOCALS",0)
~ THEN BEGIN 40 // from:
  SAY #93569 /* ~Yay! It's you! Telana told me you did it. You saved everyone!~ [OH93569] */
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN REPLY #93570 /* ~I had some help.~ */ DO ~SetGlobal("OHN_MERETH_FINALE","LOCALS",1)
~ EXTERN ~NEERAJ~ 532
  IF ~  !IfValidForPartyDialogue("Neera")
~ THEN REPLY #93570 /* ~I had some help.~ */ DO ~SetGlobal("OHN_MERETH_FINALE","LOCALS",1)
~ GOTO 41
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN REPLY #93571 /* ~That I did, child.~ */ DO ~SetGlobal("OHN_MERETH_FINALE","LOCALS",1)
~ EXTERN ~NEERAJ~ 532
  IF ~  !IfValidForPartyDialogue("Neera")
~ THEN REPLY #93571 /* ~That I did, child.~ */ DO ~SetGlobal("OHN_MERETH_FINALE","LOCALS",1)
~ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.1 40.3
  SAY #93573 /* ~Someday, I'll save people too.~ [OH93573] */
  IF ~~ THEN REPLY #93574 /* ~I'm sure you will, Mereth. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #93575 /* ~That's great, Mereth. By the way—your hair is looking really long!~ */ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.1
  SAY #93576 /* ~I know! But Telana said if I want to save people, it might be better to keep it short because it could get in the way when I'm fighting. I can't decide what to do.~ [OH93576] */
  IF ~~ THEN REPLY #93577 /* ~Grow it long for now. It'll be a while before you have to fight anyone.~ */ GOTO 43
  IF ~~ THEN REPLY #93578 /* ~It's up to you, Mereth!~ */ GOTO 44
  IF ~~ THEN REPLY #93579 /* ~Telana's right. I'd keep it short.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.2
  SAY #93580 /* ~I'll think about it. Bye, <CHARNAME>!~ [OH93580] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 44 // from: 42.1
  SAY #93581 /* ~I knew that, silly! I'm going to think about it later. Bye, <CHARNAME>!~ [OH93581] */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHN_PLOT","GLOBAL",5)
AreaCheck("OH6200")
Global("OHN_MERETH_FINALE","LOCALS",1)
~ THEN BEGIN 45 // from:
  SAY #93582 /* ~You're the best, <CHARNAME>!~ [OH93582] */
  IF ~~ THEN EXIT
END
