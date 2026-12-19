// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDTMFIL.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDTMFIL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #76632 /* ~Hey! We can hear you, you know.~ [OH76632] */
  IF ~~ THEN REPLY #76633 /* ~I'm sorry. I didn't know you could understand the common tongue.~ */ GOTO 14
  IF ~~ THEN REPLY #76634 /* ~Faerie dragons can talk?~ */ GOTO 2
  IF ~~ THEN REPLY #76635 /* ~I hoped you could.~ */ GOTO 16
END

IF WEIGHT #1 /* Triggers after states #: 90 even though they appear after this state */
~  Global("OHD_fil_dialog","OH5200",1)
~ THEN BEGIN 1 // from:
  SAY #76636 /* ~Hey! Hey, you! Yeah, you. Go away. You're not welcome here.~ [OH76636] */
  IF ~~ THEN REPLY #76637 /* ~Would that we could. But before we can leave, we need to gather the stones of summoning.~ */ GOTO 4
  IF ~~ THEN REPLY #76638 /* ~That works for me.~ */ EXIT
  IF ~~ THEN REPLY #76639 /* ~Faerie dragons can talk?~ */ GOTO 2
  IF ~~ THEN REPLY #76640 /* ~All in good time. First, I'd have some words with your leader.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.2
  SAY #76641 /* ~Of course we can talk. Obviously, we can talk. We're talking right now. You need to use your ears more. You could learn something.~ [OH76641] */
  IF ~~ THEN REPLY #76642 /* ~I am <CHARNAME>. I'm searching for the stones of summoning taken from yon tree.~ */ GOTO 5
  IF ~~ THEN REPLY #76643 /* ~Who are you?~ */ GOTO 12
  IF ~~ THEN REPLY #76644 /* ~You need to use your mouth less, lest you learn something you'd rather not.~ */ GOTO 16
END

IF ~~ THEN BEGIN 3 // from: 4.0 6.0 26.0 28.0 29.0 31.0 34.0
  SAY #76645 /* ~It's a pleasure to make your acquaintance, <CHARNAME>.~ [OH76645] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 4 // from: 1.0 12.2
  SAY #76646 /* ~The stones of summoning, hm? That's a tall order, whatever-your-name-is.~ [OH76646] */
  IF ~~ THEN REPLY #76647 /* ~My name is <CHARNAME>.~ */ GOTO 3
  IF ~~ THEN REPLY #76648 /* ~My name is unimportant.~ */ GOTO 19
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #76649 /* ~Well, <CHARNAME>, I trust you're suitably mortified by your flagrant public display of ignorance.~ [OH76649] */
  IF ~~ THEN REPLY #76650 /* ~I am. What is your name, dragon?~ */ GOTO 37
END

IF ~~ THEN BEGIN 6 // from: 1.3
  SAY #76651 /* ~She's sleeping right now. Maybe I could help you.~ [OH76651] */
  IF ~~ THEN REPLY #76652 /* ~Perhaps. I am <CHARNAME>. I seek the stones of summoning.~ */ GOTO 3
  IF ~~ THEN REPLY #76653 /* ~We'll return later, then.~ */ GOTO 7
  IF ~~ THEN REPLY #76654 /* ~And who are you?~ */ GOTO 12
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #76655 /* ~I wouldn't advise it. She's not a big talker.~ [OH76655] */
  IF ~~ THEN REPLY #76656 /* ~Very well. Maybe you can assist us.~ */ GOTO 10
  IF ~~ THEN REPLY #76657 /* ~We'll risk it.~ */ GOTO 9
  IF ~~ THEN REPLY #76658 /* ~I think she'll talk to us.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #76659 /* ~I don't think that's likely.~ [OH76659] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.1 8.0
  SAY #76660 /* ~She's also been asleep for several months.~ [OH76660] */
  IF ~~ THEN REPLY #76661 /* ~I see. Maybe you can help us.~ */ GOTO 10
  IF ~~ THEN REPLY #76662 /* ~With company like you, I can't imagine why. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #76663 /* ~Then I suppose you will have to suffice.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 7.0 9.0
  SAY #76664 /* ~That's the spirit!~ [OH76664] */
  IF ~~ THEN REPLY #76665 /* ~What is your name, dragon?~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 9.2
  SAY #76666 /* ~Now you're talking like a solid fifty percent of the lady dragons around here!~ [OH76666] */
  IF ~~ THEN REPLY #76667 /* ~I am <CHARNAME>. Whom do I have the privilege of addressing?~ */ GOTO 37
END

IF ~~ THEN BEGIN 12 // from: 2.1 6.2 10.0
  SAY #76668 /* ~Who am I? Who are you?~ [OH76668] */
  IF ~~ THEN REPLY #76669 /* ~I am <CHARNAME>. And you are...?~ */ GOTO 37
  IF ~~ THEN REPLY #76670 /* ~That is the question, isn't it? Who is anyone in this world, truly, and are they the same person once they enter Resurrection Gorge?~ */ GOTO 13
  IF ~~ THEN REPLY #76671 /* ~My name is unimportant. What matters is what I seek: the stones of summoning.~ */ GOTO 4
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #76672 /* ~That's actually two questions, and one of them was rhetorical. I was really looking for something more in the vein of your name.~ [OH76672] */
  IF ~~ THEN REPLY #76673 /* ~Oh. My name is <CHARNAME>.~ */ GOTO 37
  IF ~~ THEN REPLY #76674 /* ~Okay, I'm done with this.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 0.0
  SAY #76675 /* ~Well, that shows what you know.~ [OH76675] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #76676 /* ~I trust you're suitably mortified by your flagrant public display of ignorance.~ [OH76676] */
  IF ~~ THEN REPLY #76677 /* ~Consider me thoroughly chastised. I am <CHARNAME>. Who are you?~ */ GOTO 37
END

IF ~~ THEN BEGIN 16 // from: 0.2 2.2 23.2
  SAY #76678 /* ~Well, that's just fabulous. Ugly, rude, and missing two legs. How you survive is beyond me.~ [OH76678] */
  IF ~~ THEN REPLY #76679 /* ~What is your name, dragon?~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #76680 /* ~Tell me yours first.~ [OH76680] */
  IF ~~ THEN REPLY #76681 /* ~I am <CHARNAME>.~ */ GOTO 37
  IF ~~ THEN REPLY #76156 /* ~No.~ */ GOTO 19
  IF ~~ THEN REPLY #76682 /* ~I've no time for games.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.2
  SAY #76683 /* ~No time for games? Doesn't sound like much of a life.~ [OH76683] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 4.1 17.1 18.0
  SAY #76684 /* ~Oh, come on. I'll tell you mine.~ [OH76684] */
  IF ~  Global("ohd_asked_fil_name_first","LOCALS",0)
