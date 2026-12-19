// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RIFTG03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RIFTG03~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 28 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 0 // from:
  SAY #30096 /* ~Whooo walks in the temple of I? Speak of yourself... you are almost beyond the sight of I.~ [RIFTG02] */
  IF ~~ THEN REPLY #30097 /* ~I could say the same of you. Are you the chief resident of this temple?~ */ DO ~AddexperienceParty(25750)
SetGlobal("Avatar","GLOBAL",0)
~ GOTO 1
  IF ~~ THEN REPLY #30098 /* ~<CHARNAME> walks here, and I have disposed of your little guardian. ~ */ DO ~AddexperienceParty(25750)
SetGlobal("Avatar","GLOBAL",0)
~ GOTO 2
  IF ~~ THEN REPLY #30099 /* ~You form out of the very air. What are you?~ */ DO ~AddexperienceParty(25750)
SetGlobal("Avatar","GLOBAL",0)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30106 /* ~I am I. The temple is I, though it is not safe for even I. The beast does kill my form repeatedly. You have slain it for but a small time. It comes again and again.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #30108 /* ~The guardian? The beast is not of I. The beast kills the form of I repeatedly. You have slain it for but a small time. It comes again and again.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #30109 /* ~The temple is I, and I am the temple. It is to me and of me. The beast is not I. The beast does kill my form repeatedly. You have slain it for but a small time. It comes again and again.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 3.0
  SAY #30110 /* ~The beast is a fell deity, for it has more power than I can muster. My legion of followers feed the creature, and I am weakened and fading. Such power the beast has.~ */
  IF ~~ THEN REPLY #30111 /* ~If this is your temple, then you have no legion. Your followers do not follow you.~ */ GOTO 5
  IF ~~ THEN REPLY #30112 /* ~You are not worshipped here. Those outside feel nothing but loathing.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #30113 /* ~But they must serve; it is the letter of the agreement. They were to guard, and I would provide for their lives. This was to be for all time.~ */
  IF ~~ THEN REPLY #30123 /* ~Until what? They die and are reborn to guard against nothing? No one comes.~ */ GOTO 6
  IF ~~ THEN REPLY #30124 /* ~There must be an end. It has been so long they do not even recall your name.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #30127 /* ~Then it is little wonder I cannot defeat the beast. It is their loathing and pathos, and it has become their object of worship, whether they know it or not. ~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #30130 /* ~The time has passed. I have naught here and will not again. Even the great device has waned in power and is not so epic a danger as once I thought.~ */
  IF ~  !IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Viconia")
~ THEN GOTO 8
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 428
  IF ~  !IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 242
  IF ~  !IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 75
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #30132 /* ~I weep for my children. Their hate sustains this place, though they would intend otherwise. Had they not thought of me at all, I would have perished, and soon after, so would they.~ [RIFTG07] */
  IF ~~ THEN REPLY #30153 /* ~Perhaps I should hasten the process. Their fate is cruel, and this should end!~ */ GOTO 9
  IF ~~ THEN REPLY #30155 /* ~Is that the end you envision? Death to all that follow you?~ */ GOTO 11
  IF ~~ THEN REPLY #30156 /* ~Is there anything I can do you help you?~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #30157 /* ~That would be foolish. I am not mortal. Even if you could destroy my form, as long as there are those that think of me, I will return. No, there must be a permanent end to this.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.2 9.0 11.0
  SAY #30158 /* ~The letter of the bargain was that I protect the great device until the end of time. The creator races were very specific. I will reinterpret the words, for it is surely the end of MY time.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 8.1
  SAY #30159 /* ~Death would be welcome to them. Not the death they have now, wherein the spirit is still bound to earth, but true death, where they would join me in the Keep of the Eternal Sun.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #30160 /* ~The intent of the bargain was that the great device would not be used again. If it is indeed the "end of time," then my last act should be to destroy it. I have not the power to do so.~ */
  IF ~~ THEN REPLY #30161 /* ~What would give you the power?~ */ GOTO 13
  IF ~~ THEN REPLY #30162 /* ~It is needed first. Perhaps we could help each other?~ */ GOTO 14
  IF ~~ THEN REPLY #30163 /* ~Then your people will continue to suffer?~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #30165 /* ~Faith. The belief and conviction of my followers is the lifeblood of power. There must be a way to spur their faith. Open your mind. Perhaps you have knowledge of use.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 12.1 13.0 15.0
  SAY #30167 /* ~Yes! I see in your mind the way to release this place. You seek the great device for another, though you owe them no allegiance and they intend to kill you.~ [RIFTG08] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 12.2
  SAY #30170 /* ~No, I will not have it. I must end this in such a fashion as to satisfy duty. You, open your mind. Perhaps you have knowledge of use.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 16 // from: 14.0
  SAY #30171 /* ~*groan* The cause is simple. You will take the great device, the piece that I possess, and ye shall combine it with the piece the creature already has. ~ [RIFTG09] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 17 // from: 31.0
  SAY #30172 /* ~Tell my people that you carry the piece that I give you that you might deplete it, that you go to restore its components so that it may be disposed of as a whole, not in part. *groan* My people must know I intend to destroy it when you return... but more, they must know I intend to end their service.~ [RIFTG11] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #30173 /* ~*groan* This simple act of bringing together the two parts of the rod will instill a small amount of faith for an instant. If they are in my presence, such an instant will allow me to destroy the artifact.~ [RIFTG12] */
  IF ~~ THEN REPLY #30175 /* ~Have you not the power to do any of this? Why do you need me?~ */ GOTO 19
  IF ~~ THEN REPLY #30178 /* ~You seem weaker as we talk. Perhaps I should just take the device for my own.~ */ GOTO 21
  IF ~~ THEN REPLY #30179 /* ~What do I get out of this?~ */ GOTO 23
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #30180 /* ~The energies of my followers are directed at this place, not at me. Should I try to leave, I would likely lose my form, only to return in the temple some years later. ~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #30186 /* ~You must do this. Their loathing sustains the cycle. They must have a moment of hope, such that I will be powered to free them.~ */
  IF ~~ THEN REPLY #30205 /* ~I will help you. Give me the device.~ */ GOTO 26
  IF ~~ THEN REPLY #30206 /* ~Just give me the device. I promise nothing.~ */ GOTO 24
