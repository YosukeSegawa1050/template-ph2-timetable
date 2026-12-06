-- W2 POSSE課題：index.html の区画7〜11と同じ結果を返す SQL を書く
-- 書いた SQL は db コンテナの psql（docker compose exec db psql -U posse -d timetable）で実行し、
-- 表示が index.html の区画と一致することを確かめてから書くこと
-- 曜日（day）は数字のまま返してよい

-- 区画7：すべての授業と教室の情報（科目コードの順）
SELECT c.code "科目コード" ,c.name "授業名" ,c.room "教室" ,r.building "建物" ,capacity "定員"
FROM courses c
LEFT JOIN rooms r
  ON c.room = r.code
ORDER BY c.code ASC
;

-- 区画8：曜日ごとの授業数（曜日の順）
select day "曜日" ,COUNT(name)
from courses
group by day
order by day asc
;

-- 区画9：建物ごとの授業数と合計単位（建物名の順）
select r.building "建物" ,count(name) "授業数",su
m (credits) "合計単位" from rooms r
join courses c
on r.code = c.room
group by building
order by building asc
;

-- 区画10：授業を3つ以上担当している教員（授業数の多い順、同数なら名前の順）
select teacher "担当教
員" ,count(teacher) "授業数"
from courses
group by teacher
order by count(teacher) desc,teache
r
limit 6
;

-- 区画11：授業が1つも入っていない教室（教室コードの順）
select r.code "教室" ,r
.building "建物" ,r.capacity "定員"

from rooms r
left join courses c
on r.code = c.room

where c.name is null
order by r.code asc
;
