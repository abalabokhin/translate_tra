// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHHELM.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHHELM~

IF ~  Global("OHR_HAMMER_SPEECH","OH4000",1)
Global("OHR_HAMMER_BACKSTAGE","OH4000",0)
IfValidForPartyDialogue("RASAAD")
~ THEN BEGIN 0 // from:
  SAY #78068 /* ~Welcome, all you who seek the truth where darkness meets the light. It is good to see so many of you here this evening.~ [OH78068] */
  IF ~~ THEN DO ~EndCutSceneMode()
SetGlobal("OHR_HAMMER_SPEECH","OH4000",2)
EraseJournalEntry(85016)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #78069 /* ~I am Brother Hammerhelm.~ [OH78069] */
  IF ~~ THEN DO ~AddJournalEntry(85023,QUEST)
~ EXTERN ~RASAADJ~ 354
END

IF ~~ THEN BEGIN 2 // from: 10.2
  SAY #78098 /* ~Obviously, you have heard and are curious about our supposed "heresy." There are those who have a vested interest in ensuring our true goddess remain forever split in twain.~ [OH78098] */
  IF ~~ THEN REPLY #78099 /* ~Amen, Brother Hammerhelm!~ */ GOTO 52
  IF ~~ THEN REPLY #78100 /* ~A vested interest in the truth, you mean!~ */ GOTO 10
  IF ~~ THEN REPLY #78101 /* ~But why? What possible advantage could there be to splitting a goddess's power?~ */ GOTO 16
  IF ~~ THEN REPLY #78102 /* ~As you have a vested interest in promoting your heresy.~ */ GOTO 17
END

IF ~~ THEN BEGIN 3 // from:
  SAY #78103 /* ~Obviously, you have heard and are curious about our supposed "heresy." There are those who have a vested interest in ensuring our true goddess remain forever split in twain.~ [OH78103] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #78104 /* ~Selûne and Shar followers are not evil—merely misguided. Their masters have worked diligently to ensure their eyes remain forever closed to the truth.~ [OH78104] */
  IF ~~ THEN EXTERN ~RASAADJ~ 364
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 234
END

IF ~~ THEN BEGIN 5 // from:
  SAY #78106 /* ~What—? Who is—? Rasaad? Is that you?~ [OH78106] */
  IF ~~ THEN EXTERN ~RASAADJ~ 365
END

IF ~~ THEN BEGIN 6 // from:
  SAY #78108 /* ~I knew the stories of your turning against the Sun Soul couldn't be true.~ [OH78108] */
  IF ~~ THEN EXTERN ~RASAADJ~ 366
END

IF ~~ THEN BEGIN 7 // from:
  SAY #78110 /* ~If you will not turn against your false goddess, Rasaad, then you will die for her. Get them!~ [OH78110] */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78111 /* ~Wait! Before you attack, think! How many of you were raised in Selûne's light? In the protective shadow of Shar?~ */ EXTERN ~OHRMEMB1~ 0
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78111 /* ~Wait! Before you attack, think! How many of you were raised in Selûne's light? In the protective shadow of Shar?~ */ GOTO 9
  IF ~~ THEN REPLY #78112 /* ~Nice going, Rasaad. Maybe next time make your speech somewhere a little less filled to the brim with slavering madmen.~ */ GOTO 8
  IF ~~ THEN REPLY #78113 /* ~You will die first, Hammerhelm, and the poisonous lies you spread shall die with you.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2 7.3
  SAY #78114 /* ~Kill them! Kill them all! In the Twofold Goddess's name!~ [OH78114] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~AddJournalEntry(85021,INFO)
~ EXTERN ~VICONIJ~ 235
END

IF ~~ THEN BEGIN 9 // from: 7.1 10.3 15.0 42.1
  SAY #78115 /* ~I was raised with the Sun Soul's lies! I will endure their deceit no longer!~ [OH78115] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 2.1
  SAY #78116 /* ~Who is that? Who denies the truth of the Twofold Goddess?~ [OH78116] */
  IF ~~ THEN REPLY #78117 /* ~I am <CHARNAME>, and I'll hear no more of your lies.~ */ GOTO 11
  IF ~~ THEN REPLY #78118 /* ~I deny the lies of Collus Darathon!~ */ EXTERN ~RASAADJ~ 367
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #78119 /* ~Yeah, who denies that? Me? No, no, I think you're mistaken...~ */ GOTO 2
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #78119 /* ~Yeah, who denies that? Me? No, no, I think you're mistaken...~ */ GOTO 9
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #78120 /* ~You speak to me of lies? For twenty years, all I knew were the lies of the Sun Soul order—and then a man named Collus Darathon came into my life.~ [OH78120] */
  IF ~~ THEN REPLY #78121 /* ~Darathon is a liar, and you are a traitor, Hammerhelm!~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #78122 /* ~More lies! I'll hear no more! Seize them!~ [OH78122] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 66.1
  SAY #78124 /* ~Alorgoth? You accuse me of following the leader of the Dark Moon? I'll have your head for this insult!~ [OH78124] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #78131 /* ~You've been lied to, my friends, and this one keeps on lying to you. They must pay for their deceit!~ [OH78131] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #78132 /* ~They'd be glad, for you finally realized the truth.~ [OH78132] */
  IF ~~ THEN GOTO 9
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 237
END

