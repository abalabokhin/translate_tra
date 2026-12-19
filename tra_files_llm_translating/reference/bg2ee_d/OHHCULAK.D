// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHCULAK.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHCULAK~

IF ~  Global("OHH_culak","OH7300",1)
~ THEN BEGIN 0 // from:
  SAY #85563 /* ~Eh? Who are you? What are you doing here?~ */
  IF ~~ THEN REPLY #85578 /* ~My name is <CHARNAME>. I'm looking for a lich.~ */ DO ~SetGlobal("OHH_culak","OH7300",2)
~ GOTO 1
  IF ~~ THEN REPLY #85579 /* ~Your neighbors have been complaining about giant spiders. I'm here to clear the area out.~ */ DO ~SetGlobal("OHH_culak","OH7300",2)
~ GOTO 5
  IF ~~ THEN REPLY #85580 /* ~I'm killing a short, strange little man.~ */ DO ~SetGlobal("OHH_culak","OH7300",2)
~ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #85564 /* ~You're LOOKING for Korkorran? That's a new one. Most do everything in their power to avoid him.~ */
  IF ~~ THEN REPLY #85581 /* ~Do you know where I can find him?~ */ GOTO 7
  IF ~~ THEN REPLY #85582 /* ~You seem happy enough to be here.~ */ GOTO 2
  IF ~~ THEN REPLY #85583 /* ~It's not impossible to destroy someone you can't locate. But it does tend to make things easier.~ */ GOTO 9
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #85565 /* ~Aye, well, you've got to go where the power is, don't you?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #85566 /* ~What are you doing here again?~ */
  IF ~~ THEN REPLY #85584 /* ~Leaving.~ */ GOTO 14
  IF ~~ THEN REPLY #85585 /* ~Just looking around. Say, do you know if your pets have any relatives in Zakhara?~ */ GOTO 10
  IF ~~ THEN REPLY #85586 /* ~It looks like I'm killing a gnome.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #85567 /* ~You may want to look again, <PRO_RACE>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1
  SAY #85568 /* ~That was a joke, yes? Yes. Yes, it was.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.2
  SAY #85569 /* ~SHORT?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.0
  SAY #85570 /* ~It's a labyrinth, moron. Where do you think you'll find him?~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #85571 /* ~Actually, now that I think of it, you'll not find him at all.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.2
  SAY #85572 /* ~Oho, you're one of those, are you? That's a shame.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.1
  SAY #85573 /* ~They are from Zakhara. How did you know?~ */
  IF ~~ THEN REPLY #85587 /* ~I saw some spiders there that were practically identical. It's a small world, isn't it?~ */ GOTO 11
  IF ~~ THEN REPLY #85588 /* ~I think I met their mother once. Does the name Raffiyah mean anything to you?~ */ GOTO 12
  IF ~~ THEN REPLY #85589 /* ~I killed some just like them in a crypt there once. Good times.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #85574 /* ~It is, it is. Ah, you know I'm going to kill you now, right?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #85575 /* ~Let me think, let me think... Mmmnnnno. No, doesn't ring any bells. Ah, you realize I'm going to kill you now, right?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.2
  SAY #85576 /* ~You're rather an unpleasant person, you know that? I believe I'll kill you now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 3.0
  SAY #85577 /* ~No. No, I don't believe you'll be doing that. Not under your own power, at any rate.~ */
  IF ~~ THEN EXIT
END
