// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DTEALNIS.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DTEALNIS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 15 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8716 /* ~Adventurers? Heh, I never thought anyone of the living would've made it up to these parts of the Hand ever again. Nevertheless, let me present myself to you. The name's Telanis... Telanis Songbender: Singer EXTRAORDINARE, MASTER of the eight-string mandolin, LOVER of beautiful women, teller of GRAND tales, and best of all... MINSTREL to the Hand!~ */
  IF ~~ THEN REPLY #8717 /* ~Greetings, Telanis. It's good to see someone that isn't hellbent on sending us to the Abyss. Why is this so?~ */ GOTO 1
  IF ~~ THEN REPLY #8718 /* ~Impressive reputation, Telanis. So how much of it is true?~ */ GOTO 2
  IF ~~ THEN REPLY #8719 /* ~A singer, huh? I'll be the judge of that. Sing me a song, minstrel.~ */ GOTO 3
  IF ~~ THEN REPLY #8720 /* ~Perhaps I'll listen to a song of yours later. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8721 /* ~Aye. As odd as it may seem, a few of us retained some semblance of our former selves after Larrel cast his spell. Everyone else has either gone mad or is intent on killing everything they see.~ */
  IF ~~ THEN REPLY #8722 /* ~How did all of this come about?~ */ GOTO 3
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8727 /* ~Why, OF COURSE it's true. All of it! I could tell you tales of women SWOONING at my feet after reciting a few lyrics from my songs. You see, it all has to do with this voice I was born with. Some would say that a voice like mine could only be a gift from Corellon himself. But I'm not one to boast.~ */
  IF ~~ THEN REPLY #8729 /* ~Entertain me then, bard. Let's hear this voice that can rival Corellon himself.~ */ GOTO 3
  IF ~~ THEN REPLY #8738 /* ~Never in my life have I heard someone so full of himself.~ */ GOTO 12
  IF ~~ THEN REPLY #8739 /* ~I am taking my leave of you and your voice for now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.0 2.0 12.0
  SAY #8740 /* ~Let me entertain you with song and perhaps this will answer some of your questions. Would you care for an old tale about Larrel? Perhaps a sad tale about the union we had with our dwarven neighbors?~ */
  IF ~~ THEN REPLY #8741 /* ~I would hear the tale of Larrel.~ */ GOTO 4
  IF ~~ THEN REPLY #8742 /* ~Tell me of the elves and the dwarves.~ */ GOTO 8
  IF ~~ THEN REPLY #8743 /* ~Another time, minstrel. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0 11.0 13.0
  SAY #8744 /* ~My tale of Larrel it is.

   In time of growth,
   Did the elves deem so,
   That a haven in the north be made

   They searched for one,
   Strong of Mind,
   Strong of Will,
   To bear this burdensome task~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #8745 /* ~Though the wizards were many
   And diligence all had,
   One of wisdom they found,
   Larrel shined above all

   Ride did he,
   Across frozen lands,
   Ascending the peaks,
   In the Spine of the World~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #8746 /* ~Beasts did he battle, 
   And darkest of hordes,
   Forthright in his quest,
   Larrel conquered all

   Winters came,
   Winters went,
   Through darkest cold night,
   The one pushed through~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #8747 /* ~In midst of this tundra,
   A place he did find,
   Home for the elves,
   Larrel did crown.~ */
  IF ~~ THEN REPLY #8748 /* ~Can you tell me the tale of the dwarves and the elves?~ */ GOTO 8
  IF ~~ THEN REPLY #8749 /* ~Many thanks, Telanis. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.1 7.0 13.1
  SAY #8751 /* ~Ahhh. The tale of the elves and the dwarves. 'Tis a sad one... 

In time of strife
Against the dark horde,
A friend we found
In the ones short and stout.