END

IF ~~ THEN BEGIN 21 // from: 18.1
  SAY #30188 /* ~The item could be tapped perhaps once, but more than that, it will sap the very life from all of you. It is also beneath the earth for a reason. If you expose it to starlight, you would regret it.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0 23.0
  SAY #30194 /* ~No, you must do this for me. It is in your best interest. Use the item once with my blessing to ward you against harm. Return as though at my bidding, and you will free my people. Do this.~ */
  IF ~~ THEN REPLY #30203 /* ~I will help you. Give me the device.~ */ GOTO 26
  IF ~~ THEN REPLY #30204 /* ~Just give me the device. I promise nothing.~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 18.2
  SAY #30198 /* ~The destruction of a beast that is using you. I know not if you know its nature, but you will stand little chance against the thing without the great device. ~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 24 // from: 20.1 22.1
  SAY #30209 /* ~You need not promise anything. This device will profit you only so long as you use it as directed. You could study it for years, but you would be as likely to get yourself killed as not.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #30212 /* ~In time, another creature such as myself will realize the danger. No, you will gain only if you do as you should. Here is the device. Go, and speak with the people.~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
~ THEN DO ~GiveItemCreate("MISC5A",Player1,0,0,0)
~ UNSOLVED_JOURNAL #2025 /* ~Investigate and destroy the cult of the eyeless

I have spoken to the avatar of a god that no longer has the faith of the guardians who live in this dungeon. He asked me to take the relic he has vowed to protect and combine it with the half that the beholder has. I may use the completed item to destroy the beholder... on several conditions. One: It can only be used once. Two: I tell his people I intend to complete the item so that it can be returned here and be destroyed fully. Three: I bring the completed rod back and instill even the briefest moment of faith in his people so the avatar might have the power to destroy the rod and end the service the guardians have been bound to.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN DO ~GiveItemCreate("MISC5A",Player1,0,0,0)
~ UNSOLVED_JOURNAL #2025 /* ~Investigate and destroy the cult of the eyeless

I have spoken to the avatar of a god that no longer has the faith of the guardians who live in this dungeon. He asked me to take the relic he has vowed to protect and combine it with the half that the beholder has. I may use the completed item to destroy the beholder... on several conditions. One: It can only be used once. Two: I tell his people I intend to complete the item so that it can be returned here and be destroyed fully. Three: I bring the completed rod back and instill even the briefest moment of faith in his people so the avatar might have the power to destroy the rod and end the service the guardians have been bound to.~ */ EXTERN ~EDWINJ~ 86
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Jan")
~ THEN DO ~GiveItemCreate("MISC5A",Player1,0,0,0)
~ UNSOLVED_JOURNAL #2025 /* ~Investigate and destroy the cult of the eyeless

