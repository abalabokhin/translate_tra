// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHOGRE01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHOGRE01~

IF ~NumTimesTalkedTo(0)
Global("OgronAttack","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #33207 /* ~Hold! Youse not of human village! Why you come? What youse wanting?~ */
  IF ~Global("VillageSaved","GLOBAL",0)
~ THEN REPLY #33208 /* ~I want to know why you're killing people of the village!~ */ DO ~SetGlobal("TalkedToMadulf","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #33209 /* ~Who are you, and what are you doing here?~ */ DO ~SetGlobal("TalkedToMadulf","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #33210 /* ~I'm here to exterminate you and your band!~ */ DO ~SetGlobal("TalkedToMadulf","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #33284 /* ~Nothing... I'll be on my way, I suppose.~ */ DO ~SetGlobal("TalkedToMadulf","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0 8.0
  SAY #33236 /* ~We no kill no humans in village! We no want trouble with youse!~ */
  IF ~~ THEN REPLY #33277 /* ~How do I know you're telling the truth?~ */ GOTO 5
  IF ~~ THEN REPLY #33278 /* ~You're lying!~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #33279 /* ~Me Madulf... lead fellows from great army of Sythillis in the south. No want to kill races no more. Lead fellows in desertion. We just wants be left alone.~ */
  IF ~Global("VillageSaved","GLOBAL",0)
~ THEN REPLY #33280 /* ~What about what I have heard about your fellows being responsible for killing people in Imnesvale?~ */ GOTO 1
  IF ~~ THEN REPLY #33281 /* ~You're deserters from the Sythillisian Empire? How do you expect to live up here?~ */ GOTO 8
  IF ~~ THEN REPLY #33282 /* ~Well, that's tough... because I'm going to put an end to your evil existence!~ */ GOTO 3
  IF ~~ THEN REPLY #33283 /* ~I'll be going, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.2 7.0 8.2 13.0 16.3 17.3
  SAY #33285 /* ~Always we be chased! No more! Attack <PRO_RACE>! KILL!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ UNSOLVED_JOURNAL #2119 /* ~Investigate the deaths in the Umar Hills

Now that Madulf and his band have been killed, I can return to the mayor and tell him that the deed has been done. Hopefully the village will be safe from here on.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3 2.3 7.2 8.3 13.1
  SAY #33286 /* ~Wait... you not attack us. We needs you bring word to human village... humans run when Madulf goes, so me needs youse to do it for me. Youse bring word, yes?~ */
  IF ~~ THEN REPLY #33287 /* ~What kind of word do you need brought to them?~ */ GOTO 9
  IF ~~ THEN REPLY #33288 /* ~No, I'm not interested in working for you. Sorry.~ */ GOTO 11
END

IF ~~ THEN BEGIN 5 // from: 1.0 1.1
  SAY #33290 /* ~Always Madulf and fellows be chased and hated 'cause me an ogre! We just wants to be left alone. We come here one moon ago, tries to settle for a while, yes?~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #33297 /* ~Soon after we come, fellows begin to vanish. One, two, they go. Some turn up killed... skin missing. Some bodies vanish, too. Madulf no know who killing us.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #33298 /* ~Madulf worried... numbers get smaller. We like here, but something bad is here too, killing us fellows. Very bad.~ */
  IF ~~ THEN REPLY #33299 /* ~I don't believe you! Time to face your punishment! ~ */ GOTO 3
  IF ~~ THEN REPLY #33300 /* ~Something's killing your people too? What do you think it is?~ */ GOTO 13
  IF ~~ THEN REPLY #33301 /* ~Well, it's obvious you're not responsible for the deaths in the village. I'll be going, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #33302 /* ~Is very hard. Humans hates us, and we just wants to be left alone. Some humans call knights, who chase us... not bad here, but Madulf thinks village will call knights soon. Humans very mad.~ */
  IF ~Global("VillageSaved","GLOBAL",0)
~ THEN REPLY #33303 /* ~Of course they have a right to be mad if you're killing them!~ */ GOTO 1
  IF ~~ THEN REPLY #33304 /* ~Why should the village allow you to remain?~ */ GOTO 14
  IF ~~ THEN REPLY #33305 /* ~Well, I may not be a knight... but I'll end your evil existence just as quickly!~ */ GOTO 3
  IF ~~ THEN REPLY #33306 /* ~I see... well, I'll be going, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 9 // from: 4.0 14.0 16.0
  SAY #33307 /* ~Madulf no want death... Madulf no want fight. Just want peace. You tell villagers, maybe, that Madulf and fellows will protect village... protect from orcs in mountains, yes?~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #33308 /* ~Humans let us stay then, and no call knights. Maybe let us come, once in a moon, to trade for food and goods. Madulf make deal with village, if youse tell them... we no want trouble.~ */
  IF ~~ THEN REPLY #33309 /* ~I'm not about to bring to broker a deal of any kind! Forget it!~ */ GOTO 11
  IF ~~ THEN REPLY #33310 /* ~All right, I'll tell the mayor what you've said. But I can't promise anything.~ */ GOTO 15
END

IF ~~ THEN BEGIN 11 // from: 4.1 10.0 16.2
  SAY #33311 /* ~Is too bad then. Soon, humans will call knights and Madulf be forced to go elsewhere. Youse change mind, youse come back to Madulf, okay?~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #33312 /* ~But youse can go... Madulf and fellows no want trouble. No fighting youse.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #15723 /* ~Investigate the deaths in the Umar Hills

I have encountered Madulf and his band. They have had their own string of deaths, and Madulf is almost as worried as the villagers are. He doesn't seem to present a threat, and even wanted me to arrange a peace between the village and his band... which, of course, I'm not going to do. He is still an ogre and cannot be trusted, but it is unlikely that his group is causing the deaths. Perhaps I should tell the mayor this.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 7.1
  SAY #33313 /* ~Madulf no knows. Maybe wolves. Maybe bad magics. Nobody see what kills fellows. Comes at night, though... maybe is the shadows.~ */
  IF ~~ THEN REPLY #33314 /* ~I don't believe your half-cocked story. Time to die, ogre!~ */ GOTO 3
  IF ~~ THEN REPLY #33315 /* ~I see. So your band is no better off than the village. I'll be going, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 14 // from: 8.1
  SAY #33316 /* ~Madulf and fellows like here. But something bad killing fellows. Lose one, two maybe, at a time. Disappear, bodies too. Very bad... Madulf very worried.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 15 // from: 10.1 16.1
  SAY #33317 /* ~Madulf happy. Maybe fellows can live alone and eat good, be happy here. You do good thing... maybe humans agree. Madulf keep deal, you tell them.~ */
  IF ~~ THEN DO ~SetGlobal("MadulfJob","GLOBAL",1)
~ UNSOLVED_JOURNAL #2118 /* ~Madulf wants to make a deal with the village

It seems obvious that Madulf and his followers are not responsible for the deaths in Imnesvale. If he can be believed, some of his people were murdered as well. The ogre has asked me to bring word to Minister Lloyd and tell him that he wishes an alliance... Madulf and his followers will protect the village from the orcs in the hills if the villagers will leave them in peace and let them trade occasionally. I have agreed to bring this proposal before the mayor, but have not promised anything.~ */ EXIT
END

IF ~Global("OgreAlliance","GLOBAL",0)
Global("MadulfJob","GLOBAL",0)
!GlobalGT("ogronattack","GLOBAL",0)~ THEN BEGIN 16 // from:
  SAY #33319 /* ~Huh. Is you again, <RACE>. Madulf still want youse to bring word to humans in village, yes? Maybe youse changing mind?~ */
  IF ~~ THEN REPLY #33321 /* ~What is it, exactly, that you want me to tell them?~ */ GOTO 9
  IF ~~ THEN REPLY #33322 /* ~Very well, Madulf... I will bring your proposal to the mayor.~ */ GOTO 15
  IF ~~ THEN REPLY #33323 /* ~Forget it... I haven't changed my mind.~ */ GOTO 11
  IF ~~ THEN REPLY #33324 /* ~I've actually decided to end your monstrous existence, creature!~ */ GOTO 3
END

IF ~Global("OgreAlliance","GLOBAL",0)
Global("MadulfJob","GLOBAL",1)
!GlobalGT("ogronattack","GLOBAL",0)~ THEN BEGIN 17 // from:
  SAY #33327 /* ~Is good to see again, <RACE>. You bring word to human village, yes?~ */
  IF ~~ THEN REPLY #33328 /* ~Not yet, but I intend to.~ */ GOTO 18
  IF ~~ THEN REPLY #33329 /* ~No, and I have decided that I will not.~ */ GOTO 19
  IF ~Global("Lloydy","GLOBAL",1)~ THEN REPLY #42878 /* ~Yes, I have. Has Minister Lloyd not arrived yet?~ */ GOTO 36
  IF ~~ THEN REPLY #33330 /* ~Actually, I have decided to end your sorry existence... humans will never live with your kind!~ */ GOTO 3
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #33331 /* ~Is good. Madulf thinks maybe he and fellows can stay... live in peace, maybe. If humans not hunt us down, that is. We protect... we keep word.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #33332 /* ~Madulf not happy. We keep word, <PRO_RACE>; why you decide not to tell village? Madulf cannot tell village himself... they run away in fear. Will just bring knights soon.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #33333 /* ~You change mind, come speak to Madulf again. Madulf and fellows willing to protect village from orcs in mountains, if they want. We do that, and trade. You come again.~ */
  IF ~~ THEN DO ~SetGlobal("MadulfJob","GLOBAL",0)
~ EXIT
END

IF ~Global("OgreAlliance","GLOBAL",1)
Global("OgronAttack","GLOBAL",0)~ THEN BEGIN 21 // from:
  SAY #33337 /* ~Madulf pleased to see you, <PRO_RACE>. Human village send message—we speak soon and trade. Madulf and fellows protect village; they like.~ */
  IF ~Global("MadeAlliance","LOCALS",0)
~ THEN DO ~SetGlobal("MadeAlliance","LOCALS",1)
~ GOTO 22
  IF ~Global("MadeAlliance","LOCALS",1)
~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #33340 /* ~Madulf and fellows owe you much... we can stay and be left alone here. Is good. Here... have shield to give you... is magic, from Sythillis's army... we no use. Maybe you like.~ */
  IF ~Global("villagesaved","GLOBAL",1)~ THEN DO ~EraseJournalEntry(2118)
EraseJournalEntry(19272)
GiveItemCreate("SHLD26",LastTalkedToBy,0,0,0)~ SOLVED_JOURNAL #6288 /* ~Madulf and the village make an arrangement

A peaceful arrangement has been set up between Madulf and his fellow deserters and the village of Imnesvale. The deserters will protect the village, and the village will allow them to live in peace and perhaps even trade with them once in a while. Overall, a satisfactory arrangement.~ */ EXIT
  IF ~!Global("villagesaved","GLOBAL",1)~ THEN DO ~EraseJournalEntry(2118)
EraseJournalEntry(19272)
GiveItemCreate("SHLD26",LastTalkedToBy,0,0,0)~ SOLVED_JOURNAL #6288 /* ~Madulf and the village make an arrangement

A peaceful arrangement has been set up between Madulf and his fellow deserters and the village of Imnesvale. The deserters will protect the village, and the village will allow them to live in peace and perhaps even trade with them once in a while. Overall, a satisfactory arrangement.~ */ GOTO 37
END

IF ~Allegiance(Myself,ENEMY)
Global("OgreAlliance","GLOBAL",0)
Global("OgronAttack","GLOBAL",0)
~ THEN BEGIN 23 // from:
  SAY #33342 /* ~Raaargh! The <RACE> attacks! Always we be hunted! We not ever be left in peace! Kill! KIILLL!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #2119 /* ~Investigate the deaths in the Umar Hills

Now that Madulf and his band have been killed, I can return to the mayor and tell him that the deed has been done. Hopefully the village will be safe from here on.~ */ EXIT
END

IF ~Allegiance(Myself,ENEMY)
Global("OgreAlliance","GLOBAL",1)
Global("OgronAttack","GLOBAL",0)~ THEN BEGIN 24 // from:
  SAY #33346 /* ~Why you do this?! Untrustworthy <RACE>! Kill <RACE>... KIIILLL!~ */
  IF ~~ THEN EXIT
END

IF ~Global("OgronAttack","GLOBAL",1)
NumDeadLT("rogron",6)
!Dead("Atta")~ THEN BEGIN 25 // from:
  SAY #38496 /* ~Youse must kill the ogrons, <RACE>! Lil human must be protected! Go an' kill ogrons... Madulf wounded. Madulf stay and protect lil human...~ */
  IF ~~ THEN EXIT
END

IF ~Global("OgronAttack","GLOBAL",1)
NumDeadLT("rogron",6)
Dead("Atta")~ THEN BEGIN 26 // from:
  SAY #38497 /* ~Youse must kill ogrons! Madulf try, but Madulf wounded... Madulf hold off ogrons from here. Go, <RACE>... kill ogrons! Protect human village!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("OgronAttack","GLOBAL",1)
!Dead("Atta")~ THEN BEGIN 27 // from:
  SAY #38501 /* ~Ogrons dead? Youse done good, <RACE>. Youse kill all 'em ogrons good... Madulf try, but Madulf's friends get hurt and run. Then lil human came, and Madulf had to protect lil human.~ */
  IF ~~ THEN DO ~SetGlobal("MadulfOgronDone","GLOBAL",1)~ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #38502 /* ~Madulf pick up lil human and run for cave. Ogrons shoot arrows... hurt Madulf. Youse okay though, lil human? Youse not hurt?~ */
  IF ~~ THEN EXTERN ~UHBOY01~ 4
END

IF ~~ THEN BEGIN 29 // from:
  SAY #38506 /* ~That good. Then youse go home, if youse not hurt. Youse be careful, lil Atta...~ */
  IF ~~ THEN EXTERN ~UHBOY01~ 5
END

IF ~~ THEN BEGIN 30 // from: 35.0
  SAY #38510 /* ~Madulf say he protect village, so he try kill ogrons. Ogrons very strong, though. Madulf kept word, though... Madulf hold ogrons back so ogrons no attack too soon. Youse get here just in time.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0 33.0
  SAY #38511 /* ~Madulf go now... Madulf must find his friends, see if friends dead or wounded, maybe. Madulf see now if humans in village be nicer to Madulf and friends.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #38512 /* ~Youse a good <RACE>... Madulf thanks you for saving Madulf.~ */
  IF ~~ THEN DO ~SetGlobal("MadulfOgronDone","GLOBAL",1)
AddExperienceParty(21750)
EscapeArea()~ UNSOLVED_JOURNAL #2973 /* ~Ranger-Protector of the Umar Hills

I managed to fight off the orcs and rescue Madulf the ogre, who had taken shelter in the nearby cave after his fellows were driven off.~ */ EXIT
END

IF ~~ THEN BEGIN 33 // from: 35.1
  SAY #38513 /* ~Madulf knows Madulf never promise to protect village... but Madulf not watch village humans be hurt. Madulf and friends... we hold ogrons back. Youse get here just in time.~ */
  IF ~~ THEN GOTO 31
END

IF ~GlobalGT("ogronattack","GLOBAL",1)
Dead("Atta")~ THEN BEGIN 34 // from:
  SAY #38514 /* ~Ogrons dead? Youse done good, <RACE>. Youse kill all 'em ogrons good... Madulf try, but Madulf's friends get hurt and run into hills.~ */
  IF ~~ THEN DO ~SetGlobal("MadulfOgronDone","GLOBAL",1)~ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #38515 /* ~Madulf fight ogrons on own, but ogrons shoots arrows... arrows hurt Madulf, so Madulf run for cave.~ */
  IF ~Global("ogrealliance","GLOBAL",1)~ THEN GOTO 30
  IF ~Global("ogrealliance","GLOBAL",0)~ THEN GOTO 33
END

IF ~~ THEN BEGIN 36 // from: 17.2
  SAY #42879 /* ~Huh? Human lord is-a coming? No, no coming yet. But Madulf is pleased that youse did what you say. Madulf thanks youse.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from: 22.1
  SAY #46073 /* ~Madulf also be thinking about what you say, that humans being killed just like Madulf's fellows. Very bad. Bad things around this place.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #46079 /* ~Madulf remembers, though... Madulf see something happen by cabin that is'a west of human village. Cabin that once belonging to Merella-ranger, Madulf thinks.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #46081 /* ~Madulf sees from a distance, sees small man fighting giant wolf. Wolf with arms and legs. It is evil, Madulf knows, and Madulf see wolf kill the man.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #46082 /* ~Then Madulf run. But maybe youse go to cabin and see if wolf still there. Maybe... maybe not. But Madulf see and remember... wolf could be part of badness all around.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #46083 /* ~That all Madulf think of for now. Youse go now, and Madulf give you his thanks.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #6607 /* ~Investigate the deaths in the Umar Hills

Madulf said that he remembers seeing something odd by Merella's cabin, which lies a fair ways directly west of the village in the southwest corner of this area. He described seeing dark, man-shaped wolves and suggested that perhaps they might still be there.~ */ EXIT
END
