// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRGYP04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRGYP04~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #47214 /* ~Hoi there, my <LADYLORD>. You all are adventurers, aren't you? My name's Jidek, and I intend to be a great warrior adventurer, just as soon as my parents let me leave.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
!Dead("trgyp01")~ THEN BEGIN 1 // from:
  SAY #47216 /* ~I can't wait to get out of here, stranger. I, for one, think that the Rom life is boring.~ */
  IF ~~ THEN EXTERN ~TRGYP01~ 7
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47219 /* ~I know you keep saying that, Papa, but I need to learn it for myself. There's a whole world out there that I've never seen!~ */
  IF ~~ THEN EXTERN ~TRGYP01~ 8
END

IF ~~ THEN BEGIN 3 // from:
  SAY #47222 /* ~*sigh* I don't think it's wonderful, Papa, I... I... oh, never mind.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(2)
!Dead("trgyp01")
!Dead("trgyp02")~ THEN BEGIN 4 // from:
  SAY #47223 /* ~Have you seen many wonderful things in your travels, stranger? I hear the city of Athkatla is so huge it could hold a million people! And the streets there are littered with gold coins that the nobles just throw away!~ */
  IF ~~ THEN EXTERN ~TRGYP02~ 23
END

IF ~~ THEN BEGIN 5 // from:
  SAY #47225 /* ~Well, how do you know, Mama, if you've never been there?~ */
  IF ~~ THEN EXTERN ~TRGYP01~ 9
END

IF ~~ THEN BEGIN 6 // from:
  SAY #47227 /* ~But—! I never talked to her like—! I just—~ */
  IF ~~ THEN EXTERN ~TRGYP01~ 10
END

IF ~~ THEN BEGIN 7 // from:
  SAY #47230 /* ~Well, what do you think, stranger? Is the City of Coin really so bad as my mother says?~ */
  IF ~~ THEN REPLY #47231 /* ~Yes, it is. You would do well to stay away from there.~ */ GOTO 8
  IF ~~ THEN REPLY #47232 /* ~It is a difficult and dirty place, Jidek. But it is not a terrible place to live, if one chooses to.~ */ GOTO 10
  IF ~~ THEN REPLY #47233 /* ~No, it's not so bad at all. I prefer the big cities myself.~ */ GOTO 11
  IF ~~ THEN REPLY #47234 /* ~I don't think it's my place to involve myself in this argument.~ */ GOTO 15
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #47235 /* ~Oh. I... had pictured it being something wonderful...~ */
  IF ~~ THEN EXTERN ~TRGYP02~ 25
END

IF ~~ THEN BEGIN 9 // from:
  SAY #47237 /* ~I suppose you are right, Mama. I... I'm going to go for a walk. I won't go into the town though, and I won't be long.~ */
  IF ~~ THEN EXTERN ~TRGYP02~ 26
END

IF ~~ THEN BEGIN 10 // from: 7.1
  SAY #47239 /* ~Oh? I had thought it would be so... beautiful. But if it is not such a bad place, I... I think I would like to visit it someday.~ */
  IF ~~ THEN EXTERN ~TRGYP02~ 27
END

IF ~~ THEN BEGIN 11 // from: 7.2
  SAY #47241 /* ~See? The stranger knows the truth of it! I should go and see this city!~ */
  IF ~~ THEN EXTERN ~TRGYP01~ 11
END

IF ~~ THEN BEGIN 12 // from:
  SAY #47243 /* ~If I want to go, you can't stop me! I wish to see the big city for myself, Papa! And I'm going!~ */
  IF ~~ THEN EXTERN ~TRGYP01~ 12
END

IF ~~ THEN BEGIN 13 // from:
  SAY #47246 /* ~Thank you, Mama. And I'll be fine... I know the forests like the back of my hand. I can travel safely enough, alone. And... I'll send word as soon as possible.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #47247 /* ~So... goodbye, Mama. Goodbye, Papa. Rinin. I will return one day, and I'll be rich, even... you'll see.~ */
  IF ~~ THEN DO ~SetGlobal("jidekleft","GLOBAL",1)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 7.3
  SAY #47248 /* ~Oh...~ */
  IF ~~ THEN EXTERN ~TRGYP02~ 25
END