~ THEN REPLY #76685 /* ~Tell me yours first.~ */ DO ~SetGlobal("ohd_asked_fil_name_first","LOCALS",1)
~ GOTO 20
  IF ~~ THEN REPLY #76686 /* ~Very well. I am <CHARNAME>. And you are...?~ */ GOTO 37
  IF ~~ THEN REPLY #76687 /* ~As tantalizing an offer as that is, I believe I'll be going now.~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #76688 /* ~No.~ [OH76688] */
  IF ~~ THEN REPLY #76689 /* ~Please?~ */ GOTO 23
  IF ~~ THEN REPLY #76690 /* ~Fine. My name is <CHARNAME>. I'm searching for the stones of summoning taken from the great tree.~ */ GOTO 37
  IF ~~ THEN REPLY #76691 /* ~I won't waste my time with this silliness.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 19.2 20.2
  SAY #76692 /* ~No, come back! I'll tell you my name.~ [OH76692] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #76693 /* ~Right after you tell me yours.~ [OH76693] */
  IF ~~ THEN REPLY #76694 /* ~All right. If you must know, I am <CHARNAME>. I'm currently scouring the gorge trying to find the summoning stones missing from the great tree.~ */ GOTO 37
  IF ~~ THEN REPLY #76695 /* ~I'm not getting your name 'til I give you mine, am I?~ */ GOTO 28
  IF ~~ THEN REPLY #76696 /* ~We're done.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.0
  SAY #76697 /* ~Not gonna happen, Bunky. That's what I'm gonna call you until you tell me your name, by the way. Bunky.~ [OH76697] */
  IF ~~ THEN REPLY #76698 /* ~Please don't. My name is <CHARNAME>.~ */ GOTO 26
  IF ~~ THEN REPLY #76699 /* ~I can live with Bunky.~ */ GOTO 24
  IF ~~ THEN REPLY #76700 /* ~Excellent. And I shall call you "footwear."~ */ GOTO 16
END

IF ~~ THEN BEGIN 24 // from: 23.1
  SAY #76701 /* ~Really? Your actual name must be terrible.~ [OH76701] */
  IF ~~ THEN REPLY #76702 /* ~It's not so bad.~ */ GOTO 25
  IF ~~ THEN REPLY #76703 /* ~You have no idea.~ */ GOTO 27
  IF ~~ THEN REPLY #76704 /* ~You'll never know.~ */ GOTO 35
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #76705 /* ~Then... w-what is it?~ [OH76705] */
  IF ~~ THEN REPLY #76706 /* ~*sigh* Fine. It's <CHARNAME>.~ */ GOTO 26
  IF ~~ THEN REPLY #76707 /* ~Wouldn't you like to know?~ */ GOTO 35
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76708 /* ~Dragonslayer.~ */ GOTO 89
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76708 /* ~Dragonslayer.~ */ EXTERN ~DORNJ~ 664
END

IF ~~ THEN BEGIN 26 // from: 23.0 25.0 27.0
  SAY #76709 /* ~That's not so bad. It's not bad at all, really. <CHARNAME>.~ [OH76709] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 27 // from: 24.1
  SAY #76710 /* ~But now I simply must know what name could possibly be so awful.~ [OH76710] */
  IF ~~ THEN REPLY #76711 /* ~Very well. If you absolutely must, it's... <CHARNAME>.~ */ GOTO 26
  IF ~~ THEN REPLY #76712 /* ~You never will.~ */ GOTO 35
END

IF ~~ THEN BEGIN 28 // from: 22.1
  SAY #76714 /* ~I'd say it's highly unlikely.~ [OH76714] */
  IF ~~ THEN REPLY #76715 /* ~So be it. I am <CHARNAME>.~ */ GOTO 3
  IF ~~ THEN REPLY #76716 /* ~And you are?~ */ GOTO 29
  IF ~~ THEN REPLY #76717 /* ~I'll come back later. Much later.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 28.1
  SAY #76718 /* ~Nice try.~ [OH76718] */
  IF ~~ THEN REPLY #76719 /* ~It was worth a shot. My name is <CHARNAME>.~ */ GOTO 3
  IF ~~ THEN REPLY #76720 /* ~Is there anyone else here I can talk to?~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.1
  SAY #76721 /* ~Oh, sure. There are lots.~ [OH76721] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #76722 /* ~They probably won't talk back, though. They're a bit antisocial.~ [OH76722] */
  IF ~~ THEN REPLY #76723 /* ~I see. Very well. My name is <CHARNAME>.~ */ GOTO 3
  IF ~~ THEN REPLY #76724 /* ~So it's you or nothing, is that it?~ */ GOTO 32
  IF ~~ THEN REPLY #76725 /* ~I'll risk it.~ */ GOTO 35
END

IF ~~ THEN BEGIN 32 // from: 31.1
  SAY #76726 /* ~In a nutshell. Preferably a pistachio. I love pistachios. Hey, you wouldn't happen to have any pistachios on you, would you?~ [OH76726] */
  IF ~~ THEN REPLY #76727 /* ~Why yes, I do.~ */ GOTO 33
  IF ~~ THEN REPLY #76156 /* ~No.~ */ GOTO 36
  IF ~~ THEN REPLY #76728 /* ~THIS. IS. EXHAUSTING. Goodbye.~ */ EXIT
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #76729 /* ~Really?~ [OH76729] */
  IF ~~ THEN REPLY #76730 /* ~No. What was your name again?~ */ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0 36.0
  SAY #76731 /* ~I tell you mine if you tell me yours.~ [OH76731] */
  IF ~~ THEN REPLY #76732 /* ~Fine. I'm <CHARNAME>.~ */ GOTO 3
  IF ~~ THEN REPLY #76733 /* ~I've got to go.~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 24.2 25.1 27.1 31.2 34.1 36.1 37.2 45.1
  SAY #76734 /* ~You'll be back.~ [OH76734] */
  IF ~~ THEN REPLY #76735 /* ~That's what I'm afraid of.~ */ EXIT
END

IF ~~ THEN BEGIN 36 // from: 32.1
  SAY #76736 /* ~Pity.~ [OH76736] */
  IF ~~ THEN REPLY #76737 /* ~What was your name again?~ */ GOTO 34
  IF ~~ THEN REPLY #76738 /* ~Well, it was nice not meeting you.~ */ GOTO 35
END

