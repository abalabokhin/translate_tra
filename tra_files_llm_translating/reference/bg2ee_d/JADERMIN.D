// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JADERMIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JADERMIN~

IF ~~ THEN BEGIN 0 // from:
  SAY #18236 /* ~Indeed. It has been a very long time. ~ [DERMIN02] */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 158
END

IF ~~ THEN BEGIN 1 // from:
  SAY #18239 /* ~I may well have let you pass, for there is no joy in my visit today. Jaheira, do you remember the lessons I taught you?~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 159
END

IF ~~ THEN BEGIN 2 // from:
  SAY #18241 /* ~Yes, yes, but the lessons?~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 160
END

IF ~~ THEN BEGIN 3 // from:
  SAY #18243 /* ~I am not here to rehash our friendship. Jaheira... I have been sent to kill you, or otherwise seek your downfall, and I do not relish the duty.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 161
END

IF ~~ THEN BEGIN 4 // from:
  SAY #18487 /* ~Who...? Jaheira, you travel with a killer of Harpers. I do not wish to think you had any complicity in those acts, but here <PRO_HESHE> is, and <PRO_HESHE> is still alive.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 162
END

IF ~~ THEN BEGIN 5 // from:
  SAY #18489 /* ~We know nothing of this. There is only the fact that you... you and your friend were the cause of many deaths. This cannot be ignored.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 163
END

IF ~~ THEN BEGIN 6 // from:
  SAY #18492 /* ~It is not seen that way, Jaheira. Exact the necessary justice. That is the only route to redemption for you. The others... will not accept you otherwise. ~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 164
END

IF ~~ THEN BEGIN 7 // from:
  SAY #18494 /* ~I cannot see this ending otherwise, Jaheira. Your own have died. What do you intend to do about it?~ */
  IF ~~ THEN REPLY #18495 /* ~Jaheira, do what you must. I have been the cause of too much trouble for you.~ */ EXTERN ~JAHEIRAJ~ 165
  IF ~~ THEN REPLY #18496 /* ~Don't let this fool scare you, Jaheira. They have no right to meddle as they do!~ */ EXTERN ~JAHEIRAJ~ 171
  IF ~~ THEN REPLY #18497 /* ~Do not turn on me, Jaheira. You will end as your fellows did.~ */ EXTERN ~JAHEIRAJ~ 172
  IF ~~ THEN REPLY #10118 /* ~This is an unfortunate situation they have placed you in, Jaheira. I trust your judgment though.~ */ EXTERN ~JAHEIRAJ~ 165
END

IF ~~ THEN BEGIN 8 // from:
  SAY #18502 /* ~Consider carefully what you are saying, child. You have a duty to justice.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 167
END

IF ~~ THEN BEGIN 9 // from:
  SAY #18504 /* ~What are you saying, Jaheira? ~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 168
END

IF ~~ THEN BEGIN 10 // from:
  SAY #18506 /* ~Jaheira, you cannot mean... Think this through.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 169
END

IF ~~ THEN BEGIN 11 // from:
  SAY #18531 /* ~This behavior certainly supports our version of what happened. I think your choice is clear in this.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 173
END

IF ~~ THEN BEGIN 12 // from:
  SAY #18535 /* ~Jaheira, you cannot mean this. You would not possible leave your fellows for a life with this killer.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 175
END

IF ~~ THEN BEGIN 13 // from:
  SAY #18537 /* ~This is perhaps worse than if you actually were. I... I have no more desire to pursue this matter. Goodbye, Jaheira. This... this is a sad day.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 176
END

IF ~~ THEN BEGIN 14 // from:
  SAY #18545 /* ~So be it then. I will take your words to those that will listen. Do not expect your life to be peaceful with this choice.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 177
END

