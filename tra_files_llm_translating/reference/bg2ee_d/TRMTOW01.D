// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRMTOW01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRMTOW01~

IF ~!Dead("cefald01")~ THEN BEGIN 0 // from:
  SAY #42804 /* ~Ya know... I used t' be a ranger meself. Mm-hmm. And I know why it is that all these animals are turnin' on us, I do.~ */
  IF ~~ THEN REPLY #42806 /* ~And why would that be?~ */ GOTO 1
  IF ~~ THEN REPLY #42807 /* ~You don't know what you're talking about.~ */ GOTO 3
  IF ~~ THEN REPLY #42808 /* ~Excuse me, I've got to go.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #42809 /* ~It's... it's the gods! They've turned on us all! We've done wrong here in Trademeet! We're supposed t' be fair an' all. Waukeen herself commanded it...~ */
  IF ~~ THEN REPLY #42810 /* ~Oh?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #42811 /* ~But now Waukeen's gone, an' everyone thinks that means they can go ahead an' cheat you. Nothin' here but cheats, thieves, and liars now, yep.~ */
  IF ~~ THEN REPLY #42813 /* ~And which would you be?~ */ GOTO 4
  IF ~~ THEN REPLY #42815 /* ~What does that have to do with you being a ranger?~ */ GOTO 5
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #42816 /* ~It doesn't seem so bad here.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.1 5.0
  SAY #42817 /* ~But I do! I do! Listen to me... it won't stop with the animals. Soon, the floods will come... an' the storms! Trademeet will be washed away, you'll see.~ */
  IF ~~ THEN REPLY #42818 /* ~So why is all this going to happen, do you think?~ */ GOTO 1
  IF ~~ THEN REPLY #42819 /* ~Okay. Whatever.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.2 2.0 3.1 5.3 6.1
  SAY #42820 /* ~Ahhh, ye're just going t' be washed away with the rest o' this blasted town. Just you watch. Hmph.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #42821 /* ~Nothin'. Jus' wanted you t' know that I was a good person... before I fell an' all. But I was cheated! Right here, which is worse. But it's all ending now!~ */
  IF ~~ THEN REPLY #42822 /* ~You don't know what you're talking about.~ */ GOTO 3
  IF ~Global("geniesgone","GLOBAL",0)~ THEN REPLY #42823 /* ~I don't think it's so bad here, despite what you say.~ */ GOTO 6
  IF ~~ THEN REPLY #42824 /* ~It won't end if I have anything to say about it.~ */ GOTO 7
  IF ~~ THEN REPLY #42825 /* ~Ending like your story, that is. I'll be going now.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 2.2 5.1
  SAY #42826 /* ~But it is... Trademeet's thick with thieves now! Genies 'ave come an' stopped all th' trade, takin' it for themselves. Druids killin' us... it's mighty bad.~ */
  IF ~~ THEN REPLY #42827 /* ~Well, I'll put a stop to all of that.~ */ GOTO 7
  IF ~~ THEN REPLY #42828 /* ~Ooookay, I'll just be going, then.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 5.2 6.0
  SAY #42829 /* ~Hmph. You can't stop th' gods. Trademeet's goin' to the Abyss in a handbasket, an' that's all I gots t' say.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
!Global("geniesgone","GLOBAL",1)~ THEN BEGIN 8 // from:
  SAY #42830 /* ~Hmph. Okay, so all th' animals have stopped attackin' us, but it's still jus' forestallin' the inevitable. We're still doomed. An' I gots proof, I do.~ */
  IF ~~ THEN REPLY #42836 /* ~And what proof would that be?~ */ GOTO 9
  IF ~~ THEN REPLY #42837 /* ~Oh, never mind. I'll be going.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #42839 /* ~Needs proof, do you? Them genies... they're infernal creatures, runnin' the show here. Takin' all the trade for themselves, and for what? I knows what for.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #42840 /* ~They're jus' waitin' for the big genie to come an' kill us all. The gods are angry. If not the genies, it'll be them Sythillisian ogres. One or the other.~ */
  IF ~~ THEN REPLY #42844 /* ~What genies are you talking about?~ */ GOTO 12
  IF ~~ THEN REPLY #42845 /* ~Sythillisian ogres?~ */ GOTO 14
  IF ~~ THEN REPLY #42846 /* ~You don't know what you're talking about.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 8.1 10.2
  SAY #42841 /* ~You're jus' like all th' others. The gods're going t' kill you too, as a blasphemer. An' then they're gonna kill me. Hmph.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #42847 /* ~You don't know about th' genies holdin' all o' Trademeet hostage? They owns everythin'... gold, supplies, food. An' they won't give none of it up.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #42850 /* ~An' what can we do 'bout it? Even if we weren't bein' attacked by th' animals, you can't fight that magic. Waukeen has abandoned us. We're doomed, doomed!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.1
  SAY #42851 /* ~Just outside o' Riatavin... thousands of monsters, all under a bunch o' ogres. Taken over half of Amn. Just let 'em all in to deal with the genies, I says.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #42852 /* ~Waukeen protected Trademeet once, but now she's all gone. Gone, gone. An' the gods are mad at us, that's what.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(5,1)~ THEN BEGIN 16 // from:
  SAY #42886 /* ~Things are all right in Trademeet. I knew it... I tried t' tell everyone, but they never listens t' me.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(5,2)~ THEN BEGIN 17 // from:
  SAY #42887 /* ~It... it's a sign! A sign! Waukeen is coming back, she is! An' she's goin' t' drive out every last one o' you cheats!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(5,3)~ THEN BEGIN 18 // from:
  SAY #42888 /* ~You! You're the ones that have been behind all o' the town's troubles! I knew you were nothing but trouble th' first time I laid eyes on you!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(5,4)~ THEN BEGIN 19 // from:
  SAY #42889 /* ~I'm told you're a hero. Hmph. You don't look like a bleedin' hero.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
RandomNum(5,5)~ THEN BEGIN 20 // from:
  SAY #42890 /* ~We're still doomed. I just knows it, I do.~ */
  IF ~~ THEN EXIT
END
