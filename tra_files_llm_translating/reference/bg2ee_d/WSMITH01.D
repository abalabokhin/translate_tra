// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WSMITH01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WSMITH01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #59654 /* ~Eh? Who's there? Some <GIRLBOY> <RACE> wanderin' in me smithy, I see. I rarely gets visitors, with the blisterin' heat and all... something I can do for ye, <GIRLBOY>?~ */
  IF ~~ THEN REPLY #59658 /* ~Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #59659 /* ~What do you have for sale here?~ */ GOTO 2
  IF ~~ THEN REPLY #59660 /* ~Well, you can stop calling me "<GIRLBOY>," for starters.~ */ GOTO 3
  IF ~~ THEN REPLY #59661 /* ~No thanks. I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #59662 /* ~My name be Cromwell. Now mayhap ye'll tell me who ye are, aye?~ */
  IF ~CheckStatGT(LastTalkedToBy,12,CHR)~ THEN REPLY #59664 /* ~I am <GABBER>. Pleased to meet you.~ */ GOTO 5
  IF ~CheckStatLT(LastTalkedToBy,13,CHR)~ THEN REPLY #59665 /* ~I am <GABBER>, if you really must know.~ */ GOTO 6
  IF ~~ THEN REPLY #59667 /* ~You don't need to know my name, I'm sure.~ */ GOTO 7
  IF ~~ THEN REPLY #59668 /* ~Forget introductions, I just want to see what you have for sale.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.3 3.3 5.0 6.0 7.0 58.1
  SAY #59670 /* ~I be not selling ye anything. I be the finest blacksmith in Athkatla, and I works on commission only. I can make most anything ye desire.~ */
  IF ~~ THEN REPLY #59671 /* ~What sorts of things do you make?~ */ GOTO 8
  IF ~~ THEN REPLY #59672 /* ~Can you make magical armor and weapons and the like?~ */ GOTO 8
  IF ~~ THEN REPLY #59673 /* ~Well, I'll be on my way, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #59676 /* ~As ye wish. I meant no offense by it, friend. Is there something else ye wish Cromwell to call ye by instead?~ */
  IF ~~ THEN REPLY #59677 /* ~I am <GABBER>. Pleased to meet you.~ */ GOTO 5
  IF ~~ THEN REPLY #59678 /* ~I am <GABBER>, if you really must know.~ */ GOTO 6
  IF ~~ THEN REPLY #59679 /* ~You don't need to know my name, I'm sure.~ */ GOTO 7
  IF ~~ THEN REPLY #59680 /* ~Forget introductions, I just want to see what you have for sale.~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 0.3 2.2 5.2 6.3 7.3 9.2
  SAY #59681 /* ~Mind the mess on yer way out, <GIRLBOY>. Me apprentice just returned to Abdar, sure enough, and I've no patience for housekeeping.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0 3.0
  SAY #59682 /* ~Aye. Welcome to me smithy, <GABBER>. Was there something that ye needed from an old dwarf, mayhap?~ */
  IF ~~ THEN REPLY #59683 /* ~I would like to see what you have for sale.~ */ GOTO 2
  IF ~~ THEN REPLY #59684 /* ~What sort of smithing do you do?~ */ GOTO 8
  IF ~~ THEN REPLY #59685 /* ~Not really. I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 1.1 3.1
  SAY #59687 /* ~Nay, I care not... but ye're in me smithy, and it be only polite. Now, <GABBER>... be there something ye need from an old dwarf, or does ye just like the smoke?~ */
  IF ~~ THEN REPLY #59688 /* ~I would like to see what you have for sale.~ */ GOTO 2
  IF ~~ THEN REPLY #59689 /* ~What sort of smithing do you do?~ */ GOTO 8
  IF ~~ THEN REPLY #59690 /* ~And what if I said I only want to look around?~ */ GOTO 10
  IF ~~ THEN REPLY #59691 /* ~Not really. I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 1.2 3.2
  SAY #59692 /* ~That be true, but it be me own smithy here, and you be the guest. But I care not. Mayhap ye'll tell me what ye wish from an old dwarf and be on yer way, aye?~ */
  IF ~~ THEN REPLY #59693 /* ~I would like to see what you have for sale.~ */ GOTO 2
  IF ~~ THEN REPLY #59694 /* ~What sort of smithing do you do?~ */ GOTO 8
  IF ~~ THEN REPLY #59695 /* ~And what if I said I only want to look around?~ */ GOTO 10
  IF ~~ THEN REPLY #59696 /* ~Not really. I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 2.0 2.1 5.1 6.1 7.1 58.0
  SAY #59697 /* ~I've made armor from the scales of a basilisk, a helmet from a cockatrice... items to put fear into the hearts of the bloody gods themselves. Hah! ~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToCromwell","LOCALS",1)~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #59698 /* ~All of me work be done from commissions. Give me the ingredients, and I can forge an item of power, sure enough. 'Tis a good living for a smith of me skills.~ */
  IF ~~ THEN REPLY #59699 /* ~Do I have anything you could forge into an item?~ */ GOTO 13
  IF ~~ THEN REPLY #59700 /* ~What sorts of things would you need in order to make something?~ */ GOTO 11
  IF ~~ THEN REPLY #59701 /* ~I suppose so. I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 10 // from: 6.2 7.2
  SAY #59702 /* ~Well, that be your choice. There be only scrap metals an' such about... hardly something to interest ye, I'm sure, but ye can never tell about some folk.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1 58.2
  SAY #59703 /* ~Well now, that depends. Rare scales or husks, mayhap, or a magical metal I could forge. Even the pieces to a larger item can be repaired. My skills are many.~ */
  IF ~~ THEN REPLY #59704 /* ~Do I have anything you could forge into something, then?~ */ GOTO 13
  IF ~~ THEN REPLY #59705 /* ~I see. I'll be going, then.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.1 53.7 54.6 55.2 58.4
  SAY #59706 /* ~Another time, then, me friend. Cromwell wishes ye a fair journey.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.0 11.0 58.3
  SAY #59707 /* ~Hmmm... I couldn't rightly say. Let me have a look into yer goods, then. A minute of rummagin' and I'll know fer sure, aye?~ */
  IF ~!PartyHasItem("scaleb")