IF ~Global("DerminSpawn","GLOBAL",4)
InParty("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)~ THEN BEGIN 15 // from:
  SAY #26960 /* ~Jaheira! I would have words with you! ~ [DERMIN06] */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 255
END

IF ~~ THEN BEGIN 16 // from:
  SAY #26962 /* ~I am not here for a social call. This is the last time we will see each other peacefully. I have come to speak a warning.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 256
END

IF ~~ THEN BEGIN 17 // from:
  SAY #26964 /* ~It has been decided. You are a killer of Harpers and a traitor. You have collaborated with our known enemies. Your execution has been ordered.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 257
END

IF ~~ THEN BEGIN 18 // from:
  SAY #26966 /* ~This is a very special case. You have faced little opposition from the Harpers so far. From here on, the attacks will increase in severity, unless you come with me now.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 258
END

IF ~~ THEN BEGIN 19 // from:
  SAY #26968 /* ~This is an internal matter of justice and does not involve this <CHARNAME>. You can spare <PRO_HIMHER> the attacks if you submit.~ */
  IF ~~ THEN REPLY #26969 /* ~You will do no such thing, Jaheira!~ */ GOTO 21
  IF ~~ THEN REPLY #26970 /* ~What sort of deal is this?~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #26971 /* ~The only sort she will get. Think on it, Jaheira. You will receive the hearing you wish.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 259
END

IF ~~ THEN BEGIN 21 // from: 19.0
  SAY #26972 /* ~She will decide for herself after due thought... You have already done quite enough.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 259
END

IF ~~ THEN BEGIN 22 // from:
  SAY #26974 /* ~You do that, Jaheira. There will be no other warnings.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut18a")
~ UNSOLVED_JOURNAL #20671 /* ~The return to Harper Hold

Jaheira's tutor, Dermin, returned once again... this time with a warning: The Harpers have ordered Jaheira executed. The attacks from them will continue in severity unless Jaheira turns herself in to them. Jaheira told him that she would think on it, and he left.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #27408 /* ~As sharp-eyed as ever, though your choice in companions has not improved. Is your treachery not enough that you must consort with a killer? I thought you better than—~ [DERMIN07] */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 267
END

IF ~~ THEN BEGIN 24 // from:
  SAY #27410 /* ~As you were "forced" to deal with the Harpers that died in Athkatla?~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 268
END

IF ~~ THEN BEGIN 25 // from:
  SAY #27413 /* ~You don't know what you are saying, Jaheira. Your association with this <CHARNAME> has poisoned your judgment.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 270
END

IF ~~ THEN BEGIN 26 // from:
  SAY #27415 /* ~Ah, but the events are not known. What is accepted is that you have killed your brethren and taken up with a known murderer. There is no evidence existing to the contrary. ~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 271
END

IF ~~ THEN BEGIN 27 // from:
  SAY #27417 /* ~One grows weary. We would have done good works, Jaheira, just from a more profitable perspective. ~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 272
END

IF ~~ THEN BEGIN 28 // from:
  SAY #27419 /* ~Innocent?! Is that what you call <CHARNAME>? But <PRO_HESHE> is a child of Bhaal! Whether <PRO_HISHER> nature is good or bad, it will certainly be disruptive!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 273
END

IF ~~ THEN BEGIN 29 // from:
  SAY #27421 /* ~Regrettable losses.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 274
END

IF ~~ THEN BEGIN 30 // from:
  SAY #27423 /* ~Ah, your wit is still the most dangerous trait about you, Jaheira. I told you to cultivate it. Little did I know I would be on the receiving end one day. ~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 275
END

IF ~~ THEN BEGIN 31 // from:
  SAY #27425 /* ~You'll pardon me if I have a look for myself!~ */
  IF ~~ THEN DO ~Enemy()
~ SOLVED_JOURNAL #47986 /* ~The Harper plot revealed

The plot with the Harpers has finally come clear... Galvarey was not a true Harper at all, simply an opportunist who used his position to gain power. Jaheira's former mentor was one of his compatriots, and both were counting on the fact that my own status as a child of Bhaal would make any accusations made against me believable.

One must wonder if the rest of the Harpers will continue their vendetta against Jaheira and me.~ */ EXIT
END
