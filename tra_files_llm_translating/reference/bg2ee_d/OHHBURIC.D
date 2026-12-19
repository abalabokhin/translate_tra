// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHBURIC.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHBURIC~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #81074 /* ~On your guard, <PRO_RACE>!~ */
  IF ~~ THEN REPLY #81075 /* ~I've no wish to fight you.~ */ GOTO 1
  IF ~~ THEN REPLY #81076 /* ~I've been on my guard ever since I arrived in this gods-forsaken place. Who the hell are you?~ */ GOTO 1
  IF ~~ THEN REPLY #81077 /* ~I'm always on my guard. Who are you?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #81078 /* ~You stand before Burich the Unyielding.~ */
  IF ~~ THEN REPLY #81079 /* ~I am <CHARNAME>. It's an honor to make your acquaintance, Burich. ~ */ GOTO 2
  IF ~~ THEN REPLY #81080 /* ~Yes... I could kneel before you, if it'd make you more comfortable...~ */ GOTO 2
  IF ~~ THEN REPLY #81081 /* ~The Unyielding, you say? I would test that epithet.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #81082 /* ~Spare me the pleasantries, <PRO_RACE>. Prepare for battle.~ */
  IF ~~ THEN REPLY #81083 /* ~I have no wish to fight you, Burich.~ */ GOTO 5
  IF ~~ THEN REPLY #81084 /* ~If by "battle" you actually mean "to run," rest assured, I am fully prepared.~ */ GOTO 3
  IF ~~ THEN REPLY #81085 /* ~No preparations needed. I'm always ready for battle.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #81086 /* ~Go where you will. You'll find there's no escape from this place—not even death.~ */
  IF ~~ THEN REPLY #81087 /* ~I don't want to fight.~ */ GOTO 5
  IF ~~ THEN REPLY #81088 /* ~No way out? What the hell was the architect's problem with exits?~ */ GOTO 4
  IF ~~ THEN REPLY #81089 /* ~Whose death, wraith? Yours or mine?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.2 2.2 3.1 3.2 5.2 8.2 9.2 10.0 12.3 14.3 16.2 17.2
  SAY #81090 /* ~We will haunt this place together, <PRO_RACE>!~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0
  SAY #81091 /* ~Then you've got a problem, for my orders are clear.~ */
  IF ~~ THEN REPLY #81092 /* ~Who gave you the orders?~ */ GOTO 6
  IF ~~ THEN REPLY #81093 /* ~I've come to give you new orders.~ */ GOTO 7
  IF ~~ THEN REPLY #81094 /* ~Your orders mean nothing to me.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #81095 /* ~I—don't recall. It's all a little foggy...~ */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #81097 /* ~Then how can you be sure you remember them accurately?~ */ GOTO 10
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #81097 /* ~Then how can you be sure you remember them accurately?~ */ GOTO 14
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #81098 /* ~All right then, forget the orders a moment and tell me this: Do you want to fight me?~ */ GOTO 42
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #81098 /* ~All right then, forget the orders a moment and tell me this: Do you want to fight me?~ */ GOTO 16
  IF ~~ THEN REPLY #81099 /* ~You follow orders you don't even remember getting, from someone lost in the veil of time? Don't tell me you find this worthy of a man of your character and talents.~ */ GOTO 19
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #81100 /* ~You what?~ */
  IF ~~ THEN REPLY #81101 /* ~I have new orders for you. You are to allow me full access to the tomb and ensure that I'm not bothered during my exploration.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #81102 /* ~You would command Burich the Unyielding? On whose authority?~ */
  IF ~~ THEN REPLY #81103 /* ~I represent the Athkatla Civic Authority. The new civil accord cedes control and maintenance of all burial properties to us.~ */ GOTO 12
  IF ~~ THEN REPLY #81104 /* ~Why Dragomir's, of course. Who else?~ */ GOTO 9
  IF ~~ THEN REPLY #81105 /* ~On <CHARNAME>'s authority. I need no other.~ */ GOTO 4
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #81106 /* ~You say you serve Dragomir?~ */
  IF ~~ THEN REPLY #81107 /* ~I do.~ */ GOTO 11
  IF ~~ THEN REPLY #81108 /* ~I just said I did. Is there an echo in here?~ */ GOTO 11
  IF ~~ THEN REPLY #81109 /* ~I'll serve him your head on a platter!~ */ GOTO 4
END

