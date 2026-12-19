// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MELISS01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MELISS01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #67572 /* ~I am here. Speak quickly.~ [MELISS07] */
  IF ~~ THEN EXTERN ~SOLAR~ 62
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67574 /* ~I am no dead thing! You have called a piece of a living goddess to you... however you have done it. Should I become aware of what you have done, you will pay dearly!~ [MELISS08] */
  IF ~~ THEN EXTERN ~SOLAR~ 63
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67576 /* ~It will soon enough. Everything has happened as I wished it... and this will be no different. All of Bhaal's essence will be mine!~ [MELISS09] */
  IF ~~ THEN EXTERN ~SOLAR~ 64
END

IF ~~ THEN BEGIN 3 // from:
  SAY #67578 /* ~True enough! So be it. My name is Amelyssan the Blackhearted, High Matriarch and greatest Deathstalker of my Lord Murder's Bhaalist temple. 'Twas I who led all the chants in his holy name!~ [MELISS10] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #67579 /* ~ 'Twas I who harbored his avatar when the Lord of Murder was cast down to walk amongst us in the Time of Troubles. To his greatest priestess did he come for succor!~ [MELISS11] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut243c")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #67581 /* ~One of his priesthood needed to have access to the essence that would be collected from the Bhaalspawn... one of his priesthood would have to perform the necessary rites to give the dead Lord of Murder back that essence.~ [MELISS12] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #67582 /* ~And so great Lord Bhaal entrusted that duty to me. After his death, I alone retained access to his essence. And my power grew as each one of his mortal children died, their divinity returning to the source.~ [MELISS13] */
  IF ~~ THEN EXTERN ~BHAAL01~ 1
END

IF ~~ THEN BEGIN 7 // from:
  SAY #67584 /* ~That is correct. Remain dust, my foolish god.~ [MELISS14] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut243d")
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 8 // from:
  SAY #67585 /* ~It was I who created the Five... loosed the god-spawn at each other's throats, all the while promising those fools that they would serve at Bhaal's right hand. Well, they can... in Limbo, for all I care.~ [MELISS15] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #67586 /* ~It was I who masqueraded as the protector of Bhaalspawn, herding the ones that the Five could not find to their doom. I led the last Bhaalspawns to Saradush and had them slaughtered!~ [MELISS16] */
  IF ~~ THEN REPLY #67587 /* ~But you couldn't have known that I would be there.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #67588 /* ~No, that's true. I knew that Illasera would perish against your might... but I did not expect you to show up quite so soon. Still, you proved a fortunate arrival.~ [MELISS17] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #67589 /* ~Getting rid of one of the Five without it looking like my doing was one thing... mm, but with you already in Saradush, I could turn you on Yaga-Shura as well. After I let him into Saradush to kill the other Bhaalspawn, of course.~ [MELISS18] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #67590 /* ~And then you turned on the rest of those paranoid fools while I distracted them. The Five were the last thing I had to deal with before I could become the Lady of Murder myself... and you've dealt with them nicely.~ [MELISS19] */
  IF ~~ THEN REPLY #67593 /* ~It's not over while I'm still alive!~ */ GOTO 13
  IF ~~ THEN REPLY #67594 /* ~You tricked and used me! I will kill you for that!~ */ DO ~IncrementGlobal("Bhaal25Dream5","GLOBAL",-1)~ GOTO 13
  IF ~~ THEN REPLY #67595 /* ~You've taken MY rightful place! I won't allow it!~ */ DO ~IncrementGlobal("Bhaal25Dream5","GLOBAL",-2)~ GOTO 13
  IF ~~ THEN REPLY #67597 /* ~I'll stop you, Melissan. You won't get away with this.~ */ DO ~IncrementGlobal("Bhaal25Dream5","GLOBAL",1)~ GOTO 13
  IF ~~ THEN REPLY #67598 /* ~So you've gotten what you wanted. No need for me to be involved, then.~ */ DO ~IncrementGlobal("Bhaal25Dream5","GLOBAL",-1)~ GOTO 15
  IF ~~ THEN REPLY #67599 /* ~Lady of Murder, eh? Any chance you need a right-hand <PRO_MANWOMAN>?~ */ DO ~IncrementGlobal("Bhaal25Dream5","GLOBAL",-2)~ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2 12.3
  SAY #67600 /* ~I have most of the essence of Bhaal under my control, fool! I am nearly a goddess! I control the entire Abyssal realm that was once Bhaal's, all of the Throne of Blood.~ [MELISS20] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0 16.0
  SAY #67601 /* ~Do you dare come and face me there? Or shall I have to hunt you down like the sorry dog that you are?~ [MELISS23] */
  IF ~~ THEN REPLY #67604 /* ~Oh, I'll come all right. The Throne of Bhaal belongs to me!~ */ DO ~IncrementGlobal("Bhaal25Dream5","GLOBAL",-2)~ GOTO 17
  IF ~~ THEN REPLY #67605 /* ~I'd confront your kind of evil wherever I had to go... and I will win.~ */ DO ~IncrementGlobal("Bhaal25Dream5","GLOBAL",2)~ GOTO 17
  IF ~~ THEN REPLY #67606 /* ~I will never let you get away with this! Someone has to stop you!~ */ DO ~IncrementGlobal("Bhaal25Dream5","GLOBAL",1)~ GOTO 17
  IF ~~ THEN REPLY #67607 /* ~It appears you leave me little choice. Too bad for you.~ */ GOTO 17
  IF ~~ THEN REPLY #67608 /* ~Oh, stop. Now you're scaring me. *yawn*~ */ DO ~IncrementGlobal("Bhaal25Dream5","GLOBAL",-1)~ GOTO 17
  IF ~~ THEN REPLY #67609 /* ~If you were any good, Melissan, you wouldn't have needed to resort to trickery in the first place.~ */ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 12.4 12.5
  SAY #67602 /* ~You are the single strongest Bhaalspawn that has ever been, more potent than any single one of the Five, even. Your essence belongs to ME, and I WILL have it!~ [MELISS21] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #67603 /* ~I am nearly a goddess... With your essence added to that of the rest of the Bhaalspawn, I will control all of Bhaal's Abyssal realm, the Throne of Blood!~ [MELISS22] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 17 // from: 14.0 14.1 14.2 14.3 14.4 14.5
  SAY #67610 /* ~Then why wait?! Let's see how the prophecy ends right here and now!~ [MELISS24] */
  IF ~~ THEN REPLY #67614 /* ~As you wish!~ */ EXTERN ~SOLAR~ 65
END