!PartyHasItem("scaler")
!PartyHasItem("misc12")
!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
!PartyHasItem("misc5k")~ THEN GOTO 14
  IF ~OR(3)
PartyHasItem("scaleb")
PartyHasItem("scaler")
PartyHasItem("misc12")~ THEN GOTO 15
  IF ~!PartyHasItem("scaleb")
!PartyHasItem("scaler")
!PartyHasItem("misc12")
OR(2)
PartyHasItem("scrlag")
PartyHasItem("hamm07")~ THEN GOTO 20
  IF ~!PartyHasItem("scaleb")
!PartyHasItem("scaler")
!PartyHasItem("misc12")
!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
OR(3)
PartyHasItem("sw1h54a")
PartyHasItem("sw1h54b")
PartyHasItem("sw1h54c")~ THEN GOTO 28
  IF ~!PartyHasItem("scaleb")
!PartyHasItem("scaler")
!PartyHasItem("misc12")
!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
OR(2)
PartyHasItem("bow19a")
PartyHasItem("bow19b")~ THEN GOTO 34
  IF ~!PartyHasItem("scaleb")
!PartyHasItem("scaler")
!PartyHasItem("misc12")
!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
OR(2)
PartyHasItem("halb09a")
PartyHasItem("halb09b")~ THEN GOTO 39
  IF ~!PartyHasItem("scaleb")
!PartyHasItem("scaler")
!PartyHasItem("misc12")
!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
OR(2)
PartyHasItem("misc8u")
PartyHasItem("sw2h15a")~ THEN GOTO 44
  IF ~!PartyHasItem("scaleb")
!PartyHasItem("scaler")
!PartyHasItem("misc12")
!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
PartyHasItem("misc5k")~ THEN GOTO 49
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #59708 /* ~Hmm. Nay... nay. Ye've nothing amongst yer goods that I could work with. If ye come across anything interesting later, friend, ye knows where to come, aye?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #59709 /* ~Hmmm... what's this? Some kind of scale from a beastie, aye?~ */
  IF ~PartyHasItem("scaleb")~ THEN GOTO 16
  IF ~!PartyHasItem("scaleb")
