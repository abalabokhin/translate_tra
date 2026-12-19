// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DOLDJED.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOLDJED~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 14 13 even though they appear after this state */
~  Global("Drunk_Quest","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #623 /* ~Hey there, matey. How are ye... hic... doing?~ */
  IF ~~ THEN REPLY #636 /* ~Hi, nice to meet you. How are you?~ */ GOTO 1
  IF ~~ THEN REPLY #637 /* ~Whew! Been hittin' the sauce lately, old man?~ */ GOTO 3
  IF ~~ THEN REPLY #638 /* ~I'm doing okay, but I really have to be going. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #624 /* ~Not so good, matey. Grisella, the barkeep over at the Winter's Cradle, cut me off. How am I supposed ta git any proper fishing done?~ */
  IF ~~ THEN REPLY #639 /* ~Er... I dunno. Just do it without liquor? Maybe?~ */ GOTO 2
  IF ~~ THEN REPLY #640 /* ~You're breaking my heart, old man.~ */ GOTO 3
  IF ~~ THEN REPLY #641 /* ~Why'd she do that?~ */ GOTO 2
  IF ~  Class(LastTalkedToBy,THIEF_ALL)
~ THEN REPLY #642 /* ~You can't let her pull that. I suggest you smash in one of her windows at night with a thick cloth and use a fishing rod to snag some choice booze. I can show you how to tie the line...~ */ GOTO 12
  IF ~~ THEN REPLY #643 /* ~You can't let people walk all over you like that. I suggest you teach her a lesson... while she's sleeping... if you get my drift. That'll show the people of this town that they can't just push you around.~ */ DO ~IncrementGlobal("Evil_Drunk_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ GOTO 12
  IF ~~ THEN REPLY #644 /* ~Hmm. That's too bad. Well, I gotta go. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2
  SAY #625 /* ~The barkeep says I be drinkin' too much. What does she know? I've only overturned my boat three... well, four times. Anyway, I need me wine to fish proper-like.~ */
  IF ~~ THEN REPLY #645 /* ~Well, is there anything I can do to support your downward spiral into oblivion?~ */ GOTO 4
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #646 /* ~Hmm. Alcohol isn't a solution to your vocational dilemmas. I suggest you go see a priest about your problems. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",2)
~ EXIT
  IF ~  CheckStatGT(LastTalkedToBy,15,INT)
CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #647 /* ~The wine isn't really what you need. It is just a symbol of your lost youth and your failure to accomplish all that you wanted to in the short span of time that you have in this desolate wasteland, this... this, Easthaven. The bottle is your prison, a cornucopia of sanguinary delight that represents all of your problems in this world. Seriously.~ */ GOTO 11
  IF ~  CheckStatGT(LastTalkedToBy,15,INT)
CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #648 /* ~You don't really *need* the wine. You're just attached to the wine. You're addicted. It doesn't help you fish any better. In fact, it's probably holding you back from being a truly great fisherman and enjoying your "golden years."~ */ GOTO 3
  IF ~~ THEN REPLY #649 /* ~Well, best of luck with that problem. I have to go now. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1 2.3 12.2
  SAY #626 /* ~Well, there's no need ta be mean about it. It's a real problem for me, you see. I NEED me wine ta fish. It's a matter of life and death, matey!~ */
  IF ~~ THEN REPLY #650 /* ~Well, is there anything I can do to support your downward spiral into oblivion?~ */ GOTO 4
  IF ~~ THEN REPLY #651 /* ~Too bad, old man. You're a withered husk of a man and it's no one's fault but your own. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #652 /* ~Well, best of luck with that problem. I have to go now. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.0 12.0
  SAY #627 /* ~Ye could go ta Pomab's and fetch me some wine. Then I could git back ta me fishing. I would be grateful for it. I'd go ta git it meself, but two summers past, I got so mad at that pompous Pomab that I threw his sorry behind inta Lac Dinneshere.~ */
  IF ~  !PartyHasItem("Wine")
~ THEN REPLY #653 /* ~Sure. You seem like a nice old man... in that "drunken fisherman" sort of way...~ */ GOTO 5
  IF ~~ THEN REPLY #654 /* ~Just how grateful are you going to be?~ */ DO ~IncrementGlobal("Chaotic_Drunk_2","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
~ GOTO 6
  IF ~  PartyHasItem("Wine")
~ THEN REPLY #655 /* ~You mean like this bottle I have with me?~ */ GOTO 7
  IF ~~ THEN REPLY #656 /* ~Hmm. Doesn't sound like my kind of thing. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0 6.0 8.2
  SAY #628 /* ~Aye! Thanks, matey. Ye can find Pomab's store in the nort-east corner o' town.~ */
  IF ~~ THEN REPLY #657 /* ~Great. I'll be back presently.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",1)
AddJournalEntry(34187,QUEST)
~ EXIT
  IF ~~ THEN REPLY #658 /* ~Whoa, whoa. On second thought, I don't think I want to be a part of this. Sorry. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #629 /* ~Well, uh... I can give ye a bit o' gold. And... and, ye can be a member o' the Eternal Brotherhood o' Fishermen!~ */
  IF ~  !PartyHasItem("Wine")
~ THEN REPLY #659 /* ~Well, in that case, I'll do it.~ */ DO ~AddJournalEntry(34187,QUEST)
~ GOTO 5
  IF ~  PartyHasItem("Wine")
~ THEN REPLY #660 /* ~Well, in that case... here you go. I just happened to have some wine with me.~ */ GOTO 7
  IF ~~ THEN REPLY #661 /* ~Why would I want to be an old drunk guy? See you later, wino. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",2)
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 8 14 13 even though they appear after this state */
~  Global("Drunk_Quest","GLOBAL",1)
PartyHasItem("Wine")
~ THEN BEGIN 7 // from: 4.2 6.1 8.1
  SAY #630 /* ~Ah! Ye have a bottle o' wine fer me! Matey, I am indeed grateful.~ */
  IF ~~ THEN REPLY #662 /* ~Don't drink it all in one place, buddy. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",3)
GivePartyGold(6)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14968)
TakePartyItem("Wine")
AddJournalEntry(34194,QUEST_DONE)
EraseJournalEntry(34187)
~ EXIT
  IF ~~ THEN REPLY #663 /* ~You better make that last, Cap'n. You're not always going to have strapping adventurers around to get you your "medicine." Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",3)
