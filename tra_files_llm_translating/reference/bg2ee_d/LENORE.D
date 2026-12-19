// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LENORE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LENORE~

IF ~~ THEN BEGIN 0 // from:
  SAY #3182 /* ~No, it is as real as Minsc, though even larger! It lies far in the direction of the sun at morning. Ah, but it has been long since I left it. ~ */
  IF ~~ THEN REPLY #3189 /* ~Oh! You and Boo did all you could, Minsc... Oh, cheer up, you two—I'm back, aren't I?~ [AERIE64] */ GOTO 1
  IF ~~ THEN REPLY #3190 /* ~You are okay, Aerie? ... Boo tried his best to save you.~ [MINSC55] */ GOTO 2
  IF ~~ THEN REPLY #3191 /* ~Wine, everyone! Song! The witch lives!~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.3 3.2 7.0
  SAY #3183 /* ~Why would you ever travel so far from home? I—I was torn from mine and had no choice.~ */
  IF ~~ THEN REPLY #3192 /* ~Adjatha the Drinker +2~ */ GOTO 5
  IF ~~ THEN REPLY #3193 /* ~Ras, The Dancing Blade +2~ */ GOTO 4
  IF ~~ THEN REPLY #3194 /* ~Boo wishes you well, young Mazzy. Minsc does too. May evil fear your bootfall wherever you tread.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.2 7.1
  SAY #3184 /* ~I was on my dajemma, a journey to prove my manhood! Oh, we were a pair, me and my witch! I was to watch over Dynaheir and bring her home in... in safety. ~ */
  IF ~~ THEN REPLY #3195 /* ~Blade of Roses +3~ */ GOTO 3
  IF ~~ THEN REPLY #3196 /* ~All will fall before the might of Minsc and Boo! Evil all about! All will... FAAARRRRGHHH!~ [MINSC56] */ GOTO 5
  IF ~~ THEN REPLY #3197 /* ~Is there a moon in Sigil?~ [AERIE55] */ GOTO 4
  IF ~~ THEN REPLY #3198 /* ~A moon? Why, no, there never was. Just a city that stretched in all directions, curling in upon itself to sometimes block the sky. The moon is better, don't you think, my dove?~ [HAERDA58] */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #3185 /* ~Oh, don't cry. You and Boo have fought bravely! Who could count the foes you've vanquished?! Dynaheir would be proud of you...~ */
  IF ~~ THEN REPLY #3199 /* ~Minsc! Stand down and calm yourself! ~ [KELDOR70] */ GOTO 5
  IF ~~ THEN REPLY #3200 /* ~I will fight! Minsc fights and evil falls!~ */ GOTO 4
  IF ~~ THEN REPLY #3201 /* ~And you have fought well and true as a warrior should, but the battle is won! Minsc, let the fury pass.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.1 2.2 3.1 7.2
  SAY #3186 /* ~You have been good friends, you and <CHARNAME>... Minsc would ask something! Will you be my witch, Aerie? Boo and I are nothing without a witch...~ */
  IF ~~ THEN REPLY #3202 /* ~I will... I... Keldorn? ~ */ GOTO 6
  IF ~~ THEN REPLY #3203 /* ~Well fought, Minsc. Your righteous fury is a sight to see, but do not let it consume you.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 1.0 2.1 3.0
  SAY #3187 /* ~If you will be my guardian, Minsc, I shall be your witch. Your dajemma has not been for nothing, and Dynaheir's death shall not go unavenged.~ */
  IF ~~ THEN REPLY #6091 /* ~See, the plague had weakened him severely, and he wasn't worth the trouble anymore.~ */ GOTO 9
  IF ~~ THEN REPLY #6092 /* ~That's an outrage, Korgan! It's despicable that anyone would do such a thing to friend or foe! ~ */ GOTO 10
  IF ~~ THEN REPLY #6093 /* ~They had it coming, Korgan. It's a relief to see a man of action aware of that.~ */ GOTO 11
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #3188 /* ~My sword, my soul, my hamster... all of these I pledge to... to Aerie, my witch... HEAR THAT, EVIL?! MINSC HAS A NEW WITCH! WOE IS YOU!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #3204 /* ~Peridan +2~ */
  IF ~~ THEN REPLY #3205 /* ~RRRAAAAGH! KILL, SAYS BOO! KILL, DOES MINSC!~ [MINSC57] */ GOTO 1
  IF ~~ THEN REPLY #3206 /* ~Let it pass, Minsc! The fight is won, and we have survived. Do not let your rage defeat you!~ [KELDOR71] */ GOTO 2
  IF ~~ THEN REPLY #3207 /* ~Raaagh! Ra... Minsc... Minsc is... better now. Boo calms as we speak. Thank you, paladin.~ */ GOTO 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #3208 /* ~The righteous must sometimes descend to the methods of the brutal, but do not let it destroy you from within. Fight when you must, but let it end when done.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.0
  SAY #6094 /* ~It's nae a rally fer debate, bowelhive. The sad rabble dug their graves. I just made the bed fer their dirtnaps. Me conscience be clear.~ */
  IF ~~ THEN REPLY #6095 /* ~Leave, Korgan! You're a scourge and pestilence! There's no place for you here.~ */ GOTO 12
  IF ~~ THEN REPLY #6096 /* ~You'd best change your ways, dwarf. We've no place in this party for madness such as that.~ */ GOTO 10
  IF ~~ THEN REPLY #6097 /* ~You're a gutless coward preying upon the weak and injured, Korgan.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 5.1 9.1
  SAY #6098 /* ~I be glad to shake the dander of cowardice from me clothing. Perhaps a good wash'll remove the stains of grief from me garments. Good riddance!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 5.2 9.2
  SAY #6099 /* ~I've nae changed fer lost loves nor the enmity of gods, and I'll nae change fer ye. Best ye grow accustomed to me flavor; it'll nae change in yer lifetime.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.0
  SAY #6100 /* ~Strike that from the ledger, cretin, else I cease mollycoddlin' ye and remove me kidgloves!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #6101 /* ~Did I stutter, dwarf? Coward! Coward! Cow-ard!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #6103 /* ~I'm sorry, Korgan. It was a slip of the tongue. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #8748 /* ~You do not have to put up with my "drivel," as you call it. Nor do you have to put up with my presence. Simply say so and I shall be on my way.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #8749 /* ~Understood what? No, Cernd, how could you ask her to understand something that you do not? Yes, nature called to you and you went, but no doubt you were afraid to stay. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #8969 /* ~As the simple wasp must coerce the flower to release its nectar, so will I rip your throat from its moorings and drain your lifeblood if I do not see Deril and my child! UNDERSTAND?!~ */
  IF ~~ THEN EXIT
END