PartyHasItem("scaler")~ THEN GOTO 17
  IF ~!PartyHasItem("scaleb")
!PartyHasItem("scaler")
PartyHasItem("misc12")~ THEN GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #59710 /* ~Aye, ye've collected the scales of a shadow dragon. By the Soul Forger, 'tis a grand sight. I can make a suit of armor from yon scales, if ye like.~ */
  IF ~~ THEN REPLY #59712 /* ~What would that involve?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",1)~ GOTO 53
  IF ~PartyHasItem("scaler")~ THEN REPLY #59713 /* ~I don't think so. Do I have anything else useful?~ */ GOTO 17
  IF ~!PartyHasItem("scaler")
PartyHasItem("misc12")~ THEN REPLY #59714 /* ~I don't think so. Do I have anything else useful?~ */ GOTO 18
  IF ~!PartyHasItem("scaler")
!PartyHasItem("misc12")~ THEN REPLY #59715 /* ~I don't think so. Do I have anything else useful?~ */ GOTO 19
END

IF ~~ THEN BEGIN 17 // from: 15.1 16.1 53.1
  SAY #59716 /* ~Ah! Scales from a red dragon, a beast of the Dread Flame. It shall make a grand suit of armor if ye wish, me friend. Does that hold yer interest?~ */
  IF ~~ THEN REPLY #59717 /* ~What's involved in that?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",2)~ GOTO 53
  IF ~PartyHasItem("misc12")~ THEN REPLY #59718 /* ~I don't think so. Do I have anything else useful?~ */ GOTO 18
  IF ~!PartyHasItem("misc12")~ THEN REPLY #59719 /* ~I don't think so. Do I have anything else useful?~ */ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 15.2 16.2 17.1 53.2 53.3
  SAY #59720 /* ~Hmmm. Ye've the husk of an ankheg, I see. A comrade in Beregost taught me to make a fine suit of armor from the beastie. Would ye like to commission a suit?~ */
  IF ~~ THEN REPLY #59721 /* ~What's involved in that?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",3)~ GOTO 53
  IF ~~ THEN REPLY #59722 /* ~I don't think so. Do I have anything else of interest?~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 16.3 17.2 18.1 53.4 53.5 53.6
  SAY #59723 /* ~I'll take another look for meself here. Hmmm...~ */
  IF ~OR(2)
PartyHasItem("scrlag")
PartyHasItem("hamm07")~ THEN GOTO 20
  IF ~!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
OR(3)
PartyHasItem("sw1h54a")
PartyHasItem("sw1h54b")
PartyHasItem("sw1h54c")~ THEN GOTO 28
  IF ~!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
OR(2)
PartyHasItem("bow19a")
PartyHasItem("bow19b")~ THEN GOTO 34
  IF ~!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
OR(2)
PartyHasItem("halb09a")
PartyHasItem("halb09b")~ THEN GOTO 39
  IF ~!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
OR(2)
PartyHasItem("misc8u")
PartyHasItem("sw2h15a")~ THEN GOTO 44
  IF ~!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
PartyHasItem("misc5k")~ THEN GOTO 49
  IF ~!PartyHasItem("scrlag")
!PartyHasItem("hamm07")
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
!PartyHasItem("misc5k")~ THEN GOTO 52
END

IF ~~ THEN BEGIN 20 // from: 13.2 19.0
  SAY #59724 /* ~Aye now, what have we here?~ */
  IF ~PartyHasItem("scrlag")
!PartyHasItem("hamm07")~ THEN GOTO 21
  IF ~!PartyHasItem("scrlag")
PartyHasItem("hamm07")~ THEN GOTO 24
  IF ~PartyHasItem("scrlag")
PartyHasItem("hamm07")
OR(2)
!PartyHasItem("brac06")
!PartyHasItem("belt08")~ THEN GOTO 25
  IF ~PartyHasItem("scrlag")
