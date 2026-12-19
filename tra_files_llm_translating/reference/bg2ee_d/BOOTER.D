// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOOTER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOOTER~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #36533 /* ~Oy... I'm Booter, th' official torturer of th' guild here. 'Tis a foin job, ye sees... an' it requires more skill than anyone thinks, aye?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #36534 /* ~But... ye don't wanna be listenin' to me talk, I be sure. Ye're here t' talk to the Shadowmaster, ain't ye? He's not much fer me skills, but he appreciates 'em, shore enough. I wouldn't get 'im mad, aye?~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #36535 /* ~If ye want 'im, though, 'e's in his room... probably with 'is little girl there, Tassa. Mmmmm... I'd shore like t' listen to 'er scream...~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #36536 /* ~...oh! Errr... excuse me. Drifted off fer a moment. Ye just goes off an' sees 'im now. Booter will be gettin' back t' work.~ */
  IF ~!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("JAHEIRA")~ THEN EXIT
  IF ~IfValidForPartyDialogue("KELDORN")~ THEN EXTERN ~KELDORJ~ 129
  IF ~!IfValidForPartyDialogue("KELDORN")
IfValidForPartyDialogue("ANOMEN")~ THEN EXTERN ~ANOMENJ~ 199
  IF ~!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("ANOMEN")
IfValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~JAHEIRAJ~ 373
END

IF ~RandomNum(5,1)~ THEN BEGIN 4 // from:
  SAY #36537 /* ~Torture's a foin job... requires just the right touch, ye sees? Don't want t' put the nails in too far, aye? Or burn too much flesh? Tsk. It jus' wouldn't be roit.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)~ THEN BEGIN 5 // from:
  SAY #36538 /* ~One time, the Shadowmaster brought someone down 'ere, aye? I kept 'im alive for sixteen days, I did. Screamed so much he died of a sore throat! Ha ha ha... jus' kiddin', really.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)~ THEN BEGIN 6 // from:
  SAY #36539 /* ~Ain't nothin' worse 'en cleanin' an iron maiden, ye knows? Tsk.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)~ THEN BEGIN 7 // from:
  SAY #36540 /* ~Ye jus' gets on with yer business... unless ye'd like a demonstration, aye? Care t' try the rack... stretch ye out a bit?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)~ THEN BEGIN 8 // from:
  SAY #36541 /* ~Where'd I leave me pliers...? Must be around 'ere somewhere...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #38966 /* ~Come on back t' the table, boy! Looks like I got another one for ye t' clean up after. And... oh, yeah... bring th' saw.~ */
  IF ~~ THEN EXTERN ~ARNBOY01~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #38969 /* ~Heh... I lose more good apprentices that way, it seems. Ah well. There was always that fella wi' the pug nose. He jus' vomited at th' screamin'.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #39100 /* ~Now, what's all th' bloody noise about? It's not like I'm goin' to remove the red-hot poker simply 'cause you start pleadin' for mercy, now, is it?~ */
  IF ~~ THEN EXTERN ~ARNMAN07~ 1
END

IF ~~ THEN BEGIN 12 // from:
  SAY #39102 /* ~Now, now, ye should have thought about that before you went and murdered your guild partners and their families. Now careful, your moving might cause real damage here, an' then where would I be?~ */
  IF ~~ THEN EXTERN ~ARNMAN07~ 2
END

IF ~~ THEN BEGIN 13 // from:
  SAY #39104 /* ~Tsk. I don't think you really appreciate the level of craftsmanship you're receiving here. We've been at this for, what? Four days? And you've only passed out twice.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #39105 /* ~Do you know how hard that is? Ahhhh... the lack of appreciation sometimes.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #39106 /* ~Hmmm. Douglas... find me th' pliers. Time our guest here found some respect for the craft.~ */
  IF ~~ THEN EXTERN ~ARNBOY01~ 4
END

IF ~~ THEN BEGIN 16 // from:
  SAY #39111 /* ~Come, now, Douglas. How're you supposed t' learn anythin' if ye doesn't watch, aye? Are ye being sick in th' corner? Again? Well, ye're goin' to have t' clean it, this—~ */
  IF ~~ THEN EXTERN ~ARNMAN07~ 3
END

IF ~~ THEN BEGIN 17 // from:
  SAY #39114 /* ~Tarnation! Loviatar's bane! Look what yer distraction 'as done now, Douglas. I wasn't lookin', an' now 'e's dead. Tsk. Shoddy, just shoddy.~ */
  IF ~~ THEN EXTERN ~ARNBOY01~ 6
END

IF ~~ THEN BEGIN 18 // from:
  SAY #39117 /* ~Well, you'll learn. We all did, 'ere. No loss, this fellow. Killed his fellows over a mere pittance of gold. A thief is a thief, but he was plain old scum.~ */
  IF ~!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("MAZZY")
!IfValidForPartyDialogue("VALYGAR")~ THEN EXIT
  IF ~IfValidForPartyDialogue("JAHEIRA")~ THEN EXTERN ~JAHEIRAJ~ 374
  IF ~!IfValidForPartyDialogue("JAHEIRA")
IfValidForPartyDialogue("MAZZY")~ THEN EXTERN ~MAZZYJ~ 141
  IF ~!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("MAZZY")
IfValidForPartyDialogue("VALYGAR")~ THEN EXTERN ~VALYGARJ~ 56
END

IF ~~ THEN BEGIN 19 // from:
  SAY #48927 /* ~ 'Ey, that's my motto too. Good on you, m'lady.~ */
  IF ~~ THEN EXIT
END