IF ~~ THEN BEGIN 16 // from: 2.2
  SAY #78133 /* ~The goddess has power, it is true—but there is also power in her followers. It's those who claim to speak for Selûne and Shar who have lied to you. They've kept you apart, kept you servile, the better to pursue their own twisted agendas.~ [OH78133] */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 17 // from: 2.3
  SAY #78134 /* ~My interest is in revealing the truth—nothing more and nothing less.~ [OH78134] */
  IF ~~ THEN REPLY #78135 /* ~Do you even know what the truth looks like anymore, Hammerhelm?~ */ GOTO 42
  IF ~~ THEN REPLY #78136 /* ~Spoken like a man looking to line his pockets.~ */ GOTO 51
  IF ~~ THEN REPLY #78137 /* ~The same hollow promises of all false prophets.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.2
  SAY #78138 /* ~Collus Darathon is no false prophet. He has uncovered the truth of the Twofold Goddess and risked his life to bring it to you.~ [OH78138] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78139 /* ~Collus Darathon is here?~ */ EXTERN ~VICONIJ~ 238
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78139 /* ~Collus Darathon is here?~ */ GOTO 29
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78140 /* ~You've convinced me. Where do I sign up to join your—what do you call this, anyway?~ */ EXTERN ~VICONIJ~ 239
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78140 /* ~You've convinced me. Where do I sign up to join your—what do you call this, anyway?~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.3
  SAY #78141 /* ~You would join the Twofold Trust?~ [OH78141] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #78142 /* ~Trust—good one. Yes. I want to join that.~ */ GOTO 72
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #78142 /* ~Trust—good one. Yes. I want to join that.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #78143 /* ~Your jester's tongue has made that an impossibility, <PRO_RACE>. The Trust is not for such as you.~ [OH78143] */
  IF ~~ THEN REPLY #78144 /* ~Perhaps you are right.~ */ EXTERN ~RASAADJ~ 369
  IF ~~ THEN REPLY #78145 /* ~Well, I gave it a shot. Best of luck with your heretical cult, Hammerhelm.~ */ GOTO 71
  IF ~~ THEN REPLY #78146 /* ~You've made a mistake, Hammerhelm. But you'll not live long to regret it.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.2
  SAY #78147 /* ~We'll see about that! Guards, kill the blasphemers!~ [OH78147] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #78152 /* ~Very well. In the spirit of the brotherhood we once shared and will share again in service to the Twofold Goddess, I shall take you at your word, Rasaad. Follow me.~ [OH78152] */
  IF ~~ THEN GOTO 81
END

IF ~~ THEN BEGIN 23 // from:
  SAY #78153 /* ~I am truly sorry, Rasaad. But I cannot risk Collus's safety, not even for you.~ [OH78153] */
  IF ~~ THEN REPLY #78154 /* ~Your sympathy is as hollow as your false goddess.~ */ GOTO 24
  IF ~~ THEN REPLY #78155 /* ~You're better off with a pack of wolves than a pack of liars, Rasaad.~ */ GOTO 25
  IF ~~ THEN REPLY #78156 /* ~We could've done this the easy way, Hammerhelm. Before I end your worthless life, just know: You chose this.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.2 25.4 28.0 30.2 32.2 39.2 40.0 51.2 57.2 60.2 63.2 64.0 66.2 67.1 68.1 72.2
  SAY #78157 /* ~The unfaithful have infiltrated our meeting! Guards, kill them all!~ [OH78157] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.1 31.2
  SAY #78158 /* ~You understand I cannot let you leave this place alive?~ [OH78158] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78159 /* ~The Twofold Goddess is just as forgiving as Shar.~ */ EXTERN ~VICONIJ~ 240
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78159 /* ~The Twofold Goddess is just as forgiving as Shar.~ */ GOTO 26
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #78160 /* ~You understand I'm going to knock your teeth so far down your throat your feet will rattle?~ */ GOTO 26
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #78160 /* ~You understand I'm going to knock your teeth so far down your throat your feet will rattle?~ */ GOTO 27
  IF ~~ THEN REPLY #78161 /* ~Try and stop us. See how far your two-faced she-dog of a goddess gets you.~ */ GOTO 24
END

IF ~~ THEN BEGIN 26 // from: 25.1 25.2 27.0 38.0 40.2
  SAY #78162 /* ~Guards! Take them!~ [OH78162] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.3 31.3 37.4
  SAY #78163 /* ~Hollow threats.~ [OH78163] */
  IF ~~ THEN GOTO 26
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 241
END

IF ~~ THEN BEGIN 28 // from:
  SAY #78164 /* ~You call the Twofold Goddess false?~ [OH78164] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 29 // from: 18.1
  SAY #78165 /* ~Collus is safe in the Twofold temple.~ [OH78165] */
  IF ~~ THEN REPLY #78166 /* ~And where is that?~ */ GOTO 36
  IF ~~ THEN REPLY #78167 /* ~Preaching to the converted? An interesting choice for someone claiming to disseminate the truth.~ */ GOTO 30
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #78168 /* ~He hides! He hides from those whose questions he fears.~ */ EXTERN ~OHRMEMB3~ 0
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #78168 /* ~He hides! He hides from those whose questions he fears.~ */ GOTO 32
END

IF ~~ THEN BEGIN 30 // from: 29.1
  SAY #78169 /* ~We of the Twofold Trust spread the word. Our leader must be kept safe from his enemies.~ [OH78169] */
  IF ~~ THEN REPLY #78170 /* ~I would speak with Collus.~ */ GOTO 31
  IF ~~ THEN REPLY #78171 /* ~Couldn't agree more. I volunteer to help keep him safe. Where do I sign up? Will ink do, or should I use my own blood?~ */ GOTO 71
  IF ~~ THEN REPLY #78172 /* ~Your leader is a coward, and you are a fool.~ */ GOTO 24
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #78173 /* ~I think not.~ [OH78173] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78174 /* ~Only a coward hides from the truth.~ */ EXTERN ~VICONIJ~ 242
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78174 /* ~Only a coward hides from the truth.~ */ GOTO 32
  IF ~~ THEN REPLY #78175 /* ~Yes, that much is clear.~ */ GOTO 25
  IF ~~ THEN REPLY #78176 /* ~And in a few seconds, you'll speak not as well.~ */ GOTO 27
END

