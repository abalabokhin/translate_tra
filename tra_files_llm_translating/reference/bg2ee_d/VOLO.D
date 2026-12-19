// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VOLO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VOLO~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #739 /* ~I have done what I can. Might I expect a reward? I do not mean to appear crass.~ */
  IF ~~ THEN REPLY #5745 /* ~That is... unfortunate. She was a friend. I had hoped your support would prevent any deaths. Too many of my people have been killed or gone missing recently.~ */ JOURNAL #5775 /* ~Running the Five Flagons playhouse

Well, of *course* there would be an emergency on opening night. Meck said I should come as soon as possible, although I doubt Higgold would go ahead and hold the play without me. I suppose I should go as quickly as I can, though.~ */ GOTO 2
  IF ~~ THEN REPLY #5746 /* ~They seemed to know her, though she did not know them. ~ */ JOURNAL #5776 /* ~Running the Five Flagons playhouse

Well, the dress rehearsal is done. Higgold tells me that the opening night's performance will be within a week... perhaps a bit more. Either way, Meck will be sent to tell me when it will be exactly, in case I want to attend. All the information has gone out about Athkatla, and Higgold expects this to be a big event. Hopefully, there aren't any *more* problems...~ */ GOTO 3
  IF ~~ THEN REPLY #5747 /* ~What do I care? She was your problem, not mine.~ */ GOTO 6
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #740 /* ~You may go if you wish. I will stay... oh no. Wait! Um, could you stay longer? I need... oh forget it. Damn it all, if it's not one thing it's another!~ */
  IF ~~ THEN REPLY #5762 /* ~I'll go to the Graveyard District at once. These vile creatures will not escape. ~ */ JOURNAL #5776 /* ~Running the Five Flagons playhouse

Well, the dress rehearsal is done. Higgold tells me that the opening night's performance will be within a week... perhaps a bit more. Either way, Meck will be sent to tell me when it will be exactly, in case I want to attend. All the information has gone out about Athkatla, and Higgold expects this to be a big event. Hopefully, there aren't any *more* problems...~ */ GOTO 9
  IF ~~ THEN REPLY #5763 /* ~This is too dangerous. There could be any number of vampires there!~ */ JOURNAL #5775 /* ~Running the Five Flagons playhouse

Well, of *course* there would be an emergency on opening night. Meck said I should come as soon as possible, although I doubt Higgold would go ahead and hold the play without me. I suppose I should go as quickly as I can, though.~ */ GOTO 8
  IF ~~ THEN REPLY #5765 /* ~You have my best wishes, <CHARNAME>. I wish you well. ~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #741 /* ~Farewell then. Take care.~ */
  IF ~~ THEN REPLY #5752 /* ~Fishwife~ */ GOTO 4
  IF ~~ THEN REPLY #5754 /* ~You may not care about my people, <CHARNAME>, but I do. They deserve protection, and in fact, if they do not get it, you will not see your Imoen.~ */ GOTO 6
  IF ~~ THEN REPLY #5755 /* ~Yes, I will hear you. What must happen next?~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #742 /* ~What is it now? Speak up, I've not got all day!~ */
  IF ~~ THEN REPLY #5756 /* ~Wizard Slayer~ */ GOTO 6
  IF ~~ THEN REPLY #5757 /* ~Annalynn~ */ EXIT
  IF ~~ THEN REPLY #5760 /* ~Go to the Graveyard District and find their hideout. There is a network of tombs beneath the graves where another spy tracked one of Bodhi's servants.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.2
  SAY #743 /* ~What is it? Is there something else I can help you with?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 8.0 9.2
  SAY #744 /* ~I am thankful, and I will give you what reward I can. Now that father is gone, I have to... oh no. Uh, could I persuade you to... uh... no. No, forget it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.2 1.2 2.1 3.0 8.1 9.0
  SAY #745 /* ~Thank you, yes. I will just take my reward and go. Farewell and good luck.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.2 8.2 9.1
  SAY #5759 /* ~Be on your guard. This Bodhi is the most intelligent and brutal foe I have ever had. If we are lax in our vigilance, we will be at the disadvantage.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.1
  SAY #5766 /* ~Annalynn~ */
  IF ~~ THEN REPLY #5773 /* ~Thank you! I am released!~ */ GOTO 5
  IF ~~ THEN REPLY #5768 /* ~Behind the door is a gloom-filled, musty closet with nothing of interest.~ */ GOTO 6
  IF ~~ THEN REPLY #5774 /* ~These massive gears serve no discernible purpose.~ */ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 1.0
  SAY #5767 /* ~As you look through the door, you see that the interior of this building has fallen into disrepair. It would be foolish to enter.~ */
  IF ~~ THEN REPLY #5769 /* ~It is in your best interest not to waste time. Go to the Graveyard District and destroy the evil within. Then we will literally have clear sailing. ~ [ARAN11] */ GOTO 6
  IF ~~ THEN REPLY #5770 /* ~This is a small stone that floats in an orbit around the owner's head. Simply equip the stone to set it in its orbit. These obviously magical stones have different properties depending on their color.