United as one,
Our forces did fight;
In battle we charged
And drove the dark back.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #8781 /* ~We danced and we drank
   With victory in hand
   An old enemy vanquished
   A new ally behind

   Agreement both made
   To craft items of light
   Weapons of Might
   Artifacts of Power~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #8782 /* ~For years upon years
   Our bond remained strong
   In times of prosperity
   Even in adversity

   When the darkness returned
   Its form we were blind
   The dwarves had betrayed us
   Weapons given to orc-kind~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #8784 /* ~Knife in back
   Deception instead of friendship
   That is what dwarves give
   To those of elvenkind~ */
  IF ~~ THEN REPLY #8785 /* ~Will you sing us the tale of Larrel now?~ */ GOTO 4
  IF ~~ THEN REPLY #8790 /* ~Many thanks, Telanis. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 2.1
  SAY #8792 /* ~How can you insult the GREAT Telanis like that? Never let it be said that Telanis the MAGNIFICENT was an unforgiving elf. Just apologize and we will call it even.~ */
  IF ~~ THEN REPLY #8793 /* ~Telanis, I humbly apologize and would hear more of your songs.~ */ GOTO 3
  IF ~~ THEN REPLY #8794 /* ~The only thing GREAT about you is your inability to hear. You are an arrogant fool.~ */ GOTO 14
  IF ~~ THEN REPLY #8795 /* ~I think it would be best if I left.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 15 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 13 // from:
  SAY #8796 /* ~I expected this. You have returned to be entertained again by the GREAT Telanis.~ */
  IF ~~ THEN REPLY #8797 /* ~I would hear the song of Larrel.~ */ GOTO 4
  IF ~~ THEN REPLY #8798 /* ~Sing us the song of the elves and the dwarves.~ */ GOTO 8
  IF ~  Global("CDTelanisDaen","MYAREA",0)
PartyHasItem("cddaen")
~ THEN REPLY #40425 /* ~Telanis, we found this ballad. Could you play it for us?~ */ GOTO 20
  IF ~  Global("CDTelanisDaen","MYAREA",3)
PartyHasItem("cddaen")
PartyHasItem("myrloch")
~ THEN REPLY #40434 /* ~We think that the Sword of Myrloch Vale is the spirit's old weapon.~ */ GOTO 17
  IF ~~ THEN REPLY #8799 /* ~Perhaps later, Telanis. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #8800 /* ~Begone then! The GREAT Telanis need not bother with those who have no appreciation for song!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("CDTelanisDaen","MYAREA",2)
Global("CDDaen","GLOBAL",0)
~ THEN BEGIN 15 // from:
  SAY #40432 /* ~Another poor, trapped spirit. However, it does seem like, unlike the cursed elves here, we may be able to help him.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #40433 /* ~Should you find his sword, return and we can try summoning him once more.~ */
  IF ~~ THEN DO ~DestroyItem("cddaen")
GiveItemCreate("cddaen",LastTalkedToBy,1000,0,0)
SetGlobal("CDTelanisDaen","MYAREA",3)
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.3
  SAY #40435 /* ~Indeed? Well let's try the ballad again.~ */
  IF ~~ THEN DO ~SetGlobal("CDDaen","GLOBAL",6)
TakePartyItem("cddaen")
UseItem("cddaen",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #40427 /* ~You are too kind, spirit.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #40428 /* ~Accurate, yes, but much too kind.~ */
  IF ~~ THEN DO ~DestroyItem("cddaen")
~ EXTERN ~CDDAEN~ 7
END

IF ~~ THEN BEGIN 20 // from: 13.2
  SAY #40426 /* ~How could a bard refuse such a request? Let me see it.~ */
  IF ~~ THEN DO ~SetGlobal("CDDaen","GLOBAL",6)
TakePartyItem("cddaen")
UseItem("cddaen",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #40429 /* ~A fellow spirit. Like many of my brethren, he seems to be out of sorts.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #40430 /* ~What is it, friend? What can we do for you?~ */
  IF ~~ THEN EXTERN ~CDDAEN~ 13
END

IF ~~ THEN BEGIN 23 // from:
  SAY #40431 /* ~What about it? We wish to help you.~ */
  IF ~~ THEN EXTERN ~CDDAEN~ 1
END
