// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAM5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAM5~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5032 /* ~But I have seen many traps intricate enough to fool even the most able. I remember one I encountered long ago... it worked as a pressure plate via springs set into wood.~ */
  IF ~~ THEN REPLY #5033 /* ~I cannot bear to have you angry with me. I just do not want to see you hurt. A friend can do no less.~ */ GOTO 2
  IF ~~ THEN REPLY #5034 /* ~You will not, Nalia... I have confidence in you!~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #5035 /* ~Skeleton Cleric~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #5042 /* ~This is not something that I wish to discuss.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #5043 /* ~Forced upon you? What do you mean?~ */
  IF ~~ THEN REPLY #5061 /* ~I don't see how the details pertain to you. Leave me be.~ */ GOTO 3
  IF ~~ THEN REPLY #5063 /* ~Very well. His name was Sarevok. He was obsessed with the power of our father and wished to kill me to prevent me from taking it.~ */ GOTO 4
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #5064 /* ~That is all that is important to the tale.~ */ GOTO 5
  IF ~~ THEN REPLY #5066 /* ~As you wish. My father is the dead god Bhaal. He had premonitions of death before the Time of Troubles and arranged to have children. Sarevok and myself were the only two that I know of.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #5067 /* ~I have no further details that I wish to depart.~ */
  IF ~~ THEN REPLY #5068 /* ~Bhaal? The god of murder?~ */ GOTO 17
  IF ~~ THEN REPLY #5069 /* ~Yes.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #5065 /* ~I have seen many strange things here in this land. I have very little incredulity left in my mind.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2 6.0
  SAY #5072 /* ~I have no further details that I wish to depart.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.3
  SAY #5073 /* ~As you wish. My father is the dead god Bhaal. He had premonitions of death before the Time of Troubles and arranged to have children. Sarevok and myself were the only two that I know of.~ */
  IF ~~ THEN REPLY #5075 /* ~Why the sudden interest in Bhaal?~ */ GOTO 5
  IF ~~ THEN REPLY #5077 /* ~Yes, there could be others. No one but Bhaal knows how many. ~ */ GOTO 8
  IF ~~ THEN REPLY #5081 /* ~This was very interesting. I shall have to think on it. Thank you.~ */ GOTO 10
  IF ~~ THEN REPLY #5082 /* ~Tell me, where did you spend your childhood?~ [YOSHIM59] */ DO ~Enemy()
~ GOTO 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #5084 /* ~In Candlekeep, a citadel to the north of Amn. ~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #5085 /* ~I don't feel like exchanging pleasantries today, Yoshimo. ~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.3
  SAY #5086 /* ~What was it like growing up there with your stepfather... Gorion, was it?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.2
  SAY #5087 /* ~Yes, Gorion. It was a pleasant existence. I garnered much knowledge from the monks and scholars of the vast library housed within the citadel. Gorion was a good man who took me in when I was orphaned.~ */
  IF ~~ THEN REPLY #5088 /* ~It is none of your affair.~ */ GOTO 11
  IF ~~ THEN REPLY #5089 /* ~I am sorry if I have been too personal. I was only curious about you and your story.~ */ GOTO 12
  IF ~~ THEN REPLY #5090 /* ~Gorion was a mage, was he not? A very powerful mage?~ */ GOTO 13
  IF ~~ THEN REPLY #5091 /* ~Yes, he was. His magic kept Sarevok from killing me outside of Candlekeep. He sacrificed himself that I might live.~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #5092 /* ~What does it matter? He is dead now.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #5093 /* ~It is none of your affair.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #5094 /* ~That was very noble of him. Why was he your stepfather? What happened to your mother?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.3
  SAY #5095 /* ~I know not. She was slain or died when I was a wee child. I never knew her.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 15 // from:
  SAY #6936 /* ~Fair Edwina, I am truly bereft by your nonacceptance. It is tragic when a knight has no fair maiden to moon over. Heh he he...~ */
  IF ~~ THEN JOURNAL #6934 /* ~Getting inside the asylum

I got inside the guild house through the hiring of one of the courtesans... and at their hue and cry, the entire guild has been roused. Time to fight.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #9012 /* ~I... I never saw much of the cities from the circus. Are they all so crowded like this?~ [AERIE17] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 3.0
  SAY #14385 /* ~Ye may seem like fair company, but I'm quite busy.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
