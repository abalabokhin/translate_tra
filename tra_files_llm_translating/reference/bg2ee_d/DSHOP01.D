// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DSHOP01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSHOP01~

IF ~NumTimesTalkedTo(0)

~ THEN BEGIN 0 // from:
  SAY #22407 /* ~Good business to you, my <LADYLORD>... Ikert bids you welcome to my humble establishment. You are new to the docks, yes? Might I ask your name?~ */
  IF ~~ THEN REPLY #22408 /* ~I am <GABBER>.~ */ GOTO 1
  IF ~~ THEN REPLY #22432 /* ~I'm not interested in divulging my name. One cannot be too careful.~ */ GOTO 6
  IF ~~ THEN REPLY #22436 /* ~Just show me what you have to sell and let's leave it at that, shall we?~ */ GOTO 7
  IF ~~ THEN REPLY #22438 /* ~Excuse me, I'm afraid I must be going.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22409 /* ~Well met, <GABBER>, and a pearl to you. My poor business likely has little to offer you, but you are free to look around, if you wish.~ */
  IF ~~ THEN REPLY #22410 /* ~Yes, show me what services you have.~ */ GOTO 2
  IF ~~ THEN REPLY #22412 /* ~Perhaps you could tell me where I could find a suitable inn in this area.~ */ GOTO 3
  IF ~~ THEN REPLY #22430 /* ~I've heard rumors of thieves running the docks... do you know anything about that?~ */ GOTO 4
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45772 /* ~I've a question... a friend has been taken captive by the Cowled Wizards. Do you know where they keep their prisoners?~ */ GOTO 11
  IF ~~ THEN REPLY #22431 /* ~Thank you, but I'll be on my way.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0 4.0 6.0 8.0 10.0 11.0
  SAY #22411 /* ~As it pleases you. With all the thievery here, I am afraid I have very little. My hope is, of course, that there is something to match your needs.~ */
  IF ~~ THEN DO ~StartStore("dshop01",LastTalkedToBy())
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 4.1 8.1 10.1 11.1
  SAY #22413 /* ~There be only the Sea's Bounty here in the docks. The Copper Coronet in the Slums District is the largest inn in the city. I would try there.~ */
  IF ~~ THEN REPLY #22414 /* ~Thank you. Let me see what you have in stock now.~ */ GOTO 2
  IF ~~ THEN REPLY #22427 /* ~I've heard rumors of thieves running this part of the city... what do you know about that?~ */ GOTO 4
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45778 /* ~I've a question... a friend has been taken captive by the Cowled Wizards. Do you know where they keep their prisoners?~ */ GOTO 11
  IF ~~ THEN REPLY #22428 /* ~Thank you, but I'll be on my way.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2 3.1 8.2 11.2
  SAY #22420 /* ~Ah, I know little. Renal the Bloodscalp runs the docks with an iron hand. But you'll not get into his hall to see him without his leave, let me assure you.~ */
  IF ~~ THEN REPLY #22421 /* ~I see. Well, let me see what services you have.~ */ GOTO 2
  IF ~~ THEN REPLY #22422 /* ~Perhaps you could tell me where I could find a suitable inn.~ */ GOTO 3
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45761 /* ~I've heard the Shadow Thieves are at war with another guild. Do you know anything about that?~ */ GOTO 9
  IF ~~ THEN REPLY #22424 /* ~Thank you. I'll be on my way.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 0.3 1.4 3.3 4.3 6.1 8.4 10.3 11.3
  SAY #22425 /* ~Leaving already? As you wish, my good <LADYLORD>. I do hope to see you again soon.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #22433 /* ~As you wish, my good <LADYLORD>. I meant no disrespect. Do you wish, then, to peruse my wares? I do not have much, but it is all of good quality, I assure you.~ */
  IF ~~ THEN REPLY #22434 /* ~Yes, show me what you have.~ */ GOTO 2
  IF ~~ THEN REPLY #22435 /* ~No, I'm not interested.~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 0.2
  SAY #22437 /* ~As you wish... please excuse my impertinence.~ */
  IF ~~ THEN DO ~StartStore("dshop01",LastTalkedToBy())
~ EXIT
END

IF ~NumTimesTalkedToGT(0)~ THEN BEGIN 8 // from:
  SAY #22415 /* ~Greetings to you once again, my good <LADYLORD>! Do you wish to take a look at my goods?~ */
  IF ~~ THEN REPLY #22416 /* ~Certainly... let's see what you have.~ */ GOTO 2
  IF ~~ THEN REPLY #22417 /* ~Actually, I'm wondering if you could tell me of an inn in the area.~ */ GOTO 3
  IF ~~ THEN REPLY #22418 /* ~Actually, I've heard some rumors of thieves in this area... what do you know about that?~ */ GOTO 4
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45780 /* ~I would like to ask a question. Do you know where the Cowled Wizards might keep their prisoners?~ */ GOTO 11
  IF ~~ THEN REPLY #22419 /* ~No, I'll be on my way.~ */ GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 4.2
  SAY #45763 /* ~I've heard whispers of a thieves' war... I don't know how there could be another guild as powerful as the Shadow Thieves, but maybe it is so.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #45765 /* ~It's strange. This other guild... I've heard nothing of it, but it has come into being so quickly and become so powerful... there must be more to it.~ */
  IF ~~ THEN REPLY #45766 /* ~I see. Well, let me see what services you have.~ */ GOTO 2
  IF ~~ THEN REPLY #45767 /* ~Perhaps you could tell me where I could find a suitable inn.~ */ GOTO 3
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #45781 /* ~I have a friend who's been taken captive by the Cowled Wizards. Do you know where they keep their prisoners?~ */ GOTO 11
  IF ~~ THEN REPLY #45768 /* ~Thank you. I'll be on my way.~ */ GOTO 5
END

IF ~~ THEN BEGIN 11 // from: 1.3 3.2 8.3 10.2
  SAY #45773 /* ~Certainly not. It must be wondrously devious, to hold those powerful sorcerers... unless the Cowled Wizards do not simply... ah... kill them. ~ */
  IF ~~ THEN REPLY #45774 /* ~Show me what services you have.~ */ GOTO 2
  IF ~~ THEN REPLY #45775 /* ~Perhaps you could tell me where I could find a suitable inn in this area.~ */ GOTO 3
  IF ~~ THEN REPLY #45776 /* ~I've heard rumors of thieves running the docks... do you know anything about that?~ */ GOTO 4
  IF ~~ THEN REPLY #45777 /* ~Thank you, I'll be on my way.~ */ GOTO 5
END