I have spoken to the avatar of a god that no longer has the faith of the guardians who live in this dungeon. He asked me to take the relic he has vowed to protect and combine it with the half that the beholder has. I may use the completed item to destroy the beholder... on several conditions. One: It can only be used once. Two: I tell his people I intend to complete the item so that it can be returned here and be destroyed fully. Three: I bring the completed rod back and instill even the briefest moment of faith in his people so the avatar might have the power to destroy the rod and end the service the guardians have been bound to.~ */ EXTERN ~JANJ~ 131
END

IF ~~ THEN BEGIN 26 // from: 20.0 22.0
  SAY #30216 /* ~Take it, and plant the seed of hope within my followers. They may not believe you now, but when you return, they will perhaps have a spark.~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
~ THEN DO ~GiveItemCreate("MISC5A",Player1,0,0,0)
~ UNSOLVED_JOURNAL #2025 /* ~Investigate and destroy the cult of the eyeless

I have spoken to the avatar of a god that no longer has the faith of the guardians who live in this dungeon. He asked me to take the relic he has vowed to protect and combine it with the half that the beholder has. I may use the completed item to destroy the beholder... on several conditions. One: It can only be used once. Two: I tell his people I intend to complete the item so that it can be returned here and be destroyed fully. Three: I bring the completed rod back and instill even the briefest moment of faith in his people so the avatar might have the power to destroy the rod and end the service the guardians have been bound to.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN DO ~GiveItemCreate("MISC5A",Player1,0,0,0)
~ UNSOLVED_JOURNAL #2025 /* ~Investigate and destroy the cult of the eyeless

I have spoken to the avatar of a god that no longer has the faith of the guardians who live in this dungeon. He asked me to take the relic he has vowed to protect and combine it with the half that the beholder has. I may use the completed item to destroy the beholder... on several conditions. One: It can only be used once. Two: I tell his people I intend to complete the item so that it can be returned here and be destroyed fully. Three: I bring the completed rod back and instill even the briefest moment of faith in his people so the avatar might have the power to destroy the rod and end the service the guardians have been bound to.~ */ EXTERN ~EDWINJ~ 86
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Jan")
~ THEN DO ~GiveItemCreate("MISC5A",Player1,0,0,0)
~ UNSOLVED_JOURNAL #2025 /* ~Investigate and destroy the cult of the eyeless

I have spoken to the avatar of a god that no longer has the faith of the guardians who live in this dungeon. He asked me to take the relic he has vowed to protect and combine it with the half that the beholder has. I may use the completed item to destroy the beholder... on several conditions. One: It can only be used once. Two: I tell his people I intend to complete the item so that it can be returned here and be destroyed fully. Three: I bring the completed rod back and instill even the briefest moment of faith in his people so the avatar might have the power to destroy the rod and end the service the guardians have been bound to.~ */ EXTERN ~JANJ~ 131
END

IF WEIGHT #2 /* Triggers after states #: 28 even though they appear after this state */
~  OR(2)
PartyHasItem("MISC5A")
PartyHasItem("MISC5C")
~ THEN BEGIN 27 // from:
  SAY #30238 /* ~Please, take the device that the people might know it is my will. They must be given even a moment of faith.~ [RIFTG13] */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("InTemple","GLOBAL",1)
~ THEN BEGIN 28 // from:
  SAY #30291 /* ~I hear... You who have suffered, who still suffer. The time is at an end. Letter of the law states that we guard until the end of time. Our time has ended. ~ [RIFTG14] */
  IF ~~ THEN EXTERN ~RIFTM01~ 38
END

IF ~~ THEN BEGIN 29 // from:
  SAY #30293 /* ~Nothing. Your task is done. You will all sit by the side of Amaunator in the Keep of the Eternal Sun. The old enemies are gone, and duty is well enough fulfilled.~ */
  IF ~~ THEN EXTERN ~RIFTM01~ 39
END

IF ~~ THEN BEGIN 30 // from:
  SAY #30295 /* ~*groan* This is the end of things. Rest your mind in my heart. Rest...~ [RIFTG15] */
  IF ~~ THEN DO ~AddexperienceParty(47250)
TakePartyItem("MISC5Z")
TakePartyItem("MISC5C")
SetGlobal("RiftGo","GLOBAL",1)
GiveItemCreate("SHLD27",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 16.0
  SAY #34739 /* ~The assembled rod would surely destroy the beast. You must use the item upon the beast and then return it to me. Use it but once or you will perish under its power. ~ [RIFTG10] */
  IF ~~ THEN GOTO 17
END