IF ~~ THEN BEGIN 10 // from: 6.0
  SAY #83844 /* ~You're trying to confuse me. It won't work.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 11 // from: 9.0 9.1
  SAY #81111 /* ~Then die!~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.0
  SAY #81112 /* ~I know nothing of this accord or your authority.~ */
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #81113 /* ~Well, how do you suggest we deal with this?~ */ GOTO 13
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #81113 /* ~Well, how do you suggest we deal with this?~ */ GOTO 16
  IF ~~ THEN REPLY #81114 /* ~A lot of ghosts say that. You people really should pay more attention to community affairs. Now then: I'm told there's great treasure here. Where is it?~ */ GOTO 43
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #81115 /* ~Your ignorance is of no concern to me.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #81115 /* ~Your ignorance is of no concern to me.~ */ GOTO 19
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #81116 /* ~I'll deal with it and you both precisely the same way.~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 6.1
  SAY #81117 /* ~In truth, I cannot. I know only that this is what I've always done.~ */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #81118 /* ~And is it what you want to do?~ */ GOTO 15
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #81118 /* ~And is it what you want to do?~ */ GOTO 16
  IF ~~ THEN REPLY #81119 /* ~You've always attacked visitors? Always, without exception? Are you sure?~ */ GOTO 28
  IF ~~ THEN REPLY #81120 /* ~Make a move on me and it'll be your last.~ */ GOTO 4
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #81121 /* ~I believe it is, yes. Now you will join me in death!~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 6.3 12.1 14.1
  SAY #81122 /* ~It has been a while since I crushed an interloper's skull...~ */
  IF ~~ THEN REPLY #81123 /* ~But why are you crushing the skulls? Because you want to, or because you believe it is your duty?~ */ GOTO 19
  IF ~~ THEN REPLY #81124 /* ~I understand. Skills get rusty after a while. How long have you been here?~ */ GOTO 17
  IF ~~ THEN REPLY #81125 /* ~Let's waste no more time.~ */ GOTO 4
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #81126 /* ~There's no way to judge the passage of time down here. It's been years, at least, maybe decades since the fall of Dragomir the Red.~ */
  IF ~~ THEN REPLY #81127 /* ~You were a servant of his?~ */ GOTO 19
  IF ~~ THEN REPLY #81128 /* ~And you've been here all that time?~ */ GOTO 18
  IF ~~ THEN REPLY #81130 /* ~Well, however long it is, your time here nears an end.~ */ GOTO 4
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #81131 /* ~Aye.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 6.4 12.4 16.0 17.0 18.0
  SAY #81133 /* ~I am a knight of Dragomir. I was posted here to ensure he did not rise again.~ */
  IF ~~ THEN REPLY #81135 /* ~Have you succeeded?~ */ GOTO 28
  IF ~~ THEN REPLY #81137 /* ~And a splendid job you've done.~ */ GOTO 28
  IF ~~ THEN REPLY #81138 /* ~You failed, Burich. Dragomir broke free of this place decades ago.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.2
  SAY #81140 /* ~You lie, <PRO_RACE>! You MUST be lying...~ */
  IF ~~ THEN REPLY #81142 /* ~I am, actually. But you believed me, admit it. And that says something about how you feel about this job, don't you think?~ */ GOTO 23
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #81144 /* ~Would that it were so. But for this past fifty years or more, you've stood guard over an empty tomb.~ */ GOTO 22
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #81144 /* ~Would that it were so. But for this past fifty years or more, you've stood guard over an empty tomb.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.2
  SAY #81147 /* ~NO! IT CANNOT BE!~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #81149 /* ~You are clever, <PRO_RACE>. I almost believed you. Die!~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.0
  SAY #81152 /* ~I am weary, <PRO_RACE>. I want nothing but an end to my labors.~ */
  IF ~~ THEN REPLY #81154 /* ~Tell me how I can free you from your burden?~ */ GOTO 25
  IF ~~ THEN REPLY #81155 /* ~I know the feeling. How can I help you?~ */ GOTO 25
  IF ~~ THEN REPLY #81157 /* ~Worry not, noble Burich. I will end this hollow existence for you.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.2 25.2
  SAY #81160 /* ~I'll not go easily into oblivion, and if I must go, I will not be alone!~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.0 23.1
  SAY #81163 /* ~Dragomir must suffer the final death. Only then can I be free.~ */
  IF ~~ THEN REPLY #81165 /* ~Where is he?~ */ GOTO 27
  IF ~~ THEN REPLY #81167 /* ~The final death. He's an undead then?~ */ GOTO 26
  IF ~~ THEN REPLY #81169 /* ~I think there's a faster, more efficient way we can free you, Burich.~ */ GOTO 24
END

IF ~~ THEN BEGIN 26 // from: 25.1
  SAY #81170 /* ~Aye, a vampire of no little power.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 25.0 26.0
  SAY #81172 /* ~A robber awoke him some time ago, but wards prevent his escape. He is trapped within the inner tomb.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 28 // from: 14.2 19.0 19.1
  SAY #81175 /* ~Actually... I'm not so sure I have. It's so hard to remember, but I... I THINK there was a woman who came here, many years ago...~ */
  IF ~~ THEN REPLY #81177 /* ~Do you know her name?~ */ GOTO 30
  IF ~~ THEN REPLY #77545 /* ~What happened?~ */ GOTO 31
  IF ~~ THEN REPLY #81180 /* ~Describe her.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.2
  SAY #81182 /* ~I cannot remember her name or her face. Her features are lost to me, but I remember what she did.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 28.0
  SAY #81184 /* ~Her name... No. But I do remember her promise.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 28.1 29.0 30.0
  SAY #81187 /* ~She said that she could slay Dragomir. If he were to die a final death, I would finally be able to leave this place.~ */
  IF ~~ THEN REPLY #81189 /* ~And did she give him a final death?~ */ GOTO 34
  IF ~~ THEN REPLY #81191 /* ~So you let her pass.~ */ GOTO 32
  IF ~~ THEN REPLY #81194 /* ~As you're still here, I gather she failed.~ */ GOTO 36
