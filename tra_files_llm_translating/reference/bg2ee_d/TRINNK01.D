// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRINNK01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRINNK01~

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 0 // from:
  SAY #44290 /* ~You're just asking for trouble bringing that druid in here, and I don't want any part of it. I'll ask you nicely, now, to leave my inn peaceably before there's any damage.~ */
  IF ~~ THEN EXIT
  IF ~  Global("ohn_mironda_plot","global",1)
~ THEN REPLY #99979 /* ~A dwarf named Mironda said you recently received a cask of an ale she'd like to try.~ */ GOTO 26
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")~ THEN BEGIN 1 // from:
  SAY #44291 /* ~Greetings to you, strangers. We don't get many travelers here, with the troubles and all. I'll be happy to offer you a room, but you'd best keep yourself as low profile as possible. I don't want any trouble here.~ */
  IF ~~ THEN REPLY #44292 /* ~What do you know about what's going on here?~ */ GOTO 2
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #44293 /* ~Do you have any supplies for sale?~ */ GOTO 7
  IF ~Global("geniesgone","GLOBAL",1)~ THEN REPLY #44294 /* ~Do you have any supplies for sale?~ */ GOTO 11
  IF ~~ THEN REPLY #44295 /* ~I'd like to see your services, please.~ */ GOTO 12
  IF ~~ THEN REPLY #44296 /* ~I'll be on my way.~ */ GOTO 13
  IF ~  Global("ohn_mironda_plot","global",1)
~ THEN REPLY #99979 /* ~A dwarf named Mironda said you recently received a cask of an ale she'd like to try.~ */ GOTO 26
END

IF ~~ THEN BEGIN 2 // from: 1.0 10.0 11.0
  SAY #44297 /* ~About as much as you do, I'd expect. The inn's been pretty quiet since the attacks started gearing up... at first, there was just some odd occurrences: a bear attack, some hungry wolves, and the like.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #44298 /* ~Since then, there's been masses of creatures that have assaulted the walls, and the militia can barely keep up. People have been getting quite out of hand with their fear.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #44299 /* ~There's been stories of hooded figures amongst the animals, and everyone thinks that means the druids have turned against us. Don't know why... we've always gotten on well enough with the grove.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #44300 /* ~But there's no explaining that to folks, not when their lives are in danger. They saw a druid during the last attack and would have stoned him to death had Lord Coprith not arrested him.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #44301 /* ~He might be dead yet, if people have their way. I don't know what Lord Coprith is going to do with him... or how long he can keep up with these attacks. People will start leaving soon, I think.~ */
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #44315 /* ~Do you have any supplies for sale?~ */ GOTO 7
  IF ~Global("geniesgone","GLOBAL",1)~ THEN REPLY #44316 /* ~Do you have any supplies for sale?~ */ GOTO 11
  IF ~~ THEN REPLY #44317 /* ~I'd like to see your services, please.~ */ GOTO 12
  IF ~~ THEN REPLY #44318 /* ~I'll be on my way.~ */ GOTO 13
END

IF ~~ THEN BEGIN 7 // from: 1.1 6.0
  SAY #44302 /* ~Can't say that I do... but, then, I can't say that anyone does around here. If Waukeen were alive, she'd be sad to see the state that Trademeet's come to.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #44303 /* ~The goddess had established Trademeet to be a place of fair business only, where shady deals were punished and such. No thieves, no liars, no fraud.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #44304 /* ~Now, we not only have thieves here, but a group of genies has camped outside of the gates and swallowed all the local business... bribed all the caravans, I understand.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #44305 /* ~No end to their gold... and they charge an arm and a leg for a loaf of bread, so the town's being starved out, you see. Waukeen would have stopped them. Now, not even Lord Coprith can do anything.~ */
  IF ~~ THEN REPLY #44306 /* ~What else do you know about what's going on around here?~ */ GOTO 2
  IF ~~ THEN REPLY #44307 /* ~I'd like to see your services, please.~ */ GOTO 12
  IF ~~ THEN REPLY #44308 /* ~I'll be on my way.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 1.2 6.1
  SAY #44309 /* ~I don't... but since them genies are gone now, I suppose the local peddlers will have been restocked. You can find them around, and they should have everything you need, friend.~ */
  IF ~~ THEN REPLY #44310 /* ~What do you know about what's going on in town?~ */ GOTO 2
  IF ~~ THEN REPLY #44311 /* ~I'd like to see your services.~ */ GOTO 12
  IF ~~ THEN REPLY #44312 /* ~I'll be going.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 1.3 6.2 10.1 11.1
  SAY #44313 /* ~Well, there isn't much to be had right now... but you're welcome to some ale and a clean room. I certainly have lots of them available right now, that's for sure.~ */
  IF ~~ THEN DO ~StartStore("trinnk01",LastTalkedToBy())~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 1.4 6.3 10.2 11.2
  SAY #44314 /* ~I'll be here if you need me again, friend.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")~ THEN BEGIN 14 // from:
  SAY #44319 /* ~Well, if it isn't the heroes who have saved the town! Well met, my <LADYLORD>! Do come in and have a seat... you are more than welcome in Vyatri's inn! What can I do for you?~ */
  IF ~Global("feudplot","GLOBAL",1)~ THEN REPLY #44320 /* ~What can you tell me about the feud between the Lurraxols and the Alibakkars?~ */ GOTO 15
  IF ~Global("feudplot","GLOBAL",1)
OR(2)
Global("alibakkarjob","GLOBAL",1)
Global("lurraxoljob","GLOBAL",1)~ THEN REPLY #44321 /* ~What's the story with this haunted tomb?~ */ GOTO 17
  IF ~Global("geniesgone","GLOBAL",0)