GivePartyGold(6)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14968)
TakePartyItem("Wine")
AddJournalEntry(34194,QUEST_DONE)
EraseJournalEntry(34187)
~ EXIT
  IF ~~ THEN REPLY #664 /* ~It's all in a day's work for heroic adventuring types. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",3)
GivePartyGold(6)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14968)
TakePartyItem("Wine")
AddJournalEntry(34194,QUEST_DONE)
EraseJournalEntry(34187)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 14 13 even though they appear after this state */
~  Global("Drunk_Quest","GLOBAL",2)
~ THEN BEGIN 8 // from:
  SAY #631 /* ~Hey! I don't want ta see any mean hooligans around here anymore. I can't believe ye won't even help an old—ack! I'm dying, dying... need... wine...~ */
  IF ~~ THEN REPLY #665 /* ~You reap what you sow, old man. I hope you wither up and die, you salty bastard. Farewell.~ */ EXIT
  IF ~  PartyHasItem("Wine")
~ THEN REPLY #666 /* ~Fine, fine. Here's your stupid wine.~ */ GOTO 7
  IF ~  !PartyHasItem("Wine")
~ THEN REPLY #667 /* ~Oh, all right. I'll go get your wine for you.~ */ GOTO 5
  IF ~~ THEN REPLY #2650 /* ~Geez. Sorry. Farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 14 13 even though they appear after this state */
~  Global("Drunk_Quest","GLOBAL",1)
!PartyHasItem("Wine")
~ THEN BEGIN 9 // from:
  SAY #632 /* ~Ah, me matey! Do ye have me wine yet?~ */
  IF ~~ THEN REPLY #668 /* ~Listen, you old drunk, I've got places to go and things to do. I'll fetch your booze when I feel like getting around to it. Farewell.~ */ DO ~IncrementGlobal("Chaotic_Drunk_1","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
~ EXIT
  IF ~~ THEN REPLY #669 /* ~I changed my mind. I'm not getting you the wine.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",2)
~ EXIT
  IF ~~ THEN REPLY #670 /* ~I'm working on it. These things take time. Farewell.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 14 13 even though they appear after this state */
