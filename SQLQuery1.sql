
GO
create database brawn
GO

use brawn

GO

Create table patients
(
  UR_number int primary key ,
  address varchar (50),
  name varchar (30),
  phone  varchar (20),
  age int ,
  e_mail varchar (30),
  m_c_num int null,
)

GO

Create table doctors
(
 ID int primary key ,
  name varchar (30),
  phone  varchar (20),
  e_mail varchar (30),
  UR_number int foreign key references [dbo].[patients],
)
 
 GO

 Create table specializations
(
 ID int primary key ,
 Y_of_exp varchar (30),
 id_doc int foreign key references doctors,
 )

 GO

 Create table companies
(
 ID int primary key ,
  name varchar (30),
  phone  varchar (20),
  address varchar (30),
)
 
 GO

 Create table drugs
(
 ID int primary key ,
  strength varchar (30),
  trade_name  varchar (20),
)
 

 GO

 Create table preciptions
(
 ID int primary key ,
  date datetime,
  quantity int,
 UR_number int foreign key references [dbo].[patients],
 id_doc int foreign key references doctors,
)
 
 GO

 
  Create table camp_drugs
(
 ID int primary key ,
 id_prec int foreign key references preciptions,
  id_com int foreign key references companies
)
 