OR(3)
Global("loganjob2","GLOBAL",1)
Global("busyajob","GLOBAL",1)
Global("zahraajob","GLOBAL",1)~ THEN REPLY #44322 /* ~What do you know about these genies?~ */ GOTO 21
  IF ~~ THEN REPLY #44323 /* ~I'd like to see your services, please.~ */ GOTO 24
  IF ~~ THEN REPLY #44324 /* ~Nothing. I'll be going.~ */ GOTO 25
  IF ~  Global("ohn_mironda_plot","global",1)
~ THEN REPLY #99979 /* ~A dwarf named Mironda said you recently received a cask of an ale she'd like to try.~ */ GOTO 26
END

IF ~~ THEN BEGIN 15 // from: 14.0 20.0 23.0
  SAY #44325 /* ~Ahhhh, both of those families are fools. Rich fools. Nobody but them really cares which is the true founding family... and if Lord Logan is correct, they stem from the same family anyway.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #44326 /* ~But they'll never believe that. Their relations and guards have been battling for many years, sometimes to open violence. One of these days, they will take it too far.~ */
  IF ~Global("feudplot","GLOBAL",1)
OR(2)
Global("alibakkarjob","GLOBAL",1)
Global("lurraxoljob","GLOBAL",1)~ THEN REPLY #44327 /* ~What's the story with this haunted tomb?~ */ GOTO 17
  IF ~Global("geniesgone","GLOBAL",0)
OR(3)
Global("loganjob2","GLOBAL",1)
Global("busyajob","GLOBAL",1)
Global("zahraajob","GLOBAL",1)~ THEN REPLY #44328 /* ~What do you know about these genies?~ */ GOTO 21
  IF ~~ THEN REPLY #44329 /* ~I'd like to see your services, please.~ */ GOTO 24
  IF ~~ THEN REPLY #44330 /* ~I'll be on my way.~ */ GOTO 25
END

IF ~~ THEN BEGIN 17 // from: 14.1 16.0 23.1
  SAY #44331 /* ~Hmmm, now that is a good question. The tomb in our graveyard has been abandoned for many, many years. The stories say that an evil wizard was locked in there while he was alive, and there he died.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #44332 /* ~The town waited months to reopen the tomb, and when they did, the corpse of the wizard vowed revenge and tried to escape. The priests of Waukeen turned him within and resealed the tomb.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #44333 /* ~And so it has remained. Personally, I give the stories short shrift... there's never been as much as a peep from that tomb, and it is a small thing within, I am told.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #44334 /* ~But you would not find me venturing within, that is for sure, eh?~ */
  IF ~Global("feudplot","GLOBAL",1)~ THEN REPLY #44335 /* ~What can you tell me about the feud between the Lurraxols and the Alibakkars?~ */ GOTO 15
  IF ~Global("geniesgone","GLOBAL",0)
OR(3)
Global("loganjob2","GLOBAL",1)
Global("busyajob","GLOBAL",1)
Global("zahraajob","GLOBAL",1)~ THEN REPLY #44336 /* ~What do you know about these genies?~ */ GOTO 21
  IF ~~ THEN REPLY #44337 /* ~I'd like to see your services, please.~ */ GOTO 24
  IF ~~ THEN REPLY #44338 /* ~I'll be on my way.~ */ GOTO 25
END

IF ~~ THEN BEGIN 21 // from: 14.2 16.1 20.1
  SAY #44339 /* ~Little enough. They call themselves the Dao, and when they came, they set up their tents and demanded from the High Merchant Lord Coprith that a rakshasa be found and turned over to them.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #44340 /* ~A rakshasa, I am told, is an evil creature who changes shapes and feeds off the flesh of people. How Lord Coprith is supposed to find one I am not sure.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #44341 /* ~Apparently, though, the genies seem to think he can do it. And they've bought up all the supplies and business in the meantime to starve us out until he does.~ */
  IF ~Global("feudplot","GLOBAL",1)
~ THEN REPLY #44342 /* ~What can you tell me about the feud between the Lurraxols and the Alibakkars?~ */ GOTO 15
  IF ~Global("feudplot","GLOBAL",1)
OR(2)
Global("alibakkarjob","GLOBAL",1)
Global("lurraxoljob","GLOBAL",1)~ THEN REPLY #44343 /* ~What's the story with this haunted tomb?~ */ GOTO 17
  IF ~~ THEN REPLY #44344 /* ~I'd like to see your services, please.~ */ GOTO 24
  IF ~~ THEN REPLY #44345 /* ~I'll be on my way, then.~ */ GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 14.3 16.2 20.2 23.2
  SAY #44346 /* ~Of course! Anything for the heroes of Trademeet!~ */
  IF ~~ THEN DO ~StartStore("trinnk01",LastTalkedToBy())~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 14.4 16.3 20.3 23.3
  SAY #44347 /* ~As you wish, my friend. See you soon, I hope.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 0.1 1.5 14.5
  SAY #99980 /* ~Right! Good old Mironda. I know what she must be looking for—a nice wheat beer out of Luiren called Halfling's Help. Usually, I don't sell drink by the cask, but Mironda's a good sort. I'll let you have it for 50 gold pieces.~ */
  IF ~  PartyGoldGT(49)
~ THEN REPLY #99981 /* ~Very well; here you are, innkeep.~ */ DO ~AddJournalEntry(94459,QUEST)
SetGlobal("ohn_mironda_plot","global",2)
TakePartyGold(50)
DestroyGold(50)
GiveItemCreate("ohncask",Player1,0,0,0)
~ EXIT
  IF ~~ THEN REPLY #99982 /* ~I will consider it. Thank you and farewell.~ */ EXIT
END
