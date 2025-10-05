Create Database Viagens;
Use Viagens;

Create Table Cliente(
    IdCliente int primary key auto_increment,
    Nome varchar(100) not null,
    Email varchar(100) not null,
    Telefone varchar(15)

)

Create Table Destino(
    IdDestino int primary key auto_increment,
    IdCliente int foreign key references Cliente(IdCliente),
    cidade varchar(100) not null,
    pais varchar(100) not null,
    
    
)

Create Table Reserva(
    IdReserva int primary key auto_increment,
    IdCliente int foreign key references Cliente(IdCliente),
    NomeCliente varchar(100) not null,
    DataReserva date not null,
    ValorTotal decimal(10,2) not null,
    
)

Create Table Hotel(
    idHotel int primary key auto_increment,
    IdCliente int foreign key references Cliente(IdCliente)
    estrelas int not null,
    cidade varchar(100) not null,
    
)

Create Table Pacote(
    IdPacote int primary key auto_increment,
    IdReserva int foreign key references Reserva(IdReserva)
    NomePacote varchar(100) not null,
    Preco decimal(10,2) not null,
    

)

Create Table Voo(
    Id_Voo int primary key auto_increment,
    IdPacote int foreign key references Pacote(IdPacote)
    Data_Voo date not null,
    Companhia varchar(100) not null,
    Hora_Voo time not null,
    IdPacote int foreign key references Pacote(IdPacote)
)


Insert into Cliente(IdCliente, Nome, Email, Telefone) values
(1,'João Silva',  'joao@gmail.com', '11999999999'),
(2,'Maria Souza', 'maria@gmail.com', '21988888888'),
(3,'Pedro Lima',  'limoesgmail.com', '31977777777');
(4,'Ana Costa',   'anacostela@gmail.com', '41966666666');
(5,'Lucas Rocha', 'pedra@gmail.com', '51955555555');


Insert into Destino(IdDestino, cidade, pais, IdCliente) values
(1,'Rio de Janeiro', 'Brasil', 1),
(2,'Lisboa', 'Portugal', 2),
(3,'Buenos Aires', 'Argentina', 3),
(4,'Miami', 'EUA', 4),
(5,'Tóquio', 'Japão', 5);

Insert into Reserva(IdReserva, NomeCliente, DataReserva, ValorTotal, IdCliente) values
(1,'João Silva', '2023-10-01', 2500.00, 1),
(2,'Maria Souza', '2023-11-15', 3000.00, 2),
(3,'Pedro Lima', '2023-12-20', 1500.00, 3),
(4,'Ana Costa', '2024-01-10', 4000.00, 4),
(5,'Lucas Rocha', '2024-02-05', 3500.00, 5);

Insert into Hotel(idHotel, estrelas, cidade, IdCliente) values
(1, 5, 'Rio de Janeiro', 1),
(2, 4, 'Lisboa', 2),
(3, 3, 'Buenos Aires', 3),
(4, 5, 'Miami', 4),
(5, 4, 'Tóquio', 5);

Insert into Pacote(IdPacote, NomePacote, Preco, IdReserva) values
(1, 'Pacote Rio de Janeiro', 2500.00, 1),
(2, 'Pacote Lisboa', 3000.00, 2),
(3, 'Pacote Buenos Aires', 1500.00, 3),
(4, 'Pacote Miami', 4000.00, 4),
(5, 'Pacote Tóquio', 3500.00, 5);

Insert into Voo(Data_Voo, Companhia, Hora_Voo, IdPacote) values
('2023-10-05', 'LATAM', '14:30:00', 1),
('2023-11-20', 'TAP Air Portugal', '10:00:00', 2),
('2023-12-25', 'Aerolineas Argentinas', '16:45:00', 3),
('2024-01-15', 'American Airlines', '09:15:00', 4),
('2024-02-10', 'Japan Airlines', '22:00:00', 5);

Select * from Cliente;


Select * from Destino;
Where nome = 'Rio de Janeiro';

Select f.Reserva As Reserva,
         f.NomeCliente As Cliente,
         f.DataReserva As Data,
         p.NomePacote As Pacote,
         p.Preco As Preço

From Reserva f
Join Pacote p On f.IdReserva = p.IdReserva
Where f.NomeCliente = 'João Silva';

Select Count(*)
From Cliente;

Select Sum(ValorTotal)
From Reserva;

Select Min(Preco)
From Pacote;

Select Max(Preco)
From Pacote;

Select Avg(Preco)
From Pacote;

Update Cliente
Set Nome = 'João Pereira'
Where IdCliente = 1;

Delete From Cliente
Where IdCliente = 5;