IF ~~ THEN BEGIN 37 // from: 3.0 5.0 11.0 12.0 13.0 15.0 17.0 19.1 20.1 22.0
  SAY #76739 /* ~You may call me the Great and Magnificent and Also Irresistibly Handsome Filbert!~ [OH76739] */
  IF ~~ THEN REPLY #76740 /* ~It is a pleasure to meet you, Great and Magnificent and Also Irresistibly Handsome Filbert.~ */ GOTO 38
  IF ~~ THEN REPLY #76741 /* ~Do I have to?~ */ GOTO 54
  IF ~~ THEN REPLY #76742 /* ~Yeah, I'm not going to do that. Farewell.~ */ GOTO 35
  IF ~~ THEN REPLY #76743 /* ~What do you know of the summoning stones?~ */ GOTO 39
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #76744 /* ~Call me Fil, please.~ [OH76744] */
  IF ~~ THEN REPLY #76745 /* ~Gladly.~ */ GOTO 46
END

IF ~~ THEN BEGIN 39 // from: 37.3
  SAY #76746 /* ~What do you want to know?~ [OH76746] */
  IF ~~ THEN REPLY #76747 /* ~We need to gather them all to restore the great tree.~ */ GOTO 40
  IF ~~ THEN REPLY #76748 /* ~Where they are, mostly. And how to get them back in the summoning circle where they belong.~ */ GOTO 60
  IF ~~ THEN REPLY #76749 /* ~How I may obtain them.~ */ GOTO 43
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #76750 /* ~Tricky. The stones are spread all over the gorge. Even the nereid has one, and she hardly ever crosses her stream.~ [OH76750] */
  IF ~~ THEN REPLY #76751 /* ~Do you have any?~ */ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #76752 /* ~What? On me?~ [OH76752] */
  IF ~~ THEN REPLY #76753 /* ~I mean can you get any?~ */ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #76754 /* ~Mmmaybe. Just one of them, though. What's it worth to you?~ [OH76754] */
  IF ~~ THEN EXTERN ~DORNJ~ 681
END

IF ~~ THEN BEGIN 43 // from: 39.2
  SAY #76755 /* ~Getting me some crystals probably wouldn't hurt your effort.~ [OH76755] */
  IF ~~ THEN REPLY #76756 /* ~How would I do that?~ */ GOTO 75
  IF ~~ THEN REPLY #76757 /* ~I'll see what I can do.~ */ DO ~AddJournalEntry(90357,INFO)
SetGlobal("OHD_fil_dialog","OH5200",2)
~ EXIT
  IF ~~ THEN REPLY #76758 /* ~Neither would throttling a mouthy dragon.~ */ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.2
  SAY #76759 /* ~No, see, that's where you're wrong. Kill me and you'll never find what you're looking for.~ [OH76759] */
  IF ~~ THEN REPLY #76760 /* ~All right. Where can we find these crystals?~ */ GOTO 75
  IF ~~ THEN REPLY #76761 /* ~It's hidden that well, is it?~ */ GOTO 45
  IF ~~ THEN REPLY #76762 /* ~Right now all I seek is the satisfaction of watching you twist on my friend's sword.~ */ EXTERN ~DORNJ~ 665
END

IF ~~ THEN BEGIN 45 // from: 44.1
  SAY #76763 /* ~Oh yes. You mightn't guess it to look at us, but faerie dragons are masters of concealment.~ [OH76763] */
  IF ~~ THEN REPLY #76764 /* ~Very well. Where can I find these crystals?~ */ GOTO 75
  IF ~~ THEN REPLY #76765 /* ~I'm done wasting my time with you.~ */ GOTO 35
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76766 /* ~I'm pretty good at concealing things too. Want to see me hide a sword in a faerie dragon's body?~ */ GOTO 89
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76766 /* ~I'm pretty good at concealing things too. Want to see me hide a sword in a faerie dragon's body?~ */ EXTERN ~DORNJ~ 665
END

IF ~~ THEN BEGIN 46 // from: 38.0 50.0 58.0
  SAY #76768 /* ~So, what brings you to Resurrection Gorge?~ [OH76768] */
  IF ~~ THEN REPLY #76769 /* ~Did I not mention the summoning stones?~ */ GOTO 53
  IF ~~ THEN REPLY #76770 /* ~It's what'll get us out of here that I'm concerned with.~ */ GOTO 48
  IF ~~ THEN REPLY #76771 /* ~I would find the stones of summoning.~ */ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.2 50.2 56.0
  SAY #76772 /* ~From Vernus's circle in the great tree? Why?~ [OH76772] */
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76773 /* ~My friend here is bound in service to a glabrezu. The circle will help him win his freedom.~ */ EXTERN ~DORNJ~ 678
  IF ~~ THEN REPLY #76774 /* ~It will allow us to restore Resurrection Gorge to its proper state. Will you help us?~ */ GOTO 52
  IF ~~ THEN REPLY #76775 /* ~Because that's the only way we'll be free from this pit.~ */ GOTO 48
  IF ~~ THEN REPLY #76776 /* ~Because there's power in the circle, and I would partake of that power.~ */ GOTO 51
END

IF ~~ THEN BEGIN 48 // from: 46.1 47.2
  SAY #76777 /* ~Hey, that's my home you're talking about there.~ [OH76777] */
  IF ~~ THEN REPLY #76778 /* ~Forgive me, Fil. I wasn't thinking.~ */ GOTO 50
  IF ~~ THEN REPLY #76779 /* ~And a dismal home it is.~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.1
  SAY #76780 /* ~I'll admit it isn't what it used to be, but there's no call for rudeness. I was considering helping you in your quest, but you can forget it now.~ [OH76780] */
  IF ~~ THEN REPLY #76781 /* ~I am truly sorry, Fil. It's... a trying time. But that's no reason to insult your home.~ */ GOTO 50
  IF ~~ THEN REPLY #76782 /* ~Sorry, Fil. I calls 'em like I sees 'em.~ */ GOTO 50
  IF ~~ THEN REPLY #76783 /* ~If you refuse to help us, then there's no reason to let you live. Dorn?~ */ EXTERN ~DORNJ~ 665
END

IF ~~ THEN BEGIN 50 // from: 48.0 49.0 49.1
  SAY #76784 /* ~Not to worry, <CHARNAME>. I realize this place isn't exactly welcoming for people like yourself.~ [OH76784] */
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76785 /* ~Be it ever so humble, there's no place like home.~ */ GOTO 46
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76785 /* ~Be it ever so humble, there's no place like home.~ */ EXTERN ~DORNJ~ 666
  IF ~~ THEN REPLY #76786 /* ~We need to gather the stones of summoning if we're to escape the gorge.~ */ GOTO 47
