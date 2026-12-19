// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHCAB25.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHCAB25~

IF ~  Global("OHH_cabrina25","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #85196 /* ~Hello there, Hexxat, my darling.~ [OH85196] */
  IF ~~ THEN REPLY #85197 /* ~Cabrina. What are you doing here?~ */ GOTO 1
  IF ~~ THEN REPLY #85198 /* ~You again? I thought we were finished with you.~ */ EXTERN ~HEXXA25J~ 131
  IF ~~ THEN REPLY #85199 /* ~Whatever L wants from Hexxat, he can forget it. She's done with him. Begone.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #85201 /* ~I bring word from L.~ [OH85201] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 131
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #85202 /* ~You know less about our friend Hexxat than you think, <CHARNAME>. It was she who contacted him.~ [OH85202] */
  IF ~~ THEN REPLY #85203 /* ~Hexxat, is this true?~ */ EXTERN ~HEXXA25J~ 131
  IF ~~ THEN REPLY #81057 /* ~What? Why?~ */ GOTO 11
  IF ~~ THEN REPLY #85204 /* ~You lie. Hexxat would never do that. Tell her, Hexxat.~ */ EXTERN ~HEXXA25J~ 131
END

IF ~~ THEN BEGIN 3 // from:
  SAY #85205 /* ~Don't be so quick to dismiss the possibility. That idea is not without appeal.~ [OH85205] */
  IF ~~ THEN REPLY #85206 /* ~For you, perhaps. Hexxat is choosy about the company she keeps.~ */ GOTO 4
  IF ~~ THEN REPLY #85207 /* ~Skip the flirting and get to the point.~ */ GOTO 7
  IF ~~ THEN REPLY #85208 /* ~I'll not dismiss any possibility. I will, however, dismiss you.~ */ EXTERN ~HEXXA25J~ 131
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #85209 /* ~Not that choosy, I think. She tolerates you, after all.~ [OH85209] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 131
END

IF ~~ THEN BEGIN 5 // from: 7.1
  SAY #85211 /* ~You have no idea who—or what—you're dealing with here, <CHARNAME>.~ [OH85211] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 129
END

IF ~~ THEN BEGIN 6 // from: 7.0
  SAY #85213 /* ~If you insist.~ [OH85213] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 130
END

IF ~~ THEN BEGIN 7 // from: 3.1
  SAY #85226 /* ~I think your friend is jealous of our... special relationship, Hexxat.~ [OH85226] */
  IF ~~ THEN REPLY #85227 /* ~Jealous? You misunderstand the nature of my and Hexxat's relationship, Cabrina.~ */ GOTO 6
  IF ~~ THEN REPLY #85228 /* ~Yes. And Hexxat's jealous of my special relationship with the steak I ate for dinner.~ */ GOTO 5
  IF ~~ THEN REPLY #85229 /* ~Jealous, no. Merely professional—something L doesn't require of his messengers.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #85230 /* ~You impugn my professional honor. I'd have your head if I cared one whit for your opinion.~ [OH85230] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 136
END

IF ~~ THEN BEGIN 9 // from:
  SAY #85232 /* ~I do indeed.~ [OH85232] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #85233 /* ~He received your message... and is willing to forgive its tone if you do him this final favor.~ [OH85233] */
  IF ~~ THEN REPLY #85234 /* ~Message? What message is this?~ */ GOTO 11
  IF ~~ THEN REPLY #85235 /* ~Whatever he wants, this is the last one, right? For real this time, no sudden "I have altered the deal" changes after the fact?~ */ GOTO 25
  IF ~~ THEN REPLY #85236 /* ~And if she won't do this final favor?~ */ GOTO 27
END

IF ~~ THEN BEGIN 11 // from: 2.1 10.0
  SAY #85237 /* ~She didn't tell you? Now that is interesting...~ [OH85237] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 137
END

IF ~~ THEN BEGIN 12 // from:
  SAY #85239 /* ~You asked a lot, but so does he. He will give you what you want—if you do the same for him.~ [OH85239] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 138
END

IF ~~ THEN BEGIN 13 // from:
  SAY #85241 /* ~This assignment is more in the nature of a delivery. Observe, the former Casque of Dragomir. L has... modified... the magic surrounding this item.~ [OH85241] */
  IF ~~ THEN REPLY #85242 /* ~That looks familiar.~ */ GOTO 14
  IF ~~ THEN REPLY #85243 /* ~Hey, didn't we take pieces of that from three different crypts?~ */ EXTERN ~HEXXA25J~ 139
  IF ~~ THEN REPLY #85244 /* ~A delivery? I thought that was your job.~ */ GOTO 29
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #85245 /* ~It should—you helped acquire its various components, after all.~ [OH85245] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 139
END

IF ~~ THEN BEGIN 15 // from:
  SAY #85247 /* ~Into an item of supreme power. One that can tame even the most ferocious and rebellious of creatures, or so I'm told. Perhaps you'd like to try it on, Hexxat?~ [OH85247] */
  IF ~~ THEN REPLY #85248 /* ~What would L have us do with it?~ */ GOTO 19
  IF ~~ THEN REPLY #85249 /* ~How could you suggest that, knowing what she endured in Dragomir's Tomb?~ */ GOTO 16
  IF ~~ THEN REPLY #85250 /* ~That's it. Die, cow!~ */ GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #85251 /* ~Perhaps she developed a taste for bondage while there. Stranger things have happened.~ [OH85251] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 140
END

IF ~~ THEN BEGIN 17 // from:
  SAY #85253 /* ~You'll note that's not a denial, <CHARNAME>. As to where it must go...~ [OH85253] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 15.2
  SAY #85254 /* ~After you, you mangy cur!~ [OH85254] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabrina25","GLOBAL",-1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 15.0 17.0
  SAY #85255 /* ~L has professional relationships with a wide variety of... people. Rogues, scoundrels, thieves... vampires...~ [OH85255] */
  IF ~  !IsValidForPartyDialogue("NEERA")
~ THEN REPLY #85256 /* ~And...?~ */ EXTERN ~HEXXA25J~ 141
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #85256 /* ~And...?~ */ EXTERN ~NEERA25J~ 11
END

IF ~~ THEN BEGIN 20 // from:
  SAY #85259 /* ~A good guess, Hexxat—a remarkably good guess. Yes, L does count liches among those who serve him—though he counts one less than usual of late.~ [OH85259] */
  IF ~~ THEN REPLY #85260 /* ~L wants this lich dealt with.~ */ GOTO 21
  IF ~~ THEN REPLY #85261 /* ~That's a shame. Truly.~ */ GOTO 21
  IF ~~ THEN REPLY #85262 /* ~So we slay this lich, and Hexxat is free from L's service?~ */ GOTO 30
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.1 30.0
  SAY #85263 /* ~He would see this item placed upon the lich's brow.~ [OH85263] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 142
END

IF ~~ THEN BEGIN 22 // from:
  SAY #85265 /* ~It's within his power.~ [OH85265] */
  IF ~~ THEN REPLY #85266 /* ~What have you asked for, Hexxat?~ */ GOTO 23
  IF ~~ THEN REPLY #85267 /* ~That doesn't answer the question.~ */ EXTERN ~HEXXA25J~ 148
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #85268 /* ~That's what I'd like to know—that and how you got a message to him without going through me. I thought we had an understanding.~ [OH85268] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 143
END

IF ~~ THEN BEGIN 24 // from:
  SAY #85270 /* ~Take it, then. The item is attuned to the lich already—it will let you tombwalk to the creature's lair. Farewell. You've undercut my relationship with L, but I can't bring myself to be angry with you.~ [OH85270] */
  IF ~~ THEN DO ~GiveItemCreate("OHHPRISN","HEXXAT",0,0,0)
AddJournalEntry(85290,QUEST)
AddJournalEntry(85289,INFO)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 10.1
  SAY #85271 /* ~I'm as close to L as anyone can be, but I do not know his whims. If you've a problem with his treatment of Hexxat in the past, I suggest you take it up with him.~ [OH85271] */
  IF ~~ THEN REPLY #85272 /* ~All right, where can I find him?~ */ EXTERN ~HEXXA25J~ 144
  IF ~~ THEN REPLY #85273 /* ~Seriously?~ */ GOTO 32
  IF ~~ THEN REPLY #85274 /* ~Gladly. When does his schedule have an opening?~ */ EXTERN ~HEXXA25J~ 144
END

IF ~~ THEN BEGIN 26 // from:
  SAY #85276 /* ~You'll need this.~ [OH85276] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 139
END

IF ~~ THEN BEGIN 27 // from: 10.2
  SAY #85277 /* ~She will. First, last, and always, Hexxat is a professional. She'll do anything if the price is right. Isn't that so, Hexxat?~ [OH85277] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 145
END

IF ~~ THEN BEGIN 28 // from:
  SAY #85279 /* ~He says that it is within his power.~ [OH85279] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 146
END

IF ~~ THEN BEGIN 29 // from: 13.2
  SAY #85281 /* ~Only when the delivery's not dangerous.~ [OH85281] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 147
END

IF ~~ THEN BEGIN 30 // from: 20.2
  SAY #85283 /* ~Slay it? No. Korkorran is still of value.~ [OH85283] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 31 // from:
  SAY #85285 /* ~The helm is attuned to the lich—it will let you tombwalk to the creature's lair. Farewell, Hexxat.~ [OH85285] */
  IF ~~ THEN DO ~GiveItemCreate("OHHPRISN","HEXXAT",0,0,0)
AddJournalEntry(85290,QUEST)
AddJournalEntry(85289,INFO)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 25.1
  SAY #85286 /* ~No, of course not. You don't really believe he'd care what you think, do you?~ [OH85286] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 147
END

IF ~  Global("OHH_final","GLOBAL",1)
~ THEN BEGIN 33 // from:
  SAY #86156 /* ~Good morrow to you, Hexxat, my ebon dove. It warms my heart to see you. And... other things.~ [OH86156] */
  IF ~~ THEN REPLY #86162 /* ~Savor the sight of her, Cabrina. Once Hexxat's business with L is done, you'll not see her again.~ */ GOTO 35
  IF ~~ THEN REPLY #86163 /* ~A fine jest. Your blood is colder than anything running through Hexxat's veins.~ */ GOTO 35
  IF ~~ THEN REPLY #86164 /* ~Perhaps you're running a fever. I'd be more than happy to cool you down.~ */ EXTERN ~HEXXA25J~ 264
END

IF ~~ THEN BEGIN 34 // from:
  SAY #86157 /* ~He is.~ [OH86157] */
  IF ~~ THEN DO ~SetGlobal("OHH_final","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 33.0 33.1
  SAY #86158 /* ~Oh, you're still here? I was sure Hexxat would have made a midnight snack of you by now—I can see no other reason for tolerating your presence.~ [OH86158] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 265
END

IF ~~ THEN BEGIN 36 // from:
  SAY #86159 /* ~And such lovely skin it is. I suppose I owe <PRO_HIMHER> my gratitude.~ [OH86159] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 264
END

IF ~  Global("OHH_final","GLOBAL",3)
~ THEN BEGIN 37 // from:
  SAY #86165 /* ~And he is here. Or at least a recaptured vessel that he speaks through is here.~ [OH86165] */
  IF ~~ THEN DO ~SetGlobal("OHH_final","GLOBAL",4)
~ EXTERN ~HEXXA25J~ 266
END

IF ~~ THEN BEGIN 38 // from:
  SAY #86168 /* ~I have, master. Unfortunately, I could not convince her to come alone.~ [OH86168] */
  IF ~~ THEN REPLY #86169 /* ~Korkorran is your master?~ */ EXTERN ~HEXXA25J~ 267
  IF ~~ THEN REPLY #86170 /* ~We've been working for Korkorran all this time? That—makes no sense whatsoever.~ */ EXTERN ~HEXXA25J~ 267
  IF ~~ THEN REPLY #86171 /* ~You deliver us to the lich Korkorran? What treachery is this?~ */ EXTERN ~HEXXA25J~ 267
END

IF ~~ THEN BEGIN 39 // from:
  SAY #86281 /* ~I doubt you'll get what you're after speaking to her thus, <CHARNAME>.~ [OH86281] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 300
END

IF ~~ THEN BEGIN 40 // from:
  SAY #86282 /* ~You may see me again—when your friend here starts to bore you.~ [OH86282] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabkorkleave","GLOBAL",1)
~ EXIT
END

IF ~  Global("OHH_hexxatmortal","GLOBAL",2)
~ THEN BEGIN 41 // from:
  SAY #86288 /* ~What a waste.~ [OH86288] */
  IF ~~ THEN REPLY #86362 /* ~It was what she wanted.~ */ DO ~SetGlobal("OHH_hexxatmortal","GLOBAL",3)
~ GOTO 43
  IF ~~ THEN REPLY #86363 /* ~For once, we agree.~ */ DO ~SetGlobal("OHH_hexxatmortal","GLOBAL",3)
~ EXTERN ~OHHKORK~ 64
  IF ~~ THEN REPLY #86364 /* ~Shut your mouth, harlot.~ */ DO ~SetGlobal("OHH_hexxatmortal","GLOBAL",3)
~ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.2
  SAY #86289 /* ~What—?~ [OH86289] */
  IF ~~ THEN EXTERN ~OHHKORK~ 63
END

IF ~~ THEN BEGIN 43 // from: 41.0
  SAY #86293 /* ~She was good at getting that.~ [OH86293] */
  IF ~~ THEN EXTERN ~OHHKORK~ 64
END
