// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SPECH1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SPECH1~

IF ~!PartyHasItem("MISC5E")
!Dead("spech2")
!StateCheck("spech2",STATE_SLEEPING)
!Dead("spech3")
!StateCheck("spech3",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #23076 /* ~Hhhhhhhere is the secret place, where none may come that are not one and the same. ~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToSpectres","GLOBAL",1)
~ EXTERN ~SPECH2~ 0
END

IF ~~ THEN BEGIN 1 // from: 5.0 6.0
  SAY #23102 /* ~Ask as you will what you wish to know, and the guardians will answer as best as they can. We have seen much and know the old songs, though the first singing be forgotten.~ */
  IF ~~ THEN REPLY #22995 /* ~What is this place?~ */ EXTERN ~SPECH2~ 1
  IF ~~ THEN REPLY #23011 /* ~What manner of creatures are you?~ */ EXTERN ~SPECH3~ 1
  IF ~~ THEN REPLY #23014 /* ~There was a thief captured here not long ago. What happened to him?~ */ GOTO 2
  IF ~~ THEN REPLY #23029 /* ~What is there here that someone would want to steal?~ */ EXTERN ~SPECH3~ 3
  IF ~~ THEN REPLY #23031 /* ~How does someone become a Harper?~ */ EXTERN ~SPECH3~ 4
  IF ~~ THEN REPLY #23032 /* ~Nothing. I will leave you alone.~ */ EXTERN ~SPECH3~ 5
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #23155 /* ~A thief? A thief that despoils Harper soil is forbidden from touching it again until penance given. They are above the soil, that they might see it and know loss.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #47873 /* ~Find out what happened to Montaron

The guardians on the second floor do not seem to attack those who are wearing the Harper amulets. I asked about Montaron, but all I got as a response was that "those who defile Harper soil are forbidden to touch it. They are above the soil, that they might see it and know loss." ...whatever that means.~ */ EXTERN ~SPECH3~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #23259 /* ~Patience and works of good that help the balance: These are their own reward, but in time they may foster recognition of the like-minded.~ */
  IF ~~ THEN EXTERN ~SPECH2~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #23280 /* ~Those who Harp are never truly alone.~ */
  IF ~~ THEN EXIT
END

IF ~PartyHasItem("MISC5E")
NumTimesTalkedTo(0)
!Dead("spech2")
!StateCheck("spech2",STATE_SLEEPING)
!Dead("spech3")
!StateCheck("spech3",STATE_SLEEPING)~ THEN BEGIN 5 // from:
  SAY #23281 /* ~You bear the mark of one and the same. Here you are welcome and may rest in safety. ~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToSpectres","GLOBAL",1)
~ GOTO 1
END

IF ~PartyHasItem("MISC5E")
!Dead("spech2")
!StateCheck("spech2",STATE_SLEEPING)
!Dead("spech3")
!StateCheck("spech3",STATE_SLEEPING)~ THEN BEGIN 6 // from:
  SAY #23289 /* ~Again our words are yours to hear for the listening.~ */
  IF ~~ THEN GOTO 1
END
