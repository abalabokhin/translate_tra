// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRCAR01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRCAR01~

IF ~NumTimesTalkedTo(0)
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #47031 /* ~Greetings. I am Raafee, the caravan master for our group. At least, I was until those damned djinn drove me out of business.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47032 /* ~Waukeen would never 'ave allowed this to happen if she were still alive to watch over us. Those genies have moved in and swallowed all the trade routes.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #47033 /* ~They mesmerizes every caravan that comes in, including mine. They makes ye take a poor penny for all yer goods, and there's nothing Lord Logan Coprith can do.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #47034 /* ~Bah! It makes my mouth swim with bile. I don't know if I'll even have enough coin to have the caravan return to Murann now.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 4 // from:
  SAY #47035 /* ~I can do little for ye until them genies be gone... and then I must find supply for this town. Talk to the head o' the merchant guild... Busya be her name.~ */
  IF ~~ THEN EXIT
END

IF ~Global("geniesgone","GLOBAL",1)
!Dead("cefald01")~ THEN BEGIN 5 // from:
  SAY #47036 /* ~Raafee thanks ye, my <LADYLORD>. I'll soon be restorin' this town to proper business... despite the danger from these animal attacks. But we'll fare well enough.~ */
  IF ~~ THEN EXIT
END

IF ~Global("geniesgone","GLOBAL",1)
Dead("cefald01")
RandomNum(3,1)~ THEN BEGIN 6 // from:
  SAY #47037 /* ~Ye're a true hero... the roads be safe, an' now Raafee can refill the shops of Trademeet. The merchant guild has paid me well to ply the trade lanes once again.~ */
  IF ~~ THEN EXIT
END

IF ~Global("geniesgone","GLOBAL",1)
Dead("cefald01")
RandomNum(3,2)~ THEN BEGIN 7 // from:
  SAY #47038 /* ~Ye've saved me family from destitution, friend. I wish there were some way I could repay ye. Hopefully the lord o' this place has rewarded ye well.~ */
  IF ~~ THEN EXIT
END

IF ~Global("geniesgone","GLOBAL",1)
Dead("cefald01")
RandomNum(3,3)~ THEN BEGIN 8 // from:
  SAY #47039 /* ~I be sorry, but I can't talk now. I must ready the drivers to head back to Murann. Now that the troubles are over, we've been commissioned to restock the town!~ */
  IF ~~ THEN EXIT
END
