// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DTYBALD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DTYBALD~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #22087 /* ~Hold on, be with you in a moment... just need to set this last piece here...~ */
  IF ~~ THEN REPLY #10432 /* ~What are you doing?~ */ DO ~SetGlobal("Know_Tybald","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #22088 /* ~I didn't mean to interrupt... I'll return later.~ */ DO ~SetGlobal("Know_Tybald","GLOBAL",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #22089 /* ~Trying to set this hoop to the barrel before the metal cools... but the damn thing's... *hnnnh*... stubborn... ah, there it goes!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #22104 /* ~You've already interrupted, so stay where you are... if patience won't keep you here, at least take a moment to shake off the chill before stepping out...~ */
  IF ~~ THEN REPLY #22105 /* ~What are you working on?~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #22106 /* ~Now... name's Dunn, Tybald Dunn. Haven't seen you around before. What do you want?~ */
  IF ~  Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #22107 /* ~Dunn? Thank the gods I've found you! Your son's fallen into the well and needs your help.~ */ GOTO 4
  IF ~  Global("Know_Ambere","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
!GlobalGT("Ambere_Family","GLOBAL",1)
~ THEN REPLY #22108 /* ~Tybald Dunn, eh? I've... met... your wife.~ */ GOTO 9
  IF ~  !Global("Hailee_Joke","GLOBAL",1)
GlobalGT("Ambere_Family","GLOBAL",1)
~ THEN REPLY #22109 /* ~Tybald Dunn, eh? I spoke to your wife at the inn.~ */ GOTO 10
  IF ~  Global("Know_Hailee","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
Global("Hailee_Home","GLOBAL",0)
~ THEN REPLY #22110 /* ~You're Hailee's father?~ */ GOTO 6
  IF ~  Global("Know_Hailee","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
GlobalGT("Hailee_Home","GLOBAL",0)
~ THEN REPLY #22110 /* ~You're Hailee's father?~ */ GOTO 39
  IF ~  !Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #3153 /* ~What is this place?~ */ GOTO 17
  IF ~  !Global("Hailee_Joke","GLOBAL",1)
GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22114 /* ~I wanted to ask you about Lonelywood and the barbarian threat.~ */ GOTO 15
  IF ~~ THEN REPLY #3151 /* ~Nothing this day. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0 12.1 33.0
  SAY #22115 /* ~That so? Well now, stranger, I'd be worried if I *had* a son. I fear you've met my daughter—too much of an imp's spirit in her for her own good.~ */
  IF ~~ THEN REPLY #22116 /* ~She was lying?~ */ DO ~SetGlobal("Hailee_Joke","GLOBAL",2)
AddJournalEntry(34110,QUEST)
~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #22117 /* ~She's been telling that "brother in the well" tale to damn near every visitor to Lonelywood for the past few months... by the gods, that girl's been bringing out the furies in me since she was born.~ */
  IF ~~ THEN REPLY #22118 /* ~I... see. Her tale had me worried.~ */ GOTO 6
  IF ~~ THEN REPLY #22119 /* ~Perhaps I should go speak to Hailee about crying orc.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.3 5.0 5.1 12.2 16.2 33.1
  SAY #22120 /* ~That damned girl! She was supposed to have been home *hours* ago to help with these casks... you see her again, tell her to come home, or it'll be the birch stick for her.~ */
  IF ~~ THEN REPLY #22121 /* ~Why do you let your daughter run around telling tales?~ */ GOTO 7
  IF ~~ THEN REPLY #22122 /* ~I'll tell her to come home, but if you lay a hand upon her, we shall hear of it.~ */ GOTO 8
  IF ~~ THEN REPLY #22123 /* ~Very well... I'll tell her so if I see her again.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #22124 /* ~"Let her"? She's more willful than her mother—I barely have time to make ends meet, much less keep them both in line... but enough about my family—if there's nothing else you need, I have work to do.~ */
  IF ~  Global("Know_Ambere","GLOBAL",1)
!GlobalGT("Ambere_Family","GLOBAL",1)
~ THEN REPLY #22125 /* ~Hailee's mother... Ambere, right?~ */ GOTO 9
  IF ~  GlobalGT("Ambere_Family","GLOBAL",1)
~ THEN REPLY #22126 /* ~Hailee's mother... Ambere, right? I spoke to her at the inn.~ */ GOTO 10
  IF ~  Global("Tybald_Work","GLOBAL",0)
~ THEN REPLY #22127 /* ~I might be in need of supplies... what is this place?~ */ GOTO 17
  IF ~  Global("Tybald_Work","GLOBAL",1)
~ THEN REPLY #22128 /* ~I might be in need of supplies... what is this place again?~ */ GOTO 17
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22129 /* ~I wanted to speak to you about Lonelywood and the barbarian threat.~ */ GOTO 15
  IF ~~ THEN REPLY #21519 /* ~I will take my leave, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1 6.2
  SAY #22131 /* ~Yes, well... if there's nothing else you need, I have work to do.~ */
  IF ~  Global("Tybald_Work","GLOBAL",0)
~ THEN REPLY #22127 /* ~I might be in need of supplies... what is this place?~ */ GOTO 17
  IF ~  Global("Tybald_Work","GLOBAL",1)
~ THEN REPLY #22128 /* ~I might be in need of supplies... what is this place again?~ */ GOTO 17
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22129 /* ~I wanted to speak to you about Lonelywood and the barbarian threat.~ */ GOTO 15
  IF ~~ THEN REPLY #3151 /* ~Nothing this day. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.1 7.0 16.4 33.3
  SAY #22136 /* ~Eh? My wife...? What of her?~ */
  IF ~  Gender(LastTalkedToBy,MALE)
Global("Screwed_Ambere","GLOBAL",1)
~ THEN REPLY #22153 /* ~Why, her talents would put most streetwalkers to shame, Tybald. One would think she'd never been bedded properly.~ */ GOTO 13
  IF ~  Gender(LastTalkedToBy,MALE)
Global("Ambere_Family","GLOBAL",1)
~ THEN REPLY #22154 /* ~You won't be seeing her again, Tybald. I convinced that filthy whore to leave town.~ */ GOTO 13
  IF ~  Gender(LastTalkedToBy,FEMALE)
Global("Ambere_Family","GLOBAL",1)
~ THEN REPLY #22154 /* ~You won't be seeing her again, Tybald. I convinced that filthy whore to leave town.~ */ GOTO 43
  IF ~  Global("Ambere_Family","GLOBAL",0)
~ THEN REPLY #22156 /* ~I met her in the tavern. She seemed troubled... and so deep in her cups she could barely follow a conversation.~ */ GOTO 11
  IF ~~ THEN REPLY #22157 /* ~Never mind. I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.2 7.1 16.5 33.4
  SAY #22158 /* ~My wife... yes, she said she'd spoken to some newcomers to town—that must have been you. I don't know what you said to her, but... well, things should be different around here. I thank you.~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22159 /* ~You're welcome. Can you tell me anything of the barbarian threat to Lonelywood?~ */ GOTO 15
  IF ~~ THEN REPLY #22160 /* ~My pleasure, Tybald. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.3
  SAY #22161 /* ~She has not... taken to life here in the North. It has been difficult for her.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #22162 /* ~But enough of this... I have much work to finish before the morn, so if you have not come to trade...~ */
  IF ~  Global("Screwed_Ambere","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #22163 /* ~No, I have not come to trade, merely to bed your wife, Tybald. She is spoken of highly by the other caravan masters who lack for company in Lonelywood.~ */ GOTO 13
  IF ~  Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #22164 /* ~I've come because your son's fallen into the well and needs your help.~ */ DO ~SetGlobal("Hailee_Joke","GLOBAL",2)
~ GOTO 4
  IF ~  Global("Know_Hailee","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
Global("Hailee_Home","GLOBAL",0)
~ THEN REPLY #22165 /* ~I also ran across your daughter, Hailee.~ */ GOTO 6
  IF ~  Global("Know_Hailee","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
GlobalGT("Hailee_Home","GLOBAL",0)
~ THEN REPLY #22165 /* ~I also ran across your daughter, Hailee.~ */ GOTO 39
  IF ~  Global("Tybald_Work","GLOBAL",0)
!Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #22167 /* ~It depends... what is this place?~ */ GOTO 17
  IF ~  Global("Tybald_Work","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #22168 /* ~It depends... what is this place again?~ */ GOTO 17
  IF ~  !Global("Hailee_Joke","GLOBAL",1)
GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22129 /* ~I wanted to speak to you about Lonelywood and the barbarian threat.~ */ GOTO 15
  IF ~~ THEN REPLY #21519 /* ~I will take my leave, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.0 9.1 12.0
  SAY #22171 /* ~Wh—?! You filthy *dog*! I'll not suffer such words from a Southern bastard such as you—~ */
  IF ~~ THEN REPLY #22172 /* ~And well you should know a Southern bastard, for your wife has likely given birth to many of them.~ */ GOTO 14
  IF ~~ THEN REPLY #22175 /* ~Watch your tongue, Tybald, or I will sever it.~ */ GOTO 14
  IF ~~ THEN REPLY #22176 /* ~Then perhaps you would accept payment for your wife's services instead.~ */ GOTO 14
END

IF ~  NumTimesTalkedToGT(0)
Global("Tybald_Pissed","GLOBAL",1)
~ THEN BEGIN 14 // from: 13.0 13.1 13.2 43.0 43.1
  SAY #22178 /* ~Get out of my shop... now. I'll trade no more words with you.~ */
  IF ~  Global("Ambere_Family","GLOBAL",0)
Global("Tybald_Pissed","GLOBAL",0)
~ THEN REPLY #22179 /* ~I'll leave, then... after all, your wife awaits.~ */ DO ~ReputationInc(-1)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,11863)
SetGlobal("Tybald_Pissed","GLOBAL",1)
AddJournalEntry(23398,INFO)
~ EXIT
  IF ~  Global("Ambere_Family","GLOBAL",1)
Global("Tybald_Pissed","GLOBAL",0)
~ THEN REPLY #22182 /* ~I'll leave, then... just as I convinced your wife to leave.~ */ DO ~ReputationInc(-1)
AddXP2DA("Level_6_Easy")
DisplayStringNoNameDlg(Myself,14414)
SetGlobal("Tybald_Pissed","GLOBAL",1)
AddJournalEntry(34108,INFO)
~ EXIT
  IF ~  Global("Ambere_Family","GLOBAL",0)
Global("Tybald_Pissed","GLOBAL",1)
~ THEN REPLY #22179 /* ~I'll leave, then... after all, your wife awaits.~ */ EXIT
  IF ~  Global("Ambere_Family","GLOBAL",1)
Global("Tybald_Pissed","GLOBAL",1)
~ THEN REPLY #22182 /* ~I'll leave, then... just as I convinced your wife to leave.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 3.6 7.4 8.2 10.0 12.6 18.2 30.1 31.0 32.0 35.1 40.0 41.0 42.0 44.0 45.0
  SAY #22183 /* ~The barbarian threat... yes, rumor has it they are preparing for war. Their numbers are said to be great, much more than the Ten Towns can hope to defeat.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #22184 /* ~If they fall upon us, the battle shall be a short one... but enough about what might be... if there's nothing else you need, I have work to do.~ */
  IF ~  Global("Tybald_Work","GLOBAL",0)
~ THEN REPLY #22127 /* ~I might be in need of supplies... what is this place?~ */ GOTO 17
  IF ~  Global("Tybald_Work","GLOBAL",1)
~ THEN REPLY #22128 /* ~I might be in need of supplies... what is this place again?~ */ GOTO 17
  IF ~  Global("Know_Hailee","GLOBAL",1)
Global("Hailee_Home","GLOBAL",0)
~ THEN REPLY #22192 /* ~I came across Hailee at the town well.~ */ GOTO 6
  IF ~  Global("Know_Hailee","GLOBAL",1)
GlobalGT("Hailee_Home","GLOBAL",0)
~ THEN REPLY #22192 /* ~I came across Hailee at the town well.~ */ GOTO 39
  IF ~  Global("Know_Ambere","GLOBAL",1)
!GlobalGT("Ambere_Family","GLOBAL",1)
~ THEN REPLY #22108 /* ~Tybald Dunn, eh? I've... met... your wife.~ */ GOTO 9
  IF ~  GlobalGT("Ambere_Family","GLOBAL",1)
~ THEN REPLY #22109 /* ~Tybald Dunn, eh? I spoke to your wife at the inn.~ */ GOTO 10
  IF ~~ THEN REPLY #3151 /* ~Nothing this day. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 3.5 7.2 7.3 8.0 8.1 12.4 12.5 16.0 16.1 33.7 33.8
  SAY #22199 /* ~It's my shop... I'm a cooper; I make barrels. Why... you with one of the caravans?~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #22200 /* ~Because if you are, then you've no business with me until you've traded words... and gold... with Baldemar—*he's* the one to speak to, not I.~ */
  IF ~  Global("Know_Baldemar","GLOBAL",0)
~ THEN REPLY #22201 /* ~Who's Baldemar?~ */ DO ~SetGlobal("Tybald_Work","GLOBAL",1)
SetGlobal("Know_Baldemar","GLOBAL",1)
~ GOTO 19
  IF ~  Global("Know_Baldemar","GLOBAL",1)
~ THEN REPLY #22202 /* ~If you and I had business, why would I need to speak to Baldemar?~ */ DO ~SetGlobal("Tybald_Work","GLOBAL",1)
~ GOTO 20
  IF ~  GlobalGT("Tybald_Work","GLOBAL",0)
GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22203 /* ~Actually, I wanted to speak to you about Lonelywood and the barbarian threat.~ */ GOTO 15
  IF ~~ THEN REPLY #22204 /* ~Perhaps I will, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #22205 /* ~Haven't heard of Baldemar? You *are* new here. Baldemar is Lonelywood's council representative.~ */
  IF ~~ THEN REPLY #8694 /* ~So?~ */ GOTO 21
  IF ~~ THEN REPLY #22207 /* ~What does being a council representative have to do with you and I doing business?~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #22268 /* ~Why? Because my business *is* Baldemar's business... he's the council representative for Lonelywood.~ */
  IF ~~ THEN REPLY #8694 /* ~So?~ */ GOTO 21
  IF ~~ THEN REPLY #22207 /* ~What does being a council representative have to do with you and I doing business?~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 19.0 19.1 20.0 20.1
  SAY #22271 /* ~As council representative, Baldemar has taken it upon himself to represent *all* the tradesmen of Lonelywood in dealings with the caravans... a profitable position.~ */
  IF ~~ THEN REPLY #22272 /* ~I still see no reason as to why Baldemar should have taken such a role.~ */ GOTO 22
  IF ~~ THEN REPLY #22273 /* ~Well, profit goes to those sharp enough and quick enough to see an opportunity.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #22274 /* ~Reason? There is no reason to it. He loves gold as much as any man. He saw an opportunity and took it.~ */
  IF ~~ THEN REPLY #22275 /* ~Could you get out from Baldemar's influence, strike out on your own?~ */ GOTO 24
  IF ~~ THEN REPLY #22276 /* ~Then you should stand up to him and tell him you need him no longer.~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 21.1
  SAY #22277 /* ~Yes, well, it hurts when honest labor brings you less in the world than those who exploit an opportunity.~ */
  IF ~~ THEN REPLY #22275 /* ~Could you get out from Baldemar's influence, strike out on your own?~ */ GOTO 24
  IF ~~ THEN REPLY #22276 /* ~Then you should stand up to him and tell him you need him no longer.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 22.0 22.1 23.0 23.1
  SAY #22280 /* ~That would only serve to ruin me. The few contracts Baldemar tosses my way is all that keeps my family fed and the roof over our heads.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #22281 /* ~The moment I raise my voice against Baldemar's "generosity," he will see to it I never see another caravan contract again.~ */
  IF ~~ THEN REPLY #22282 /* ~Surely he wouldn't just cast you out... there must be room for bargaining.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #22283 /* ~No, Baldemar prefers to settle matters quickly and quietly. He finds bargaining tiring, and in truth, he is poor at it...~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #22284 /* ~But don't take it at my word... the other representatives of the Ten Towns know it as well.~ */
  IF ~~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #22285 /* ~When the towns heard of the troubles with the barbarians, they sent their *own* speaker to deal with the tribes, rather than chance a war to Baldemar's diplomatic skills.~ */
  IF ~  Global("Know_Assassin","GLOBAL",0)
~ THEN REPLY #22286 /* ~A speaker from the Ten Towns? When was this?~ */ DO ~SetGlobal("Know_Assassin","GLOBAL",1)
AddJournalEntry(23561,INFO)
~ GOTO 29
  IF ~  Global("Know_Assassin","GLOBAL",1)
~ THEN REPLY #22287 /* ~I have heard of this speaker. When did he come to town?~ */ DO ~AddJournalEntry(23561,INFO)
~ GOTO 29
  IF ~  Global("Know_Assassin","GLOBAL",2)
~ THEN REPLY #22288 /* ~He was no speaker from the Ten Towns. He was an assassin, sent to murder the barbarian's leader.~ */ GOTO 32
  IF ~~ THEN REPLY #22298 /* ~Hmmm. I must take my leave now, Tybald.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 28.0 28.1
  SAY #22289 /* ~Not long before your arrival. He was a tall man, a Southerner like yourself, wearing fine clothes, and a patch over one eye.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #22290 /* ~He stayed with Baldemar for a few nights, then left. At first, I thought he was a merchant, but he spoke to none of the other tradesmen in town, including myself.~ */
  IF ~  CheckStatGT(LastTalkedToBy,14,INT)
~ THEN REPLY #22291 /* ~If he spoke to none of you, then how do you know he was from the Ten Towns?~ */ GOTO 31
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22292 /* ~That would make sense. Can you tell me anything of the barbarian threat?~ */ GOTO 15
  IF ~~ THEN REPLY #22298 /* ~Hmmm. I must take my leave now, Tybald.~ */ EXIT
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #22299 /* ~Well, I... well, I had assumed as much. Why else would he be here?~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22300 /* ~Hmmm. I don't know. What can you tell me of the barbarian threat?~ */ GOTO 15
  IF ~~ THEN REPLY #22301 /* ~A good question... one I should ask Baldemar. I must take my leave now, Tybald.~ */ EXIT
END

IF ~~ THEN BEGIN 32 // from: 28.2
  SAY #22302 /* ~An *assassin*? Baldemar would not be such a fool... no, of course he would. May the gods have mercy on us.~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22304 /* ~What can you tell me of the barbarian threat?~ */ GOTO 15
  IF ~~ THEN REPLY #22305 /* ~Mercy on us all, Tybald. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Tybald_Pissed","GLOBAL",0)
~ THEN BEGIN 33 // from:
  SAY #22306 /* ~Ah... if it isn't you again. What do you want this time?~ */
  IF ~  Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #22307 /* ~Tybald, I come with grave news... your son has fallen into the town well, and he needs your help.~ */ GOTO 4
  IF ~  Global("Know_Hailee","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
Global("Hailee_Home","GLOBAL",0)
~ THEN REPLY #22192 /* ~I came across Hailee at the town well.~ */ GOTO 6
  IF ~  Global("Know_Hailee","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
GlobalGT("Hailee_Home","GLOBAL",0)
~ THEN REPLY #22192 /* ~I came across Hailee at the town well.~ */ GOTO 39
  IF ~  Global("Know_Ambere","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
!GlobalGT("Ambere_Family","GLOBAL",1)
~ THEN REPLY #22310 /* ~I've... met... your wife.~ */ GOTO 9
  IF ~  GlobalGT("Ambere_Family","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #22312 /* ~I spoke to your wife at the inn.~ */ GOTO 10
  IF ~  Global("Know_Ambere","GLOBAL",1)
Global("Know_Hailee","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
Global("Tybald_Work","GLOBAL",1)
GlobalLT("Quinn_Tybald","GLOBAL",2)
~ THEN REPLY #22313 /* ~I wanted to talk to you about your wife and daughter.~ */ GOTO 34
  IF ~  !Global("Hailee_Joke","GLOBAL",1)
Global("Tybald_Work","GLOBAL",1)
Global("Quinn_Tybald","GLOBAL",1)
~ THEN REPLY #22314 /* ~I wanted to talk to you about your work... and possibly moving south.~ */ GOTO 36
  IF ~  Global("Tybald_Work","GLOBAL",0)
!Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #3153 /* ~What is this place?~ */ GOTO 17
  IF ~  Global("Tybald_Work","GLOBAL",1)
!Global("Hailee_Joke","GLOBAL",1)
~ THEN REPLY #22317 /* ~What is this place again?~ */ GOTO 17
  IF ~~ THEN REPLY #3151 /* ~Nothing this day. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 34 // from: 33.5
  SAY #22319 /* ~Eh... what about them?~ */
  IF ~~ THEN REPLY #22320 /* ~It is obvious your family is troubled, Tybald. Your work eats much of your time with little gain, and your daughter and wife suffer from your lack of fortune and neglect.~ */ GOTO 35
  IF ~~ THEN REPLY #22321 /* ~Never mind, I misspoke. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #22323 /* ~My work and my family is *my* business, Southerner. Now, if you have no further preaching for me, then leave.~ */
  IF ~  Global("Quinn_Tybald","GLOBAL",1)
~ THEN REPLY #22324 /* ~I'm not here to preach, but to offer a possible solution. You labor here under Baldemar's thumb, but perhaps there are opportunities elsewhere...~ */ GOTO 36
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22325 /* ~I was hoping I could speak to you about the barbarian threat.~ */ GOTO 15
  IF ~~ THEN REPLY #22327 /* ~Very well, then. I shall take my leave.~ */ EXIT
END

IF ~~ THEN BEGIN 36 // from: 33.6 35.0
  SAY #22330 /* ~Eh? What do you mean?~ */
  IF ~~ THEN REPLY #22331 /* ~I spoke to the priest of Waukeen, Quinn Silverfinger. He said there's an opportunity for a skilled cooper in Targos.~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #22332 /* ~Targos? But... I have heard of no such...~ */
  IF ~~ THEN REPLY #22334 /* ~All the caravan masters that come to Lonelywood speak to Baldemar first, Tybald—it is not surprising that you had not heard of this.~ */ DO ~SetGlobal("Quinn_Tybald","GLOBAL",2)
AddXP2DA("Level_6_Average")
DisplayStringNoNameDlg(Myself,18511)
AddJournalEntry(34111,QUEST_DONE)
EraseJournalEntry(34112)
~ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #22335 /* ~I... thank you, Southerner. I... will look into it at once... should the roads become free of the barbarians, I shall take my business and my family south.~ */
  IF ~~ THEN REPLY #22336 /* ~I will see to the barbarians, Tybald. Good fortunes.~ */ EXIT
END

IF ~~ THEN BEGIN 39 // from: 3.4 12.3 16.3 33.2
  SAY #22339 /* ~Ah, my daughter... she's been acting strange lately.~ */
  IF ~  Global("Hailee_Home","GLOBAL",1)
~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 41
  IF ~  Global("Hailee_Home","GLOBAL",2)
~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 40
  IF ~  Global("Hailee_Home","GLOBAL",3)
~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 42
  IF ~  Global("Hailee_Home","GLOBAL",4)
~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 45
  IF ~  GlobalGT("Hailee_Home","GLOBAL",4)
~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 44
END

IF ~~ THEN BEGIN 40 // from: 39.1
  SAY #22350 /* ~She keeps singing this odd little song over and over—and she keeps asking me to go fishing with her... well, no matter, it's good to have her in the house.~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22351 /* ~Hmmm. Can you tell me anything about the barbarian threat?~ */ GOTO 15
  IF ~~ THEN REPLY #22354 /* ~Pleased to hear it. Farewell, Tybald.~ */ EXIT
END

IF ~~ THEN BEGIN 41 // from: 39.0
  SAY #22355 /* ~She keeps talking about bears, and she's so scared she won't go outside... well, no matter, it's good to have her in the house.~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22360 /* ~Hmmm. Can you tell me anything about the barbarian threat?~ */ GOTO 15
  IF ~~ THEN REPLY #22362 /* ~Well, the world's a frightening place. Farewell, Tybald.~ */ EXIT
END

IF ~~ THEN BEGIN 42 // from: 39.2
  SAY #22364 /* ~She's been watching me like a wolf watches its young—whenever I ask her about it, she says, "I'm keeping the barbarians away." Well, no matter, it's good to have her in the house.~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22351 /* ~Hmmm. Can you tell me anything about the barbarian threat?~ */ GOTO 15
  IF ~~ THEN REPLY #22368 /* ~Pleased to hear it. Farewell, Tybald.~ */ EXIT
END

IF ~~ THEN BEGIN 43 // from: 9.2
  SAY #22369 /* ~Wh—?! You filthy *dog*! I'll not suffer such words from a Southerner such as you—~ */
  IF ~~ THEN REPLY #22370 /* ~You should respect Southerners, for your wife has likely shared herself with many of them.~ */ GOTO 14
  IF ~~ THEN REPLY #22175 /* ~Watch your tongue, Tybald, or I will sever it.~ */ GOTO 14
END

IF ~~ THEN BEGIN 44 // from: 39.4
  SAY #22372 /* ~Well, she's so scared she won't go outside... still, it's good to have her in the house and not wandering around.~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22351 /* ~Hmmm. Can you tell me anything about the barbarian threat?~ */ GOTO 15
  IF ~~ THEN REPLY #22362 /* ~Well, the world's a frightening place. Farewell, Tybald.~ */ EXIT
END

IF ~~ THEN BEGIN 45 // from: 39.3
  SAY #22375 /* ~Well, she's been so happy lately and more than content to stay around the house... it's a load off my mind to have her under the roof for once.~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #22351 /* ~Hmmm. Can you tell me anything about the barbarian threat?~ */ GOTO 15
  IF ~~ THEN REPLY #22354 /* ~Pleased to hear it. Farewell, Tybald.~ */ EXIT
END