PartyHasItem("hamm07")
PartyHasItem("brac06")
PartyHasItem("belt08")~ THEN GOTO 26
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #59725 /* ~Ye've a scroll with the true name of the thunderhammer, Crom Faeyr. Had ye a hammer of thunderbolts, gauntlets of ogre power, and a girdle of frost giant strength, I could combine 'em and forge it.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0 24.0 25.0
  SAY #59726 /* ~But ye don't, so I cannae help ye. If ye can collect the scroll and all three items later, keep them on hand. Crom Faeyr is worth the effort, my friend.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0 27.1 55.1
  SAY #59727 /* ~Let me see if ye've anything else in yer packs now...~ */
  IF ~OR(3)
PartyHasItem("sw1h54a")
PartyHasItem("sw1h54b")
PartyHasItem("sw1h54c")~ THEN GOTO 28
  IF ~!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
OR(2)
PartyHasItem("bow19a")
PartyHasItem("bow19b")~ THEN GOTO 34
  IF ~!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
OR(2)
PartyHasItem("halb09a")
PartyHasItem("halb09b")~ THEN GOTO 39
  IF ~!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
OR(2)
PartyHasItem("misc8u")
PartyHasItem("sw2h15a")~ THEN GOTO 44
  IF ~!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
PartyHasItem("misc5k")~ THEN GOTO 49
  IF ~!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")
!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
!PartyHasItem("misc5k")~ THEN GOTO 52
END

IF ~~ THEN BEGIN 24 // from: 20.1
  SAY #59728 /* ~I see ye've the hammer of thunderbolts? Had ye gauntlets of ogre power, a girdle of frost giant strength, and scroll with the thunderhammer's true name, I could forge a mighty weapon.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 25 // from: 20.2
  SAY #59730 /* ~Ah, ye've a hammer of thunderbolts and a scroll with the true name of the thunderhammer, Crom Faeyr. If ye had gauntlets of ogre power and a girdle of frost giant strength, I could forge the great weapon.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 26 // from: 20.3
  SAY #59731 /* ~Hmm... Ye've a hammer of thunderbolts, gauntlets of ogre power, a girdle of frost giant strength, and a scroll with the thunderhammer's true name... Crom Faeyr.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #59732 /* ~ 'Tis a collection that would widen the eyes of the Soul Forger himself. I could create the Crom Faeyr for ye, friend... if ye've the interest, of course.~ */
  IF ~~ THEN REPLY #59733 /* ~What would that involve?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",4)~ GOTO 55
  IF ~~ THEN REPLY #59734 /* ~No, I don't think so. Do I have anything else of interest?~ */ GOTO 23
END

IF ~~ THEN BEGIN 28 // from: 13.3 19.1 23.0
  SAY #59735 /* ~Eh? Ye've part of some sword here, is it? Let me see...~ */
  IF ~PartyHasItem("sw1h54a")
OR(2)
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54c")~ THEN GOTO 29
  IF ~PartyHasItem("sw1h54b")
OR(2)
!PartyHasItem("sw1h54a")
!PartyHasItem("sw1h54c")~ THEN GOTO 30
  IF ~PartyHasItem("sw1h54c")
OR(2)
!PartyHasItem("sw1h54b")
!PartyHasItem("sw1h54a")~ THEN GOTO 31
  IF ~PartyHasItem("sw1h54a")
PartyHasItem("sw1h54b")
PartyHasItem("sw1h54c")~ THEN GOTO 32
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #59736 /* ~Well, ye've the hilt of a sword here, but I would need both the blade and the pommel gem in order to forge it into one piece. A pity.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 30 // from: 28.1
  SAY #59737 /* ~Well, ye've the blade of a sword here indeed. But I would need both its pommel gem and the sword's hilt in order to forge it into one piece for ye. A pity.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 31 // from: 28.2
  SAY #59738 /* ~Hmmm. A pretty enough pommel gem, but without the blade or the hilt of the weapon, I cannae forge it into one piece for ye. A pity.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 32 // from: 28.3
  SAY #59739 /* ~Hmmm... I see. Ye've a hilt and a blade here for a long sword. And a pommel gem with much of its power. I could forge it all into one mighty sword for ye.~ */
  IF ~~ THEN REPLY #59740 /* ~What would be involved in that?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",5)~ GOTO 54
  IF ~~ THEN REPLY #59741 /* ~No, I'm not interested in that. Anything else of use?~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 29.0 30.0 31.0 32.1 54.1
  SAY #59742 /* ~Well, what else does ye have in yer packs, then? Hmmm...~ */
  IF ~OR(2)
