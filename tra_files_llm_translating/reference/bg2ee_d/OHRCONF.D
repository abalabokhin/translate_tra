// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRCONF.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRCONF~

IF ~~ THEN BEGIN 0 // from:
  SAY #80200 /* ~Pitiful at best! You must seek out weakness in another and wipe it out—though I doubt you possess the conviction.~ [OH80200] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #80201 /* ~What is your name? What sin have you to tell me today?~ [OH80201] */
  IF ~~ THEN REPLY #80202 /* ~Go ahead, Rasaad. Tell him a sin.~ */ EXTERN ~RASAADJ~ 626
  IF ~~ THEN REPLY #80203 /* ~This sin, does it have to be his?~ */ GOTO 4
  IF ~~ THEN REPLY #80204 /* ~My sin is murder. Specifically, yours.~ */ EXTERN ~RASAADJ~ 622
END

IF ~~ THEN BEGIN 2 // from:
  SAY #80206 /* ~Die twice!~ [OH80206] */
  IF ~~ THEN DO ~ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
Unlock("DOOR03")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 6.1 6.2 7.1 7.2 7.4 9.2 13.0
  SAY #80207 /* ~Unbelievers! There are unbelievers in the temple! Slay them, now!~ [OH80207] */
  IF ~~ THEN DO ~ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
Unlock("DOOR03")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #80208 /* ~The goddess smiles twice on those who expose her enemies.~ [OH80208] */
  IF ~~ THEN EXTERN ~RASAADJ~ 623
END

IF ~~ THEN BEGIN 5 // from:
  SAY #80210 /* ~Only those who have betrayed the Trust.~ [OH80210] */
  IF ~~ THEN REPLY #80211 /* ~Go ahead, Rasaad. ~ */ EXTERN ~RASAADJ~ 624
  IF ~~ THEN REPLY #80212 /* ~They've got it coming, Rasaad. Let 'em have it.~ */ EXTERN ~RASAADJ~ 624
  IF ~~ THEN REPLY #80213 /* ~This talking is a waste of time, and this confessor a waste of life. I'll end both now.~ */ EXTERN ~RASAADJ~ 622
END

IF ~~ THEN BEGIN 6 // from:
  SAY #80223 /* ~He sounded pretty certain to me.~ [OH80223] */
  IF ~~ THEN REPLY #80224 /* ~You need to understand: He believes Collus Darathon is actually Alorgoth.~ */ GOTO 7
  IF ~~ THEN REPLY #80225 /* ~Nonsense! He's sick, delirious, touched in the head. Why else would he want to join your cul— I mean, he says things he doesn't mean.~ */ GOTO 3
  IF ~~ THEN REPLY #80226 /* ~Unfortunately, he is.~ */ GOTO 3
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #80227 /* ~Nonsense. I spent more than thirty years in service to Shar. I know both Alorgoth and Collus. What you suggest is unthinkable.~ [OH80227] */
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #80228 /* ~It is, nevertheless, what he believes. When he meets Collus, he will realize the truth, and then he will prove a most valuable asset to your budding religion.~ */ GOTO 9
  IF ~  CheckStatLT(Player1,18,CHR)
~ THEN REPLY #80228 /* ~It is, nevertheless, what he believes. When he meets Collus, he will realize the truth, and then he will prove a most valuable asset to your budding religion.~ */ GOTO 3
  IF ~~ THEN REPLY #80229 /* ~Technically, it's not. Rasaad here thinks it, so, yeah. But let's not get hung up on semantics.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #80230 /* ~I agree. But the monk is utterly intractable on the matter, and I'm afraid I'm committed to support him. So you and all who would stand in our way will have to die.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #80230 /* ~I agree. But the monk is utterly intractable on the matter, and I'm afraid I'm committed to support him. So you and all who would stand in our way will have to die.~ */ GOTO 3
END

