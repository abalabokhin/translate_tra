// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HGKAR01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HGKAR01~

IF ~~ THEN BEGIN 0 // from: 13.0
  SAY #65772 /* ~Excuse my manners, however. I am Karthis al-Hezzar, a merchant who is just traveling through. I normally take the road through Saradush, but that's been closed with all the trouble there.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #65773 /* ~I'm surprised to see others in the glade, never mind soldiers. I was nervous to head this way myself, considering the glade's history and everything... but I thought at the very least trouble would steer clear of it.~ */
  IF ~~ THEN REPLY #65776 /* ~There is supposed to be a temple near here. Do you know of it?~ */ GOTO 3
  IF ~~ THEN REPLY #73162 /* ~Do you know anything about a community of fire giants nearby?~ */ GOTO 14
  IF ~~ THEN REPLY #65777 /* ~Perhaps I could see your wares?~ */ GOTO 6
  IF ~~ THEN REPLY #65778 /* ~Yes, well, I'll be on my way.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from:
  SAY #65774 /* ~Yes... yes, of course! I am Karthis al-Hezzar, a simple merchant. I... I normally take the road through Saradush, but I understand it's been closed with all the trouble there.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 1.0 8.0 14.0
  SAY #65781 /* ~I have heard that the glade was once home to a temple of the old god of murder, Bhaal. At least until his death. When he died, he took most of his followers with him, and that temple is no exception.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #65782 /* ~All of his clerics and assassins are supposed to have died horribly, and so they haunt the glade and Bhaal's old temple. Spirits and other things seem... drawn there as well.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #65783 /* ~It is a frightening place, my friend. I wouldn't stay there any longer than you needed to, if I were you.~ */
  IF ~~ THEN REPLY #65784 /* ~Perhaps I could have a look at your wares?~ */ GOTO 6
  IF ~~ THEN REPLY #65785 /* ~Thank you, I'll be going.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 1.2 5.0 8.1
  SAY #65786 /* ~Oh, of course! If I can lighten the load or perhaps pick up a few valuables, it will make this disastrous trek all the more worth it!~ */
  IF ~~ THEN DO ~StartStore("hgkar01",LastTalkedToBy)~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.3 5.1 8.2
  SAY #65787 /* ~Take care of yourself then, my good <MANWOMAN>. Do be wary of anything you might see in the glade. And if you need my services, I should be around here for a while yet.~ */
  IF ~~ THEN EXIT
END

IF ~Global("TalkedToHgkar01","GLOBAL",1)~ THEN BEGIN 8 // from:
  SAY #65788 /* ~Greetings again to you, my good <MANWOMAN>. Still on the road, are we?~ */
  IF ~~ THEN REPLY #65789 /* ~Do you know something about a temple in this area?~ */ DO ~SetGlobal("6400limit","AR6400",0)~ GOTO 3
  IF ~~ THEN REPLY #65790 /* ~I'd like to see your wares, merchant.~ */ DO ~SetGlobal("6400limit","AR6400",0)~ GOTO 6
  IF ~~ THEN REPLY #65791 /* ~I'll be on my way.~ */ DO ~SetGlobal("6400limit","AR6400",0)~ GOTO 7
END

IF ~Global("TalkedToHgkar01","GLOBAL",0)
CombatCounter(0)
!See([ENEMY])~ THEN BEGIN 9 // from:
  SAY #73154 /* ~Th-thank you, thank you kind <LADYLORD>! An honest merchant cannot even travel the roads anywhere in Tethyr without running into armies and vagabonds, it seems!~ */
  IF ~~ THEN REPLY #73155 /* ~Glad to be of help.~ */ DO ~SetGlobal("TalkedToHgkar01","GLOBAL",1)
ReputationInc(1)
GiveGoldForce(1000)~ GOTO 12
  IF ~~ THEN REPLY #73156 /* ~A reward might be nice for helping you out...?~ */ DO ~SetGlobal("TalkedToHgkar01","GLOBAL",1)
GiveGoldForce(4240)~ GOTO 11
  IF ~~ THEN REPLY #73157 /* ~Yes, well, after I kill you and loot your gold, it won't worry you quite so much.~ */ DO ~SetGlobal("TalkedToHgkar01","GLOBAL",1)~ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.2
  SAY #73158 /* ~Wh-whaaat? Aiiieee! More hoodlums! Waukeen preserve me!~ */
  IF ~~ THEN DO ~GiveItemCreate("misc07",Myself,5640,0,0)
GiveItemCreate("potn55",Myself,2,0,0)
GiveItemCreate("potn14",Myself,1,0,0)
GiveItemCreate("misc44",Myself,1,0,0)
ApplySpellRES("runrun",Myself)
Enemy()
RunAwayFrom([PC],60)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #73159 /* ~Why yes, of course. I wish I had more to give, but my entire caravan is practically ruined... I shall be out of business for some time to come, I fear. But it is far preferable to death. I hope this suffices...~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 9.0
  SAY #73160 /* ~Here, do take this coin as a token of my gratitude. With my caravan destroyed, I am a bit in dire straits... but it is far preferable to death, I am sure. And I still retain most of my goods, after all.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 11.0 12.0
  SAY #73161 /* ~The trick, now, shall be to wait for my next caravan to arrive by this way and move all the goods out of the wagon. That will not be for a few days yet. If you do wish to purchase something before they come, I would be happy to give you a good price.~ */
  IF ~~ THEN GOTO 0
END

IF ~~ THEN BEGIN 14 // from: 1.1
  SAY #73163 /* ~No, I'm afraid not. I steer well clear of the mountains. I would risk the glade, perhaps, even for all its spirits... but I wouldn't go there.~ */
  IF ~~ THEN REPLY #73164 /* ~You know something of the glade?~ */ GOTO 3
END
