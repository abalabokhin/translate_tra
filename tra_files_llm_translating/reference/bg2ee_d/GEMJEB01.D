// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GEMJEB01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GEMJEB01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 12 even though they appear after this state */
~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #31902 /* ~Hmph. Fine thing, us all fleein' into the village from our farms, for all the good it'll do us. Don't know how you fools can wander around in all your metal git-up in this heat.~ */
  IF ~~ THEN REPLY #31903 /* ~I'd be careful where you lay that tongue of yours, peasant. Someone's liable to cut it off.~ */ GOTO 1
  IF ~~ THEN REPLY #31904 /* ~Just the price of being an adventurer, my good man.~ */ GOTO 2
  IF ~~ THEN REPLY #31905 /* ~Indeed, this is a world of fools and you are the wisest among us.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #31907 /* ~Grumpy ones, are ya? Heh, begone then. I've got better things t' do than speak to the likes of you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #31908 /* ~Adventurers, are ya? Heh, I'll give ya an adventure ya won't soon forget... for a few golders, mind ya.~ */
  IF ~~ THEN REPLY #31909 /* ~Golders is it? Will 10 gold pieces be enough for you?~ */ GOTO 4
  IF ~~ THEN REPLY #31910 /* ~No offense, but you don't look like the type who would have an adventure worth buying, friend.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.1 4.1 18.0
  SAY #31911 /* ~The heat's gone to yer steel-clad brains, then. Take yer madness elsewhere... we've enough to worry about with all these murders an' like business.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #31912 /* ~10 golders? Nay, metal-head, this one's worth at least 30.~ */
  IF ~PartyGoldGT(29)
~ THEN REPLY #31913 /* ~30 gold pieces, is it? This had better be quite the adventure, friend.~ */ DO ~TakePartyGold(30)
~ GOTO 5
  IF ~~ THEN REPLY #31914 /* ~You're a thief, not a farmer! I'll save my money for something other than your goose chases.~ */ GOTO 3
  IF ~PartyGoldGT(19)
CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #31915 /* ~You'd think I was buying iron. Will 20 gold pieces satisfy your penny-lust, old man?~ */ DO ~TakePartyGold(20)
~ GOTO 5
  IF ~PartyGoldGT(19)
CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #31916 /* ~You'd think I was buying iron. Will 20 gold pieces satisfy your penny-lust, old man?~ */ GOTO 18
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.2 18.1
  SAY #31917 /* ~Heh heh. Sure, sure. Ya see those folks in town with all the chickens? 'Tis the farmer Hendrick and his wife, fled here from their lands just like I have.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #31918 /* ~His daughter was a tom-fool tin-head adventurin' type just like you... died young just this past season. You still with me? Good, then I won't have t' repeat meself.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #31919 /* ~Not long after she died, a bunch of other tin-heads came lookin' for her, said she had somethin' of theirs. ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #31920 /* ~Heh, ol' Hendrick just took 'em outside an' pointed to her grave marker and told 'em to get the hell off his land 'cause they had somethin' of his too...~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #31921 /* ~So that night I heard a ruckus in his henhouse. Looked out the window an' there he was tryin' to stuff somethin' down the gullet of one of them chickens he keeps out back.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #31922 /* ~Draw yer own conclusions, friend, but I'm thinkin' there's somethin' a tin-head like yerself might like buried deep in the gizzard of one of them cluckers. Heh heh.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 11 // from: 19.0
  SAY #31923 /* ~Now clear off afore ya bake in them there ovens of honor ya got on ya.~ */
  IF ~~ THEN DO ~SetGlobal("KnowsAboutGem","GLOBAL",1)
~ UNSOLVED_JOURNAL #9918 /* ~There's a WHAT in their chicken?

A farmer named Jeb told me that the Hendricks... fellow farmers who have fled from the outlying lands into Imnesvale... may have put something down the gullets of one of their chickens, something that their adventuring daughter brought home with her before she died. Considering the Hendricks went through that much effort to hide it, it may be something quite valuable.~ */ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 12 // from:
  SAY #31927 /* ~Heh, that's some nice lookin' armor ya got there, friend. Prob'ly worth as much as ol' man Hendrick's chicken feed on that farm just west of here.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #31928 /* ~Ya never know what ya'll find on butcherin' day over there, if ya catch my meanin', heh heh. You tell me why they fled with their chickens and nothin' else, aye? Heh...~ */
  IF ~~ THEN DO ~SetGlobal("KnowsAboutGem","GLOBAL",1)
~ UNSOLVED_JOURNAL #9918 /* ~There's a WHAT in their chicken?

A farmer named Jeb told me that the Hendricks... fellow farmers who have fled from the outlying lands into Imnesvale... may have put something down the gullets of one of their chickens, something that their adventuring daughter brought home with her before she died. Considering the Hendricks went through that much effort to hide it, it may be something quite valuable.~ */ EXIT
END

IF WEIGHT #2 ~Allegiance(Myself,ENEMY)
~ THEN BEGIN 14 // from:
  SAY #31929 /* ~Clear off, ya addle-brained tin-heads. I han't caused ya no harm.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~Global("KnowsAboutGem","GLOBAL",1)
Global("AttackedChickens","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #31930 /* ~Ye're just another tin-head, causin' trouble where she ain't needed. I was a damn fool even talkin' to ya. Now clear off, I ain't never seen ya.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~Global("KnowsAboutGem","GLOBAL",1)~ THEN BEGIN 16 // from:
  SAY #31933 /* ~How's the adventure comin'? Heh, thanks for the extra golders by the way.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~Global("KnowsAboutGem","GLOBAL",0)
~ THEN BEGIN 17 // from:
  SAY #31936 /* ~Heh, you again, is it? Begone, tin-head... I've more important things t' worry about.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 4.3
  SAY #31940 /* ~Heh, no one ever told you that farmers don't bargain, did they...? When I say 30 golders, metal-melon, I mean 30 golders.~ */
  IF ~~ THEN REPLY #31941 /* ~Enough of your foolishness. I have work to do.~ */ GOTO 3
  IF ~PartyGoldGT(29)
~ THEN REPLY #31942 /* ~All right, all right, you pirate. 30 gold pieces it is.~ */ DO ~TakePartyGold(30)
~ GOTO 5
END

IF ~~ THEN BEGIN 19 // from: 10.0
  SAY #37295 /* ~If you can think of another reason they fled to th' town with their chickens and nothin' else, I'd be glad t' hear it.~ */
  IF ~~ THEN GOTO 11
END