IF ~~ THEN BEGIN 8 // from: 7.3
  SAY #80231 /* ~I'll take you with me!~ [OH80231] */
  IF ~~ THEN DO ~ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
Unlock("DOOR03")
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #80232 /* ~Is this true, Bashir?~ [OH80232] */
  IF ~~ THEN REPLY #80233 /* ~Tell him, Rasaad. Tell him the truth.~ */ EXTERN ~RASAADJ~ 627
  IF ~~ THEN REPLY #80234 /* ~Of course it is. Tell him, Rasaad.~ */ EXTERN ~RASAADJ~ 627
  IF ~~ THEN REPLY #80235 /* ~Of course it's not true, you idiot.~ */ GOTO 3
END

IF ~~ THEN BEGIN 10 // from:
  SAY #80237 /* ~And when you realize the truth, that he and Collus are not the same man? Will you then be a loyal servant of the Trust?~ [OH80237] */
  IF ~~ THEN EXTERN ~RASAADJ~ 628
END

IF ~~ THEN BEGIN 11 // from:
  SAY #80242 /* ~I would not turn away any who would take the Twofold Truth into their heart. But before you pass the test, Rasaad, you must perform an act of penance.~ [OH80242] */
  IF ~~ THEN EXTERN ~RASAADJ~ 629
END

IF ~~ THEN BEGIN 12 // from:
  SAY #80244 /* ~Those who would serve the Trust must be ever prepared to face those who would deny the Twofold Truth. It is no place for the weak. Go forth from this room, seek out weakness in another, and eradicate it in the goddess's name.~ [OH80244] */
  IF ~~ THEN EXTERN ~RASAADJ~ 630
END

IF ~~ THEN BEGIN 13 // from:
  SAY #80246 /* ~I'm sorry. I cannot risk the safety of the Trust.~ [OH80246] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 14 // from:
  SAY #80248 /* ~Pitiful at best! You must seek out a new secret and bring it into the light—though I doubt you possess the conviction.~ [OH80248] */
  IF ~~ THEN DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",2)
~ EXIT
END

IF ~  Global("OHR_PENANCE_TRIAL","OH4101",3)
~ THEN BEGIN 15 // from:
  SAY #80249 /* ~What is your name? What sin have you to tell me today?~ [OH80249] */
  IF ~~ THEN REPLY #80250 /* ~I have sinned against the Twofold.~ */ GOTO 21
  IF ~~ THEN REPLY #80251 /* ~I am <CHARNAME>. Now this sin you speak of—must it be mine?~ */ GOTO 18
  IF ~  CheckStatGT(Player1,11,DEX)
~ THEN REPLY #80252 /* ~My sin is murder. Specifically, yours.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,12,DEX)
~ THEN REPLY #80252 /* ~My sin is murder. Specifically, yours.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.2 23.2 25.2 28.2 30.2 31.2 36.2
  SAY #80253 /* ~Die twice!~ [OH80253] */
  IF ~~ THEN DO ~ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
AddJournalEntry(85084,INFO)
Enemy()
Unlock("DOOR03")
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.3 23.3 24.0 25.3 28.3 30.3 31.3 36.3
  SAY #80254 /* ~Unbelievers! There are unbelievers in the temple! Slay them, now!~ [OH80254] */
  IF ~~ THEN DO ~ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
AddJournalEntry(85084,INFO)
Enemy()
Unlock("DOOR03")
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 15.1
  SAY #80255 /* ~The goddess smiles twice on those who expose her enemies.~ [OH80255] */
  IF ~~ THEN REPLY #80256 /* ~I'm delighted to hear it.~ */ GOTO 19
  IF ~~ THEN REPLY #80257 /* ~Both within and without the temple?~ */ GOTO 20
  IF ~~ THEN REPLY #80258 /* ~Excellent.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.2 20.0
  SAY #80259 /* ~You know of someone who has sinned against her?~ [OH80259] */
  IF ~  Global("OHR_OH4100_BRIBE","GLOBAL",1)