PartyHasItem("bow19a")
PartyHasItem("bow19b")~ THEN GOTO 34
  IF ~!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
OR(2)
PartyHasItem("halb09a")
PartyHasItem("halb09b")~ THEN GOTO 39
  IF ~!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
OR(2)
PartyHasItem("misc8u")
PartyHasItem("sw2h15a")~ THEN GOTO 44
  IF ~!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
PartyHasItem("misc5k")~ THEN GOTO 49
  IF ~!PartyHasItem("bow19a")
!PartyHasItem("bow19b")
!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
!PartyHasItem("misc5k")~ THEN GOTO 52
END

IF ~~ THEN BEGIN 34 // from: 13.4 19.2 23.1 33.0
  SAY #59743 /* ~Hmmm. What's this, then? Part of a bow? Looks like Gesen's work...~ */
  IF ~PartyHasItem("bow19a")
!PartyHasItem("bow19b")~ THEN GOTO 35
  IF ~!PartyHasItem("bow19a")
PartyHasItem("bow19b")~ THEN GOTO 36
  IF ~PartyHasItem("bow19a")
PartyHasItem("bow19b")~ THEN GOTO 37
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #59744 /* ~Ach, ye've a shaft that's been created by the great bowyer Gesen, but ye haven't Gesen's proper string. Find that and I can reforge the bow for ye.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 34.1
  SAY #59745 /* ~Ach, ye've a proper string made by the great bowyer Gesen. But not his shaft. If ye find the shaft, bring it to me, and I'll reforge the bow entire for ye.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 34.2
  SAY #59746 /* ~Hmmm. Aye, 'tis Gesen's work indeed. A string and a shaft both. I could remake one of the great bowyer's shortbows for ye. 'Tis a truly powerful weapon.~ */
  IF ~~ THEN REPLY #59747 /* ~What's involved in that?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",6)~ GOTO 54
  IF ~~ THEN REPLY #59748 /* ~No, I don't think so. Do I have anything else of use?~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 35.0 36.0 37.1 54.2
  SAY #59749 /* ~I'll keep looking here, me friend. Hmmm...~ */
  IF ~OR(2)
PartyHasItem("halb09a")
PartyHasItem("halb09b")~ THEN GOTO 39
  IF ~!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
OR(2)
PartyHasItem("misc8u")
PartyHasItem("sw2h15a")~ THEN GOTO 44
  IF ~!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
PartyHasItem("misc5k")~ THEN GOTO 49
  IF ~!PartyHasItem("halb09a")
!PartyHasItem("halb09b")
!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
!PartyHasItem("misc5k")~ THEN GOTO 52
END

IF ~~ THEN BEGIN 39 // from: 13.5 19.3 23.2 33.1 38.0
  SAY #59750 /* ~Hmmm... hmmm... aye. Aye now, this looks interesting...~ */
  IF ~PartyHasItem("halb09a")
!PartyHasItem("halb09b")~ THEN GOTO 40
  IF ~!PartyHasItem("halb09a")
PartyHasItem("halb09b")~ THEN GOTO 41
  IF ~PartyHasItem("halb09a")
PartyHasItem("halb09b")~ THEN GOTO 42
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #59751 /* ~Ye've the shaft of what was once a powerful halberd. If ye finds the blade for it, I could reforge the old weapon without much fuss.~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 41 // from: 39.1
  SAY #59752 /* ~Ye've a blade here fer a mighty halberd. It seems t' have power of water... odd. If ye can find the accompanying shaft, I can forge it together for ye.~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 42 // from: 39.2
  SAY #59753 /* ~Hmmm... ye've the shaft and blade of a halberd. Power of water in its elemental magic. Most interesting. If ye like, I could try to reforge it for ye.~ */
  IF ~~ THEN REPLY #59754 /* ~What would be involved in that?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",7)~ GOTO 54
  IF ~~ THEN REPLY #59755 /* ~No, I'm not interested. Anything else of use?~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 40.0 41.0 42.1 54.3
  SAY #59756 /* ~Quite a mess ye have here. Traveling for some time, eh? Hmmm...~ */
  IF ~OR(2)
