// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NIEMAI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NIEMAI~

IF ~  InParty("XZAR")
~ THEN BEGIN 0 // from:
  SAY #18139 /* ~М-м-м... Кзар хорошо отзывался о тебе в своих донесениях.~ */
  IF ~~ THEN REPLY #18140 /* ~Кзар — обезумевший глупец.~ */ GOTO 1
  IF ~~ THEN REPLY #18141 /* ~В донесениях? В каких еще донесениях? Кто ты вообще такой?~ */ GOTO 3
  IF ~~ THEN REPLY #18142 /* ~Еще бы он не отзывался. Разве я не самое величественное создание из тех, что когда-либо ступали по землям Королевств?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18143 /* ~Да, но он необходим и очень полезен, разве нет? Как и ты, мы не причисляем себя к друзьям Железного Трона. Это я поручил Кзару сопроводить тебя до башни Железного Трона в западной части города. Даже безумию можно найти применение, верно?~ */
  IF ~~ THEN REPLY #18144 /* ~Спасибо тебе за помощь.~ */ GOTO 2
  IF ~~ THEN REPLY #18145 /* ~Кзар, Монтарон, ты, эти маги вокруг тебя... С кем я вообще имею здесь дело?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18146 /* ~Держись в тени.~ */
  IF ~~ THEN DO ~ActionOverride("WHEBER",EscapeArea())
ActionOverride("OULAM",EscapeArea())
ActionOverride("WILLIAM",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #18148 /* ~Разве Кзар не сказал тебе? Возможно, я заговорил об этом слишком рано. Наша организация называется Зентарим, а Кзар — мой подчиненный. Он регулярно докладывал мне о том, чем занимаетесь вы, и о ходе вашего расследования железного кризиса. Образцовая и очень полезная для нашего дела работа. Теперь же ступай и очисти этот город от присутствия Железного Трона. Они стали для нас более чем помехой... Теперь они представляют угрозу.~ */
  IF ~~ THEN DO ~ActionOverride("WHEBER",EscapeArea())
ActionOverride("OULAM",EscapeArea())
ActionOverride("WILLIAM",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #18150 /* ~Да, он также упоминал о твоем высокомерии... Железный Трон обосновался в башне в западной части города. Я порекомендовал Кзару сосредоточить расследования именно там. А теперь, пожалуйста, оставь нас. Неразумно так открыто говорить о подобных вещах.~ */
  IF ~~ THEN DO ~ActionOverride("WHEBER",EscapeArea())
ActionOverride("OULAM",EscapeArea())
ActionOverride("WILLIAM",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~  InParty("MONTARON")
~ THEN BEGIN 5 // from:
  SAY #18151 /* ~Я вижу Монтарон с тобой, но что с Кзаром? Во имя всего мрачного, это не сулит ничего хорошего нашим планам.~ */
  IF ~~ THEN REPLY #18153 /* ~Каким еще планам?~ */ GOTO 6
  IF ~~ THEN REPLY #18154 /* ~Кто вы?~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #18156 /* ~Значит, Кзар не успел тебе рассказать... У Железного Трона много врагов. Один из них я. Другим был Кзар. Он регулярно докладывал мне о том, чем занимаетесь вы, и о ходе вашего расследования железного кризиса. Когда несколько его последних донесений не пришло, я предположил, что посыльные были вынуждены выбрать более долгий путь из-за нападений бандитов. Но это, это гораздо хуже. В одиночку Монтарон бесполезен и для нас, и для тебя... Не знаю, можно ли тебе доверять... Пожалуйста, оставь нас. Нам нужно всё хорошенько обдумать по этому поводу.~ */
  IF ~~ THEN DO ~ActionOverride("WHEBER",EscapeArea())
ActionOverride("OULAM",EscapeArea())
ActionOverride("WILLIAM",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #18160 /* ~Будь Кзар еще с тобой, я рассказал бы тебе больше. Но пока я ограничусь тем, что мы — враги Железного Трона, а значит, твои друзья. База Железного Трона в башне, находящейся в западной части города. Я настоятельно рекомендую тебе сосредоточить свои расследования именно там.~ */
  IF ~~ THEN DO ~ActionOverride("WHEBER",EscapeArea())
ActionOverride("OULAM",EscapeArea())
ActionOverride("WILLIAM",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~  True()
~ THEN BEGIN 8 // from:
  SAY #18161 /* ~О, взгляните на это, как мило... искате<SONDAUGHTER> приключений вламывается на нашу территорию! Мы вообще-то готовились к ритуалу, но из-за тебя теперь всё испорчено.~ */
  IF ~~ THEN REPLY #18163 /* ~Что значит ваша территория? Это магазин, и я здесь за покупками.~ */ GOTO 9
  IF ~~ THEN REPLY #18162 /* ~Прошу прощения. Я что-то прерываю?~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #18164 /* ~Благодарю за эту превосходную демонстрацию логики, достойной человекоподобной обезьяны. А теперь катись отсюда.~ */
  IF ~~ THEN REPLY #18165 /* ~Что такое человекоподобная обезьяна?~ */ GOTO 10
  IF ~~ THEN REPLY #18166 /* ~К твоему сведению, многие влиятельные теоретики из областей социологии и психологии утверждают, что магазины существуют в промежуточном пространстве, а не в личном или общественном, но сочетают в себе элементы и того, и другого. Например, товар, выставленный на витрине, лучше всего рассматривать как ментальный конструкт, проецирующийся на общественное сознание и формирующий массовое соответствие, получаемое исключительно из частных представлений потребительского выбора.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #18167 /* ~Мартышка, макака, шимпанзе... Парни, убейте <HISHER> из милосердия.~ */
  IF ~~ THEN DO ~ActionOverride("OULAM",Enemy())
ActionOverride("WHEBER",Enemy())
ActionOverride("WILLIAM",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #18168 /* ~Верю! Этого достаточно, чтобы свести с ума... Заткните, заткните <HISHER>!~ */
  IF ~~ THEN DO ~ActionOverride("OULAM",Enemy())
ActionOverride("WHEBER",Enemy())
ActionOverride("WILLIAM",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.1
  SAY #18169 /* ~Как, например, прочтение очень сложного заклинания? Да, должен сказать, тебе ДЕЙСТВИТЕЛЬНО довелось кое-что прервать!~ */
  IF ~~ THEN REPLY #18170 /* ~Мне очень, очень жаль. Я немедленно ухожу.~ */ GOTO 13
  IF ~~ THEN REPLY #18171 /* ~Тогда занимались бы этим в более уединенном месте.~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #18172 /* ~*вздыхает* Разве теперь это имеет значение? Делай, что хочешь...~ */
  IF ~~ THEN DO ~ActionOverride("WHEBER",EscapeArea())
ActionOverride("OULAM",EscapeArea())
ActionOverride("WILLIAM",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #18173 /* ~А как насчет огненного шара в задницу? Разве это не более уединенное место? Давай посмотрим, как ты его прервешь!~ */
  IF ~~ THEN DO ~ActionOverride("OULAM",Enemy())
ActionOverride("WHEBER",Enemy())
ActionOverride("WILLIAM",Enemy())
Enemy()
~ EXIT
END
