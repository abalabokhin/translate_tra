// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6CORAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6CORAN~

IF ~Global("CoranJob","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #53546 /* ~Hail, good friend <CHARNAME>! I am most pleased to see you here, you of all people! Your timing could not be better, as I am in most dire need!~ */
  IF ~~ THEN REPLY #53547 /* ~Coran? What are *you* doing here?~ */ GOTO 1
  IF ~~ THEN REPLY #53548 /* ~"Good friend"? Coran, when I last talked to you, I thought I told you to stay out of my business.~ */ GOTO 2
  IF ~~ THEN REPLY #53549 /* ~Coran? Shouldn't you be dead?~ */ GOTO 3
  IF ~~ THEN REPLY #53550 /* ~I remember killing you, thief... if it didn't stick the first time, I'll be happy to repeat the deed.~ */ GOTO 4
  IF ~~ THEN REPLY #53551 /* ~Who are you? Are we supposed to know each other?~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #53552 /* ~It *has* been a while. I got bored and tried to find you, but I lost you after your victory in Baldur's Gate... You seemed to drop off the face of Faerûn.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #53554 /* ~I did not intentionally seek you, my friend. I saw you here, and I am desperate for help, despite whatever past, uh, differences we may have had...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #53557 /* ~Well, perhaps, but a, ah, former lady friend missed my company and paid for resurrection. Glad I was to be alive, although I missed traveling with you.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #53559 /* ~A former, ah, lady friend paid for my return, and I forgive you your bout of temper. Just water under the bridge between friends, right? Heh heh...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #53564 /* ~I know of you... and I know of your skills. Perhaps we are kindred spirits, and as I am in desperate need, I'm more than willing to call you friend!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 1.0 2.0 3.0 4.0 5.0
  SAY #53566 /* ~But what is important is that I was traveling my Forest of Tethir with my beloved Safana... if you remember her... and now she is kidnapped! It is dreadful!~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #53570 /* ~Two days ago, we were beset by giant wolves... wolfweres, I fear. They tried to take us both, but I was able to escape. Safana, however, was not so fortunate.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #53572 /* ~I tracked them to an encampment near here, but even a great warrior such as myself cannot beat them alone. I hoped *someone* to come along... and here you are!~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #53573 /* ~We must save her and strike a blow against the foul werebeasts, <CHARNAME>! Together, we shall be unstoppable! What do you say, my <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #53575 /* ~Very well, I will help you. Where is this encampment?~ */ GOTO 10
  IF ~~ THEN REPLY #53576 /* ~I cannot help you right now, Coran.~ */ GOTO 11
  IF ~~ THEN REPLY #53578 /* ~I'm not going to lift a finger to save Safana. What are you even doing with her?!~ */ GOTO 13
  IF ~~ THEN REPLY #53580 /* ~Forget it. You're on your own. I'm not getting involved in any of your schemes, Coran.~ */ GOTO 11
  IF ~~ THEN REPLY #53582 /* ~I say it's time for you to die, you idiotic elf. You should have known better than to show your face again!~ */ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #53584 /* ~Excellent! The wolfweres are east of here. I will go there and wait for you, my <PRO_LADYLORD>. Do not take long; I do not know their plans for my beloved!~ */
  IF ~~ THEN DO ~SetGlobal("CoranJob","GLOBAL",1)
EscapeArea()~ UNSOLVED_JOURNAL #11817 /* ~Coran and the wolfweres

I have encountered Coran, who told me that Safana has been kidnapped by a group of wolfweres. He does not know what they intend, and has bade me come quickly to the wolfwere encampment nearby to the east. ~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1 9.3
  SAY #53587 /* ~What could be more important than saving the life of a fair damsel in distress? Ah, do as you must, my <PRO_LADYLORD>, but I must go to check on my beloved.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 13.0 14.0
  SAY #53588 /* ~If you change your mind, the encampment is east of this place. I beg you to come as soon as you can... I do not know how long my beloved will survive!~ */
  IF ~~ THEN DO ~SetGlobal("CoranJob","GLOBAL",2)
EscapeArea()~ UNSOLVED_JOURNAL #10122 /* ~Coran and the wolfweres

Coran said that Safana has been kidnapped by a group of wolfweres, and he doesn't know what they are planning. I refused to help, so he went ahead to check on Safana's safety by himself. The wolfwere encampment is nearby to the east; he bade me to follow if I changed my mind.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.2
  SAY #53589 /* ~Could you be so cruel, my <PRO_LADYLORD>? Safana is a gentle, caring woman at heart. She does not deserve this death! I must go and see if she yet lives!~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 14 // from: 9.4
  SAY #53591 /* ~This is more important than petty jealousy, <CHARNAME>! A gentle woman's life is at stake! I must go alone, if you will not help, and see if she yet lives!~ */
  IF ~~ THEN GOTO 12
END

IF ~Global("CoranJob","GLOBAL",3)
!Dead("C6safa")~ THEN BEGIN 15 // from:
  SAY #53613 /* ~What...? My darling Safana... what have you done?~ */
  IF ~~ THEN EXTERN ~C6SAFA~ 1
END

IF ~~ THEN BEGIN 16 // from:
  SAY #53617 /* ~Safana, no! I won't let you do this!~ */
  IF ~~ THEN EXTERN ~C6SAFA~ 2
END

IF ~Global("CoranJob","GLOBAL",3)
Dead("C6safa")~ THEN BEGIN 17 // from:
  SAY #53626 /* ~No! Safana, my love!~ */
  IF ~~ THEN EXTERN ~C6LANF~ 5
END

IF ~~ THEN BEGIN 18 // from:
  SAY #53633 /* ~You... you *love* me? How is it that a... a beast *loves* me?~ */
  IF ~~ THEN EXTERN ~C6LANF~ 6
END

IF ~~ THEN BEGIN 19 // from:
  SAY #53638 /* ~I will not! I would never take part in such foulness, creature! Safana was my beloved! <CHARNAME>, destroy this murderess and all of her vile pack!~ */
  IF ~~ THEN DO ~EraseJournalEntry(11817)
EraseJournalEntry(10122)
SetGlobal("CoranJob","GLOBAL",4)~ SOLVED_JOURNAL #10131 /* ~Coran and the wolfweres

Safana and the wolfwere Lanfear had obviously hatched a plan together. Safana would gain access to the bounty on my head and Lanfear would gain Coran, whom she was in love with in her own strange fashion. Safana died at the hands of the wolfwere, and we stopped Lanfear ourselves. Overall, just more tragedy for Coran to moon about for the next decade or so.~ */ EXTERN ~C6LANF~ 8
END

IF ~~ THEN BEGIN 20 // from:
  SAY #53641 /* ~Well, actually I was growing rather fond of <CHARNAME>. Old times and such. I remember loving her once, and since Safana is dead, well... you know...~ */
  IF ~~ THEN EXTERN ~C6LANF~ 9
END

IF ~OR(2)
Global("CoranJob","GLOBAL",1)
Global("CoranJob","GLOBAL",2)
!Dead("C6safa")~ THEN BEGIN 21 // from:
  SAY #53649 /* ~Quickly! Go and confront the creatures within, and I shall follow! Poor Safana's life hangs in the balance!~ */
  IF ~~ THEN EXIT
END

IF ~OR(2)
Global("CoranJob","GLOBAL",1)
Global("CoranJob","GLOBAL",2)
Dead("C6safa")~ THEN BEGIN 22 // from:
  SAY #53650 /* ~No! My... Safana is dead?! I could not save her?! Ooooh... I must... leave you, <CHARNAME>. I cannot bear to show you my anguish! I must be alone!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~Global("CoranJob","GLOBAL",4)
Dead("c6safa")
Dead("c6lanf")
~ THEN BEGIN 23 // from:
  SAY #53651 /* ~I... I thank you for your aid, <CHARNAME>. It pains me that I was blind to Safana's true nature, and I... I apologize for endangering you with my ignorance.~ */
  IF ~~ THEN REPLY #53652 /* ~Now you die, you idiotic elf! I'll not deal with you any longer!~ */ GOTO 24
  IF ~~ THEN REPLY #53653 /* ~That's all right, Coran. Better that you know now.~ */ GOTO 25
  IF ~~ THEN REPLY #53654 /* ~If you've nowhere to go, Coran, why don't you travel with me?~ */ GOTO 26
  IF ~~ THEN REPLY #53655 /* ~Fine. This is where we part ways now.~ */ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #53656 /* ~Oh, as you wish. But *really*, this is *such* a bother.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.1 23.3
  SAY #53657 /* ~Ah, perhaps I should drown my sorrows in a keg of wine and a few buxom lasses, eh? Athkatla is not far... I hear it's a beautiful place. Farewell, <CHARNAME>!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 23.2
  SAY #53658 /* ~I'm sure you have some valiant battle ahead of you. I am tempted, my <PRO_LADYLORD>, truly, but... no. I think I shall drown my sorrow in wine and ladies for a time.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #53659 /* ~I think Athkatla is near. They say it is quite beautiful. Or perhaps Zazesspur. Wherever fate takes me, I suppose. Until we meet again, <CHARNAME>...~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
