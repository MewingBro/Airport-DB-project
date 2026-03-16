USE [master]
GO
/****** Object:  Database [HospitalABC]    Script Date: 8/19/2021 4:36:28 PM ******/
CREATE DATABASE [HospitalABC]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'HospitalABC', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS\MSSQL\DATA\HospitalABC.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'HospitalABC_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS\MSSQL\DATA\HospitalABC_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT
GO
ALTER DATABASE [HospitalABC] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [HospitalABC].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [HospitalABC] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [HospitalABC] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [HospitalABC] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [HospitalABC] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [HospitalABC] SET ARITHABORT OFF 
GO
ALTER DATABASE [HospitalABC] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [HospitalABC] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [HospitalABC] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [HospitalABC] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [HospitalABC] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [HospitalABC] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [HospitalABC] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [HospitalABC] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [HospitalABC] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [HospitalABC] SET  ENABLE_BROKER 
GO
ALTER DATABASE [HospitalABC] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [HospitalABC] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [HospitalABC] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [HospitalABC] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [HospitalABC] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [HospitalABC] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [HospitalABC] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [HospitalABC] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [HospitalABC] SET  MULTI_USER 
GO
ALTER DATABASE [HospitalABC] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [HospitalABC] SET DB_CHAINING OFF 
GO
ALTER DATABASE [HospitalABC] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [HospitalABC] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [HospitalABC] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [HospitalABC] SET QUERY_STORE = OFF
GO
USE [HospitalABC]
GO
/****** Object:  User [Consulta_HospitalABC]    Script Date: 8/19/2021 4:36:28 PM ******/
CREATE USER [Consulta_HospitalABC] FOR LOGIN [Consulta_HospitalABC] WITH DEFAULT_SCHEMA=[dbo]
GO
/****** Object:  DatabaseRole [rol_Consulta]    Script Date: 8/19/2021 4:36:28 PM ******/
CREATE ROLE [rol_Consulta]
GO
ALTER ROLE [db_datareader] ADD MEMBER [Consulta_HospitalABC]
GO
/****** Object:  Schema [Hospital]    Script Date: 8/19/2021 4:36:28 PM ******/
CREATE SCHEMA [Hospital]
GO
/****** Object:  Table [Hospital].[AgendaMedico]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[AgendaMedico](
	[IdAgendaMedico] [int] IDENTITY(1,1) NOT NULL,
	[IdMedico] [int] NOT NULL,
	[IdPaciente] [int] NOT NULL,
	[Fecha] [date] NOT NULL,
	[Hora] [time](7) NOT NULL,
	[Duracion] [time](7) NOT NULL,
	[IdSucursal] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdAgendaMedico] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Canton]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Canton](
	[IdCanton] [int] NOT NULL,
	[IdProvincia] [int] NOT NULL,
	[Canton] [varchar](30) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdCanton] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[CarreraProfesional]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[CarreraProfesional](
	[IdCarreraProfesional] [int] IDENTITY(1,1) NOT NULL,
	[IdMedico] [int] NOT NULL,
	[IdExperiencia] [int] NOT NULL,
	[IdEspecialidad] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdCarreraProfesional] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[CasaFarmaceutica]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[CasaFarmaceutica](
	[IdCasaFarmaceutica] [int] IDENTITY(1,1) NOT NULL,
	[CasaFarmaceutica] [varchar](25) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdCasaFarmaceutica] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[DependienteEconomicamente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[DependienteEconomicamente](
	[IdDependiente] [int] IDENTITY(1,1) NOT NULL,
	[Dependiente] [varchar](2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdDependiente] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Distrito]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Distrito](
	[IdDistrito] [int] NOT NULL,
	[IdCanton] [int] NOT NULL,
	[Distrito] [varchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdDistrito] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Domicilio]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Domicilio](
	[IdDomicilio] [int] IDENTITY(1,1) NOT NULL,
	[IdProvincia] [int] NOT NULL,
	[IdCanton] [int] NOT NULL,
	[IdDistrito] [int] NOT NULL,
	[PuntosReferencia] [varchar](75) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdDomicilio] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Email]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Email](
	[IdEmail] [int] IDENTITY(1,1) NOT NULL,
	[IdPaciente] [int] NOT NULL,
	[Email] [varchar](40) NOT NULL,
	[IdTipoContacto] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdEmail] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[EmailDoc]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[EmailDoc](
	[IdEmailDoc] [int] IDENTITY(1,1) NOT NULL,
	[IdMedico] [int] NOT NULL,
	[Email] [varchar](40) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdEmailDoc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Enfermedad]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Enfermedad](
	[IdEnfermedad] [int] IDENTITY(1,1) NOT NULL,
	[Enfermedad] [varchar](75) NOT NULL,
	[Descripcion] [varchar](250) NOT NULL,
	[AnnoDescubrimiento] [varchar](4) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdEnfermedad] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[EnfermedadPaciente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[EnfermedadPaciente](
	[IdEnfermedadPaciente] [int] IDENTITY(1,1) NOT NULL,
	[IdPaciente] [int] NOT NULL,
	[IdEnfermedad] [int] NOT NULL,
	[FechaDiagnostico] [date] NOT NULL,
	[IdMedico] [int] NOT NULL,
	[IdCarreraProfesional] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdEnfermedadPaciente] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Especialidad]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Especialidad](
	[IdEspecialidad] [int] IDENTITY(1,1) NOT NULL,
	[Especialidad] [varchar](30) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdEspecialidad] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[EstadoCivil]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[EstadoCivil](
	[IdEstadoCivil] [int] IDENTITY(1,1) NOT NULL,
	[EstadoCivil] [varchar](15) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdEstadoCivil] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Experiencia]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Experiencia](
	[IdExperiencia] [int] IDENTITY(1,1) NOT NULL,
	[Experiencia] [varchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[IdExperiencia] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[LugarAtencion]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[LugarAtencion](
	[IdLugarAtencion] [int] IDENTITY(1,1) NOT NULL,
	[IdMedico] [int] NOT NULL,
	[IdSucursal] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdLugarAtencion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Medicamento]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Medicamento](
	[IdMedicamento] [int] IDENTITY(1,1) NOT NULL,
	[Medicamento] [varchar](50) NOT NULL,
	[IdCasaFarmaceutica] [int] NOT NULL,
	[FechaVencimiento] [date] NOT NULL,
	[Descripcion] [varchar](250) NOT NULL,
	[CantidadDisponible] [int] NOT NULL,
	[Ofrecible] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdMedicamento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[MedicamentoPorEnfermedad]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[MedicamentoPorEnfermedad](
	[IdMedicamentoPorEnfermedad] [int] IDENTITY(1,1) NOT NULL,
	[IdMedicamento] [int] NOT NULL,
	[IdEnfermedad] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdMedicamentoPorEnfermedad] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[MedicamentoRecetado]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[MedicamentoRecetado](
	[IdMedicamentoRecetado] [int] IDENTITY(1,1) NOT NULL,
	[IdMedicamento] [int] NOT NULL,
	[Indicaciones] [varchar](150) NOT NULL,
	[IdMedico] [int] NOT NULL,
	[IdAgendaMedico] [int] NOT NULL,
	[FechaVencimiento] [date] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdMedicamentoRecetado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[MedicamentoSucursal]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[MedicamentoSucursal](
	[IdMedicamentoSucursal] [int] IDENTITY(1,1) NOT NULL,
	[IdSucursal] [int] NOT NULL,
	[IdMedicamento] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdMedicamentoSucursal] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Medico]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Medico](
	[IdMedico] [int] NOT NULL,
	[IdTipoIdentificacion] [int] NOT NULL,
	[Nombre] [varchar](20) NOT NULL,
	[Apellidos] [varchar](50) NOT NULL,
	[IdNacionalidad] [int] NOT NULL,
	[FechaNacimiento] [date] NOT NULL,
	[IdSexo] [int] NOT NULL,
	[IdEstadoCivil] [int] NOT NULL,
	[IdDomicilio] [int] NOT NULL,
	[IdTipoMedico] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdMedico] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Nacionalidad]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Nacionalidad](
	[IdNacionalidad] [int] IDENTITY(1,1) NOT NULL,
	[Nacionalidad] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdNacionalidad] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[NucleoFamiliar]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[NucleoFamiliar](
	[IdNucleoFamiliar] [int] IDENTITY(1,1) NOT NULL,
	[IdPaciente] [int] NOT NULL,
	[Nombre] [varchar](20) NOT NULL,
	[Apellidos] [varchar](50) NOT NULL,
	[IdParentesco] [int] NOT NULL,
	[IdDependiente] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdNucleoFamiliar] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Paciente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Paciente](
	[IdPaciente] [int] NOT NULL,
	[IdTipoIdentificacion] [int] NOT NULL,
	[Nombre] [varchar](20) NOT NULL,
	[Apellidos] [varchar](50) NOT NULL,
	[IdNacionalidad] [int] NOT NULL,
	[FechaNacimiento] [date] NOT NULL,
	[IdSexo] [int] NOT NULL,
	[IdEstadoCivil] [int] NOT NULL,
	[IdDomicilio] [int] NOT NULL,
	[IdTipoAtencion] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdPaciente] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Parentesco]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Parentesco](
	[IdParentesco] [int] IDENTITY(1,1) NOT NULL,
	[Parentesco] [varchar](15) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdParentesco] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Provincia]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Provincia](
	[IdProvincia] [int] NOT NULL,
	[Provincia] [varchar](10) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdProvincia] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Sexo]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Sexo](
	[IdSexo] [int] IDENTITY(1,1) NOT NULL,
	[Sexo] [varchar](10) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdSexo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Sucursal]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Sucursal](
	[IdSucursal] [int] IDENTITY(1,1) NOT NULL,
	[Sucursal] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdSucursal] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[Telefono]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[Telefono](
	[IdTelefono] [int] IDENTITY(1,1) NOT NULL,
	[IdPaciente] [int] NOT NULL,
	[Telefono] [varchar](8) NOT NULL,
	[IdTipoContacto] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdTelefono] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[TelefonoDoc]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[TelefonoDoc](
	[IdTelefonoDoc] [int] IDENTITY(1,1) NOT NULL,
	[IdMedico] [int] NOT NULL,
	[Telefono] [varchar](8) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdTelefonoDoc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[TipoAtencion]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[TipoAtencion](
	[IdTipoAtencion] [int] IDENTITY(1,1) NOT NULL,
	[TipoAtencion] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdTipoAtencion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[TipoContacto]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[TipoContacto](
	[IdTipoContacto] [int] IDENTITY(1,1) NOT NULL,
	[TipoContacto] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdTipoContacto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[TipoIdentificacion]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[TipoIdentificacion](
	[IdTipoIdentificacion] [int] IDENTITY(1,1) NOT NULL,
	[TipoIdentificacion] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdTipoIdentificacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Hospital].[TipoMedico]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Hospital].[TipoMedico](
	[IdTipoMedico] [int] IDENTITY(1,1) NOT NULL,
	[TipoMedico] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdTipoMedico] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [Hospital].[AgendaMedico]  WITH CHECK ADD  CONSTRAINT [fk_IdMedicoAgenda] FOREIGN KEY([IdMedico])
REFERENCES [Hospital].[Medico] ([IdMedico])
GO
ALTER TABLE [Hospital].[AgendaMedico] CHECK CONSTRAINT [fk_IdMedicoAgenda]
GO
ALTER TABLE [Hospital].[AgendaMedico]  WITH CHECK ADD  CONSTRAINT [fk_IdPacienteAgenda] FOREIGN KEY([IdPaciente])
REFERENCES [Hospital].[Paciente] ([IdPaciente])
GO
ALTER TABLE [Hospital].[AgendaMedico] CHECK CONSTRAINT [fk_IdPacienteAgenda]
GO
ALTER TABLE [Hospital].[AgendaMedico]  WITH CHECK ADD  CONSTRAINT [fk_IdSucursaleAgenda] FOREIGN KEY([IdSucursal])
REFERENCES [Hospital].[Sucursal] ([IdSucursal])
GO
ALTER TABLE [Hospital].[AgendaMedico] CHECK CONSTRAINT [fk_IdSucursaleAgenda]
GO
ALTER TABLE [Hospital].[Canton]  WITH CHECK ADD  CONSTRAINT [fk_IdProvincia] FOREIGN KEY([IdProvincia])
REFERENCES [Hospital].[Provincia] ([IdProvincia])
GO
ALTER TABLE [Hospital].[Canton] CHECK CONSTRAINT [fk_IdProvincia]
GO
ALTER TABLE [Hospital].[CarreraProfesional]  WITH CHECK ADD  CONSTRAINT [fk_IdEspecialidad] FOREIGN KEY([IdEspecialidad])
REFERENCES [Hospital].[Especialidad] ([IdEspecialidad])
GO
ALTER TABLE [Hospital].[CarreraProfesional] CHECK CONSTRAINT [fk_IdEspecialidad]
GO
ALTER TABLE [Hospital].[CarreraProfesional]  WITH CHECK ADD  CONSTRAINT [fk_IdExperiencia] FOREIGN KEY([IdExperiencia])
REFERENCES [Hospital].[Experiencia] ([IdExperiencia])
GO
ALTER TABLE [Hospital].[CarreraProfesional] CHECK CONSTRAINT [fk_IdExperiencia]
GO
ALTER TABLE [Hospital].[CarreraProfesional]  WITH CHECK ADD  CONSTRAINT [fk_IdMedico] FOREIGN KEY([IdMedico])
REFERENCES [Hospital].[Medico] ([IdMedico])
GO
ALTER TABLE [Hospital].[CarreraProfesional] CHECK CONSTRAINT [fk_IdMedico]
GO
ALTER TABLE [Hospital].[Distrito]  WITH CHECK ADD  CONSTRAINT [fk_IdCanton] FOREIGN KEY([IdCanton])
REFERENCES [Hospital].[Canton] ([IdCanton])
GO
ALTER TABLE [Hospital].[Distrito] CHECK CONSTRAINT [fk_IdCanton]
GO
ALTER TABLE [Hospital].[Domicilio]  WITH CHECK ADD  CONSTRAINT [fk_IdCantonDom] FOREIGN KEY([IdCanton])
REFERENCES [Hospital].[Canton] ([IdCanton])
GO
ALTER TABLE [Hospital].[Domicilio] CHECK CONSTRAINT [fk_IdCantonDom]
GO
ALTER TABLE [Hospital].[Domicilio]  WITH CHECK ADD  CONSTRAINT [fk_IdDistrito] FOREIGN KEY([IdDistrito])
REFERENCES [Hospital].[Distrito] ([IdDistrito])
GO
ALTER TABLE [Hospital].[Domicilio] CHECK CONSTRAINT [fk_IdDistrito]
GO
ALTER TABLE [Hospital].[Domicilio]  WITH CHECK ADD  CONSTRAINT [fk_IdProvinciaDom] FOREIGN KEY([IdProvincia])
REFERENCES [Hospital].[Provincia] ([IdProvincia])
GO
ALTER TABLE [Hospital].[Domicilio] CHECK CONSTRAINT [fk_IdProvinciaDom]
GO
ALTER TABLE [Hospital].[Email]  WITH CHECK ADD  CONSTRAINT [fk_IdPacienteEmail] FOREIGN KEY([IdPaciente])
REFERENCES [Hospital].[Paciente] ([IdPaciente])
GO
ALTER TABLE [Hospital].[Email] CHECK CONSTRAINT [fk_IdPacienteEmail]
GO
ALTER TABLE [Hospital].[Email]  WITH CHECK ADD  CONSTRAINT [fk_IdTipoContactoEmail] FOREIGN KEY([IdTipoContacto])
REFERENCES [Hospital].[TipoContacto] ([IdTipoContacto])
GO
ALTER TABLE [Hospital].[Email] CHECK CONSTRAINT [fk_IdTipoContactoEmail]
GO
ALTER TABLE [Hospital].[EmailDoc]  WITH CHECK ADD  CONSTRAINT [fk_IdMedicoMail] FOREIGN KEY([IdMedico])
REFERENCES [Hospital].[Medico] ([IdMedico])
GO
ALTER TABLE [Hospital].[EmailDoc] CHECK CONSTRAINT [fk_IdMedicoMail]
GO
ALTER TABLE [Hospital].[EnfermedadPaciente]  WITH CHECK ADD  CONSTRAINT [fk_IdCarreraProfesionalEnf] FOREIGN KEY([IdCarreraProfesional])
REFERENCES [Hospital].[CarreraProfesional] ([IdCarreraProfesional])
GO
ALTER TABLE [Hospital].[EnfermedadPaciente] CHECK CONSTRAINT [fk_IdCarreraProfesionalEnf]
GO
ALTER TABLE [Hospital].[EnfermedadPaciente]  WITH CHECK ADD  CONSTRAINT [fk_IdEnfermedadEnf] FOREIGN KEY([IdEnfermedad])
REFERENCES [Hospital].[Enfermedad] ([IdEnfermedad])
GO
ALTER TABLE [Hospital].[EnfermedadPaciente] CHECK CONSTRAINT [fk_IdEnfermedadEnf]
GO
ALTER TABLE [Hospital].[EnfermedadPaciente]  WITH CHECK ADD  CONSTRAINT [fk_IdMedicoEnf] FOREIGN KEY([IdMedico])
REFERENCES [Hospital].[Medico] ([IdMedico])
GO
ALTER TABLE [Hospital].[EnfermedadPaciente] CHECK CONSTRAINT [fk_IdMedicoEnf]
GO
ALTER TABLE [Hospital].[EnfermedadPaciente]  WITH CHECK ADD  CONSTRAINT [fk_IdPacienteEnf] FOREIGN KEY([IdPaciente])
REFERENCES [Hospital].[Paciente] ([IdPaciente])
GO
ALTER TABLE [Hospital].[EnfermedadPaciente] CHECK CONSTRAINT [fk_IdPacienteEnf]
GO
ALTER TABLE [Hospital].[LugarAtencion]  WITH CHECK ADD  CONSTRAINT [fk_IdMedicoAt] FOREIGN KEY([IdMedico])
REFERENCES [Hospital].[Medico] ([IdMedico])
GO
ALTER TABLE [Hospital].[LugarAtencion] CHECK CONSTRAINT [fk_IdMedicoAt]
GO
ALTER TABLE [Hospital].[LugarAtencion]  WITH CHECK ADD  CONSTRAINT [fk_IdSucursalAt] FOREIGN KEY([IdSucursal])
REFERENCES [Hospital].[Sucursal] ([IdSucursal])
GO
ALTER TABLE [Hospital].[LugarAtencion] CHECK CONSTRAINT [fk_IdSucursalAt]
GO
ALTER TABLE [Hospital].[Medicamento]  WITH CHECK ADD  CONSTRAINT [fk_IdCasaFarmaceutica] FOREIGN KEY([IdCasaFarmaceutica])
REFERENCES [Hospital].[CasaFarmaceutica] ([IdCasaFarmaceutica])
GO
ALTER TABLE [Hospital].[Medicamento] CHECK CONSTRAINT [fk_IdCasaFarmaceutica]
GO
ALTER TABLE [Hospital].[MedicamentoPorEnfermedad]  WITH CHECK ADD  CONSTRAINT [fk_IdEnfermedad] FOREIGN KEY([IdEnfermedad])
REFERENCES [Hospital].[Enfermedad] ([IdEnfermedad])
GO
ALTER TABLE [Hospital].[MedicamentoPorEnfermedad] CHECK CONSTRAINT [fk_IdEnfermedad]
GO
ALTER TABLE [Hospital].[MedicamentoPorEnfermedad]  WITH CHECK ADD  CONSTRAINT [fk_IdMedicamento] FOREIGN KEY([IdMedicamento])
REFERENCES [Hospital].[Medicamento] ([IdMedicamento])
GO
ALTER TABLE [Hospital].[MedicamentoPorEnfermedad] CHECK CONSTRAINT [fk_IdMedicamento]
GO
ALTER TABLE [Hospital].[MedicamentoRecetado]  WITH CHECK ADD  CONSTRAINT [fk_IdAgendaMedicoRec] FOREIGN KEY([IdAgendaMedico])
REFERENCES [Hospital].[AgendaMedico] ([IdAgendaMedico])
GO
ALTER TABLE [Hospital].[MedicamentoRecetado] CHECK CONSTRAINT [fk_IdAgendaMedicoRec]
GO
ALTER TABLE [Hospital].[MedicamentoRecetado]  WITH CHECK ADD  CONSTRAINT [fk_IdMedicamentoRec] FOREIGN KEY([IdMedicamento])
REFERENCES [Hospital].[Medicamento] ([IdMedicamento])
GO
ALTER TABLE [Hospital].[MedicamentoRecetado] CHECK CONSTRAINT [fk_IdMedicamentoRec]
GO
ALTER TABLE [Hospital].[MedicamentoRecetado]  WITH CHECK ADD  CONSTRAINT [fk_IdMedicoRec] FOREIGN KEY([IdMedico])
REFERENCES [Hospital].[Medico] ([IdMedico])
GO
ALTER TABLE [Hospital].[MedicamentoRecetado] CHECK CONSTRAINT [fk_IdMedicoRec]
GO
ALTER TABLE [Hospital].[MedicamentoSucursal]  WITH CHECK ADD  CONSTRAINT [fk_IdMedicamentoSuc] FOREIGN KEY([IdMedicamento])
REFERENCES [Hospital].[Medicamento] ([IdMedicamento])
GO
ALTER TABLE [Hospital].[MedicamentoSucursal] CHECK CONSTRAINT [fk_IdMedicamentoSuc]
GO
ALTER TABLE [Hospital].[MedicamentoSucursal]  WITH CHECK ADD  CONSTRAINT [fk_IdSucursalMed] FOREIGN KEY([IdSucursal])
REFERENCES [Hospital].[Sucursal] ([IdSucursal])
GO
ALTER TABLE [Hospital].[MedicamentoSucursal] CHECK CONSTRAINT [fk_IdSucursalMed]
GO
ALTER TABLE [Hospital].[Medico]  WITH CHECK ADD  CONSTRAINT [fk_IdDomicilioMed] FOREIGN KEY([IdDomicilio])
REFERENCES [Hospital].[Domicilio] ([IdDomicilio])
GO
ALTER TABLE [Hospital].[Medico] CHECK CONSTRAINT [fk_IdDomicilioMed]
GO
ALTER TABLE [Hospital].[Medico]  WITH CHECK ADD  CONSTRAINT [fk_IdEstadoCivilMed] FOREIGN KEY([IdEstadoCivil])
REFERENCES [Hospital].[EstadoCivil] ([IdEstadoCivil])
GO
ALTER TABLE [Hospital].[Medico] CHECK CONSTRAINT [fk_IdEstadoCivilMed]
GO
ALTER TABLE [Hospital].[Medico]  WITH CHECK ADD  CONSTRAINT [fk_IdNacionalidadMed] FOREIGN KEY([IdNacionalidad])
REFERENCES [Hospital].[Nacionalidad] ([IdNacionalidad])
GO
ALTER TABLE [Hospital].[Medico] CHECK CONSTRAINT [fk_IdNacionalidadMed]
GO
ALTER TABLE [Hospital].[Medico]  WITH CHECK ADD  CONSTRAINT [fk_IdSexoMed] FOREIGN KEY([IdSexo])
REFERENCES [Hospital].[Sexo] ([IdSexo])
GO
ALTER TABLE [Hospital].[Medico] CHECK CONSTRAINT [fk_IdSexoMed]
GO
ALTER TABLE [Hospital].[Medico]  WITH CHECK ADD  CONSTRAINT [fk_IdTipoIdentificacionMed] FOREIGN KEY([IdTipoIdentificacion])
REFERENCES [Hospital].[TipoIdentificacion] ([IdTipoIdentificacion])
GO
ALTER TABLE [Hospital].[Medico] CHECK CONSTRAINT [fk_IdTipoIdentificacionMed]
GO
ALTER TABLE [Hospital].[Medico]  WITH CHECK ADD  CONSTRAINT [fk_IdTipoMedico] FOREIGN KEY([IdTipoMedico])
REFERENCES [Hospital].[TipoMedico] ([IdTipoMedico])
GO
ALTER TABLE [Hospital].[Medico] CHECK CONSTRAINT [fk_IdTipoMedico]
GO
ALTER TABLE [Hospital].[NucleoFamiliar]  WITH CHECK ADD  CONSTRAINT [fk_IdDependiente] FOREIGN KEY([IdDependiente])
REFERENCES [Hospital].[DependienteEconomicamente] ([IdDependiente])
GO
ALTER TABLE [Hospital].[NucleoFamiliar] CHECK CONSTRAINT [fk_IdDependiente]
GO
ALTER TABLE [Hospital].[NucleoFamiliar]  WITH CHECK ADD  CONSTRAINT [fk_IdPaciente] FOREIGN KEY([IdPaciente])
REFERENCES [Hospital].[Paciente] ([IdPaciente])
GO
ALTER TABLE [Hospital].[NucleoFamiliar] CHECK CONSTRAINT [fk_IdPaciente]
GO
ALTER TABLE [Hospital].[NucleoFamiliar]  WITH CHECK ADD  CONSTRAINT [fk_IdParentesco] FOREIGN KEY([IdParentesco])
REFERENCES [Hospital].[Parentesco] ([IdParentesco])
GO
ALTER TABLE [Hospital].[NucleoFamiliar] CHECK CONSTRAINT [fk_IdParentesco]
GO
ALTER TABLE [Hospital].[Paciente]  WITH CHECK ADD  CONSTRAINT [fk_IdDomicilio] FOREIGN KEY([IdDomicilio])
REFERENCES [Hospital].[Domicilio] ([IdDomicilio])
GO
ALTER TABLE [Hospital].[Paciente] CHECK CONSTRAINT [fk_IdDomicilio]
GO
ALTER TABLE [Hospital].[Paciente]  WITH CHECK ADD  CONSTRAINT [fk_IdEstadoCivil] FOREIGN KEY([IdEstadoCivil])
REFERENCES [Hospital].[EstadoCivil] ([IdEstadoCivil])
GO
ALTER TABLE [Hospital].[Paciente] CHECK CONSTRAINT [fk_IdEstadoCivil]
GO
ALTER TABLE [Hospital].[Paciente]  WITH CHECK ADD  CONSTRAINT [fk_IdNacionalidad] FOREIGN KEY([IdNacionalidad])
REFERENCES [Hospital].[Nacionalidad] ([IdNacionalidad])
GO
ALTER TABLE [Hospital].[Paciente] CHECK CONSTRAINT [fk_IdNacionalidad]
GO
ALTER TABLE [Hospital].[Paciente]  WITH CHECK ADD  CONSTRAINT [fk_IdSexo] FOREIGN KEY([IdSexo])
REFERENCES [Hospital].[Sexo] ([IdSexo])
GO
ALTER TABLE [Hospital].[Paciente] CHECK CONSTRAINT [fk_IdSexo]
GO
ALTER TABLE [Hospital].[Paciente]  WITH CHECK ADD  CONSTRAINT [fk_IdTipoAtencion] FOREIGN KEY([IdTipoAtencion])
REFERENCES [Hospital].[TipoAtencion] ([IdTipoAtencion])
GO
ALTER TABLE [Hospital].[Paciente] CHECK CONSTRAINT [fk_IdTipoAtencion]
GO
ALTER TABLE [Hospital].[Paciente]  WITH CHECK ADD  CONSTRAINT [fk_IdTipoIdentificacion] FOREIGN KEY([IdTipoIdentificacion])
REFERENCES [Hospital].[TipoIdentificacion] ([IdTipoIdentificacion])
GO
ALTER TABLE [Hospital].[Paciente] CHECK CONSTRAINT [fk_IdTipoIdentificacion]
GO
ALTER TABLE [Hospital].[Telefono]  WITH CHECK ADD  CONSTRAINT [fk_IdPacienteTel] FOREIGN KEY([IdPaciente])
REFERENCES [Hospital].[Paciente] ([IdPaciente])
GO
ALTER TABLE [Hospital].[Telefono] CHECK CONSTRAINT [fk_IdPacienteTel]
GO
ALTER TABLE [Hospital].[Telefono]  WITH CHECK ADD  CONSTRAINT [fk_IdTipoContactoTel] FOREIGN KEY([IdTipoContacto])
REFERENCES [Hospital].[TipoContacto] ([IdTipoContacto])
GO
ALTER TABLE [Hospital].[Telefono] CHECK CONSTRAINT [fk_IdTipoContactoTel]
GO
ALTER TABLE [Hospital].[TelefonoDoc]  WITH CHECK ADD  CONSTRAINT [fk_IdMedicoTel] FOREIGN KEY([IdMedico])
REFERENCES [Hospital].[Medico] ([IdMedico])
GO
ALTER TABLE [Hospital].[TelefonoDoc] CHECK CONSTRAINT [fk_IdMedicoTel]
GO
/****** Object:  StoredProcedure [dbo].[Actualizar_Paciente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-------------------------------------------------------------------------------------------

CREATE PROCEDURE [dbo].[Actualizar_Paciente]
--VARIABLES
@Cedula INT,
@IdTipoIdentificacion INT,
@Nombre VARCHAR(20), 
@Apellidos VARCHAR(50), 
@IdNacionalidad INT, 
@FechaNacimiento DATE, 
@IdSexo INT,
@IdEstadoCivil INT, 
@IdProvincia INT,
@IdCanton INT, 
@IdDistrito INT,
@PuntosReferencia varchar(75),
@IdTipoAtencion INT, 
@Email VARCHAR(40),
@TipoEmail INT,
@Telefono VARCHAR(8),
@TipoTelefono INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION 
		
		UPDATE Hospital.Domicilio
		SET IdProvincia = @IdProvincia,
			IdCanton = @IdCanton,
			IdDistrito = @IdDistrito,
			PuntosReferencia = @PuntosReferencia
		WHERE IdDomicilio = (SELECT IdDomicilio FROM Hospital.Paciente WHERE IdPaciente = @Cedula)
		
		UPDATE Hospital.Paciente
		SET IdTipoIdentificacion = @IdTipoIdentificacion,
			Nombre = @Nombre,
			Apellidos = @Apellidos,
			IdNacionalidad = @IdNacionalidad,
			FechaNacimiento = @FechaNacimiento,
			IdSexo = @IdSexo,
			IdEstadoCivil = @IdEstadoCivil,
			IdTipoAtencion = @IdTipoAtencion
		WHERE IdPaciente = @Cedula

		UPDATE Hospital.Email
		SET Email = @Email,
			IdTipoContacto = @TipoEmail
		WHERE IdPaciente = @Cedula

		UPDATE Hospital.Telefono
		SET Telefono = @Telefono,
			IdTipoContacto = @TipoTelefono
		WHERE IdPaciente = @Cedula

		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
			PRINT 'No se completó la operación. Ocurrió un error al intentar eliminar al paciente.'
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
	ROLLBACK TRANSACTION 
	END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[Borrar_Paciente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

------------------------------------------------------------------------------------------

CREATE PROCEDURE [dbo].[Borrar_Paciente]
@Cedula INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION 
			DECLARE @IdBorrarDireccion INT
			SET @IdBorrarDireccion =  (SELECT IdDomicilio FROM Hospital.Paciente WHERE IdPaciente = @Cedula) 
		
			DELETE Hospital.Telefono WHERE IdPaciente= @Cedula
			DELETE Hospital.Email WHERE IdPaciente= @Cedula
			DELETE Hospital.NucleoFamiliar WHERE IdPaciente = @Cedula
			DELETE Hospital.Paciente WHERE IdPaciente= @Cedula
			DELETE Hospital.Domicilio WHERE IdDomicilio = @IdBorrarDireccion	
			PRINT 'Se eliminó con éxito el registro del paciente.'
		COMMIT TRANSACTION	
	END TRY
	BEGIN CATCH
			PRINT 'No se completó la operación. Ocurrió un error al intentar eliminar al paciente.'
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
			ROLLBACK TRANSACTION 
	END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[Consultar_Cita]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[Consultar_Cita]
@Cedula INT 
AS
BEGIN
	SELECT AG.IdAgendaMedico 'Consecutivo',
		   CONCAT(MED.Nombre, ' ', MED.Apellidos) 'Médico',	
		   CONCAT(PAC.Nombre, ' ', PAC.Apellidos) 'Paciente',
		   CONVERT(VARCHAR, AG.Fecha ,106) 'Fecha',
		   CONVERT(VARCHAR, AG.Hora, 24) 'Hora',
		   CONVERT(VARCHAR, DATEDIFF ( MINUTE , AG.Hora , AG.Duracion), 24) 'Duración',
		   SUC.Sucursal 		   

	FROM Hospital.AgendaMedico AS AG
	INNER JOIN Hospital.Medico AS MED ON MED.IdMedico = AG.IdMedico
	INNER JOIN Hospital.Paciente AS PAC ON PAC.IdPaciente = AG.IdPaciente
	INNER JOIN Hospital.Sucursal AS SUC ON SUC.IdSucursal = AG.IdSucursal
	
	WHERE AG.IdPaciente = @Cedula
	ORDER BY Fecha
END
GO
/****** Object:  StoredProcedure [dbo].[Consultar_Paciente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

------------------------------------------------------------------------------------------

CREATE PROCEDURE [dbo].[Consultar_Paciente] 
@Cedula INT
AS
BEGIN
     	SELECT P.IdPaciente AS 'Cédula Paciente',
			   T.TipoIdentificacion AS 'Tipo Identificación',
			   P.Nombre,
			   P.Apellidos,
			   N.Nacionalidad AS 'Nacionalidad',
			   P.FechaNacimiento AS 'Fecha Nacimiento',
			   SE.Sexo AS 'Género',
			   EC.EstadoCivil AS 'Estado Civil',
			   PRO.Provincia,
			   CAN.Canton,
			   DIS.Distrito,
			   DOM.PuntosReferencia AS 'Dirección',
			   TIP.TipoAtencion AS 'Tipo de Atención',
			   EM.Email,
			   TP.TipoContacto AS 'Tipo email',
			   TEL.Telefono,
			   TP.TipoContacto AS 'Tipo Teléfono'
	
		 FROM Hospital.Paciente AS P 
		
	     INNER JOIN Hospital.TipoIdentificacion AS T ON P.IdTipoIdentificacion = T.IdTipoIdentificacion
		 INNER JOIN Hospital.Nacionalidad AS N ON P.IdNacionalidad = N.IdNacionalidad
	   	 INNER JOIN Hospital.Domicilio AS DOM ON P.IdDomicilio = DOM.IdDomicilio
	     INNER JOIN Hospital.Sexo AS SE ON P.IdSexo = SE.IdSexo
	     INNER JOIN Hospital.EstadoCivil AS EC ON P.IdEstadoCivil = EC.IdEstadoCivil
	     INNER JOIN Hospital.Provincia AS PRO ON DOM.IdProvincia = PRO.IdProvincia
	     INNER JOIN Hospital.Canton AS CAN ON DOM.IdCanton = CAN.IdCanton
	     INNER JOIN Hospital.Distrito AS DIS ON DOM.IdDistrito = DIS.IdDistrito
	     INNER JOIN Hospital.TipoAtencion AS TIP ON P.IdTipoAtencion = TIP.IdTipoAtencion 
		 INNER JOIN Hospital.Telefono AS TEL ON TEL.IdPaciente = P.IdPaciente
		 INNER JOIN Hospital.Email AS EM ON EM.IdPaciente = P.IdPaciente
 		 INNER JOIN Hospital.TipoContacto AS TP 
										  ON TP.IdTipoContacto = TEL.IdTipoContacto 
										  AND TP.IdTipoContacto = EM.IdTipoContacto

		 WHERE P.IdPaciente = @Cedula
END
GO
/****** Object:  StoredProcedure [dbo].[ConsultarCitasExpediente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

---------------------------------DATOS CITAS-----------------------------
--EXEC ConsultarCitasExpediente 103690523
----------------------------------------
CREATE PROCEDURE [dbo].[ConsultarCitasExpediente]
@Cedula INT
AS
	BEGIN
		SELECT P.IdPaciente AS 'Cédula Paciente',
			   ---------------CITAS MEDICAS------------
			   isnull(AM.Fecha, 'No aplica') AS 'Fecha Cita Médica',
			   isnull(AM.Hora, 'No aplica') AS 'Hora Cita Médica',
			   isnull(SU.Sucursal, 'No aplica') AS 'Sucursal de la cita',
			   isnull(MEDC.Nombre, 'No aplica') AS 'Nombre Médico que atendió',
			   isnull(MEDC.Apellidos, 'No aplica') AS 'Apellidos Médico que atendió',
			   ------------MEDICAMENTOS RECETADOS--------
			   isnull(M.Medicamento, 'No aplica') AS 'Medicamento recetado',
			   isnull(MR.Indicaciones, 'No aplica') AS 'Indicaciones del médico',
			   isnull(AM.Fecha, 'No aplica') AS 'Fecha prescripión',
			   isnull(M.FechaVencimiento, 'No aplica') AS 'Fecha vencimiento',
			   isnull(CF.CasaFarmaceutica, 'No aplica') AS 'Casa Farmacéutica',
			   isnull(M.Descripcion, 'No aplica') AS 'Descripción Medicamento'
		FROM Hospital.Paciente AS P 
		---------------CITAS MEDICAS----------------
		INNER JOIN Hospital.AgendaMedico AS AM ON P.IdPaciente = AM.IdPaciente
		INNER JOIN Hospital.Sucursal AS SU ON SU.IdSucursal = AM.IdSucursal
		INNER JOIN Hospital.Medico AS MEDC ON MEDC.IdMedico = AM.IdMedico
		--------------MEDICAMENTOS RECETADOS----------
		INNER JOIN Hospital.MedicamentoRecetado AS MR ON MR.IdAgendaMedico = AM.IdAgendaMedico
		INNER JOIN Hospital.Medicamento AS M ON M.IdMedicamento = MR.IdMedicamento
		INNER JOIN Hospital.CasaFarmaceutica AS CF ON CF.IdCasaFarmaceutica = M.IdCasaFarmaceutica
		WHERE P.IdPaciente = @Cedula
	END
GO
/****** Object:  StoredProcedure [dbo].[ConsultarEnfermedadesExpediente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

---------------------------------DATOS ENFERMEDAD-----------------------------
--EXEC ConsultarEnfermedadesExpediente 103690523
-----------------------------------------------
CREATE PROCEDURE [dbo].[ConsultarEnfermedadesExpediente]
@Cedula INT
AS
	BEGIN 
				-------------DATOS PACIENTE-------------
		SELECT P.IdPaciente AS 'Cédula Paciente',
			   ---------------DATOS ENFERMEDADES--------------
			   isnull(ENF.Enfermedad, 'No aplica') AS 'Enfermedades presentadas',
			   isnull(ENFXPAC.FechaDiagnostico, 'No aplica') AS 'Fecha diagnosticada',
			   isnull(ENF.Descripcion, 'No aplica') AS 'Descripción enfermedad',
			   ------------------DATOS MEDICO----------------
			   isnull(MED.IdMedico, 'No aplica') AS 'Cédula Médico',
			   isnull(TP.TipoIdentificacion, 'No aplica') AS 'Tipo Identificación Médico',
			   isnull(MED.Nombre, 'No aplica') AS 'Nombre Médico diagnosticador',
			   isnull(MED.Apellidos, 'No aplica') AS 'Apellidos Médico diagnosticador',
			   isnull(ESP.Especialidad, 'No aplica') AS 'Especialidad Médico',
			   isnull(EX.Experiencia, 'No aplica') AS 'Experiencia Médico',
			   --DATOS CONTACTO MEDICO--
			   isnull(EMD.Email, 'No aplica') AS 'Correo electrónico Médico',
			   isnull(TED.Telefono, 'No aplica') AS 'Teléfono Médico'	  
		FROM Hospital.Paciente AS P 
		----------------DATOS ENFERMEDAD----------------
		INNER JOIN Hospital.EnfermedadPaciente AS ENFXPAC ON ENFXPAC.IdPaciente = P.IdPaciente
		INNER JOIN Hospital.Enfermedad AS ENF ON ENFXPAC.IdEnfermedad = ENF.IdEnfermedad
		 ------------------DATOS MEDICO----------------
		INNER JOIN Hospital.CarreraProfesional AS CP ON CP.IdCarreraProfesional = ENFXPAC.IdCarreraProfesional
		INNER JOIN Hospital.Medico AS MED ON MED.IdMedico = CP.IdMedico
		INNER JOIN Hospital.TipoIdentificacion AS TP ON MED.IdTipoIdentificacion = TP.IdTipoIdentificacion
		INNER JOIN Hospital.Especialidad AS ESP ON ESP.IdEspecialidad = CP.IdEspecialidad
		INNER JOIN Hospital.Experiencia AS EX ON EX.IdExperiencia = CP.IdExperiencia
		--DATOS CONTACTO Medico--
		INNER JOIN Hospital.EmailDoc AS EMD ON EMD.IdMedico = MED.IdMedico
		INNER JOIN Hospital.TelefonoDoc AS TED on TED.IdMedico = MED.IdMedico
		WHERE P.IdPaciente = @Cedula
	END
GO
/****** Object:  StoredProcedure [dbo].[ConsultarExpediente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

---------------------------------------------------------------------------------
--EXEC ConsultarExpediente 103690523

CREATE PROCEDURE [dbo].[ConsultarExpediente]
@CEDULA INT
AS 
	BEGIN
		EXEC ConsultarPacienteExpediente @Cedula
		EXEC ConsultarEnfermedadesExpediente @Cedula
		EXEC ConsultarCitasExpediente @Cedula
	END
GO
/****** Object:  StoredProcedure [dbo].[ConsultarPacienteExpediente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

--EXEC Modificar_Cita 151211003, 302230859, '2011-11-08', '9:00', '9:45', 2




----------------------------EXPEDIENTE MEDICO-----------------------------------------------
---------------------------------DATOS PACIENTE-----------------------------
--EXEC ConsultarPacienteExpediente 103690523
--------------------------------------------
CREATE PROCEDURE [dbo].[ConsultarPacienteExpediente]
@Cedula INT
AS
	BEGIN 
				-------------DATOS PACIENTE-------------
		SELECT P.IdPaciente AS 'Cédula Paciente',
			   isnull(T.TipoIdentificacion, 'No aplica') AS 'Tipo Identificación',
			   isnull(P.Nombre, 'No aplica') AS 'Nombre',
			   isnull(P.Apellidos, 'No aplica') AS 'Apellidos',
			   isnull(N.Nacionalidad, 'No aplica') AS 'Nacionalidad',
			   isnull(P.FechaNacimiento, 'No aplica') AS 'Fecha Nacimiento',
			   isnull(S.Sexo, 'No aplica') AS 'Género',
			   isnull(EC.EstadoCivil, 'No aplica') AS 'Estado Civil',
			   isnull(TIP.TipoAtencion, 'No aplica') AS 'Tipo de Atención',
			   --DATOS DOMICILIO--
			   isnull(PRO.Provincia, 'No aplica') AS 'Provincia',
			   isnull(CAN.Canton, 'No aplica') AS 'Cantón',
			   isnull(DIS.Distrito, 'No aplica') AS 'Distrito',
			   isnull(DOM.PuntosReferencia, 'No aplica') AS 'Dirección',
			   --CONTACTO PACIENTE--
			   isnull(EMP.Email, 'No aplica') AS 'Correo electrónico paciente',
			   isnull(TEP.Telefono, 'No aplica') AS 'Teléfono paciente'
		FROM Hospital.Paciente AS P 
		----------------DATOS PACIENTE------------------
		INNER JOIN Hospital.TipoIdentificacion AS T ON P.IdTipoIdentificacion = T.IdTipoIdentificacion
		INNER JOIN Hospital.Nacionalidad AS N ON P.IdNacionalidad = N.IdNacionalidad
		INNER JOIN Hospital.Sexo AS S ON S.IdSexo = P.IdSexo
		INNER JOIN Hospital.EstadoCivil as EC ON EC.IdEstadoCivil = P.IdEstadoCivil
		INNER JOIN Hospital.TipoAtencion AS TIP ON P.IdTipoAtencion = TIP.IdTipoAtencion
		--DATOS DOMICILIO--
		INNER JOIN Hospital.Domicilio AS DOM ON P.IdDomicilio = DOM.IdDomicilio
		INNER JOIN Hospital.Provincia AS PRO ON DOM.IdProvincia = PRO.IdProvincia
		INNER JOIN Hospital.Canton AS CAN ON DOM.IdCanton = CAN.IdCanton
		INNER JOIN Hospital.Distrito AS DIS ON DOM.IdDistrito = DIS.IdDistrito
		--CONTACTO PACIENTE--
		INNER JOIN Hospital.Email AS EMP ON EMP.IdPaciente = P.IdPaciente
		INNER JOIN Hospital.Telefono AS TEP ON TEP.IdPaciente = P.IdPaciente
		WHERE P.IdPaciente = @Cedula
	END
GO
/****** Object:  StoredProcedure [dbo].[Crear_Cita]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[Crear_Cita]
@IdMedico INT,
@IdPaciente INT,
@Fecha DATE, 
@Hora TIME,
@Duracion TIME,
@IdSucursal INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION

		--VERIFICAR LA CANTIDAD DE CITAS ALMACENADAS POR MEDICO EN EL DIA SELECCIONADO
		IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
			AND Fecha = @Fecha) <= 8 --MAXIMO DE CITAS DIARIAS POR MEDICO 
			BEGIN
				--VERIFICAR QUE LA HORA NO SEA LA MISMA ENTRE LAS CITAS
				IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
					AND Fecha = @Fecha
					AND Hora = @Hora) = 0
					BEGIN
						--VERIFICAR QUE NO CHOQUEN LOS HORARIOS
						IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
							AND Fecha = @Fecha
							AND @Hora BETWEEN Hora AND Duracion
							AND (@Hora < HORA) AND (@Duracion > Duracion) ) = 0
							BEGIN
							INSERT INTO Hospital.AgendaMedico
							VALUES (@IdMedico,
									@IdPaciente,
									@Fecha,
									@Hora,
									@Duracion,
									@IdSucursal)
							END
						ELSE
							BEGIN
								PRINT 'No se pudo agendar la cita, el médico aún está atendiendo a otro paciente'
							END
					END
				--EN CASO QUE EL MEDICO TENGA UNA CITA ASIGNADA A ESA MISMA HORA
				ELSE
					BEGIN
						PRINT 'El médico seleccionado ya tiene un paciente asignado en esa hora, elija una diferente'
					END
			END
		--EN CASO QUE YA ESTEN ASIGNADAS EL NUMERO MAXIMO DE CITAS DIARIAS POR MEDICO
		ELSE
			BEGIN
			PRINT 'El médico seleccionado ya tiene asignado el máximo de citas diarias, no se puede solicitar la cita'
			END
		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
	ROLLBACK TRANSACTION 
	END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[Crear_Paciente]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[Crear_Paciente]
--VARIABLES
@Cedula INT,
@IdTipoIdentificacion INT,
@Nombre VARCHAR(20), 
@Apellidos VARCHAR(50), 
@IdNacionalidad INT, 
@FechaNacimiento DATE, 
@IdSexo INT,
@IdEstadoCivil INT, 
@IdProvincia INT,
@IdCanton INT, 
@IdDistrito INT,
@PuntosReferencia varchar(75),
@IdTipoAtencion INT, 
@Email VARCHAR(40),
@TipoEmail INT,
@Telefono VARCHAR(8),
@TipoTelefono INT

AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION 
		
		INSERT INTO Hospital.Domicilio
		VALUES (@IdProvincia,
				@IdCanton,
				@IdDistrito,
				@PuntosReferencia)

		INSERT INTO Hospital.Paciente
		VALUES (@Cedula,
				@IdTipoIdentificacion,
				@Nombre,
				@Apellidos,
				@IdNacionalidad,
				@FechaNacimiento,
				@IdSexo,
				@IdEstadoCivil,
				@@IDENTITY,
				@IdTipoAtencion)

		INSERT INTO Hospital.Email
		VALUES (@Cedula,
				@Email,
				@TipoEmail)
		INSERT INTO Hospital.Telefono
		VALUES (@Cedula,
				@Telefono,
				@TipoTelefono)
		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
	ROLLBACK TRANSACTION 
	END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[Eliminar_Cita]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[Eliminar_Cita]
@IdPaciente INT, 
@Fecha DATE, 
@Hora VARCHAR(5)
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION
			DELETE Hospital.AgendaMedico WHERE IdPaciente= @IdPaciente
										 AND Fecha = @Fecha
										 AND Hora= @Hora
		PRINT 'Se eliminó con éxito la cita del paciente.'
		COMMIT TRANSACTION	
	END TRY
	BEGIN CATCH
			PRINT 'No se completó la operación. Ocurrió un error al intentar eliminar la cita.'
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
			ROLLBACK TRANSACTION 
	END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[Modificar_Cita]    Script Date: 8/19/2021 4:36:28 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[Modificar_Cita]
@IdAgenda INT,
@IdMedico INT,
@IdPaciente INT,
@Fecha DATE, 
@Hora TIME,
@Duracion TIME,
@IdSucursal INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION
		--VERIFICA HORARIO 
		IF ((SELECT DATEPART(HOUR, '7:19')) BETWEEN 7 AND 16)   
			BEGIN
			--VERIFICA QUE EL DIA SELECCIONADO NO SEA SABADO NI DOMINGO
			IF (SELECT DATEPART(WEEKDAY, @Fecha)) != 1 AND (SELECT DATEPART(WEEKDAY, @Fecha)) != 7
				BEGIN	
					--VERIFICAR LA CANTIDAD DE CITAS ALMACENADAS POR MEDICO EN EL DIA SELECCIONADO
					IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
					AND Fecha = @Fecha) <= 8 --MAXIMO DE CITAS DIARIAS POR MEDICO 
					BEGIN			
						--VERIFICAR QUE LA HORA NO SEA LA MISMA ENTRE LAS CITAS
						IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
						AND Fecha = @Fecha
						AND Hora = @Hora) = 0
						BEGIN					
							--VERIFICAR LA DURACION DE LAS CITAS MEDICAS
							IF (DATEDIFF ( MINUTE , @Hora , @Duracion)) >= 30
							AND (DATEDIFF ( MINUTE , @Hora , @Duracion)) < 120
							BEGIN				
								--VERIFICAR QUE NO CHOQUEN LOS HORARIOS
								IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
									AND Fecha = @Fecha
									AND @Hora BETWEEN Hora AND Duracion
									AND @Duracion BETWEEN Hora AND Duracion) = 0
								BEGIN
								UPDATE Hospital.AgendaMedico
								SET IdMedico = @IdMedico,
									IdPaciente = @IdPaciente,
									Fecha = @Fecha,
									Hora = @Hora,
									Duracion = @Duracion,
									IdSucursal = @IdSucursal
									WHERE IdAgendaMedico = @IdAgenda
									PRINT 'Se modificó la cita con éxito'
									END
								--EN CASO LA DURACION DE LA CITA, CHOQUE EN EL HORARIO DE OTRA
							ELSE
								BEGIN
								PRINT 'No se pudo agendar la cita, el médico aún está atendiendo a otro paciente'
								END
							END
							--EN CASO QUE LA CITA DURE MENOS DE 30 MINUTOS
							ELSE
								BEGIN
								PRINT 'La duración de la cita debe ser de al menos 30 minutos y con un máximo de dos horas'
								END					
						END
					--EN CASO QUE EL MEDICO TENGA UNA CITA ASIGNADA A ESA MISMA HORA
					ELSE
						BEGIN
						PRINT 'El médico seleccionado ya tiene un paciente asignado en esa hora, elija una diferente'
						END
					END
				--EN CASO QUE YA ESTEN ASIGNADAS EL NUMERO MAXIMO DE CITAS DIARIAS POR MEDICO
				ELSE
					BEGIN
					PRINT 'El médico seleccionado ya tiene asignado el máximo de citas diarias, no se puede solicitar la cita'
					END
			END
			--EN CASO QUE SE SELECCIONE DIA SABADO O DOMINGO
			ELSE
				BEGIN 
				PRINT 'El horario de atención es únicamente de Lunes a Viernes'
				END
		END
		--EN CASO QUE SE SELECCIONE HORARIO NO HABIL
		ELSE
			BEGIN
			PRINT 'La hora seleccionada para la cita debe ser entre 7:00am y 4:00pm'
			END
		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
	ROLLBACK TRANSACTION 
	END CATCH
END
GO
USE [master]
GO
ALTER DATABASE [HospitalABC] SET  READ_WRITE 
GO
