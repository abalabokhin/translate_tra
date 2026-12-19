// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHINN02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHINN02~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #33814 /* ~There're a lot o' things t' be said about yer inn, Vince... but "humble" ain't the one I would be pickin', aye?~ */
  IF ~~ THEN EXTERN ~UHINN01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #33816 /* ~ 'At's a lotta rot. Ye hears that name from a Sembian trader, an' suddenly ye're puttin' on airs. Pfeh!~ */
  IF ~~ THEN EXTERN ~UHINN01~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #33822 /* ~Ye're not gonna go into that rot again, are ye?~ */
  IF ~~ THEN EXTERN ~UHINN01~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #33824 /* ~Well...~ */
  IF ~~ THEN EXTERN ~UHINN01~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #33829 /* ~Jus' don't mind the rodents while ye're sleepin'...~ */
  IF ~~ THEN EXTERN ~UHINN01~ 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #33832 /* ~...that's if ye can stand th' stench...~ */
  IF ~~ THEN EXTERN ~UHINN01~ 9
END

IF ~~ THEN BEGIN 6 // from:
  SAY #33834 /* ~I jus' took one this morning, Vince... but ye're a peach fer offerin'.~ */
  IF ~~ THEN EXTERN ~UHINN01~ 10
END

IF ~~ THEN BEGIN 7 // from:
  SAY #33839 /* ~Don' know why they jus' didn't kill her...~ */
  IF ~~ THEN EXTERN ~UHINN01~ 14
END

IF ~~ THEN BEGIN 8 // from:
  SAY #33842 /* ~Ha ha! This is whar it gets right funny, yer story!~ */
  IF ~~ THEN EXTERN ~UHINN01~ 16
END

IF ~~ THEN BEGIN 9 // from:
  SAY #33851 /* ~I remember 'em... 'ey were all right. Fer mages. Lots nicer 'an that Jermien feller. Now he should go an' soak 'is head.~ */
  IF ~~ THEN EXTERN ~UHINN01~ 21
END

IF ~~ THEN BEGIN 10 // from:
  SAY #33857 /* ~A copy or two? More like ye gots a whole storeroom full o' copies of that journal, ye bleedin' banana!~ */
  IF ~~ THEN EXTERN ~UHINN01~ 24
END

IF ~~ THEN BEGIN 11 // from:
  SAY #33859 /* ~More an' like ye wrote th' journal yerself, I'd wager!~ */
  IF ~~ THEN EXTERN ~UHINN01~ 25
END

IF ~~ THEN BEGIN 12 // from:
  SAY #33861 /* ~See? No one wants t' hear yer stoopid stories, Vince.~ */
  IF ~~ THEN EXTERN ~UHINN01~ 26
END

IF ~~ THEN BEGIN 13 // from:
  SAY #33866 /* ~More 'an like they shut ye up once 'ey could get a word in edgewise, aye?~ */
  IF ~~ THEN EXTERN ~UHINN01~ 28
END

IF ~~ THEN BEGIN 14 // from:
  SAY #33875 /* ~Egad! Somebody actually wants t' hear his cockamamy tripe?~ */
  IF ~~ THEN EXTERN ~UHINN01~ 30
END

IF ~~ THEN BEGIN 15 // from:
  SAY #33884 /* ~Ha ha! 'Tis a sting! A sting on ye, Vince!~ */
  IF ~~ THEN EXTERN ~UHINN01~ 32
END

IF ~~ THEN BEGIN 16 // from:
  SAY #17064 /* ~Maybe ye can make up th' business by rentin' rooms to them ogres, aye? How about cleanin' up after them fellers, aye?~ */
  IF ~~ THEN EXTERN ~UHINN01~ 34
END

IF ~~ THEN BEGIN 17 // from:
  SAY #33897 /* ~Awww... poor Vince has a room full o' them "Umar Witch Project" journals an' no more killin' an' misery t' sell 'em with. Tsk.~ */
  IF ~~ THEN EXTERN ~UHINN01~ 35
END

IF WEIGHT #2 /* Triggers after states #: 28 27 even though they appear after this state */
~  True()
~ THEN BEGIN 18 // from:
  SAY #33900 /* ~Unless ye gots yerself a horse hidden under all that there armor, ye should be talkin' to Vince an' not me, aye?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #37915 /* ~Aww... ye're not gonna make me work, are ye?~ */
  IF ~~ THEN EXTERN ~UHINN01~ 38
END

IF ~~ THEN BEGIN 20 // from:
  SAY #37919 /* ~Izzat why ye're whisperin' there, Vinny? 'Fraid the minister might walk in, aye?~ */
  IF ~~ THEN EXTERN ~UHINN01~ 41
END

IF ~~ THEN BEGIN 21 // from:
  SAY #37925 /* ~It's just th' bleedin' ranger, more like. Ye didn't fawn like this over Merella, now, did ye?~ */
  IF ~~ THEN EXTERN ~UHINN01~ 44
END

IF ~~ THEN BEGIN 22 // from:
  SAY #37926 /* ~Went an' shooed off 'at feller who was diggin' all th' holes in the forest west o' here. Some lord or somethin'. Good riddance, says I.~ */
  IF ~~ THEN EXTERN ~UHINN01~ 45
END

IF ~~ THEN BEGIN 23 // from:
  SAY #37927 /* ~Right. Like ye didn't knows about 'em orogs... or whatever they were. They would o' liked this inn, I'm sure of that!~ */
  IF ~~ THEN EXTERN ~UHINN01~ 46
END

IF ~~ THEN BEGIN 24 // from:
  SAY #37928 /* ~Killed yer precious Umar, too. Hehehe... an' here you were screamin' like a banshee, sure as sin that she'd come back now t' kill ye!~ */
  IF ~~ THEN EXTERN ~UHINN01~ 47
END

IF ~~ THEN BEGIN 25 // from:
  SAY #37947 /* ~Relax there, Vinny... she ain't gonna come an' kill ye personally just 'cause ye're selling those books.~ */
  IF ~~ THEN EXTERN ~UHINN01~ 52
END

IF ~~ THEN BEGIN 26 // from:
  SAY #37954 /* ~He don't know nuthin'...~ */
  IF ~~ THEN EXTERN ~UHINN01~ 55
END

IF WEIGHT #0 ~  GlobalGT("rangerprotector","GLOBAL",0)
!GlobalGT("rangerprotector","GLOBAL",4)
!Dead("uhinn01")
~ THEN BEGIN 27 // from:
  SAY #37957 /* ~So ye're a ranger... 'at doesn't impress me none. Shoot, my gramma could kick yer arse, sure enough.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Dead("uhinn01")
~ THEN BEGIN 28 // from:
  SAY #37958 /* ~Well, now ya gone an' done it. 'At was my meal ticket there, ye bleedin' fool. *sigh* Now wot am I gonna do?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
