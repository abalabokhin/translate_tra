// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRLEMP.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRLEMP~

IF ~  Global("ohr_lemp_moves","locals",1)
~ THEN BEGIN 0 // from:
  SAY #82226 /* ~Meems! Gots visitors for ye!~ [OH82226] */
  IF ~~ THEN DO ~SetGlobal("ohr_lemp_moves","locals",2)
~ EXTERN ~OHRMEEMS~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82241 /* ~We're under attack! Get Meems to safety!~ [OH82241] */
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~  Global("ohr_lemp_moves","locals",0)
~ THEN BEGIN 2 // from:
  SAY #82144 /* ~Stop where ya stand! Come no further.~ [OH82144] */
  IF ~~ THEN REPLY #82145 /* ~As you wish.~ */ GOTO 3
  IF ~~ THEN REPLY #82146 /* ~Or what?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0 5.0
  SAY #82147 /* ~Who're you, then? What's yer business here?~ [OH82147] */
  IF ~~ THEN REPLY #82148 /* ~I seek Alorgoth.~ */ GOTO 8
  IF ~~ THEN REPLY #82149 /* ~I found the map to this place in the pockets of a man who tried to kill a friend.~ */ GOTO 4
  IF ~~ THEN REPLY #82152 /* ~My business here is none of your concern.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #82153 /* ~Oh, aye? And who was this assassin?~ [OH82153] */
  IF ~~ THEN REPLY #82155 /* ~He was a member of the Dark Moon order.~ */ GOTO 13
  IF ~~ THEN REPLY #82156 /* ~Who are you?~ */ GOTO 15
  IF ~~ THEN REPLY #82157 /* ~You're wasting my time, dwarf. Stand aside while you're still able to stand at all.~ */ GOTO 18
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #97297 /* ~Or bad things'll happen.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 3.2
  SAY #82158 /* ~Try again. That's just the kind o' response that guarantees my concern.~ [OH82158] */
  IF ~~ THEN REPLY #82159 /* ~I found a map to this place. Looked like there might be treasure at the end of it. You can't fault me for seeking my fortune. ~ */ GOTO 19
  IF ~~ THEN REPLY #82160 /* ~I'm looking for a man named Alorgoth.~ */ GOTO 8
  IF ~~ THEN REPLY #82161 /* ~I've a response you'll find much more concerning, if you really want it.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #82162 /* ~I'll shove yer response down yer bloody throat, ya filth!~ [OH82162] */
  IF ~~ THEN DO ~AddJournalEntry(93940,INFO)