~  Global("Drunk_Quest","GLOBAL",3)
~ THEN BEGIN 10 // from:
  SAY #633 /* ~Well, if it isn't the newest member o' the Eternal Brotherhood o' Fishermen! Thanks again fer helping me out, matey. Arrrr!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 2.2 12.1
  SAY #634 /* ~I... uh... well. Hmm. I never really had it explained ta me that way, matey. I suppose that does make sense, now that I think about it. In fact, that be the best advice I've had in a long time. Thank ye, matey! Here's a little something for yer help.~ */
  IF ~~ THEN REPLY #671 /* ~I'm glad I could help. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",3)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14971)
GivePartyGold(6)
AddJournalEntry(34189,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 1.3 1.4
  SAY #635 /* ~Er... thanks fer the advice, matey, but I don't think I'll be doin' that. I NEEDS me wine, matey, but I can't break the law ta git it.~ */
  IF ~~ THEN REPLY #672 /* ~Well, is there anything I can do to support your downward spiral into oblivion?~ */ GOTO 4
  IF ~  CheckStatGT(LastTalkedToBy,15,INT)
CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #673 /* ~The wine isn't really what you need. It is just a symbol of your lost youth and your failure to accomplish all that you wanted to in the short span of time that you have in this desolate wasteland, this... this, "Easthaven." The bottle is your prison, a fountain of sanguinary delight that represents all of your problems in this world. Seriously.~ */ GOTO 11
  IF ~  CheckStatGT(LastTalkedToBy,15,INT)
CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #674 /* ~You don't really NEED the wine. You're just attached to the wine. You're addicted. It doesn't help you fish any better. In fact, it's probably holding you back from being a truly great fisherman and enjoying your "golden years."~ */ GOTO 3
  IF ~~ THEN REPLY #675 /* ~Well, best of luck with that problem. Sorry, but I can't help you. I have to go now. Farewell.~ */ DO ~SetGlobal("Drunk_Quest","GLOBAL",2)
~ EXIT
END

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
GlobalGT("Know_Balance","GLOBAL",0)
~ THEN BEGIN 13 // from:
  SAY #17888 /* ~Heh, there, matey. *hic* We be done fer. All the gianssan sshildren are bein' held by the women in a sshtockade south o' town, passht the bridge. Everard be captured down there too. Join drink in a Jed and we can passh the time.~ */
  IF ~  Global("freed_everard","GLOBAL",0)
~ THEN REPLY #17889 /* ~What happened? Why was Everard captured?~ */ DO ~AddJournalEntry(34188,QUEST)
~ GOTO 15
  IF ~  Global("freed_everard","GLOBAL",1)
~ THEN REPLY #17890 /* ~I already rescued Everard and the other villagers, Jed.~ */ DO ~AddJournalEntry(34188,QUEST)
~ GOTO 16
  IF ~~ THEN REPLY #17891 /* ~Farewell, Jed.~ */ DO ~AddJournalEntry(34188,QUEST)
~ EXIT
END

IF WEIGHT #1 ~  NumTimesTalkedToGT(0)
GlobalGT("Know_Balance","GLOBAL",0)
~ THEN BEGIN 14 // from:
  SAY #17892 /* ~You again, eh, matey? I shuppose you think I'm coward, right? I AINT AFEARD A NOTHIN'! I seen me a giant waves comin' over the shquid. I be sshpearin' that salty pickle with ten o' me harpoonssh if he be comin' 'round here. Heh heh he... *snore* *snore*~ */
  IF ~~ THEN REPLY #17893 /* ~Uh... farewell, Jed.~ */ DO ~ApplySpellRES("#jedslp",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #17894 /* ~Oh, what ye be askin' me fer? There was the... *snore* GIANTS! There be giansshin the town! They be only havin' one orb o' sight to be ssheein' with. Aye. And the... *snore* *snore* Accalia... pretty... *snore* Everard... protect... captured... *snore*~ */
  IF ~~ THEN REPLY #17893 /* ~Uh... farewell, Jed.~ */ DO ~ApplySpellRES("#jedslp",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #17895 /* ~Well, HOO-ray. I be sure to be toashtin' to ye, matey... *snore* *snore* hate... Pomab... *snore* harpoon his arse... *snore*~ */
  IF ~~ THEN REPLY #17893 /* ~Uh... farewell, Jed.~ */ DO ~ApplySpellRES("#jedslp",Myself)
~ EXIT
END