IF ~~ THEN BEGIN 32 // from: 29.3 31.1
  SAY #78177 /* ~I'm not hiding, <PRO_RACE>. Ask me what you will.~ [OH78177] */
  IF ~~ THEN REPLY #78178 /* ~How do I speak to Collus?~ */ GOTO 36
  IF ~~ THEN REPLY #78179 /* ~You offer us words and promises, but no evidence. Why should I believe you over all the other beggars standing on street corners, preaching the word of this god or that?~ */ GOTO 33
  IF ~~ THEN REPLY #78180 /* ~The only question I have for you is whether you prefer burial or funeral pyre.~ */ GOTO 24
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #78183 /* ~I offer you the truth. Take it or don't; it's none of my concern.~ [OH78183] */
  IF ~~ THEN REPLY #78184 /* ~I want to take it, Hammerhelm. But I can't while your leader hides himself away.~ */ GOTO 36
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78185 /* ~Fine, I'll take it.~ */ EXTERN ~VICONIJ~ 244
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78185 /* ~Fine, I'll take it.~ */ GOTO 35
  IF ~~ THEN REPLY #78186 /* ~You offer lies!~ */ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.3
  SAY #78187 /* ~To you, I offer death! Guards, take them!~ [OH78187] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 33.2
  SAY #78188 /* ~You'll—what?~ [OH78188] */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78189 /* ~I'll take the truth. I want to sign up and become one of your Twofold followers. Show me the way, Hammerhelm.~ */ GOTO 71
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78189 /* ~I'll take the truth. I want to sign up and become one of your Twofold followers. Show me the way, Hammerhelm.~ */ GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 29.0 32.0 33.0
  SAY #78190 /* ~For Collus's safety, the temple location is a secret.~ [OH78190] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #78191 /* ~Only those who undertake to serve the Twofold Goddess are permitted access to the temple.~ [OH78191] */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78192 /* ~Then I would undertake to serve the Twofold Goddess.~ */ GOTO 71
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78192 /* ~Then I would undertake to serve the Twofold Goddess.~ */ GOTO 38
  IF ~~ THEN REPLY #78193 /* ~Convenient.~ */ GOTO 39
  IF ~  CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #78194 /* ~We need no one's permission, monk. All we need is the temple's location. If you'd live to see the dawn, you'll give it to us.~ */ GOTO 41
  IF ~  OR(2)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #78194 /* ~We need no one's permission, monk. All we need is the temple's location. If you'd live to see the dawn, you'll give it to us.~ */ GOTO 27
END

IF ~~ THEN BEGIN 38 // from: 35.1 37.1
  SAY #78195 /* ~I'd sooner die than see the likes of you join the Trust.~ [OH78195] */
  IF ~~ THEN REPLY #78196 /* ~As you wish.~ */ GOTO 26
END

IF ~~ THEN BEGIN 39 // from: 37.2
  SAY #78197 /* ~In bringing us the truth, Collus Darathon made himself a target of both the Dark Moon and the Sun Soul orders. He made that sacrifice willingly, but he's not going to do his would-be assassins' work for them.~ [OH78197] */
  IF ~~ THEN REPLY #78198 /* ~All right. I undertake to serve the Twofold Goddess. Where do I sign up?~ */ GOTO 71
  IF ~~ THEN REPLY #78199 /* ~That's the problem with assassins these days. So lazy.~ */ GOTO 40
  IF ~~ THEN REPLY #78200 /* ~A shame. I'd like to have someone do my work for me.~ */ GOTO 24
END

IF ~~ THEN BEGIN 40 // from: 39.1
  SAY #78201 /* ~Enough of your cheek. Begone!~ [OH78201] */
  IF ~~ THEN REPLY #78202 /* ~You have the courage of Darathon's convictions, Hammerhelm. Like him, you cannot tolerate any who question your false deity.~ */ GOTO 24
  IF ~~ THEN REPLY #78203 /* ~Really? And here I thought we were finally getting through to each other.~ */ EXTERN ~RASAADJ~ 370
  IF ~~ THEN REPLY #78204 /* ~We'll be gone soon enough, Hammerhelm. But you'll be gone sooner still, to a place from which you'll never return.~ */ GOTO 26
END

IF ~~ THEN BEGIN 41 // from: 37.3
  SAY #78209 /* ~I'll give you the temple's location, <PRO_RACE>. You'll find nothing there but your own doom. The Twofold watches and protects Collus.~ [OH78209] */
  IF ~~ THEN REPLY #78210 /* ~We shall see, Hammerhelm. We shall see.~ */ DO ~SetGlobal("OHR_PLOT","GLOBAL",3)
RevealAreaOnMap("OH4100")
AddXPObject(Player1,3000)
AddXPObject(Player2,3000)
AddXPObject(Player3,3000)
AddXPObject(Player4,3000)
AddXPObject(Player5,3000)
AddXPObject(Player6,3000)
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 17.0
  SAY #78211 /* ~The truth is all who would oppose the Twofold Goddess must die. Kill them!~ [OH78211] */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78212 /* ~Stay your hands and think for just a second! Think! How many of you were raised in Selûne's light? In the protective shadow of Shar?~ */ EXTERN ~OHRMEMB1~ 0
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78212 /* ~Stay your hands and think for just a second! Think! How many of you were raised in Selûne's light? In the protective shadow of Shar?~ */ GOTO 9
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #78213 /* ~I agree. Death to all who stand against the Twofold Goddess!~ */ GOTO 46
  IF ~  CheckStatLT(Player1,18,CHR)
~ THEN REPLY #78213 /* ~I agree. Death to all who stand against the Twofold Goddess!~ */ GOTO 43
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78214 /* ~Take your best shot, you fools. But know you do a false goddess's work!~ */ GOTO 44
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78214 /* ~Take your best shot, you fools. But know you do a false goddess's work!~ */ GOTO 45
END

IF ~~ THEN BEGIN 43 // from: 42.3
  SAY #78215 /* ~You didn't really think that would work, did you, <PRO_RACE>? Kill <PRO_HIMHER>!~ [OH78215] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 42.4
  SAY #78216 /* ~Take them now!~ [OH78216] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 42.5
  SAY #78217 /* ~Cut their lying tongues from their skulls!~ [OH78217] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85021,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 42.2
  SAY #78218 /* ~You didn't really think that would work, did you, <PRO_RACE>?~ [OH78218] */
  IF ~~ THEN REPLY #78219 /* ~That what would work?~ */ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #78220 /* ~Kill them!~ [OH78220] */
  IF ~~ THEN REPLY #78221 /* ~What? Why? I didn't do anything!~ */ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #78222 /* ~Hrmm. Well. Perhaps I misheard...~ [OH78222] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78223 /* ~I think you must have. Please, proceed with the sermon.~ */ EXTERN ~VICONIJ~ 245
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78223 /* ~I think you must have. Please, proceed with the sermon.~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.1
  SAY #78224 /* ~Where was I...?~ [OH78224] */
  IF ~~ THEN REPLY #78225 /* ~"There are those who have a vested interest in ensuring our true goddess remain forever split in twain."~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #78226 /* ~Right. Right. So anyway...~ [OH78226] */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 51 // from: 17.1
  SAY #78227 /* ~The Twofold Goddess asks for nothing more than what those who serve her are willing to part with.~ [OH78227] */
  IF ~~ THEN REPLY #78228 /* ~And if one were interested in serving her, how would one go about that?~ */ GOTO 72
  IF ~~ THEN REPLY #78229 /* ~Luckily, I've got bugger-all to offer, so this deal sounds good to me. Do you have a sign-up list, or is this a walk-in kind of a deal?~ */ GOTO 71
  IF ~~ THEN REPLY #78230 /* ~What about you, Hammerhelm? What will you part with for your false mistress?~ */ GOTO 24