SetGlobal("ohr_dwarves_hostile_lemp","oh4200",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.0 6.1 27.0
  SAY #82163 /* ~Then die like a dog, ya Sharran scoundrel!~ [OH82163] */
  IF ~~ THEN REPLY #82164 /* ~I'm here to kill him!~ */ GOTO 9
  IF ~~ THEN REPLY #82166 /* ~You call me Sharran? I think you've mistaken me for someone else, friend.~ */ GOTO 9
  IF ~~ THEN REPLY #82167 /* ~You first, dwarf.~ */ GOTO 14
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1
  SAY #82169 /* ~What's this ya say now?~ [OH82169] */
  IF ~~ THEN REPLY #82170 /* ~Alorgoth has blood on his hands. I would avenge those he's wronged. Is he here?~ */ GOTO 10
  IF ~~ THEN REPLY #82171 /* ~I've no love of Shar, or any of those who follow her.~ */ GOTO 12
  IF ~~ THEN REPLY #82172 /* ~My only interest in the Dark Moon order is seeing it destroyed and its leader torn limb from bloody limb.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0 11.0 12.0 13.0 17.0 21.0 25.0 26.0 29.0
  SAY #82173 /* ~Follow me.~ [OH82173] */
  IF ~~ THEN DO ~AddJournalEntry(93941,INFO)
SetGlobal("ohr_lemp_moves","locals",1)
StartCutSceneMode()
StartCutScene("ohrcut17")
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.2
  SAY #82174 /* ~Well, hell, <PRO_SIRMAAM>, why didn't ya say as much sooner?~ [OH82174] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 12 // from: 9.1
  SAY #82175 /* ~You don't say? Huh.~ [OH82175] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 13 // from: 4.0 15.0 24.1
  SAY #82176 /* ~A follower of Shar tried t' kill yer friend, ye say? Very interestin'.~ [OH82176] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 14 // from: 8.2
  SAY #82177 /* ~Die!~ [OH82177] */
  IF ~~ THEN DO ~AddJournalEntry(93940,INFO)
SetGlobal("ohr_dwarves_hostile_lemp","oh4200",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 4.1
  SAY #82178 /* ~M'name's Lemp Coldhearth, and I'll thank ye to answer me question.~ [OH82178] */
  IF ~~ THEN REPLY #82179 /* ~Good <DAYNIGHTALL> to you, Master Coldhearth. I am <CHARNAME>. The assassin was a member of the Dark Moon order, sent to kill my friend Rasaad.~ */ GOTO 13
  IF ~~ THEN REPLY #82180 /* ~I'd say it's a pleasure to make your acquaintance, but it really isn't. The would-be killer was a member of the Dark Moon order. I slew him. Now let me pass or you'll get the same.~ */ GOTO 17
  IF ~~ THEN REPLY #82181 /* ~You can call me <CHARNAME>. No thanks are necessary, as I'll not be answering.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.2
  SAY #82182 /* ~If ya won't be answerin', I guess you'll just have to get on with the dyin'!~ [OH82182] */
  IF ~~ THEN DO ~AddJournalEntry(93940,INFO)
SetGlobal("ohr_dwarves_hostile_lemp","oh4200",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #82183 /* ~You say ya killed a Sharran? I like the sound o' that.~ [OH82183] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 18 // from: 4.2
  SAY #82184 /* ~Big words, <PRO_RACE>. Let's see ye back 'em up!~ [OH82184] */
  IF ~~ THEN DO ~AddJournalEntry(93940,INFO)
SetGlobal("ohr_dwarves_hostile_lemp","oh4200",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 6.0
  SAY #82185 /* ~There's no fortune in Deepstone, <PRO_SIRMAAM>. Not anymore. Be on yer way.~ [OH82185] */
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82186 /* ~As you wish.~ */ EXTERN ~RASAA25J~ 228
  IF ~~ THEN REPLY #82187 /* ~What happened? Does this have something to do with Alorgoth or the worshippers of Shar?~ */ GOTO 23
  IF ~~ THEN REPLY #82188 /* ~I will, when you're out of mine.~ */ GOTO 22
END

IF ~~ THEN BEGIN 20 // from:
  SAY #82190 /* ~It's the Dark Moon's head ye're seekin' then?~ [OH82190] */
  IF ~~ THEN EXTERN ~RASAA25J~ 229
END

IF ~~ THEN BEGIN 21 // from:
  SAY #82192 /* ~Now THAT, I find very interestin'.~ [OH82192] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 22 // from: 19.2
  SAY #82193 /* ~I'd say ye'd be waitin' awhile then... but it wouldn't be true!~ [OH82193] */
  IF ~~ THEN DO ~AddJournalEntry(93940,INFO)
SetGlobal("ohr_dwarves_hostile_lemp","oh4200",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 19.1
  SAY #82194 /* ~What makes ye think that?~ [OH82194] */
  IF ~~ THEN REPLY #82195 /* ~We seek a man named Alorgoth.~ */ GOTO 27
  IF ~~ THEN REPLY #82196 /* ~The map I told you about. It was found on the body of a Sharran assassin.~ */ GOTO 24
  IF ~~ THEN REPLY #82197 /* ~That doesn't matter. Is it true?~ */ GOTO 28
END

IF ~~ THEN BEGIN 24 // from: 23.1
  SAY #82198 /* ~His body, ye say?~ [OH82198] */
  IF ~~ THEN REPLY #82199 /* ~Regrettably, yes. He left us little choice.~ */ GOTO 26
  IF ~~ THEN REPLY #82200 /* ~He was sent to kill a friend. It was him or us.~ */ GOTO 13
  IF ~~ THEN REPLY #82201 /* ~Only a fool would let an enemy live.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.2
  SAY #82202 /* ~The Sharran was an enemy, ye say? Interestin'.~ [OH82202] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 26 // from: 24.0
  SAY #82203 /* ~A dead Sharran's no bad thing in my eyes, <PRO_SIRMAAM>.~ [OH82203] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 27 // from: 23.0
  SAY #82204 /* ~Ye're lookin' for the Dark Moon's leader?~ [OH82204] */
  IF ~~ THEN REPLY #82205 /* ~I do.~ */ GOTO 8
END

IF ~~ THEN BEGIN 28 // from: 23.2
  SAY #82206 /* ~An' if it is?~ [OH82206] */
  IF ~~ THEN REPLY #82207 /* ~Then I believe we've a common enemy in the Dark Moon order.~ */ GOTO 29
  IF ~~ THEN REPLY #82208 /* ~Answer my question, dwarf.~ */ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #82209 /* ~Ye may be right at that.~ [OH82209] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 30 // from: 28.1
  SAY #82210 /* ~Here's my answer, ye bloody <PRO_RACE>!~ [OH82210] */
  IF ~~ THEN DO ~AddJournalEntry(93940,INFO)
SetGlobal("ohr_dwarves_hostile_lemp","oh4200",1)
Enemy()
~ EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,1)
~ THEN BEGIN 31 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,2)
~ THEN BEGIN 32 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,3)
~ THEN BEGIN 33 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,4)
~ THEN BEGIN 34 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
RandomNum(10,5)
~ THEN BEGIN 35 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
OR(2)
RandomNum(10,6)
RandomNum(10,7)
~ THEN BEGIN 36 // from:
  SAY #84593 /* ~You must rid Deepstone of the Dark Moon.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,8)
~ THEN BEGIN 37 // from:
  SAY #84595 /* ~What're you standin' round here for, then? Git to the mountain and finish the bloody job!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,9)
~ THEN BEGIN 38 // from:
  SAY #84596 /* ~The Sharrans have no idea what's coming for them.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
GlobalGT("ohr_dwarves_freed","global",0)
RandomNum(10,10)
~ THEN BEGIN 39 // from:
  SAY #84597 /* ~Deepstone will have its revenge on the servants of Shar.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,6)
~ THEN BEGIN 40 // from:
  SAY #84588 /* ~Ah! Damn my hands. This is no life for a dwarf—or anyone, come to think of it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,7)
~ THEN BEGIN 41 // from:
  SAY #84589 /* ~Brightaxe willing, these Sharrans will pay for this indignity.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,8)
~ THEN BEGIN 42 // from:
  SAY #84590 /* ~Sharindlar preserve us from this nightmare.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,9)
~ THEN BEGIN 43 // from:
  SAY #84591 /* ~Ah, quit yer whingin', y'lazy kids. We did worse'n this in my day, an' never did're elders hear us complain about it.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalLT("OHR_FINALE","GLOBAL",24)
Global("ohr_dwarves_freed","global",0)
RandomNum(10,10)
~ THEN BEGIN 44 // from:
  SAY #84592 /* ~Every dwarf has his day. Remember: Every dwarf has his day...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,1)
~ THEN BEGIN 45 // from:
  SAY #84598 /* ~Cheers for <CHARNAME>!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,2)
~ THEN BEGIN 46 // from:
  SAY #84599 /* ~<CHARNAME>! Huzzah!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,3)
~ THEN BEGIN 47 // from:
  SAY #84600 /* ~Deepstone has crushed the defilers!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,4)
~ THEN BEGIN 48 // from:
  SAY #84601 /* ~The day belongs to Deepstone!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,5)
~ THEN BEGIN 49 // from:
  SAY #84602 /* ~This is so great.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_dwarves_hostile","global",0)
GlobalGT("OHR_FINALE","GLOBAL",23)
RandomNum(6,6)
~ THEN BEGIN 50 // from:
  SAY #84603 /* ~Well done, <CHARNAME>. Deepstone is forever in your debt.~ */
  IF ~~ THEN EXIT
END
