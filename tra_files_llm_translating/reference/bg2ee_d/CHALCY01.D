// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHALCY01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHALCY01~

IF ~Global("BeginChallenge4","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #72248 /* ~Greetings, offspring of my old foe. It's time we spoke, you and I.~ [CYRIC01] */
  IF ~!NumInPartyGT(1)~ THEN DO ~SetGlobal("BeginChallenge4","GLOBAL",3)
ClearAllActions()
StartCutSceneMode()
StartCutScene("cutch4b")~ EXIT
  IF ~NumInPartyGT(1)~ THEN DO ~SetGlobal("BeginChallenge4","GLOBAL",3)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #72249 /* ~But first... let's make sure we're not bothered by any of your so-called friends. This is a private matter.~ [CYRIC02] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cutch4b")~ EXIT
END

IF ~Global("BeginChallenge4","GLOBAL",3)~ THEN BEGIN 2 // from:
  SAY #72252 /* ~Now, then. Let's get trivial matters out of the way first. Do you know who I am?~ [CYRIC03] */
  IF ~~ THEN REPLY #72253 /* ~No. Not a clue.~ */ GOTO 3
  IF ~!Class(Player1,CLERIC_ALL)
CheckStatGT(Player1,8,WIS)
CheckStatLT(Player1,13,INT)~ THEN REPLY #72254 /* ~You seem... familiar somehow...~ */ GOTO 3
  IF ~!Class(Player1,CLERIC_ALL)
CheckStatGT(Player1,12,WIS)
CheckStatLT(Player1,17,WIS)~ THEN REPLY #72255 /* ~You're... the current god of murder?~ */ GOTO 4
  IF ~OR(2)
CheckStatGT(Player1,16,WIS)
Class(Player1,CLERIC_ALL)~ THEN REPLY #72256 /* ~Yes. You're Cyric, reigning god of murder.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #72257 /* ~Tsk. You'd think Bhaal would have spread his seed out a little more intelligently. No matter. I am Cyric. The reigning god of murder... not to mention of strife, lies, and illusion.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 2.2 2.3
  SAY #72261 /* ~Yes, you would know, wouldn't you? I am indeed Cyric... god of murder as well as strife, lies, and illusion, amongst other things we needn't get into.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0
  SAY #72263 /* ~Most recently, I've recovered from a little bout of madness... not that that's important to you... only to find the seedlings of the former holder of my office everywhere, like weeds.~ */
  IF ~GlobalLT("Bhaal25Dream3","GLOBAL",1)~ THEN GOTO 6
  IF ~GlobalGT("Bhaal25Dream3","GLOBAL",0)~ THEN GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #72266 /* ~Things are starting to resolve themselves, and there's only a bare few of the spawn left. Bhaalspawn like yourself... very powerful, very resourceful mortals. Like I once was. You can imagine my concern, hm?~ */
  IF ~~ THEN REPLY #72281 /* ~How do I know you're Cyric? You sure don't look like a god.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #72269 /* ~There's only a bare few of the spawn left now, of course. Like you. I'm not convinced you've the temperament or desire for the office of murder... but one can never be too sure. You can imagine my concern, hm?~ */
  IF ~~ THEN REPLY #72279 /* ~How do I know you're Cyric? You sure don't look like a god.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.0 7.0
  SAY #72283 /* ~As opposed to what? Some grisly avatar like the Slayer? A cloud of smoke? A massive face in the sky with a booming voice? I am only here to talk, to gauge your threat to me... if any.~ [CYRIC04] */
  IF ~~ THEN REPLY #72286 /* ~If I were a threat to you, why wouldn't you just kill me?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #72289 /* ~Ahh, if only things were so easy as that. But if I get involved in the whole Bhaalspawn mess, then my own opponents amongst the gods would intervene. Mystra, or... Kelemvor, perhaps.~ [CYRIC05] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #72291 /* ~And it seems that Ao, the Overfather, has an interest in this as well... which is very odd. He wishes this little climactic end for the Bhaalspawn to play itself out without interference from the rest of us.~ [CYRIC06] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #72292 /* ~And so I, the great Cyric, am restricted to watching and observing. And yet if there is anyone who should feel threatened by a child of the former Lord of Murder, it is *me*. There is just no justice anymore.~ [CYRIC07] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #72296 /* ~I have been watching your progress for a while. Very impressive. I've formed a few conclusions, but let's hear it from the horse's mouth. How much *should* I fear you?~ [CYRIC08] */
  IF ~~ THEN REPLY #72297 /* ~You needn't fear me... I have no designs on becoming the god of murder.~ */ GOTO 13
  IF ~~ THEN REPLY #72298 /* ~You're a god... I doubt you'd have any reason to fear me or anyone.~ */ GOTO 13
  IF ~~ THEN REPLY #72308 /* ~You should fear me plenty! I'm coming for you, Cyric, I *will* achieve my destiny!~ */ GOTO 13
  IF ~~ THEN REPLY #72309 /* ~You should fear me like every other evil creature should!~ */ GOTO 13
  IF ~~ THEN REPLY #72310 /* ~Hah! Don't make me laugh!~ */ GOTO 13
  IF ~~ THEN REPLY #72311 /* ~I'm not going to answer that. No matter what I say, you'll make up your own mind.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2 12.3 12.4 12.5
  SAY #72312 /* ~Ha... I see. I would have expected you to say as much, <CHARNAME>.~ [CYRIC09] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #72313 /* ~*sigh* Who could have expected that this level of the Abyss, this "Throne of Bhaal" would give me such problems? Hmm. If only I could have destroyed it to begin with.~ [CYRIC10] */
  IF ~~ THEN REPLY #72314 /* ~Why didn't you just take it over, then, when you became Lord of Murder?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #72315 /* ~I didn't need it. I didn't want it. I have my own plane in Pandemonium, thank you very much... much better than anywhere in the Abyss. But obviously I should have paid more attention to this dismal place.~ [CYRIC11] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #72316 /* ~But it's no matter. Can't undo what's already been done... and if you try, well, that leads to all sorts of different problems. And I'd rather not open *that* bag of worms once again.~ [CYRIC12] */
  IF ~GlobalLT("Bhaal25Dream3","GLOBAL",1)~ THEN GOTO 17
  IF ~GlobalGT("Bhaal25Dream3","GLOBAL",0)~ THEN GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #72317 /* ~As for you... you might decide to seek my realm of influence. If you even get that far, that is. But it remains to be seen if you even have the power to attempt it, never mind succeed.~ [CYRIC13] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #72318 /* ~As for you... I doubt you will seek my realm of influence. If you even get that far, that is. I have little desire to see yet another godling who might be a possible opponent... if you even have any power worth noting.~ [CYRIC14] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 17.0 18.0
  SAY #72319 /* ~I think you need to be tested. That *is* what you created these little rooms for, isn't it? To test yourself? Mystra and Ao couldn't fault me for aiding you towards that end, now, could they?~ [CYRIC15] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #72320 /* ~Perhaps we will meet again. For now, let us see how you do against *my* favored. I suggest you prepare yourself.~ [CYRIC16] */
  IF ~~ THEN DO ~SetGlobal("BeginChallenge4","GLOBAL",4)
ClearAllActions()
StartCutSceneMode()
StartCutScene("cutch4c")~ EXIT
END