END

IF ~~ THEN BEGIN 32 // from: 31.1
  SAY #81196 /* ~I believe so.~ */
  IF ~~ THEN REPLY #81198 /* ~And she slew Dragomir?~ */ GOTO 34
  IF ~~ THEN REPLY #77545 /* ~What happened?~ */ GOTO 33
  IF ~~ THEN REPLY #81200 /* ~Something tells me this story doesn't have a happy ending.~ */ GOTO 34
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #81201 /* ~She entered the tomb, and Dragomir awoke. She tried to fight him, but he was far, far too powerful.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 34 // from: 31.0 32.0 32.2
  SAY #81203 /* ~No. She awoke him and was embraced.~ */
  IF ~~ THEN REPLY #81209 /* ~By embraced, you mean...?~ */ GOTO 36
  IF ~~ THEN REPLY #81211 /* ~He hugged her? That's nice.~ */ GOTO 35
  IF ~~ THEN REPLY #81212 /* ~She freed him?~ */ GOTO 37
END

IF ~~ THEN BEGIN 35 // from: 34.1
  SAY #81214 /* ~Not hugged. EMBRACED.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 31.2 33.0 34.0 35.0
  SAY #81216 /* ~She was turned into an undead creature like Dragomir and left to slumber in his place.~ */
  IF ~~ THEN REPLY #81217 /* ~So Dragomir is free?~ */ GOTO 37
  IF ~~ THEN REPLY #81219 /* ~Is there treasure of any kind whatsoever, great or otherwise, in this story? A gold piece, a copper trinket, anything at all...?~ */ GOTO 43
  IF ~~ THEN REPLY #81221 /* ~Where is Dragomir?~ */ GOTO 38
END

IF ~~ THEN BEGIN 37 // from: 34.2 36.0
  SAY #81223 /* ~Thankfully, no.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 36.2 37.0
  SAY #81225 /* ~The tomb is heavily warded—he roams its passages, but cannot leave. And neither can I, not until he dies one final time.~ */
  IF ~~ THEN REPLY #81226 /* ~Then take heart, friend Burich. The hour of your freedom is finally at hand.~ */ GOTO 40
  IF ~~ THEN REPLY #81228 /* ~I've yet to see Dragomir.~ */ GOTO 39
  IF ~~ THEN REPLY #81229 /* ~I can help you with that... if you help me.~ */ GOTO 40
END

IF ~~ THEN BEGIN 39 // from: 38.1
  SAY #81231 /* ~His movements are limited to the interior of the tomb. Its entry is well hidden.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 27.0 38.0 38.2 39.0
  SAY #81255 /* ~I can give you a key to open the inner tomb. But know this: Dragomir is far too dangerous to risk freeing. Use the key and there will be no escaping this place—not until Dragomir finally falls.~ */
  IF ~~ THEN REPLY #81256 /* ~Fair enough.~ */ GOTO 44
  IF ~~ THEN REPLY #81257 /* ~This place is so cheerful and pleasant. Why would anyone ever want to leave?~ */ GOTO 44
  IF ~~ THEN REPLY #81258 /* ~Dragomir will fall as certainly as you're about to.~ */ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.2
  SAY #81235 /* ~Treacherous <PRO_RACE>! We'll haunt this place together!~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 42 // from: 6.2
  SAY #81236 /* ~I do, actually. And I shall!~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 43 // from: 12.2 36.1
  SAY #81239 /* ~There's only one reward for those who intrude here. And it's not treasure.~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84948,QUEST)
Enemy()
~ JOURNAL #84946 /* ~An ancient knight named Burich attacked me. As a result, he lost any chance he had to become more ancient.~ */ EXIT
END

IF ~~ THEN BEGIN 44 // from: 40.0 40.1
  SAY #81240 /* ~This rod fits an opening near the tomb's entrance. Insert it there and the path to Dragomir's chamber will open.~ */
  IF ~~ THEN DO ~EraseJournalEntry(84972)
AddJournalEntry(84950,QUEST)
GiveItem("OHHROD",Player1)
~ JOURNAL #84947 /* ~The ancient knight Burich the Unyielding has grown weary of keeping Dragomir contained in the tomb. He gave me an iron rod and bid me to destroy Dragomir.~ */ EXIT
END
