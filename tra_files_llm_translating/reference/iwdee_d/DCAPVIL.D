// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCAPVIL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCAPVIL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #19 /* Triggers after states #: 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 even though they appear after this state */
~  RandomNum(10,1)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #1874 /* ~We're going to die in here unless someone kills those... things.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #20 /* Triggers after states #: 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 even though they appear after this state */
~  RandomNum(10,2)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #1877 /* ~I'm scared out of my wits, I am.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  RandomNum(10,3)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #1878 /* ~Please, you *must* stop these lizard... things from eating us.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  RandomNum(10,4)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #1879 /* ~I wish Egenia were here. She'd help us through this.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  RandomNum(10,5)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #1880 /* ~I swear, had I a knife I'd have skinned those lizards myself.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  RandomNum(10,6)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #1882 /* ~We're all gonna die! Aaaugh! *sob* *sob*~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(10,7)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #1883 /* ~Ilmater protect us. If you can't do that, at least help us endure the suffering to come.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  RandomNum(10,8)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #1884 /* ~I *told* them. I said, "We're probably going to be abducted by lizard men." Did anyone listen to me? Nooooooo.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  RandomNum(10,9)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #1885 /* ~I'm so hungry, *I* could eat me. Heh. Uh, just kidding, of course.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 ~  RandomNum(10,10)
!Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #1888 /* ~At least we'll be warm when we die.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~  RandomNum(10,1)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #1889 /* ~You killed 'em! You actually did it! Ha HA!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 ~  RandomNum(10,2)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #1890 /* ~Oh, thank you! Thank you!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 ~  RandomNum(10,3)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #1891 /* ~We're free... we're finally free!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 ~  RandomNum(10,4)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #1893 /* ~About time. You'd think you were building an ice castle before you got rid of those lizard men. I almost *died*, you know.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 ~  RandomNum(10,5)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #1894 /* ~Whew. Thank Waukeen we're out of that. I sure hope someone knows the way down to the village.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 ~  RandomNum(10,6)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #1895 /* ~I can't wait to get back to Kuldahar!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #14 ~  RandomNum(10,7)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 16 // from:
  SAY #1896 /* ~If you hadn't come right when ya did, I'd a kicked those lizard arses up and down this mountain.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #15 ~  RandomNum(10,8)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 17 // from:
  SAY #1897 /* ~I wonder what happened to that elf who tried to help us.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #16 ~  RandomNum(10,9)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #1898 /* ~I'll never forget this horrid place.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #17 ~  RandomNum(10,10)
Global("SPRITE_IS_DEADLIZARD_KING","GLOBAL",1)
~ THEN BEGIN 19 // from:
  SAY #1899 /* ~Time to make me some lizard skin boots. Ha! That'll show 'em.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #18 ~  True()
~ THEN BEGIN 20 // from:
  SAY #1900 /* ~I'll never go up in these mountains again, that's for sure.~ */
  IF ~~ THEN EXIT
END
