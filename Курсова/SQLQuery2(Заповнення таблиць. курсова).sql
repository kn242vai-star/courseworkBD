INSERT INTO Categories VALUES
('Чоловічі','Парфуми для чоловіків'),
('Жіночі','Парфуми для жінок'),
('Унісекс','Парфуми для всіх');

INSERT INTO Suppliers VALUES
('Luxury Perfume','380671111111','luxury@mail.com'),
('Aroma Import','380672222222','aroma@mail.com'),
('Elite Fragrance','380673333333','elite@mail.com');

INSERT INTO Users VALUES
('Іван Петренко','ivan@mail.com','380501111111','ivan','1234'),
('Олена Коваль','olena@mail.com','380502222222','olena','1234'),
('Андрій Шевченко','andriy@mail.com','380503333333','andriy','1234');

INSERT INTO Products VALUES
('Sauvage','Dior',3500,20,1,1),
('Bleu de Chanel','Chanel',4200,15,1,2),
('La Vie Est Belle','Lancome',3900,10,2,3),
('Black Opium','YSL',4100,8,2,1),
('CK One','Calvin Klein',2500,25,3,2);

INSERT INTO Orders VALUES
(1,'2025-10-01','Відправлено','Київ вул Шевченка 10','2025-10-01'),
(2,'2025-10-02','Обробка','Львів вул Франка 5','2025-10-02'),
(3,'2025-10-03','Доставлено','Одеса вул Дерибасівська 8','2025-10-03');

INSERT INTO OrderDetails VALUES
(1,1,1),
(1,5,2),
(2,3,1),
(3,2,1),
(3,4,1);