END

IF ~~ THEN BEGIN 51 // from: 47.3
  SAY #76788 /* ~That's hardly a comforting answer.~ [OH76788] */
  IF ~~ THEN REPLY #76789 /* ~But it is an honest one.~ */ GOTO 59
  IF ~~ THEN REPLY #76790 /* ~Refuse us and you'll experience true discomfort, dragon. What do you know about the stones?~ */ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 47.1 51.1 59.1 59.2 60.0 60.2 63.3 65.0 71.0
  SAY #76791 /* ~As it happens, I do know something of the stones. I'd be happy to help you...~ [OH76791] */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 53 // from: 46.0
  SAY #76792 /* ~From Vernus's circle in the great tree? I don't think so.~ [OH76792] */
  IF ~~ THEN REPLY #76793 /* ~They're what brings us to the gorge. Or, more precisely, the circle they were part of does.~ */ GOTO 59
END

IF ~~ THEN BEGIN 54 // from: 37.1
  SAY #76794 /* ~You could call me Fil, I suppose. Bit dull, though.~ [OH76794] */
  IF ~~ THEN REPLY #76795 /* ~I shall call you Fil.~ */ GOTO 57
  IF ~~ THEN REPLY #76796 /* ~Oh, how I yearn for a dull life.~ */ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.1
  SAY #76797 /* ~You've come to the wrong place for that, friend.~ [OH76797] */
  IF ~~ THEN REPLY #76798 /* ~Well, hopefully it'll be more dull here when we complete the summoning circle in the tree.~ */ GOTO 60
  IF ~~ THEN REPLY #76799 /* ~Then I'll go find another.~ */ EXIT
  IF ~~ THEN REPLY #76800 /* ~We won't be here long. What do you know of the stones?~ */ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.2
  SAY #76801 /* ~Stones?~ [OH76801] */
  IF ~~ THEN REPLY #76802 /* ~The summoning stones.~ */ GOTO 47
END

IF ~~ THEN BEGIN 57 // from: 54.0
  SAY #76803 /* ~Really...?~ [OH76803] */
  IF ~~ THEN REPLY #76804 /* ~Fil will do nicely, I think.~ */ GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #76805 /* ~All right. I guess that's all right.~ [OH76805] */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 59 // from: 51.0 53.0
  SAY #76806 /* ~It won't be easy to restore the circle.~ [OH76806] */
  IF ~~ THEN REPLY #76807 /* ~Nothing here has been, but that is still what we plan to do.~ */ GOTO 60
  IF ~~ THEN REPLY #76808 /* ~Really? But everything up till this point has been sooo easy.~ */ GOTO 52
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76809 /* ~The acquisition of power is worth the effort.~ */ GOTO 52
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76809 /* ~The acquisition of power is worth the effort.~ */ EXTERN ~DORNJ~ 667
END

IF ~~ THEN BEGIN 60 // from: 39.1 55.0 59.0
  SAY #76810 /* ~Why would you want to? The circle's completion wasn't exactly a cause for celebration around these parts.~ [OH76810] */
  IF ~~ THEN REPLY #76811 /* ~A terrible thing happened when the circle was first used. Worse awaits if we cannot fix it.~ */ GOTO 52
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76812 /* ~My friend here is bound in service to a glabrezu. The circle will help him win his freedom.~ */ GOTO 61
  IF ~~ THEN REPLY #76813 /* ~Tell me what you know about the stones.~ */ GOTO 52
END

IF ~~ THEN BEGIN 61 // from: 60.1
  SAY #76814 /* ~Xachrimos?~ [OH76814] */
  IF ~~ THEN GOTO 62
  IF ~  Global("UHD_encountered_xachrimos","GLOBAL",1)
~ THEN REPLY #76815 /* ~Who?~ */ GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 61.0 61.1
  SAY #76816 /* ~The demon who stalks the gorge. Your friend is bound to it?~ [OH76816] */
  IF ~  Dead("ohdxach")
~ THEN REPLY #76817 /* ~No. We've already slain the gorge's demon.~ */ EXTERN ~DORNJ~ 678
  IF ~  Global("UHD_spared_xachrimos","GLOBAL",1)
~ THEN REPLY #76818 /* ~No. We've already dealt with the tanar'ri.~ */ EXTERN ~DORNJ~ 678
  IF ~  !Dead("ohdxach")
!Global("UHD_spared_xachrimos","GLOBAL",1)
~ THEN REPLY #76819 /* ~Actually, it's about the only demon Dorn doesn't follow. He's not exactly discriminating in his quest for ultimate power.~ */ EXTERN ~DORNJ~ 678
END

IF ~~ THEN BEGIN 63 // from:
  SAY #76848 /* ~They're correct, Dorn. I value honesty above all else, with the possible exception of pistachios.~ [OH76848] */
  IF ~~ THEN REPLY #76849 /* ~So will you help us?~ */ GOTO 67
  IF ~~ THEN REPLY #76850 /* ~How much honesty could buy us some summoning stones? Or at least where we may find them?~ */ GOTO 64
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #76851 /* ~You value honesty? Then I offer you this valuable: Tell us where to find the summoning stones, or Dorn's next meal will have dragon as its main course.~ */ GOTO 65
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #76851 /* ~You value honesty? Then I offer you this valuable: Tell us where to find the summoning stones, or Dorn's next meal will have dragon as its main course.~ */ GOTO 52
END

IF ~~ THEN BEGIN 64 // from: 63.1
  SAY #76852 /* ~More than your half-orc's ready to cough up—I can tell just by looking at him. Fortunately, there are other things I desire.~ [OH76852] */
  IF ~~ THEN REPLY #76853 /* ~Such as?~ */ GOTO 73
END

IF ~~ THEN BEGIN 65 // from: 63.2
  SAY #76854 /* ~I've lived I don't know how long with an invisible tanar'ri wandering around. Do you truly believe I can be cowed by you?~ [OH76854] */
  IF ~~ THEN REPLY #76855 /* ~I wasn't trying to threaten you, Fil. I merely wanted to express my companion's anxiousness in regard to finding the summoning stones.~ */ GOTO 52
  IF ~~ THEN REPLY #76856 /* ~You never know until you try. Okay, you obviously have some knowledge of the stones. What'll it take to get you to open up?~ */ EXTERN ~DORNJ~ 680
  IF ~~ THEN REPLY #76857 /* ~I believed you wise enough to understand the nature of our relative positions.~ */ GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.2
  SAY #76858 /* ~You mean your position on the ground and mine out of reach in my tree?~ [OH76858] */
  IF ~~ THEN REPLY #76859 /* ~We'll see how out of reach you are.~ */ EXTERN ~DORNJ~ 679
