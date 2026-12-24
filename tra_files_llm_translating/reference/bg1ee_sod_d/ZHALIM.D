// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ZHALIM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ZHALIM~

IF ~~ THEN BEGIN 0 // from: 4.0 5.1
  SAY #17938 /* ~Те, кто был до нас, не отличались умом, как и ты. Те, кто был до нас, были слабыми, как и ты. Те, кто был до нас, не были ни Залимаром, ни Гардушем, ни Нааманом, ни Дийябом, ни Аасимом, ни Алаем. Те, кто был до нас, мертвы, как и умрешь ты. Так было решено, так должно быть. Так велел Саревок!~ */
  IF ~~ THEN DO ~ActionOverride("EMITAR3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("ALAI",Enemy())
ActionOverride("AASIM",Enemy())
ActionOverride("DIYAB",Enemy())
ActionOverride("GARDUSH",Enemy())
ActionOverride("NAAMAN",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 4.1 5.2
  SAY #17939 /* ~Тебе удалось пробраться во внутренний круг, тупица. Здесь нет лакеев, которых можно подкупить, нет наемников, которые готовы на все, услышав звон монет. Мы служим Саревоку и только Саревоку, он лично отбирал нас, чтобы защитить свою судьбу. Ты... просто насекомое. И мы тебя... раздавим! Его воля... будет исполнена!~ */
  IF ~~ THEN DO ~ActionOverride("EMITAR3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("ALAI",Enemy())
ActionOverride("AASIM",Enemy())
ActionOverride("DIYAB",Enemy())
ActionOverride("GARDUSH",Enemy())
ActionOverride("NAAMAN",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 4.2 5.0
  SAY #17940 /* ~Это своего рода выход, и ты действительно уйдешь. Рискну предположить, что решение будет более радикальным, чем тебе бы хотелось. Тебе уже давно довелось пересечь черту, которая отделяла твою жизнь от смерти. Так было предопределено, и этому суждено произойти. Так приказал Саревок!~ */
  IF ~~ THEN DO ~ActionOverride("EMITAR3",ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER))
ActionOverride("ALAI",Enemy())
ActionOverride("AASIM",Enemy())
ActionOverride("DIYAB",Enemy())
ActionOverride("GARDUSH",Enemy())
ActionOverride("NAAMAN",Enemy())
Enemy()
~ EXIT
END

IF ~  True()
~ THEN BEGIN 3 // from:
  SAY #20335 /* ~Бойся моего гнева, ибо он поистине велик! Кто смеет вторгаться на наши переговоры?~ */
  IF ~~ THEN REPLY #20336 /* ~Меня зовут Посланница Тар. Я здесь, чтобы согласовать договор о железе с Талдорном по поручению Великих Герцогов.~ */ DO ~SetGlobal("Throne","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #20337 /* ~Мое имя <CHARNAME>. Мне было любопытно, смогу ли я задать вам несколько вопросов.~ */ DO ~SetGlobal("Throne","GLOBAL",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #20338 /* ~Какая это уже по счету Посланница Тар? Третья? Тупица, госпожа Тар стоит прямо перед тобой и как раз собиралась уходить, не так ли, дорогая? Честно говоря, долго это продолжалось.~ */
  IF ~~ THEN REPLY #20339 /* ~И кто же ты, чтобы так говорить? Все, кто был до тебя, уже мертвы!~ */ GOTO 0
  IF ~~ THEN REPLY #20340 /* ~Возможно, несколько монет изменят твои взгляды? Немного золота, и ты отвернешься?~ */ GOTO 1
  IF ~~ THEN REPLY #20341 /* ~На самом деле, я очень сожалею, что пришлось вас побеспокоить! Это выход? Я уже ухожу!~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #20343 /* ~<CHARNAME>, говоришь? Ах да, Саревок предупреждал, что ты можешь попытаться помешать. Но твое вмешательство закончится здесь.~ */
  IF ~~ THEN REPLY #20344 /* ~На самом деле, я очень сожалею, что пришлось вас побеспокоить! Это выход? Я уже ухожу!~ */ GOTO 2
  IF ~~ THEN REPLY #20345 /* ~И кто же ты, чтобы так говорить? Все, кто был до тебя, уже мертвы!~ */ GOTO 0
  IF ~~ THEN REPLY #20346 /* ~Возможно, несколько монет изменят твои взгляды? Немного золота, и ты отвернешься?~ */ GOTO 1
END
