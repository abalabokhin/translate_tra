// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : YAGCON.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~YAGCON~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #65922 /* ~You there, <PRO_RACE>! Release me from these chains!~ */
  IF ~~ THEN REPLY #65923 /* ~Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #65924 /* ~Why are you chained up in this place?~ */ GOTO 2
  IF ~~ THEN REPLY #65925 /* ~Hold on just a minute. I'm not about to fall for another trap.~ */ GOTO 1
  IF ~~ THEN REPLY #65927 /* ~What's in it for me if I set you free?~ */ GOTO 5
  IF ~~ THEN REPLY #65933 /* ~Yes, of course. I shall release you at once.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #65928 /* ~A trap? I have been chained here against my will, this is no trap. Now release me at once!~ */
  IF ~~ THEN REPLY #65929 /* ~Maybe I should just leave you here.~ */ GOTO 4
  IF ~~ THEN REPLY #65930 /* ~I'm sorry, my good lady. I will release you at once.~ */ GOTO 7
  IF ~~ THEN REPLY #65931 /* ~What's in it for me if I set you free?~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #65934 /* ~Why do you think, fool? I am Yaga-Shura's unwilling concubine. Now release me at once!~ */
  IF ~~ THEN REPLY #65937 /* ~Maybe I should just leave you here.~ */ GOTO 4
  IF ~~ THEN REPLY #65938 /* ~I'm sorry, my good lady. I will release you at once.~ */ GOTO 7
  IF ~~ THEN REPLY #65939 /* ~What's in it for me if I set you free?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #65935 /* ~What does my name matter? I am in need of help. Release my chains at once!~ */
  IF ~~ THEN REPLY #65940 /* ~Maybe I should just leave you here.~ */ GOTO 4
  IF ~~ THEN REPLY #65941 /* ~I'm sorry, my good lady. I will release you at once.~ */ GOTO 7
  IF ~~ THEN REPLY #65943 /* ~What's in it for me if I set you free?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 3.0 5.1
  SAY #65947 /* ~Wait! Wait. I have information. Release me, and I will tell you what I know about the master of this place—the fire giant Yaga-Shura.~ */
  IF ~~ THEN REPLY #65954 /* ~Very well, I will set you free. But don't even *think* about trying anything.~ */ GOTO 7
  IF ~~ THEN REPLY #65955 /* ~I still have a bad feeling about this. I think I'll just leave you here.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 0.3 1.2 2.2 3.2
  SAY #65950 /* ~You demand payment to release a chained and helpless woman? What kind of vile scum are you?~ */
  IF ~~ THEN REPLY #65951 /* ~I am sorry. I shall release you at once. ~ */ GOTO 7
  IF ~~ THEN REPLY #65953 /* ~Insult me? Well, maybe I should just leave you here. ~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #65956 /* ~You monster! May you rot in the Abyss! You are no better than the beast that keeps me here against my will!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.4 1.1 2.1 3.1 4.0 5.0
  SAY #65961 /* ~Ah... free at last. I suppose I am in your debt. Well, I will be beholden to no <PRO_MANWOMAN>. Though it galls me, I will tell you what I know of Yaga-Shura.~ */
  IF ~~ THEN DO ~AddXP2DA("Plot14A")
DestroyItem("chains")~ GOTO 8
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN DO ~AddXP2DA("Plot14A")
DestroyItem("chains")~ EXTERN ~HAERD25J~ 3
  IF ~IsValidForPartyDialog("Nalia")~ THEN DO ~AddXP2DA("Plot14A")
DestroyItem("chains")~ EXTERN ~NALIA25J~ 3
END