END

IF ~~ THEN BEGIN 67 // from: 63.0
  SAY #76863 /* ~I would be happy to...~ [OH76863] */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 52.0 67.0
  SAY #76864 /* ~...once you help me.~ [OH76864] */
  IF ~  OR(2)
!IfValidForPartyDialogue("dorn")
Global("OHD_extort","LOCALS",1)
~ THEN REPLY #76865 /* ~Perhaps an arrangement can be reached...~ */ DO ~SetGlobal("OHD_fil_dialog","OH5200",2)
~ GOTO 73
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76865 /* ~Perhaps an arrangement can be reached...~ */ DO ~SetGlobal("OHD_fil_dialog","OH5200",2)
~ EXTERN ~DORNJ~ 681
END

IF ~~ THEN BEGIN 69 // from:
  SAY #76871 /* ~Oh, you don't have anything I want (unless you've got pistachios, that is).~ [OH76871] */
  IF ~~ THEN REPLY #76872 /* ~We don't?~ */ GOTO 70
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #76873 /* ~No.~ [OH76873] */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 71 // from:
  SAY #76878 /* ~You know, I generally like talking to people, but listening to you two, I'm no longer sure why. Oh... I shouldn't lie. I hate talking to people.~ [OH76878] */
  IF ~~ THEN REPLY #76879 /* ~Tell us where to find the stones and we'll leave you in peace.~ */ GOTO 52
END

IF ~~ THEN BEGIN 72 // from:
  SAY #76880 /* ~They are pretty big, now that you mention it.~ [OH76880] */
  IF ~~ THEN EXTERN ~DORNJ~ 684
END

IF ~~ THEN BEGIN 73 // from: 64.0 68.0 70.0
  SAY #76883 /* ~What I want is some crystals.~ [OH76883] */
  IF ~~ THEN REPLY #76884 /* ~That's all?~ */ GOTO 74
  IF ~~ THEN REPLY #76885 /* ~Why?~ */ GOTO 77
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76886 /* ~What I want is some dragon stew.~ */ GOTO 76
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76886 /* ~What I want is some dragon stew.~ */ EXTERN ~DORNJ~ 685
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #76887 /* ~That's it! ~ [OH76887] */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 43.0 44.0 45.0 74.0 77.1
  SAY #76888 /* ~You can find them in the northeast corner of the gorge.~ [OH76888] */
  IF ~~ THEN REPLY #76889 /* ~And if we bring you these crystals, you'll give us the summoning stones?~ */ GOTO 85
  IF ~~ THEN REPLY #76890 /* ~Why don't you go get them yourself?~ */ GOTO 78
  IF ~~ THEN REPLY #76891 /* ~Very well. We'll return when we've got the crystals.~ */ GOTO 86
END

IF ~~ THEN BEGIN 76 // from: 73.2
  SAY #76893 /* ~We'll see who's picking at whose bones come dinnertime, <PRO_RACE>!~ [OH76893] */
  IF ~~ THEN DO ~SetGlobal("OHD_fil_hostile","OH5200",1)
Enemy()
Attack(Player1)
~ EXIT
END

IF ~~ THEN BEGIN 77 // from: 73.1
  SAY #76894 /* ~Since the demon arrived... how to put this? The ladies—the lady dragons, I mean—they've been a little... uptight? In my experience, they find the crystals relaxing.~ [OH76894] */
  IF ~  !Dead("ohdxach")
~ THEN REPLY #76896 /* ~Once we complete the circle, the demon will trouble you no more.~ */ GOTO 84
  IF ~~ THEN REPLY #76897 /* ~Where can we find these crystals?~ */ GOTO 75
END

IF ~~ THEN BEGIN 78 // from: 75.1
  SAY #76898 /* ~You may not have noticed this because it's invisible... but there's a tanar'ri demon wandering around. I'd rather not cross paths with it if at all possible.~ [OH76898] */
  IF ~  Dead("ohdxach")
~ THEN REPLY #76899 /* ~You've no need to fear the demon. It's been slain.~ */ GOTO 79
  IF ~~ THEN REPLY #76900 /* ~You'll need fear the demon no more once we complete the circle and restore the great tree.~ */ GOTO 84
  IF ~~ THEN REPLY #76901 /* ~Understandable. Very well, we'll get you your crystals.~ */ GOTO 86
END

IF ~~ THEN BEGIN 79 // from: 78.0
  SAY #76902 /* ~It has? Seriously?~ [OH76902] */
  IF ~  HasItemEquipedReal("ohdsw2ha","Dorn")
~ THEN REPLY #76903 /* ~Dorn now wields its abyssal blade.~ */ GOTO 80
  IF ~  !HasItemEquipedReal("ohdsw2ha","Dorn")
~ THEN GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 79.0 79.1
  SAY #76904 /* ~That's great news!~ [OH76904] */
  IF ~~ THEN REPLY #76905 /* ~So you'll give us your stones?~ */ GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 80.0
  SAY #76906 /* ~Stone, singular. We've only got one, but it's very nice.~ [OH76906] */
  IF ~~ THEN REPLY #76907 /* ~And you'll let us have it?~ */ GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 81.0
  SAY #76908 /* ~Sure, but I still want the crystals.~ [OH76908] */
  IF ~~ THEN REPLY #76909 /* ~But we slew the demon!~ */ GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #76910 /* ~And hey, good job on that. But I'd still rather you collect the crystals. There's plenty of danger in the gorge beyond the demon.~ [OH76910] */
  IF ~~ THEN REPLY #76911 /* ~Very well. We'll return when we've got the crystals.~ */ GOTO 86
END

IF ~~ THEN BEGIN 84 // from: 77.0 78.1
  SAY #76912 /* ~I admire your confidence, but you're not the first to make that claim. So if it's all the same to you: crystals for the Great, Magnificent, and Handsome One first, summoning stone for half-orc and his buddies second.~ [OH76912] */
  IF ~~ THEN REPLY #76913 /* ~And if we supply you with crystals, you'll give us the summoning stones?~ */ GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 75.0 84.0
  SAY #76914 /* ~We've only got one. It's very nice though. Pink, if memory serves.~ [OH76914] */
  IF ~~ THEN REPLY #76915 /* ~Very well. We'll return when we've got the crystals.~ */ GOTO 86
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76916 /* ~So now we're getting crystals. Wonderful. Did Azothet mention we'd be bartering semi-precious stones with faerie dragons when she told you about this place, Dorn?~ */ EXTERN ~DORNJ~ 685
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76917 /* ~Pink, you say? That shouldn't be too hard to find in this pit's murk. Which means you have officially outlived your usefulness.~ */ GOTO 89
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76917 /* ~Pink, you say? That shouldn't be too hard to find in this pit's murk. Which means you have officially outlived your usefulness.~ */ EXTERN ~DORNJ~ 685
END