STATISTICS:

Weight: 0~ */ GOTO 7
  IF ~~ THEN REPLY #5771 /* ~Come, my pretty children! Hee hee!~ */ GOTO 5
END

IF ~Dead("Mulahey")
Global("NashkellAdventures","GLOBAL",0)
~ THEN BEGIN 10 // from:
  SAY #8534 /* ~Wisdom does not fade with age, my friend. If anything, it grows stronger. Now excuse me, but I have some other tasks to perform.~ */
  IF ~~ THEN DO ~SetGlobal("NashkellAdventures","GLOBAL",1)
~ JOURNAL #16570 /* ~Running the Five Flagons playhouse

Meck came to tell me that Higgold has the dress rehearsal ready for me to view at the playhouse. If I am ever going to see what he's been planning all this time, now is the time to see it. Besides... Higgold won't put the play on until I take a look at it first. I am the patron, after all.~ */ EXIT
END

IF ~Global("FREESLAV","GLOBAL",1)
Global("NashkellAdventures","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #8535 /* ~Oh, you are pathetic, Keldorn. You are a hypocrite and a liar! You care nothing for me, only for your honor. Why should I believe anything you say? I'd spit in your face, but you aren't worth even that!~ [ANOMEN59] */
  IF ~~ THEN DO ~SetGlobal("NashkellAdventures","GLOBAL",3)
~ JOURNAL #16571 /* ~Running the Five Flagons playhouse

Meck has appeared, mentioning that there is some problem with the music that needs my attention. Gods! Can Higgold handle *nothing* by himself?~ */ EXIT
END

IF ~Global("FREESLAV","GLOBAL",0)
Global("NashkellAdventures","GLOBAL",2)
~ THEN BEGIN 12 // from:
  SAY #8536 /* ~Familiar has died; Hit Points lost.~ */
  IF ~~ THEN DO ~SetGlobal("NashkellAdventures","GLOBAL",3)
~ JOURNAL #16572 /* ~Running the Five Flagons playhouse

Meck appeared, telling me that I am needed at the playhouse. Something about "strange happenings" and even Meck being scared. Perhaps this has something to do with this curse that Zaren mentioned? If I want to see, I'll have to go there soon.~ */ EXIT
END

IF ~Dead("Sarevok")
Global("VoloSarevok","GLOBAL",0)
~ THEN BEGIN 13 // from:
  SAY #8537 /* ~A familiar has already been summoned.~ */
  IF ~~ THEN DO ~SetGlobal("VoloSarevok","GLOBAL",1)
~ JOURNAL #16573 /* ~Running the Five Flagons playhouse

Now *this* is interesting. Meck found me once again, this time saying that barbarians had taken over the playhouse! Higgold sent for me immediately... probably for the best as well. I suppose the town guard could handle it, but maybe I should go and see what's going on personally.~ */ EXIT
END

IF ~True()
~ THEN BEGIN 14 // from:
  SAY #9877 /* ~When should I use this hand?~ */
  IF ~~ THEN EXIT
END