~ THEN REPLY #80260 /* ~I do. The man you've got guarding the bridge to the temple is untrustworthy—he let me pass for a small bribe.~ */ GOTO 25
  IF ~  Global("OHR_BSSM_TALK","GLOBAL",1)
~ THEN REPLY #80261 /* ~Yes. There are several monks tied to stakes outside the temple. They were ordered to speak to no one—but they spoke to me.~ */ GOTO 25
  IF ~  Global("OHR_LEMZENN_EXPOSED","GLOBAL",1)
~ THEN REPLY #80262 /* ~There is a man lurking in the brush east of the temple. He is a worshipper of Shar. His presence bodes ill for the Twofold.~ */ GOTO 32
  IF ~~ THEN REPLY #80263 /* ~The woman in the room outside promised to make my life easier if I gave her 20 gold pieces.~ */ GOTO 25
  IF ~~ THEN REPLY #80264 /* ~Collus Darathon.~ */ GOTO 35
  IF ~  Global("OHR_ANIMAL_FIGHT","GLOBAL",1)
~ THEN REPLY #80265 /* ~There is a monk I saw outside by the name of Coren. She harasses other members of the Trust, trying to drive a wedge between them and the goddess.~ */ GOTO 25
  IF ~  Global("OHR_ANIMAL_FIGHT","GLOBAL",1)
~ THEN REPLY #80266 /* ~A former monk of the Sun Soul order, Lara by name, has not truly renounced Selûne.~ */ GOTO 25
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #80267 /* ~Indeed.~ [OH80267] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 21 // from: 15.0
  SAY #80268 /* ~Go on.~ [OH80268] */
  IF ~~ THEN REPLY #80269 /* ~I did not come here to join the Trust.~ */ GOTO 22
  IF ~~ THEN REPLY #80270 /* ~I believe the Trust embraces heresy and must be destroyed.~ */ GOTO 24
  IF ~~ THEN REPLY #80271 /* ~I thought the Trust had a place for me. I see now that I was wrong. The path of the Twofold Truth is one I've no desire to walk, not any longer.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #80272 /* ~Then why did you come to this place?~ [OH80272] */
  IF ~~ THEN REPLY #80273 /* ~For a friend, but he's no longer with me.~ */ GOTO 23
  IF ~~ THEN REPLY #80274 /* ~I came for the drinks, but I stayed for the atmosphere.~ */ GOTO 28
  IF ~~ THEN REPLY #80275 /* ~To slay Collus Darathon.~ */ GOTO 35
  IF ~~ THEN REPLY #80276 /* ~I really don't recall.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 21.2 22.0 22.3 31.1 31.4
  SAY #80277 /* ~Then leave. Leave now before I summon the guards.~ [OH80277] */
  IF ~~ THEN REPLY #80278 /* ~Very well.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",5)
~ EXIT
  IF ~~ THEN REPLY #80279 /* ~Well, I never. I'll be telling the Twofold tourism director about your impertinence, see if I don't!~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",5)
~ EXIT
  IF ~  CheckStatGT(Player1,11,DEX)
~ THEN REPLY #80280 /* ~Summon them, confessor. They'll be far too late to save you.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,12,DEX)
~ THEN REPLY #80280 /* ~Summon them, confessor. They'll be far too late to save you.~ */ GOTO 17
END

IF ~~ THEN BEGIN 24 // from: 21.1
  SAY #80281 /* ~You what?~ [OH80281] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 25 // from: 19.0 19.1 19.3 19.5 19.6
  SAY #80282 /* ~You have done well to tell me this, <CHARNAME>. And now I must prescribe you an act of penance. Go forth, uncover a secret, and bring it into the light. Will you do this?~ [OH80282] */
  IF ~~ THEN REPLY #80283 /* ~I will.~ */ GOTO 26
  IF ~~ THEN REPLY #80284 /* ~I'll try.~ */ GOTO 27
  IF ~  CheckStatGT(Player1,11,DEX)
