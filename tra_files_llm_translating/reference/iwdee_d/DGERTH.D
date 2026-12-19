// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGERTH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGERTH~

IF ~  GlobalGT("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
GlobalLT("SPRITE_IS_DEADYXUNOMEI","GLOBAL",3)
Global("Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #2813 /* ~It seems this season of evils grows worse. Now the attackers that have taken our women and children attack us openly, without fear. It has been generations since such evils befell Kuldahar... and I fear worse times are to come.~ */
  IF ~  Global("Arundel_Belhifet","GLOBAL",0)
~ THEN REPLY #3103 /* ~Do not fear, Gerth, I *will* get to the bottom of these attacks. In the meantime, I'm in need of supplies.~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
  IF ~  GlobalGT("Arundel_Belhifet","GLOBAL",0)
~ THEN REPLY #3104 /* ~The evil which stole the townspeople and the evil which drives these new attackers are not the same. I'm looking for what lurks behind this new threat, but I'm in need of supplies first.~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #3105 /* ~The troubles of Kuldahar are of no interest to me, Gerth; I'm here to purchase supplies.~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #3108 /* ~I must take my leave, Gerth. Farewell.~ */ EXIT
END

IF ~  Global("Kuldahar_Murder","GLOBAL",1)
Global("Gerth_Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #3109 /* ~I was wondering when you would come here... this shop is *closed*, traveler, especially to those with hands stained in blood. Leave... and leave town while you still can walk.~ */
  IF ~~ THEN REPLY #3110 /* ~I think you would be wise to show me your wares, or it is you that will be next villager to vanish from Kuldahar.~ */ GOTO 2
  IF ~  CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #3115 /* ~I see that I am accused and convicted before I even have a chance to speak on my behalf... Gerth, I am innocent. I only seek supplies, and I have harmed no one.~ */ DO ~SetGlobal("Gerth_Kuldahar_Murder","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #3122 /* ~Very well... but perhaps I shall visit your store again when you slumber, shopkeeper. No lock or man lords over my movements.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #3123 /* ~Now you have the stones to threaten *me*, do you? Ha! You're a black-hearted one. Show you my store? Nay, I think not. I care little for my own safety... ones such as you have a special place on the executioner's axe, and it is only time that keeps you from it.~ */
  IF ~~ THEN REPLY #3126 /* ~You may not care for yourself, but there are others in town that may be harmed if you do not deal with me. Do you understand?~ */ DO ~SetGlobal("Gerth_Kuldahar_Murder","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #3127 /* ~Very well... but perhaps I shall visit you again before that time comes, shopkeeper.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #3137 /* ~What in winter's name are you talking ab... y-you wouldn't *dare*. Nay, you would, wouldn't you?! Damn you—I'll deal with you, but if anyone else in town is harmed by you...~ */
  IF ~~ THEN REPLY #3144 /* ~Now, now—*enough* with the threats. We are businessmen, and such talk has no place at the bartering table. Let us see what your little shop has to offer.~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #3147 /* ~You speak with conviction. Mayhap you're innocent of the crime... but you'd best watch yourself, for there's still those that have already formed their opinions about you, and no words of yours will sway them.~ */
  IF ~~ THEN REPLY #3148 /* ~Then I am fortunate to have found so... trusting... a soul in you, Gerth. Come, let me see what your shop has to offer.~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
END

IF ~  Global("Kuldahar_Murder","GLOBAL",1)
Global("Gerth_Kuldahar_Murder","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #3149 /* ~Oh... it is you. What do you want?~ */
  IF ~~ THEN REPLY #3150 /* ~I want to see what you have for sale.~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #3151 /* ~Nothing this day. Farewell.~ */ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
Global("Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #3152 /* ~Ah, where so the wind blows, travelers seek shelter... and supplies, mayhap? Good day and cheer to you, <SIRMAAM>; my name is Gerth—I tell by the cut of your cloth and your bearing that you are a visitor, fresh to Kuldahar; is there something you wish to purchase?~ */
  IF ~~ THEN REPLY #3153 /* ~What is this place?~ */ GOTO 8
  IF ~~ THEN REPLY #3156 /* ~Perhaps... may I see what you have for sale?~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #3157 /* ~Nothing this day, thanks. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #3158 /* ~Ah, good day and cheer to you again! How may Gerth help you this fine Kuldahar day?~ */
  IF ~~ THEN REPLY #3153 /* ~What is this place?~ */ GOTO 8
  IF ~~ THEN REPLY #3160 /* ~May I see what you have for sale?~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1718 /* ~Nothing this day, thanks.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0 7.0
  SAY #3163 /* ~This is my shop, friend—I supply caravans in the shade of this great oak. This shop was my father's, and my father's before him, and it dates almost three generations back, if you can believe it—like many of the places in Kuldahar and the surrounding lands, there is much history to be found if one digs deep enough.~ */
  IF ~~ THEN REPLY #3164 /* ~Are you a historian?~ */ GOTO 9
  IF ~~ THEN REPLY #3165 /* ~I see. May I see what you have for sale?~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #3167 /* ~Nay, I wouldn't go so far as to say that: I dabble in time's passage, perhaps, but it is not a full-time occupation, merely a hobby. I do enjoy learning more of the past and examining trinkets from around the area; I have quite a collection, a little museum of sorts. Some call it junk, but...~ */
  IF ~~ THEN REPLY #3169 /* ~What sorts of things do you collect?~ */ DO ~AddJournalEntry(2072,INFO)
~ GOTO 10
  IF ~~ THEN REPLY #3165 /* ~I see. May I see what you have for sale?~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #3172 /* ~Keys, notes, books on the region—if you happen to come across any on your travels, I'll pay a fair sum for them to take them off your hands.~ */
  IF ~~ THEN REPLY #3173 /* ~If I come across keys, books, or documents that I may need later, can I purchase them back?~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #3175 /* ~Of course! I purchase such things only for my own interest and to preserve the history and culture of the region... they do not end up on a rattling caravan to some Calimshan market, that's for certain.~ */
  IF ~~ THEN REPLY #3179 /* ~Very well. May I see what you have for sale?~ */ DO ~StartStore("KUGerth",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END
