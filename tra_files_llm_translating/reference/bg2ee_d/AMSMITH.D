// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMSMITH.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMSMITH~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #71945 /* ~Why... hello there. Hm. It's not often I get people barging into my shop. It's the reason I chose such a remote locale for my research, after all.~ */
  IF ~~ THEN REPLY #71946 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #71947 /* ~What kind of research?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 18.1
  SAY #71949 /* ~Yes, well, so long then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #71950 /* ~Who am I? My name is Kerrick, which will mean absolutely nothing to you, I'm sure. My work with machinery is of renown only amongst gnomes of a similar technological bent as myself.~ */
  IF ~~ THEN REPLY #71951 /* ~You work with machinery?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.0
  SAY #71952 /* ~Well, you will no doubt ridicule me for my work. So many others have, after all. But I'm used to it, so I suppose I can tell you something about what I do.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #71953 /* ~I make armor. Weapons, too. Powerful, powerful armor and weapons. It's a process I've been honing for years and years... searching for a way to tap into the power of, ah... well...~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #71954 /* ~...no, no. I can't go on having folks laughing at me. I can't bear it. Just... just go away, you. I'm sure you have lots of adventures to be on about. Don't mind me.~ */
  IF ~~ THEN REPLY #71955 /* ~Can you make some armor and weapons for me?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #71957 /* ~*sigh* If you had the appropriate material, then... perhaps. But I deal with very specific requirements. It... well, you wouldn't understand.~ */
  IF ~~ THEN REPLY #71958 /* ~Do I have the material you need?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 18.0
  SAY #71959 /* ~Well, let me see your belongings. It'll just be a quick look...~ */
  IF ~OR(3)
PartyHasItem("misc47")
PartyHasItem("misc5o")
PartyHasItem("misccb")~ THEN GOTO 9
  IF ~!PartyHasItem("misc47")
!PartyHasItem("misc5o")
!PartyHasItem("misccb")~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #71960 /* ~No. No, you don't have anything I need. I... I don't want to discuss it. Please... leave me to my work.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #71961 /* ~Ooo! What's this?~ */
  IF ~PartyHasItem("misc47")
PartyHasItem("misc5o")
PartyHasItem("misccb")~ THEN GOTO 15
  IF ~PartyHasItem("misc47")
OR(2)
!PartyHasItem("misc5o")
!PartyHasItem("misccb")~ THEN GOTO 10
  IF ~PartyHasItem("misc5o")
OR(2)
!PartyHasItem("misc47")
!PartyHasItem("misccb")~ THEN GOTO 11
  IF ~PartyHasItem("misccb")
OR(2)
!PartyHasItem("misc47")
!PartyHasItem("misc5o")~ THEN GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #71962 /* ~Golden pantaloons! And a most fascinating specimen as well! Most remarkable! Most people just don't understand the special, inherent magical qualities of a good pair of pantaloons!~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 9.2
  SAY #71963 /* ~Silver pantaloons! And a most fascinating specimen as well! Most remarkable! Most people just don't understand the special, inherent magical qualities of a good pair of pantaloons!~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 9.3
  SAY #71964 /* ~Bronze pantalettes! And a most fascinating specimen as well! Most remarkable! Most people just don't understand the special, inherent magical qualities of a good pair of pantalettes!~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 10.0 11.0 12.0
  SAY #71965 /* ~I commend you for your good taste, my <LADYLORD>! If you had, say, a trio of such specimens... specifically in the golden, silver, *and* bronze varieties... well, I could make you an outfit which the gods themselves would fear!~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #71966 /* ~Laugh as you may, should you ever come across such objects... well, do come and see me again!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 9.0
  SAY #71967 /* ~Golden pantaloons! My, my! And... and silver pantaloons too! *gasp* A... a complete set! Bronze pantalettes! Gold, silver, *and* bronze! Merciful heavens!~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #71968 /* ~My <LADYLORD>! It is so rare to find three such extraordinary specimens! If... if you would allow me to work, I could put them through the Pantaloon Ergo-Magical Transmogrifier right now!~ */
  IF ~~ THEN REPLY #71969 /* ~The... um... ergo what?~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #71970 /* ~Oh, never mind, never mind... just allow me to demonstrate!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cutpanta")~ EXIT
END

IF ~NumTimesTalkedToGT(0)
!Global("PantArmorDone","GLOBAL",1)~ THEN BEGIN 18 // from:
  SAY #71971 /* ~Hello again. Back from your travels already?~ */
  IF ~~ THEN REPLY #71972 /* ~You mentioned materials you need to work... do I have what you need now?~ */ GOTO 7
  IF ~~ THEN REPLY #71973 /* ~Just passing through.~ */ GOTO 1
END

IF ~Global("PantArmorDone","GLOBAL",1)~ THEN BEGIN 19 // from:
  SAY #71974 /* ~There! A fully functional set of Power Pantaloon Battle Armor! And everything appears to be in the green! Amazing! I did it!~ */
  IF ~~ THEN DO ~GiveItemCreate("secret01",LastTalkedToBy(),0,0,0)
GiveItemCreate("secret02",LastTalkedToBy(),0,0,0)
GiveItemCreate("secret03",LastTalkedToBy(),0,0,0)
GiveItemCreate("secret04",LastTalkedToBy(),0,0,0)
GiveItemCreate("secret05",LastTalkedToBy(),0,0,0)~ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #71975 /* ~Enjoy your outfit, my good <MANWOMAN>. Me, I've got to bring my notes to the university! Those gnomes will have to stop laughing at me now! Ha hahahaha!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