PartyHasItem("misc8u")
PartyHasItem("sw2h15a")~ THEN GOTO 44
  IF ~!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
PartyHasItem("misc5k")~ THEN GOTO 49
  IF ~!PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")
!PartyHasItem("misc5k")~ THEN GOTO 52
END

IF ~~ THEN BEGIN 44 // from: 13.6 19.4 23.3 33.2 38.1 43.0
  SAY #59757 /* ~ 'Ey? What's this? Gith craftsmanship? Haven't seen this in o'er a century...~ */
  IF ~PartyHasItem("misc8u")
!PartyHasItem("sw2h15a")~ THEN GOTO 45
  IF ~!PartyHasItem("misc8u")
PartyHasItem("sw2h15a")~ THEN GOTO 46
  IF ~PartyHasItem("misc8u")
PartyHasItem("sw2h15a")~ THEN GOTO 47
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #59758 /* ~Well... it seems ye've the blade of a Silver Sword here. Not much good without the hilt though. Best be wary... the gith won't be pleased if they catch ye with this.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 46 // from: 44.1
  SAY #59759 /* ~Well... ye've the hilt of a Silver Sword, but without the blade to match, I cannae help ye. Best be wary, too... the gith won't be pleased if they catch ye with this.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 44.2
  SAY #59760 /* ~Aye. Ye've the hilt and blade of a vorpal Silver Sword. If ye're willing to risk the wrath of the gith, I'm willing to put it back together for ye.~ */
  IF ~~ THEN REPLY #59761 /* ~What would be involved with that?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",8)~ GOTO 54
  IF ~~ THEN REPLY #59762 /* ~I don't think so. Do I have anything else of use?~ */ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 45.0 46.0 47.1 54.4
  SAY #59763 /* ~I'll keep looking. Hmmm... I see...~ */
  IF ~PartyHasItem("misc5k")~ THEN GOTO 49
  IF ~!PartyHasItem("misc5k")~ THEN GOTO 52
END

IF ~~ THEN BEGIN 49 // from: 13.7 19.5 23.4 33.3 38.2 43.1 48.0
  SAY #59764 /* ~Aye now... this could be something here. Some kind of metal, eh? Let me see...~ */
  IF ~!PartyHasItem("blun12")~ THEN GOTO 50
  IF ~PartyHasItem("blun12")~ THEN GOTO 51
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #59765 /* ~It be illithium, aye? A rare metal indeed. If ye ever get ahold of a mace of disruption, a coating of illithium would improve it vastly.~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 51 // from: 49.1
  SAY #59766 /* ~Ye've illithium there, aye? And a mace of disruption as well. I could apply a coating to yer mace and improve it greatly, giving ye more protection from the undead.~ */
  IF ~~ THEN REPLY #59767 /* ~What's involved in that?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",9)~ GOTO 54
  IF ~~ THEN REPLY #59768 /* ~No, I don't think so. Anything else of use?~ */ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 19.6 23.5 33.4 38.3 43.2 48.1 50.0 51.1 54.5
  SAY #59769 /* ~Nay... nay, I see nothing else here that could be of use in the forge. Perhaps another time then, me friend.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 53 // from: 16.0 17.0 18.0
  SAY #59771 /* ~Two things, me friend. It will cost ye 5,000 gp for the work, no less, and without an apprentice, ye'll have to stay here a full day and help me run the forge.~ */
  IF ~PartyGoldGT(4999)~ THEN REPLY #59775 /* ~That sounds fine. Let's do it.~ */ DO ~TakePartyGold(5000)
DestroyGold(5000)~ GOTO 56
  IF ~Global("ForgeItem","GLOBAL",1)
PartyHasItem("scaler")~ THEN REPLY #59777 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 17
  IF ~Global("ForgeItem","GLOBAL",1)
!PartyHasItem("scaler")
PartyHasItem("misc12")~ THEN REPLY #59779 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 18
  IF ~Global("ForgeItem","GLOBAL",2)
