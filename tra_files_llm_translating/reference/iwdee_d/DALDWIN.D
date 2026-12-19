// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DALDWIN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DALDWIN~

IF ~  GlobalGT("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #23 /* ~You—you're the one responsible for all those giant-kin that ran through Kuldahar, aren't you? Way to stir things up..."hero."~ */
  IF ~  Global("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",0)
~ THEN REPLY #2675 /* ~I had nothing to do with these attackers—but I *will* get to the bottom of it. In the meantime, I'm in need of a room.~ */ GOTO 3
  IF ~  Global("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",1)
~ THEN REPLY #2675 /* ~I had nothing to do with these attackers—but I *will* get to the bottom of it. In the meantime, I'm in need of a room.~ */ DO ~StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~  Global("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",1)
Global("Aldwin_Explanation","GLOBAL",0)
~ THEN REPLY #2675 /* ~I had nothing to do with these attackers—but I *will* get to the bottom of it. In the meantime, I'm in need of a room.~ */ GOTO 4
  IF ~  Global("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",1)
Global("Aldwin_Explanation","GLOBAL",1)
~ THEN REPLY #2675 /* ~I had nothing to do with these attackers—but I *will* get to the bottom of it. In the meantime, I'm in need of a room.~ */ DO ~StartStore("KUInn2",LastTalkedToBy)
~ EXIT
  IF ~  Global("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",2)
Global("Aldwin_Explanation","GLOBAL",0)
~ THEN REPLY #2675 /* ~I had nothing to do with these attackers—but I *will* get to the bottom of it. In the meantime, I'm in need of a room.~ */ GOTO 5
  IF ~  Global("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",2)
Global("Aldwin_Explanation","GLOBAL",1)
~ THEN REPLY #2675 /* ~I had nothing to do with these attackers—but I *will* get to the bottom of it. In the meantime, I'm in need of a room.~ */ DO ~StartStore("KUInn3",LastTalkedToBy)
~ EXIT
  IF ~  GlobalGT("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",0)
~ THEN REPLY #2681 /* ~Those attackers in the town were *not* from Dragon's Eye. They're part of another problem—which I fear I will have to deal with presently. In the meantime, I'm in need of a room.~ */ GOTO 3
  IF ~  GlobalGT("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",1)
~ THEN REPLY #2681 /* ~Those attackers in the town were *not* from Dragon's Eye. They're part of another problem—which I fear I will have to deal with presently. In the meantime, I'm in need of a room.~ */ DO ~StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~  GlobalGT("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",1)
Global("Aldwin_Explanation","GLOBAL",0)
~ THEN REPLY #2681 /* ~Those attackers in the town were *not* from Dragon's Eye. They're part of another problem—which I fear I will have to deal with presently. In the meantime, I'm in need of a room.~ */ GOTO 4
  IF ~  GlobalGT("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",1)
Global("Aldwin_Explanation","GLOBAL",1)
~ THEN REPLY #2681 /* ~Those attackers in the town were *not* from Dragon's Eye. They're part of another problem—which I fear I will have to deal with presently. In the meantime, I'm in need of a room.~ */ DO ~StartStore("KUInn2",LastTalkedToBy)
~ EXIT
  IF ~  GlobalGT("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",2)
Global("Aldwin_Explanation","GLOBAL",0)
~ THEN REPLY #2681 /* ~Those attackers in the town were *not* from Dragon's Eye. They're part of another problem—which I fear I will have to deal with presently. In the meantime, I'm in need of a room.~ */ GOTO 5
  IF ~  GlobalGT("Arundel_Belhifet","GLOBAL",0)
Global("Aldwin_Eidan","GLOBAL",2)
Global("Aldwin_Explanation","GLOBAL",1)
~ THEN REPLY #2681 /* ~Those attackers in the town were *not* from Dragon's Eye. They're part of another problem—which I fear I will have to deal with presently. In the meantime, I'm in need of a room.~ */ DO ~StartStore("KUInn3",LastTalkedToBy)
~ EXIT
  IF ~  Global("Aldwin_Story","GLOBAL",1)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #2687 /* ~You Aldwin?~ */ GOTO 10
  IF ~  !Race(LastTalkedToBy,DWARF)
!Race(LastTalkedToBy,HALFLING)
!Race(LastTalkedToBy,GNOME)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #2688 /* ~Who are you?~ */ GOTO 6
  IF ~  OR(3)
Race(LastTalkedToBy,DWARF)
Race(LastTalkedToBy,HALFLING)
Race(LastTalkedToBy,GNOME)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 7
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin","GLOBAL",1)
~ THEN REPLY #2690 /* ~This your inn?~ */ GOTO 9
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin","GLOBAL",1)
PartyHasItem("EidanRng")
~ THEN REPLY #2691 /* ~I found a ring in one of the upper rooms you might be interested in.~ */ GOTO 15
  IF ~~ THEN REPLY #2692 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #2694 /* ~You looking for a room, or do you just want to let the chill in? I got no rooms for stragglers—show some coin, or I'll show you the door.~ */
  IF ~~ THEN REPLY #2695 /* ~I'm looking for a room, yes. Are any free?~ */ GOTO 3
  IF ~  Global("Aldwin_Story","GLOBAL",1)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #2687 /* ~You Aldwin?~ */ GOTO 10
  IF ~  !Race(LastTalkedToBy,DWARF)
!Race(LastTalkedToBy,HALFLING)
!Race(LastTalkedToBy,GNOME)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 6
  IF ~  OR(3)
Race(LastTalkedToBy,DWARF)
Race(LastTalkedToBy,HALFLING)
Race(LastTalkedToBy,GNOME)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 7
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin","GLOBAL",1)
~ THEN REPLY #2690 /* ~This your inn?~ */ GOTO 9
  IF ~~ THEN REPLY #2700 /* ~I'll be on my way. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #2701 /* ~Oh... it's you again. What do you want this time?~ */
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",0)
~ THEN REPLY #2702 /* ~I'm looking for a room. Are any free?~ */ GOTO 3
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",1)
~ THEN REPLY #2702 /* ~I'm looking for a room. Are any free?~ */ DO ~StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~  Global("Aldwin_Eidan","GLOBAL",1)
Global("Aldwin_Explanation","GLOBAL",0)
~ THEN REPLY #2704 /* ~I need to rest in one of your *free* rooms, "friend."~ */ GOTO 4
  IF ~  Global("Aldwin_Eidan","GLOBAL",1)
Global("Aldwin_Explanation","GLOBAL",1)
~ THEN REPLY #2704 /* ~I need to rest in one of your *free* rooms, "friend."~ */ DO ~StartStore("KUInn2",LastTalkedToBy)
~ EXIT
  IF ~  Global("Aldwin_Eidan","GLOBAL",2)
Global("Aldwin_Explanation","GLOBAL",0)
~ THEN REPLY #2706 /* ~I'm looking for a room. Are any free?~ */ GOTO 5
  IF ~  Global("Aldwin_Eidan","GLOBAL",2)
Global("Aldwin_Explanation","GLOBAL",1)
~ THEN REPLY #2702 /* ~I'm looking for a room. Are any free?~ */ DO ~StartStore("KUInn3",LastTalkedToBy)
~ EXIT
  IF ~  Global("Aldwin_Story","GLOBAL",1)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #2687 /* ~You Aldwin?~ */ GOTO 10
  IF ~  !Race(LastTalkedToBy,DWARF)
!Race(LastTalkedToBy,HALFLING)
!Race(LastTalkedToBy,GNOME)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 6
  IF ~  OR(3)
Race(LastTalkedToBy,DWARF)
Race(LastTalkedToBy,HALFLING)
Race(LastTalkedToBy,GNOME)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 7
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin","GLOBAL",1)
~ THEN REPLY #2690 /* ~This your inn?~ */ GOTO 9
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin","GLOBAL",1)
PartyHasItem("EidanRng")
~ THEN REPLY #2691 /* ~I found a ring in one of the upper rooms you might be interested in.~ */ GOTO 15
  IF ~~ THEN REPLY #2713 /* ~Nothing this day, thanks. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 0.6 1.0 2.0 9.2 10.1 12.2 13.2 14.2
  SAY #2714 /* ~Yeah, we got a little space left—but I don't want to hear any haggling over the prices, you hear? This is the only inn in town, so don't even be thinking you'll find a better deal anywhere else.~ */
  IF ~~ THEN REPLY #2715 /* ~Very well, then. Let's see what rooms you have.~ */ DO ~SetGlobal("Aldwin_Threat","GLOBAL",1)
StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~  Global("Aldwin_Story","GLOBAL",1)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #2687 /* ~You Aldwin?~ */ DO ~SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 10
  IF ~  !Race(LastTalkedToBy,DWARF)
!Race(LastTalkedToBy,HALFLING)
!Race(LastTalkedToBy,GNOME)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 6
  IF ~  OR(3)
Race(LastTalkedToBy,DWARF)
Race(LastTalkedToBy,HALFLING)
Race(LastTalkedToBy,GNOME)
Global("Aldwin","GLOBAL",0)
~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 7
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin","GLOBAL",1)
~ THEN REPLY #2690 /* ~This your inn?~ */ DO ~SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 9
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin","GLOBAL",1)
PartyHasItem("EidanRng")
~ THEN REPLY #2691 /* ~I found a ring in one of the upper rooms you might be interested in.~ */ DO ~SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 15
  IF ~~ THEN REPLY #2721 /* ~I think I'll be on my way. Farewell.~ */ DO ~SetGlobal("Aldwin_Threat","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 0.8 2.2
  SAY #2722 /* ~Yeah, of course we got space for such fine upstanding travelers such as yourself. Rest up—you got a big day of being quiet tomorrow, "friend." I hope that's not a *problem* for you.~ */
  IF ~~ THEN REPLY #2723 /* ~You keep making sure the rooms are free, and we won't have ANY problems, Aldwin.~ */ DO ~SetGlobal("Aldwin_Explanation","GLOBAL",1)
StartStore("KUInn2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2724 /* ~Not at all... but I'm not tired at the moment. I'll return.~ */ DO ~SetGlobal("Aldwin_Explanation","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4 0.10 2.4
  SAY #2725 /* ~Yeah, of course we got space for such fine upstanding travelers such as yourself. By the way, I talked it over with the other folks in town like you asked, and they're willing to let the whole Eidan thing slide—as long as I take a percentage out of my profits to help the town. Damn warm-blooded vampires.~ */
  IF ~~ THEN REPLY #2726 /* ~Good. I'd like to rest, then.~ */ DO ~SetGlobal("Aldwin_Explanation","GLOBAL",1)
StartStore("KUInn3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2727 /* ~The road to a clean conscience can be a long one, Aldwin. I'll return to check on you later.~ */ DO ~SetGlobal("Aldwin_Explanation","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.13 1.2 2.7 3.2
  SAY #2728 /* ~I'm Aldwin, and maybe having your head way up there don't make you hear so good—do you want a *room* or not? My inn's the only inn in town, so don't even be thinking you'll find a better deal anywhere else.~ */
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #2695 /* ~I'm looking for a room, yes. Are any free?~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2730 /* ~My head may be up here, half-man, but my fist'll be happy to swing down and pay you a visit if need be.~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 8
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #2731 /* ~So this is your inn?~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 9
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
PartyHasItem("EidanRng")
~ THEN REPLY #2732 /* ~So this is your inn? Well, I found a ring in one of the upper rooms that casts some doubt on that.~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 15
  IF ~~ THEN REPLY #2721 /* ~I think I'll be on my way. Farewell.~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.14 1.3 2.8 3.3
  SAY #2734 /* ~I'm Aldwin, and maybe the winter winds have frozen your ears—do you want a *room* or not? My inn's the only inn in town, so don't even be thinking you'll find a better deal anywhere else.~ */
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #2695 /* ~I'm looking for a room, yes. Are any free?~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2736 /* ~I'd watch your tongue, innkeeper. I'm not in the mood to quarrel with you.~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 8
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #2731 /* ~So this is your inn?~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 9
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
PartyHasItem("EidanRng")
~ THEN REPLY #2732 /* ~So this is your inn? Well, I found a ring in one of the upper rooms that casts some doubt on that.~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
~ GOTO 15
  IF ~~ THEN REPLY #2721 /* ~I think I'll be on my way. Farewell.~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
SetGlobal("Aldwin_Threat","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1 7.1
  SAY #2740 /* ~That so? Well, then, I got not time to sit here and bandy threats with you—either state your business or get out of my inn... and take your stink from the road with you.~ */
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #2695 /* ~I'm looking for a room, yes. Are any free?~ */ DO ~StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #2731 /* ~So this is your inn?~ */ GOTO 9
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
PartyHasItem("EidanRng")
~ THEN REPLY #2732 /* ~So this is your inn? Well, I found a ring in one of the upper rooms that casts some doubt on that.~ */ GOTO 15
  IF ~~ THEN REPLY #2744 /* ~I'll be on my way, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.15 1.4 2.9 3.4 6.2 7.2 8.1
  SAY #2745 /* ~Yeah... why? Somebody in town saying different?~ */
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
PartyHasItem("EidanRng")
~ THEN REPLY #2746 /* ~Well, I found this ring upstairs. It seems to put the ownership of the Evening Shade in question.~ */ GOTO 15
  IF ~  Global("Aldwin_Story","GLOBAL",1)
~ THEN REPLY #2747 /* ~Amelia, the barmaid at the Root Cellar, mentioned you. She said you bought this inn from a man named Eidan. Before he vanished, that is.~ */ GOTO 11
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",0)
~ THEN REPLY #2748 /* ~No, just curious. Do you have any rooms free?~ */ GOTO 3
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",1)
~ THEN REPLY #2748 /* ~No, just curious. Do you have any rooms free?~ */ DO ~StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2750 /* ~Never mind. I think I'll be on my way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.12 1.1 2.6 3.1
  SAY #2751 /* ~Yeah... maybe. Do I *know* you?~ */
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #2747 /* ~Amelia, the barmaid at the Root Cellar, mentioned you. She said you bought this inn from a man named Eidan. Before he vanished, that is.~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
~ GOTO 11
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",0)
~ THEN REPLY #2753 /* ~No, I just heard Aldwin was the name of the innkeeper in Kuldahar. Do you have any rooms free?~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
~ GOTO 3
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",1)
~ THEN REPLY #2753 /* ~No, I just heard Aldwin was the name of the innkeeper in Kuldahar. Do you have any rooms free?~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2750 /* ~Never mind. I think I'll be on my way. Farewell.~ */ DO ~SetGlobal("Aldwin","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1 10.0
  SAY #2756 /* ~Amelia? That dried-up serving wench with the voice like a harpy? Yeah, I know her—and she's right. I *did* buy this place from Eidan, and I'm beginning to see why the ol' dodger wanted to sell this inn and "vanish" right quick.~ */
  IF ~~ THEN REPLY #2757 /* ~Why?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #2758 /* ~Well, he stuck me with this hole and not much business to be had. Winter's choked off all the passes, so that means no caravans and no business. I hope ol' Eidan got buried in a snowdrift or used as a chew bone by an ogre. Hmmph. Anyway, the claim's mine, so I got to make do.~ */
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
PartyHasItem("EidanRng")
~ THEN REPLY #2759 /* ~Well, that's what I wanted to talk about. I found this ring upstairs that casts some doubt on your claims.~ */ GOTO 15
  IF ~~ THEN REPLY #2760 /* ~Eidan wrote the claim to you?~ */ GOTO 13
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",0)
~ THEN REPLY #2761 /* ~I see. Well, maybe you can help me out—I need a room for the night.~ */ GOTO 3
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",1)
~ THEN REPLY #2761 /* ~I see. Well, maybe you can help me out—I need a room for the night.~ */ DO ~StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2721 /* ~I think I'll be on my way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #2764 /* ~Yeah, written in pen and ink, legally binding, every "i" dotted, every "t" crossed for any fool to see. So?~ */
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
PartyHasItem("EidanRng")
~ THEN REPLY #2765 /* ~Well, that may be, but I found this ring upstairs that casts some doubt on your claims.~ */ GOTO 15
  IF ~~ THEN REPLY #2766 /* ~Well, Eidan had palsy—but you knew that, right? So if this claim was written to you—of course, assuming that Eidan knew how to write, which he didn't—then the script would hardly be as perfectly written as you say.~ */ GOTO 14
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",0)
~ THEN REPLY #2767 /* ~Just asking. Look, maybe you can help me out—I need a room for the night.~ */ GOTO 3
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",1)
~ THEN REPLY #2767 /* ~Just asking. Look, maybe you can help me out—I need a room for the night.~ */ DO ~StartStore("KUInn1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2721 /* ~I think I'll be on my way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #2770 /* ~Yeah, well, ol' Eidan must have had someone write it FOR him, then, because everything looks in order to me. It's not unheard of to have others write claims for you. All I know is the claim's *mine*. Now do you want a room or not? If not, then *get out*.~ */
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
PartyHasItem("EidanRng")
~ THEN REPLY #2771 /* ~I may leave in a bit—just one other thing: I found Eidan's ring upstairs.~ */ GOTO 15
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
PartyHasItem("EidanRng")
~ THEN REPLY #2771 /* ~I may leave in a bit—just one other thing: I found Eidan's ring upstairs.~ */ GOTO 15
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",0)
~ THEN REPLY #2773 /* ~Never mind, then. I want a room. Are there any free?~ */ DO ~AddJournalEntry(2077,QUEST)
~ GOTO 3
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
Global("Aldwin_Threat","GLOBAL",1)
~ THEN REPLY #2773 /* ~Never mind, then. I want a room. Are there any free?~ */ DO ~StartStore("KUInn1",LastTalkedToBy)
AddJournalEntry(2077,QUEST)
~ EXIT
  IF ~~ THEN REPLY #2744 /* ~I'll be on my way, then. Farewell.~ */ DO ~AddJournalEntry(2077,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 0.16 2.10 3.5 6.3 7.3 8.2 9.0 12.0 13.0 14.0 14.1
  SAY #2776 /* ~Eh? What?~ */
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
PartyHasItem("EidanRng")
~ THEN REPLY #2777 /* ~This ring has an inscription on the inside that looks like the *real* claim to this inn. Why would you be the owner when this claim says different?~ */ DO ~IncrementGlobal("Chaotic_Aldwin_1","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
IncrementGlobal("Evil_Aldwin_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ GOTO 16
  IF ~  OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
PartyHasItem("EidanRng")
~ THEN REPLY #2777 /* ~This ring has an inscription on the inside that looks like the *real* claim to this inn. Why would you be the owner when this claim says different?~ */ DO ~IncrementGlobal("Chaotic_Aldwin_1","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
IncrementGlobal("Evil_Aldwin_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #2780 /* ~Oh, so now you've stooped to forcing your way into locked containers in people's houses, have you? Before you accuse ME of doing anything wrong, maybe you should look to YOURSELF. You're a PALADIN, right? What's a holier-than-thou soldier doing forcing locks, eh?~ */
  IF ~~ THEN REPLY #2781 /* ~Oh, so you knew it was locked upstairs?~ */ GOTO 18
  IF ~~ THEN REPLY #2782 /* ~I can't condone the action, but there may be a larger crime that must be investigated. The fact you knew about this ring makes me even more certain that you are guilty of something—you knew this ring was upstairs all along?~ */ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #2783 /* ~Oh, so now you've stooped to forcing your way into locked containers in people's houses, have you? Before you accuse ME of doing anything wrong, maybe you should look to YOURSELF. What are you doing breaking and entering?~ */
  IF ~~ THEN REPLY #2781 /* ~Oh, so you knew it was locked upstairs?~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 16.0 16.1 17.0
  SAY #2785 /* ~Uh... no, no, I didn't know it was locked upstairs. Look, I don't have to explain anyth—~ */
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #2786 /* ~You're right. I will take Eidan's ring to the elders of the town and let them decide how to deal with this. Perhaps they could call on Eidan's shade with the ring and speak to him about this. Justice must be served.~ */ DO ~IncrementGlobal("Lawful_Aldwin_2","GLOBAL",1)
IncrementGlobal("Law","GLOBAL",1)
~ GOTO 19
  IF ~  !Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #2787 /* ~Look, you sniveling little dog, I'm tired of hearing your lies and your blustering—I could kill you where you stand, and claim this inn as mine and never feel a *shred* of remorse. Now tell me the truth, or I'll set you outside until you freeze, then carve you like an ice block.~ */ DO ~IncrementGlobal("Chaotic_Aldwin_3","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
IncrementGlobal("Evil_Aldwin_3","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.1
  SAY #2788 /* ~Look... hold on, hold on... here's what happened. First off, I never laid a *hand* on Eidan.~ */
  IF ~~ THEN REPLY #2789 /* ~So Eidan *is* dead.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #2790 /* ~Well... yeah. But it's not my fault... I come into the inn one night after barely making my way through Kuldahar Pass, see, and there he is, lying on the floor of the inn, cold as a stone. Now, I'd been through the pass before, even talked with the old fool a bit, and I knew he didn't have any family.~ */
  IF ~~ THEN REPLY #2791 /* ~What did you do with the body?~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #2792 /* ~There'd been rumors of people missing, so I buried the body outside of town, and then, well, I dug up some pen and ink and set up the claim. Granted, I stripped him of his belongings—and I should have thrown away that damn ring—but look, I'm not doing any harm. He didn't HAVE any family. And this town NEEDS an inn.~ */
  IF ~~ THEN REPLY #2793 /* ~So why did you do it? You probably won't be able to sell this place, you know. The storm season closes off the caravan routes too often to turn any profit.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #2794 /* ~I know, it's just that... I don't know, I'm SICK of traveling, and I suddenly got the urge to settle. Blame the halfling in me, I suppose. At least I didn't try to plant myself in some glorified mole burrow and smoke a stinkweed pipe until I die of boredom.~ */
  IF ~~ THEN REPLY #2795 /* ~While it's good you didn't hurt Eidan, you *shouldn't* have hid the body and falsified the claim. There were people here that probably knew him and cared for him, and they would have liked to have paid their respects. Besides, as Eidan's ring states, the inn belongs to *Kuldahar*, not you. What you did was wrong.~ */ DO ~IncrementGlobal("Lawful_Aldwin_1","GLOBAL",1)
IncrementGlobal("Law","GLOBAL",1)
IncrementGlobal("Good_Aldwin_1","GLOBAL",1)
IncrementGlobal("Good","GLOBAL",1)
SetGlobal("Aldwin_Eidan","GLOBAL",2)
~ GOTO 24
  IF ~~ THEN REPLY #2798 /* ~Look... Aldwin... I'm just looking for a *cheap* place for the night, or any other night I need to rest. You're just looking for me to keep silent. Sounds to me like we can help each other.~ */ DO ~IncrementGlobal("Chaotic_Aldwin_2","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
IncrementGlobal("Evil_Aldwin_2","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
SetGlobal("Aldwin_Eidan","GLOBAL",1)
AddXP2DA("Level_3_Easy")
DisplayStringNoNameDlg(Myself,6307)
AddJournalEntry(1827,QUEST_DONE)
EraseJournalEntry(2057)
EraseJournalEntry(2073)
EraseJournalEntry(2077)
~ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.1
  SAY #2800 /* ~Yeah... yeah, we can. I've got lots of empty rooms. I don't see why an *extremely* quiet guest such as yourself should have to pay for them. I mean, you keep to yourself and don't say much, no gold needs to change hands in either direction... right?~ */
  IF ~~ THEN REPLY #2801 /* ~Very well. Show me to my room.~ */ DO ~StartStore("KUInn2",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2803 /* ~Yes... I'll be back when I need to rest, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.0
  SAY #2804 /* ~Yeah, well, before you start getting any more preachy on me, seems that *you* need to stop your habit of breaking and entering. That stinks of a thief, and by my reckoning, that puts us at about the same level.~ */
  IF ~~ THEN REPLY #2805 /* ~Fair enough. Nonetheless, I want you to speak to the town elders and let them know what you've done. If you don't, *I* will speak to them, and it will be worse for you in the long run.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #2807 /* ~I... hmmm. Look, maybe we... I mean, what's to keep me from—~ */
  IF ~~ THEN REPLY #2808 /* ~Getting out of town? Well, you won't get far. An avalanche has sealed off the pass, and plus, there are raiders scouring the mountains. Just confess to the elders.~ */ DO ~AddXP2DA("Level_3_Easy")
DisplayStringNoNameDlg(Myself,6308)
AddJournalEntry(2025,QUEST_DONE)
EraseJournalEntry(2057)
EraseJournalEntry(2073)
EraseJournalEntry(2077)
~ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #2809 /* ~All right, all right, dammit! I'll go talk to them—now stop bothering me.~ */
  IF ~~ THEN REPLY #2810 /* ~Good. Now I'm looking for a room. Can you help me?~ */ DO ~StartStore("KUInn3",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2811 /* ~Very well. I'll be back to check on you, Aldwin. Farewell.~ */ EXIT
END
