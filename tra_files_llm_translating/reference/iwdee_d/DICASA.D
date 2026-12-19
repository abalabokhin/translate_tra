// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DICASA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DICASA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #24946 /* ~So... You dared to follow me here. I think you will find that to be a fatal mistake.~ [ICAS001] */
  IF ~~ THEN REPLY #24947 /* ~Fatal only to you, Icasaracht.~ */ GOTO 1
  IF ~~ THEN REPLY #24948 /* ~I have no intention of fighting you. Let me leave this place, and there'll be no need for any bloodshed.~ */ GOTO 30
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #24949 /* ~Spoken like a true hero. Shall we put those words to the test?~ [ICAS002] */
  IF ~~ THEN REPLY #24950 /* ~Wait, I'm curious. Returning here made it easy to find you. Why did you do it?~ */ GOTO 2
  IF ~~ THEN REPLY #24951 /* ~Before we do, there is something I would know. Why do you hate the Ten Towns so much?~ */ GOTO 11
  IF ~~ THEN REPLY #24952 /* ~Yes. Let's end this senseless banter. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 30.0
  SAY #24953 /* ~I feared as much, but I had little choice. It was a calculated risk.~ [ICAS003] */
  IF ~~ THEN REPLY #24954 /* ~To what end?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #24955 /* ~To cheat death itself! To be born anew as you see me now! Only by returning here could I do this.~ [ICAS004] */
  IF ~~ THEN REPLY #24956 /* ~Why did you need to return here?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #24957 /* ~When I built this lair, I included two special wards. One would serve as a beacon that would allow my spirit to find its way here upon my death, and the other would preserve a body almost indefinitely.~ [ICAS005] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #24958 /* ~I then reared two offspring, devoid of their spirits, and placed their bodies in the preservation wards.~ [ICAS006] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #24959 /* ~The plan was simple. If I were to die, my spirit would return here and find a new body in which to live again.~ [ICAS007] */
  IF ~~ THEN REPLY #24960 /* ~How did you rear young with no spirits?~ */ GOTO 7
  IF ~~ THEN REPLY #24961 /* ~Let me ask you something else. Why do you hate the Ten Towns so much?~ */ GOTO 11
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24962 /* ~I've heard enough of your evil. Prepare to die.~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24963 /* ~A brilliant plan, but it will not save you. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #24964 /* ~While their flesh was yet unformed, I warded the eggs so that no spirit could find a home within them.~ [ICAS008] */
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24965 /* ~That was a terrible thing to do to your own offspring, Icasaracht.~ */ GOTO 8
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24966 /* ~Ingenious... though I daresay some would find what you did questionable.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #24967 /* ~Would you rather I had bore them normally and then stripped their spirits from them? No, by doing what I did they were nothing more than empty shells, ready for use.~ [ICAS009] */
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24968 /* ~I understand what you did and why you did it, but that does not make it right.~ */ GOTO 9
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24969 /* ~You found an interesting solution to the problem of mortality, but it still feels wrong somehow.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1
  SAY #24970 /* ~Unfortunately, their father felt as you do and objected to my plan. Had he agreed to it, he could have shared immortality with me...~ [ICAS010] */
  IF ~~ THEN REPLY #24971 /* ~I take it that's his skeleton in the Field of Bones?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #24972 /* ~Yes... He attacked me and had to be slain. I regret... but it had to be...~ [ICAS011] */
  IF ~~ THEN REPLY #24961 /* ~Let me ask you something else. Why do you hate the Ten Towns so much?~ */ GOTO 11
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24962 /* ~I've heard enough of your evil. Prepare to die.~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24963 /* ~A brilliant plan, but it will not save you. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.1 6.1 10.0 30.1
  SAY #24976 /* ~Ages ago, dragonkind roamed Faerûn freely. Then the *civilized* races came to power and began to encroach upon our lands.~ [ICAS012] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #24977 /* ~Bloody wars were fought in which your kind launched entire armies upon us. Against such numbers, even we soon fell.~ [ICAS013] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #24978 /* ~Now we are solitary creatures who hide in caves in far away lands. We fear sleep, for it is often the sleep of death if we are discovered!~ [ICAS014] */
  IF ~~ THEN REPLY #24979 /* ~What does this have to do with the Ten Towns?~ */ GOTO 14
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24980 /* ~I've heard enough of this. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24981 /* ~I couldn't care less about any of this. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #24982 /* ~I was slain fighting for my homeland against an invading army. Aihonen, a man of the Ten Towns, wielded the blade that broke my heart...~ [ICAS015] */
  IF ~~ THEN REPLY #24983 /* ~An invading army? History paints a different picture, Icasaracht.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #24984 /* ~Yes, and history is written by the victors as they say. It is also said that history repeats itself...~ [ICAS016] */
  IF ~~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #24986 /* ~Look at the plight of the barbarians. Even now they are being driven from their lands by the Ten Towns.~ [ICAS017] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #24987 /* ~Soon they will be left with two choices: extinction or absorption. They are a proud people and will not bend. They will choose extinction.~ [ICAS018] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #24988 /* ~An entire culture will vanish, lost forever, all in the name of civilization... Just as my culture has been lost...~ [ICAS019] */
  IF ~~ THEN REPLY #24989 /* ~I find it hard to believe that you were doing this out of altruism.~ */ GOTO 20
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24980 /* ~I've heard enough of this. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24981 /* ~I couldn't care less about any of this. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #24992 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.0
  SAY #24993 /* ~When I awakened from my sleep, I looked upon the world anew. And I was shocked to see how little had changed.~ [ICAS021] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #24994 /* ~My lands were still in the hands of the Ten Towns. The plight of the barbarians had not changed at all.~ [ICAS022] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #24995 /* ~I saw a kindred spirit in Wylfdene, so I joined with him to end this tragedy once and for all.~ [ICAS023] */
  IF ~~ THEN REPLY #24996 /* ~Tell me something else. You were slain almost a century ago. Why did it take so long for you to awaken?~ */ GOTO 23
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24980 /* ~I've heard enough of this. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #24981 /* ~I couldn't care less about any of this. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #24999 /* ~The sword of Aihonen had a special enchantment, almost an intelligence of its own. When the fatal blow was struck, it somehow knew that I would be born anew.~ [ICAS024] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #25000 /* ~The blade broke, sacrificing itself, that I might be trapped. My spirit lay within my shattered heart at the bottom of Lac Dinneshere.~ [ICAS025] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #25001 /* ~I can only guess that the blade was removed, allowing my spirit to go free...~ [ICAS026] */
  IF ~  PartyHasItem("jhoswd2")