END

IF ~~ THEN BEGIN 52 // from: 2.0 16.0 50.0
  SAY #78231 /* ~The Sun Soul and Shar followers are not evil—merely misguided. Their masters have worked diligently to ensure their eyes remain forever closed to the truth.~ [OH78231] */
  IF ~~ THEN REPLY #78232 /* ~Preach it, Brother! Twofold Goddess, m-hmm!~ */ GOTO 54
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78233 /* ~Not evil? Have you ever met a Dark Moon follower?~ */ EXTERN ~VICONIJ~ 246
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78233 /* ~Not evil? Have you ever met a Dark Moon follower?~ */ GOTO 53
  IF ~~ THEN REPLY #78234 /* ~I'll close your eyes permanently, heretic.~ */ EXTERN ~RASAADJ~ 371
END

IF ~~ THEN BEGIN 53 // from: 52.2
  SAY #78235 /* ~I have met many who followed that false philosophy in the past few months. And I say again, they are not evil; they are just as I was—blinded by the false dogmas of their masters. Just as my eyes were opened to the truth, so were theirs—and so can yours, my friend.~ [OH78235] */
  IF ~~ THEN GOTO 54
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 247
END

IF ~~ THEN BEGIN 54 // from: 52.0 53.0
  SAY #78241 /* ~And the truth is, simply, that there is no Shar. No Selûne. That these so-called sisters are anything but. Am I my own brother?~ [OH78241] */
  IF ~~ THEN REPLY #78242 /* ~You're barely even someone's son! Tell us the WORD, brother!~ */ GOTO 66
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN REPLY #78243 /* ~Is that a trick question?~ */ EXTERN ~JANJ~ 189
  IF ~  !IfValidForPartyDialogue("JAN")
~ THEN REPLY #78243 /* ~Is that a trick question?~ */ GOTO 66
  IF ~~ THEN REPLY #78244 /* ~You were this man's brother, once.~ */ EXTERN ~RASAADJ~ 372
END

IF ~~ THEN BEGIN 55 // from:
  SAY #78247 /* ~What—? Who is... Rasaad? You came! My brother! I'm so glad to see you!~ [OH78247] */
  IF ~~ THEN REPLY #78248 /* ~Would that the reunion were under more auspicious circumstances.~ */ EXTERN ~RASAADJ~ 373
  IF ~~ THEN REPLY #78249 /* ~Well, that was substantially more welcoming than what I was expecting...~ */ GOTO 56
  IF ~~ THEN REPLY #78250 /* ~Don't be. We haven't come here for a reunion.~ */ GOTO 58
END

IF ~~ THEN BEGIN 56 // from: 55.1
  SAY #78252 /* ~I received word that the Sun Soul had turned their backs on you. It was I who had you invited here tonight.~ [OH78252] */
  IF ~~ THEN REPLY #78253 /* ~You would have Rasaad join the Two-faced Heretics?~ */ GOTO 57
  IF ~~ THEN REPLY #78254 /* ~Well, isn't that a nice gesture?~ */ EXTERN ~RASAADJ~ 374
  IF ~~ THEN REPLY #78255 /* ~Your mistake, Hammerhelm.~ */ EXTERN ~RASAADJ~ 371
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #78256 /* ~I would have him among the Twofold Trust. Only a fool would not want such a man as Rasaad yn Bashir to stand beside them. Give Collus Darathon a chance to open your eyes as he has mine.~ [OH78256] */
  IF ~~ THEN REPLY #78257 /* ~Darathon's here?~ */ DO ~AddJournalEntry(85022,INFO)
~ GOTO 64
  IF ~~ THEN REPLY #78258 /* ~The Sun Soul order obviously has little use for you now, Rasaad. This could give your life renewed purpose.~ */ DO ~AddJournalEntry(85022,INFO)
~ GOTO 59
  IF ~~ THEN REPLY #78259 /* ~What Darathon has opened, we shall close... permanently.~ */ DO ~AddJournalEntry(85022,INFO)
~ GOTO 24
END

IF ~~ THEN BEGIN 58 // from: 55.2
  SAY #78260 /* ~Of course not. You're here to learn the Twofold Truth.~ [OH78260] */
  IF ~~ THEN REPLY #78261 /* ~Rasaad already knows the truth. Don't you, Rasaad?~ */ EXTERN ~RASAADJ~ 371
  IF ~~ THEN REPLY #78262 /* ~I'd settle for a singlefold truth, if one were available.~ */ GOTO 59
  IF ~~ THEN REPLY #78263 /* ~Yes. I would know more of your Twofold Goddess.~ */ GOTO 72
END

IF ~~ THEN BEGIN 59 // from: 57.1 58.1 60.1 61.1 63.1
  SAY #78264 /* ~The Twofold Goddess holds all the answers you seek.~ [OH78264] */
  IF ~~ THEN EXTERN ~RASAADJ~ 379
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 249
END

IF ~~ THEN BEGIN 60 // from:
  SAY #78266 /* ~Oh, my friend, you have no idea. There are so many things you'll see that you never even suspected, if you open your mind and heart to the Twofold Truth. Give Collus a chance to open your eyes as mine have been opened.~ [OH78266] */
  IF ~~ THEN REPLY #78267 /* ~Collus Darathon is here?~ */ DO ~AddJournalEntry(85022,INFO)
~ GOTO 64
  IF ~~ THEN REPLY #78268 /* ~You never struck me as one to turn your back on the truth, Rasaad.~ */ DO ~AddJournalEntry(85022,INFO)
~ GOTO 59
  IF ~~ THEN REPLY #78269 /* ~Open eyes, but an empty mind. The world will be better off with you and your master erased from it.~ */ DO ~AddJournalEntry(85022,INFO)
~ GOTO 24
END

