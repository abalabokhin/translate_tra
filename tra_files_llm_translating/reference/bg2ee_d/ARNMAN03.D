// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNMAN03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNMAN03~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #38999 /* ~Heh... welcome to the guild, friend. We haven't met yet... me name's Cuchul. Burglar extraordinaire. Best rooftop crawler this side o' Waterdeep, aye.~ */
  IF ~!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("MAZZY")~ THEN EXIT
  IF ~IfValidForPartyDialogue("KELDORN")~ THEN EXTERN ~KELDORJ~ 114
  IF ~!IfValidForPartyDialogue("KELDORN")
IfValidForPartyDialogue("NALIA")~ THEN EXTERN ~NALIAJ~ 237
  IF ~!IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("NALIA")
IfValidForPartyDialogue("MAZZY")~ THEN EXTERN ~MAZZYJ~ 131
END

IF ~RandomNum(6,1)~ THEN BEGIN 1 // from:
  SAY #39003 /* ~I remember when I wandered into what looked like a mighty temptin' house... large, with lots o' windows. Turned out it were a house o' ill repute, if ye catch me drift.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #39004 /* ~Caught one o' the girls changin'... she didn't mind none. Yup... 'twas a good night. Came out even too, helpin' the girls throw out the drunks. Some of 'em was rich drunks.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,2)~ THEN BEGIN 3 // from:
  SAY #39005 /* ~You just mind yer manners when ye're around Aran. He's had more than a few close scrapes o' late. Assassination attempts... foolish ones, too.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #39006 /* ~Still can't believe Achon actually tried it. Foolhardy, if ye asks me. An' he was Aran's second an' everything. Goes t' show ye just can't tell these days.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,3)~ THEN BEGIN 5 // from:
  SAY #39008 /* ~This here's the lounge, in case ye were wonderin'. Ain't much in the way of service, but it's a place t' sit when ye ain't training. Ye gotta watch out fer that Pelanna... she'll work ye t' the bone, if she cares to.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,4)~ THEN BEGIN 6 // from:
  SAY #39010 /* ~Ye're plannin' on usin' the courses, maybe? Huntin' someone in the crawl or tryin' out the rafters? Watch out fer the trap room, though... the guildmaster there is a bit o' a sadist, if ye asks me.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,5)~ THEN BEGIN 7 // from:
  SAY #39011 /* ~Don't know why Aran bothers with that Tassa... Now Pelanna... there's a gal with th' business goin' on, if ye knows what I mean. She can whip me inta shape any time!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,6)~ THEN BEGIN 8 // from:
  SAY #39012 /* ~Heh... ye should'a seen the face on the mark I had last night. Big, round fella, right? Snorin' like there's no tomorrow, an' I sees he's got all this food on 'is belly. Fell asleep eatin' in bed, I guess.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #39014 /* ~Anyway, I sneaks around and lifts everythin', right? An' as I'm leavin', I'm thinking, "Boy, I is sure hungry." So I grabs some cake off 'is belly, an' he starts awake!~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #39016 /* ~His eyes are as big as plates, right? An' he starts hollerin' an' having a seizure an' all. An' I jus' calmly tips me hat to 'im an' says all polite-like, "Thank you fer the cake, fella."~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #39019 /* ~You think he says he's welcome or anythin'? Nope. But that's people for ya... it's all goin' downhill, if ye asks me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #39046 /* ~Heh... of course I shall, if ye wish. I jus' can't help starin' at the wee curves of yer leather, is all. Stirs the heart, it does.~ */
  IF ~~ THEN EXTERN ~ARNMAN04~ 8
END

IF ~~ THEN BEGIN 13 // from:
  SAY #39055 /* ~Hmmm... must be nigh on three months now. But I've been avoidin' Pelanna like the plague. She won't be convinced me trainin's done 'til I'm on me deathbed.~ */
  IF ~~ THEN EXTERN ~ARNMAN04~ 16
END

IF ~~ THEN BEGIN 14 // from:
  SAY #39057 /* ~Pfeh! Ye know 'tis just that the lovely sergeant has a thing for the Cuchul and little else, wee one.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #48660 /* ~I could show you a thing or three, m'lady, if you wished. Perhaps... over dinner?~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 238
END
