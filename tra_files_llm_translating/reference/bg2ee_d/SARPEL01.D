// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARPEL01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARPEL01~

IF ~Global("ToldVampires","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #71684 /* ~I'm not insane, I'm not!~ */
  IF ~~ THEN REPLY #71685 /* ~Err... excuse me?~ */ GOTO 2
  IF ~~ THEN REPLY #71686 /* ~Could have fooled me.~ */ GOTO 2
  IF ~~ THEN REPLY #71687 /* ~I've no time to talk with the likes of you. Excuse me.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 7.4
  SAY #71688 /* ~Just... just don't go out at night! Don't do it! Don't say I didn't warn you!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,30)~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #71689 /* ~Nobody believes me. Why would they? After all that's been going on in Saradush, why even think about the fact that there are monsters amongst us, preying on us?~ */
  IF ~~ THEN REPLY #71690 /* ~Whoa, slow down. What are you talking about?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #71691 /* ~You... you're right. I'm babbling, aren't I? It's just that I know that they're searching for me. They know that I know about them. The nights aren't safe for me, and I can't even flee the city!~ */
  IF ~~ THEN REPLY #71692 /* ~Know about who?~ */ UNSOLVED_JOURNAL #73961 /* ~Dealing with Gromnir

A man by the name of Peltje was babbling about a group of vampires in the city masquerading as prostitutes. They base in the sewers, apparently, and might serve as a way to get inside the sewers... if a dangerous one. Then again, this Peltje could be as insane as he claims he isn't.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #71693 /* ~The vampires! The courtesans... some of them, anyway... they started disappearing after the siege began. No one knew where they went. And then... they started to reappear... changed...~ */
  IF ~~ THEN DO ~SetGlobal("ToldVampires","GLOBAL",1)~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #71694 /* ~Nobody noticed because of the siege, but it's true! They've moved down into the old prison. Their lair is there, I swear! And they come to this bar at night to feed on their customers!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #71695 /* ~I have no idea how many there are now. So many people die every day here; what's a few more? I was taken down to the prison myself... but I got away. And now they hunt for me.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #71696 /* ~I know I sound crazy. Nobody wants to listen to me, but it's true! I'm a dead man!~ */
  IF ~~ THEN REPLY #71697 /* ~What are you going to do about it?~ */ GOTO 8
  IF ~~ THEN REPLY #71698 /* ~I could protect you, you know. I'm not scared of vampires.~ */ GOTO 9
  IF ~~ THEN REPLY #71699 /* ~How do you get down to this prison?~ */ GOTO 10
  IF ~~ THEN REPLY #71715 /* ~If they come here to the bar to feed, then what are you doing here?~ */ GOTO 13
  IF ~~ THEN REPLY #71700 /* ~Oh, you're crazy, all right. Get lost.~ */ GOTO 1
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #71701 /* ~Do about it? Ha ha! I'm going to die, obviously! Unless... unless I can hide! I've got to hide! Torm help me, I've got to hide!~ */
  IF ~~ THEN DO ~ApplySpellRES("runrun",Myself)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #71703 /* ~You're not...? Then... you must be one of them! You work for them! You came to bring me to them, didn't you? I've got to get out of here! Aaaaah!~ */
  IF ~~ THEN DO ~ApplySpellRES("runrun",Myself)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #71704 /* ~Go down? Well... I guess all you have to do is, um, hire one of the courtesans, right? Just wait here in the bar until they come. But... why would you want to go down there?~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #71705 /* ~Never mind. I don't want to know. I've got my own hide to think about. Excuse me.~ */
  IF ~~ THEN DO ~ApplySpellRES("runrun",Myself)
EscapeArea()~ EXIT
END

IF ~Global("ToldVampires","GLOBAL",1)~ THEN BEGIN 12 // from:
  SAY #71706 /* ~Aaah! Oh... sorry, you frightened me there. I... I should get going. You never know when they're going to come for me...~ */
  IF ~~ THEN DO ~ApplySpellRES("runrun",Myself)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 7.3
  SAY #71716 /* ~I... I don't know. I... you're right. What am I doing here? Why did I come back?! I've got to get away! I've got to get away!~ */
  IF ~~ THEN DO ~ApplySpellRES("runrun",Myself)
EscapeArea()~ EXIT
END
