// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHINN01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHINN01~

IF ~  NumberOfTimesTalkedTo(0)
!Global("villagesaved","GLOBAL",1)
!Dead("uhinn02")
!StateCheck("uhinn02",STATE_SLEEPING)
~ THEN BEGIN 0 // from:
  SAY #33812 /* ~ 'Allo to you an' a good day! I am Vincenzo, and I offer you all the services of me humble lil inn!~ */
  IF ~~ THEN EXTERN ~UHINN02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #33815 /* ~Hush, boy! An' keep callin' me "Vince" an' I'll have ye strapped o'er a log! The name's "Vincenzo"!~ */
  IF ~~ THEN EXTERN ~UHINN02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #33817 /* ~Never mind the boy. He's an ignorant lout I took in out of pity. A simpleton who doesn't know his place. Is there aught I can do for you, my good <LADYLORD>?~ */
  IF ~~ THEN REPLY #33818 /* ~What do you know about the killings around here?~ */ GOTO 3
  IF ~~ THEN REPLY #33819 /* ~I'd like to see your services.~ */ GOTO 6
  IF ~~ THEN REPLY #33820 /* ~No, thanks.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 2.0 29.1
  SAY #33821 /* ~Ah, Vincenzo knows the truth! My family has been in this here area for a long, long time... an' the tales of the witch, Umar, have been passed down, they have!~ */
  IF ~~ THEN EXTERN ~UHINN02~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #33823 /* ~Silence, boy! Perhaps I should give you to the witch instead, as an offering, eh? Leave ye out on the doorstep with a lace of garlic tied around yer neck?~ */
  IF ~~ THEN EXTERN ~UHINN02~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #33825 /* ~I thought that'd shut yer trap. Now, then, me <LADYLORD>... I can tell ye all about th' witch, Umar... a tale sure to curl yer ears, if ye'd care to hear it. ~ */
  IF ~~ THEN REPLY #33826 /* ~Go ahead... I've got the time.~ */ GOTO 11
  IF ~~ THEN REPLY #33827 /* ~Maybe some other time.~ */ EXTERN ~UHINN02~ 12
END

IF ~~ THEN BEGIN 6 // from: 2.1 26.0 28.0 29.0
  SAY #33828 /* ~Of course, of course! I've not many rooms, mind you... all th' frightened folk who've fled into the village have near filled me up. Only a room or two left.~ */
  IF ~~ THEN EXTERN ~UHINN02~ 4
END