PartyHasItem("misc12")~ THEN REPLY #59780 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 18
  IF ~Global("ForgeItem","GLOBAL",3)~ THEN REPLY #59781 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 19
  IF ~Global("ForgeItem","GLOBAL",1)
!PartyHasItem("scaler")
!PartyHasItem("misc12")~ THEN REPLY #59782 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 19
  IF ~Global("ForgeItem","GLOBAL",2)
!PartyHasItem("misc12")~ THEN REPLY #59783 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 19
  IF ~~ THEN REPLY #59778 /* ~No, I don't think so. I think I'll be going now.~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 12
END

IF ~~ THEN BEGIN 54 // from: 32.0 37.0 42.0 47.0 51.0
  SAY #59784 /* ~Two things, me friend. It will cost ye 7,500 gp for the work, no less, and without an apprentice, ye'll have to stay here a full day and help me run the forge.~ */
  IF ~PartyGoldGT(7499)~ THEN REPLY #59785 /* ~That sounds fine. Let's do it.~ */ DO ~TakePartyGold(7500)
DestroyGold(7500)~ GOTO 56
  IF ~Global("ForgeItem","GLOBAL",5)~ THEN REPLY #59786 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 33
  IF ~Global("ForgeItem","GLOBAL",6)~ THEN REPLY #59787 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 38
  IF ~Global("ForgeItem","GLOBAL",7)~ THEN REPLY #59788 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 43
  IF ~Global("ForgeItem","GLOBAL",8)~ THEN REPLY #59789 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 48
  IF ~Global("ForgeItem","GLOBAL",9)~ THEN REPLY #59790 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 52
  IF ~~ THEN REPLY #59791 /* ~No, I don't think so. I think I'll be going now.~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 12
END

IF ~~ THEN BEGIN 55 // from: 27.0
  SAY #59792 /* ~Two things, me friend. It will cost ye 10,000 gp for the work, no less, and without an apprentice, ye'll have to stay here a full day and help me run the forge.~ */
  IF ~PartyGoldGT(9999)~ THEN REPLY #59793 /* ~That sounds fine. Let's do it.~ */ DO ~TakePartyGold(10000)
DestroyGold(10000)~ GOTO 56
  IF ~Global("ForgeItem","GLOBAL",4)~ THEN REPLY #59794 /* ~No, I don't think so. Do I have anything else useful?~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 23
  IF ~~ THEN REPLY #59795 /* ~No, I don't think so. I think I'll be going now.~ */ DO ~SetGlobal("ForgeItem","GLOBAL",0)~ GOTO 12
END

IF ~~ THEN BEGIN 56 // from: 53.0 54.0 55.0
  SAY #59796 /* ~As ye wish. Fer such a commission, we can start on it right away. No sense in wasting time, then... it be best if we just get to it.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cromwell")~ EXIT
END

IF ~GlobalGT("ForgeItem","GLOBAL",0)~ THEN BEGIN 57 // from:
  SAY #59797 /* ~Well, there ye go, me friend. Use it well. And if ye comes across anything else of interest, ye knows where to bring it, aye?~ */
  IF ~~ THEN DO ~SetGlobal("ForgeItem","GLOBAL",0)~ EXIT
END

IF ~Global("ForgeItem","GLOBAL",0)~ THEN BEGIN 58 // from:
  SAY #59798 /* ~A good <DAYNIGHTALL> to ye, me friend. Good to see ye back in me forge, it is. Be there something that ye need?~ */
  IF ~Global("TalkedToCromwell","LOCALS",0)~ THEN REPLY #59803 /* ~What sorts of things do you forge here?~ */ GOTO 8
  IF ~Global("TalkedToCromwell","LOCALS",0)~ THEN REPLY #59799 /* ~What do you have for sale here?~ */ GOTO 2
  IF ~Global("TalkedToCromwell","LOCALS",1)~ THEN REPLY #59800 /* ~What sorts of things would you need in order to make something?~ */ GOTO 11
  IF ~Global("TalkedToCromwell","LOCALS",1)~ THEN REPLY #59801 /* ~Do I have anything you could forge into an item?~ */ GOTO 13
  IF ~~ THEN REPLY #59802 /* ~No, I don't think so.~ */ GOTO 12
END