IF ~~ THEN BEGIN 61 // from:
  SAY #78270 /* ~Don't be so quick to judge, Rasaad. I know you to be a man of wisdom and honor. Surely you can see the flaws in the Sun Soul philosophy.~ [OH78270] */
  IF ~~ THEN REPLY #78271 /* ~Don't listen to him. He betrayed Selûne; he'll do the same to you.~ */ DO ~AddJournalEntry(85022,INFO)
~ GOTO 62
  IF ~~ THEN REPLY #78272 /* ~Even you must admit they have their flaws, Rasaad. Wanting your head on a pike springs to mind.~ */ DO ~AddJournalEntry(85022,INFO)
~ GOTO 59
  IF ~~ THEN REPLY #78273 /* ~You should hear him out, Rasaad. This heresy may have more to offer you than the Sun Soul orthodoxy.~ */ DO ~AddJournalEntry(85022,INFO)
~ GOTO 63
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #78274 /* ~I betrayed—? Nay, I was the victim of the Moonmaiden's followers. In that regard, we are no different.~ [OH78274] */
  IF ~~ THEN GOTO 63
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 250
END

IF ~~ THEN BEGIN 63 // from: 61.2 62.0
  SAY #78275 /* ~I still have many friends in the Sun Soul order, Rasaad. They already accuse you of embracing the Twofold Truth and seek your end. Give Collus Darathon a chance to open your eyes as he has mine.~ [OH78275] */
  IF ~~ THEN REPLY #78276 /* ~Darathon is here?~ */ GOTO 64
  IF ~~ THEN REPLY #78277 /* ~He's got a point. You don't have a whole lot of people to call friends at the moment.~ */ GOTO 59
  IF ~~ THEN REPLY #78278 /* ~Your eyes are open, but you see nothing. I'd tell you to prepare to meet your goddess face-to-face, but as she's a fictional character, I'm afraid what awaits you in death will be substantially less pleasant.~ */ GOTO 24
END

IF ~~ THEN BEGIN 64 // from: 57.0 60.0 63.0
  SAY #78279 /* ~Collus has too many enemies to venture far outside the Twofold temple. But if you give me your word you'll hear Collus out, I'll tell you where to find him.~ [OH78279] */
  IF ~~ THEN REPLY #78280 /* ~Yeah, that's not going to happen. The only thing I want to hear from Darathon is his last dying breaths.~ */ GOTO 24
  IF ~~ THEN REPLY #78281 /* ~Whom do you want me to swear to? Shar, Selûne, the Twofold Goddess? I could do Tymora or Gruumsh, if you'd like.~ */ GOTO 65
  IF ~~ THEN REPLY #78282 /* ~On my honor, I swear I'll hear Collus out.~ */ EXTERN ~RASAADJ~ 377
END

IF ~~ THEN BEGIN 65 // from: 64.1
  SAY #78283 /* ~You make light of serious matters—I'm not impressed. But I'll give you a chance, if Rasaad will do the same for Collus.~ */
  IF ~~ THEN REPLY #78284 /* ~Go ahead, Rasaad.~ */ EXTERN ~RASAADJ~ 375
END

IF ~~ THEN BEGIN 66 // from: 54.0 54.2
  SAY #78308 /* ~Of course not. And neither is Selûne a sister to Shar. My friends, I stand before you in the light—and shadow—of the Twofold Goddess. I can thank a man named Collus Darathon for that.~ [OH78308] */
  IF ~~ THEN REPLY #78309 /* ~Praise him! Praise Darathon!~ */ EXTERN ~RASAADJ~ 381
  IF ~~ THEN REPLY #78310 /* ~Collus Darathon? Are you sure you don't mean Alorgoth?~ */ GOTO 13
  IF ~~ THEN REPLY #78311 /* ~You can also thank him for your imminent demise.~ */ GOTO 24
END

IF ~~ THEN BEGIN 67 // from:
  SAY #78313 /* ~I was a monk of the Sun Soul order, Collus a librarian for the Dark Moon sect. When he contacted me, I thought, "What common ground could we possibly share?"~ [OH78313] */
  IF ~~ THEN REPLY #78314 /* ~Tell us, Hammerhelm! What ground did you share?~ */ GOTO 68
  IF ~~ THEN REPLY #78315 /* ~If I have my druthers, you'll share a grave!~ */ GOTO 24
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #78316 /* ~He opened my eyes, my friends. He revealed unto me the Twofold Truth. And he can do the same for you.~ [OH78316] */
  IF ~~ THEN REPLY #78317 /* ~Open my eyes, Hammerhelm! Yea, yea, open them!~ */ GOTO 69
  IF ~~ THEN REPLY #78318 /* ~Would that he had closed your mouth, heretic!~ */ GOTO 24
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #78319 /* ~If you would know more of the Twofold Truth—if you would become a member of the Twofold Trust—then stick around. Members of the Trust are here tonight to personally answer your every question. I myself will be happy to discuss the Twofold revelation with any of you. Thank you again. Thank the goddess for those with the wit and the will to see things as they truly are.~ [OH78319] */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78320 /* ~Hammerhelm! Hammerhelm! Your words have touched me somewhere deep inside. Tell me how I can serve the Twofold Goddess!~ */ GOTO 72
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78320 /* ~Hammerhelm! Hammerhelm! Your words have touched me somewhere deep inside. Tell me how I can serve the Twofold Goddess!~ */ GOTO 71
  IF ~~ THEN REPLY #78321 /* ~Now's your chance, Rasaad. Confront the traitor.~ */ EXTERN ~RASAADJ~ 372
  IF ~~ THEN REPLY #78322 /* ~There's nothing for you here, Rasaad. We should get out while we're still able.~ */ EXTERN ~RASAADJ~ 382
END

IF ~~ THEN BEGIN 70 // from:
  SAY #78325 /* ~What—? Who is... Rasaad? You came! My brother! I'm so glad to see you!~ [OH78325] */
  IF ~~ THEN REPLY #78329 /* ~He is?~ */ EXTERN ~RASAADJ~ 384
END

IF ~~ THEN BEGIN 71 // from: 20.1 30.1 35.0 37.0 39.0 51.1 69.1
  SAY #78327 /* ~Your tone makes me doubt your sincerity.~ [OH78327] */
  IF ~~ THEN EXTERN ~RASAADJ~ 385
END