~ THEN REPLY #80285 /* ~Absolutely. But first, I believe I'll uncover your intestines and bring them into the light.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,12,DEX)
~ THEN REPLY #80285 /* ~Absolutely. But first, I believe I'll uncover your intestines and bring them into the light.~ */ GOTO 17
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #80286 /* ~Very good. You may leave now.~ [OH80286] */
  IF ~~ THEN DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",4)
AddJournalEntry(85082,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #80287 /* ~Do not try: Succeed. The Twofold Trust has no use for the weak.~ [OH80287] */
  IF ~~ THEN DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",4)
AddJournalEntry(85082,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 22.1
  SAY #80288 /* ~This is neither the time nor the place for jests, <CHARNAME>.~ [OH80288] */
  IF ~~ THEN REPLY #80289 /* ~Forgive me, Confessor. I have sinned against the Twofold. I came here to slay Collus Darathon.~ */ GOTO 35
  IF ~~ THEN REPLY #80290 /* ~You are right, Confessor. I'll come back later, then.~ */ GOTO 29
  IF ~  CheckStatGT(Player1,11,DEX)
~ THEN REPLY #80291 /* ~Then it's time you died, monk.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,12,DEX)
~ THEN REPLY #80291 /* ~Then it's time you died, monk.~ */ GOTO 17
END

IF ~~ THEN BEGIN 29 // from: 28.1
  SAY #80292 /* ~You'll stay where you are and tell me what I wish to know.~ [OH80292] */
  IF ~~ THEN REPLY #80293 /* ~If you insist.~ */ GOTO 31
  IF ~~ THEN REPLY #80294 /* ~I don't think so.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.1
  SAY #80295 /* ~Then you have failed the test! Begone from this place!~ [OH80295] */
  IF ~~ THEN REPLY #80296 /* ~As you wish, Confessor.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",5)
~ EXIT
  IF ~~ THEN REPLY #80297 /* ~Didn't you just insist I had to stay where I was and tell you— You know what, never mind. Perhaps we'll meet again. Until then, farewell.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",5)
~ EXIT
  IF ~  CheckStatGT(Player1,11,DEX)
~ THEN REPLY #80298 /* ~All right. I'll leave as soon as I've finished killing you.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,12,DEX)
~ THEN REPLY #80298 /* ~All right. I'll leave as soon as I've finished killing you.~ */ GOTO 17
END

IF ~~ THEN BEGIN 31 // from: 29.0
  SAY #80299 /* ~Why are you here?~ [OH80299] */
  IF ~~ THEN REPLY #80300 /* ~To slay Collus Darathon.~ */ GOTO 35
  IF ~~ THEN REPLY #80301 /* ~I really don't recall.~ */ GOTO 23
  IF ~  CheckStatGT(Player1,11,DEX)
~ THEN REPLY #80302 /* ~I'm here to kill my would-be confessor.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,12,DEX)
~ THEN REPLY #80302 /* ~I'm here to kill my would-be confessor.~ */ GOTO 17
  IF ~~ THEN REPLY #80303 /* ~I have no reason to be here. Not anymore.~ */ GOTO 23
END

IF ~~ THEN BEGIN 32 // from: 19.2
  SAY #80304 /* ~What? Why didn't you alert someone sooner?~ [OH80304] */
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #80305 /* ~I was so excited by the prospect of becoming one of the Trust... I guess it just slipped my mind.~ */ GOTO 33
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #80305 /* ~I was so excited by the prospect of becoming one of the Trust... I guess it just slipped my mind.~ */ GOTO 34
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #80306 /* ~I thought the information might have value, and I was right—it has helped me pass this test, has it not?~ */ GOTO 33
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #80306 /* ~I thought the information might have value, and I was right—it has helped me pass this test, has it not?~ */ GOTO 34
  IF ~~ THEN REPLY #80307 /* ~The question you ought to ask is why have I deigned to inform you now?~ */ GOTO 34
END

IF ~~ THEN BEGIN 33 // from: 32.0 32.2
  SAY #80308 /* ~It has. As an act of penance, go forth, find a secret, and expose it to the light. ~ [OH80308] */
  IF ~~ THEN DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",4)
AddJournalEntry(85082,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 32.1 32.3 32.4
  SAY #80310 /* ~Guards! Guards! Get in here and kill this fool!~ [OH80310] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
AddJournalEntry(85084,INFO)
Unlock("DOOR03")
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 19.4 22.2 28.0 31.0
  SAY #80311 /* ~Is this a joke, <PRO_SIRMAAM>? If so, I find nothing amusing in it.~ [OH80311] */
  IF ~~ THEN REPLY #80312 /* ~I wish I were joking. The man you know as Collus Darathon is actually Alorgoth.~ */ GOTO 37
  IF ~~ THEN REPLY #80313 /* ~A joke, yes. That's what it is. A joke.~ */ GOTO 36
  IF ~~ THEN REPLY #80314 /* ~Nor should you. Collus Darathon is Alorgoth. You have been deceived.~ */ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 35.1 37.1
  SAY #80315 /* ~You have failed the test, <CHARNAME>! Begone from this place and never return.~ [OH80315] */
  IF ~~ THEN REPLY #80316 /* ~As you wish, Confessor.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",5)
~ EXIT
  IF ~~ THEN REPLY #80317 /* ~Gladly.~ */ DO ~SetGlobal("OHR_PENANCE_TRIAL","OH4101",5)
~ EXIT
  IF ~  CheckStatGT(Player1,11,DEX)
~ THEN REPLY #80318 /* ~We'll both leave this place, Confessor. But only one of us will leave it in little, bloody pieces.~ */ GOTO 16
  IF ~  CheckStatLT(Player1,12,DEX)
~ THEN REPLY #80318 /* ~We'll both leave this place, Confessor. But only one of us will leave it in little, bloody pieces.~ */ GOTO 17
END

IF ~~ THEN BEGIN 37 // from: 35.0 35.2
  SAY #80319 /* ~What nonsense is this? I spent more than thirty years in service to Shar. I know both Alorgoth and Collus. What you suggest is unthinkable.~ [OH80319] */
  IF ~~ THEN REPLY #80320 /* ~It is, nevertheless, the truth.~ */ GOTO 38
  IF ~~ THEN REPLY #80321 /* ~You know what? You're right. I don't know what I was thinking. So I'll just be going now?~ */ GOTO 36
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #80318 /* ~We'll both leave this place, Confessor. But only one of us will leave it in little, bloody pieces.~ */ GOTO 38
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #80318 /* ~We'll both leave this place, Confessor. But only one of us will leave it in little, bloody pieces.~ */ GOTO 39
END

IF ~~ THEN BEGIN 38 // from: 37.0 37.2
  SAY #80323 /* ~Guards! Someone has infiltrated the temple! Kill them!~ [OH80323] */
  IF ~~ THEN DO ~ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
AddJournalEntry(85084,INFO)
Enemy()
Unlock("DOOR03")
~ EXIT
END

IF ~~ THEN BEGIN 39 // from: 37.3
  SAY #80324 /* ~I'll take you with me!~ [OH80324] */
  IF ~~ THEN DO ~ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
AddJournalEntry(85084,INFO)
Enemy()
Unlock("DOOR03")
~ EXIT
END

IF ~  Global("OHR_PENANCE_TRIAL","OH4101",8)
~ THEN BEGIN 40 // from:
  SAY #80315 /* ~You have failed the test, <CHARNAME>! Begone from this place and never return.~ [OH80315] */
  IF ~~ THEN EXIT
END
