Q1.

mysql> CREATE TABLE departments (
  department_id INT unsigned auto_increment PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

Q2.

mysql> ALTER TABLE people ADD COLUMN department_id INT UNSIGNED NULL AFTER email;

Q3.

mysql> INSERT INTO departments (name)
  VALUES
  ('営業'),
  ('開発'),
  ('経理'),
  ('人事'),
  ('情報システム');


  
  mysql> INSERT INTO people (name, department_id)
VALUES
('田中', 1),
('佐藤', 1),
('鈴木', 1),
('高橋', 2),
('伊藤', 2),
('山田', 2),
('渡辺', 2),
('中村', 3),
('小林', 4),
('加藤', 5);



INSERT INTO reports (person_id, content)
VALUES
(7, '今日は営業活動を中心に頑張りました。'),
(8, '午前中は資料作成をして午後は会議に参加しました。'),
(9, '新しい案件について確認作業を進めました。'),
(10, '今日はチームメンバーと作業内容を相談しました。'),
(11, '予定していた業務を順番に進めていきました。'),
(12, '午後から集中してデータ入力の作業を行いました。'),
(13, '先輩に仕事を教えてもらいながら作業しました。'),
(14, '今日は少し忙しかったですが無事に終わりました。'),
(15, '明日の予定を確認して必要な準備を進めました。'),
(16, '今日の業務を振り返りながら問題点を整理しました。');



Q4.

UPDATE people SET department_id = 1 WHERE department_id IS NULL;

Q5.

SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

Q6.

peopleテーブルから、department_idカラムの値が1のレコードを対象に、name・email・ageカラムを取得します。created_atカラムを基準に古い順に並べます。


Q7.

SELECT name FROM people WHERE (age >= 20 AND age < 30 AND gender = 2) OR (age >= 40 AND age < 50 AND gender = 1);
   
Q8.

SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

Q9.

SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 AND gender = 2;

Q10.

SELECT
  people.name,
  departments.name AS department_name,
  reports.content
FROM people
INNER JOIN departments
  ON people.department_id = departments.department_id
INNER JOIN reports
  ON people.person_id = reports.person_id;

Q11.

SELECT people.name
FROM people
LEFT JOIN reports
  ON people.person_id = reports.person_id
WHERE reports.report_id IS NULL;

  