IF ~~ THEN BEGIN 72 // from: 19.0 51.0 58.2 69.0
  SAY #78328 /* ~A life in service to the goddess is not for the weak. If you wish to join our order, you must prove yourself.~ [OH78328] */
  IF ~~ THEN REPLY #78330 /* ~I'd expect nothing less.~ */ GOTO 78
  IF ~~ THEN REPLY #78331 /* ~It seems to me this Two-faced Goddess has more to prove than I do.~ */ GOTO 73
  IF ~~ THEN REPLY #78332 /* ~And what if I killed you, what would that prove? Would you accept that as compelling evidence of your goddess's falsehood?~ */ GOTO 24
END

IF ~~ THEN BEGIN 73 // from: 72.1
  SAY #78333 /* ~Ach. I took you for someone worthy to join the Trust. But your vile tongue reveals you for the unbeliever you are.~ [OH78333] */
  IF ~~ THEN EXTERN ~RASAADJ~ 386
END

IF ~  Global("OHR_HAMMER_BACKSTAGE","OH4000",1)
~ THEN BEGIN 74 // from:
  SAY #78339 /* ~Good evening, Brother Kelner. Who have you brought to me this evening—~ [OH78339] */
  IF ~~ THEN DO ~SetGlobal("OHR_HAMMER_BACKSTAGE","OH4000",2)
SetGlobal("OHR_HAMMER_SPEECH","OH4000",0)
EraseJournalEntry(85016)
~ EXTERN ~RASAADJ~ 387
END

IF ~~ THEN BEGIN 75 // from:
  SAY #78341 /* ~Rasaad!~ [OH78341] */
  IF ~~ THEN REPLY #78342 /* ~You know each other?~ */ GOTO 78
  IF ~~ THEN REPLY #78343 /* ~Oh crap, he knows who you are. Let's get out of here.~ */ GOTO 76
END

IF ~~ THEN BEGIN 76 // from: 75.1
  SAY #78345 /* ~My friend, it is so good to see you here.~ [OH78345] */
  IF ~~ THEN REPLY #78346 /* ~Oh. He doesn't want to kill you. That's good.~ */ GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 76.0
  SAY #78347 /* ~Kill Rasaad yn Bashir? Hah! I might as well slit my own wrists and save some time. But I must admit I'm surprised. I never thought you, of all people, would turn against Selûne.~ [OH78347] */
  IF ~~ THEN EXTERN ~RASAADJ~ 389
END

IF ~~ THEN BEGIN 78 // from: 72.0 75.0
  SAY #78348 /* ~My friend, it is so good to see you here—though I must admit I'm surprised. I never thought you, of all people, would turn against Selûne.~ [OH78348] */
  IF ~~ THEN EXTERN ~RASAADJ~ 389
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 253
END

IF ~~ THEN BEGIN 79 // from:
  SAY #78354 /* ~I heard about that. It's unfortunate not all of the Sun Soul order are as willing to open their eyes to the truth as we are, Rasaad.~ [OH78354] */
  IF ~~ THEN EXTERN ~RASAADJ~ 390
END

IF ~~ THEN BEGIN 80 // from:
  SAY #78359 /* ~Rasaad? Are you all right?~ [OH78359] */
  IF ~~ THEN EXTERN ~RASAADJ~ 391
END

IF ~~ THEN BEGIN 81 // from: 22.0
  SAY #78362 /* ~So you would join the Trust, would you?~ [OH78362] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78363 /* ~We would.~ */ EXTERN ~VICONIJ~ 254
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78363 /* ~We would.~ */ GOTO 82
  IF ~~ THEN REPLY #78364 /* ~The Trust? I thought you said "the crust," as in, the upper crust? You mean this isn't a meeting of prospective noblemen and women?~ */ GOTO 83
  IF ~~ THEN REPLY #78365 /* ~I would sooner be a wounded gazelle joining a pack of jackals.~ */ GOTO 97
END

IF ~~ THEN BEGIN 82 // from: 81.1
  SAY #78366 /* ~Rasaad, I know this must be difficult for you. But believe me, once you speak with Collus, you'll never question turning against the Sun Soul deceivers.~ [OH78366] */
  IF ~~ THEN REPLY #78367 /* ~Will we be able to talk with Collus soon?~ */ GOTO 84
  IF ~~ THEN REPLY #78368 /* ~I'm sure you're right. When will we be able to talk with Master Darathon?~ */ GOTO 89
  IF ~~ THEN REPLY #78369 /* ~You have no idea how difficult things have been for Rasaad, Hammerhelm. But you're about to get a little taste of what he's gone through.~ */ GOTO 97
END

IF ~~ THEN BEGIN 83 // from: 81.2
  SAY #78370 /* ~Has your friend taken leave of their senses, Rasaad?~ [OH78370] */
  IF ~~ THEN EXTERN ~RASAADJ~ 392
END

IF ~~ THEN BEGIN 84 // from: 82.0 91.0 96.0
  SAY #78374 /* ~You must go to the Twofold temple. There, you'll be tested. I have every confidence in Rasaad's ability to surmount whatever obstacle is placed before him.~ [OH78374] */
  IF ~~ THEN REPLY #78375 /* ~As do I.~ */ GOTO 88
  IF ~~ THEN REPLY #78376 /* ~Tests? I don't like the sound of that. What sort of tests?~ */ GOTO 85
  IF ~~ THEN REPLY #78377 /* ~Your faith is well placed. For instance, you are an obstacle. Are you ready to be surmounted?~ */ GOTO 104
END

IF ~~ THEN BEGIN 85 // from: 84.1
  SAY #78378 /* ~Difficult tests. The Twofold Goddess has little use for the weak.~ [OH78378] */
  IF ~~ THEN GOTO 88
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 255
END

IF ~~ THEN BEGIN 86 // from:
  SAY #96201 /* ~Who are you, drow? Why are you here? I'd think you a spy, but no spy would call such attention to herself.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 394
END

IF ~~ THEN BEGIN 87 // from:
  SAY #78380 /* ~Your zeal is inspiring, Rasaad.~ [OH78380] */
  IF ~~ THEN REPLY #78381 /* ~You have no idea.~ */ GOTO 88
  IF ~~ THEN REPLY #78382 /* ~Indeed. It inspires me to groan inwardly at the thought of what awaits.~ */ GOTO 88
  IF ~~ THEN REPLY #78383 /* ~While yours is sickening.~ */ GOTO 97
END