~ THEN REPLY #25002 /* ~I now hold the sword of Aihonen. It has been forged anew.~ */ GOTO 26
  IF ~  PartyHasItem("jhoswd3")
~ THEN REPLY #25003 /* ~I now hold the sword of Aihonen. It has been forged anew and now sings with a life of its own.~ */ GOTO 26
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #25005 /* ~Icasaracht, I'd rather we came to some sort of agreement than fight. Can we do this?~ */ GOTO 27
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #25006 /* ~The time for talk is over, Icasaracht. You must die unless you agree to leave the Ten Towns in peace. Can you do that?~ */ GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 25.0 25.1
  SAY #25004 /* ~Yes... I sensed the blade when you first entered here and was concerned. However, I now see that the original enchantment was not restored. It is of no consequence.~ [ICAS027] */
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #25005 /* ~Icasaracht, I'd rather we came to some sort of agreement than fight. Can we do this?~ */ GOTO 27
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #25006 /* ~The time for talk is over, Icasaracht. You must die unless you agree to leave the Ten Towns in peace. Can you do that?~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 25.2 25.3 26.0 26.1
  SAY #25007 /* ~Never! My heart was shattered long ago and all mercy bled from the wound.~ [ICAS028] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #25008 /* ~I lost my love, my life, and my kingdom. I shall reclaim it all, or I will pass into oblivion like most of my kind.~ [ICAS029] */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #25009 /* ~Draw your blade. Let us end this now...~ [ICAS030] */
  IF ~~ THEN REPLY #2643 /* ~So be it.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 0.1
  SAY #25011 /* ~I think not. I believe you will find the door has sealed behind you... Shall we put an end to this?~ [ICAS031] */
  IF ~~ THEN REPLY #24950 /* ~Wait, I'm curious. Returning here made it easy to find you. Why did you do it?~ */ GOTO 2
  IF ~~ THEN REPLY #24951 /* ~Before we do, there is something I would know. Why do you hate the Ten Towns so much?~ */ GOTO 11
  IF ~~ THEN REPLY #24952 /* ~Yes. Let's end this senseless banter. Prepare to die!~ */ DO ~StartCutScene("ilDrgAtk")
~ EXIT
END
