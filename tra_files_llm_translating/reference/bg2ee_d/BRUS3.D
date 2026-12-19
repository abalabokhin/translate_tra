// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BRUS3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BRUS3~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #49690 /* ~I did nae think I'd be talkin' to you louts again, but I do what my uncle Gaelan says whenever I can.~ */
  IF ~~ THEN DO ~SetGlobal("SpawnBrus","GLOBAL",2)
SetGlobal("ImTooSexyForThisBrus","GLOBAL",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #49691 /* ~Anyways, Gaelan Bayle wants you to come see him before you go making any rash decisions. Says he wants to sweeten the deal.~ */
  IF ~~ THEN REPLY #49692 /* ~How would he know I've a decision to make? Am I being followed?~ */ GOTO 2
  IF ~~ THEN REPLY #49693 /* ~You run and tell him that I'll be there just as soon as I can.~ */ GOTO 3
  IF ~~ THEN REPLY #49694 /* ~I don't need him anymore. Others are apparently looking to hire me.~ */ GOTO 4
  IF ~~ THEN REPLY #49695 /* ~Fine, I'll go, but if he can't match the new offer I've been given, he's out of luck.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #49770 /* ~Don't look at me. I just do what I'm told. He said to tell you the offer is sweeter, so here I am.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.3
  SAY #49771 /* ~Sure thing, but don't keep him waiting too long. I'll look like a liar if you don't show up to see him.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #49772 /* ~Couldn't hurt to hear him out. I was told about who might be talking to you, and they ain't a way to stay safe in this town.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 4.0
  SAY #49773 /* ~Anyway, just go see Gaelan before you go see... *ahem*... your new contact. I only get paid if I get you to see him, and it won't take long, you know.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