IF ~~ THEN BEGIN 88 // from: 84.0 85.0 87.0 87.1 89.0
  SAY #78384 /* ~Here is a map to the temple. When you get there, tell them "The brightest light casts the darkest shadow." That will gain you entry.~ [OH78384] */
  IF ~~ THEN REPLY #78385 /* ~The brightest light casts the darkest shadow.~ */ DO ~SetGlobal("OHR_CULT_PASSW","GLOBAL",1)
AddJournalEntry(85025,QUEST)
~ EXTERN ~RASAADJ~ 396
END

IF ~~ THEN BEGIN 89 // from: 82.1
  SAY #78386 /* ~All in good time, my friend. Collus can be found at the Twofold Temple. You must seek him out there.~ [OH78386] */
  IF ~~ THEN REPLY #78387 /* ~Sounds easy enough.~ */ GOTO 88
END

IF ~~ THEN BEGIN 90 // from:
  SAY #78388 /* ~That is wonderful news. The Twofold Trust needs all the good people it can get. The Dark Moon seeks to destroy us utterly, while the Sun Soul order would do anything to silence us.~ [OH78388] */
  IF ~~ THEN GOTO 91
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 260
END

IF ~~ THEN BEGIN 91 // from: 90.0
  SAY #78389 /* ~I'm delighted you would consider joining us, Rasaad.~ [OH78389] */
  IF ~~ THEN REPLY #78390 /* ~So what do we do next?~ */ GOTO 84
  IF ~~ THEN REPLY #78391 /* ~Well, it's not like he's been left with a whole lot of choice, has he?~ */ GOTO 93
  IF ~~ THEN REPLY #78392 /* ~Hold on to that feeling. You're going to need it in the next few seconds.~ */ GOTO 97
END

IF ~~ THEN BEGIN 92 // from:
  SAY #78394 /* ~And you, Rasaad. May the Twofold smile upon you in your journey.~ [OH78394] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78395 /* ~I'm sure she will.~ */ EXTERN ~VICONIJ~ 261
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78395 /* ~I'm sure she will.~ */ DO ~SetGlobal("OHR_PLOT","GLOBAL",3)
RevealAreaOnMap("OH4100")
AddXPObject(Player1,3000)
AddXPObject(Player2,3000)
AddXPObject(Player3,3000)
AddXPObject(Player4,3000)
AddXPObject(Player5,3000)
AddXPObject(Player6,3000)
~ EXIT
END

IF ~~ THEN BEGIN 93 // from: 91.1
  SAY #78396 /* ~You say such a thing and you call yourself Rasaad's friend?~ [OH78396] */
  IF ~~ THEN REPLY #78397 /* ~I'm friend enough to tell him the truth.~ */ EXTERN ~RASAADJ~ 397
  IF ~~ THEN REPLY #78398 /* ~You'd lie to his face and call him friend. Is that somehow better?~ */ GOTO 96
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #78399 /* ~I call myself an honest <PRO_MANWOMAN>. Is that a problem for you?~ */ GOTO 94
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #78399 /* ~I call myself an honest <PRO_MANWOMAN>. Is that a problem for you?~ */ GOTO 95
END

IF ~~ THEN BEGIN 94 // from: 93.2
  SAY #78400 /* ~If Rasaad can tolerate you, I can do the same.~ [OH78400] */
  IF ~~ THEN REPLY #78401 /* ~I know I can be difficult sometimes, Hammerhelm. I appreciate your forbearance.~ */ EXTERN ~RASAADJ~ 393
  IF ~~ THEN REPLY #78402 /* ~Don't do me any favors, monk.~ */ GOTO 96
  IF ~~ THEN REPLY #78403 /* ~You are a credit to your false goddess, Hammerhelm.~ */ GOTO 97
END

IF ~~ THEN BEGIN 95 // from: 93.3
  SAY #78404 /* ~It's rapidly becoming one.~ [OH78404] */
  IF ~~ THEN EXTERN ~RASAADJ~ 397
END

IF ~~ THEN BEGIN 96 // from: 93.1 94.1
  SAY #78406 /* ~Have I offended you, <PRO_SIRMAAM>? If so, I apologize.~ [OH78406] */
  IF ~~ THEN REPLY #78407 /* ~Apology accepted. So what's the next step in our quest to find Collus Daratho—I mean, to join the Twofold Trust?~ */ GOTO 84
  IF ~~ THEN REPLY #78408 /* ~I'm joking! Yeesh, what is it with you monks?~ */ EXTERN ~RASAADJ~ 392
  IF ~~ THEN REPLY #78409 /* ~You're breathing my air, monk. I'm afraid I can't have that.~ */ GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 81.3 82.2 87.2 91.2 94.2 96.2
  SAY #78410 /* ~What are you saying?~ [OH78410] */
  IF ~~ THEN REPLY #78411 /* ~I'm saying the deception ends here.~ */ GOTO 98
  IF ~~ THEN REPLY #78412 /* ~What am I saying, Rasaad?~ */ EXTERN ~RASAADJ~ 401
  IF ~~ THEN REPLY #78413 /* ~I'm saying your fleshless skull will frown before I'll have any part of your vile cult.~ */ GOTO 104
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #78414 /* ~Deception?~ [OH78414] */
  IF ~~ THEN REPLY #78415 /* ~Did you truly believe Rasaad could ever turn his back on the Sun Soul order? Really?~ */ GOTO 100
  IF ~~ THEN REPLY #78416 /* ~We seek Collus Darathon, but not for the reasons we said.~ */ EXTERN ~RASAADJ~ 398
  IF ~~ THEN REPLY #78417 /* ~I'm afraid our business with Collus Darathon is less service oriented than we made out. Unless funeral services count.~ */ GOTO 99
END

IF ~~ THEN BEGIN 99 // from: 98.2 100.2 102.0
  SAY #78418 /* ~You would threaten Collus to my face, <PRO_RACE>?~ [OH78418] */
  IF ~~ THEN REPLY #78419 /* ~Only because circumstance prevents me from killing him.~ */ GOTO 105
END

IF ~~ THEN BEGIN 100 // from: 98.0
  SAY #78420 /* ~But—you were seen fighting other Sun Soul members!~ [OH78420] */
  IF ~~ THEN REPLY #78421 /* ~Things are not always what they seem. If you haven't figured that out yet, you will very, very shortly.~ */ EXTERN ~RASAADJ~ 398
  IF ~~ THEN REPLY #78422 /* ~Yes, well. It seems the only thing dumber than a follower of the Dark Moon heresy is an adherent to the Sun Soul order.~ */ EXTERN ~RASAADJ~ 400
  IF ~~ THEN REPLY #78423 /* ~A misunderstanding. One that the death of Collus Darathon and your Twofold Heresy should clear up handily.~ */ GOTO 99