IF ~~ THEN BEGIN 8 // from: 7.0 14.0 15.0 19.2
  SAY #65962 /* ~Ask your questions, <PRO_RACE>, and I will answer them as best I may. But be quick—I desire to escape before the master of this place returns.~ */
  IF ~~ THEN REPLY #65966 /* ~Tell me what you know about Yaga-Shura.~ */ GOTO 16
  IF ~~ THEN REPLY #65967 /* ~I demand you tell me who you are and how you got here.~ */ GOTO 9
  IF ~~ THEN REPLY #65968 /* ~Do you know how Yaga-Shura's invincibility can be overcome?~ */ GOTO 17
  IF ~~ THEN REPLY #65991 /* ~You look like you know how to handle a blade. Will you join up with my group?~ */ GOTO 15
  IF ~~ THEN REPLY #66047 /* ~I have nothing I need to ask you. You may go, if you wish.~ */ GOTO 20
  IF ~~ THEN REPLY #66118 /* ~I don't like your attitude. You best not anger me, considering you have no weapons or armor!~ */ GOTO 21
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #65971 /* ~I should cut your tongue out for your impertinence... but since I have no weapon, and since you did save my life...~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #65972 /* ~My name is Ehlastra, a warrior from the northern lands. I had heard legends of Yaga-Shura, a child of Bhaal born unto a giantess. I came to this place to see if the legends were true.~ */
  IF ~~ THEN REPLY #65974 /* ~I thought you had been kidnapped. ~ */ GOTO 11
  IF ~~ THEN REPLY #65976 /* ~So you came to kill Yaga-Shura?~ */ GOTO 11
  IF ~~ THEN REPLY #65977 /* ~You mean you were just curious? Surely there must be more to it than that.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2
  SAY #65979 /* ~You simple fool! I came here to join Yaga-Shura, to offer my sword to his service, to follow the mighty giant as his army laid waste to the southlands!~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #65984 /* ~I wanted to become part of his unstoppable war machine, to revel in the slaughter, to have my blade drip with the blood of all those Yaga-Shura crushed beneath his mighty boot! ~ */
  IF ~~ THEN REPLY #65985 /* ~And instead you wound up as his pleasure slave. How ironic.~ */ GOTO 13
  IF ~~ THEN REPLY #65986 /* ~It seems you have been suitably punished for your savage bloodlust, Ehlastra. ~ */ GOTO 13
  IF ~~ THEN REPLY #65987 /* ~You are lucky they didn't kill you.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2
  SAY #65988 /* ~The fire giants in this temple are shortsighted fools. They recognized my warrior skills, but saw me only as a potential mate for Yaga-Shura, a chance for him to further spread Bhaal's seed.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #65989 /* ~But now they are dead, and I yet survive. My only regret is that I could not kill Yaga-Shura's followers with my own hands. I have nothing more to say on this matter.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 15 // from: 8.3
  SAY #65990 /* ~Your instincts are not wrong—I am a veteran warrior of many battles. But I have no desire to stay in this land. Once your questions are done, I will return to my northern home.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 16 // from: 8.0
  SAY #65992 /* ~I have heard the legends—Yaga-Shura cannot be defeated; he is immune to all weapons and magic; he is invincible. Perhaps this is true. ~ */
  IF ~~ THEN REPLY #65993 /* ~You sound like you have your doubts.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 8.2 16.0
  SAY #66040 /* ~Yaga-Shura is not so stupid as to share his secrets with me. But I have been here many months, and I have overheard bits and pieces of many conversations. ~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #66041 /* ~I have heard mention of a name from Yaga-Shura's past—Nyalee, an old crone who lives in the marshes of the Forest of Mir. She may know Yaga-Shura's secrets.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #66042 /* ~And I also know Yaga-Shura is obsessed with a golden chest he keeps hidden beneath his bed. Unfortunately, this is the full extent of what I have been able to learn in my captivity.~ */
  IF ~~ THEN REPLY #66043 /* ~Thank you. I now consider your debt paid.~ */ UNSOLVED_JOURNAL #66117 /* ~Defeating Yaga-Shura

I encountered a woman kept slave in Yaga-Shura's quarters who gave me some information. Apparently, the giant is obsessed with a small, golden chest that he keeps hidden within his stony bed. As well, she mentioned a crone by the name of Nyalee who knows something of Yaga-Shura's secrets... and that Nyalee can be found in the Forest of Mir.~ */ GOTO 20
  IF ~~ THEN REPLY #66044 /* ~You are of no further use to me. Go if you wish.~ */ UNSOLVED_JOURNAL #66117 /* ~Defeating Yaga-Shura

I encountered a woman kept slave in Yaga-Shura's quarters who gave me some information. Apparently, the giant is obsessed with a small, golden chest that he keeps hidden within his stony bed. As well, she mentioned a crone by the name of Nyalee who knows something of Yaga-Shura's secrets... and that Nyalee can be found in the Forest of Mir.~ */ GOTO 20
  IF ~~ THEN REPLY #66045 /* ~I still need to ask you some more questions.~ */ UNSOLVED_JOURNAL #66117 /* ~Defeating Yaga-Shura

I encountered a woman kept slave in Yaga-Shura's quarters who gave me some information. Apparently, the giant is obsessed with a small, golden chest that he keeps hidden within his stony bed. As well, she mentioned a crone by the name of Nyalee who knows something of Yaga-Shura's secrets... and that Nyalee can be found in the Forest of Mir.~ */ GOTO 8
END

IF ~~ THEN BEGIN 20 // from: 8.4 19.0 19.1
  SAY #66046 /* ~Then I shall return to the North—the sulfur stench of these lands galls me! But if rumors of my shameful imprisonment reach my ears, I will know whom to hunt down for vengeance.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 8.5
  SAY #66119 /* ~If I had my armor and weapons, you would be dead now, scum! But only a fool engages in battle they cannot win—the wise warrior flees to fight another day!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
