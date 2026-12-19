// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SPECH2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SPECH2~

IF ~~ THEN BEGIN 0 // from:
  SAY #23093 /* ~Turn and return back from where you came, or suffer the might of we guardians. We can see all, so leave and begone.~ */
  IF ~~ THEN EXTERN ~SPECH3~ 0
END

IF ~~ THEN BEGIN 1 // from: 2.0 3.0
  SAY #23127 /* ~Here is where we guard the meeting. Here is where the membership may rest and be safe. Here is a Hold of the Harpers, one of many, one of few.~ */
  IF ~~ THEN REPLY #23130 /* ~What manner of creature are you again?~ */ EXTERN ~SPECH3~ 1
  IF ~~ THEN REPLY #23131 /* ~There was a thief captured here not long ago. What happened to him?~ */ EXTERN ~SPECH1~ 2
  IF ~~ THEN REPLY #23132 /* ~What is there here that someone would want to steal?~ */ EXTERN ~SPECH3~ 3
  IF ~~ THEN REPLY #23133 /* ~How does someone become a Harper?~ */ EXTERN ~SPECH3~ 4
  IF ~~ THEN REPLY #23134 /* ~Thanks, I'll leave you alone now.~ */ EXTERN ~SPECH3~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #23177 /* ~No possessions held or worn, a form that carries its own feathered coat. To show that material things come and go, and that some do not need them at all.~ */
  IF ~~ THEN REPLY #23274 /* ~And this place? What was it?~ */ GOTO 1
  IF ~~ THEN REPLY #23275 /* ~What manner of creature are you?~ */ EXTERN ~SPECH3~ 1
  IF ~~ THEN REPLY #23276 /* ~But what is there here that someone would want to steal?~ */ EXTERN ~SPECH3~ 3
  IF ~~ THEN REPLY #23277 /* ~How does someone become a Harper?~ */ EXTERN ~SPECH3~ 4
  IF ~~ THEN REPLY #23278 /* ~I will leave you alone to your musings.~ */ EXTERN ~SPECH3~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #23264 /* ~There is no membership to seek; there is only your own path to follow. Harpers seek out their own in time.~ */
  IF ~~ THEN REPLY #23266 /* ~And this place again? What is it to the Harpers?~ */ GOTO 1
  IF ~~ THEN REPLY #23267 /* ~You are unique to Harper service. What manner of creatures are you?~ */ EXTERN ~SPECH3~ 1
  IF ~~ THEN REPLY #23268 /* ~There was a thief captured here not long ago. What would the Harpers have done with him?~ */ EXTERN ~SPECH1~ 2
  IF ~~ THEN REPLY #23269 /* ~What is there here that someone would want to steal?~ */ EXTERN ~SPECH3~ 3
  IF ~~ THEN REPLY #23270 /* ~I am out of questions. I will leave you alone now.~ */ EXTERN ~SPECH3~ 5
END

IF ~PartyHasItem("MISC5E")
NumTimesTalkedTo(0)
!Dead("spech1")
!StateCheck("spech1",STATE_SLEEPING)
!Dead("spech3")
!StateCheck("spech3",STATE_SLEEPING)~ THEN BEGIN 4 // from:
  SAY #23287 /* ~You bear the mark of one and the same. Here you are welcome and may rest in safety. ~ */
  IF ~~ THEN EXTERN ~SPECH1~ 1
END

IF ~PartyHasItem("MISC5E")
!Dead("spech1")
!StateCheck("spech1",STATE_SLEEPING)
!Dead("spech3")
!StateCheck("spech3",STATE_SLEEPING)~ THEN BEGIN 5 // from:
  SAY #23291 /* ~Again our words are yours to hear for the listening.~ */
  IF ~~ THEN EXTERN ~SPECH1~ 1
END