END

IF ~~ THEN BEGIN 101 // from:
  SAY #78426 /* ~But—Gamaz was killed by Alorgoth.~ [OH78426] */
  IF ~~ THEN EXTERN ~RASAADJ~ 399
END

IF ~~ THEN BEGIN 102 // from:
  SAY #78428 /* ~Your grief has driven you to madness, Rasaad! Collus seeks to topple the Dark Moon order just as he does the Sun Soul. He is Alorgoth's sworn enemy!~ [OH78428] */
  IF ~~ THEN REPLY #78429 /* ~Whether Darathon and Alorgoth are the same person is irrelevant. To regain Rasaad's standing with the Sun Soul order, he must die, whoever he is.~ */ GOTO 99
  IF ~~ THEN REPLY #78430 /* ~We reckon Collus, Alorgoth—whatever he calls himself—is pretty sneaky.~ */ GOTO 103
  IF ~~ THEN REPLY #78431 /* ~Sorry, Rasaad. I call them like I see them.~ */ GOTO 106
END

IF ~~ THEN BEGIN 103 // from: 102.1
  SAY #78435 /* ~I know half a dozen men who've turned from the Dark Moon order. Men who've met Alorgoth, who've worked for him! If Darathon were an impostor, they would know.~ [OH78435] */
  IF ~~ THEN REPLY #78436 /* ~Maybe so. Rasaad would like to see for himself, and I, for one, think that's a worthy goal.~ */ GOTO 105
  IF ~~ THEN REPLY #78437 /* ~These men you speak of—do they possess the kind of rock-solid judgment you've displayed this evening? If so, I'd hardly trust them to recognize their own reflection.~ */ GOTO 106
  IF ~~ THEN REPLY #78438 /* ~It's of no consequence. Rasaad has chosen his path. You are just a bump in that path.~ */ GOTO 104
END

IF ~~ THEN BEGIN 104 // from: 84.2 97.2 103.2
  SAY #78440 /* ~You would threaten me, <PRO_RACE>?~ [OH78440] */
  IF ~~ THEN REPLY #78441 /* ~No, Hammerhelm. Not threaten. Kill.~ */ GOTO 105
END

IF ~~ THEN BEGIN 105 // from: 99.0 103.0 104.0
  SAY #78442 /* ~Guards! Guards!~ [OH78442] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85026,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 106 // from: 102.2 103.1
  SAY #78443 /* ~Guards! Slay these deceivers!~ [OH78443] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
AddJournalEntry(85026,INFO)
Enemy()
~ EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,1)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 107 // from:
  SAY #77892 /* ~Greetings, seeker.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,2)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 108 // from:
  SAY #77893 /* ~A good <DAYNIGHTALL> to you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,3)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 109 // from:
  SAY #77894 /* ~Another seeker of truth in the shadows and the light. It's good to see you here.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,4)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 110 // from:
  SAY #77895 /* ~Welcome, welcome. Make yourself comfortable; the talk will begin soon.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,5)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 111 // from:
  SAY #77896 /* ~May the goddess smile twice upon you.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,6)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 112 // from:
  SAY #77897 /* ~Thank you for joining us this <DAYNIGHTALL>. I hope you are ready to receive the glory of the true goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,7)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 113 // from:
  SAY #77898 /* ~All glory to the Twofold Goddess and her prophet, Collus!~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,8)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 114 // from:
  SAY #77899 /* ~In the name of the Twofold, I welcome you, O traveler in light and shadows.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,9)
GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
~ THEN BEGIN 115 // from:
  SAY #77901 /* ~In Collus's name, I welcome you. May the words you hear tonight open your heart to the Truth.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(8,1)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 116 // from:
  SAY #77892 /* ~Greetings, seeker.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(8,2)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 117 // from:
  SAY #77893 /* ~A good <DAYNIGHTALL> to you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(9,3)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 118 // from:
  SAY #77894 /* ~Another seeker of truth in the shadows and the light. It's good to see you here.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(8,4)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 119 // from:
  SAY #77896 /* ~May the goddess smile twice upon you.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(8,5)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 120 // from:
  SAY #77897 /* ~Thank you for joining us this <DAYNIGHTALL>. I hope you are ready to receive the glory of the true goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(8,6)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 121 // from:
  SAY #77898 /* ~All glory to the Twofold Goddess and her prophet, Collus!~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(8,7)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 122 // from:
  SAY #77899 /* ~In the name of the Twofold, I welcome you, O traveler in light and shadows.~ */
  IF ~~ THEN EXIT
END

IF ~  !IfValidForPartyDialogue("RASAAD")
RandomNum(8,8)
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 123 // from:
  SAY #77901 /* ~In Collus's name, I welcome you. May the words you hear tonight open your heart to the Truth.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("RASAAD")
!GlobalLT("OHR_HAMMER_SPEECH","OH4000",2)
Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 124 // from:
  SAY #99896 /* ~Go to the temple, <GABBER>. The others await you there.~ */
  IF ~~ THEN EXIT
END

IF ~  !Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 125 // from:
  SAY #77900 /* ~Huh. How disappointing. I thought the Trust had standards...~ */
  IF ~~ THEN DO ~DestroyAllDestructableEquipment()
Wait(1)
DropInventory()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 126 // from:
  SAY #78237 /* ~Obviously, you've heard and are curious about our supposed "heresy." There are those who have a vested interest in ensuring our true goddess remain forever split in twain.~ [OH78237] */
  IF ~~ THEN EXTERN ~RASAADJ~ 306
END

IF ~~ THEN BEGIN 127 // from:
  SAY #78239 /* ~Who... I know that voice... Rasaad, is that you?~ [OH78239] */
  IF ~~ THEN EXTERN ~RASAADJ~ 307
END

IF ~~ THEN BEGIN 128 // from:
  SAY #78305 /* ~I beg you to reconsider, Rasaad. Collus Darathon has much to offer.~ [OH78305] */
  IF ~~ THEN EXTERN ~RASAADJ~ 309
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICONIJ~ 405
END