IF ~~ THEN BEGIN 86 // from: 75.2 78.2 83.0 85.0
  SAY #76919 /* ~Watch your step. There's some nasty things out there.~ [OH76919] */
  IF ~~ THEN DO ~AddJournalEntry(90357,INFO)
SetGlobal("OHD_fil_dialog","OH5200",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 686
END

IF ~~ THEN BEGIN 87 // from:
  SAY #76920 /* ~You try to help some people, and this is the thanks you get...~ [OH76920] */
  IF ~~ THEN DO ~AddJournalEntry(90357,INFO)
SetGlobal("OHD_fil_dialog","OH5200",2)
~ EXIT
END

IF ~~ THEN BEGIN 88 // from: 90.0
  SAY #76926 /* ~Better than that, I can get you one.~ [OH76926] */
  IF ~~ THEN REPLY #76927 /* ~We need them all.~ */ GOTO 91
END

IF ~~ THEN BEGIN 89 // from: 25.2 45.2 85.2
  SAY #76928 /* ~Fool! You'll regret crossing the Great and Magnificent and Also Irresistibly Handsome Filbert!~ [OH76928] */
  IF ~~ THEN DO ~SetGlobal("OHD_fil_hostile","OH5200",2)
Enemy()
Attack(Player1)
~ EXIT
END

IF WEIGHT #0 ~  Global("OHD_fil_hostile","OH5200",3)
~ THEN BEGIN 90 // from:
  SAY #76929 /* ~No more, please, I beg you! I'll give you what you want; just spare me.~ [OH76929] */
  IF ~~ THEN REPLY #76930 /* ~You know where we can find the summoning stones?~ */ DO ~SetGlobal("OHD_fil_hostile","OH5200",5)
~ GOTO 88
  IF ~~ THEN REPLY #76931 /* ~You have the stones?~ */ DO ~SetGlobal("OHD_fil_hostile","OH5200",5)
~ GOTO 91
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76932 /* ~You had your chance, dragon. I'll not grant you another.~ */ DO ~SetGlobal("OHD_fil_hostile","OH5200",5)
~ GOTO 95
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76932 /* ~You had your chance, dragon. I'll not grant you another.~ */ DO ~SetGlobal("OHD_fil_hostile","OH5200",5)
~ EXTERN ~DORNJ~ 689
END

IF ~~ THEN BEGIN 91 // from: 88.0 90.1 93.0
  SAY #76933 /* ~We only have one! It's pink!~ [OH76933] */
  IF ~~ THEN REPLY #76934 /* ~I regret that it came to this, Fil. But we need that stone.~ */ DO ~GiveItem("OHDSUMS2",Player1)
~ EXIT
  IF ~~ THEN REPLY #76935 /* ~It sounds delightful. If you'd be so good as to get it for us before we finish killing you, I'd be very appreciative. So appreciative we might stop killing you.~ */ DO ~GiveItem("OHDSUMS2",Player1)
~ EXIT
  IF ~~ THEN REPLY #76936 /* ~Its color matters not. Hand it over.~ */ DO ~GiveItem("OHDSUMS2",Player1)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 96 even though they appear after this state */
~  Global("OHD_fil_hostile","OH5200",4)
~ THEN BEGIN 92 // from:
  SAY #76937 /* ~Mercy! The Great and Magnificent and Also Incredibly Handsome Filbert begs you!~ [OH76937] */
  IF ~~ THEN REPLY #76938 /* ~Give us what we want and you may yet live.~ */ DO ~SetGlobal("OHD_fil_hostile","OH5200",5)
~ GOTO 93
  IF ~~ THEN REPLY #76939 /* ~WHO begs us?~ */ DO ~SetGlobal("OHD_fil_hostile","OH5200",5)
~ GOTO 94
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76940 /* ~If you'd left out the adjectives, I might have spared you, dragon.~ */ DO ~SetGlobal("OHD_fil_hostile","OH5200",5)
~ GOTO 95
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76940 /* ~If you'd left out the adjectives, I might have spared you, dragon.~ */ DO ~SetGlobal("OHD_fil_hostile","OH5200",5)
~ EXTERN ~DORNJ~ 689
END

IF ~~ THEN BEGIN 93 // from: 92.0 94.0
  SAY #76941 /* ~Anything! Anything for my life! What you want?~ [OH76941] */
  IF ~~ THEN REPLY #76942 /* ~The summoning stones from the great tree's circle.~ */ GOTO 91
END

IF ~~ THEN BEGIN 94 // from: 92.1
  SAY #76943 /* ~The Great and Magnificent Fi... F... Me, Fil, just Fil! I beg you, spare me!~ [OH76943] */
  IF ~~ THEN REPLY #76944 /* ~We'll consider it if you give us what we seek.~ */ GOTO 93
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76945 /* ~Let me think about this for a second... Nnnno.~ */ GOTO 95
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76945 /* ~Let me think about this for a second... Nnnno.~ */ EXTERN ~DORNJ~ 689
END

IF ~~ THEN BEGIN 95 // from: 90.2 92.2 94.1
  SAY #76947 /* ~The Great and Magnificent Fil spits upon you, <PRO_RACE>!~ [OH76947] */
  IF ~~ THEN REPLY #76948 /* ~Look out, his attacks will be adorable!~ */ DO ~Enemy()
Attack(Player1)
~ EXIT
END

IF WEIGHT #2 ~  Global("OHD_fil_dialog","OH5200",2)
~ THEN BEGIN 96 // from:
  SAY #76949 /* ~<CHARNAME>! You've returned! Did you bring my crystals?~ [OH76949] */
  IF ~  !PartyHasItem("ohdcryst")
~ THEN REPLY #77211 /* ~Not yet.~ */ EXIT
  IF ~  !PartyHasItem("ohdcryst")
~ THEN REPLY #77012 /* ~Nah. Thanks for the stone, though.~ */ GOTO 117
  IF ~  PartyHasItem("ohdcryst")
~ THEN REPLY #76950 /* ~We have.~ */ GOTO 97
  IF ~  PartyHasItem("ohdcryst")
~ THEN REPLY #76951 /* ~We brought crystals. They're staying with us until you hand over the summoning stone.~ */ GOTO 101
  IF ~  PartyHasItem("ohdcryst")
~ THEN REPLY #76952 /* ~Do you have the summoning stone?~ */ GOTO 98
END

IF ~~ THEN BEGIN 97 // from: 96.2
  SAY #76953 /* ~That's excellent. Give them to me and I'll fetch your summoning stone.~ [OH76953] */
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76954 /* ~Here you go—~ */ EXTERN ~DORNJ~ 690
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76954 /* ~Here you go—~ */ GOTO 99
  IF ~~ THEN REPLY #76955 /* ~No, I think you'll bring us the summoning stone first.~ */ GOTO 101
  IF ~~ THEN REPLY #76956 /* ~My patience with you is nearly at an end, dragon. Bring me the stone. Now.~ */ GOTO 108
END

IF ~~ THEN BEGIN 98 // from: 96.4
  SAY #76957 /* ~Not on me, but I can get it easily enough once you've given me the crystals.~ [OH76957] */
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76958 /* ~Excellent. I have the crystals right here—~ */ GOTO 99
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76958 /* ~Excellent. I have the crystals right here—~ */ EXTERN ~DORNJ~ 690
  IF ~~ THEN REPLY #76959 /* ~I'd be more comfortable if you brought us the stone first.~ */ GOTO 101
  IF ~~ THEN REPLY #76960 /* ~Get us the stone and, if I'm feeling charitable, then you'll get the crystals.~ */ GOTO 100
END

IF ~~ THEN BEGIN 99 // from: 97.1 98.0
  SAY #76961 /* ~Great, hand them over.~ [OH76961] */
  IF ~~ THEN REPLY #76962 /* ~First let's see the stone.~ */ GOTO 101
END

IF ~~ THEN BEGIN 100 // from: 98.3
  SAY #76964 /* ~And if you aren't feeling charitable?~ [OH76964] */
  IF ~~ THEN REPLY #76965 /* ~Then you'll get something from Dorn.~ */ GOTO 108
END

IF ~~ THEN BEGIN 101 // from: 96.3 97.2 98.2 99.0
  SAY #76966 /* ~You don't trust the Great and Magnificent and Also Incredibly Handsome Filbert?~ [OH76966] */
  IF ~~ THEN REPLY #76967 /* ~I'm finding it very difficult to trust anyone and anything in Resurrection Gorge.~ */ GOTO 102
  IF ~~ THEN REPLY #76968 /* ~I've found "verify before trusting" to be a very handy policy.~ */ GOTO 103
END

IF ~~ THEN BEGIN 102 // from: 101.0
  SAY #76969 /* ~I suppose I can understand that. All right, wait here a minute; I'll go get your stone.~ [OH76969] */
  IF ~~ THEN GOTO 109
END

IF ~~ THEN BEGIN 103 // from: 101.1
  SAY #76970 /* ~Ah, come on. This is your old buddy Fil you're talking to.~ [OH76970] */
  IF ~~ THEN REPLY #76971 /* ~My "old buddy" who sent me to pick crystals right over an ankheg nest.~ */ GOTO 104
  IF ~~ THEN REPLY #76972 /* ~I won't be talking to him much longer if he doesn't provide what he promised us.~ */ GOTO 108
END

IF ~~ THEN BEGIN 104 // from: 103.0
  SAY #76973 /* ~Ah. Ran into the ankhegs, did you? Are there any left...?~ [OH76973] */
  IF ~~ THEN REPLY #76974 /* ~None.~ */ GOTO 105
  IF ~~ THEN REPLY #76975 /* ~Go over there and find out for yourself.~ */ GOTO 106
  IF ~~ THEN REPLY #76976 /* ~Many. Their infestation grows by the minute. Soon they'll have overrun the gorge.~ */ GOTO 107
END

IF ~~ THEN BEGIN 105 // from: 104.0
  SAY #76977 /* ~That's the best news since... well, since I heard you'd brought me some crystals.~ [OH76977] */
  IF ~~ THEN REPLY #76978 /* ~Which I'll be happy to hand over once you bring us the stone.~ */ GOTO 108
END

IF ~~ THEN BEGIN 106 // from: 104.1
  SAY #76979 /* ~I don't think I'll be doing that. Maybe I can talk Tornyn into it. He's stupid...~ [OH76979] */
  IF ~~ THEN REPLY #76980 /* ~Decide what to do on your own time. The stone?~ */ GOTO 108
END

IF ~~ THEN BEGIN 107 // from: 104.2
  SAY #76981 /* ~That's terrible!~ [OH76981] */
  IF ~~ THEN REPLY #76982 /* ~It will be if we don't restore the great tree. But to do that you know what we need.~ */ GOTO 108
END

IF ~~ THEN BEGIN 108 // from: 97.3 100.0 103.1 105.0 106.0 107.0
  SAY #76983 /* ~All right, all right. Just wait here a few minutes.~ [OH76983] */
  IF ~~ THEN GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 102.0 108.0
  SAY #76984 /* ~And there's your stone. Satisfied?~ [OH76984] */
  IF ~~ THEN REPLY #76985 /* ~Very. Here are the crystals we collected.~ */ DO ~GiveItem("OHDSUMS2",Player1)
~ GOTO 112
  IF ~~ THEN REPLY #76986 /* ~As satisfied as I can be while I'm stuck in this gloom-filled pit.~ */ DO ~GiveItem("OHDSUMS2",Player1)
~ GOTO 118
  IF ~~ THEN REPLY #76987 /* ~You only have the one stone?~ */ DO ~GiveItem("OHDSUMS2",Player1)
~ GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 109.2
  SAY #76988 /* ~HAD the one stone. It's yours now.~ [OH76988] */
  IF ~~ THEN REPLY #76989 /* ~And we thank you for it.~ */ GOTO 118
  IF ~~ THEN REPLY #76990 /* ~Then why am I still talking to you?~ */ GOTO 115
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #76991 /* ~Yes. Yes, it is. Which means you've outlived your usefulness.~ */ GOTO 111
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #76991 /* ~Yes. Yes, it is. Which means you've outlived your usefulness.~ */ EXTERN ~DORNJ~ 691
END

IF ~~ THEN BEGIN 111 // from: 110.2
  SAY #76993 /* ~Treacherous <PRO_RACE>! I'll gnaw your eyes out for this!~ [OH76993] */
  IF ~~ THEN DO ~Enemy()
Attack(Player1)
~ EXIT
END

IF ~~ THEN BEGIN 112 // from: 109.0 118.0
  SAY #76994 /* ~Oh. Oh yeah. These will turn Oleska's head away from that great oaf Tornyn.~ [OH76994] */
  IF ~~ THEN REPLY #76995 /* ~Good luck to you, Fil.~ */ DO ~SetGlobal("OHD_fil_dialog","OH5200",3)
TakePartyItem("OHDCRYST")
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #76996 /* ~So everything we did was for love. I should feel good about that... Nope.~ */ DO ~SetGlobal("OHD_fil_dialog","OH5200",3)
TakePartyItem("OHDCRYST")
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #76997 /* ~They might, if she ever saw them.~ */ GOTO 113
END

IF ~~ THEN BEGIN 113 // from: 112.2
  SAY #76998 /* ~What's that supposed to mean?~ [OH76998] */
  IF ~~ THEN REPLY #76999 /* ~It means I put a lot of effort into collecting these crystals, and I'm not going to part with them now.~ */ GOTO 114
END

IF ~~ THEN BEGIN 114 // from: 113.0
  SAY #77000 /* ~But—we had a deal!~ [OH77000] */
  IF ~  !IfValidForPartyDialogue("dorn")
CheckStatLT(Player1,14,DEX)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #77001 /* ~Now we have a new deal. You leave now and we won't kill you.~ */ GOTO 117
  IF ~  !IfValidForPartyDialogue("dorn")
CheckStatGT(Player1,13,DEX)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #77001 /* ~Now we have a new deal. You leave now and we won't kill you.~ */ DO ~EscapeArea()
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #77001 /* ~Now we have a new deal. You leave now and we won't kill you.~ */ EXTERN ~DORNJ~ 692
END

IF ~~ THEN BEGIN 115 // from: 110.1
  SAY #77002 /* ~Who wouldn't take the opportunity to chat with the Great and Magnificent—~ [OH77002] */
  IF ~~ THEN REPLY #77003 /* ~We'll be going now.~ */ GOTO 118
END

IF ~~ THEN BEGIN 116 // from:
  SAY #77008 /* ~Harmless? You want to see harmless, you treacherous, hairy mongrels? I'll show you!~ [OH77008] */
  IF ~~ THEN DO ~Enemy()
Attack(Player1)
~ EXIT
END

IF ~~ THEN BEGIN 117 // from: 96.1 114.0 118.1 122.1
  SAY #77009 /* ~Give me my crystals, you hairy, wingless conniver!~ [OH77009] */
  IF ~~ THEN DO ~Enemy()
Attack(Player1)
~ EXIT
END

IF ~~ THEN BEGIN 118 // from: 109.1 110.0 115.0
  SAY #77010 /* ~Now I believe you have something for me?~ [OH77010] */
  IF ~~ THEN REPLY #77011 /* ~Ah yes, the crystals.~ */ GOTO 112
  IF ~~ THEN REPLY #77012 /* ~Nah. Thanks for the stone, though.~ */ GOTO 117
  IF ~~ THEN REPLY #77013 /* ~Actually, I've something I want to give you first...~ */ GOTO 119
END

IF ~~ THEN BEGIN 119 // from: 118.2
  SAY #77014 /* ~Really? That's great, though I must admit you never struck me as a giving type—~ [OH77014] */
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #77015 /* ~...a swift death.~ */ GOTO 122
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #77015 /* ~...a swift death.~ */ EXTERN ~DORNJ~ 693
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #92418 /* ~...A compliment. You really are rather a magnificently handsome creature.~ */ GOTO 120
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #92418 /* ~...A compliment. You really are rather a magnificently handsome creature.~ */ EXTERN ~DORNJ~ 693
END

IF ~~ THEN BEGIN 120 // from: 119.2
  SAY #92427 /* ~Well, thank you for saying so—and allow me to commend your keen powers of observation.~ [OH92427] */
  IF ~~ THEN REPLY #77021 /* ~Here are the crystals.~ */ DO ~TakePartyItem("OHDCRYST")
~ GOTO 121
END

IF ~~ THEN BEGIN 121 // from: 120.0
  SAY #92429 /* ~And here's your stone. It's been a pleasure doing business with you.~ [OH92429] */
  IF ~~ THEN DO ~SetGlobal("OHD_fil_dialog","OH5200",3)
GiveItem("OHDSUMS2",Player1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 122 // from: 119.0
  SAY #77017 /* ~You don't want to do this, <CHARNAME>. Just give me the crystals and we'll forget the last ten seconds ever happened.~ [OH77017] */
  IF ~~ THEN REPLY #77018 /* ~Don't get your tail in a knot, Fil. Of course I'm going to give you the crystals. They're no use to me.~ */ GOTO 123
  IF ~~ THEN REPLY #77019 /* ~It's the next ten seconds you'll want to forget.~ */ GOTO 117
END

IF ~~ THEN BEGIN 123 // from: 122.0
  SAY #77020 /* ~Oh, you were joking. Good one...~ [OH77020] */
  IF ~~ THEN REPLY #77021 /* ~Here are the crystals.~ */ DO ~TakePartyItem("OHDCRYST")
~ GOTO 124
END

IF ~~ THEN BEGIN 124 // from: 123.0
  SAY #77022 /* ~And here's the stone. And here's me going back to my tree as fast as my wings will carry me...~ [OH77022] */
  IF ~~ THEN DO ~SetGlobal("OHD_fil_dialog","OH5200",3)
GiveItem("OHDSUMS2",Player1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 125 // from:
  SAY #77023 /* ~Try and steal my summoning stone, will you? I'll show you who's worthy of the half-orc's blade—~ [OH77023] */
  IF ~~ THEN GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 125.0
  SAY #77024 /* ~Wait, that came out wrong—~ [OH77024] */
  IF ~~ THEN EXTERN ~DORNJ~ 694
END

IF ~~ THEN BEGIN 127 // from:
  SAY #77026 /* ~I'd say it's been a pleasure dealing with you, but the truth is the tanar'ri's not looking so bad anymore. Farewell—no, don't. Fare poorly, you filthy stenchmonster.~ [OH77026] */
  IF ~~ THEN REPLY #77027 /* ~You should hope for our success, Fil. If we fail, the gorge will pay the price.~ */ EXIT
  IF ~~ THEN REPLY #77028 /* ~Back at you, you delusional seagull.~ */ EXIT
  IF ~~ THEN REPLY #77029 /* ~Count yourself lucky I've more important matters to deal with right now, dragon.~ */ EXIT
END