IF ~~ THEN BEGIN 7 // from:
  SAY #33830 /* ~Silence, boy! There are no foulsome rodents here other than you! *ahem* Ah... now, my <LADYLORD>...~ */
  IF ~~ THEN DO ~StartStore("uhinn01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.2 26.1 28.1 29.3 31.2 32.1
  SAY #33831 /* ~As ye wish, me <PRO_LADYLORD>. If ye changes yer mind, we've comfortable beds an' good food too, at a fair price.~ */
  IF ~~ THEN EXTERN ~UHINN02~ 5
END

IF ~~ THEN BEGIN 9 // from:
  SAY #33833 /* ~Silence, boy! The only stench that needs to be humored around here is that of your unwashed clothes! Hie thee an' take a bath, swine!~ */
  IF ~~ THEN EXTERN ~UHINN02~ 6
END

IF ~~ THEN BEGIN 10 // from:
  SAY #33835 /* ~Ye could ha' fooled me, you little stable rat! And me name be "Vincenzo"!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 5.0 30.0
  SAY #33836 /* ~Like I said... me family has been around these parts a long time. We were here back when th' witch herself plagued these lands o'er seven hundred years ago.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #33837 /* ~Umar was a wicked one. No one e'er saw her except when she came down from the hills to steal some unfortunate soul. Shepherds, babes... anyone who weren't careful.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #33838 /* ~She'd torture 'em—ye could hear their cries durin' the night. People tried to find her, but only the victims' bodies would turn up... mutilated an' dead.~ */
  IF ~~ THEN EXTERN ~UHINN02~ 7
END

IF ~~ THEN BEGIN 14 // from:
  SAY #33840 /* ~ 'Cause they couldn't find her, ye stupid boy! Were ye not listenin'? An' besides, she were a powerful witch with plenty o' magic fer any fight.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #33841 /* ~Strange thing is, me <LADYLORD>, Umar jus' vanished one day. Maybe she were killed, maybe not. But every century or so, it's said she comes back to th' Hills...~ */
  IF ~~ THEN EXTERN ~UHINN02~ 8
END

IF ~~ THEN BEGIN 16 // from:
  SAY #33843 /* ~I'm warning ye, boy... ye'll be out on yer arse faster than ye can blink if ye keeps this up!~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #33845 /* ~(Ahem!) As I said, every century or so, she comes again. People disappear, tortured in the hills. An' only sometimes are th' bodies found.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #33846 /* ~Once Umar's sated herself on blood, she returns to whence she came. This is jus' like them other times... people forgets so easily. 'Tis the witch, I tells ye.~ */
  IF ~~ THEN REPLY #33848 /* ~Has nobody tried to find this witch in recent years?~ */ GOTO 19
  IF ~~ THEN REPLY #33849 /* ~Well... thanks for the story, I suppose.~ */ GOTO 27
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #33847 /* ~Well, there was a group o' mages some years back who came. Young ones... apprentices, I gathered. Two fellas and a young lass, sure enough.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #33850 /* ~They were sent by their master t' look into the Umar witch... or so they said. Nice enough group, but 'twere obvious they expected nothin'.~ */
  IF ~~ THEN GOTO 21
  IF ~  !Dead("uhinn02")
See("uhinn02")
~ THEN EXTERN ~UHINN02~ 9
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #33852 /* ~Aye, true enough. Them three went into th' Hills... an' they was ne'er found again. 'Cept for the lass's journals... I found those meself, out in the woods.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #33853 /* ~More victims of Umar herself, sure as daylight. Ye can read it in the lass's journal, sure enough.~ */
  IF ~~ THEN REPLY #33854 /* ~Do you think I might be able to take a look at this journal?~ */ GOTO 23
  IF ~~ THEN REPLY #33855 /* ~Well, thanks for the story, I suppose.~ */ GOTO 27
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #33856 /* ~Aye, ye can... I had a copy or two done up by a scribe friend o' mine some months back. Ye can have one, if ye likes.~ */
  IF ~~ THEN EXTERN ~UHINN02~ 10
END

IF ~~ THEN BEGIN 24 // from:
  SAY #33858 /* ~Well, so what if I have? 'Tis a good story, more or less! Make me bloody rich one day... an' then where will ye be, ye little rugrat?~ */
  IF ~~ THEN EXTERN ~UHINN02~ 11
END

IF ~~ THEN BEGIN 25 // from:
  SAY #33860 /* ~I did nae such thing! Here ye go, me <PRO_LADYLORD>... use it as ye will. But beware the witch if ye goes into the hills. She's not sated yet... not by a long shot...~ */
  IF ~~ THEN DO ~GiveItem("MISC7H",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #33862 /* ~You watch yer tongue, ye long-eared vermin, or I'll cut it off! Now, me <LADYLORD>, since ye don't be wantin' me stories, was there aught else I could do for ye?~ */
  IF ~~ THEN REPLY #33863 /* ~I would like to look at your services.~ */ GOTO 6
  IF ~~ THEN REPLY #33864 /* ~No, thanks.~ */ GOTO 8
END

IF ~~ THEN BEGIN 27 // from: 18.1 22.1
  SAY #33865 /* ~Not at all, not at all... glad to see that there's people willin' to listen to it.~ */
  IF ~~ THEN EXTERN ~UHINN02~ 13
END

IF ~~ THEN BEGIN 28 // from:
  SAY #33867 /* ~Watch it, ye little bugbear, or I'll dunk ye in a trough an' leave ye to rot in the sun! Now... me <LADYLORD>... was there somethin' else ye wanted?~ */
  IF ~~ THEN REPLY #33868 /* ~I'd like to see your services.~ */ GOTO 6
  IF ~~ THEN REPLY #33869 /* ~No, thank you.~ */ GOTO 8
END

IF ~  Global("VillageSaved","GLOBAL",0)
!Dead("uhinn02")
!StateCheck("uhinn02",STATE_SLEEPING)
~ THEN BEGIN 29 // from:
  SAY #33870 /* ~Ah! 'Tis good to see ye again, me <LADYLORD>! Is there somethin' I can be doin' for ye?~ */
  IF ~~ THEN REPLY #33871 /* ~I'd like to see your services, please.~ */ GOTO 6
  IF ~~ THEN REPLY #33872 /* ~What do you think of all these killings around here?~ */ GOTO 3
  IF ~~ THEN REPLY #33873 /* ~I'd like to hear your story about Umar.~ */ EXTERN ~UHINN02~ 14
  IF ~~ THEN REPLY #33874 /* ~No, thanks.~ */ GOTO 8
END

IF ~~ THEN BEGIN 30 // from:
  SAY #33876 /* ~Silence, boy! The customer wants a story, right an' true, an' I aim to give <HIMHER> one!~ */
  IF ~~ THEN GOTO 11
END

IF ~  Global("VillageSaved","GLOBAL",1)
!Dead("uhinn02")
!StateCheck("uhinn02",STATE_SLEEPING)
!GlobalGT("rangerprotector","GLOBAL",0)
~ THEN BEGIN 31 // from:
  SAY #33877 /* ~Welcome truly, me <LADYLORD>! 'Tis grand t' have a hero of the village come into me good establishment! Anything ye wishes, I am pleased t' provide it!~ */
  IF ~~ THEN REPLY #33878 /* ~Even if the culprit didn't turn out to be Umar?~ */ EXTERN ~UHINN02~ 15
  IF ~~ THEN REPLY #33879 /* ~I'd like to see your services.~ */ GOTO 33
  IF ~~ THEN REPLY #33880 /* ~I'll be going.~ */ GOTO 8
END

IF ~~ THEN BEGIN 32 // from:
  SAY #33885 /* ~The name's Vincenzo, ye lard-arsed rodent! I never wished Umar to be the culprit, I only feared it. And she be out there still...~ */
  IF ~~ THEN REPLY #33886 /* ~I'd like to see your services.~ */ GOTO 33
  IF ~~ THEN REPLY #33889 /* ~I'll be going, then.~ */ GOTO 8
END

IF ~~ THEN BEGIN 33 // from: 31.1 32.0
  SAY #33890 /* ~Of course, me <LADYLORD>... more'n happy t' offer ye anything under me roof. Things are kind o' quiet, now that the murders have ended... not that I'm complainin'.~ */
  IF ~  Global("OgreAlliance","GLOBAL",1)
~ THEN EXTERN ~UHINN02~ 16
  IF ~  Global("OgreAlliance","GLOBAL",0)
~ THEN EXTERN ~UHINN02~ 17
END

IF ~~ THEN BEGIN 34 // from:
  SAY #33898 /* ~Shut yer yip, boy... or I'll offer ye to yon visitin' ogre as a noontime snack, I will. Now... me <LADYLORD>...~ */
  IF ~~ THEN DO ~StartStore("uhinn01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #33899 /* ~Keep it up, boy, and ye'll be eatin' them journals fer lunch, ye will. Hmph. Oh... oh, yes, me <LADYLORD>...~ */
  IF ~~ THEN DO ~StartStore("uhinn01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  !Global("umarplot","GLOBAL",1)
GlobalGT("rangerprotector","GLOBAL",0)
!GlobalGT("rangerprotector","GLOBAL",4)
!InPartySlot(LastTalkedToBy,0)
!Dead("uhinn02")
!StateCheck("uhinn02",STATE_SLEEPING)
~ THEN BEGIN 36 // from:
  SAY #37911 /* ~Oy! A friend o' our ranger is a friend of ours, truly said! Are ye here for somethin' to whet yer whistle, me <LADYLORD>, or can I get ye something else?~ */
  IF ~~ THEN REPLY #37912 /* ~I would like to see your services.~ */ GOTO 37
  IF ~~ THEN REPLY #37913 /* ~No, that's fine.~ */ GOTO 39
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #37914 /* ~In an instant, for you. Quick, boy, stand alert... we gots our best guests present an' in the house!~ */
  IF ~~ THEN EXTERN ~UHINN02~ 19
END

IF ~~ THEN BEGIN 38 // from:
  SAY #37916 /* ~No lip outta you, boy! You'll do as I says!~ */
  IF ~~ THEN DO ~StartStore("uhinn01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 39 // from: 36.1 41.1 44.1 45.1 46.1 47.1
  SAY #37917 /* ~As ye wishes, me <LADYLORD>. All th' best to ye.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("rangerprotector","GLOBAL",4)
!InPartySlot(LastTalkedToBy,0)
!Dead("uhinn02")
!StateCheck("uhinn02",STATE_SLEEPING)
~ THEN BEGIN 40 // from:
  SAY #37918 /* ~No matter wot anyone else says, yer friend the ranger helped us out mighty fine. Ye're welcome in my inn, I says.~ */
  IF ~~ THEN EXTERN ~UHINN02~ 20
END

IF ~~ THEN BEGIN 41 // from:
  SAY #37920 /* ~You'll mind yer tongue, boy! An' stop callin' me "Vinny." *ahem* Would ye like to see me services, then, me <LADYLORD>?~ */
  IF ~~ THEN REPLY #37921 /* ~Sure.~ */ GOTO 42
  IF ~~ THEN REPLY #37922 /* ~No, thanks.~ */ GOTO 39
END

IF ~~ THEN BEGIN 42 // from: 41.0 44.0 45.0 46.0 47.0
  SAY #37923 /* ~Certainly, me <LADYLORD>. Anythin' the house can offer, aye?~ */
  IF ~~ THEN DO ~StartStore("uhinn01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~  GlobalGT("rangerprotector","GLOBAL",0)
!Global("umarplot","GLOBAL",1)
!GlobalGT("rangerprotector","GLOBAL",4)
InPartySlot(LastTalkedToBy,0)
!Dead("uhinn02")
!StateCheck("uhinn02",STATE_SLEEPING)
~ THEN BEGIN 43 // from:
  SAY #37924 /* ~Well, if it ain't our own ranger an' protector, like! Pleased am I t' see ye, me <PRO_LADYLORD> <CHARNAME>! Things have... been going well, I assume?~ */
  IF ~  Global("rangerprotector","GLOBAL",1)
~ THEN EXTERN ~UHINN02~ 21
  IF ~  Global("rangerprotector","GLOBAL",2)
~ THEN EXTERN ~UHINN02~ 22
  IF ~  Global("rangerprotector","GLOBAL",3)
~ THEN EXTERN ~UHINN02~ 23
  IF ~  Global("rangerprotector","GLOBAL",4)
~ THEN EXTERN ~UHINN02~ 24
END

IF ~~ THEN BEGIN 44 // from:
  SAY #37929 /* ~When did Merella ever save us? 'Sides from those orcs that time. An' that black wolf feller. An'... oh, mind yer business, boy! May I help ye, me <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #37933 /* ~I'd like to see your services.~ */ GOTO 42
  IF ~~ THEN REPLY #37934 /* ~Not really.~ */ GOTO 39
END

IF ~~ THEN BEGIN 45 // from:
  SAY #37930 /* ~Aye, same here. Didn't need 'em types here when there were mithral in the hills, an' we don't need 'em now. Something I can get for ye, me <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #37935 /* ~I'd like to see your services.~ */ GOTO 42
  IF ~~ THEN REPLY #37936 /* ~Not really.~ */ GOTO 39
END

IF ~~ THEN BEGIN 46 // from:
  SAY #37931 /* ~Well, they wouldn't 'ave been welcome, I assure ye. They would have eaten ye, boy... ye're gettin' mighty portly. Er... something I can get ye, me <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #37937 /* ~I'd like to see your services.~ */ GOTO 42
  IF ~~ THEN REPLY #37938 /* ~Not really.~ */ GOTO 39
END

IF ~~ THEN BEGIN 47 // from:
  SAY #37932 /* ~Ye'll be minding yer tongue, boy, lest somethin' other than th' witch decides to part ye from it! Ah... er... somethin' I can get for ye, me <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #37939 /* ~I'd like to see your services.~ */ GOTO 42
  IF ~~ THEN REPLY #37940 /* ~Not really.~ */ GOTO 39
END

IF ~  GlobalGT("rangerprotector","GLOBAL",4)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 48 // from:
  SAY #37941 /* ~Ah... it is ye, me <PRO_LADYLORD>. Is there... does ye wish to rent a room... perhaps?~ */
  IF ~~ THEN REPLY #37942 /* ~I'd like to see your services, yes.~ */ GOTO 49
  IF ~~ THEN REPLY #37943 /* ~No, thanks.~ */ GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #37944 /* ~I see. Um... as ye wish...~ */
  IF ~~ THEN DO ~StartStore("uhinn01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 50 // from: 48.1
  SAY #37945 /* ~Very well.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("rangerprotector","GLOBAL",0)
Global("umarplot","GLOBAL",1)
!Dead("uhinn02")
!StateCheck("uhinn02",STATE_SLEEPING)
~ THEN BEGIN 51 // from:
  SAY #37946 /* ~Some... somethin's got t' be done! Somethin' does! She's comin' t' kill us all! Oooh, I knew this would happen! I shouldn't have stayed here!~ */
  IF ~~ THEN EXTERN ~UHINN02~ 25
END

IF ~~ THEN BEGIN 52 // from:
  SAY #37948 /* ~Yes... yes... that's right... she won't come just after me. Er... did you... did you wish somethin', me <LADYLORD>?~ */
  IF ~~ THEN REPLY #37949 /* ~I'd like to see your services.~ */ GOTO 53
  IF ~~ THEN REPLY #37950 /* ~What can you tell me about this Umar... do you know anything specific? Weaknesses? Magical powers?~ */ GOTO 54
  IF ~~ THEN REPLY #37951 /* ~No, thanks.~ */ GOTO 56
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #37952 /* ~Oh... ah... certainly! Right away!~ */
  IF ~~ THEN DO ~StartStore("uhinn01",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 54 // from: 52.1
  SAY #37953 /* ~Well... ah... there is... there is certain legends that say that... ah...~ */
  IF ~~ THEN EXTERN ~UHINN02~ 26
END

IF ~~ THEN BEGIN 55 // from:
  SAY #37955 /* ~It HAS been over seven centuries since she existed in the valley, me <LADYLORD>! The legends... they don't even agree on what she looks like!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 56 // from: 52.2
  SAY #37956 /* ~As... as you wish... oooh... maybe I should think about settin' up a caravan now. How long t' Athkatla? ...hmmm...~ */
  IF ~~ THEN EXIT
END
