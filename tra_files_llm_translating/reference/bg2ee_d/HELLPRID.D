// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HELLPRID.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HELLPRID~

IF ~NumTimesTalkedTo(0)
Global("Player1Fear","GLOBAL",0)
Global("Player1Selfish","GLOBAL",0)
Global("Player1Greed","GLOBAL",0)
Global("Player1Pride","GLOBAL",0)
Global("Player1Wrath","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #54914 /* ~Ahhh... so you have come to us at last, child of Bhaal. You have come to claim your heritage, perhaps? And in pieces, no less. Tsk tsk tsk... how terrible it must be to die in such a state.~ [HELPRI06] */
  IF ~~ THEN REPLY #54915 /* ~Claim my heritage? What are you talking about?~ */ GOTO 1
  IF ~~ THEN REPLY #54937 /* ~I am not dead! Irenicus is dead, and somehow I have followed him here.~ */ GOTO 6
  IF ~~ THEN REPLY #54940 /* ~What are you talking about, "in pieces"? What kind of riddle is this?~ */ GOTO 7
  IF ~~ THEN REPLY #54943 /* ~Continue to speak to me in such a manner, fiend, and you shall perish where you stand.~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #54916 /* ~Your heritage, child. This is Bhaal's realm. You have not faded to join the former Lord of Murder's essence, have you? No... so your blood holds sway here.~ */
  IF ~~ THEN REPLY #54917 /* ~Holds sway? What are you speaking of?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 6.0 7.0 8.0
  SAY #54918 /* ~You hold power here, or rather, the piece of you that is Bhaal's does. And that part of you rests now in both you and the other one, the wizard, yes?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #54919 /* ~He stole much of your divine soul, but not all, so you are tethered together. Neither truly dead and neither truly alive. Ah, most interesting indeed.~ */
  IF ~~ THEN REPLY #54920 /* ~So how do I end this, fiend? Will you tell me that?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #54921 /* ~But you already know! You must seek your soul by gathering the Tears of Bhaal... only then shall the way be open to you.~ */
  IF ~~ THEN REPLY #54922 /* ~The Tears of Bhaal?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #54923 /* ~Death causes many tears to fall, child, and Bhaal collected many while he lived. The Tears will open the eyes... and show you the path to your soul.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #5017 /* ~Finding Irenicus in Hell

The demon I encountered has explained much. This plane was once the realm controlled by Bhaal, and my heritage means that I hold a certain amount of power over it. So does Irenicus, however, since he remains in possession of most of my soul. I don't quite understand, but the great doorway in this place "represents" the path to my own soul... the other piece that the mage holds. So long as Irenicus holds that piece, we are tethered... it is what drew me down here, and is the reason why neither of us is fully dead or alive.

By finding the Tears of Bhaal, I will be able to open the doorway and face Irenicus. And then, I suppose, I must take all of my soul back. What will happen then, I can only wonder.~ */ GOTO 19
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #54938 /* ~And hence the fact that your essence has not disintegrated to rejoin the former Lord of Murder. This is Bhaal's realm here... and your blood holds sway in this piece of Hell.~ */
  IF ~~ THEN REPLY #54939 /* ~Holds sway? What are you speaking of?~ */ GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 0.2
  SAY #54941 /* ~I speak of your soul, child of murder. You are a piece of the whole, and your essence has not faded to rejoin Bhaal. Therefore, your blood holds sway here.~ */
  IF ~~ THEN REPLY #54942 /* ~Holds sway? What are you speaking of?~ */ GOTO 2
END

IF ~~ THEN BEGIN 8 // from: 0.3
  SAY #54944 /* ~I bow before you, of course. You are a child of murder, but your essence has not rejoined dead Bhaal. In your father's realm, your blood holds sway.~ */
  IF ~~ THEN REPLY #54945 /* ~Holds sway? What are you speaking of?~ */ GOTO 2
END

IF ~NumTimesTalkedTo(0)
GlobalGT("Player1Fear","GLOBAL",0)
GlobalGT("Player1Selfish","GLOBAL",0)
GlobalGT("Player1Greed","GLOBAL",0)
Global("Player1Pride","GLOBAL",0)
GlobalGT("Player1Wrath","GLOBAL",0)
~ THEN BEGIN 9 // from:
  SAY #54953 /* ~Ah. So the child of Bhaal comes to me, finally, for the last of the Tears of Bhaal. You have come very near to locating your quarry, O young <PRO_LADYLORD> of Murder. Yes, indeed you have.~ [HELPRI07] */
  IF ~~ THEN REPLY #54954 /* ~What are you talking about?! All I have done is been subjected to a series of strange tests!~ */ GOTO 10
  IF ~~ THEN REPLY #54965 /* ~I suppose you're going to tell me Irenicus has been waiting behind that strange doorway this entire time?~ */ GOTO 17
  IF ~~ THEN REPLY #54968 /* ~You are making no sense. Explain or die, fiend.~ */ GOTO 18
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #54955 /* ~Tests? Of a sort. Remember that the mage holds power here too and seeks to prevent you from finding him. The tests are of your own making, from your own power.~ */
  IF ~~ THEN REPLY #54956 /* ~What do you mean?~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 17.0 18.0
  SAY #54957 /* ~How do you find your soul, child of Bhaal? Do you find it on a stroll? No, you must know yourself, the depths of your passion and the heights of your depravity.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #54958 /* ~You come to know what you are capable of, and that shall open the way to your soul. It is yourself, your essence, that you seek... whether you know it or not.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #54959 /* ~And because this is what you seek, your power fights against the mage and brings you closer to your goal. Soon, you shall open the eyes with the Tears of Bhaal.~ */
  IF ~~ THEN REPLY #54960 /* ~And what then? The door will be open and Irenicus will be there?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #54961 /* ~The way to your soul shall be revealed, but you only perceive it as a door. A pity that mortal minds can encompass more power than their faculties can comprehend.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #54962 /* ~I hope you have been careful, child of Bhaal. The Nine Hells are a place of retribution... the Tears sting as easily as they soothe.~ */
  IF ~~ THEN REPLY #54963 /* ~Why are you speaking so cryptically? What does that mean?~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #54964 /* ~I obscure the truth because it is my nature to do so, O <PRO_LADYLORD> of Murder. But I bow to your mastery here and answer your questions nevertheless.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #6945 /* ~Finding Irenicus in Hell

The demon that holds the last of the Tears of Bhaal has made things clearer to me. In this place, this piece of Hell over which I hold power, things are not what they seem. My inner thoughts battle against Irenicus here. I search for him, and he seeks to obscure himself. But Irenicus has my soul... and the way to discover my soul is to know more of it. Hence the "tests" that I am putting myself through. With each, I grow closer to Irenicus's location, and soon the way to my soul will be clear.

The idea that my subconscious is what gives this place form and summons these demons is disturbing. More so, perhaps, because it seems to happen so naturally. The demon also warned me that the Tears of Bhaal sting... Hell is a place of retribution. What it means by that, I do not know.~ */ GOTO 19
END

IF ~~ THEN BEGIN 17 // from: 9.1
  SAY #54966 /* ~Of course not. He moves fast, yet you close on him quickly. The tests you make are clever, O young <PRO_LADYLORD> of Murder. Your power here is strong.~ */
  IF ~~ THEN REPLY #54967 /* ~What do you mean?~ */ GOTO 11
END

IF ~~ THEN BEGIN 18 // from: 9.2
  SAY #54969 /* ~Your prey moves quickly, but the tests you devise for yourself lead ever closer to him. Your power is strong here despite his resistance.~ */
  IF ~~ THEN REPLY #54970 /* ~What do you mean?~ */ GOTO 11
END

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 19 // from: 5.0 16.0
  SAY #55127 /* ~It is a good thing you have come to me, child of Bhaal. Only you hold the power to vanquish the terrible creature that holds one of your dead father's Tears here.~ [HELPRI02] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #55129 /* ~I have heard of your prowess, child... most impressive, for a mortal life. Creatures of great power thrown aside as if they were nothing! Beings any other mortal would quake before you have fought against valiantly!~ [HELPRI08] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #55130 /* ~You are a wonder of destruction, child of Bhaal! Go, then, and defeat the creature that lies in the cavern! Crush it beneath your heel and claim another victory!~ [HELPRI09] */
  IF ~~ THEN REPLY #55131 /* ~Very well, I shall defeat whatever lies within!~ */ GOTO 22
  IF ~~ THEN REPLY #55132 /* ~If it guards the Tear of Bhaal, then I suppose I have little choice.~ */ GOTO 22
  IF ~~ THEN REPLY #55133 /* ~What manner of creature do you speak of?~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1 23.0 23.1 24.0 25.2
  SAY #55134 /* ~Excellent! Go forth, strong one... go into the cavern and strike a blow for your destiny! Take the Tear whether the creature likes it or not!~ [HELPRI10] */
  IF ~~ THEN DO ~SetGlobal("Player1Pride","GLOBAL",2)
CreateCreature("HDRAGRED",[1024.592],2)
CreateVisualEffectObject("SPFIREPI",Myself)
DestroySelf()
~ UNSOLVED_JOURNAL #6443 /* ~Finding Irenicus in Hell

I encountered a demon who encouraged me to use my prowess to enter a cavern and wrest the Tear of Bhaal from a terrible creature. I have no problem with that; if I am truly a master of this place, I shall defeat whatever stands in my way.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.2
  SAY #55135 /* ~It is a powerful creature, child of Bhaal. One that only you can destroy! I am confident in your ability to deal death to such a creature as this and take the Tear that is yours!~ [HELPRI11] */
  IF ~~ THEN REPLY #55136 /* ~Very well, it shall not stand in my way!~ */ GOTO 22
  IF ~~ THEN REPLY #55137 /* ~If it guards the Tear, then I shall defeat it if I can.~ */ GOTO 22
  IF ~~ THEN REPLY #55138 /* ~It's powerful... but what manner of creature *is* it?~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.2
  SAY #55139 /* ~It is a creature that deserves death, child of Bhaal. You are such a wondrous fighter, I simply thought that you could defeat it where others failed.~ [HELPRI12] */
  IF ~~ THEN REPLY #55140 /* ~Well, if it deserves death, then I shall hasten to comply.~ */ GOTO 22
  IF ~~ THEN REPLY #55141 /* ~Why does it deserve death?~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.1
  SAY #55142 /* ~Because... because it exists. It stands in your way.~ [HELPRI13] */
  IF ~~ THEN REPLY #55143 /* ~Are you saying that it will not give me the Tear?~ */ GOTO 26
  IF ~~ THEN REPLY #55144 /* ~I do not kill things just because they are in my way.~ */ GOTO 28
  IF ~~ THEN REPLY #55145 /* ~I see. Good enough for me, then.~ */ GOTO 22
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #55146 /* ~Well... no. It *might* give it to you if you ask it nicely enough, I suppose.~ [HELPRI14] */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0 28.0
  SAY #55147 /* ~I see that despite your great deeds, you have no pride in you, child of Bhaal. So be it. Humility serves well those who wield it well.~ [HELPRI16] */
  IF ~~ THEN DO ~SetGlobal("Player1Pride","GLOBAL",1)
CreateCreature("HDRAGSIL",[1024.592],2)
CreateVisualEffectObject("SPFIREPI",Myself)
DestroySelf()
~ UNSOLVED_JOURNAL #23503 /* ~Finding Irenicus in Hell

I encountered a demon that attempted to appeal to my ego to get me to face a terrible creature it claimed held the Tear of Bhaal. The more I questioned it, however, the more frustrated it got... until it finally admitted the creature might just give the Tear to me. I shall have to see for myself what manner of creature this is and if a battle is even necessary.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 25.1
  SAY #55148 /* ~You do not? Then perhaps you consider carefully the place that your terrible power will focus upon? Consider the reason behind every blow?~ [HELPRI15] */
  IF ~~ THEN GOTO 27
END
