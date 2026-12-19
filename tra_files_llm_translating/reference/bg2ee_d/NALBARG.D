// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NALBARG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NALBARG~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #46207 /* ~Yo ho ho for the lads now at rest! Yo ho ho so they say! We'll drink for the lads that have sunk to their rest, and we'll drink for the living just the same!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #46230 /* ~Oooh, my head is barely on my legs today. Too much of the miller's tales and his damn home-brew.~ */
  IF ~~ THEN REPLY #46354 /* ~Hello, friend. I see you enjoy a drink or two along with your fresh sea air?~ */ GOTO 2
  IF ~~ THEN REPLY #46355 /* ~Are you Barg? I am looking for a man named Barg.~ */ GOTO 3
  IF ~~ THEN REPLY #46356 /* ~Stand still, villain! I would talk to you about your master, Isaea!~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #46358 /* ~You... you have that right, <SIRMAAM>. Never met a bottle I didn't like. Nothing wrong with that, is there?~ */
  IF ~~ THEN REPLY #46360 /* ~No, no, I was just wondering who provides it for you. Must be expensive.~ */ GOTO 5
  IF ~~ THEN REPLY #46361 /* ~Nothing, though I wonder who would employ you in such a state?~ */ GOTO 5
  IF ~~ THEN REPLY #46364 /* ~Not unless it comes from illegal sources. What say you about that?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #46365 /* ~Let me think now... er... yes! Yes, that is my name. What can I do for you, friend?~ */
  IF ~~ THEN REPLY #46384 /* ~Do you work for Isaea? What does that bastard pay you to do?~ */ GOTO 8
  IF ~~ THEN REPLY #46385 /* ~You are not my friend. Tell me, who pays for your bottles?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #46370 /* ~Ohhh, don't yell quite so loud. Isaea? What do you want to know about him? Never liked the fellow much. Smells funny.~ */
  IF ~~ THEN REPLY #46374 /* ~What does he pay you to do?~ */ GOTO 8
  IF ~~ THEN REPLY #46375 /* ~What business is he in?~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 2.0 2.1 2.2 3.1
  SAY #46371 /* ~My source is as true with me and my fellows as can be. Nothing under the table there. Simple business arrangement.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #46372 /* ~Of course, the whole matter is not viewed as such by the guards, but it's an honorable trade amidst ourselves.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #46373 /* ~Isaea foots the bill. *hic* He's a right gent, if a bit too much fop in the britches. Want me to set you up with a job?~ */
  IF ~~ THEN REPLY #46382 /* ~Sure. What is it that you actually do?~ */ GOTO 8
  IF ~~ THEN REPLY #46383 /* ~What does that scoundrel pay you to do?!~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 3.0 4.0 4.1 7.0 7.1
  SAY #46376 /* ~Pirating, of course. Oh, the others'll be all quiet about it, but *hic* but I'm right proud. Keeps them merchants on their toes, hehe.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #46378 /* ~Of course, that Isaea is into other things too, but me and the boys don't go in for slavery and such.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #46379 /* ~Me, I've never talked to that slaver contact, Dirth. Hey, what do you suppose they pay to get the guard to look the other way?~ */
  IF ~~ THEN REPLY #46380 /* ~Well, I don't...~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #46381 /* ~Must be thousands to overlook it. Wow, that's a lot. Anyway, I've never even talked to Dirth *hic* even though I spend hours in the Sea's Bounty. Ain't even far from here. Wanna drink?~ */
  IF ~~ THEN REPLY #46386 /* ~Thanks for the help. That's more than I needed to know.~ */ UNSOLVED_JOURNAL #5831 /* ~Nalia abducted by Isaea Roenall

Barg was drunk and more than willing to talk, hinting at Isaea's involvement in piracy and slaving. He mentioned a slaver contact named Dirth, who can be found at the Sea's Bounty and may be able to provide more concrete information.~ */ GOTO 12
  IF ~~ THEN REPLY #46387 /* ~You should think twice about your vocation. I'd hate to have to kill you for it.~ */ UNSOLVED_JOURNAL #5831 /* ~Nalia abducted by Isaea Roenall

Barg was drunk and more than willing to talk, hinting at Isaea's involvement in piracy and slaving. He mentioned a slaver contact named Dirth, who can be found at the Sea's Bounty and may be able to provide more concrete information.~ */ GOTO 13
  IF ~~ THEN REPLY #46388 /* ~I'm through with you, filthy pirate. Time to answer for your crimes!~ */ UNSOLVED_JOURNAL #5831 /* ~Nalia abducted by Isaea Roenall

Barg was drunk and more than willing to talk, hinting at Isaea's involvement in piracy and slaving. He mentioned a slaver contact named Dirth, who can be found at the Sea's Bounty and may be able to provide more concrete information.~ */ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #46389 /* ~*hic* Almost more than I know my... myself. Good travels to you, stranger.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToBarg","GLOBAL",1)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #46391 /* ~Don't *hic* go getting mad and all. Never harmed a soul in my life. Relieved a few of their purses, but never harmed 'em.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0 15.0
  SAY #46394 /* ~Ahh, you wouldn't understand.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToBarg","GLOBAL",1)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 11.2
  SAY #46395 /* ~Hey, what? *hic* Don't go getting mad! I never hurt a soul! Hon—*hic*—honest!~ */
  IF ~~ THEN GOTO 14
END
