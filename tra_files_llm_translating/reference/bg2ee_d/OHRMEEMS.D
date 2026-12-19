// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRMEEMS.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRMEEMS~

IF ~  Global("ohr_meems_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #82227 /* ~Good day, stranger. I am Meems Dugdeep of the Deepstone Clan.~ [OH82227] */
  IF ~~ THEN REPLY #82228 /* ~And to you, milady. I am <CHARNAME>.~ */ DO ~SetGlobal("ohr_meems_plot","global",2)
AddJournalEntry(93946,QUEST)
~ GOTO 1
  IF ~~ THEN REPLY #82229 /* ~Are you in charge here?~ */ DO ~SetGlobal("ohr_meems_plot","global",2)
AddJournalEntry(93946,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #82230 /* ~<CHARNAME>. What's happening here?~ */ DO ~SetGlobal("ohr_meems_plot","global",2)
AddJournalEntry(93946,QUEST)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #82231 /* ~What brings you to the Deepstone clanhold?~ [OH82231] */
  IF ~~ THEN REPLY #82232 /* ~What brings you out of it?~ */ GOTO 10
  IF ~~ THEN REPLY #82233 /* ~Gods! You even need to ask? I've heard great things about the mountain; everyone in Waterdeep is RAVING about it. I just had to check it out for myself.~ */ GOTO 3
  IF ~~ THEN REPLY #82234 /* ~Fate.~ */ GOTO 51
  IF ~~ THEN REPLY #82235 /* ~Vengeance.~ */ GOTO 17
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #82236 /* ~Straight to the point, eh? I can respect that.~ [OH82236] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #82237 /* ~Ye think ye're funny, <PRO_RACE>? I'm not laughin'.~ [OH82237] */
  IF ~~ THEN REPLY #82238 /* ~No, I can see that. Seriously, then: I am here seeking a man called Alorgoth. He owes my friend a great debt, and I would see him repay it in blood.~ */ GOTO 17
  IF ~~ THEN REPLY #82239 /* ~I do think I'm funny, and you really should be laughing; it's good for your health.~ */ GOTO 4
  IF ~  False()
~ THEN REPLY #82240 /* ~Then die, you miserable shrew!~ */ DO ~SetGlobal("ohr_dwarves_warn","global",2)
SetGlobal("ohr_dwarves_hostile","global",2)
AddJournalEntry(93945,INFO)
Enemy()
~ EXTERN ~OHRLEMP~ 1
  IF ~  Detect("ohrlemp")
~ THEN REPLY #82240 /* ~Then die, you miserable shrew!~ */ DO ~AddJournalEntry(93945,INFO)
~ EXTERN ~OHRLEMP~ 1
  IF ~  !Detect("ohrlemp")
~ THEN REPLY #82240 /* ~Then die, you miserable shrew!~ */ DO ~AddJournalEntry(93945,INFO)
SetGlobal("ohr_dwarves_warn","global",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #82242 /* ~I wish I could laugh. These are hard times.~ [OH82242] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 0.1
  SAY #82243 /* ~I lead my people—those of them that remain free, at any rate.~ [OH82243] */
  IF ~~ THEN REPLY #82244 /* ~And the others?~ */ GOTO 11
  IF ~~ THEN REPLY #82245 /* ~I gather you've fallen on hard times?~ */ GOTO 8
  IF ~~ THEN REPLY #82246 /* ~I wish you good fortune, but I've no time to waste on your plight.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2 8.1
  SAY #82247 /* ~Why are ye here?~ [OH82247] */
  IF ~~ THEN REPLY #82248 /* ~To kill a man named Alorgoth.~ */ GOTO 17
  IF ~~ THEN REPLY #82249 /* ~I've reason to believe my enemies have an interest in Deepstone Mountain. If that's the case, I'll do what I can to remove them. Not just from the mountain, mind you—from the face of the earth.~ */ GOTO 17
  IF ~~ THEN REPLY #82250 /* ~Watch and see.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #82251 /* ~Aye, I'll do that. It's not as though ye're likely to make things any worse than they already are.~ [OH82251] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.0 5.1
  SAY #82252 /* ~Harder than any rock I've known, and I've known a few in my time.~ [OH82252] */
  IF ~~ THEN REPLY #82253 /* ~Tell me what has happened.~ */ GOTO 10
  IF ~~ THEN REPLY #82254 /* ~I'm sorry to hear that. But not so sorry that I'm inclined to expend resources doing anything about it.~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 10.2
  SAY #82255 /* ~Your definition of luck and mine are not the same. I don't count myself fortunate to bear witness to the fate of those that didn't escape.~ [OH82255] */
  IF ~~ THEN REPLY #82256 /* ~Which is?~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 1.0 2.0 8.0 17.0
  SAY #82257 /* ~Weeks ago, the clanhold was penetrated by servants of Shar. Only a handful of us escaped into the forest.~ [OH82257] */
  IF ~~ THEN REPLY #82258 /* ~And the others?~ */ GOTO 13
  IF ~~ THEN REPLY #82259 /* ~You escaped? How?~ */ GOTO 18
  IF ~~ THEN REPLY #82260 /* ~You were lucky.~ */ GOTO 9
END

IF ~~ THEN BEGIN 11 // from: 5.0
  SAY #82261 /* ~Some weeks past, the clanhold was penetrated by servants of Shar. Some of us escaped into the woods, but many—most—were killed or enslaved. Northeast of here, my brothers and cousin work night and day, cutting down trees for lumber the Sharrans send into the mines.~ [OH82261] */
  IF ~~ THEN REPLY #82262 /* ~The Dark Moon is mining the mountain?~ */ GOTO 15
  IF ~~ THEN REPLY #82263 /* ~Sent into the mines? How?~ */ GOTO 25
  IF ~~ THEN REPLY #82264 /* ~A dire fate, though not so dire as what I've planned for the followers of the Dark Moon.~ */ GOTO 26
END

IF ~~ THEN BEGIN 12 // from: 9.0
  SAY #82265 /* ~The truly fortunate were killed outright, the others enslaved.~ [OH82265] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 10.0
  SAY #82266 /* ~Killed, or enslaved. ~ [OH82266] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 12.0 13.0
  SAY #82267 /* ~To the north, the Sharrans work them night and day, cuttin' down trees that are sent into the mines.~ [OH82267] */
  IF ~~ THEN REPLY #82268 /* ~The Sharrans are mining the mountain?~ */ GOTO 15
  IF ~~ THEN REPLY #82269 /* ~Sent into the mines? How?~ */ GOTO 25
  IF ~~ THEN REPLY #82270 /* ~Soon, the Sharrans will have more pressing concerns than mining.~ */ GOTO 26
END

IF ~~ THEN BEGIN 15 // from: 11.0 14.0
  SAY #82271 /* ~We believe so. A few weeks prior to the attack, we uncovered a vein of dark purple crystals, the likes of which I'd never seen before. Certain magics—light and fire, in particular—were weakened in the crystals' presence.~ [OH82271] */
  IF ~~ THEN REPLY #82272 /* ~And the Sharrans attacked so soon after the discovery? That's no coincidence.~ */ GOTO 16
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN REPLY #82273 /* ~I don't like the sound of that.~ */ EXTERN ~VALYG25J~ 26
  IF ~  !IfValidForPartyDialogue("Valygar")
~ THEN REPLY #82273 /* ~I don't like the sound of that.~ */ GOTO 16
  IF ~~ THEN REPLY #82275 /* ~And now Alorgoth has seized the mine where these crystals were found. It seems I'm on a timeline.~ */ GOTO 26
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.2
  SAY #82278 /* ~Given the proximity of the discovery and the Sharrans' assault, I think it likely one inspired the other.~ [OH82278] */
  IF ~~ THEN REPLY #82279 /* ~Agreed. And if Alorgoth wants the crystals, I very much want him not to get them.~ */ GOTO 26
  IF ~~ THEN REPLY #82281 /* ~Interesting, but irrelevant. I'll sort it out after I've dealt with the Dark Moon.~ */ GOTO 26
END

IF ~~ THEN BEGIN 17 // from: 1.3 3.0 6.0 6.1
  SAY #82282 /* ~Now there's a motivation I can get behind.~ [OH82282] */
  IF ~~ THEN GOTO 10
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 215
END

IF ~~ THEN BEGIN 18 // from: 10.1
  SAY #82284 /* ~We're dwarves. I've spent my entire life in Deepstone; I know its every crack and crevice like the back of my hand.~ [OH82284] */
  IF ~~ THEN REPLY #82285 /* ~Then we've much to talk about, you and I.~ */ GOTO 19
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82286 /* ~How well do you know the back of your hand? I mean, really?~ */ EXTERN ~RASAA25J~ 216
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82286 /* ~How well do you know the back of your hand? I mean, really?~ */ GOTO 29
  IF ~~ THEN REPLY #82287 /* ~You'll have a few more cracks and crevices to familiarize yourself with before this is over.~ */ GOTO 26
END

IF ~~ THEN BEGIN 19 // from: 18.0 26.0
  SAY #82289 /* ~What do you want to know?~ [OH82289] */
  IF ~~ THEN REPLY #82290 /* ~Tell me everything you know about the Sharrans—where they are, what they might be up to.~ */ GOTO 20
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82291 /* ~Why am I not running full speed away from here?~ */ EXTERN ~RASAA25J~ 217
  IF ~~ THEN REPLY #82292 /* ~How do I get into the mountain?~ */ GOTO 28
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #82294 /* ~They've men guarding the bridge and others roving the area, usin' my kinsmen as bait to try and draw us out. They take us prisoner, putting us to work either in the mountain or the lumber camp to the northeast.~ [OH82294] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("ohr_meems_plot","global",1)
AddJournalEntry(93944,INFO)
ActionOverride(Player1,MakeUnselectable(3600))
ActionOverride(Player2,MakeUnselectable(3600))
ActionOverride(Player3,MakeUnselectable(3600))
ActionOverride(Player4,MakeUnselectable(3600))
ActionOverride(Player5,MakeUnselectable(3600))
ActionOverride(Player6,MakeUnselectable(3600))
SetCutSceneLite(TRUE)
EndCutSceneMode()
SmallWait(5)
FadeToColor([10.0],0)
SmallWait(5)
CreateCreature("cutspy",[2600.660],N)
MoveViewPoint([2600.660],INSTANT)
SmallWait(5)
FadeFromColor([10.0],0)
Wait(5)
FadeToColor([10.0],0)
SmallWait(5)
MoveViewPoint([1120.2495],INSTANT)
ActionOverride("cutspy",DestroySelf())
SmallWait(5)
FadeFromColor([10.0],0)
SmallWait(5)
ActionOverride(Player1,MakeUnselectable(0))
ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
StartDialogNoSet(Player1)
SetCutSceneLite(FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 76.0
  SAY #82295 /* ~Once the trees are cut, they're tossed into the river. It's picked up and ferried into the clanhold upstream.~ [OH82295] */
  IF ~~ THEN REPLY #82296 /* ~I think I should pay this lumber camp a little visit.~ */ GOTO 43
  IF ~~ THEN REPLY #82297 /* ~The main entrance—what can you tell me of it?~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.1
  SAY #82298 /* ~Opening the main entry would be no problem, but they've dozens of men, maybe more, stationed behind it. A frontal assault would be suicide.~ [OH82298] */
  IF ~~ THEN REPLY #82299 /* ~How else do you propose we get in?~ */ GOTO 23
  IF ~~ THEN REPLY #82300 /* ~Suicide for you, no doubt. But I am made of sterner stuff.~ */ GOTO 33
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #82301 /* ~We've been workin' on tunneling under the river directly into the mines. We almost made it through, but the tunnel collapsed.~ [OH82301] */
  IF ~~ THEN REPLY #82302 /* ~How will you clear it?~ */ GOTO 32
  IF ~~ THEN REPLY #82303 /* ~So close! What will you do?~ */ GOTO 38
  IF ~~ THEN REPLY #82304 /* ~That doesn't exactly inspire confidence.~ */ GOTO 40
  IF ~~ THEN REPLY #82305 /* ~Tell me how the mine is arranged.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.3 80.2
  SAY #82306 /* ~I can't tell ye much of the mine—the layout could've changed completely in the past few weeks. But the clanhold itself is a different story. The entrance leads into the main hall. To the right are the barracks, to the left the dining halls and kitchen. Beyond the barracks are the clanlord's chambers. The mine entry is at the end of the hall—beside it is the furnace room and forge.~ [OH82306] */
  IF ~~ THEN REPLY #82307 /* ~This has been very helpful. I'll head to the lumber camp immediately.~ */ GOTO 50
  IF ~~ THEN REPLY #82308 /* ~With every passing second, Alorgoth gets closer to his ultimate goal. I don't have time to waste out here—I must enter the clanhold directly.~ */ GOTO 75
  IF ~~ THEN REPLY #82309 /* ~This has been highly educational and boring. I'm going to go resolve the Sharran problem now—do yourself a favor and stay out of my way.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 11.1 14.1
  SAY #82310 /* ~The wood is cut to the northeast and then tossed into the river. It's picked up and ferried into the clanhold upstream, across the river just north of here.~ [OH82310] */
  IF ~~ THEN GOTO 80
END

IF ~~ THEN BEGIN 26 // from: 11.2 14.2 15.3 16.0 16.1 18.3 29.1 68.4 79.1
  SAY #82311 /* ~You mean to attack Deepstone? We can help you with that.~ [OH82311] */
  IF ~~ THEN REPLY #82312 /* ~I was hoping you'd say that. We have much to discuss.~ */ GOTO 19
  IF ~~ THEN REPLY #82313 /* ~Well, I'd hope so. It's your home I'll be fighting for, after all. Now tell me, how many ways are there into the mountain?~ */ GOTO 28
  IF ~~ THEN REPLY #82314 /* ~You think I need your help?~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.2
  SAY #82315 /* ~Ye think ye don't? Then see how you fare.~ [OH82315] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 19.2 26.1
  SAY #82316 /* ~Currently, just the main entrance. We're workin' on changin' that.~ [OH82316] */
  IF ~~ THEN REPLY #82317 /* ~How so?~ */ GOTO 31
END

IF ~~ THEN BEGIN 29 // from: 18.2
  SAY #82318 /* ~I've better things to do with my time than discuss your hands or any other parts of your body!~ [OH82318] */
  IF ~~ THEN REPLY #82319 /* ~Such as?~ */ GOTO 30
  IF ~~ THEN REPLY #82320 /* ~Spoken like someone who's never waxed rhapsodic about my torso. Well, maybe some other day. Right now I've got to focus on wiping out the Sharrans who've attacked your people.~ */ GOTO 26
  IF ~~ THEN REPLY #82321 /* ~Oh? And what have you done since you were driven from your home? Hide like rabbits in the brush, waiting for the gods to take pity upon you?~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0 29.2
  SAY #82322 /* ~We've not been idle, believe me.~ [OH82322] */
  IF ~~ THEN REPLY #82323 /* ~I believe you.~ */ GOTO 31
  IF ~~ THEN REPLY #82324 /* ~I don't want to believe. I want to know.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 28.0 30.0 30.1 78.1
  SAY #82325 /* ~We've been working on tunnelin' under the river directly into the mines. We almost made it through, but the tunnel collapsed.~ [OH82325] */
  IF ~~ THEN REPLY #82326 /* ~How will you clear it?~ */ GOTO 32
  IF ~~ THEN REPLY #82327 /* ~So close! What will you do?~ */ GOTO 38
  IF ~~ THEN REPLY #82328 /* ~That doesn't exactly inspire confidence.~ */ GOTO 40
END

IF ~~ THEN BEGIN 32 // from: 23.0 31.0
  SAY #82329 /* ~We won't—at least not without somethin' that can blast through the barrier.~ [OH82329] */
  IF ~~ THEN REPLY #82330 /* ~What do you need?~ */ GOTO 34
  IF ~~ THEN REPLY #82331 /* ~You want to create an explosion under a river?~ */ GOTO 39
  IF ~~ THEN REPLY #82332 /* ~I'd rather blast through the main entrance, myself.~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 22.1 32.2 34.3
  SAY #82333 /* ~If you want to give it a shot, you're certainly welcome to do so. I'll not risk my people in a front assault, but best of luck pullin' it off.~ [OH82333] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from: 32.0 38.0 39.0 41.0
  SAY #82334 /* ~We need a potion of explosions, a little rock salt, and... my own special ingredient. We know the Sharrans left some rock salt near the lumber camp, and as for the special ingredient... well, I left my last bottle of grog in the clanhold when I escaped. But judging from the way the people I've got watching the bridge says he's been acting, I think one of the Sharran's mercenaries got hold of it.~ [OH82334] */
  IF ~~ THEN REPLY #82335 /* ~I'll see what I can do to get those for you.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 37
  IF ~~ THEN REPLY #82336 /* ~Tell me more about this camp.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 35
  IF ~  PartyHasItem("potn26")
PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
~ THEN REPLY #82337 /* ~As fortune would have it, I have a potion of explosions, some rock salt, and... is this the grog you speak of?~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 36
  IF ~~ THEN REPLY #82338 /* ~The gods know what Alorgoth is up to in the mines. I'll not waste my time and resources running around in the forest when my enemy's cornered himself in a mountain.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 33
END

IF ~~ THEN BEGIN 35 // from: 34.1 96.0
  SAY #82339 /* ~In truth, there's not much I can tell you. I can't risk losing more people to the Sharrans, so we've steered well clear of it.~ [OH82339] */
  IF ~~ THEN REPLY #82340 /* ~You've got me with you now. Let's go take a look.~ */ GOTO 49
  IF ~~ THEN REPLY #82341 /* ~I'll have to check it out myself, then.~ */ EXIT
END

IF ~~ THEN BEGIN 36 // from: 34.2
  SAY #82342 /* ~You have just made me a very happy woman. Come, we've a tunnel to open.~ [OH82342] */
  IF ~~ THEN REPLY #82472 /* ~I prefer my fireworks in the sky, not under several tons of earth and running water. I'll leave you to your tunnel and see what I can do up here.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",2)
AddJournalEntry(93947,INFO)
~ EXIT
  IF ~~ THEN REPLY #82473 /* ~I like fireworks.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",4)
AddJournalEntry(93947,INFO)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 34.0
  SAY #82344 /* ~I promise you'll be well rewarded for doing so, once we've eliminated the Sharrans. Judging from the light in the lumber camp at night, you should find a potion of explosions there. Rock salt too, as likely as not.~ [OH82344] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from: 23.1 31.1
  SAY #82345 /* ~Blast the blockage to dust. At least that's the plan, once we get a few elements.~ [OH82345] */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 39 // from: 32.1
  SAY #82346 /* ~We know how to control an explosion. What we lack is the materials to create one.~ [OH82346] */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 40 // from: 23.2 31.2
  SAY #82347 /* ~Our best excavators have been captured by the Sharrans and put to work cuttin' wood for them.~ [OH82347] */
  IF ~~ THEN REPLY #82348 /* ~That can't be allowed to stand.~ */ GOTO 43
  IF ~~ THEN REPLY #82349 /* ~If we can get them back, will they be able to unblock the tunnel?~ */ GOTO 41
  IF ~~ THEN REPLY #82350 /* ~Poor work for a dwarf. Poor dwarves to tolerate the situation.~ */ GOTO 44
END

IF ~~ THEN BEGIN 41 // from: 40.1
  SAY #82351 /* ~Maybe in time—which my people don't have in abundance at the moment. Our best bet is to blow the tunnel, but we're short a few elements necessary to create a potion of explosions.~ [OH82351] */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 42 // from: 43.0
  SAY #82352 /* ~If we fall to the Sharrans, Clan Deepstone will be all but wiped out. I can't risk losing any more of my people. I don't want to beg. Don't make me.~ [OH82352] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 43 // from: 21.0 40.0
  SAY #82353 /* ~I couldn't agree more. And while you're freeing my kinsmen, you can grab some of the rock salt we'll need to clear the tunnel. There should be a barrel of the stuff near the camp.~ [OH82353] */
  IF ~~ THEN REPLY #82354 /* ~When WHO is freeing them?~ */ DO ~AddJournalEntry(93942,INFO)
~ GOTO 42
  IF ~~ THEN REPLY #82355 /* ~Sounds like a plan.~ */ DO ~AddJournalEntry(93942,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 40.2
  SAY #82356 /* ~Mind your mouth, <PRO_RACE>. I've family in that camp.~ [OH82356] */
  IF ~~ THEN REPLY #82357 /* ~That won't be the case much longer.~ */ GOTO 47
  IF ~~ THEN REPLY #82358 /* ~And that's where they'll remain until I decide otherwise.~ */ GOTO 48
  IF ~~ THEN REPLY #82359 /* ~Mind yours. You need me much more than I do you. ~ */ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.2
  SAY #82360 /* ~That's true enough. Will ye help us?~ [OH82360] */
  IF ~~ THEN REPLY #82361 /* ~I will.~ */ GOTO 46
  IF ~~ THEN REPLY #82362 /* ~It's your lucky day, Dugdeep. Our interests in this matter align perfectly.~ */ GOTO 46
  IF ~~ THEN REPLY #82363 /* ~What is my help worth to you?~ */ GOTO 55
END

IF ~~ THEN BEGIN 46 // from: 45.0 45.1 48.0 48.1
  SAY #82364 /* ~Best news I've heard all day.~ [OH82364] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 47 // from: 44.0
  SAY #82365 /* ~I like the sound of that.~ [OH82365] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 48 // from: 44.1
  SAY #82366 /* ~I fear you're right. Will ye help us?~ [OH82366] */
  IF ~~ THEN REPLY #82367 /* ~I will.~ */ GOTO 46
  IF ~~ THEN REPLY #82368 /* ~Fortunately for you, our interests in this matter align perfectly.~ */ GOTO 46
  IF ~~ THEN REPLY #82369 /* ~Perhaps. What are your family's lives and home worth to you?~ */ GOTO 55
END

IF ~~ THEN BEGIN 49 // from: 35.0
  SAY #82370 /* ~Sorry. Can't risk losing the people—not until the tunnel's finished.~ [OH82370] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from: 24.0
  SAY #82371 /* ~Take care. It's dangerous out there.~ [OH82371] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from: 1.2
  SAY #82372 /* ~Fate's taken you well off the beaten path.~ [OH82372] */
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82373 /* ~It often does.~ */ EXTERN ~HEXXA25J~ 7
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82373 /* ~It often does.~ */ GOTO 52
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82374 /* ~I prefer to forge my own path.~ */ EXTERN ~HEXXA25J~ 7
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82374 /* ~I prefer to forge my own path.~ */ GOTO 52
  IF ~~ THEN REPLY #82375 /* ~I've walked rougher paths than this.~ */ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.1 51.3 51.4
  SAY #82378 /* ~I like your spirit, <PRO_RACE>. And you've the look of one who's no stranger to combat. Am I right?~ [OH82378] */
  IF ~~ THEN REPLY #82379 /* ~That is regrettably so.~ */ GOTO 53
  IF ~~ THEN REPLY #82391 /* ~I've seen my share of blood shed, and your share to boot.~ */ GOTO 53
  IF ~~ THEN REPLY #82394 /* ~I live to fight.~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0 52.1 52.2
  SAY #82395 /* ~Then perhaps we can help each other.~ [OH82395] */
  IF ~~ THEN REPLY #82397 /* ~How so?~ */ GOTO 62
  IF ~~ THEN REPLY #82398 /* ~What do you need?~ */ GOTO 62
  IF ~~ THEN REPLY #82400 /* ~What makes you think I need help?~ */ GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.2
  SAY #82402 /* ~Are you telling me you have no use for money, for gems and diamonds, for...~ [OH82402] */
  IF ~~ THEN REPLY #82404 /* ~I get the idea. What do I need to do to get this money, gems, and diamonds?~ */ GOTO 62
  IF ~~ THEN REPLY #82405 /* ~Money? How much money?~ */ GOTO 55
  IF ~~ THEN REPLY #82407 /* ~I can always find a use for those things.~ */ GOTO 61
END

IF ~~ THEN BEGIN 55 // from: 45.2 48.2 54.1
  SAY #82408 /* ~How much do you want?~ [OH82408] */
  IF ~~ THEN REPLY #82410 /* ~How much have you got?~ */ GOTO 58
  IF ~~ THEN REPLY #82411 /* ~What do you want me to do for it?~ */ GOTO 62
  IF ~~ THEN REPLY #82412 /* ~I'll take everything you've got.~ */ GOTO 58
END

IF ~~ THEN BEGIN 56 // from:
  SAY #82414 /* ~In the mountain, the wealth of kings and nations.~ [OH82414] */
  IF ~~ THEN REPLY #82416 /* ~We're not in the mountain.~ */ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #82418 /* ~No. We're not.~ [OH82418] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 58 // from: 55.0 55.2
  SAY #82420 /* ~Out here, not much. Inside the mountain, that's a different story.~ [OH82420] */
  IF ~~ THEN REPLY #82421 /* ~Why aren't you in the mountain, anyway?~ */ GOTO 62
  IF ~~ THEN REPLY #82423 /* ~Then let's go into the mountain and see what you have to offer.~ */ GOTO 59
  IF ~~ THEN REPLY #82424 /* ~You're not in the mountain.~ */ GOTO 60
END

IF ~~ THEN BEGIN 59 // from: 58.1
  SAY #82425 /* ~If only it were that easy.~ [OH82425] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 60 // from: 58.2
  SAY #82427 /* ~No. We're not.~ [OH82427] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 61 // from: 54.2
  SAY #82428 /* ~There you go, then.~ [OH82428] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 53.0 53.1 54.0 55.1 57.0 58.0 59.0 60.0 61.0
  SAY #82430 /* ~Months past, the clanhold was penetrated by servants of Shar. Those of us who escaped mean to take our home back. We need every man and woman we can get.~ [OH82430] */
  IF ~~ THEN REPLY #82431 /* ~I'll do what I can to help you.~ */ GOTO 71
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82432 /* ~Sounds like you're pretty desperate.~ */ EXTERN ~HEXXA25J~ 8
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82432 /* ~Sounds like you're pretty desperate.~ */ GOTO 63
  IF ~~ THEN REPLY #82433 /* ~No. You just need me.~ */ GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.2 62.3
  SAY #82435 /* ~Fight with us and I'll make it worth your while.~ [OH82435] */
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82436 /* ~Fighting the Sharrans is its own reward.~ */ EXTERN ~RASAA25J~ 218
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82436 /* ~Fighting the Sharrans is its own reward.~ */ GOTO 71
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82437 /* ~Make it worth my while first. Then I'll fight for you.~ */ EXTERN ~RASAA25J~ 218
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82437 /* ~Make it worth my while first. Then I'll fight for you.~ */ GOTO 65
  IF ~~ THEN REPLY #82438 /* ~A hollow promise from a desperate woman. I'll take my leave of you now.~ */ GOTO 70
END

IF ~~ THEN BEGIN 64 // from:
  SAY #82440 /* ~There's nothing to extort while Deepstone is cut off to us. I have nothing to offer you up front.~ [OH82440] */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 63.3 64.0
  SAY #82442 /* ~If I could do that, I'd have an army of sellswords at my beck and call weeks ago.~ [OH82442] */
  IF ~~ THEN REPLY #82443 /* ~I don't have an army, but I'll fight beside you.~ */ GOTO 71
  IF ~~ THEN REPLY #82444 /* ~If you've nothing to offer now, you've nothing to offer, period. The first thing the Sharrans would do is take everything of value from the mountain.~ */ GOTO 66
  IF ~~ THEN REPLY #82445 /* ~A shame you can't do that, then. I guess we've nothing left to discuss.~ */ GOTO 70
END

IF ~~ THEN BEGIN 66 // from: 65.1
  SAY #82446 /* ~The Sharrans have barely left the mountain.~ [OH82446] */
  IF ~~ THEN GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 66.0
  SAY #82447 /* ~In the north, a handful work my family and friends day and night, cuttin' down trees for lumber that is sent into the mines. Another handful guard the main entrance. The rest who invaded Deepstone have yet to leave it.~ [OH82447] */
  IF ~~ THEN REPLY #82448 /* ~They're sending wood into the mountain?~ */ GOTO 69
  IF ~~ THEN REPLY #82449 /* ~That makes no sense.~ */ GOTO 68
  IF ~~ THEN REPLY #82450 /* ~What possible reason could they have not to loot the place?~ */ GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.1 67.2 69.0
  SAY #82451 /* ~A few weeks prior to the attack, we uncovered a vein of dark purple crystals, the likes of which I'd never seen before. Certain magics—light and fire, in particular—were weakened in the crystals' presence.~ [OH82451] */
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82452 /* ~And the Sharrans attacked so soon after the discovery? That's no coincidence.~ */ EXTERN ~RASAA25J~ 220
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82452 /* ~And the Sharrans attacked so soon after the discovery? That's no coincidence.~ */ GOTO 79
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82453 /* ~Why are you people still here? I'd be running for the hills. Different hills, I mean. Ones far away from here.~ */ EXTERN ~RASAA25J~ 221
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82453 /* ~Why are you people still here? I'd be running for the hills. Different hills, I mean. Ones far away from here.~ */ GOTO 78
  IF ~~ THEN REPLY #82454 /* ~And now Alorgoth has seized the mine where these crystals were found. It seems I'm on a timeline.~ */ GOTO 26
END

IF ~~ THEN BEGIN 69 // from: 67.0
  SAY #82457 /* ~Indeed. We believe they've picked up minin' operations where we left them when we were driven from our home.~ [OH82457] */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 70 // from: 63.4 65.2 78.3
  SAY #82458 /* ~Go, then. I hope ye sleep well knowin' ye abandoned a beaten and weary people to a cruel fate.~ [OH82458] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 71 // from: 62.0 63.1 65.0 78.0 79.0
  SAY #82459 /* ~I'm pleased to hear it. You'll want to head to the lumber camp in the northeast immediately.~ [OH82459] */
  IF ~~ THEN REPLY #82460 /* ~Why go there?~ */ GOTO 72
  IF ~~ THEN REPLY #82461 /* ~I like nature as much as the next person—more than most, I daresay—but do we really want to go tromping 'round the forest while the Sharrans are gutting your home?~ */ GOTO 73
  IF ~~ THEN REPLY #82462 /* ~Nonsense. I'll go in through the front door, like a civilized <PRO_RACE>. ~ */ GOTO 75
END

IF ~~ THEN BEGIN 72 // from: 71.0 83.0 85.0
  SAY #82463 /* ~We've been working on tunnelin' under the river directly into the mines. We almost made it through, but the tunnel collapsed. We need certain materials to create a potion of explosions to blast through it.~ [OH82463] */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 73 // from: 71.1
  SAY #82464 /* ~Liberatin' the camp will give us the safest way into Deepstone. Come, I'll show you.~ [OH82464] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("ohr_meems_plot","global",1)
AddJournalEntry(93944,INFO)
ActionOverride(Player1,MakeUnselectable(3600))
ActionOverride(Player2,MakeUnselectable(3600))
ActionOverride(Player3,MakeUnselectable(3600))
ActionOverride(Player4,MakeUnselectable(3600))
ActionOverride(Player5,MakeUnselectable(3600))
ActionOverride(Player6,MakeUnselectable(3600))
SetCutSceneLite(TRUE)
EndCutSceneMode()
SmallWait(5)
FadeToColor([10.0],0)
SmallWait(5)
CreateCreature("cutspy",[2600.660],N)
MoveViewPoint([2600.660],INSTANT)
SmallWait(5)
FadeFromColor([10.0],0)
Wait(5)
FadeToColor([10.0],0)
SmallWait(5)
MoveViewPoint([1120.2495],INSTANT)
ActionOverride("cutspy",DestroySelf())
SmallWait(5)
FadeFromColor([10.0],0)
SmallWait(5)
ActionOverride(Player1,MakeUnselectable(0))
ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
StartDialogNoSet(Player1)
SetCutSceneLite(FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 74 // from: 72.0
  SAY #82465 /* ~We need a potion of explosions, a little rock salt, and... my own special ingredient. We know the Sharrans left some rock salt near the lumber camp, and as for the special ingredient... well, my last bottle of grog was left in the clanhold during our escape. But if what I hear is true, one of the Sharran's mercenaries has found it—at least judging by the way my people watching the bridge say he's been acting.~ [OH82465] */
  IF ~~ THEN REPLY #82466 /* ~Tell me more about this camp.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 76
  IF ~  PartyHasItem("potn26")
PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
~ THEN REPLY #82467 /* ~As fortune would have it, I have a potion of explosions, some rock salt, and your grog.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 77
  IF ~~ THEN REPLY #82468 /* ~The gods know what Alorgoth is up to in the mines. I'll not waste my time and resources running around in the forest when my enemy's cornered himself in a mountain.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 24.1 71.2 74.2
  SAY #82469 /* ~If ye want to give it a shot, you're certainly welcome to do so. I'll not risk my people in a frontal assault, but best of luck pullin' it off.~ [OH82469] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 76 // from: 74.0
  SAY #82470 /* ~They take us prisoner, put us to work cuttin' down trees to the northeast.~ [OH82470] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 77 // from: 74.1
  SAY #82471 /* ~Oh! Oh, get ready! You're going to see some fireworks now.~ [OH82471] */
  IF ~~ THEN REPLY #82472 /* ~I prefer my fireworks in the sky, not under several tons of earth and running water. I'll leave you to your tunnel and see what I can do up here.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",2)
AddJournalEntry(93947,INFO)
~ EXIT
  IF ~~ THEN REPLY #82473 /* ~I like fireworks.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
AddJournalEntry(93947,INFO)
SetGlobal("ohr_meems_tunnel_boom","global",4)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
END

IF ~~ THEN BEGIN 78 // from: 68.3
  SAY #82474 /* ~Deepstone has been our home for generations. We'll not let it go without a fight.~ [OH82474] */
  IF ~~ THEN REPLY #82475 /* ~You'll not fight alone.~ */ GOTO 71
  IF ~~ THEN REPLY #82476 /* ~You have a plan to roust these squatters from your home?~ */ GOTO 31
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82477 /* ~You already lost the fight. The wise would cut their losses and leave now. That's what I intend to do.~ */ EXTERN ~RASAA25J~ 222
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82477 /* ~You already lost the fight. The wise would cut their losses and leave now. That's what I intend to do.~ */ GOTO 70
END

IF ~~ THEN BEGIN 79 // from: 68.1
  SAY #82479 /* ~Given the proximity of the discovery and the Sharrans' assault, I think it likely one inspired the other.~ [OH82479] */
  IF ~~ THEN REPLY #82481 /* ~Agreed. And if Alorgoth wants the crystals, I very much want him not to get them.~ */ GOTO 71
  IF ~~ THEN REPLY #82483 /* ~Interesting, but irrelevant. I'll sort it out after I've dealt with the Dark Moon.~ */ GOTO 26
END

IF ~  Global("ohr_meems_plot","global",1)
~ THEN BEGIN 80 // from: 25.0
  SAY #82484 /* ~Night and day, they send the wood down the river for transport into the mine.~ [OH82484] */
  IF ~~ THEN REPLY #82486 /* ~How many people do they have cutting down the trees?~ */ DO ~SetGlobal("ohr_meems_plot","global",2)
~ GOTO 90
  IF ~~ THEN REPLY #82488 /* ~If we hitched a ride on the lumber, we might be able to avoid the bridge guards.~ */ DO ~SetGlobal("ohr_meems_plot","global",2)
~ GOTO 81
  IF ~~ THEN REPLY #82489 /* ~My interest is in what—and who—is inside the mountain. Not what's happening outside of it.~ */ DO ~SetGlobal("ohr_meems_plot","global",2)
~ GOTO 24
END

IF ~~ THEN BEGIN 81 // from: 80.1
  SAY #82491 /* ~And if careful and lucky, someone strikin' from the river might catch the door guards by surprise. But that's not why I want to liberate the camp.~ [OH82491] */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 82 // from: 84.0
  SAY #82492 /* ~You'll need to take out the lumber camp to make that work. That'll also give us more people on our side when we begin the assault, which should improve our odds dramatically.~ [OH82492] */
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82494 /* ~Let's waste no more time with discussion. It's time to act.~ */ EXTERN ~RASAA25J~ 223
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82494 /* ~Let's waste no more time with discussion. It's time to act.~ */ GOTO 94
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82495 /* ~Yes, with them along, we move from the Certain Death to the Attempted Suicide column.~ */ EXTERN ~RASAA25J~ 224
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82495 /* ~Yes, with them along, we move from the Certain Death to the Attempted Suicide column.~ */ GOTO 94
  IF ~~ THEN REPLY #82497 /* ~Don't overestimate your people, Meems. The Sharrans have been working them hard—and those who willingly submitted to their captors lack the mettle of true warriors. Still, we can use the extra bodies, even if only as shields.~ */ GOTO 93
END

IF ~~ THEN BEGIN 83 // from:
  SAY #82502 /* ~We've been workin' on another way in. Let me show ye.~ [OH82502] */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 84 // from:
  SAY #82503 /* ~We've got the river, the tunnel under it, and the bridge over it. How will you proceed?~ [OH82503] */
  IF ~~ THEN REPLY #82505 /* ~I'll strike from the river. It's the best chance to catch them off their guard.~ */ GOTO 82
  IF ~~ THEN REPLY #82507 /* ~You've put so much work into that tunnel. It'd be a shame to see it go to waste.~ */ GOTO 86
  IF ~~ THEN REPLY #82508 /* ~The direct approach is best. I'll cross the bridge and cut down all who stand in our way.~ */ GOTO 88
END

IF ~~ THEN BEGIN 85 // from: 90.3
  SAY #82509 /* ~Before ye got here, we couldn't risk a direct assault. We've been workin' on creating an alternate entry point.~ [OH82509] */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 86 // from: 84.1 90.2
  SAY #82511 /* ~We don't have a tunnel, not yet. We still need a potion of explosions, some rock salt, and my special ingredient.~ [OH82511] */
  IF ~~ THEN REPLY #84582 /* ~Where can I find those?~ */ GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 86.0
  SAY #82513 /* ~Judgin' by some o' the fireworks I've seen up that way, you should find the potion at the lumber camp in the northeast. Rock salt too, most like. My special ingredient... I had to leave the last bottle of my special brewed grog in Deepstone when we were driven out. But word from my people watching the bridge is that one of the Sharrans' mercenaries has found it.~ [OH82513] */
  IF ~~ THEN REPLY #82514 /* ~Looks like I'm going to the lumber camp after all. ~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ EXIT
  IF ~  !PartyHasItem("ohrgrog")
~ THEN REPLY #82516 /* ~Which mercenary is this?~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 89
  IF ~~ THEN REPLY #82518 /* ~I'm going to explore the area, see if any other ideas present themselves to me. I'll keep an eye out for your explosive material while I do it.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ EXIT
  IF ~~ THEN REPLY #82519 /* ~You would have me seek potions and grog in the forest, all while the Sharrans continue pillaging your home? No, no. I've no patience for this. I'll take the bridge.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 84.2 87.3
  SAY #82521 /* ~A bold plan, but a dangerous one. If that's the way you want to play it, I'll not stand in your way—but I also won't risk my people on a direct assault. Good luck.~ [OH82521] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 89 // from: 87.1
  SAY #82523 /* ~He patrols the other side of the bridge. Believe me, you'll have no trouble recognizin' him.~ [OH82523] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 90 // from: 80.0
  SAY #82525 /* ~Less than a dozen at most. The numbers change; some of them are brought back into the mines to labor beneath the surface.~ [OH82525] */
  IF ~~ THEN REPLY #82526 /* ~Having those people beside us would be handy when we begin our assault.~ */ GOTO 92
  IF ~~ THEN REPLY #82527 /* ~I'd like to take a look at this camp, see what sort of defenses it's got.~ */ GOTO 91
  IF ~~ THEN REPLY #82529 /* ~Not enough to justify the risk we'd take in freeing them. We'll use the tunnel.~ */ GOTO 86
  IF ~  Global("ohr_meems_tunnel_boom","global",0)
~ THEN REPLY #82530 /* ~Not enough to justify the risk we'd take in freeing them. What other ways are there into the mountain?~ */ GOTO 85
END

IF ~~ THEN BEGIN 91 // from: 90.1
  SAY #82428 /* ~There you go, then.~ [OH82428] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 92 // from: 90.0
  SAY #82531 /* ~No question. If we liberate those workin' at the lumber camp, our chances for success improve dramatically.~ [OH82531] */
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82532 /* ~Let's waste no more time with discussion. It's time to act.~ */ EXTERN ~RASAA25J~ 223
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82532 /* ~Let's waste no more time with discussion. It's time to act.~ */ GOTO 94
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82533 /* ~Yes, with them along, we move from the Certain Death to the Attempted Suicide column.~ */ EXTERN ~RASAA25J~ 224
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82533 /* ~Yes, with them along, we move from the Certain Death to the Attempted Suicide column.~ */ GOTO 94
  IF ~~ THEN REPLY #82534 /* ~Don't overestimate your people, Meems. The Sharrans have been working them hard—and those who willingly submitted to their captors lack the mettle of true warriors. Still, we can use the extra bodies, even if only as shields.~ */ GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 82.4 92.4
  SAY #82535 /* ~Have a care, <CHARNAME>. My brother and cousins both work at the camp. You'll find them more than worthy to fight at your side.~ [OH82535] */
  IF ~~ THEN REPLY #82536 /* ~I meant no offense. I'm sure they're more than capable and will serve us well in fighting Alorgoth's servants.~ */ GOTO 94
  IF ~~ THEN REPLY #82537 /* ~I hope you're right.~ */ GOTO 94
  IF ~~ THEN REPLY #82538 /* ~We'll see, Dugdeep.~ */ GOTO 94
END

IF ~~ THEN BEGIN 94 // from: 82.1 82.3 92.1 92.3 93.0 93.1 93.2
  SAY #82539 /* ~The camp holds more than just my kinsmen.~ [OH82539] */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 95 // from: 81.0
  SAY #82540 /* ~We've been working on tunnelin' under the river directly into the mines. We almost made it through, but the tunnel collapsed. We need certain materials to create a potion of explosions to blast through it.~ [OH82540] */
  IF ~~ THEN REPLY #82541 /* ~Such as?~ */ GOTO 96
END

IF ~~ THEN BEGIN 96 // from: 94.0 95.0
  SAY #82542 /* ~A potion of explosions, for starters. But we'll need to enhance it, an' that means we'll also need some rock salt... and my special ingredient. Rock salt can be had o'er near the lumber camp. The special ingredient... I had to leave my last bottle o' special grog behind when we were driven from Deepstone. But my people watching the bridge tell me a mercenary found it and has been, uh, enjoying my labors.~ [OH82542] */
  IF ~~ THEN REPLY #82543 /* ~Tell me more about this camp.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 35
  IF ~  PartyHasItem("potn26")
PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
~ THEN REPLY #82544 /* ~As fortune would have it, I have a potion of explosions, rock salt, and your grog.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 99
  IF ~~ THEN REPLY #82545 /* ~The gods know what Alorgoth is up to in the mines. I'll not waste my time and resources romping through the woods when my enemy's cornered himself in a mountain.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.2
  SAY #82546 /* ~If you want to give it a shot, you're certainly welcome to do so. I'll not risk my people in a frontal assault, but best of luck pullin' it off.~ [OH82546] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 98 // from:
  SAY #82547 /* ~I'll go you one better than that. I'll take you to it.~ [OH82547] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 99 // from: 96.1
  SAY #82548 /* ~Oh! Oh, get ready! You're going to see some fireworks now.~ [OH82548] */
  IF ~~ THEN REPLY #82549 /* ~I prefer my fireworks in the sky, not under several tons of earth and running water. I'll leave you to your tunnel and see what I can do up here.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",2)
AddJournalEntry(93947,INFO)
~ EXIT
  IF ~~ THEN REPLY #82550 /* ~I like fireworks.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",4)
AddJournalEntry(93947,INFO)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
END

IF ~  Global("ohr_meems_plot","global",2)
GlobalLT("ohr_meems_tunnel_boom","global",2)
~ THEN BEGIN 100 // from:
  SAY #84604 /* ~Ho there! How goes things?~ [OH84604] */
  IF ~  !Global("ohr_todos_muertos","global",1)
PartyHasItem("potn26")
PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
Global("ohr_meems_tunnel_boom","global",1)
~ THEN REPLY #84605 /* ~Well. I've got what you need to blast the tunnel into the mines open.~ */ GOTO 108
  IF ~  !Global("ohr_todos_muertos","global",1)
PartyHasItem("ohrsalt")
Global("ohr_meems_tunnel_boom","global",1)
~ THEN REPLY #84606 /* ~Good. I got your rock salt.~ */ GOTO 106
  IF ~  !Global("ohr_todos_muertos","global",1)
PartyHasItem("ohrgrog")
Global("ohr_meems_tunnel_boom","global",1)
~ THEN REPLY #84607 /* ~All right. I have Meems's "secret ingredient."~ */ GOTO 106
  IF ~  !Global("ohr_todos_muertos","global",1)
Global("ohr_attack_lumber_camp","oh4200",2)
~ THEN REPLY #84608 /* ~I liberated your people in the lumber camp.~ */ GOTO 106
  IF ~  !Global("ohr_todos_muertos","global",1)
~ THEN REPLY #84609 /* ~Why? What've you heard?~ */ GOTO 101
  IF ~  !Global("ohr_todos_muertos","global",1)
Global("ohr_meems_tunnel_boom","global",0)
~ THEN REPLY #84610 /* ~Could be better. I'm still trying to find a way into the mountain that doesn't involve a direct assault on the main doors. Any ideas?~ */ GOTO 107
  IF ~  !Global("ohr_todos_muertos","global",1)
OR(4)
Global("ohr_attack_lumber_camp","oh4200",2)
Global("ohr_attack_bridge","oh4200",2)
Global("ohr_attack_gate","oh4200",2)
Global("ohr_ambush","oh4200",2)
~ THEN REPLY #84611 /* ~Killed a few Sharrans. Could be worse.~ */ GOTO 105
  IF ~  !Global("ohr_todos_muertos","global",1)
~ THEN REPLY #84612 /* ~Could be better, could be worse.~ */ GOTO 109
  IF ~  !Global("ohr_todos_muertos","global",1)
~ THEN REPLY #84613 /* ~Why do you want to know?~ */ GOTO 101
  IF ~  Global("ohr_todos_muertos","global",1)
~ THEN REPLY #103113 /* ~Well enough. Your clanhold is yours once again.~ */ GOTO 135
  IF ~  Global("ohr_todos_muertos","global",1)
~ THEN REPLY #103114 /* ~Sharran blood was shed by the bucket in Deepstone Clanhold. I call that a good day.~ */ GOTO 135
END

IF ~~ THEN BEGIN 101 // from: 100.4 100.8
  SAY #84614 /* ~No need to be defensive. I just wanted to know how you were doin'.~ [OH84614] */
  IF ~~ THEN REPLY #84615 /* ~I'm fine. Fine.~ */ GOTO 102
  IF ~~ THEN REPLY #84616 /* ~Honestly? I'm a little on edge.~ */ GOTO 103
  IF ~~ THEN REPLY #84617 /* ~It's no concern of yours.~ */ GOTO 104
END

IF ~~ THEN BEGIN 102 // from: 101.0
  SAY #84618 /* ~Glad to hear it...~ [OH84618] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 103 // from: 101.1
  SAY #84619 /* ~Yes. Yes, I noticed that.~ [OH84619] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 104 // from: 101.2
  SAY #84620 /* ~I'm not sure that's true. But I'll let it slide for the moment.~ [OH84620] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 105 // from: 100.6
  SAY #84621 /* ~I like your style.~ [OH84621] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 106 // from: 100.1 100.2 100.3
  SAY #84622 /* ~That's excellent news. We're one step closer to cleansing Deepstone of the Sharran scum.~ [OH84622] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 225
END

IF ~~ THEN BEGIN 107 // from: 100.5
  SAY #84624 /* ~Not unless you've got some rock salt, potion of explosions, and special grog.~ [OH84624] */
  IF ~  PartyHasItem("potn26")
PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
~ THEN REPLY #84625 /* ~I actually do have those things.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 108
  IF ~  !PartyHasItem("potn26")
!PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
~ THEN REPLY #84626 /* ~I actually have the grog. Got if off a mercenary across the bridge.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 115
  IF ~  PartyHasItem("potn26")
!PartyHasItem("ohrsalt")
!PartyHasItem("ohrgrog")
~ THEN REPLY #84627 /* ~I have the potion, if that helps.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 117
  IF ~  !PartyHasItem("potn26")
PartyHasItem("ohrsalt")
!PartyHasItem("ohrgrog")
~ THEN REPLY #84628 /* ~I've got some rock salt.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 116
  IF ~  PartyHasItem("potn26")
PartyHasItem("ohrsalt")
!PartyHasItem("ohrgrog")
~ THEN REPLY #84629 /* ~I have the potion and some rock salt.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 118
  IF ~  PartyHasItem("potn26")
!PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
~ THEN REPLY #84630 /* ~The grog and potion I've actually got.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 119
  IF ~  !PartyHasItem("potn26")
PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
~ THEN REPLY #84631 /* ~Rock salt and the grog are no problem—I've already got those.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 120
  IF ~~ THEN REPLY #84632 /* ~I'll keep an eye out.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ EXIT
  IF ~~ THEN REPLY #84633 /* ~Explain yourself.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",1)
AddJournalEntry(93943,QUEST)
~ GOTO 121
END

IF ~~ THEN BEGIN 108 // from: 100.0 107.0
  SAY #84634 /* ~Really? Then we've got a way into the mountain—or we will, once we use those items to blast open the tunnel we've been working on.~ [OH84634] */
  IF ~~ THEN REPLY #84635 /* ~Let's make some noise.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",4)
AddJournalEntry(93947,INFO)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
  IF ~~ THEN REPLY #84636 /* ~I'm not sure using a potion of explosions in a tunnel is substantially safer than a full-on assault of the main entry.~ */ GOTO 109
  IF ~~ THEN REPLY #84637 /* ~I need to think about this.~ */ GOTO 110
END

IF ~~ THEN BEGIN 109 // from: 100.7 108.1 110.1
  SAY #84638 /* ~Come back after you've scared up some courage, you delicate flower.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_meems_plot","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 110 // from: 108.2
  SAY #84639 /* ~THINK? This is no time for thinkin', <PRO_RACE>! We've a mountain to liberate.~ [OH84639] */
  IF ~~ THEN REPLY #84640 /* ~You're right. Let's do it.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",4)
AddJournalEntry(93947,INFO)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
  IF ~~ THEN REPLY #84641 /* ~And we will—but not that way. At least not if I can find a better.~ */ GOTO 109
  IF ~~ THEN REPLY #84642 /* ~You've a mountain to liberate. I have my own concerns.~ */ GOTO 111
END

IF ~~ THEN BEGIN 111 // from: 110.2
  SAY #84643 /* ~We need those items, <CHARNAME>. Ye will hand them over one way or another.~ [OH84643] */
  IF ~~ THEN REPLY #84644 /* ~Let's do it the easy way.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",2)
AddJournalEntry(93947,INFO)
~ GOTO 113
  IF ~~ THEN REPLY #84645 /* ~You are a skilled negotiator. Here, take them.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",2)
AddJournalEntry(93947,INFO)
~ GOTO 113
  IF ~~ THEN REPLY #84646 /* ~Try and take them, dwarf.~ */ GOTO 112
END

IF ~~ THEN BEGIN 112 // from: 111.2
  SAY #84647 /* ~For Deepstone!~ [OH84647] */
  IF ~  False()
~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
SetGlobal("ohr_dwarves_hostile","global",2)
Enemy()
~ EXIT
  IF ~~ THEN DO ~SetGlobal("ohr_dwarves_warn","global",2)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 113 // from: 111.0 111.1
  SAY #84648 /* ~Will ye join us in attackin' the mine?~ [OH84648] */
  IF ~~ THEN REPLY #84649 /* ~I wouldn't miss it.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",4)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
  IF ~~ THEN REPLY #84650 /* ~You have to ask?~ */ GOTO 114
  IF ~~ THEN REPLY #84651 /* ~I'm not that desperate. Not yet, anyway.~ */ EXIT
END

IF ~~ THEN BEGIN 114 // from: 113.1
  SAY #84652 /* ~Yes.~ [OH84652] */
  IF ~~ THEN REPLY #84653 /* ~Oh. Well, I'm with you.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",4)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
  IF ~~ THEN REPLY #84654 /* ~Confined spaces and explosions are the kind of cocktail I can do without. But good luck.~ */ EXIT
  IF ~~ THEN REPLY #84655 /* ~Work on getting the potion of explosions ready, but wait for me to return before using it.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 115 // from: 107.1
  SAY #84656 /* ~Find some rock salt and a potion of explosions, and we'll be able to finish the tunnel into the mine we've been workin' on.~ [OH84656] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 116 // from: 107.3
  SAY #84657 /* ~Find the grog and a potion of explosions, and we'll be able to finish the tunnel into the mine we've been workin' on.~ [OH84657] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 117 // from: 107.2
  SAY #84658 /* ~Find some rock salt and grog, and we'll be able to finish the tunnel into the mine we've been workin' on.~ [OH84658] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 118 // from: 107.4
  SAY #84659 /* ~Find some grog, and we'll be able to finish the tunnel into the mine we've been workin' on.~ [OH84659] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 119 // from: 107.5
  SAY #84660 /* ~Find some rock salt, and we'll be able to finish the tunnel into the mine we've been workin' on.~ [OH84660] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 120 // from: 107.6
  SAY #84661 /* ~Find a potion of explosions, and we'll be able to finish the tunnel into the mine we've been workin' on.~ [OH84661] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 121 // from: 107.8
  SAY #84662 /* ~We've been tunnelin' under the river into the mine. But to clear it, we need a few things: rock salt, a potion of explosions, and some grog.~ [OH84662] */
  IF ~~ THEN REPLY #84663 /* ~A potion of explosions isn't enough on its own?~ */ GOTO 122
END

IF ~~ THEN BEGIN 122 // from: 121.0
  SAY #84664 /* ~The Sharrans will likely hear any detonation we try down there. If we're to retain the element of surprise, we need to make absolutely sure the way gets cleared with a single blast.~ [OH84664] */
  IF ~~ THEN REPLY #84665 /* ~I'll keep an eye out for what you need.~ */ EXIT
END

IF ~  Global("ohr_meems_tunnel_boom","global",2)
~ THEN BEGIN 123 // from:
  SAY #84666 /* ~Well met, <CHARNAME>.~ [OH84666] */
  IF ~~ THEN REPLY #84667 /* ~What are you doing up here? I thought you'd have blasted your tunnel open by now.~ */ GOTO 124
  IF ~~ THEN REPLY #84668 /* ~How goes the tunnel clearance?~ */ GOTO 124
  IF ~~ THEN REPLY #84669 /* ~No time to talk with you right now.~ */ EXIT
END

IF ~~ THEN BEGIN 124 // from: 123.0 123.1
  SAY #84670 /* ~Mixin' the ingredients is a delicate process, but we're nearly ready. Will ye join us in the assault?~ [OH84670] */
  IF ~~ THEN REPLY #84671 /* ~Yes. I've found no better options for penetrating the mountain.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",4)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
  IF ~~ THEN REPLY #84672 /* ~Sure, why not? Dwarves in cramped spaces with potions of explosions and special grog, what could possibly go wrong?~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",4)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
  IF ~~ THEN REPLY #84674 /* ~No.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",3)
~ EXIT
END

IF ~  Global("ohr_meems_tunnel_boom","global",3)
~ THEN BEGIN 125 // from:
  SAY #84675 /* ~The potion of explosions is ready, <CHARNAME>. Are you?~ [OH84675] */
  IF ~~ THEN REPLY #84676 /* ~I am. Let's go.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",4)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
  IF ~~ THEN REPLY #84677 /* ~As ready as I'm going to get.~ */ DO ~SetGlobal("ohr_meems_tunnel_boom","global",4)
StartCutSceneMode()
StartCutScene("ohrcut18")
~ EXIT
  IF ~~ THEN REPLY #84678 /* ~Soon. Give me a little more time.~ */ GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 125.2
  SAY #84679 /* ~Very well. But Deepstone won't wait forever...~ [OH84679] */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_meems_plot","global",3)
GlobalLT("ohr_meems_tunnel_boom","global",2)
~ THEN BEGIN 127 // from:
  SAY #84680 /* ~Please tell me ye've some good news. I need some.~ [OH84680] */
  IF ~  PartyHasItem("potn26")
PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
~ THEN REPLY #84681 /* ~I have what you need to clear the tunnel.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",2)
AddJournalEntry(93947,INFO)
~ GOTO 132
  IF ~~ THEN REPLY #84682 /* ~What happened?~ */ GOTO 128
  IF ~~ THEN REPLY #84683 /* ~No. I'm sorry.~ */ EXIT
END

IF ~~ THEN BEGIN 128 // from: 127.1
  SAY #84684 /* ~We tried to clear the tunnel manually—it didn't work out so good. I lost two of my kinsmen.~ [OH84684] */
  IF ~~ THEN REPLY #84685 /* ~I'm sorry I wasn't able to gather the items you needed in time to save them.~ */ GOTO 129
  IF ~~ THEN REPLY #84686 /* ~You should have waited for me.~ */ GOTO 129
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84687 /* ~The Sharrans will answer for their deaths, I promise you.~ */ EXTERN ~RASAA25J~ 226
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84687 /* ~The Sharrans will answer for their deaths, I promise you.~ */ GOTO 129
END

IF ~~ THEN BEGIN 129 // from: 128.0 128.1 128.3
  SAY #84689 /* ~You have the materials?~ [OH84689] */
  IF ~  PartyHasItem("potn26")
PartyHasItem("ohrsalt")
PartyHasItem("ohrgrog")
~ THEN REPLY #84690 /* ~I do.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",2)
AddJournalEntry(93947,INFO)
~ GOTO 131
  IF ~  Global("ohr_attack_lumber_camp","oh4200",2)
See("ohrcuddy")
~ THEN REPLY #84691 /* ~More than that. I also freed your kinsmen from the lumber camp.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",2)
AddJournalEntry(93947,INFO)
~ EXTERN ~OHRCUDDY~ 5
  IF ~  Global("ohr_attack_lumber_camp","oh4200",2)
!See("ohrcuddy")
~ THEN REPLY #84691 /* ~More than that. I also freed your kinsmen from the lumber camp.~ */ DO ~TakePartyItem("ohrgrog")
TakePartyItem("ohrsalt")
TakePartyItemNum("potn26",1)
SetGlobal("ohr_meems_tunnel_boom","global",2)
AddJournalEntry(93947,INFO)
~ GOTO 132
  IF ~  OR(3)
!PartyHasItem("potn26")
!PartyHasItem("ohrsalt")
!PartyHasItem("ohrgrog")
~ THEN REPLY #84692 /* ~No. Not yet.~ */ EXIT
END

IF ~~ THEN BEGIN 130 // from:
  SAY #84694 /* ~Cuddy! I feared you were lost. Perhaps we have a chance to drive the accursed Shar worshippers from our home after all.~ [OH84694] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 131 // from: 129.0
  SAY #84695 /* ~It may be too late to save my cousins, but at least I'll see them avenged.~ [OH84695] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 132 // from: 127.0 129.2
  SAY #84696 /* ~That IS good news.~ [OH84696] */
  IF ~~ THEN EXIT
END

IF ~  Global("ohr_meems_tunnel_boom","GLOBAL",5)
~ THEN BEGIN 133 // from:
  SAY #82904 /* ~Death to the Dark Moon! Paint the mines red with Sharran blood!~ [OH82904] */
  IF ~~ THEN DO ~SetGlobal("ohr_meems_tunnel_boom","GLOBAL",6)
~ EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("ohr_meems_tunnel_boom","GLOBAL",6)
~ EXTERN ~RASAA25J~ 227
END

IF ~  GlobalGT("ohr_meems_tunnel_boom","GLOBAL",5)
~ THEN BEGIN 134 // from:
  SAY #82904 /* ~Death to the Dark Moon! Paint the mines red with Sharran blood!~ [OH82904] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 135 // from: 100.9 100.10
  SAY #103115 /* ~Deepstone Clan owes you a great debt. You'll receive a warm welcome in our home any time. Farewell.~ */
  IF ~~ THEN EXIT
END
