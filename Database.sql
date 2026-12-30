USE [master]
GO
/****** Object:  Database [Team_Gym]    Script Date: 12/23/2026 10:56:30 PM ******/
CREATE DATABASE [Team_Gym]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'Team_Gym', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\Team_Gym.mdf' , SIZE = 73728KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'Team_Gym_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\Team_Gym_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [Team_Gym] SET COMPATIBILITY_LEVEL = 170
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Team_Gym].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [Team_Gym] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [Team_Gym] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [Team_Gym] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [Team_Gym] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [Team_Gym] SET ARITHABORT OFF 
GO
ALTER DATABASE [Team_Gym] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [Team_Gym] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [Team_Gym] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [Team_Gym] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [Team_Gym] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [Team_Gym] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [Team_Gym] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [Team_Gym] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [Team_Gym] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [Team_Gym] SET  DISABLE_BROKER 
GO
ALTER DATABASE [Team_Gym] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [Team_Gym] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [Team_Gym] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [Team_Gym] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [Team_Gym] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [Team_Gym] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [Team_Gym] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [Team_Gym] SET RECOVERY FULL 
GO
ALTER DATABASE [Team_Gym] SET  MULTI_USER 
GO
ALTER DATABASE [Team_Gym] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [Team_Gym] SET DB_CHAINING OFF 
GO
ALTER DATABASE [Team_Gym] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [Team_Gym] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [Team_Gym] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [Team_Gym] SET OPTIMIZED_LOCKING = OFF 
GO
ALTER DATABASE [Team_Gym] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [Team_Gym] SET QUERY_STORE = ON
GO
ALTER DATABASE [Team_Gym] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [Team_Gym]
GO
/****** Object:  User [kareem]    Script Date: 12/23/2026 10:56:30 PM ******/
CREATE USER [kareem] WITHOUT LOGIN WITH DEFAULT_SCHEMA=[dbo]
GO
ALTER ROLE [db_owner] ADD MEMBER [kareem]
GO
/****** Object:  Table [dbo].[activities]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[activities](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[code_employee] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[description] [nvarchar](255) NOT NULL,
	[state] [nvarchar](255) NOT NULL,
	[day] [nvarchar](255) NULL,
	[month] [nvarchar](255) NOT NULL,
	[times] [int] NOT NULL,
	[visits] [int] NOT NULL,
	[statement] [nvarchar](255) NOT NULL,
	[code_attachments] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[activity_attachments]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[activity_attachments](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [bigint] NOT NULL,
	[img] [nvarchar](255) NOT NULL,
	[video] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[activity_elements]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[activity_elements](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_activities] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[ratio] [nvarchar](255) NOT NULL,
	[sets] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[attendance_sessions]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[attendance_sessions](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[entrance_at] [datetime] NULL,
	[exit_at] [datetime] NULL,
	[entrance_source] [nvarchar](255) NULL,
	[exit_source] [nvarchar](255) NULL,
	[entrance_employee] [nvarchar](255) NULL,
	[exit_employee] [nvarchar](255) NULL,
	[entrance_device] [nvarchar](255) NULL,
	[exit_device] [nvarchar](255) NULL,
	[status] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[cache]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[cache](
	[key] [nvarchar](255) NOT NULL,
	[value] [nvarchar](max) NOT NULL,
	[expiration] [int] NOT NULL,
 CONSTRAINT [cache_key_primary] PRIMARY KEY CLUSTERED 
(
	[key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[cache_locks]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[cache_locks](
	[key] [nvarchar](255) NOT NULL,
	[owner] [nvarchar](255) NOT NULL,
	[expiration] [int] NOT NULL,
 CONSTRAINT [cache_locks_key_primary] PRIMARY KEY CLUSTERED 
(
	[key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[cardios]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[cardios](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[minutes] [nvarchar](255) NOT NULL,
	[distance] [nvarchar](255) NOT NULL,
	[start_latitude] [nvarchar](255) NULL,
	[start_longitude] [nvarchar](255) NULL,
	[end_latitude] [nvarchar](255) NULL,
	[end_longitude] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[client_goals]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[client_goals](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[code_coach] [nvarchar](255) NULL,
	[title] [nvarchar](255) NOT NULL,
	[description] [nvarchar](max) NULL,
	[target_value] [decimal](12, 2) NULL,
	[current_value] [decimal](12, 2) NULL,
	[unit] [nvarchar](255) NULL,
	[start_date] [date] NULL,
	[target_date] [date] NULL,
	[status] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[client_qr_codes]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[client_qr_codes](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[token_hash] [varchar](64) NULL,
	[token_version] [int] NOT NULL,
	[purpose] [nvarchar](255) NOT NULL,
	[status] [nvarchar](255) NOT NULL,
	[expires_at] [datetime] NULL,
	[last_scanned_at] [datetime] NULL,
	[scan_count] [bigint] NOT NULL,
	[created_by] [nvarchar](255) NULL,
	[revoked_at] [datetime] NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
	[barcode] [nvarchar](13) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[clients]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[clients](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[fname] [nvarchar](255) NOT NULL,
	[lname] [nvarchar](255) NOT NULL,
	[email] [nvarchar](255) NOT NULL,
	[phone] [nvarchar](255) NOT NULL,
	[state] [nvarchar](255) NOT NULL,
	[category] [nvarchar](255) NOT NULL,
	[documentation] [nvarchar](255) NOT NULL,
	[img] [nvarchar](255) NULL,
	[password] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
	[year_inbody] [int] NULL,
	[remember_token] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[coach_assignments]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[coach_assignments](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[code_coach] [nvarchar](255) NOT NULL,
	[requested_by_type] [nvarchar](255) NOT NULL,
	[requested_by_id] [bigint] NULL,
	[direction] [nvarchar](255) NOT NULL,
	[status] [nvarchar](255) NOT NULL,
	[reason] [nvarchar](max) NULL,
	[admin_note] [nvarchar](max) NULL,
	[rejection_reason] [nvarchar](max) NULL,
	[requested_at] [datetime] NULL,
	[approved_at] [datetime] NULL,
	[rejected_at] [datetime] NULL,
	[cancelled_at] [datetime] NULL,
	[started_at] [datetime] NULL,
	[ended_at] [datetime] NULL,
	[approved_by] [nvarchar](255) NULL,
	[rejected_by] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[coach_notes]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[coach_notes](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[code_coach] [nvarchar](255) NOT NULL,
	[note] [nvarchar](max) NOT NULL,
	[visibility] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[coach_profiles]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[coach_profiles](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_employee] [nvarchar](255) NOT NULL,
	[specialization] [nvarchar](255) NULL,
	[max_active_clients] [int] NOT NULL,
	[is_active] [bit] NOT NULL,
	[availability] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[customer_requests]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[customer_requests](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_client] [nvarchar](255) NULL,
	[code_order] [nvarchar](255) NOT NULL,
	[code_payment] [nvarchar](255) NULL,
	[fname] [nvarchar](255) NOT NULL,
	[lname] [nvarchar](255) NOT NULL,
	[email] [nvarchar](255) NULL,
	[quantity] [nvarchar](255) NULL,
	[phone] [nvarchar](255) NOT NULL,
	[type] [nvarchar](255) NOT NULL,
	[state] [nvarchar](255) NOT NULL,
	[system] [nvarchar](255) NULL,
	[supplement] [nvarchar](255) NULL,
	[amount] [bigint] NOT NULL,
	[paid] [bigint] NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[diet_plan_items]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[diet_plan_items](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[diet_plan_meal_id] [bigint] NOT NULL,
	[food_name] [nvarchar](255) NOT NULL,
	[quantity] [decimal](12, 2) NULL,
	[unit] [nvarchar](255) NULL,
	[calories] [decimal](12, 2) NULL,
	[protein] [decimal](12, 2) NULL,
	[carbs] [decimal](12, 2) NULL,
	[fats] [decimal](12, 2) NULL,
	[coach_note] [nvarchar](max) NULL,
	[position] [int] NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[diet_plan_meals]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[diet_plan_meals](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[diet_plan_id] [bigint] NOT NULL,
	[meal_name] [nvarchar](255) NOT NULL,
	[coach_note] [nvarchar](max) NULL,
	[position] [int] NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[diet_plans]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[diet_plans](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[code_coach] [nvarchar](255) NULL,
	[title] [nvarchar](255) NOT NULL,
	[description] [nvarchar](max) NULL,
	[target_calories] [decimal](12, 2) NULL,
	[target_protein] [decimal](12, 2) NULL,
	[target_carbs] [decimal](12, 2) NULL,
	[target_fats] [decimal](12, 2) NULL,
	[version] [int] NOT NULL,
	[status] [nvarchar](255) NOT NULL,
	[created_by] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[employees]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[employees](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[fname] [nvarchar](255) NOT NULL,
	[lname] [nvarchar](255) NOT NULL,
	[job_role] [nvarchar](255) NOT NULL,
	[phone] [nvarchar](255) NOT NULL,
	[img] [nvarchar](255) NULL,
	[email] [nvarchar](255) NOT NULL,
	[password] [nvarchar](255) NOT NULL,
	[documentation] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[failed_jobs]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[failed_jobs](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[uuid] [nvarchar](255) NOT NULL,
	[connection] [nvarchar](max) NOT NULL,
	[queue] [nvarchar](max) NOT NULL,
	[payload] [nvarchar](max) NOT NULL,
	[exception] [nvarchar](max) NOT NULL,
	[failed_at] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[feature_systems]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[feature_systems](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[state] [nvarchar](255) NOT NULL,
	[code_system] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[files_exercises]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[files_exercises](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[pathImg] [nvarchar](255) NOT NULL,
	[pathVideo] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[histories]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[histories](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_client] [nvarchar](255) NULL,
	[code_employee] [nvarchar](255) NULL,
	[name] [nvarchar](255) NOT NULL,
	[state] [nvarchar](255) NOT NULL,
	[amount] [nvarchar](255) NULL,
	[attachment] [nvarchar](255) NULL,
	[registered_entity] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[img_in_bodies]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[img_in_bodies](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[img] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[imports]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[imports](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_employee] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[state] [nvarchar](255) NOT NULL,
	[type] [nvarchar](255) NULL,
	[amount] [nvarchar](255) NOT NULL,
	[quantity] [int] NOT NULL,
	[code_supplements] [nvarchar](255) NULL,
	[code_snaks] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[inbody_measurements]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[inbody_measurements](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[measured_at] [datetime] NULL,
	[weight] [decimal](10, 2) NULL,
	[bmi] [decimal](10, 2) NULL,
	[pbf] [decimal](10, 2) NULL,
	[smm] [decimal](10, 2) NULL,
	[kcal] [decimal](10, 2) NULL,
	[water] [decimal](10, 2) NULL,
	[fat_mass] [decimal](10, 2) NULL,
	[protein] [decimal](10, 2) NULL,
	[left_arm_lean] [decimal](10, 2) NULL,
	[right_arm_lean] [decimal](10, 2) NULL,
	[left_leg_lean] [decimal](10, 2) NULL,
	[right_leg_lean] [decimal](10, 2) NULL,
	[left_arm_fat] [decimal](10, 2) NULL,
	[right_arm_fat] [decimal](10, 2) NULL,
	[left_leg_fat] [decimal](10, 2) NULL,
	[right_leg_fat] [decimal](10, 2) NULL,
	[source] [nvarchar](255) NULL,
	[image_path] [nvarchar](255) NULL,
	[created_by] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[income_statements]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[income_statements](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[state] [nvarchar](255) NOT NULL,
	[type] [nvarchar](255) NOT NULL,
	[amount] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[job_batches]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[job_batches](
	[id] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[total_jobs] [int] NOT NULL,
	[pending_jobs] [int] NOT NULL,
	[failed_jobs] [int] NOT NULL,
	[failed_job_ids] [nvarchar](max) NOT NULL,
	[options] [nvarchar](max) NULL,
	[cancelled_at] [int] NULL,
	[created_at] [int] NOT NULL,
	[finished_at] [int] NULL,
 CONSTRAINT [job_batches_id_primary] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[jobs]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[jobs](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[queue] [nvarchar](255) NOT NULL,
	[payload] [nvarchar](max) NOT NULL,
	[attempts] [tinyint] NOT NULL,
	[reserved_at] [int] NULL,
	[available_at] [int] NOT NULL,
	[created_at] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[lineage_in_bodies]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[lineage_in_bodies](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[january] [nvarchar](255) NULL,
	[february] [nvarchar](255) NULL,
	[march] [nvarchar](255) NULL,
	[april] [nvarchar](255) NULL,
	[may] [nvarchar](255) NULL,
	[june] [nvarchar](255) NULL,
	[july] [nvarchar](255) NULL,
	[august] [nvarchar](255) NULL,
	[september] [nvarchar](255) NULL,
	[october] [nvarchar](255) NULL,
	[november] [nvarchar](255) NULL,
	[december] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[lineages]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[lineages](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_supplements] [nvarchar](255) NULL,
	[code_systems] [nvarchar](255) NULL,
	[code_snacks] [nvarchar](255) NULL,
	[inputs] [nvarchar](255) NULL,
	[IncomeStatement] [nvarchar](255) NULL,
	[name] [nvarchar](255) NOT NULL,
	[january] [nvarchar](255) NULL,
	[february] [nvarchar](255) NULL,
	[march] [nvarchar](255) NULL,
	[april] [nvarchar](255) NULL,
	[may] [nvarchar](255) NULL,
	[june] [nvarchar](255) NULL,
	[july] [nvarchar](255) NULL,
	[august] [nvarchar](255) NULL,
	[september] [nvarchar](255) NULL,
	[october] [nvarchar](255) NULL,
	[november] [nvarchar](255) NULL,
	[december] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[memberships]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[memberships](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[system_code] [nvarchar](255) NULL,
	[package_name] [nvarchar](255) NULL,
	[starts_at] [datetime] NULL,
	[ends_at] [datetime] NULL,
	[status] [nvarchar](255) NOT NULL,
	[amount] [decimal](12, 2) NOT NULL,
	[paid] [decimal](12, 2) NOT NULL,
	[frozen_at] [datetime] NULL,
	[cancelled_at] [datetime] NULL,
	[created_by] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[migrations]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[migrations](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[migration] [nvarchar](255) NOT NULL,
	[batch] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[notifications]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[notifications](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_client] [nvarchar](255) NULL,
	[code_employee] [nvarchar](255) NULL,
	[code_supplements] [nvarchar](255) NULL,
	[code_systems] [nvarchar](255) NULL,
	[icon] [nvarchar](max) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[type] [nvarchar](255) NOT NULL,
	[description] [nvarchar](max) NOT NULL,
	[amount] [nvarchar](255) NULL,
	[residual] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
	[read_at] [datetime] NULL,
	[action_url] [nvarchar](255) NULL,
	[reference_type] [nvarchar](255) NULL,
	[reference_id] [bigint] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[orders]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[orders](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[phone] [nvarchar](255) NOT NULL,
	[subject] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[password_reset_tokens]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[password_reset_tokens](
	[email] [nvarchar](255) NOT NULL,
	[token] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
 CONSTRAINT [password_reset_tokens_email_primary] PRIMARY KEY CLUSTERED 
(
	[email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[payment_registries]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[payment_registries](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[order_name] [nvarchar](255) NOT NULL,
	[type] [nvarchar](255) NOT NULL,
	[amount] [nvarchar](255) NOT NULL,
	[paymonth] [nvarchar](255) NOT NULL,
	[code_payments] [nvarchar](255) NOT NULL,
	[code_employee] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[payments]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[payments](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[code_employee] [nvarchar](255) NOT NULL,
	[code_supplements] [nvarchar](255) NULL,
	[code_systems] [nvarchar](255) NULL,
	[code_snacks] [nvarchar](255) NULL,
	[code_request_payment] [nvarchar](255) NULL,
	[order_name] [nvarchar](255) NOT NULL,
	[type] [nvarchar](255) NOT NULL,
	[paymonth] [nvarchar](255) NOT NULL,
	[payday] [nvarchar](255) NOT NULL,
	[amount] [bigint] NOT NULL,
	[paid] [bigint] NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[qr_scan_logs]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[qr_scan_logs](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[qr_code_id] [bigint] NULL,
	[code_client] [nvarchar](255) NULL,
	[scanned_at] [datetime] NOT NULL,
	[ip] [nvarchar](45) NULL,
	[user_agent] [nvarchar](255) NULL,
	[source] [nvarchar](255) NULL,
	[authenticated_user] [nvarchar](255) NULL,
	[success] [bit] NOT NULL,
	[reason] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[records]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[records](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[name_client] [nvarchar](255) NOT NULL,
	[state] [nvarchar](255) NOT NULL,
	[amount] [nvarchar](255) NOT NULL,
	[attachment] [nvarchar](255) NULL,
	[code_employee] [nvarchar](255) NOT NULL,
	[name_employee] [nvarchar](255) NOT NULL,
	[phone_employee] [nvarchar](255) NOT NULL,
	[job_role_employee] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[requests_payments]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[requests_payments](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[fname] [nvarchar](255) NOT NULL,
	[lname] [nvarchar](255) NOT NULL,
	[order_name] [nvarchar](255) NOT NULL,
	[amount] [nvarchar](255) NOT NULL,
	[state] [nvarchar](255) NOT NULL,
	[payday] [nvarchar](255) NOT NULL,
	[code_employee] [nvarchar](255) NULL,
	[code_supplements] [nvarchar](255) NULL,
	[code_systems] [nvarchar](255) NULL,
	[code_snacks] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[sessions]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[sessions](
	[id] [nvarchar](255) NOT NULL,
	[user_id] [bigint] NULL,
	[ip_address] [nvarchar](45) NULL,
	[user_agent] [nvarchar](max) NULL,
	[payload] [nvarchar](max) NOT NULL,
	[last_activity] [int] NOT NULL,
 CONSTRAINT [sessions_id_primary] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[setting_clients]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[setting_clients](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[class_reminders] [bit] NOT NULL,
	[payment_date] [bit] NOT NULL,
	[promotions] [bit] NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[setting_companies]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[setting_companies](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_employee] [nvarchar](255) NOT NULL,
	[view_logs_logins] [bit] NOT NULL,
	[supplements_requests] [bit] NOT NULL,
	[subscription_requests] [bit] NOT NULL,
	[add_employees] [bit] NOT NULL,
	[subscription_application_form] [bit] NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[setting_employees]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[setting_employees](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[code_employee] [nvarchar](255) NOT NULL,
	[class_reminders] [bit] NOT NULL,
	[login_alerts] [bit] NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[snacks]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[snacks](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[amount] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[supplements]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[supplements](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[description] [nvarchar](max) NULL,
	[img] [nvarchar](255) NOT NULL,
	[amount] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
	[discount] [varchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[systems]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[systems](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](255) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[code_features] [nvarchar](255) NOT NULL,
	[defult] [nvarchar](255) NOT NULL,
	[amount] [nvarchar](255) NOT NULL,
	[duration] [nvarchar](255) NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[users]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[users](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[name] [nvarchar](255) NOT NULL,
	[email] [nvarchar](255) NOT NULL,
	[email_verified_at] [datetime] NULL,
	[password] [nvarchar](255) NOT NULL,
	[remember_token] [nvarchar](100) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[workout_plan_days]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[workout_plan_days](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[workout_plan_id] [bigint] NOT NULL,
	[day_name] [nvarchar](255) NOT NULL,
	[position] [int] NOT NULL,
	[coach_note] [nvarchar](max) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[workout_plan_exercises]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[workout_plan_exercises](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[workout_plan_day_id] [bigint] NOT NULL,
	[exercise_name] [nvarchar](255) NOT NULL,
	[sets] [int] NULL,
	[repetitions] [int] NULL,
	[weight] [decimal](12, 2) NULL,
	[rest_seconds] [int] NULL,
	[duration_minutes] [int] NULL,
	[coach_note] [nvarchar](max) NULL,
	[position] [int] NOT NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
	[image_path] [nvarchar](255) NULL,
	[video_path] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[workout_plans]    Script Date: 12/23/2026 10:56:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[workout_plans](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[code_client] [nvarchar](255) NOT NULL,
	[code_coach] [nvarchar](255) NULL,
	[title] [nvarchar](255) NOT NULL,
	[description] [nvarchar](max) NULL,
	[version] [int] NOT NULL,
	[status] [nvarchar](255) NOT NULL,
	[created_by] [nvarchar](255) NULL,
	[created_at] [datetime] NULL,
	[updated_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[attendance_sessions] ON 

INSERT [dbo].[attendance_sessions] ([id], [code_client], [entrance_at], [exit_at], [entrance_source], [exit_source], [entrance_employee], [exit_employee], [entrance_device], [exit_device], [status], [created_at], [updated_at]) VALUES (1, N'1483930267', CAST(N'2026-12-18T15:36:54.267' AS DateTime), CAST(N'2026-12-18T16:00:23.623' AS DateTime), NULL, NULL, N'1469301573', N'1469301573', NULL, NULL, N'closed', CAST(N'2026-12-18T15:36:54.267' AS DateTime), CAST(N'2026-12-18T16:00:23.623' AS DateTime))
SET IDENTITY_INSERT [dbo].[attendance_sessions] OFF
GO
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-1769bb109dc114eb114a8c3ffff061f9', N'i:1;', 1789813553)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-1769bb109dc114eb114a8c3ffff061f9:timer', N'i:1789813553;', 1789813553)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-82435ec1cc12cd40b31bdcc11bba2931', N'i:1;', 1797602789)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-82435ec1cc12cd40b31bdcc11bba2931:timer', N'i:1797602789;', 1797602789)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-9a45064be4c6c9841744eeb9fcb95e9c', N'i:1;', 1789813868)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-9a45064be4c6c9841744eeb9fcb95e9c:timer', N'i:1789813868;', 1789813868)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-9f20892f1fbbe93952dc6ed534a35ee2', N'i:1;', 1789837797)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-9f20892f1fbbe93952dc6ed534a35ee2:timer', N'i:1789837797;', 1789837797)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-a98bab430e35d507ea24cb1105803ed2', N'i:1;', 1789838235)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-a98bab430e35d507ea24cb1105803ed2:timer', N'i:1789838235;', 1789838235)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-ca37edbf8b6122cc30e130749c03f8b3', N'i:1;', 1788546179)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-ca37edbf8b6122cc30e130749c03f8b3:timer', N'i:1788546179;', 1788546179)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-d85db797fca691b0301efe336e6d60c2', N'i:1;', 1797615200)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-d85db797fca691b0301efe336e6d60c2:timer', N'i:1797615200;', 1797615200)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-d890157f1407526d19b903ba60872ab9', N'i:1;', 1789813814)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-d890157f1407526d19b903ba60872ab9:timer', N'i:1789813814;', 1789813814)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-fff0314553a01c7167125916e257e113', N'i:1;', 1789835825)
INSERT [dbo].[cache] ([key], [value], [expiration]) VALUES (N'laravel-cache-fff0314553a01c7167125916e257e113:timer', N'i:1789835825;', 1789835825)
GO
SET IDENTITY_INSERT [dbo].[client_qr_codes] ON 

INSERT [dbo].[client_qr_codes] ([id], [code_client], [token_hash], [token_version], [purpose], [status], [expires_at], [last_scanned_at], [scan_count], [created_by], [revoked_at], [created_at], [updated_at], [barcode]) VALUES (1, N'1483930267', NULL, 1, N'attendance', N'active', NULL, NULL, 0, N'1483930267', NULL, CAST(N'2026-09-04T11:55:46.150' AS DateTime), CAST(N'2026-09-04T11:55:46.150' AS DateTime), N'6546017230060')
INSERT [dbo].[client_qr_codes] ([id], [code_client], [token_hash], [token_version], [purpose], [status], [expires_at], [last_scanned_at], [scan_count], [created_by], [revoked_at], [created_at], [updated_at], [barcode]) VALUES (2, N'783259749', NULL, 1, N'attendance', N'active', NULL, NULL, 0, N'783259749', NULL, CAST(N'2026-09-04T11:55:46.200' AS DateTime), CAST(N'2026-09-04T11:55:46.200' AS DateTime), N'3602221726423')
INSERT [dbo].[client_qr_codes] ([id], [code_client], [token_hash], [token_version], [purpose], [status], [expires_at], [last_scanned_at], [scan_count], [created_by], [revoked_at], [created_at], [updated_at], [barcode]) VALUES (5, N'1483930267', N'49664e1256dada0ccdf82ca86e47a352e6ffdf013dcf4b81f83b93a48da105bf', 1, N'client_identity', N'revoked', NULL, NULL, 0, N'1483930267', CAST(N'2026-09-19T10:08:17.360' AS DateTime), CAST(N'2026-09-19T09:13:12.617' AS DateTime), CAST(N'2026-09-19T10:08:17.360' AS DateTime), NULL)
INSERT [dbo].[client_qr_codes] ([id], [code_client], [token_hash], [token_version], [purpose], [status], [expires_at], [last_scanned_at], [scan_count], [created_by], [revoked_at], [created_at], [updated_at], [barcode]) VALUES (6, N'1483930267', N'010ba8e5472a0c8bf321c35795a15a9cc6a97238a26d9eb41d8dcc9a16c45ef0', 1, N'client_identity', N'revoked', NULL, NULL, 0, N'1483930267', CAST(N'2026-11-13T15:36:27.427' AS DateTime), CAST(N'2026-09-19T10:08:17.367' AS DateTime), CAST(N'2026-11-13T15:36:27.427' AS DateTime), NULL)
INSERT [dbo].[client_qr_codes] ([id], [code_client], [token_hash], [token_version], [purpose], [status], [expires_at], [last_scanned_at], [scan_count], [created_by], [revoked_at], [created_at], [updated_at], [barcode]) VALUES (14, N'1483930267', N'2a5a5c69cc6e2971c5e9937adc21ad87fe27fe634070aeda27719ee47c076451', 1, N'client_identity', N'revoked', NULL, NULL, 0, N'1483930267', CAST(N'2026-12-19T09:17:35.753' AS DateTime), CAST(N'2026-11-13T15:36:27.540' AS DateTime), CAST(N'2026-12-19T09:17:35.753' AS DateTime), NULL)
INSERT [dbo].[client_qr_codes] ([id], [code_client], [token_hash], [token_version], [purpose], [status], [expires_at], [last_scanned_at], [scan_count], [created_by], [revoked_at], [created_at], [updated_at], [barcode]) VALUES (15, N'1483930267', N'2aea71c4868041688672606007db0cbbe98fc534aa21413f042498762cd18190', 1, N'client_identity', N'revoked', NULL, NULL, 0, N'1483930267', CAST(N'2026-12-19T09:17:39.910' AS DateTime), CAST(N'2026-12-19T09:17:35.787' AS DateTime), CAST(N'2026-12-19T09:17:39.910' AS DateTime), NULL)
INSERT [dbo].[client_qr_codes] ([id], [code_client], [token_hash], [token_version], [purpose], [status], [expires_at], [last_scanned_at], [scan_count], [created_by], [revoked_at], [created_at], [updated_at], [barcode]) VALUES (16, N'1483930267', N'7b5e9fb86864d6742f894520c93c0b3a6efe111b74884f174a8a2d2fa14f2618', 1, N'client_identity', N'revoked', NULL, NULL, 0, N'1483930267', CAST(N'2026-12-19T09:48:34.823' AS DateTime), CAST(N'2026-12-19T09:17:39.917' AS DateTime), CAST(N'2026-12-19T09:48:34.823' AS DateTime), NULL)
INSERT [dbo].[client_qr_codes] ([id], [code_client], [token_hash], [token_version], [purpose], [status], [expires_at], [last_scanned_at], [scan_count], [created_by], [revoked_at], [created_at], [updated_at], [barcode]) VALUES (17, N'1483930267', N'6214adeebfe188117e2ae93e0c89b33cdc7814b3de8ea216e23b7118d85b46b2', 1, N'client_identity', N'active', NULL, NULL, 0, N'1483930267', NULL, CAST(N'2026-12-19T09:48:34.843' AS DateTime), CAST(N'2026-12-19T09:48:34.843' AS DateTime), NULL)
SET IDENTITY_INSERT [dbo].[client_qr_codes] OFF
GO
SET IDENTITY_INSERT [dbo].[clients] ON 

INSERT [dbo].[clients] ([id], [code], [fname], [lname], [email], [phone], [state], [category], [documentation], [img], [password], [created_at], [updated_at], [year_inbody], [remember_token]) VALUES (9, N'1483930267', N'Kareem', N'Abogabal', N'kareemabogabal41@gmail.com', N'01092320210', N'client', N'pro', N'true', N'1759877984.jpg', N'$2y$12$N9JRDKJP/lG/qp6xNCKiWOqZwHXiFjZZyKl2hapflGJGat.SXuLmy', CAST(N'2025-10-07T22:24:10.773' AS DateTime), CAST(N'2026-12-18T16:04:40.010' AS DateTime), 2026, N'rrKczKkLSFUXarVrDehCqDPkR85QE8XRanOM3rIVDoTlZu3ikKzcd6tL4gKJ')
INSERT [dbo].[clients] ([id], [code], [fname], [lname], [email], [phone], [state], [category], [documentation], [img], [password], [created_at], [updated_at], [year_inbody], [remember_token]) VALUES (16, N'783259749', N'Ahmed', N'sholah', N'Ahmed@gmail.com', N'01092320210', N'client', N'pro', N'false', NULL, N'$2y$12$hMF4XQTkaoSLxvQRirRrleeqJwck35Lnps1j4wvGvclXu73iokam2', CAST(N'2025-10-28T18:02:14.937' AS DateTime), CAST(N'2025-10-28T18:02:14.937' AS DateTime), 2026, NULL)
SET IDENTITY_INSERT [dbo].[clients] OFF
GO
SET IDENTITY_INSERT [dbo].[coach_assignments] ON 

INSERT [dbo].[coach_assignments] ([id], [code_client], [code_coach], [requested_by_type], [requested_by_id], [direction], [status], [reason], [admin_note], [rejection_reason], [requested_at], [approved_at], [rejected_at], [cancelled_at], [started_at], [ended_at], [approved_by], [rejected_by], [created_at], [updated_at]) VALUES (3, N'1483930267', N'415879046', N'coach', 4, N'coach_to_client', N'ended', N'test', NULL, NULL, CAST(N'2026-09-19T17:11:33.617' AS DateTime), CAST(N'2026-09-19T17:17:36.060' AS DateTime), NULL, NULL, CAST(N'2026-09-19T17:17:36.060' AS DateTime), CAST(N'2026-12-18T14:45:29.950' AS DateTime), N'1469301573', NULL, CAST(N'2026-09-19T17:11:33.617' AS DateTime), CAST(N'2026-12-18T14:45:29.950' AS DateTime))
SET IDENTITY_INSERT [dbo].[coach_assignments] OFF
GO
SET IDENTITY_INSERT [dbo].[coach_profiles] ON 

INSERT [dbo].[coach_profiles] ([id], [code_employee], [specialization], [max_active_clients], [is_active], [availability], [created_at], [updated_at]) VALUES (2, N'415879046', NULL, 10, 1, N'available', CAST(N'2026-09-19T17:11:33.597' AS DateTime), CAST(N'2026-12-18T14:28:36.683' AS DateTime))
SET IDENTITY_INSERT [dbo].[coach_profiles] OFF
GO
SET IDENTITY_INSERT [dbo].[customer_requests] ON 

INSERT [dbo].[customer_requests] ([id], [code], [code_client], [code_order], [code_payment], [fname], [lname], [email], [quantity], [phone], [type], [state], [system], [supplement], [amount], [paid], [created_at], [updated_at]) VALUES (5, N'1773091288', N'1483930267', N'1152523311', NULL, N'Kareem', N'Galaxy', NULL, NULL, N'01092320210', N'system', N'request', N'pro', NULL, 1000, 0, CAST(N'2026-12-20T10:25:54.777' AS DateTime), CAST(N'2026-12-20T10:25:54.777' AS DateTime))
SET IDENTITY_INSERT [dbo].[customer_requests] OFF
GO
SET IDENTITY_INSERT [dbo].[employees] ON 

INSERT [dbo].[employees] ([id], [code], [fname], [lname], [job_role], [phone], [img], [email], [password], [documentation], [created_at], [updated_at]) VALUES (1, N'1945630573', N'System', N'Team', N'administrator', N'01000458275', NULL, N'systemsyntax120@gmail.com', N'$2y$12$DmwX/1Hg6j/rc/pANhimTOsH6BNgtGAOkfmddzqZRu6LtvfivjZ3C', N'true', CAST(N'2025-09-21T00:10:44.350' AS DateTime), CAST(N'2026-08-11T17:36:21.510' AS DateTime))
INSERT [dbo].[employees] ([id], [code], [fname], [lname], [job_role], [phone], [img], [email], [password], [documentation], [created_at], [updated_at]) VALUES (2, N'1469301573', N'Kareem', N'Abogabal', N'admin', N'01092320210', N'1759349796.jpg', N'kareemabogabal41@gmail.com', N'$2y$12$76A12mfGiw85ksPM9xfKiOLZ4g.5TiDcwMtC73Y1SWsdASfK6wmtS', N'true', CAST(N'2025-09-21T00:10:44.350' AS DateTime), CAST(N'2026-09-19T13:08:33.223' AS DateTime))
INSERT [dbo].[employees] ([id], [code], [fname], [lname], [job_role], [phone], [img], [email], [password], [documentation], [created_at], [updated_at]) VALUES (4, N'415879046', N'Coach', N'Test', N'coach', N'01000000000', N'2026-09-18_7-11_PM-6239.png', N'coachtest@test.local', N'$2y$12$Y7MqzEO0vfidUi0ZiL3s/eppzRBLNc8TmMcb2NZ7NqyNQlvcft8ma', N'true', CAST(N'2026-09-18T19:11:30.970' AS DateTime), CAST(N'2026-09-19T17:06:59.480' AS DateTime))
SET IDENTITY_INSERT [dbo].[employees] OFF
GO
SET IDENTITY_INSERT [dbo].[feature_systems] ON 

INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (1, N'922373129', N'CRM', N'true', N'1243575061', CAST(N'2025-09-25T11:04:34.470' AS DateTime), CAST(N'2025-09-25T11:11:37.200' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (7, N'181880192', N'CRM', N'true', N'1271509912', CAST(N'2025-09-25T11:05:54.520' AS DateTime), CAST(N'2025-09-25T11:51:16.037' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (8, N'382887379', N'CRM', N'false', N'1731733576', CAST(N'2025-09-25T11:08:13.133' AS DateTime), CAST(N'2025-09-25T11:08:13.133' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (9, N'615755129', N'analysis', N'true', N'1152523311', CAST(N'2025-09-25T11:31:05.547' AS DateTime), CAST(N'2025-09-25T11:31:05.547' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (10, N'615755129', N'CRM', N'true', N'1152523311', CAST(N'2025-09-25T11:31:05.617' AS DateTime), CAST(N'2025-09-25T11:31:05.617' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (11, N'615755129', N'Backup', N'true', N'1152523311', CAST(N'2025-10-22T11:09:55.200' AS DateTime), CAST(N'2025-10-22T11:09:55.200' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (12, N'615755129', N'Priority', N'true', N'1152523311', CAST(N'2025-10-22T11:09:55.223' AS DateTime), CAST(N'2025-10-22T11:09:55.223' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (13, N'615755129', N'Unlimited', N'true', N'1152523311', CAST(N'2025-10-22T11:09:55.240' AS DateTime), CAST(N'2025-10-22T11:09:55.240' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (14, N'615755129', N'Sync', N'true', N'1152523311', CAST(N'2025-10-22T11:09:55.247' AS DateTime), CAST(N'2025-10-22T11:09:55.247' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (15, N'615755129', N'Mobile', N'true', N'1152523311', CAST(N'2025-10-22T11:09:55.260' AS DateTime), CAST(N'2025-10-22T11:09:55.260' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (16, N'615755129', N'Desktop', N'true', N'1152523311', CAST(N'2025-10-22T11:09:55.267' AS DateTime), CAST(N'2025-10-22T11:09:55.267' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (17, N'615755129', N'Onboarding', N'true', N'1152523311', CAST(N'2025-10-22T11:09:55.277' AS DateTime), CAST(N'2025-10-22T11:09:55.277' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (18, N'615755129', N'Planner', N'true', N'1152523311', CAST(N'2025-10-22T11:09:55.287' AS DateTime), CAST(N'2025-10-22T11:09:55.287' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (19, N'615755129', N'Goals', N'true', N'1152523311', CAST(N'2025-10-22T11:15:33.473' AS DateTime), CAST(N'2025-10-22T11:15:33.473' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (20, N'615755129', N'Tasks', N'true', N'1152523311', CAST(N'2025-10-22T11:15:33.483' AS DateTime), CAST(N'2025-10-22T11:15:33.483' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (21, N'615755129', N'Templates', N'true', N'1152523311', CAST(N'2025-10-22T11:15:33.487' AS DateTime), CAST(N'2025-10-22T11:15:33.487' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (22, N'615755129', N'Themes', N'true', N'1152523311', CAST(N'2025-10-22T11:15:33.490' AS DateTime), CAST(N'2025-10-22T11:15:33.490' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (23, N'615755129', N'GDPR', N'true', N'1152523311', CAST(N'2025-10-22T11:15:33.493' AS DateTime), CAST(N'2025-10-22T11:15:33.493' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (24, N'615755129', N'MFA', N'true', N'1152523311', CAST(N'2025-10-22T11:18:55.533' AS DateTime), CAST(N'2025-10-22T11:18:55.533' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (25, N'615755129', N'Trials', N'true', N'1152523311', CAST(N'2025-10-22T11:18:55.540' AS DateTime), CAST(N'2025-10-22T11:18:55.540' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (26, N'615755129', N'ROI', N'true', N'1152523311', CAST(N'2025-10-22T11:18:55.543' AS DateTime), CAST(N'2025-10-22T11:18:55.543' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (27, N'181880192', N'REST', N'true', N'1271509912', CAST(N'2025-10-22T12:01:13.913' AS DateTime), CAST(N'2025-10-22T12:01:13.913' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (28, N'181880192', N'SSO', N'true', N'1271509912', CAST(N'2025-10-22T12:01:13.933' AS DateTime), CAST(N'2025-10-22T12:01:13.933' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (29, N'181880192', N'Streaming', N'true', N'1271509912', CAST(N'2025-10-22T12:01:13.933' AS DateTime), CAST(N'2025-10-22T12:01:13.933' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (30, N'181880192', N'Coupons', N'true', N'1271509912', CAST(N'2025-10-22T12:01:13.937' AS DateTime), CAST(N'2025-10-22T12:01:13.937' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (31, N'181880192', N'Marketplace', N'true', N'1271509912', CAST(N'2025-10-22T12:01:13.937' AS DateTime), CAST(N'2025-10-22T12:01:13.937' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (32, N'181880192', N'Push', N'true', N'1271509912', CAST(N'2025-10-22T12:01:13.940' AS DateTime), CAST(N'2025-10-22T12:01:13.940' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (33, N'181880192', N'ROI', N'true', N'1271509912', CAST(N'2025-10-22T12:01:51.987' AS DateTime), CAST(N'2025-10-22T12:01:51.987' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (34, N'181880192', N'GDPR', N'true', N'1271509912', CAST(N'2025-10-22T12:01:52.033' AS DateTime), CAST(N'2025-10-22T12:01:52.033' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (35, N'181880192', N'ROI', N'true', N'1271509912', CAST(N'2025-10-22T12:01:52.043' AS DateTime), CAST(N'2025-10-22T12:01:52.043' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (36, N'922373129', N'OfflineMode', N'true', N'1243575061', CAST(N'2025-10-22T12:05:15.840' AS DateTime), CAST(N'2025-10-22T12:05:15.840' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (37, N'922373129', N'Roles', N'true', N'1243575061', CAST(N'2025-10-22T12:05:15.943' AS DateTime), CAST(N'2025-10-22T12:05:15.943' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (38, N'922373129', N'Geo', N'true', N'1243575061', CAST(N'2025-10-22T12:05:15.947' AS DateTime), CAST(N'2025-10-22T12:05:15.947' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (39, N'922373129', N'Push', N'true', N'1243575061', CAST(N'2025-10-22T12:05:15.953' AS DateTime), CAST(N'2025-10-22T12:05:15.953' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (40, N'922373129', N'Trials', N'true', N'1243575061', CAST(N'2025-10-22T12:05:15.957' AS DateTime), CAST(N'2025-10-22T12:05:15.957' AS DateTime))
INSERT [dbo].[feature_systems] ([id], [code], [name], [state], [code_system], [created_at], [updated_at]) VALUES (41, N'922373129', N'Export', N'true', N'1243575061', CAST(N'2025-10-22T12:05:16.083' AS DateTime), CAST(N'2025-10-22T12:05:16.083' AS DateTime))
SET IDENTITY_INSERT [dbo].[feature_systems] OFF
GO
SET IDENTITY_INSERT [dbo].[files_exercises] ON 

INSERT [dbo].[files_exercises] ([id], [code], [name], [pathImg], [pathVideo], [created_at], [updated_at]) VALUES (1, N'248756954', N'upper', N'images/exercises/upper/1761763134_ChatGPT_Image_22_أكتوبر_2025__08_50_22_م-removebg-preview.png', N'video/exercises/upper/1758486671Whisk_cauajdawyzkwy2jmlteymjctngiwmy04nwy1lty.mp4', CAST(N'2025-09-21T20:31:11.213' AS DateTime), CAST(N'2025-10-29T18:38:54.113' AS DateTime))
INSERT [dbo].[files_exercises] ([id], [code], [name], [pathImg], [pathVideo], [created_at], [updated_at]) VALUES (2, N'1171778202', N'pull', N'images/exercises/pull/1758486809ChatGPT Image 17 أغسطس 2025، 02_55_13 م.png', N'video/exercises/pull/1758486809Whisk_cauajdq5ngu5ymyxltflowitndbins1iotvklwe.mp4', CAST(N'2025-09-21T20:33:29.017' AS DateTime), CAST(N'2025-09-21T20:33:29.017' AS DateTime))
INSERT [dbo].[files_exercises] ([id], [code], [name], [pathImg], [pathVideo], [created_at], [updated_at]) VALUES (3, N'393878125', N'up', N'images/exercises/up/1758728842ChatGPT Image 17 أغسطس 2025، 02_55_13 م.png', N'video/exercises/up/1758728842Whisk_cauajdq5ngu5ymyxltflowitndbins1iotvklwe.mp4', CAST(N'2025-09-24T15:47:22.647' AS DateTime), CAST(N'2025-09-24T15:47:22.647' AS DateTime))
SET IDENTITY_INSERT [dbo].[files_exercises] OFF
GO
SET IDENTITY_INSERT [dbo].[histories] ON 

INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10194, N'1365258231', N'1483930267', NULL, N'Kareem Abogabal', N'request', NULL, N'Whey protein', N'Kareem Abogabal', CAST(N'2026-09-19T12:25:54.847' AS DateTime), CAST(N'2026-09-19T12:25:54.847' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10195, N'1312605652', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-09-19T12:34:15.853' AS DateTime), CAST(N'2026-09-19T12:34:15.853' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10196, N'336801053', NULL, N'1469301573', N'Kareem Abogabal', N'acceptance', N'1500', N'Whey protein', N'Kareem Abogabal', CAST(N'2026-09-19T14:23:04.810' AS DateTime), CAST(N'2026-09-19T14:23:04.810' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10197, N'1052020936', N'1483930267', N'1469301573', N'kareem abogabal', N'entrance', NULL, NULL, N'Kareem Abogabal', CAST(N'2026-09-19T14:23:50.457' AS DateTime), CAST(N'2026-09-19T14:23:50.457' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10198, N'113810445', N'1483930267', N'1469301573', N'Kareem Abogabal', N'exit', N'200', N'1458766887', NULL, CAST(N'2026-09-19T15:08:02.323' AS DateTime), CAST(N'2026-09-19T15:08:02.323' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10199, N'833967003', N'1483930267', N'1469301573', N'kareem abogabal', N'entrance', NULL, NULL, N'Kareem Abogabal', CAST(N'2026-09-19T15:22:54.360' AS DateTime), CAST(N'2026-09-19T15:22:54.360' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10200, N'247445360', N'1483930267', N'1469301573', N'Kareem Abogabal', N'exit', N'300', N'316196452', NULL, CAST(N'2026-09-19T15:23:08.853' AS DateTime), CAST(N'2026-09-19T15:23:08.853' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10201, N'609625354', NULL, N'415879046', N'Coach Test', N'login', NULL, NULL, N'system', CAST(N'2026-09-19T16:32:00.410' AS DateTime), CAST(N'2026-09-19T16:32:00.410' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10203, N'654684145', NULL, N'415879046', N'Coach Test', N'login', NULL, NULL, N'system', CAST(N'2026-09-19T17:07:37.450' AS DateTime), CAST(N'2026-09-19T17:07:37.450' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10204, N'1561919985', NULL, N'415879046', N'Coach Test', N'login', NULL, NULL, N'system', CAST(N'2026-09-19T17:08:57.473' AS DateTime), CAST(N'2026-09-19T17:08:57.473' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10205, N'1626557775', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-09-19T17:11:48.840' AS DateTime), CAST(N'2026-09-19T17:11:48.840' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10207, N'697984565', N'1483930267', N'1469301573', N'kareem abogabal', N'entrance', NULL, NULL, N'Kareem Abogabal', CAST(N'2026-09-19T17:31:21.620' AS DateTime), CAST(N'2026-09-19T17:31:21.620' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10208, N'869016622', N'1483930267', N'1469301573', N'Kareem Abogabal', N'exit', N'500', N'1458766887', NULL, CAST(N'2026-09-19T17:31:39.513' AS DateTime), CAST(N'2026-09-19T17:31:39.513' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10209, N'1030607358', N'1483930267', N'1469301573', N'kareem abogabal', N'entrance', NULL, NULL, N'Kareem Abogabal', CAST(N'2026-09-19T17:47:12.093' AS DateTime), CAST(N'2026-09-19T17:47:12.093' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10210, N'445706358', N'1483930267', N'1469301573', N'Kareem Abogabal', N'exit', N'200', N'316196452', NULL, CAST(N'2026-09-19T17:47:25.987' AS DateTime), CAST(N'2026-09-19T17:47:25.987' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10211, N'1690157081', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T14:10:08.813' AS DateTime), CAST(N'2026-12-18T14:10:08.813' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10212, N'1539204664', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T14:27:55.180' AS DateTime), CAST(N'2026-12-18T14:27:55.180' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10213, N'201229339', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T14:28:28.900' AS DateTime), CAST(N'2026-12-18T14:28:28.900' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10214, N'561515626', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T14:28:35.960' AS DateTime), CAST(N'2026-12-18T14:28:35.960' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10215, N'1162885700', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:05:47.753' AS DateTime), CAST(N'2026-12-18T15:05:47.753' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10218, N'164046369', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:15:37.283' AS DateTime), CAST(N'2026-12-18T15:15:37.283' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10219, N'561151105', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:17:40.930' AS DateTime), CAST(N'2026-12-18T15:17:40.930' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10220, N'535745286', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:20:07.633' AS DateTime), CAST(N'2026-12-18T15:20:07.633' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10221, N'28824333', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:22:09.173' AS DateTime), CAST(N'2026-12-18T15:22:09.173' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10222, N'690956278', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:22:25.793' AS DateTime), CAST(N'2026-12-18T15:22:25.793' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10223, N'1298521508', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:23:22.387' AS DateTime), CAST(N'2026-12-18T15:23:22.387' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10224, N'788943237', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:29:56.747' AS DateTime), CAST(N'2026-12-18T15:29:56.747' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10225, N'1485072258', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:30:39.043' AS DateTime), CAST(N'2026-12-18T15:30:39.043' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10226, N'351235453', N'1483930267', N'1469301573', N'Kareem Abogabal', N'entrance', NULL, NULL, N'Kareem Abogabal', CAST(N'2026-12-18T15:36:54.303' AS DateTime), CAST(N'2026-12-18T15:36:54.303' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10227, N'504391492', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:42:01.113' AS DateTime), CAST(N'2026-12-18T15:42:01.113' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10228, N'612820371', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:45:05.237' AS DateTime), CAST(N'2026-12-18T15:45:05.237' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10229, N'283705878', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:45:57.243' AS DateTime), CAST(N'2026-12-18T15:45:57.243' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10230, N'1693020905', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:46:30.040' AS DateTime), CAST(N'2026-12-18T15:46:30.040' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10231, N'987171217', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T15:57:53.090' AS DateTime), CAST(N'2026-12-18T15:57:53.090' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10232, N'241829479', N'1483930267', N'1469301573', N'Kareem Abogabal', N'exit', N'200', N'1152523311', N'Kareem Abogabal', CAST(N'2026-12-18T16:00:23.640' AS DateTime), CAST(N'2026-12-18T16:00:23.640' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10233, N'300746504', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:01:04.227' AS DateTime), CAST(N'2026-12-18T16:01:04.227' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10236, N'683891736', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:26:48.807' AS DateTime), CAST(N'2026-12-18T16:26:48.807' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10237, N'679372907', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:31:52.323' AS DateTime), CAST(N'2026-12-18T16:31:52.323' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10238, N'106360379', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:36:30.287' AS DateTime), CAST(N'2026-12-18T16:36:30.287' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10239, N'1485034366', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:37:20.500' AS DateTime), CAST(N'2026-12-18T16:37:20.500' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10240, N'1097077768', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:38:23.297' AS DateTime), CAST(N'2026-12-18T16:38:23.297' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10241, N'742365562', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:39:34.607' AS DateTime), CAST(N'2026-12-18T16:39:34.607' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10243, N'501383712', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:49:01.183' AS DateTime), CAST(N'2026-12-18T16:49:01.183' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10244, N'216971955', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:50:22.297' AS DateTime), CAST(N'2026-12-18T16:50:22.297' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10245, N'413554822', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:51:11.897' AS DateTime), CAST(N'2026-12-18T16:51:11.897' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10246, N'448131260', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T16:56:55.140' AS DateTime), CAST(N'2026-12-18T16:56:55.140' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10247, N'628117459', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T17:04:57.950' AS DateTime), CAST(N'2026-12-18T17:04:57.950' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10248, N'273786230', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T17:05:47.927' AS DateTime), CAST(N'2026-12-18T17:05:47.927' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10249, N'45557062', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T17:06:38.190' AS DateTime), CAST(N'2026-12-18T17:06:38.190' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10250, N'1090271143', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T17:21:20.377' AS DateTime), CAST(N'2026-12-18T17:21:20.377' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10251, N'405453902', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T17:32:20.850' AS DateTime), CAST(N'2026-12-18T17:32:20.850' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10252, N'565820314', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-18T18:16:46.087' AS DateTime), CAST(N'2026-12-18T18:16:46.087' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10253, N'1384616369', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T06:41:16.850' AS DateTime), CAST(N'2026-12-19T06:41:16.850' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10254, N'238888052', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T06:42:45.387' AS DateTime), CAST(N'2026-12-19T06:42:45.387' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10255, N'88554683', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T06:47:11.210' AS DateTime), CAST(N'2026-12-19T06:47:11.210' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10256, N'490425584', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T06:50:16.497' AS DateTime), CAST(N'2026-12-19T06:50:16.497' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10257, N'70585016', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T06:52:08.710' AS DateTime), CAST(N'2026-12-19T06:52:08.710' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10258, N'282380488', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T06:53:09.537' AS DateTime), CAST(N'2026-12-19T06:53:09.537' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10259, N'1545271664', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T07:14:36.037' AS DateTime), CAST(N'2026-12-19T07:14:36.037' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10260, N'1236870032', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T07:32:15.357' AS DateTime), CAST(N'2026-12-19T07:32:15.357' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10261, N'1366899579', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T07:37:32.540' AS DateTime), CAST(N'2026-12-19T07:37:32.540' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10263, N'1490016872', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T07:43:41.990' AS DateTime), CAST(N'2026-12-19T07:43:41.990' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10266, N'302184703', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T08:29:08.880' AS DateTime), CAST(N'2026-12-19T08:29:08.880' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10269, N'416082625', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T08:45:00.023' AS DateTime), CAST(N'2026-12-19T08:45:00.023' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10270, N'1300759556', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T09:03:13.270' AS DateTime), CAST(N'2026-12-19T09:03:13.270' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10271, N'1477703530', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T09:08:41.210' AS DateTime), CAST(N'2026-12-19T09:08:41.210' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10272, N'20020806', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T09:18:57.607' AS DateTime), CAST(N'2026-12-19T09:18:57.607' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10273, N'683282291', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T09:30:19.197' AS DateTime), CAST(N'2026-12-19T09:30:19.197' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10274, N'1011430825', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T09:34:04.597' AS DateTime), CAST(N'2026-12-19T09:34:04.597' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10275, N'1508212527', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T10:57:06.353' AS DateTime), CAST(N'2026-12-19T10:57:06.353' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10276, N'183405701', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T11:00:05.240' AS DateTime), CAST(N'2026-12-19T11:00:05.240' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10277, N'715936191', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T11:52:45.867' AS DateTime), CAST(N'2026-12-19T11:52:45.867' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10278, N'184969774', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T11:58:20.467' AS DateTime), CAST(N'2026-12-19T11:58:20.467' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10279, N'1642926211', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T12:25:26.463' AS DateTime), CAST(N'2026-12-19T12:25:26.463' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10280, N'892384531', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T12:27:33.063' AS DateTime), CAST(N'2026-12-19T12:27:33.063' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10281, N'1362128683', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T12:35:43.707' AS DateTime), CAST(N'2026-12-19T12:35:43.707' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10282, N'43293212', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T16:17:04.770' AS DateTime), CAST(N'2026-12-19T16:17:04.770' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10283, N'816450004', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T16:19:04.537' AS DateTime), CAST(N'2026-12-19T16:19:04.537' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10284, N'1671177026', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T16:28:56.647' AS DateTime), CAST(N'2026-12-19T16:28:56.647' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10285, N'346670388', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T16:30:45.503' AS DateTime), CAST(N'2026-12-19T16:30:45.503' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10286, N'661053828', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T16:32:37.433' AS DateTime), CAST(N'2026-12-19T16:32:37.433' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10287, N'810310921', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T16:34:28.060' AS DateTime), CAST(N'2026-12-19T16:34:28.060' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10288, N'438923445', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T18:25:52.013' AS DateTime), CAST(N'2026-12-19T18:25:52.013' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10289, N'1228309999', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T18:54:42.893' AS DateTime), CAST(N'2026-12-19T18:54:42.893' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10290, N'1064856006', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T18:58:08.777' AS DateTime), CAST(N'2026-12-19T18:58:08.777' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10291, N'686610607', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-19T19:05:45.743' AS DateTime), CAST(N'2026-12-19T19:05:45.743' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10292, N'1534233370', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-20T06:59:31.563' AS DateTime), CAST(N'2026-12-20T06:59:31.563' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10293, N'344138447', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-20T07:06:49.203' AS DateTime), CAST(N'2026-12-20T07:06:49.203' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10294, N'515433855', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-20T08:32:58.777' AS DateTime), CAST(N'2026-12-20T08:32:58.777' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10295, N'643652535', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-20T08:45:28.233' AS DateTime), CAST(N'2026-12-20T08:45:28.233' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10296, N'229356838', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-20T08:46:56.760' AS DateTime), CAST(N'2026-12-20T08:46:56.760' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10297, N'333956883', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-23T09:45:38.637' AS DateTime), CAST(N'2026-12-23T09:45:38.637' AS DateTime))
INSERT [dbo].[histories] ([id], [code], [code_client], [code_employee], [name], [state], [amount], [attachment], [registered_entity], [created_at], [updated_at]) VALUES (10298, N'1781728896', NULL, N'1469301573', N'Kareem Abogabal', N'login', NULL, NULL, N'system', CAST(N'2026-12-23T11:48:23.573' AS DateTime), CAST(N'2026-12-23T11:48:23.573' AS DateTime))
SET IDENTITY_INSERT [dbo].[histories] OFF
GO
SET IDENTITY_INSERT [dbo].[img_in_bodies] ON 

INSERT [dbo].[img_in_bodies] ([id], [code], [img], [created_at], [updated_at]) VALUES (1, N'1483930267', N'1797618377_0a7f4aab7af8116d.jpg', CAST(N'2026-12-18T18:26:17.313' AS DateTime), CAST(N'2026-12-18T18:26:17.313' AS DateTime))
SET IDENTITY_INSERT [dbo].[img_in_bodies] OFF
GO
SET IDENTITY_INSERT [dbo].[imports] ON 

INSERT [dbo].[imports] ([id], [code], [code_employee], [name], [state], [type], [amount], [quantity], [code_supplements], [code_snaks], [created_at], [updated_at]) VALUES (1, N'1000000001', N'1945630573', N'Whey protein', N'import', N'supplement', N'1500', 49, N'47299193', NULL, CAST(N'2026-08-08T16:43:55.420' AS DateTime), CAST(N'2026-09-19T14:23:04.783' AS DateTime))
INSERT [dbo].[imports] ([id], [code], [code_employee], [name], [state], [type], [amount], [quantity], [code_supplements], [code_snaks], [created_at], [updated_at]) VALUES (2, N'1000000002', N'1945630573', N'ISO ADD', N'import', N'supplement', N'1500', 40, N'1739744506', NULL, CAST(N'2026-08-08T16:43:55.450' AS DateTime), CAST(N'2026-08-08T16:43:55.450' AS DateTime))
INSERT [dbo].[imports] ([id], [code], [code_employee], [name], [state], [type], [amount], [quantity], [code_supplements], [code_snaks], [created_at], [updated_at]) VALUES (3, N'1000000003', N'1945630573', N'Whey protein ISO', N'import', N'supplement', N'1500', 2, N'1520393376', NULL, CAST(N'2026-08-08T16:43:55.457' AS DateTime), CAST(N'2026-08-08T16:43:55.457' AS DateTime))
INSERT [dbo].[imports] ([id], [code], [code_employee], [name], [state], [type], [amount], [quantity], [code_supplements], [code_snaks], [created_at], [updated_at]) VALUES (4, N'1000000004', N'1945630573', N'IntraPro', N'import', N'supplement', N'1500', 25, N'1627129830', NULL, CAST(N'2026-08-08T16:43:55.460' AS DateTime), CAST(N'2026-08-08T16:43:55.460' AS DateTime))
INSERT [dbo].[imports] ([id], [code], [code_employee], [name], [state], [type], [amount], [quantity], [code_supplements], [code_snaks], [created_at], [updated_at]) VALUES (5, N'1000000005', N'1945630573', N'Total War', N'import', N'supplement', N'1500', 15, N'1205345473', NULL, CAST(N'2026-08-08T16:43:55.463' AS DateTime), CAST(N'2026-08-08T16:43:55.463' AS DateTime))
INSERT [dbo].[imports] ([id], [code], [code_employee], [name], [state], [type], [amount], [quantity], [code_supplements], [code_snaks], [created_at], [updated_at]) VALUES (6, N'1000000006', N'1945630573', N'creatine', N'import', N'supplement', N'1850', 0, N'642692012', NULL, CAST(N'2026-08-08T16:43:55.467' AS DateTime), CAST(N'2026-08-08T16:43:55.467' AS DateTime))
INSERT [dbo].[imports] ([id], [code], [code_employee], [name], [state], [type], [amount], [quantity], [code_supplements], [code_snaks], [created_at], [updated_at]) VALUES (7, N'1000000007', N'1945630573', N'waters', N'import', N'snacks', N'15', 119, NULL, N'1458766887', CAST(N'2026-08-08T16:43:55.473' AS DateTime), CAST(N'2026-09-19T17:31:39.430' AS DateTime))
SET IDENTITY_INSERT [dbo].[imports] OFF
GO
SET IDENTITY_INSERT [dbo].[income_statements] ON 

INSERT [dbo].[income_statements] ([id], [code], [name], [state], [type], [amount], [created_at], [updated_at]) VALUES (1, N'1632796861', N'QA Whey', N'supplement', N'Revenues', N'200', CAST(N'2026-09-19T10:33:56.123' AS DateTime), CAST(N'2026-09-19T10:33:56.123' AS DateTime))
INSERT [dbo].[income_statements] ([id], [code], [name], [state], [type], [amount], [created_at], [updated_at]) VALUES (2, N'163093282', N'Whey protein', N'supplement', N'Revenues', N'150', CAST(N'2026-09-19T15:23:08.813' AS DateTime), CAST(N'2026-09-19T15:23:08.813' AS DateTime))
INSERT [dbo].[income_statements] ([id], [code], [name], [state], [type], [amount], [created_at], [updated_at]) VALUES (3, N'273644232', N'Whey protein', N'supplement', N'Revenues', N'242', CAST(N'2026-09-19T17:31:39.470' AS DateTime), CAST(N'2026-09-19T17:31:39.470' AS DateTime))
INSERT [dbo].[income_statements] ([id], [code], [name], [state], [type], [amount], [created_at], [updated_at]) VALUES (4, N'506677112', N'waters', N'snacks', N'Revenues', N'15', CAST(N'2026-09-19T17:31:39.493' AS DateTime), CAST(N'2026-09-19T17:31:39.493' AS DateTime))
INSERT [dbo].[income_statements] ([id], [code], [name], [state], [type], [amount], [created_at], [updated_at]) VALUES (5, N'866503224', N'Whey protein', N'supplement', N'Revenues', N'100', CAST(N'2026-09-19T17:47:25.957' AS DateTime), CAST(N'2026-09-19T17:47:25.957' AS DateTime))
SET IDENTITY_INSERT [dbo].[income_statements] OFF
GO
SET IDENTITY_INSERT [dbo].[jobs] ON 

INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (1, N'default', N'{"uuid":"1e304c89-4c4c-453c-8527-b22f9244ec68","displayName":"App\\Listeners\\CoachAssignmentNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:37:\"App\\Listeners\\CoachAssignmentNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:39:\"App\\Events\\CoachAssignmentStatusChanged\":2:{s:10:\"assignment\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:32:\"App\\Models\\Coach\\CoachAssignment\";s:2:\"id\";i:3;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:5:\"event\";s:9:\"requested\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1789837893,"delay":null}', 0, NULL, 1789837893, 1789837893)
INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (2, N'default', N'{"uuid":"665f2de5-ed90-4c99-8b60-9c3a27cc4b6b","displayName":"App\\Listeners\\CoachAssignmentNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:37:\"App\\Listeners\\CoachAssignmentNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:39:\"App\\Events\\CoachAssignmentStatusChanged\":2:{s:10:\"assignment\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:32:\"App\\Models\\Coach\\CoachAssignment\";s:2:\"id\";i:3;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:5:\"event\";s:9:\"requested\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1789837893,"delay":null}', 0, NULL, 1789837893, 1789837893)
INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (3, N'default', N'{"uuid":"927f372d-c40c-49d1-9a59-d9c17ce12d0a","displayName":"App\\Listeners\\CoachAssignmentNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:37:\"App\\Listeners\\CoachAssignmentNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:39:\"App\\Events\\CoachAssignmentStatusChanged\":2:{s:10:\"assignment\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:32:\"App\\Models\\Coach\\CoachAssignment\";s:2:\"id\";i:3;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:5:\"event\";s:8:\"approved\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1789838256,"delay":null}', 0, NULL, 1789838256, 1789838256)
INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (4, N'default', N'{"uuid":"6c9f4760-960c-497a-821d-62bcbdfed98c","displayName":"App\\Listeners\\CoachAssignmentNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:37:\"App\\Listeners\\CoachAssignmentNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:39:\"App\\Events\\CoachAssignmentStatusChanged\":2:{s:10:\"assignment\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:32:\"App\\Models\\Coach\\CoachAssignment\";s:2:\"id\";i:3;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:5:\"event\";s:8:\"approved\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1789838256,"delay":null}', 0, NULL, 1789838256, 1789838256)
INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (5, N'default', N'{"uuid":"cfe2ed5c-e5b6-40ff-9087-d17c251b79a4","displayName":"App\\Listeners\\CoachAssignmentNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:37:\"App\\Listeners\\CoachAssignmentNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:39:\"App\\Events\\CoachAssignmentStatusChanged\":2:{s:10:\"assignment\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:32:\"App\\Models\\Coach\\CoachAssignment\";s:2:\"id\";i:3;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:5:\"event\";s:5:\"ended\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1797605129,"delay":null}', 0, NULL, 1797605130, 1797605130)
INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (6, N'default', N'{"uuid":"37cd9e13-6d8e-4198-8403-6a82fae21dc1","displayName":"App\\Listeners\\CoachAssignmentNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:37:\"App\\Listeners\\CoachAssignmentNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:39:\"App\\Events\\CoachAssignmentStatusChanged\":2:{s:10:\"assignment\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:32:\"App\\Models\\Coach\\CoachAssignment\";s:2:\"id\";i:3;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:5:\"event\";s:5:\"ended\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1797605130,"delay":null}', 0, NULL, 1797605130, 1797605130)
INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (7, N'default', N'{"uuid":"233e4c07-23bf-42b3-a77d-b698695621fe","displayName":"App\\Listeners\\ClientAttendanceNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:38:\"App\\Listeners\\ClientAttendanceNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:34:\"App\\Events\\ClientAttendanceChanged\":3:{s:6:\"client\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:23:\"App\\Models\\Front\\Client\";s:2:\"id\";i:9;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:7:\"session\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:34:\"App\\Models\\Coach\\AttendanceSession\";s:2:\"id\";i:1;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:4:\"kind\";s:8:\"entrance\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1797608214,"delay":null}', 0, NULL, 1797608214, 1797608214)
INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (8, N'default', N'{"uuid":"972c5431-4e3c-4c1d-a131-120e44933dc0","displayName":"App\\Listeners\\ClientAttendanceNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:38:\"App\\Listeners\\ClientAttendanceNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:34:\"App\\Events\\ClientAttendanceChanged\":3:{s:6:\"client\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:23:\"App\\Models\\Front\\Client\";s:2:\"id\";i:9;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:7:\"session\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:34:\"App\\Models\\Coach\\AttendanceSession\";s:2:\"id\";i:1;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:4:\"kind\";s:8:\"entrance\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1797608214,"delay":null}', 0, NULL, 1797608214, 1797608214)
INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (9, N'default', N'{"uuid":"eedb1de4-1dd6-4cf1-8d63-0afe1ebba316","displayName":"App\\Listeners\\ClientAttendanceNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:38:\"App\\Listeners\\ClientAttendanceNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:34:\"App\\Events\\ClientAttendanceChanged\":3:{s:6:\"client\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:23:\"App\\Models\\Front\\Client\";s:2:\"id\";i:9;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:7:\"session\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:34:\"App\\Models\\Coach\\AttendanceSession\";s:2:\"id\";i:1;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:4:\"kind\";s:4:\"exit\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1797609623,"delay":null}', 0, NULL, 1797609623, 1797609623)
INSERT [dbo].[jobs] ([id], [queue], [payload], [attempts], [reserved_at], [available_at], [created_at]) VALUES (10, N'default', N'{"uuid":"83e04535-4903-4a83-94ec-2fba37688340","displayName":"App\\Listeners\\ClientAttendanceNotifier","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":20:{s:5:\"class\";s:38:\"App\\Listeners\\ClientAttendanceNotifier\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:34:\"App\\Events\\ClientAttendanceChanged\":3:{s:6:\"client\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:23:\"App\\Models\\Front\\Client\";s:2:\"id\";i:9;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:7:\"session\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:34:\"App\\Models\\Coach\\AttendanceSession\";s:2:\"id\";i:1;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlsrv\";s:15:\"collectionClass\";N;}s:4:\"kind\";s:4:\"exit\";}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}"},"createdAt":1797609623,"delay":null}', 0, NULL, 1797609623, 1797609623)
SET IDENTITY_INSERT [dbo].[jobs] OFF
GO
SET IDENTITY_INSERT [dbo].[lineage_in_bodies] ON 

INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (1, N'1483930267', N'weight', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'78.4', CAST(N'2026-12-18T18:26:12.667' AS DateTime), CAST(N'2026-12-18T18:26:12.667' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (2, N'1483930267', N'BMI', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'28.5', CAST(N'2026-12-18T18:26:12.920' AS DateTime), CAST(N'2026-12-18T18:26:12.920' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (3, N'1483930267', N'PBF', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'20.8', CAST(N'2026-12-18T18:26:13.237' AS DateTime), CAST(N'2026-12-18T18:26:13.237' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (4, N'1483930267', N'SMM', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'35.1', CAST(N'2026-12-18T18:26:13.557' AS DateTime), CAST(N'2026-12-18T18:26:13.557' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (5, N'1483930267', N'kcal', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'1710', CAST(N'2026-12-18T18:26:13.783' AS DateTime), CAST(N'2026-12-18T18:26:13.783' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (6, N'1483930267', N'water', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'45.6', CAST(N'2026-12-18T18:26:14.020' AS DateTime), CAST(N'2026-12-18T18:26:14.020' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (7, N'1483930267', N'fat_mass', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'16.3', CAST(N'2026-12-18T18:26:14.277' AS DateTime), CAST(N'2026-12-18T18:26:14.277' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (8, N'1483930267', N'protein', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'12.3', CAST(N'2026-12-18T18:26:14.680' AS DateTime), CAST(N'2026-12-18T18:26:14.680' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (9, N'1483930267', N'left_arm_lean', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'3.8', CAST(N'2026-12-18T18:26:14.953' AS DateTime), CAST(N'2026-12-18T18:26:14.953' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (10, N'1483930267', N'right_arm_lean', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'3.71', CAST(N'2026-12-18T18:26:15.227' AS DateTime), CAST(N'2026-12-18T18:26:15.227' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (11, N'1483930267', N'right_leg_lean', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'8.61', CAST(N'2026-12-18T18:26:15.580' AS DateTime), CAST(N'2026-12-18T18:26:15.580' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (12, N'1483930267', N'left_leg_lean', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'8.71', CAST(N'2026-12-18T18:26:15.910' AS DateTime), CAST(N'2026-12-18T18:26:15.910' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (13, N'1483930267', N'left_arm_fat', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0.8', CAST(N'2026-12-18T18:26:16.150' AS DateTime), CAST(N'2026-12-18T18:26:16.150' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (14, N'1483930267', N'right_arm_fat', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0.8', CAST(N'2026-12-18T18:26:16.377' AS DateTime), CAST(N'2026-12-18T18:26:16.377' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (15, N'1483930267', N'right_leg_fat', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'2.2', CAST(N'2026-12-18T18:26:16.603' AS DateTime), CAST(N'2026-12-18T18:26:16.603' AS DateTime))
INSERT [dbo].[lineage_in_bodies] ([id], [code], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (16, N'1483930267', N'left_leg_fat', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'2.2', CAST(N'2026-12-18T18:26:16.937' AS DateTime), CAST(N'2026-12-18T18:26:16.937' AS DateTime))
SET IDENTITY_INSERT [dbo].[lineage_in_bodies] OFF
GO
SET IDENTITY_INSERT [dbo].[lineages] ON 

INSERT [dbo].[lineages] ([id], [code], [code_supplements], [code_systems], [code_snacks], [inputs], [IncomeStatement], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (4, N'451127215', N'47299193', NULL, NULL, NULL, NULL, N'Whey protein', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'1', NULL, NULL, NULL, CAST(N'2026-09-19T14:23:04.747' AS DateTime), CAST(N'2026-09-19T14:23:04.747' AS DateTime))
INSERT [dbo].[lineages] ([id], [code], [code_supplements], [code_systems], [code_snacks], [inputs], [IncomeStatement], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (5, N'204120964', NULL, NULL, NULL, NULL, N'163093282', N'Revenues', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'4', NULL, NULL, NULL, CAST(N'2026-09-19T15:23:08.827' AS DateTime), CAST(N'2026-09-19T17:47:25.967' AS DateTime))
INSERT [dbo].[lineages] ([id], [code], [code_supplements], [code_systems], [code_snacks], [inputs], [IncomeStatement], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (6, N'181207470', N'47299193', NULL, NULL, NULL, NULL, N'supplement', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'3', NULL, NULL, NULL, CAST(N'2026-09-19T15:23:08.837' AS DateTime), CAST(N'2026-09-19T17:47:25.977' AS DateTime))
INSERT [dbo].[lineages] ([id], [code], [code_supplements], [code_systems], [code_snacks], [inputs], [IncomeStatement], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (7, N'592181101', NULL, NULL, N'1458766887', NULL, NULL, N'waters', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'1', NULL, NULL, NULL, CAST(N'2026-09-19T17:31:39.400' AS DateTime), CAST(N'2026-09-19T17:31:39.400' AS DateTime))
INSERT [dbo].[lineages] ([id], [code], [code_supplements], [code_systems], [code_snacks], [inputs], [IncomeStatement], [name], [january], [february], [march], [april], [may], [june], [july], [august], [september], [october], [november], [december], [created_at], [updated_at]) VALUES (8, N'690255006', NULL, NULL, NULL, NULL, NULL, N'snacks', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'0', N'1', NULL, NULL, NULL, CAST(N'2026-09-19T17:31:39.497' AS DateTime), CAST(N'2026-09-19T17:31:39.497' AS DateTime))
SET IDENTITY_INSERT [dbo].[lineages] OFF
GO
SET IDENTITY_INSERT [dbo].[migrations] ON 

INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (1, N'0001_01_01_000000_create_users_table', 1)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (2, N'0001_01_01_000001_create_cache_table', 1)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (3, N'0001_01_01_000002_create_jobs_table', 1)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (28, N'2025_09_21_181003_create_files_exercises_table', 12)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (29, N'2025_09_03_170651_create_clients_table', 13)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (30, N'2025_09_16_164722_create_lineage_in_bodies_table', 13)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (31, N'2025_09_18_004207_create_img_in_bodies_table', 13)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (35, N'2025_09_20_210258_create_employees_table', 13)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (38, N'2025_09_22_113313_create_records_table', 14)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (40, N'2025_09_23_120407_create_supplements_table', 15)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (63, N'2025_09_23_120606_create_systems_table', 16)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (67, N'2025_09_23_190636_create_feature_systems_table', 16)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (76, N'2025_09_26_192755_create_histories_table', 18)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (88, N'2025_09_26_202623_create_income_statements_table', 21)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (96, N'2025_09_28_165247_create_snacks_table', 22)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (97, N'2025_09_28_165449_create_imports_table', 22)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (99, N'2025_09_23_120941_create_requests_payments_table', 23)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (100, N'2025_09_23_121143_create_payments_table', 23)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (101, N'2025_09_23_121306_create_payment_registries_table', 23)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (120, N'2025_10_01_160909_create_setting_employees_table', 27)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (121, N'2025_10_01_172253_create_setting_companies_table', 28)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (123, N'2025_10_02_114428_create_notifications_table', 29)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (124, N'2025_09_30_184611_create_setting_clients_table', 30)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (128, N'2025_10_01_174429_create_setting_employees_table', 32)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (132, N'2025_09_28_165627_create_lineages_table', 34)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (136, N'2025_09_18_004744_create_activities_table', 35)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (137, N'2025_09_18_005007_create_activity_elements_table', 35)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (138, N'2025_09_18_005020_create_activity_attachments_table', 35)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (148, N'2025_11_25_105008_create_cardios_table', 37)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (149, N'2025_10_20_162055_create_customer_requests_table', 38)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (150, N'2026_08_11_000000_create_orders_table', 39)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (151, N'2026_08_16_000000_add_year_inbody_to_clients_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (152, N'2026_08_28_000001_create_coach_profiles_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (153, N'2026_08_28_000002_create_coach_assignments_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (154, N'2026_08_28_000003_create_coach_notes_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (155, N'2026_08_28_000004_create_client_goals_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (156, N'2026_08_28_000005_create_client_qr_codes_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (157, N'2026_08_28_000006_create_qr_scan_logs_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (158, N'2026_08_28_000007_create_memberships_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (159, N'2026_08_28_000008_create_attendance_sessions_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (160, N'2026_08_28_000009_create_workout_plans_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (161, N'2026_08_28_000010_create_workout_plan_days_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (162, N'2026_08_28_000011_create_workout_plan_exercises_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (163, N'2026_08_28_000012_create_inbody_measurements_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (164, N'2026_08_29_000100_add_barcode_to_client_qr_codes', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (165, N'2026_09_01_000000_add_remember_token_to_clients_table', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (166, N'2026_09_02_120000_add_dashboard_performance_indexes', 40)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (167, N'2026_09_04_000001_create_diet_plans_table', 41)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (168, N'2026_09_04_000002_create_diet_plan_meals_table', 41)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (169, N'2026_09_04_000003_create_diet_plan_items_table', 41)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (170, N'2026_09_04_000004_add_read_state_to_notifications_table', 41)
INSERT [dbo].[migrations] ([id], [migration], [batch]) VALUES (171, N'2026_09_18_000001_add_media_to_workout_plan_exercises_table', 42)
SET IDENTITY_INSERT [dbo].[migrations] OFF
GO
SET IDENTITY_INSERT [dbo].[notifications] ON 

INSERT [dbo].[notifications] ([id], [code], [code_client], [code_employee], [code_supplements], [code_systems], [icon], [name], [type], [description], [amount], [residual], [created_at], [updated_at], [read_at], [action_url], [reference_type], [reference_id]) VALUES (10366, N'1395464050', NULL, N'1469301573', NULL, NULL, N'
        <svg width="60" height="40" viewBox="0 0 64 64" fill="none">
          <rect x="18" y="8" width="28" height="5" rx="4" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
          <rect x="8" y="18" width="48" height="40" rx="8" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
          <text x="32" y="43" text-anchor="middle" fill="var(--colorSVG1)" font-family="Arial, sans-serif" font-size="14" font-weight="bold">WHAY</text>
        </svg>
      ', N'You have a product alert', N'product', N'Hi, you have a product [creatine] that is close to being sold out. Consider restocking to increase revenue.', NULL, NULL, CAST(N'2026-12-23T09:45:44.427' AS DateTime), CAST(N'2026-12-23T09:45:44.427' AS DateTime), NULL, NULL, NULL, NULL)
INSERT [dbo].[notifications] ([id], [code], [code_client], [code_employee], [code_supplements], [code_systems], [icon], [name], [type], [description], [amount], [residual], [created_at], [updated_at], [read_at], [action_url], [reference_type], [reference_id]) VALUES (10367, N'765883763', NULL, N'1469301573', NULL, NULL, N'
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 48" width="64" height="48" fill="none" stroke="var(--colorSVG1)" stroke-width="2" stroke-linejoin="round" stroke-linecap="round">
          <rect x="4" y="6" width="56" height="36" rx="8" fill="none"/>
          <rect x="10" y="12" width="45" height="6" rx="3" fill="var(--colorSVG1)" stroke="none"/>
          <polygon points="12,24 53,24 49,32" fill="var(--colorSVG1)" stroke="var(--colorSVG1)"/>
        </svg>
      ', N'You have an income stock alert.', N'income', N'Hello, now the income share is increasing — current income 707. Congratulations, have a nice day.', NULL, NULL, CAST(N'2026-12-23T09:45:44.493' AS DateTime), CAST(N'2026-12-23T09:45:44.493' AS DateTime), NULL, NULL, NULL, NULL)
INSERT [dbo].[notifications] ([id], [code], [code_client], [code_employee], [code_supplements], [code_systems], [icon], [name], [type], [description], [amount], [residual], [created_at], [updated_at], [read_at], [action_url], [reference_type], [reference_id]) VALUES (10368, N'11590350', NULL, N'1469301573', NULL, NULL, N'
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 48" width="64" height="48" fill="none" stroke="var(--colorSVG1)" stroke-width="2" stroke-linejoin="round" stroke-linecap="round">
          <rect x="4" y="6" width="56" height="36" rx="8" fill="none"/>
          <rect x="10" y="12" width="45" height="6" rx="3" fill="var(--colorSVG1)" stroke="none"/>
          <polygon points="12,24 53,24 49,32" fill="var(--colorSVG1)" stroke="var(--colorSVG1)"/>
        </svg>
      ', N'You have an income stock alert.', N'income', N'Hello, expenses are increasing by -707. Take care, have a nice day.', NULL, NULL, CAST(N'2026-12-23T09:45:44.510' AS DateTime), CAST(N'2026-12-23T09:45:44.510' AS DateTime), NULL, NULL, NULL, NULL)
SET IDENTITY_INSERT [dbo].[notifications] OFF
GO
SET IDENTITY_INSERT [dbo].[payment_registries] ON 

INSERT [dbo].[payment_registries] ([id], [code], [order_name], [type], [amount], [paymonth], [code_payments], [code_employee], [created_at], [updated_at]) VALUES (88, N'129409668', N'Whey protein', N'supplement', N'150', N'september', N'316196452', N'1469301573', CAST(N'2026-09-19T15:23:08.800' AS DateTime), CAST(N'2026-09-19T15:23:08.800' AS DateTime))
INSERT [dbo].[payment_registries] ([id], [code], [order_name], [type], [amount], [paymonth], [code_payments], [code_employee], [created_at], [updated_at]) VALUES (89, N'180452825', N'Whey protein', N'supplement', N'242', N'september', N'316196452', N'1469301573', CAST(N'2026-09-19T17:31:39.457' AS DateTime), CAST(N'2026-09-19T17:31:39.457' AS DateTime))
INSERT [dbo].[payment_registries] ([id], [code], [order_name], [type], [amount], [paymonth], [code_payments], [code_employee], [created_at], [updated_at]) VALUES (90, N'591256435', N'waters', N'snacks', N'15', N'september', N'1391122347', N'1469301573', CAST(N'2026-09-19T17:31:39.490' AS DateTime), CAST(N'2026-09-19T17:31:39.490' AS DateTime))
INSERT [dbo].[payment_registries] ([id], [code], [order_name], [type], [amount], [paymonth], [code_payments], [code_employee], [created_at], [updated_at]) VALUES (91, N'1657980159', N'Whey protein', N'supplement', N'100', N'september', N'316196452', N'1469301573', CAST(N'2026-09-19T17:47:25.943' AS DateTime), CAST(N'2026-09-19T17:47:25.943' AS DateTime))
SET IDENTITY_INSERT [dbo].[payment_registries] OFF
GO
SET IDENTITY_INSERT [dbo].[payments] ON 

INSERT [dbo].[payments] ([id], [code], [code_client], [code_employee], [code_supplements], [code_systems], [code_snacks], [code_request_payment], [order_name], [type], [paymonth], [payday], [amount], [paid], [created_at], [updated_at]) VALUES (99, N'316196452', N'1483930267', N'1469301573', N'47299193', NULL, NULL, N'498301654', N'Whey protein', N'supplement', N'september', N'Saturday', 1500, 492, CAST(N'2026-09-19T14:23:04.793' AS DateTime), CAST(N'2026-09-19T17:47:25.950' AS DateTime))
INSERT [dbo].[payments] ([id], [code], [code_client], [code_employee], [code_supplements], [code_systems], [code_snacks], [code_request_payment], [order_name], [type], [paymonth], [payday], [amount], [paid], [created_at], [updated_at]) VALUES (100, N'1391122347', N'1483930267', N'1469301573', NULL, NULL, N'1458766887', N'978506207', N'waters', N'snacks', N'september', N'daily', 15, 15, CAST(N'2026-09-19T17:31:39.417' AS DateTime), CAST(N'2026-09-19T17:31:39.490' AS DateTime))
SET IDENTITY_INSERT [dbo].[payments] OFF
GO
SET IDENTITY_INSERT [dbo].[records] ON 

INSERT [dbo].[records] ([id], [code_client], [name_client], [state], [amount], [attachment], [code_employee], [name_employee], [phone_employee], [job_role_employee], [created_at], [updated_at]) VALUES (143, N'1483930267', N'kareem abogabal', N'entrance', N'entrance', NULL, N'1469301573', N'Kareem Abogabal', N'01092320210', N'admin', CAST(N'2026-09-19T14:23:50.447' AS DateTime), CAST(N'2026-09-19T14:23:50.447' AS DateTime))
INSERT [dbo].[records] ([id], [code_client], [name_client], [state], [amount], [attachment], [code_employee], [name_employee], [phone_employee], [job_role_employee], [created_at], [updated_at]) VALUES (145, N'1483930267', N'kareem abogabal', N'entrance', N'entrance', NULL, N'1469301573', N'Kareem Abogabal', N'01092320210', N'admin', CAST(N'2026-09-19T15:22:54.337' AS DateTime), CAST(N'2026-09-19T15:22:54.337' AS DateTime))
INSERT [dbo].[records] ([id], [code_client], [name_client], [state], [amount], [attachment], [code_employee], [name_employee], [phone_employee], [job_role_employee], [created_at], [updated_at]) VALUES (147, N'1483930267', N'kareem abogabal', N'entrance', N'entrance', NULL, N'1469301573', N'Kareem Abogabal', N'01092320210', N'admin', CAST(N'2026-09-19T17:31:21.613' AS DateTime), CAST(N'2026-09-19T17:31:21.613' AS DateTime))
INSERT [dbo].[records] ([id], [code_client], [name_client], [state], [amount], [attachment], [code_employee], [name_employee], [phone_employee], [job_role_employee], [created_at], [updated_at]) VALUES (148, N'1483930267', N'Kareem Abogabal', N'exit', N'500', N'1458766887', N'1469301573', N'Kareem Abogabal', N'01092320210', N'admin', CAST(N'2026-09-19T17:31:39.510' AS DateTime), CAST(N'2026-09-19T17:31:39.510' AS DateTime))
INSERT [dbo].[records] ([id], [code_client], [name_client], [state], [amount], [attachment], [code_employee], [name_employee], [phone_employee], [job_role_employee], [created_at], [updated_at]) VALUES (149, N'1483930267', N'kareem abogabal', N'entrance', N'entrance', NULL, N'1469301573', N'Kareem Abogabal', N'01092320210', N'admin', CAST(N'2026-09-19T17:47:12.083' AS DateTime), CAST(N'2026-09-19T17:47:12.083' AS DateTime))
INSERT [dbo].[records] ([id], [code_client], [name_client], [state], [amount], [attachment], [code_employee], [name_employee], [phone_employee], [job_role_employee], [created_at], [updated_at]) VALUES (150, N'1483930267', N'Kareem Abogabal', N'exit', N'200', N'316196452', N'1469301573', N'Kareem Abogabal', N'01092320210', N'admin', CAST(N'2026-09-19T17:47:25.980' AS DateTime), CAST(N'2026-09-19T17:47:25.980' AS DateTime))
INSERT [dbo].[records] ([id], [code_client], [name_client], [state], [amount], [attachment], [code_employee], [name_employee], [phone_employee], [job_role_employee], [created_at], [updated_at]) VALUES (151, N'1483930267', N'Kareem Abogabal', N'entrance', N'entrance', NULL, N'1469301573', N'Kareem Abogabal', N'01092320210', N'admin', CAST(N'2026-12-18T15:36:54.287' AS DateTime), CAST(N'2026-12-18T15:36:54.287' AS DateTime))
INSERT [dbo].[records] ([id], [code_client], [name_client], [state], [amount], [attachment], [code_employee], [name_employee], [phone_employee], [job_role_employee], [created_at], [updated_at]) VALUES (152, N'1483930267', N'Kareem Abogabal', N'exit', N'200', N'1152523311', N'1469301573', N'Kareem Abogabal', N'01092320210', N'admin', CAST(N'2026-12-18T16:00:23.633' AS DateTime), CAST(N'2026-12-18T16:00:23.633' AS DateTime))
SET IDENTITY_INSERT [dbo].[records] OFF
GO
SET IDENTITY_INSERT [dbo].[requests_payments] ON 

INSERT [dbo].[requests_payments] ([id], [code], [code_client], [fname], [lname], [order_name], [amount], [state], [payday], [code_employee], [code_supplements], [code_systems], [code_snacks], [created_at], [updated_at]) VALUES (97, N'498301654', N'1483930267', N'Kareem', N'Abogabal', N'Whey protein', N'1500', N'acceptance', N'Saturday', N'1469301573', N'47299193', NULL, NULL, CAST(N'2026-09-19T12:25:54.830' AS DateTime), CAST(N'2026-09-19T14:23:04.807' AS DateTime))
INSERT [dbo].[requests_payments] ([id], [code], [code_client], [fname], [lname], [order_name], [amount], [state], [payday], [code_employee], [code_supplements], [code_systems], [code_snacks], [created_at], [updated_at]) VALUES (98, N'978506207', N'1483930267', N'Kareem', N'Abogabal', N'snacks', N'15', N'acceptance', N'daily', N'1469301573', NULL, NULL, N'1458766887', CAST(N'2026-09-19T17:31:39.380' AS DateTime), CAST(N'2026-09-19T17:31:39.390' AS DateTime))
SET IDENTITY_INSERT [dbo].[requests_payments] OFF
GO
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'07Mg7yji9ESX219CKQzZdByGR8prE3lZKa5yjazr', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0ZmWUI0Z1IzSUpKajJvWUVHd3ZEM0lPRHp4V1Rac3RGVk40dGQ3MyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612896)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0c6fgOBvL0wtPb4pWtfqS7K6gQQg6bhbaPxDB8xB', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDc3RkpDMzBFY2NNejdYYkp3QWdNajlQTTkyTVBJcEUyczBvWDA4TSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613232)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0dLCTnmYFB3UlpPoATReoZLP7EzQd05NFzwj7bFr', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOG8xaGp5djVJdjNoZ3EyQmJYUjhaTjRLUjhJZmdQZ2x4SkNRQTNxaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611216)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0fALUdKQlUWxRaOYMODnMprj80F6i6DJ2ez7fLCA', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiaUE4Z1VUazhLRVd2Q0ZNNjZxc2EycXVURjV6OERoZXlwQlF6a3BxZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797614481)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0JnwBWdQzpFR0ArIqnLPQDg4g64MxYL8q0DCuREa', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWRxRDNKNTFYOTdqb2x4VmlrM2I4emRWYzhEZElSTFFXR3ZrNllBaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608711)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0kKCpYAm5oea8hzipeFrCuTBmkmJgygDojsPQneE', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3ZseTBKb2I3Wjc0cHlwaVRzUjdIQ3Z0bGRMc200UXNxT0Yyd1BmTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613293)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0P5okllF2UwaLvR5NolU3rDJjvmWAe9cERTDKIW0', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1JzVEhuNGQ0bDB5Y25kWkFsVHFJRjlrbnBWS3VnbVdvZUcyZE9BRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609139)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0qPgTuDFnBnGWfJMZzo3hYcfzQo7IkUlstKUyAXz', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajVjdmEyTGZsbUpaUUVLamdEc0ROZzIwZXh2MU9kZkpYQUNMZDFPcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611918)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0qznNpLS7pPjTT4c5qMaNR362RDA98hYkFaBsSJn', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHRJSDNYd2pmUkc0d2RsSnJWcFdJOFFZNmw0bUZTd2VqV1hHd3owMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614393)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0tBVIahMyvndn2OeQfdj0AWGbPhrOXbWfZiZwasg', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNklkZXQzOWxKWWJ5RnRlaFM0SlduMkVRQU4xeEJuRjBGTVlvY0VXaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614850)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'0tO3AcGMVagkYTqbhciFBrxAGYOx81B0mElZk9Zb', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHlwcGtMVVlBVHZRN3phRXhUNFdIb1AxUFZEbG93TFY5alBpQVQ0cSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614820)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'13rqmxVjWo6RUevTcui9K1znMcWIpugrXjTYBxqx', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmIyRjlxSlAzV0J5bFdFdFA2ZDg0N3o3RWFSb3VoVG92RG5XT2VRViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612132)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'1C9C13lL9GhcNE0wZ5tcS3rOjxdCNbAIquT3UzGO', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVRpZ0oyVlppRHdTRjg3TG5GNlRUc2xnS0NPM0xyVHA4dTZJNXpLQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610208)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'1IFI2TnAfgkaCGuLgR9SjENm5YjOXCOKKYnO8OAn', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS21HNVJPYWNXS3JFUU5FdGdLY3R6bEFVcEpvZTBSNnVJaHRaM3pXbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608742)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'1KGC6PUVwQctpCmXERQWcqcZEDbWMWmie7oP1B40', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzIydEp5dERZZDFxTVg4U29YWkdxSGltT0RsaXMxeVowMnRYWVNwbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611857)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'1xLZOJvITxiD6Odwh1m7IaMnBakYuGpgmjbZdNME', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGtFWTR1Wkd3ckFkZHZFcUg3b1ZsbjJRdjhuZW5HUjdIVVVmRkFsbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615705)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'1Zbpx2YlLVraKLsgzcls6eI3BPeVCYGlGQJadWAu', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDBTa1NqZ2J5RDczVDRWRG1DRGVvT1V6QkF1dXZSQUx0QlIyUjgzbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609352)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'20zOnvDP2hEXW0BhSrD3uLIMzwKL0iLj2lpXcnxI', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWlLUVQyRDRQcE5vemhXNXhoeHMwdzc3a1h0eDhPVU92MU5weE1lSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614149)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'23Dj8Dfcvdge3AMpi9VpIxQKcbhVNW5P0dr46wk4', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEtxSzVGT25qQW9HYUc3ZnRlTkhKc3pZUEpMeFoyRjkyTFJsTGxqTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612438)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2DH5GMRcWxf8U5IxAHHat6l2l3zio3ZczHYzlMM7', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzBWSU9JcUFsc1JjcmN3anFLVDM3ajFwc3FJZ3BVMWpTZ1UwQXkwSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609688)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2ECinRfCKXdifkrw8iKhMwST86fz0aCtyzRnjzVq', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2dLVXBmcnJpTUltOEJXZWJVR0ZzSWVJY0hXNHRwaXNxMzloNjRaMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614026)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2gUuNai3oHW9tqQ2O4Ouakh0cGzNi63e9d5Ut4Ag', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGhzZTFza1JKeGRGc3UwalE3MWFGT2lkdkpOUmVrY2ZsTjEybWdSNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615247)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2hODiVY2VBPdusUWSl8X4C6bbGMDkjgDFoFGglMh', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0E1amNpbHlGVXRXMnJCNjlsRXZKYnYxV3FQWVRVM0l6djRIb1NmUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612438)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2jvuR3NygVU7WD3YvEtz7DtJdz1zHUmjx0PJ1YQ6', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUJXdDJpa3d0MnRVb3l2d0xBR0NacDRrbGFyUWJuNmw0bXZwTDFDRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609535)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2L7MpCt4QRlnETXQpsgpEKBdV2LUbuT33CehRpA7', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmRpb3AxZ2JjUXAwMGFubTVUaFFncjZvZm9vWWdrdm1LbHlHZlREeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615705)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2m5pI84BTVqyMNaUCtFOETq2F8SErZfXw2gMqm6k', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDBLWnFaUHVKUGlhcHphV1k2cXFDUTJKSTBUZEdacFJDUlNGM2NLUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615400)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2PWYVBxLtrYiEeImBEbQFURw0JbxLcW0GcwQhU34', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXo1aTU5RDJyS0hCY2FRQTNQcnpPWEZCUG4zeEZGZFEwRzBXTERTZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613660)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2sFc1To6YO7ktdh9NAeiHavHRXpcIfGVesDODJ3F', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjFUMWN0ZmhickczaDJjTDM0RlExSHZTMjMxSTdXcnVZNU5LbWttWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611582)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'2zNvyLo2OoM05rDCOUC1rieOeFFwwzi9a9l8PH0R', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibU4zU3NGaXVQSGo5ejJ6SEcyNVFWNlpFcGptNmVXbEo2enBIZmJndSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613507)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'33haugtWa7VFVzUVEFiMOvkqXwMdTfNQ9AeniSa1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicU9qZnFiVXhBQzlmZ2Rha1hTN2NkNXh4ZkNxS3BkWGw2WE0zaVBkQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613110)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'38lE2jHylB6KEGTuDyZVQ2pBlzxmO4i7HUoZmEUV', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWNXeERLcHBXaEUzZWtZOHkxR3ZWYmVhbnMxMVNjN05VWHdUdU52biI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612651)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'3E6pO2nD6iuBbLDa44y8w0lf9NlIObCxjYrbt79P', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZFY5cnNuM1JRNnJNWEx5MVdzdFd2dWVsVlJhcXp1bE1FRnpiMzFhcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608772)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'3GHK5FDLcuo2b0G5JX1tIL5NKgw09EkjjKqIqHhD', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRU5SMkFadGVVWXhMbWRVd0NZZEc1TU1GWGc5d3RLUkxqUk95cEtaYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609780)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'3jol8HGWaDpYsxBBfxuShtCilwuvQr4YVhFHYsOn', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUZtcU80aVVWYTFJVHEzZVlOZ2V4NGFQbUtVd25IN2NmSEhndU42bSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615369)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'3Nj8eiBANlp7CPyf8X4lrwvGNMYg7h00Bwg34jK7', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlJlVUNuQU9QMGdTMnpmQXp4VHdyWEN6UVJhZ0Zwam9qUUpJM3lpbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615644)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'3RxVJRwbrbI9eV8LoxcmeIMOXkqEN9ACnkjN2o1j', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3dFaFp2OGpsT1RodFQ4WmRTWUxrNktjUDM0emNodVdjdlgxeFl6eSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612102)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'3td71E7rwfVcrm9f1Le8vd9EEVMpbDGVrGGI6qCG', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGVlUXZnQVY0NEdnSGphWUVkYkI2dWlYaG9DVHpDMEZ6TVZqTG1hQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612804)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'3tRf4POZBH7IfCb1oTOJMRee0zYvKhql0Gy1W2JJ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWtBWFRsR3N0UVZQRlBEZ0VFZnZmUzZIeWxBalI4a2pVVVNndE1ONCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615553)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'3TU22i7Tqj2n47EenHqVZrTuHpkMzeY4wSWcP44R', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0tHeDNXdTVYcGFhYjdHdnQ2YUNIbUh2eWVVUEJlWXBPMWthekZMTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611887)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'4jH3TQA0xJntJl9pZw5Na5LMWxACkGqypOSUJDeD', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1hWZ2NpNzhPQWJ5ZExqVEc2bTZsbzhYRzNOZ0ZHamNUQjI2NGdJRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611338)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'4obsa7xkfRHWYJSAaeNT1nUx02JXcSqeZ6WZheSx', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiODJCSUdUalo1OU5wbjZYUXI5MVJSMUl1TExLZER2Mkd2UFN0ZFVQbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613660)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'4pWvXL8toGgP0qhHUJKo9l7DmsmuazL7omFsfExZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2VzQ0FCSEpHVzQ2SXlBOXdZV09JRmN1aHE4RkZFVEtFWnV6ZlBvZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609352)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'4wyS7Imc1fYE2swDGtJsGSk18t9r5MUlzVvyD7GP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidklyMkYwOWdUcmNxYXJnakFaS1E3cmJtelhBUlFxQ1JjQkMwalRDayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610086)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'4yangKCzrTCPQ9k7VyRrFtEHbPrPWQnp3LS0LSZc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFMxMTNQWkliTjJ1eW81TFhoOHg2TTVQbm9jSERHTmFlTGZ5NFZrSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609017)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'51u92IHfUrcQauCgkrHHRJl4EXWLeuuDnCCOfzS6', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTdYZjZDaUVBWVRVeW9XYWhKOU56NGJMQTZ1cmFXSzV4YldZY2N5ciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609078)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5E0eI7LMsW2Xzq3COyEfpAiZ1cCWaY6XKPBnwe0U', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibk9XQjFqRjVhd2RNYlZmd25jU0wxUWo0QXFQcktzZ3ZIZmpZVnVZbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610605)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5E5SROZzrR1xM7l1plqDw9lxkZ2KCP5yVxfJ0CA4', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVF6Sm95cmNoZGxNbzlEYWFXRFhWT3M2dnU2SFZTNWptem1JQjZ1biI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609719)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5Ei3RN6aeJeEAkjkSe1hzSC7QO4qzJPoIX8qMfCC', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV01WMUxiczdwWkFPanFOa0RRM1lCbDhiSDJqYjZsalNGc2pzVmRtTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613018)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5HGlXbQvVYMlNAVl0xEaY3vYgdXAOiKQL6QJ2AuW', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV25yMlNZZXJNOWtnSnZrN203YkJaTE13bUZYUnJJV2VPdDF3dW5ENiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615644)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5iniQrrLGhwjNoa2HDxxIGdJE4FeA1PAPTRuctux', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2JzQm1UUkFLcWFUTWlSdzB0eElMbDFjc1JIbnVwMkJXU0dsUWhBViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610727)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5LyzJAqkk2lPon9oCcIMmpuIyMNNXTNNVA1xV1z4', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTzNhZEZWVU5LS2o5azhyQ2d4aE8zb1pRNDdka0FLUWJ2STc2N1N0biI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797608705)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5MpFULalOyZRks3W7a4WB2px33M83w5cnTaWtwHb', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUtmemc2Rm9oNzdjdTlTZXZLamt4eUp2SDdDRXJDaHZjTzlraURBViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608742)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5U4a1SLb3nX9xVz3GLEhnwf3xaalRS68kBTwjwfV', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZE9YWWN0STJ0UnFXeDhOVFFWNVpaMzJldjZhVnVpdnVGb0JYdWlSaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612071)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5VXArbTHyzQoYqln1BMz8tZ0L8IaRr0rYfX1lvQC', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGhRTTVFaGp4WVpWRWhTcDAwbndiaExXckMxNWxWS296aHd0SGdhTiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611704)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'5zf7JL6ooBY9VV7ltU0AI6f9OuCZOTc3Eu1FUBYT', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidTA3dDlsdXkwRGM5ODlhTGhwbVVGOWxYUVJHRFhzQ1B1S3cwb3ZxTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797609473)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'64hXlKf5RAho0pfRDXzFUW3d7U2g2rOlPNDD6ouA', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFB1STBCaGJOTzMzb0tKV3JyUEVpZ0kyeUFNYXZXQnpWRTFGR1hKciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610085)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'68UY5HfX7jPrCSe7rLAHxk5r9OouooFfqmWvEVud', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUW5YUm1FR09ZSWx2UXBRQVdVMVg0dU1mR3l5Ym9idXNFakRpQUxjaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613049)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'6DcJgXhJcQfj17jaY9fqTOaNp9W5LNf3qx5gWn3s', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHZzZEN3aFFNWjF2SThjS2lWWERJRTZ0Mk5XNjRNMFJWdWpIWjNCVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610757)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'6duOAPSNM6i9vBC15RLZJI5C8yLwkVuu9IPMC7Yt', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRTV5Z2lmUHJiM05MTjBYV2NJWlAzVWFxYzdmVFBNZFQzdVM5NTdtNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614759)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'6ehSi99Q9DRaTjD5mcnlMFkCciF6HfCgxE7gQG05', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEE0TGk0MFk5UXpRdXRnVDVjZlV1Y01CMEJCTGF0blR5Q1dEM1dYbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613171)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'6Iw7eZprleoU5kn55tUup1Vgpdocc4bMPsmKr7bs', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3lmamJsVUExNTJFZTBGZ0t5NGZIM0ZxWXZjQUFpYlJsOGNWUDQ4eiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610299)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'6mKoil0HdfuguCsud2Sx5KibiIi9UqSeIrzYIYnb', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMDZoTlM3VTF0bGVnT2VjTHBUMFdHd09lbjdzanZISHRFYTJnZGI0ZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608650)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'6n6dALkH3YafEscyq8IlDAwhr9He9MpxDQ7UpYIS', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTVXVFFDZk9SS0tUM0tsNHpVN2JqUWE3NUVLUUhXZ2RXcVUxZnM3ZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612713)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'6SsQri9RRwoaoMpeWgbMmq03Ggnes8dN3ni65MRC', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSkFBTTdaNDNoVVphWVJKWnVZTGtvTU82Y3hBdE05WHJhTDBaMnQ1VCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614148)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'6zZYAMBbuBhuf7krjdQsMpPMf8RfhkiiUT7ym8MO', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGhuYjhzdmxUeVpWbFNKWklPV1pKMzNjOGZuWmw4T2tXdkxmSmNlbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608681)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'72bD9k6ml63XKGXhYoXvsdLzhoX2FzD4lf3Ciod1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzR3NzFncU1RZHFNeWRGZ0l3Y2JHUnNJWUdsc3FCaWw3cDRLaWlMMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610971)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'7cfKq4GVCiLcaTNG9kzSsUjFwNIL0AJ0tHTiccLJ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVh6dTVzMkVxaUhvQ1p1anNEN1o3N2MwbnBqN3VZNVo3VGdPQmpyZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608864)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'7cQ4XnDYENnEBEKJSaLME9b4r4xYnJrSLxzgIvDj', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDROSGFiTm9PYkFGZjhjTnhaYm4xSkM5elJyOEFSdk9UZjl3bk5PUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611154)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'7lk0P5XNAx7bRqfiDv3Yezdtt5fyo8j5ESB1XDjO', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXR0akMwYUZ5NkpwTjYyek16RXN3UUg0RXpsNlpjZGNFc1VyblBqMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610574)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'7q8rj4ZrtpAB2L4e7P2M8Ksx1nNIEgfdQXFUY6cV', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic05oeXI3OHZtMU94WXlFSHdZV3ZGb1RoeWkzc3BEQUF4ZmNOV2tYaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611582)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'7rKtIe114eUQAXczSbZ5wN2TkRWcoaDxy4BAw4M8', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoic0N4b2hBTERibmhWV0hBcDk0ODZkMzRKVTM3WnJaTlVaakpIVjZzZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797611904)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'7XLRvt7opzpXegh3aw6IFzB9AlAVL4UM4XqZdt55', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVM3c3Zmc2xFV1B4RkhyUGRYRGp2SEV6SGhsUHRiRE16TU1uRkNLOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613752)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'81aDJHJpzOivwOADAzBL3CngIJu4uzGN7pw1nZEQ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibURQU3Rlek5iTld1NTl6QTlRd094MFlDVEV0SWx3dGZNcUVoZ1lleiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611093)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8aB2ixGkYaXJs81HpmfAPzJAYITZcV85imqXQsX0', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidExseTRmTjh4d254d1ZJMEVuZmRSbEZpMlNvdVZWSUhxcll3RFZwViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610299)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8ay9fbHtcENsD1RpVouzyc2ZRIubTPtty5NZiRgz', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzRCdFVMcDBQdjlNYmdPd1YyTGVOM1ZhdldzT1IyenBraEE2YWhUSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613415)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8cZf3lPl6eZpDIBoyl7Wzjvt07bbQPZbJkSJRLn6', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnZQQkZ0ZE44aG9zWVdsYUpJM3hBZUxxdlJYdXU5ajNmS3lqcXRqUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613385)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8FdUjjGN4ikJL6eajr3tTGP9zDS6L7q4kGbc9tyb', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmkzM3ExTTJqVVNlUXlQbzEyanNnNlBSVFd3Y3RkeTczNXRybk9BaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611552)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8GIPTqH4asvVyCGJ8qn1UHtjjNElBjmwlSoZnDda', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0d2YVNyYVo2M0pBR1c1YnpmQ29oVG16bHBreEZ4TVhmRjJYVms0MCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610330)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8GqnLH74nxyY57MyMg8VTHdnzdXYZyB0gtBdmZcz', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidElzOUVMMVZGRXAzbmhrS3p3bFh0dGI2UHkyV2ZtUlo4UmJNOFQ1MiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608559)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8IPP5MT77f0ZYntJ4G1NfR9Zq5be9u10qwF4WQx7', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajZKdHJBa2t2blRhRkxaUXJMemV2Uk1UUWllWXlEU2M2M3plQVNqbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613140)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8kMO5ou7UuvZMhf2evildRpEazXfyXXQcLHqwwFu', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlVCMGYyaXBZejhJYVFCamRuSWk3T2M0RzBMYjJBUFBBTTFxSlJUbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610391)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8NYEKiDVOGUUv7FI3EAAVUd2BNXqOz8oHdmVhiZD', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1VmajNudVJRcFZGbVFid3UxYWpkSmVCZ0Q2dWoyVFJqSnNZSjducSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609933)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8VLoV07hR125nTooKqZFMPxziyEVH5Evv66ChizH', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoid0hlRUZUZDhPZDNhSldEMHQ3VVBIN3NqZEZNcVR0bTBOQ0lMSnNWVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797609664)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'8Wb2ahTJjhlSUTwxmTG0QG02TZaQYRvMAAuH2PQt', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFlCZTdCdmlFQkVqaDBxSmU1WTRYQmxNajdXZHk1WWJ2TGlmTDVBaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612774)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9EIYk4qi01imhsni91bBd7yMMuh9DpTGF2RUWJsR', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWGFnZ29ObFB6MzVHUWR4N2loeXluU21EcXhGMTZBWERZQXQ1SnlDZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jdXN0b21lcnMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjU1OiJsb2dpbl9lbXBsb3llZV81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjI7fQ==', 1797613016)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9ETDc3x9BX4fmpkZKqPH82uXc3QDfUnud4Mji0nO', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2wwM0NYM2M2Z1RlTTZpV3QwUm1zdmh5YTZJc0tSd1NCYnA1YVQ3UyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608589)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9FQQSEMkGd7O6oMwIdgnXbEUcxyzhMUsouA97QcT', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDNLT1dHZ1pmQ0xRRlZ5TWo5c3BmWlZSeFVUcTM2SmthWUhjOHlNcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610880)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9hbpzDpYTP4WZNZ9ahrX9Lwd9oD6sCHlymmX7V2W', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHR4eW84V3E5QVlSSXpTNXdRY2tDU2ZHSUV3RDZkdWxjZGtsUEs1VSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608894)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9He3DCeuMBAGEMX8bHMmy52vAtftYOdmSisdFPTb', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoid3d6QVhFdHhDVGdUb1Y1TnU4V2w0bWx1MUVZeXY3Qzk2UzFXUGlYNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797611975)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9l3R6dtRrtInPONJKMU9gCaAqWDR2BO5fystMnnx', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3prQzRQdk96MUtoalVkRkd6dE9XYUlvNllTWVhCcUZqdkZNaHUyaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615278)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9p9kgGUjVenCsv0qRvWkZOr8NLC98U2tq20FDwY2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlo0OENwUkxyMUpmaVpHOG5NNThPdkdPWXpaNndVWURLbERadVNFTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610177)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9PjiEh2dzEypsjlCsW8l8f4AE9Zeve30kisD8AYu', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVA2VUJha2h5R1kyRElhY2dqbE95VWZLeHNkR1NxbmdrTHFSR2VHNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610269)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9sFoODpaO9fBDoORIudLB8qrO4MONHaBDHUfYpsE', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibW03VGtrM2dnNnF1R3NLT2VMV1ZsbWN3eVJZQWF0WmRtSUlIbGlXUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612407)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'9xmRECw4TDaPxq9mKN3biefTH7YJhpxbMXuzS54O', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGN4cVpIYWtoVDJpM3F0ZHU1b1o4SFpKMXJYUnRzT3h0MXc5aTJJVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610147)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'a0PKa0V7WQJ8sSs1JUl6pd5MzDZHSXqB1xbdssig', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0ZvQnNES1ZpWkwyVlRidjRNdXR6aEpFT2JkTlZ1TG1IV3ZWeFZNbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614118)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'AAizKPjMchMKAUK4xsO8qCCEOCb7BzDRDCKaisnI', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTdwSVlMbE9zT0NUYmxDMDhrWXFlSDgyMU5wb09nSXgwMEhvdExhVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612468)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ABNi9CDCJNOtb5rfjOiVvItxn155Zv7m5vC2Hj6O', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3Q1T3hVN2szdjVlRTdEWlhxWVZnbmt0WFdkTVVkNHRPRENhdTZtZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610666)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'AdvuVHvW75Z9qveI0lmcrnhDrpipjM486TbhSKra', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGFPQk9oQXFiSEIzaXBkVjdYem9temU1dTFNOGM3aUt3NUhzekJ4RCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613843)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'afDP4F4MlO15QeNqN3jUzd3rh7Y5dM52ugVWEajQ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejQ3ZFYwRUwwbUJqTWFwMGhjZHpKbWtjT0ozYWhIeTI2RlRpeVhLVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610330)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'aGu90MWbCo1EhEge6hnhoSgf9gqc7fphuphbmiNj', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUG9FZFVkSGV2SFVKdUxEblc4Zmd0UEowVDNQVDkxbmhXVHdYSkZPVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613507)
GO
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'akrJtQweMLbYciBaH7ZyEOPX3zYAyHoNpdNR9x7q', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmNGNnZYenc4aDlHVVdEMThOc3loUVkzRHVsSjBsa3Zsak1EalpGaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608986)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ALS68ppjYkwQ2MNUcnqi2vmvnaf9HoAv2VyKyfBy', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTBRekhwNDhoUXdJNVRETXZyNDVING1tTWlsRWZWNkJzT0prZU5SdCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613324)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'AoEbT5d9JfOomzGvvgDiSq3xKfVaO8GqMUe08OY0', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVN4U3daWWpRdHZLT25RZzQzNXNhc1Z5WG9iNXZHWjE4NlRPUTU0diI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612254)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ApiS5Pl21X9vdCGK2yuXvpgvt0pAXdZDg81p5RBZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEpPMlVEQ1NjOVJRYVhwT0ZxaHJIcXFWc2p6bG1XR05SZHFHZkNNayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609383)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'aSqA8y6wVNpuALnTixFA2JwKf3ojCrZMsXuNGhYq', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGVNeUF3TU5BQmdpMHUzZ2x1ZzkzSGliUEZ2R0pQOFZpcDdRQkNlaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612468)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'AsUvpoqj6HjVxDnE12eGWTuPIPuBAZkfvXsalUvn', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0tJWHNjWjBTYnplbTVYTnVrWGVOU3Q1eDQ2SUZIMURBSWhtaEJvaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613385)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'aSWS8U8URAKVIeigKuZUfNy8Pr58edXlaVP7pQV2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoickN5SnplWktZSXNWRktWVFRYZHI0ejlFUFpYY21OaWF2VnZiM1ptUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613568)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'AtwLtOfx59bwzxbx8rKEpr0fLh4irQmpunswUvxE', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVI1aTlSQW1pREJhNTRHQVEwRHBVS0dLakc4UnppOXVSTFdHb3NlYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612529)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'av1QSjQZ7trG9h9pZBZmGGwmZI3UBGoRMpNQjOyc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0hwV04yMTJVSkJ4bVIwS09YTDVPNThSSWxwMGVWVXZGQVROS2lQeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614057)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'AWsu56zmZAbqYCwGLR4TCrFYcO0WjR3uekRgYO12', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGtGeXVUdEprcjB5N2k0MjBEMlo3ZDRrSENWalpsQTB4VGZlelV5biI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609658)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'AyTuyaTBQMoXFWJfAGjxtDZhEzGL1v3araSq3GZQ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibERCQ1RYeHN0amVVVjFqaHk3V3IzSFdBR0NwdTU1eGJFOFoxNjRaaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613996)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'b49BUxLhVEJ6MTHP7RO5lPkfUjWBVQlgV9rYez4t', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoieXVkTVlmb0ZiSTdTT21IdUhwcHZ2RUhvZzJFWFZkYTJidU9NQk5vNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797615141)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'BdIKfDFnT8h45ZpbL2DiUKuzGaw9jfl46C1mQKP7', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUtNY1Jla3ZRYVh2TGZOS08wTUxWRm9pZWszZ3RqVGtVZVk1eTk5QiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610483)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'BDKq7yjpcIq5LAimBaSP9AcSMHbDqNcX55yxM0TL', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM255ZG95U3hkTjliYmFERjRKWUVGZDBjZWJXWGdlekkwbEZqNkxmMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608925)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'bEmG7tBjHj7JRB9yOqFkggnTFLep5MJhllBXCalw', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1paVXIwOE0yOFhlM0lsUFJSTTY5aUpBVFBEcUZLT0FZdFJlZDBOViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612377)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'BFlhp2fPEoEWpOFZIPbtlFGZDJe9dHVuLEZTePLU', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3l0eksxNTYwVkdNYzlPSVROUW9nSUlQenNaeU1CeGMySko5djBCZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609321)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'bGqG53rnLEz6VugAMdh9B9i1chUoMdzwm3eCouT3', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoicjZlUU9YSUpESHBjbHNtUU1LejAzR2RVTXY4TzVjQTh5UXBHVjlEdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797611210)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'bj6UAOJMGAXQQY2X49kO4Edu9CQdYpp831TARnwo', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTTEzNEpvRlFxYk5QT3dkYWVVUU4zT0FjTXlMUmVvTVBENzdPQWdDQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614118)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'BKVkfLm1D3vEMGvvwVi5GYb1usb78sYpKueQaRYa', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnNhdUtUa1ZtZVowdmxPVUdTZTZZRXppNVhEejNaVDRQem5neWFndyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610269)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'blKhHtBTVwSLm8Czefcz13OpgVOAfFTFD1ytZUNU', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1phOUx4SXVlbmloR1M4TkhoZ1pWRE5xdEt0T2VHTFgyTHlHdGowcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610849)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'BNUTpDAeRxFNyGNTuDdUL0N0tlMadKbfuTGxZq3r', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2kyYm5DVXpHRmp1NTByVGRUbmcwVWhqRzBsUkxyblFQcE55YWZUYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615735)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'brsHQH7zGii4MuyjHBAdEmyWK3mlIogtw67NSBoZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNExlTjlueGt0aEhBd2ZSNUdzNU02akZ4TGlUaUZPamJDbzRRWVY4MSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614209)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'BRvRq5MXvwEFUfIZBaYmvu3m8HQW6ZHYI6KSUee1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMk1IWk9CMVZoaDMwcDJvQlc5OWdseWFtSDRBWFpHbkVTVDl2YUc1byI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613537)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'bU7OVZgfXuIKXEl7JlRyxuQIdbQO7vUTv8xPYrgt', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDZ3dXZudGo1dG5hQXV0UUZxZ05GSHhxbnR3MzhZU1UyRGhUMThrVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609017)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'bUzoofqqhh6MbcoK23i0FbFvfVouUa4PImOTFtmp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNU1oWUt6OE1LMmdTNXV0RWxlcFp6anlDd0tzenRlYTd4a0dmWHdneSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613018)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'BuZVDinylS1tPWBGDM2GnVBsLJtAqT1Olr2I5l07', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTU5NVlRPWm1kd1k4QndqUWpUQjlQM0tkSmV4ZmFHeWVwaEVvbFpscyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611551)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'bV10HffzitmPsciGDXN1JWK3w5wr1R79M7n9PVPU', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXgwRWVkUXVwUThLTzJMcm8wenA2UHIySnNuUWdwZE0xNDR3YnA2YiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611185)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'bV6xdkRdcEXwnPF7kinkjFWhscjRmjEz5wswjX8U', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkFoYk9FRGZiOUZ3Nm9jWlRnT05CZnRTbVFqczlLQ0d1bW9VZEt5YSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615522)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'bVOYCCwPaRAIrQ6mJ3b71MMqOlbgGdvV0g60M6GX', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY1loS2l6UlZXYVdtbXY0bno2U3JDdEMxaXM2aUNhWmE3VTFGWlNDVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614942)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'BxQRZrMBAU1jfsL2dBxp4PXBdJvBXSa2qYUe9nxl', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMnl0OGg3WGNoUFdwMjNjTmZ4ZVRyQkFrc1lQTnIxY09iV0M3QmFyZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612499)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'C189BTTtvQLf9EHVF3SiYJ1aHStmRpyvLq4MIsbM', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0pVSnVMTXExdDdSeFV0MHRONjR3QkRvNkptYUJVYTVlc0RvR0g5dCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611246)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'cawFBq8SYHJ6DEtv670FHt1VHqWMaxjaKwydWjYv', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEo5WFdYNmZwa2szbHJxeGxQNUFCR1gybzJQanhPY3ZQNXBWdzB5dCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610635)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'CCBeH2P7sRTdQsn7VaWwBIJ52Ann1iHu11TriArp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmZRQmpERWhUaXFSejAzYWw2ZWx2U0c5UnR5UWtPWEZnRWx0ZFpTdCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609932)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'CCF8zmxzkGX1oguWr39LXLURNFdWm6cQlJplTslj', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRzlJM3k2RFVRYzdoYTNRc0RMYmZ4WERaV1JEbUw5UnMybFl0U2FLTiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614210)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'CEICh30AeOiDzqq61WhRwaCoEZB76SYXpEbbaScI', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVZOcWJDdFplRGprSW5GNGF4czhlZlpSTjVHYXpoUmlCUmRpMUE4SiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612040)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ck5CtiLJauro474GRa5NMvMh2kHKv7dfoIL5ezH5', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVVtclBMRThpODdHUmdvN3k3N3d0b2hjU1Q2WXlkQzhJWXlOWkpzSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611674)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'cK5Jh1hvyEM1P5Oa3Hx9v61xoZpjWLx9ulCms0ur', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEVMd0xERVAwb1B4b1hzcDZ3OHk1TVRjbXk2M3AzS0hsVGhNZDVKRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610666)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Ck9WIfVJKkgX8u42bOTl1XxSra8gpzCaPkXNdAki', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTYzU0ZwTjkxQnVKQWZ2U0ZrWWRBeE9SUVlZWGl4aVZiNjl6bHRnNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614759)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'cKenKlEAbkL639A43DQHWAtE7PX79fy3P0sIumsF', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVhkdGpidUNDYm9UclVTYmxxazdXMDFHZUhva21hSkkyTUF4dUlMTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610727)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'CNle2w9vF982jp9jTYkMqZpclFZ2qPwPTQBHw6Jy', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVF2NWRqWnZFUGxlMTBpNFlDRzcyN1lFRll2R1Y5dEYwSEx3V3JWUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614270)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'CP9WYo6lS2k2bMMOSWEOvhFQjWSv8Jzv6NQ5MFDL', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1kyZVFnWU9LYVowR1hpUmI3VzRLUmVRQWRha2RsY0E3dW9udFdsSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613690)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'cPbaQTRoJ7ni4R6f91ghaLCB0wIqvmNDIgBWWFHu', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDQ4ZmtwSDlsMExMakFIM2Z3S2R2dDBvNUM4NnlRQVdDdXhOS0tmRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615369)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'CsxTZDkbOE0DiymgtqXuGyPPzcU87LM25eGkvejz', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUxEdFpTdU5UU2E4VThadEpBUUFvR29ERE5wcGJPSmpja1BvWk9mSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609047)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'cVrydxL26iCUTGRjXvX4kDonjqrpVqQpv7O8XKNU', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0NYMm40T2xPeUlHaXhtV3VkY0pObG9PVll5QVRVZ0FadlVaTDNIaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615430)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'CyuXgnHR5urGY0sMQtJElD8gHXuLPj2tipARpl06', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGhMMENqbGJzQ0ZldllRbEhvMk9QWFBja0R2RFVGMmhOZ3Zxdzg4NSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615675)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'D0EkcgmnFJCz0HYg6TDXmHOV4tERAValYFqxocLZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGlSc0JPcWdtNFZQSUNMNURDazFlNGhYNlJHOE9hdmhjOVJOYlo4MCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609291)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'D3gVthtLhQpGMxyAQTfQDfGEbrkCLKlrUEfV5qI1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlZMczFlUkJYSzN3dkFEV1dQRFRSTnhqc2d0aWEyeWJXc2dqcnh1ciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609627)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'D4spcEvHo38fPa5q7A7Cxsm4Z9TC4KGJBvAoVLTN', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3pyb1FMRHVacWQyWWJvUU90eFQ1SXNEeUNXT3p2RlpBcWlHTFZ4diI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612346)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'D6HRUfApTaQfQSxNLdoqAQbfd5nWVpZ6Oez6Yyv2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNE00a3c0N3VobTZyMGJaUWJNUmRIbVVwc2NtOGVrbm9uYUhtYXhueiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610696)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'd7egT4YBOjiNFDSnLAdjURHXEKkDjoQOxNmg9y4R', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWxWa3F1RXZmVk9rTHRzTHNVREZ5RnVPUlJsUkRFNm9jSktITG5tRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610574)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'dBgiPZ2TsoDcXW343zc8nIcQkHK4dJbXxuSkiBPc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0ZKNEp0bnZncXU2OTBGelpNSEZJbmFqcmhNT0xUQ0w0UU9PUTNkeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611124)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'DgekOnzUcZYrvi4OqRk64oCqqB3oPThpUvDGm4bL', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUhwUWxaQWpiTnkzWEhMSkJuY2FMNHdackFVRXI0S1Z1dXN1NmhYeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613874)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'DgyUS2zHWhSYtIfK0r2QpGZf2XGc3o6etrDd99zr', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUpld0lQNVpKQTJWUWxzOFhLdjZrSnZiOEtHN0lPRlRJWkFucEd2ViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609200)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Dh8x5Qa71QrHndoOJX7Z21evM80qhPna0izFH91c', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzZLZ2xFQVJ6aXBjYnZNbGQ0WFdEZWg1TkxMT000elBJRmdiWWFOaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613874)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'DJdMv9QW5oymvInUg55tPkCox8ysMlbtjEycffYu', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnU1dnZDRFJ1Q0I4S1RSS1JqRjNSMXI3TlZldGNNZk1CZ1hrYjFhRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611063)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'djIwZY7pazyP4PfEAr21dz8PYSFj8GxwUDxmtNqu', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVhZM2tYMWIzSTh5bUhORk1aMTFZQWxnZTFnQ2dYWFB2c1lxSkJLeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613476)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'dkqvLQ8NuD6ySBFrCtuuhIYfeO3gO32Go5uR8lWY', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGRRV05wRHVlSlVQU0VXWENLVlozYXgwamFOQ245YThncmJvd3Z2MCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614423)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Dm241T4j4HbcFRfKMAY9LmyYFYx6zSMKYWJnaUgt', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHFGRjhIUXBjZk1mWHVRSkdnVkRSdk5JdHRNUHd2aVgwY2VNeU0wdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608986)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'DOqY8HOwDU4N1ddwiW2vXjYedIj7bzlBWZfgCLEP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2dha005NGVXSjcyWXdOaE9kQjU5QnVDVFR5Qno3Qk5IU25RbFRzeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610360)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'DsQXngTSbnbkojWgZxKznGQ3acAKl1wBUypmBA7A', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0FDQjhXa3pRTXpSVzlJZHVtM21TUDJCWlNvSVJ1WXdFWm9OS2E1SCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612774)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'DStqrxVHEidVCbpNPC93ggDXSPvfXt0zmoNavQYw', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDZjNkZGZkJ4dzVIOUFhYzlTQ0p1S3lpYjVBYWF0Z1NaYzJyZjdaUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612315)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'dVgX2G2SDzPfx2rn5FkAEGLMRpx6nzVRpLOO4cqN', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOW5BaWRIYmI4aktyakZieHJqUm1zSjYzdVF5Y3Y1QnJIc0x0RHBKVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609780)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'dw77urV3o4mqkidTnpz3HMxuJWQ09rYQBZO0Dohq', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDg1cWlXaTFKZXl2MlFOdEhONWFxV0hCeVJ3R1RoamNBQTdsNWRVbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611399)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'DzLD0T1XRjrixELIaz2j6GNqZGvjUoxvbjl7tEJc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFh1Z3BsOEYzR3Z5WnlYekh2ajlxUDRXSVZMc0RaRkNzQ0Iwb1NDTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612224)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'dzxBig4PUYuuBMpgTQsZ8tbii3PJRK78svpuvLzL', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', N'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiN3FuQkQ3M1dPYVJNeXBDMWpoZEhjSUpBOEVDWkxxNGFUVGpwbmhMNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MzoibG9naW5fY2xpZW50XzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6OTtzOjY6ImNsaWVudCI7TzoyMzoiQXBwXE1vZGVsc1xGcm9udFxDbGllbnQiOjM1OntzOjEzOiIAKgBjb25uZWN0aW9uIjtzOjY6InNxbHNydiI7czo4OiIAKgB0YWJsZSI7czo3OiJjbGllbnRzIjtzOjEzOiIAKgBwcmltYXJ5S2V5IjtzOjI6ImlkIjtzOjEwOiIAKgBrZXlUeXBlIjtzOjM6ImludCI7czoxMjoiaW5jcmVtZW50aW5nIjtiOjE7czo3OiIAKgB3aXRoIjthOjA6e31zOjEyOiIAKgB3aXRoQ291bnQiO2E6MDp7fXM6MTk6InByZXZlbnRzTGF6eUxvYWRpbmciO2I6MDtzOjEwOiIAKgBwZXJQYWdlIjtpOjE1O3M6NjoiZXhpc3RzIjtiOjE7czoxODoid2FzUmVjZW50bHlDcmVhdGVkIjtiOjA7czoyODoiACoAZXNjYXBlV2hlbkNhc3RpbmdUb1N0cmluZyI7YjowO3M6MTM6IgAqAGF0dHJpYnV0ZXMiO2E6MTU6e3M6MjoiaWQiO3M6MToiOSI7czo0OiJjb2RlIjtzOjEwOiIxNDgzOTMwMjY3IjtzOjU6ImZuYW1lIjtzOjY6IkthcmVlbSI7czo1OiJsbmFtZSI7czo4OiJBYm9nYWJhbCI7czo1OiJlbWFpbCI7czoyNjoia2FyZWVtYWJvZ2FiYWw0MUBnbWFpbC5jb20iO3M6NToicGhvbmUiO3M6MTE6IjAxMDkyMzIwMjEwIjtzOjU6InN0YXRlIjtzOjY6ImNsaWVudCI7czo4OiJjYXRlZ29yeSI7czozOiJwcm8iO3M6MTM6ImRvY3VtZW50YXRpb24iO3M6NDoidHJ1ZSI7czozOiJpbWciO3M6MTQ6IjE3NTk4Nzc5ODQuanBnIjtzOjg6InBhc3N3b3JkIjtzOjYwOiIkMnkkMTIkTjlKUkRLSlAvbEcvcXA2eE5DS2lXT3Fad0hYaUZqWlp5S2wyaGFwZmxHSkdhdC5TWHVMbXkiO3M6MTA6ImNyZWF0ZWRfYXQiO3M6MjM6IjIwMjUtMTAtMDcgMjI6MjQ6MTAuNzczIjtzOjEwOiJ1cGRhdGVkX2F0IjtzOjIzOiIyMDI2LTEyLTE4IDE2OjA0OjQwLjAxMCI7czoxMToieWVhcl9pbmJvZHkiO3M6NDoiMjAyNiI7czoxNDoicmVtZW1iZXJfdG9rZW4iO3M6NjA6InJyS2N6S2tMU0ZVWGFyVnJEZWhDcURQa1I4NVFFOFhSYW5PTTNySVZEb1RsWnUzaWtLemNkNnRMNGdLSiI7fXM6MTE6IgAqAG9yaWdpbmFsIjthOjE1OntzOjI6ImlkIjtzOjE6IjkiO3M6NDoiY29kZSI7czoxMDoiMTQ4MzkzMDI2NyI7czo1OiJmbmFtZSI7czo2OiJLYXJlZW0iO3M6NToibG5hbWUiO3M6ODoiQWJvZ2FiYWwiO3M6NToiZW1haWwiO3M6MjY6ImthcmVlbWFib2dhYmFsNDFAZ21haWwuY29tIjtzOjU6InBob25lIjtzOjExOiIwMTA5MjMyMDIxMCI7czo1OiJzdGF0ZSI7czo2OiJjbGllbnQiO3M6ODoiY2F0ZWdvcnkiO3M6MzoicHJvIjtzOjEzOiJkb2N1bWVudGF0aW9uIjtzOjQ6InRydWUiO3M6MzoiaW1nIjtzOjE0OiIxNzU5ODc3OTg0LmpwZyI7czo4OiJwYXNzd29yZCI7czo2MDoiJDJ5JDEyJE45SlJES0pQL2xHL3FwNnhOQ0tpV09xWndIWGlGalpaeUtsMmhhcGZsR0pHYXQuU1h1TG15IjtzOjEwOiJjcmVhdGVkX2F0IjtzOjIzOiIyMDI1LTEwLTA3IDIyOjI0OjEwLjc3MyI7czoxMDoidXBkYXRlZF9hdCI7czoyMzoiMjAyNi0xMi0xOCAxNjowNDo0MC4wMTAiO3M6MTE6InllYXJfaW5ib2R5IjtzOjQ6IjIwMjYiO3M6MTQ6InJlbWVtYmVyX3Rva2VuIjtzOjYwOiJycktjektrTFNGVVhhclZyRGVoQ3FEUGtSODVRRThYUmFuT00zcklWRG9UbFp1M2lrS3pjZDZ0TDRnS0oiO31zOjEwOiIAKgBjaGFuZ2VzIjthOjA6e31zOjExOiIAKgBwcmV2aW91cyI7YTowOnt9czo4OiIAKgBjYXN0cyI7YTowOnt9czoxNzoiACoAY2xhc3NDYXN0Q2FjaGUiO2E6MDp7fXM6MjE6IgAqAGF0dHJpYnV0ZUNhc3RDYWNoZSI7YTowOnt9czoxMzoiACoAZGF0ZUZvcm1hdCI7TjtzOjEwOiIAKgBhcHBlbmRzIjthOjA6e31zOjE5OiIAKgBkaXNwYXRjaGVzRXZlbnRzIjthOjA6e31zOjE0OiIAKgBvYnNlcnZhYmxlcyI7YTowOnt9czoxMjoiACoAcmVsYXRpb25zIjthOjA6e31zOjEwOiIAKgB0b3VjaGVzIjthOjA6e31zOjI3OiIAKgByZWxhdGlvbkF1dG9sb2FkQ2FsbGJhY2siO047czoyNjoiACoAcmVsYXRpb25BdXRvbG9hZENvbnRleHQiO047czoxMDoidGltZXN0YW1wcyI7YjoxO3M6MTM6InVzZXNVbmlxdWVJZHMiO2I6MDtzOjk6IgAqAGhpZGRlbiI7YToyOntpOjA7czo4OiJwYXNzd29yZCI7aToxO3M6MTQ6InJlbWVtYmVyX3Rva2VuIjt9czoxMDoiACoAdmlzaWJsZSI7YTowOnt9czoxMToiACoAZmlsbGFibGUiO2E6MTA6e2k6MDtzOjQ6ImNvZGUiO2k6MTtzOjU6ImZuYW1lIjtpOjI7czo1OiJsbmFtZSI7aTozO3M6NToiZW1haWwiO2k6NDtzOjU6InBob25lIjtpOjU7czo1OiJzdGF0ZSI7aTo2O3M6ODoiY2F0ZWdvcnkiO2k6NztzOjEzOiJkb2N1bWVudGF0aW9uIjtpOjg7czozOiJpbWciO2k6OTtzOjExOiJ5ZWFyX2luYm9keSI7fXM6MTA6IgAqAGd1YXJkZWQiO2E6MTp7aTowO3M6MToiKiI7fXM6MTk6IgAqAGF1dGhQYXNzd29yZE5hbWUiO3M6ODoicGFzc3dvcmQiO3M6MjA6IgAqAHJlbWVtYmVyVG9rZW5OYW1lIjtzOjE0OiJyZW1lbWJlcl90b2tlbiI7fXM6NTU6ImxvZ2luX2VtcGxveWVlXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mjt9', 1797614827)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'e0zJiwxiuydxMLue0pNEKPMEY4Bg3dBUCT0RaMHx', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHFzOFRsbVpMbVpJR2Q4SFNXY29LNG5YYkhzQVBqaksxU1c0bjBkZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609688)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'E4E0CRgYOJ1RkVh5uUrbuj3jApkFHXd1lm2MP8Le', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibHBqWTFoSkZpTGc3ODBlTHNVbGpVMVNpMXB6aXlXaHl6OTVLcUhHWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797613498)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'e9nsgL1u9EkdSbSXB3gDdVruqVCfMvqTNhwdpzSH', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXRnUlQxRjFuVTNHUHRrTTB5aWtyb0pGTmdvS1NTa1JGeXRBTGNteCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608833)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'eAMNIMhofeZwlZmEZtsLcmiskxJQA2lHeogWvwBm', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlhIVXI4R21wMEY2SkFxSEQxQ0tHTnN1QjhWdGxqSjgwaExYT1UzaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609963)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'eC3DqdGIHuj0YSqkXEYwNljpnUlZU2gbu3CfHTe5', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzhieHJ5ZlF6dWJHVDBOSzJuekxDOGZ5ejR4T3VWVW1NS2wzQUtwNCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610757)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'eCNNf7lx9k0mDFX9hWuT8xD0PeP5rHvDd8y8eyZp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnM2WUtEbnZiU0pCQjh4d016MzREUmoyNjgxUnJEaXlRUlljSHNVQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608772)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ecWlQJMb9Mu6K0rTlicV7ldf6XSAZ5LDbylNspH2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNU1lNEpRVGpSOTB5QUtDUDJCTFphYmhFeWc3TW5pdWdaUFFEdW5SSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613446)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ecWNlGBZBOAjVv9AoBPl6OH1WhXOyUG5GRmC4L7y', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDlFV0FydE1POTZZeTNkMzVEaDhwNVdLd3FsUzFTa3R5ZGZwWnNESyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612621)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Ef5gSutQWYOkHdbUyrcDGKFFjrtB6wRO1jrsxhnj', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXM2bkdyWmlBTmVrbE5nWWo0WVd6elMzeUpEVUk5VW1FUkRKdDVWUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609566)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'EGgMrWXNHXfHhZRr9p3jRCYdx05tyKaRJ7hU8t7I', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWNpdW02RzF6ZHdlYnJrV2pPdnV0YW5JbkYzNThhZE43anozZ1htZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614362)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'EJXimJ7TOphxlaetDbiDcNS7lqJ5L3rV8ETFlj1V', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoianMwc0FuM3VrbmtXTXg2VWU1U1QyMTRpVzUwcXhUU21HM2UzQWZJSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612957)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'eoMOCvbPQ8qUsgt32dSDEPt85V9EUvnOGdHBuc91', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiREVJZ29mcjRyVXlnZ0ljMEcwNFVSa1I2Q3ZnWHFsemw4WXR1NXN3biI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609749)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'eoMPa3ZG1w00swNKykUOBSnrZB0MlONd5YlyCyhG', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWhNVWQybWhDNmw1aE5BbVlwMGR4VXZVa01jTGZETDMwaXZDa1JKVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612743)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'eSNfTe0szGke0VmRzeC02mMoESku0ZUn6rYTmU7j', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUZzNFFtYTZFdTE5ZHpiNkR1QnUyWXNaQWVFUU8xSGZRQ1hyYXFjRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614881)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'EUkHuycOvF0dSyuirj0IZi7xLvsL2u5NoF14LMCo', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGpKaVdBV3dRSmJySk5wamNvOGdKQ2oyeFpyV0plU211UnV3WFhTVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613691)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'EzhbDvrjGSirmStfHuMMy5r0kjuwOSQB9FT0KGjT', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSk9iSkJDRFVqOElnWXRyTnhyTVlNYzNZS21MZXY3SXJUc094eTFvRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615217)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'f30dSqVRPiePb4qR1Jxhw11O8ij5iQhtvGiCFJxx', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoickQ0eUlQR1c5UldmR1pZTWJla1JicUN6aFN4SEk1YlMyM2hOZ3libyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615614)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'F5YdWiZXmvy4EhEWyVLFjBCGstNIyLAeNmkhgZhO', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2hRU0JUbk0zV1VSOEtMdVZRek5pc3VCSnBuM3pMNjFCQUpERFZTUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609749)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'F8Lra3oV1wjvxQw9RIhJ57DhwZ3XkFAXR69CbVLZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTTZnWGk1ODJwZEYzRmMzRWxmY1Q3WVd3dTA3Y0IzcVlDSGpoV01vMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610360)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'f8wi6AsBnepQlCYiNOfReB5JFyLGbb0HkH65a9pw', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3JUZmRoSmZ2ZU1nMXRWaVpOeEwzWmJ6NXBrdGJObFdSQ2o2N25qTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610849)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'fa9MQ6aX2niUyiIdhwV896yPiYlXA4YBQ6MuGkg9', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVhIM0NhdFUzYkY4bFhhMUtTSXpQckJpVDdpMjlvNEprWDFBOXRrZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614576)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'fEkFuwwG2UjlbYVDrAiYhPpbFQ7kujwGzhAIkcW6', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaDR6YXpXVU9rZ0JORzNMbzZ2ZjMyOWZQaVpVaWV2dlVkZk5xWDVQWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609841)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'FGqy4idxhNxSuuvoQ7uxr3rOJ430Uu2TxnKYvlfW', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic253NUpiTEZCWDJuUElwQkR0ODhsQmx3N1RaQWFpTWszeGFpR2duZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613537)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'FIRED7lS3aOPcAvnZOmNw7zQPO0zTKQi0MiZu5Hc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQTlNWTdpT1VSMjdhbEo5UkhWQTVJMUZCSGhQWVp2b3FTTmpEUjFLUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613232)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'fKW8PgQh8jxIFslj0I2mxN4eYCd1axSxAxqSpKTo', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVpqRzFOODZESXlKRnp4YXQxR0pVbTZ3RHFsaDJvS0JEc1FTSW43ZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614820)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'fLlN5kwUbFA4BTnwX3R0kOsGUuKEW2wBUfmSqmrX', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoieGFqUU5HQmJPQjg4YlFIVGU2ZEJjZERrcUdlOVlVbGd1bFc5c2lUWSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613935)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'FluRoiHmZGd1IPzWCwqfLxeqA4N5lDZwWD2pHzOe', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTTZBdWVJZFQ3ZTFRQ1lxajdNZDZFemxNMUdrYXlRdlFaUmVSYlVCWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612224)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'fLv4lsAWPXnhzbPhSGl0fm0LlYV6NHs1j0fDuBHp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjVSaWVkeFpsTDBvaDJ3TE9GdjEyNjR5RFRUR2F0RnVtN3JiNzRpOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609078)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'fnB0UcpaTEnloF1dyVb0zhQeeXbfE5vYDRiNTVZE', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWNZTU5nOVhSMWhpQlJUWkZwdWVPWEY0bFAzazVHMnhqZDhMMW1aNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614667)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'FohdhibI0xFxTDhJl10RwGmwTWRqhOYUfWragf6l', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmFIR01PVHdCS25ob3poekJiYnRlbzZXZFg5Y0I1cG1Cck4yTm9iRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611002)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'FpJJxJGNcFPrcjidOrIWrYj8gagTNVokReJ91ow2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVFoUXlEMVpYYWlhaWtNT3JIV2k0aTZ2QzFqQjg2T3lJdWVnNUhDYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608498)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Fw7hQ9HttfdOvXoU0oS3qkzmdrWsx4JR2ncRcQSv', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUZ1Mjd6RGZSRDM4UWZ2dVBOdDA5QlZ3QXFpeGdhRGlIbXZTR0dERSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613904)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'FxQdcpFia6jjFg2Vns1VNhUn4h0YpvSiO6qw3A2r', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkZpalRRMm9Db3VXTEFKTUo4MWxtUEhRWnFkZkpHdmNhZXhNSVUyNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612621)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'fYZFxnFUX87XRHay1RB9olmVXX9s4NjaCzV1KI9X', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGd3S1UzRlRvSUY1RFNEVzE0djh1QmpLQk85SWloUUdhNm1FRHY1SCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613629)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'FzEethwEJwHgfkAsXXorvBccpcYZQSAIwRWGUq3p', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOTJJUFROUFFMQ0Jid1BSRmFRVVhxTXF6cENRWjZRUU9QZm5kUEo5ayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615095)
GO
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'FzwvhbaAUMbZ6A2WPWyKg502VBdDqzjL4e4djj0c', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFM5c2VrbkdkZmV4RUY5VHQ0YnZEWExmVEVzcEJ3VDVmaUtXWmJhZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613813)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'G8fRETah1CZNudFsDRyRfnWLNN52yQn2ysVU3WxP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXEzaEhISkhuRlZZcXQ2eUh5QWVuUkEwcUZlcG1XRnZXUUJNZW82OCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614606)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'g9H1DU0QPhhKdxbAWKqOmKA7CFH0QgAqIBJa8eBv', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlU3WWtIMEZ3bWlnN0FPZzN1WVhvTVVkNWx0dE9xYldqZmFWR1c1QSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611430)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'GaZWpZoT3BehFa2TcEhejPsa71eFj7PfbPP17ZNB', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2ZlUWlLSEhnNGQyM3BpN0p0aGdSa3lNMjdIUGhHc2VqY1hod3loSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612865)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'GdPjYK9qN9EJo07sP636mDNEq39qGrZjt0JheATk', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFlRMWQ0R1BTYkVseHFRNDhaUnNndzljMHFpVmF0RDdiNTBDUWJWUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613201)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ggo3UrebSUEFtHAeldxz3S6m6CKwrD84CwTlmdJM', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHdvT1lUZHVCYjFoazR2TkdIMjVSVHNSVWxQeW4zWXdoVnNzNWJwUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609994)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ggyQid5BwAMwZtXVYEB0p7QiFiMH78qtdiz7brJL', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUNRc3BkUzduRks1RzBNUXFZZXU4M0xJQjgyS3RmTXN1dXhBbzl5diI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614729)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'GhIJkw45hNC6XfPu2dtA1giVBPP7aFw8T0B828Yd', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYTRBUzhhUVVGMVNFNVhZTk1nbGU4OXUwSmh0SWZMZTF6Skl6c3dUUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608864)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'GJ3RRAEZcFotRBdc3hDOHhcJ5Aak0GYv21GbFxQ2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjUwbjBYd090NWJLMHQydXJ4VEg0ZzVCQmlTSzFLNEVnVXR2ZXlEYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612132)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'gJG3jIdTM3o7Wg1wGsIRsYb5mvvd3cX6QFUPyjKp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUng4QWxnMnZPdFBsN0ZFc09uOENOVGRYdjExWFRmVW1qb01kbDlZeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608681)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'gjlNrhkF53PvW9nXLm3FWxZVhrr8Ki0MjZJC6rkA', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTFSU01tRndFV1V0TkRDWXpvZE1ibWlxWmxXZGlnQXZtb0NlbE54SiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614973)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'gLFeNTsbad7E42owzHa3zMJLcHpj62aEqxJmPEKz', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUlVcEcycnlCNldwMGw5QUtBdXFka1ViRVkyMnNKbE90MkFZTUJydiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614576)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'gmNLb7cG6IiZG4YcUB83zLqH5U1qsuBw2b8jtLvt', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlZaUnZzb05GTzgxazJmOE0ySTNNdlFjWWE3ZTN1V3hmT2dQVXZMSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614698)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'gog22EFyS0v3b9gR5Xm0OGycMXvWP35VVyyPc2f9', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHJVOE16cEdnUmdKR1VUamEwa0Y4eFZYaHcybjJURFpoM01FbXFyZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609902)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Gpl7TgjDLuRCTrdVc5zLKy1Mq2K75k6nbqPYIku8', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmhFeVJ1QlZCdkZXV28yQ1lMd1A5SklTY3U2SmhJakhCRDFCcUFDdCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612927)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'gW1FXNmxhfLHpJpZhSZnZCPM6CX7yF6L0j7xONQP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2l3dnVLOFhlUmVGcVRPcTZHOGxFZmtHZ3pGMnRmSWM0Y2FHRVZDSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611949)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'GY7u1YAYxvT9bTlpxDWy4BugygscM933oHsbkMwb', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzFkM2pvdDJNN0VoQU03TmpUd245Yzl6cE1aYjg4ODJ6a09uNGRiYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613110)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'gZnjIEfZlWBDVGgp0dQyeKlJoX02A2W5BO0HxHtc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzlRR2xFOFhrVFRaMmhHOEJUdWVWY0xHTmtnVnpHUTUzelZIazFqZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609444)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'HDaeBaMh0wU8qiMRA5d2BbDoKxVOuNb5Uv8ffMTa', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazVPM0JtRjI3SXp5aWpLSG85QUJpeGNDQlpMRFZobEl0T2luRmlBWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611368)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'HFmwZtiigJ0v0Lz64sJWH7VWFopNTd5RJJ0zMq61', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTndKRjBnOXhta01wMHNFaXE0cm1YbmE1RjBhejJZZ0VyQ0FOY2V2WCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614484)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hfWcQFGZtVfgJQraLwi1vgIOJnaXFZWpfoprE0jQ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1BMTjJVVzRMSDJsbVhBRldMMm9VdGVqTEhUZ3oxQWE2SDJKcmNpbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608620)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hH4w4bG2aJyG2q8Tf9wylS4cczN9CvsbKX6jSB30', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejBoQXhFRFpXWmYyczBzanZrMFc0UHJ0cmJmYmppR3RhM0MxdXc4OCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614667)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hH5cizg4ah44kGP7vIa8HjrctMXqcMPwAefWpoO0', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlAzYlhraUlmMlplejNMelRrSHRrVmhwcVFBZ2I5OUxYWTZVSHhZZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608559)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hJdKbcRRcchzSakhXDi3uICpMq74shjdXhv8e0Iy', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlNXN2theDBYdklsQm80Znh1ZHM5VHFhZEtHN0dxRWxtZFJ0Z05MNCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612957)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hK6ZjmgWHDVKLqD2J389sBU9VX8cXybuW97sjiZo', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoieE1wU051RUxnY3RIOFJmVzVwNURyRWNhaWtrWDJ1aUxQWXBOZFhZSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612407)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hMLkCiBtmYvbiFPaWXvfj7ZHJQvKd1dYSplI1QqN', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0ZEcThvcUFEM2RPY2JnNDNpdlkzWkg4OTBsdjE1RUFhQjdpOG9xOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614087)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'HpudNzSsTNcsVC23bzeH4UaMHeXNJSrgIVVqxszQ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHpyQVNFd3A5T0NsMjl0STB0bGtUNnZZY3NqaUlBcVNnNTY3aEdSMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608650)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'HQdlnjRQoJ8MX2g1OtfMMFJzO8vdjw5VtVw4KkFl', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVhMNlRUbFhMUDNJRHMwaEJYaUxXZTZBeExEMzdVMmlTMndHRTMwTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609627)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hs9ugEerSk8C8qYIpfDw7F73oe7wI0Py4YHwPHud', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlpNQkNEbG13RmEya0NxUzNLY1o1TUhmd3dVOHl6RjNvS0xKMmZmSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611643)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hThiBoQqYH2gaa3YmbP2fJqW6MuRwZcYm1Hkwow2', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiYUdaWnFLNFZMTXUzRGlBTDVQV2loRklaeFJIWFBSWFc2UWh4OGdpciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797612672)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hUV0FMbly62qpBttp7IlMH6jDT9Bdti6HMJ8L84P', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFNpNkt4YUV1NzZNZndyR3RZblhncFRoeDdVbndsMG56TXFmNUkwbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611277)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'hvzKassjF7KP4qW9hkjWosANk7mp7gKPtJVDIs2J', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWFrZzdneFFkV3RGSktyNDJPOTBhRlpVNnN1V1JDRk5IWEhmTzZHaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613324)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'i5lVh2dlg1E8TuyyYOHBpyRnmsWDQaOIxx27Xmod', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2JJN0ZvUWpWc0tmTVB3QU5SZGlGb0RONDBHS0FCSTBKUjVSMmdzSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614790)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'I8is55eTsQu97IvsRCcmlba91j4lDPkvKhgYC7oY', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVJ5c2cydm85bXQ5VEVIcGk4YlFZclB2S29PMnVVWHJUWVNLdVNXZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608528)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'i95PS5jQCAWYZtXW6yaDjThSIxcNEWq5oujwzErh', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTB6NXl3a1prQjBBY2NCVlRtQldEU0tFVnAxNTdlcklLbmVyQ1FiZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612835)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'i9hFBd6bMEZPJcBeMhGuRB94wBgcOd64keHCjQEb', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3c0eEdoZ1hadzk2RHRKYVIxVWpFS3RSY09mMVBYZUoxSmdtU0R0ciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613079)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'IgAM9NH2FL9m2pL5WnMQdpdyfU99369YB4OG6yI4', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclc2MFpoV0hZWkJvRHU2ZmpJSjl1bkc3WjlYcnNhczdxbTJvU2xLMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614240)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ii0WsVecxz2uakACoY0Y3SUFjxmeZrRVO3uf7XsG', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWxxM2w1UGpPRndHVjFmWVJ6T0JwM0lsYm5tT2ZidHpDbHpVUEpvUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613049)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'irBf6we0KZyrBzEwBnwVjwnyQTRkruFfBwcSiOSc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0k0REtZWjRpNFNQRFdNaURSSVNnVEJ6ZXplVjB2bjRQNFVYdmpkViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609719)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'iS8jctWHeq7pm1s8If3mrrDctjqfxOn6edwQFOuC', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXFhOHZ1dzFodXpxcFlNemFocVpZRkZRVUhEc1A2dTRsdGd3QXVvUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609535)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'iUfAdOEz712MrGJhuh0WpuMNNSFnyRGrW19BWPUV', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnFPUFBxZ1FEdnpyTjVDbXdReW05M3ZSTW9qREplQ0ZtVHJGc2hyaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613782)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'IVdUP7bYQh30pcWeXjbYXHbBlSH5j16cBnj6s7Rt', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVM3dnBJV0pab0F5QkpZclhrN0l4OFRhVFYyNUxYa0ZGSTRBakd4RiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609871)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'j2tVEb48yLFMDddBTUydn3YlSnsaDaHnrN9qZsZb', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakppRmJlenFrNDRnMG5sRzN6MTZEbTJVMFprVWFtajFTWDlnbmNLRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613721)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'j6culG5Kw8HCRn7ktz1PWFeucdF6x5EDpuZcEBqw', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVGdJaGVPa0t4YmNDQWlISEtMeWU5Q2FLclU5cG1pUTRyeGNuT2NsZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614484)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'J6WPV5iZGViOCfd8giQQWByhUCesubsld1XTmKnK', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazlhT3hhMExRZDFUd2VRbDZjbHUzU3NGeUszZlFpdU9KaUJTSndhaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612988)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'j842X3nePVnw9wpYyKqRdJmjORpgPMpybLzycRgP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVNJNXVKcnRaOVY5Z21Ta1E3bmZFMTVpeklySGVHNmM4NFl6ZmRQVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612377)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'J8MqFBpp0ZRnb5JD3oCcg9t7skvwyE0HXj9YjpFk', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkgyaVB4ejVDczBqNGo5MGhWeWN4T0Jic2VYdFp3T3hRY0xNOEpYOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615125)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'JCQft0fw4VqQgf0aimoJMLYXNW18Wn39XHaQlFHN', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXlZejZJTURiY25SVXNpd29JdEprQVFhZUlLdVRtbE1tQ3pxWlBWNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615583)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'JESHBhzSOacFMDe6brtyaRel3GwKAR9B8FYQceVE', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1FObE9sTnFnRkFpZGJXZUlTWlZvQXpZczVJQlBYMHdsbGF0QkZOWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614026)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'jFCJlY9EI8TwIXEQIbgaQPKApIwPWQvYdIQkemZx', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEowV250eVBiWFNBbDhsak55bzc0MEdwZW9MVFUzTlBFMHplQm1HZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613446)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'jfj4GQ5GEMFkSKjls5KEuJfu9C0efYLcB6xaOVxX', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDRGNWlHbFdXeVBZQmFQekpoMkVja3JxdzlsREVNeGtDOVp0UjNVVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613415)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'JfOFriiCXyl9YWQWnj1DnRFBTOVhHcodIEfGHWHa', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaE1UQ0lZa1RtajA2SnV5T28yNVQ1YU9tejc2S1dXRDdxZ3l2cUxBOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610788)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'jfxVo5nf3JcyltWaSDYmgayzbR5O8XF23hFgV5eP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzA2Um1kTmpmUkFYenlGSFRIbWRXQ29YTGxqWlVVbmR4ZG05Y2xZNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613996)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Jh4oGW9Gxt7yg1WNGnWnO5GxY6OUYZI0w7raMv2K', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWtQNzhMdEFvcXdSbEQ1anB6QTlpNGgzVXRjTVd4Z1huZml5VVhMbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610208)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'jIbFc3FHFoZrZhIugyxtWfiLhALUKqLOIJunr6j4', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNE5nUVlIaUZhRGlUeTNRWFZZNVJDU0pmNFB5UG9aSklKOFR4cEFqayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610421)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'JjRoEudWA3O4OvJRn6LyiImI0tpEdKSQEfDUosGo', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1dsdGJTazhqbkFOdEFacDBHQk1NZmtudXh6WHJSV05wNjBMQld1RiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609810)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'jq8C3x95wHyoLk3e8Xd9Ynr3e8vhgtSELoQmFHbG', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXRyUUFyNEVpU3lrUHBURUN3ZFhJS0g3M2RJRTVBOUVsMmlaV05wNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614454)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'JQODyGoSX976AKWRgEfEXyOhXQOZqQHEUNXMe3jS', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWVxcmpwcHhTTThnSnJWTVBwSVBoTUxSNDdzNUNvTFNHZVloSmlvZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612896)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'JuYW4fOjYngLUEzrrVtGnvXziaXaDxyxF2a1YLiR', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlBPSlNPalBZM2EzdGUzYm1ublc4VzVmZ2VveU11NUgxWnY3SXdSTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612193)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'jY4vt4frLrOrR1PMoYQpDoMqYEGtRxrgl9yDlfnJ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjdCdGtRaURiSHFBajlGbDAzRmpGOVpheEJYdklESHZnR0Z1RVpDUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608528)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'JZrNkWbMcf9G6xbXG99FEgvahBRixWXHnQL75lHD', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV21McG1KcWpoNXF0Q3JaRHFEY0dRYzlFQTlvNGtjcFllQkhETlo4OSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611643)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'K6RW91N3CDbnk1n8SJP8hOcCEs6Xeot7s916Fb1o', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVERIMElTUllmOFdRVG9XNjNMWkM3UUFSSjJjRTE1dzRndERwUVhjbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609657)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'kA3mF9tCRrfKhi75IH30hPDEG8oIiYVWBGfGWXsg', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDNhcWhwa1FtYURBUGJWVUZOSHAyYVREa1MyQ1NGM0lOOURRVEUwYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610910)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'KESq5TsQzHFkC5lwuyi2Vx6gPq87ie1gCfvqEF8y', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNENIUWJRMFNmWHdia0lzeHFrdExpYXNqbWVyZ2VjaFdSaU51cWNZYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609139)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'kGYvawK61ifql1rGgzlEMWu9Dll30F76OlKtY1M1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN1hRM3phN0xyOGt5RTF6aHUyNmNNT2pRbVh0bzlZb0l1Vld5U2ZobiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615492)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'KjgVL7G0mda8ptUowkQ5oTwoFyyrVScym0jKgsnA', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVIzZmxuZ3FLOEtmOEFjaklXeDUyd2ZsVE5DVzJ6R045SmZnSTNWOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613598)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'KqTdwnRtlw1CmcfQddJ69IgqDOMAyNrjCTOhCXfq', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibU92Qm5BWExBQVBjVmZ4bUtTVGpvS0MzY3N4Q3JqS05OcW1uajlzVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797608790)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'KsEw71tEZmN5EzM0auyXAHLDguKhmtEgG5MZJzjZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic05DQmpYWE5qcG5Na29XWEFURXZ5Y3VXR2M1WkJ0WElQdGVmS2owUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614332)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'kSXolCRJ7toOTtJFRvsd1ZaMlxupyBtSSQaO3xRQ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazc0ak5MdjIzUEN5a0FkS2ZHWThrbFR1V1lQTFhrd0MxSWNzWjY2VyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612652)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'KW4l3txu8nXsngg5nir2IphCpJyBYmPNbNSccxp8', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXFFZTBxMU5wRlB0dmFTcGFZMHZQOFVDcEwyM0lEb1B0Y3JmbnBMTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611460)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'KXMKSxo6C53jId7om8JTmaZrdTvGZGVOStLye4D2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3RCcXNpWjVycHpqRW5OOFoySkN1eWhWS2wybzVFc2Vnb2JyY21YYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615095)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'KZ50wwdbOCljJ9WVJVZiglvSFGanK2JDsG3PxRJS', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUhIYUhwWndUMmY5eFZnZjZjb052Um8zckxGM29QSlA1RnlWY05CUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612590)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'L0s16MjS180XYdtJi8hWZTOCrtqGgDsZJBVD2Uhi', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnJZaU1hQjR4aW9VUzRqRUtUcTJhRVo0S3ZKQWlNZVVIUXJ2QzBtVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613140)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'L4V0IG8AbFSwhqj5xWCOM2JCAQwWiiH2ooNSAz7K', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDVPYUJvOHEwZkI1SWpkektieWpjWVpRNHFyelowQjFQV0VCODVGYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610055)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'lCgGoIprco9GGiAEO3aWY89Pttv9Lzn6rDdAyIRM', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkJrbU9DTjV4WXBYU1dXdTNHUlAzQVpiNjl1RzJmSk5kd2Z5UFVIeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612560)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'LDHiGYXNgnllO3nG5vk4RsdcJVtJ55VoBnDC5gll', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUozcnYyU0pQTWRMUW5sMDRNMHptZUxEejZvSm15bVdFZjZPWHFCTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610696)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'LeP0UypQOJNJW7qgZdkMmhIGLm7pkJfkxjV58kGX', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmFkSUdkQmxJaWZRUXpKejlRb0pWVmw3WWFPNkV4OE9HQ0RVTXNMcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612682)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'LG4b3RPG6FeYbg1BdohXvatm8T7KFZr9MOJdhNAI', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVmVSM0FEdGlkZlpNaE45WTBkdm1zWlRaNmpTaFZVeU5pRXpRbDJhbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797608757)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Lgi7Naw9k3wQSs5f8GyO69sBLIR8LJMz4gU0Ns1Q', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXpYSWtXbVZVS0l6VENHSXcxc3ZLSUtqbHVETXpBRWZZcmR5bGRaZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615339)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Lh7VPLcxFHy5YYwduOMifcWsAmWy6Uffj2KfSf0r', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaEZidVBLQzRkQ0ZnaUdoMmtDdkpPaURnWDZtaGQ2VjZZTlRMNWRSTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610024)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'loRf79m9LeulAM6yCGnymhq1hMQFopj2Ce5wX04O', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN25zcVNLWkRSSm9CRUhmUVJNa0RuZkpSa212dk50aDR5eXo5WllqMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608833)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Lq4uLReB3Kj1brlxh65svkow8ki0XVoKkBAVwf7b', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHdRaUF3Q3psSXJkVlZFUXVScGQwN1NkcUFJMEs1QjFIaFRSdFNXRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612529)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Ls1ZL54UHSlV40ZNgUDRgzCuo8wVpkZzq0uOfmn1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNEdSdmJSeVBoNHppWDVXNkJONU8xMHRsM2thcFhuejhUeFZRU1Z1cyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609994)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ltt9wLvFfp3AbNCBUoDd6oXpG5XeJyNgMRK75bV4', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmw5ZkE5dVUxeWNqODdYWnd3N0FtalhSY3RTTURad3lKTllHdlhDQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612010)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Lvu7nuKIvPw4fFLHKxvQDJ0IbnHn6iPO9wTq9l4T', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHdvNnV3RHZXbTk3aktKamxIS0VXWVhlRHB3Tks2dFhvSTVaZlhVMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615583)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'lwlWJZjICyESTgTrW3do8PtDZfYDUwInragzpZQZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDRIU1ozc2piVG9OQW9WQVJ4TFlUdFJ0V2Y5dDY0OWRORjJSY0QweCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614545)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'lXRKpKTx3cQPnRzQGbzWr2TKGYMsXysTIMErf7hv', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGVFQmlPOHhSWEpKQmUyT3ZxSEFUU01INkVwWUozWnNDRU5GNnFrVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609230)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'LzdynrFQjdfjHCretzS4qttA6mkCmcfgDGINz0jz', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2lVZ1JvbWFEWlpEdHdBcDY3NjE0M3A2ZGlydGdsNTI3NUhjaTRocCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615247)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'm00Hdt15dh0Oog4z1VIylm11LHKW0avS1RNhzqer', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWNjUHE0QU1DZU1kd0VhY2Q5V0l2S0xCVFRybGpjdXBDUEh5Y1ljQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611826)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'm7abdaJH58qaP1ngnUKAePIIQ8spB0oSbpNGMOyt', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUDlOR3Q2elZNT3AwUDduUjYzZU44Tmxra0w3ZkNmWXg1QzN2ZUF5OSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613354)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'm8fUxvbEREFTF5kveVkJliwWSu0jDB5WQtRmJiBZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3FrSTNmNjRwdE5sbmw0cTN5d2h0TktsRHVmUTgxZVJZUElpS0ZyVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613354)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'MgBBuNX74OFc2d66pkMCJDaYn5eQOEzo437nALIg', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzdRaDIwbjZMYndnMUhFYmVJRUgwc09lNFFHbG41SGdZS1FXY1kwUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610818)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'MiZSSqY584QNj3LTMwCLZTQ8g0b1j3KR1IjnQOgY', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXVscHZlSVNxalIydmJIdlAxblVKSUpGUGFYN0FqMkZRM3lXd3JTSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615156)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'mkETu3QqDeyFKIriMbnplAB6Iji100F9Uzb9z4ED', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGRUVks3TXZpUWRpTHBHZzFDRlNOVWdxWG5ZS3Q3VHNCUk5FakRJaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612346)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'mMYFRvKtsb8FhX82aZMf56SnLDDNv7LGxWc5E93K', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYko1bFRWSm9WTjN5aVNUUmwyOFhIY3kxeE5oMFRNeEpNSW45eTRjeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615308)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Mn5QQDoz9Ylx3azpjl9TYbzlwdH3mxMQZiai51jW', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXpnbkZXWU8wdDd4WEt6NlRSMzF2ZTZ4VDRGRjZhTzJiZzZPeHJCRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615156)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'mNvcgIvGJOXrBzPOrGMlZEvm5MKAdQexzJEbD5Js', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZTNBazFId1A3dkRDRDQweTBpYzRma3JUNVd1RERZY1c3ZzNGV29EYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614179)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'mOgt3V2uDLAS78IbGKQ7sH8G40De3LehPA7rkR2N', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVZFNXltaDlmTlAwOE5zekM1Vm51b1VMRTFXV2dIVEVaRWRWWmJUbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609596)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'mSsZR2easriRDfSg3xL95eGvOq1GlWcsv5HQnOTD', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY25LT2hjdzlpUlk4cDlodHRaWDJXa1UyS2VKTWZLbklUTnAyenVQYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609108)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'mt9CMbyz1NDQqiVrxKczlYHIyXztUxramlp2yAlF', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2Z2VmUwV1NEMDEyenJCMlg5QkVwVFZQc3RVM0ZsM081bTVzQ2t6UyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611979)
GO
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'mTe1CNqN7CY6Zq17LZee7lihrMqWVxuizhZew8u1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGV5ZG5aeGJBWDZOZ0hzT3B0YnJxNFEwdkg4bUVZSDRtbkdsVkxsVCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615491)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'MvSKmzQhhvjUXOB3pjoZFxkDi85bZwISHxG0ts8F', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkVDV2sydFh2Y0s0T2U1T3RGb1RDcmgybGtaOEp1S2VHUk5OVEhZcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609322)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'mXdl1ZANA7HBaz3vTxrARhtyRyVeLv2rwQjzxAPA', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0RIRTdyZXFWRmR5Z2d1cFkxdEFnVW50UG51NjdxSGV0ZDV0SEpRdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611032)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'N7eI97fFufONkKccd0OsiqHEhBn44KZZsFnjclAR', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVU4wZTM0YlZRaU1xeGh5YjlWbU82ZXFySHBPbzdJVlVFQTVnem93QyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611032)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'n7PPsNGSsQmsKz4XQY5696Y36X9eSk8DfuAkue0h', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3RUcjdaMG9pQnQwZHlGMEsxcDlZV2R2amtIaWtSdjFPbXFGazhwaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611613)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'NDguSFz1CJnschdGpwhJcWuY4YcAbqXg8e1LdVq0', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFBWeXJnSmxmcEpCdFdLRU5aUlJubHhjQmxTdlljWkg2SGRQUU41NyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609199)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Nef60SEmtiGvxMcC7Cwy6H67lCAuARklSXwxmuV6', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHJ5N2YxbldWYWdzSzBuMXNzVFA4U2dpc2FkTFpENU9JUGRMTjVlRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615461)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'nfDYt8RbEy2WkS8U00CGntIFr4j6VCIOeJSBw1HJ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDRpUmU1UkE3ekRwWmZIWmhEVEtXQUJiZnl5dEIxYVRxNjA2cGhiOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611155)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'nGqQnyU4YG3Lg8Zg1rLHNaHK4vwriYuK4dE1B8QL', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2FVWGF0cUJNWmhVcjZUcmNvWDZxNGNQU3VVSWQ1bHY1OXZUQjJyOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614606)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'nHX5r7FFonzfPdjkJuYut11YwtGdAY43BiIf2gmF', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzNSQkE5a0haNUV6TnBqS1czTXY0QllaTlRHSXVBeE1vNHR0QmlXUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611490)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ni9ZBXANa86XYVAKzfnk27nqtvMuuXzPy5S9h78t', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRER0Y2RDYWtxTGVXS0dEM2t0c0tmOUdJU2lFQ24xS0VBdktFYzlqZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612102)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'NPgAzdAJ9DZ9HCiuxo9QZVC1vKzMOUrwXvbHLVZ5', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1ZpcDRQTEt1WTNic1JGWFJvOTUzQ1d2dEFVR1pDTTVMRDR4UGhWayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611735)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'nr7RpAAA35JtjhMvyHqv9ycUAqk0lSP33UoFR7N8', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWM3dEhVU21TMVhHTU5sNmV5Um9qTzZPQTVLV3NwU2lLMEZOVjBuaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614393)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'NrkWIrwvXijK8A3NJ6bbIuyzfkeHfYWrvgQ32eRd', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3l6VW9rYzRqb2FKWkdyYnd3c2hiUGZTSmtCbFlKM1JCell0MW01NCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608956)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Nxe11F6qntgJziPr3BXUAIDkl4DQyUZ4TuZ7bXKF', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlA5V2hBcW5XUVRnVGNNdHo5V1JUV045dkJPOE82R2lCOUt1Sm5FeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609505)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'NXtvbawQ9pP2Glno06fyv8rlAsazENXAGxXUpfRx', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWsycE01bUh0Wjl5bVZyNmVpVHV0NlNPR2J6cWVtcE5EQ2NyRlpSeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611307)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'nz1C36ubrFd2c0NnAqtltGBZxfLckbrSolJOk1EK', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGVabTI4V21GbnlnclRvSjQwMzBJWVdyV1c2ZUVWWnhDZ2szcUtOaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612010)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'o3brI1oX6GEKcst3LkXTTI3qoQC11CuI7J7CFR9b', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWZjQThmbnF3djI0aHN6amFrck0ySm9tc0lGTXNyVHRxMkZzM1hhWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614912)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'o45sK3e6pqFn64UQ6K5Lv0p5NkbJtZf2xPp3aDgQ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGlwRnc0N2xPVDEzZUxvVGFCVVRSRVZJWDlqMkd0UHk0NjY1M1RnTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613568)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'O4ij3NM33dvivpS3QdCT3Gm0aHLtAvbD2N97u3SA', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoib05rdnhTa04yeFlhYWowc25tTVlmR1VnMG1laW1GMHAySXpwSmVyNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614271)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'O4V6FSiBatPXqqApPpsOwV5xp6Fe9wjZfYHG1Dh5', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblNGWGl3cjR2VlZuVzVGZzNscFg2SUQ1c0tsa2ZpTmpQeEVsVmIzdCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614789)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Ob49D7mdn6qnu4hmCkBAIowbK98uo6FYBGupieBc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVE2cUhtSE55dVg4M0xRZFVJSkY1SFZ5bWhPOHpoWmRvbWs1SkpSeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613904)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'oBHyaQARU7boTyVhJGnkO9p2tW4AuRYe60NMRrWu', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1FtclhCYlV4MXlPZjBlY3hDcXIxdDFteGxmekQ5WjVKNDlBZ29wUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610391)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'oBRlHKXGxBn4A3lTyWPgzC4PXwwCLgPUyUbS7gfy', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFVmZDlaZ2I4dEhxd1M1ekJTN2FrMlI3YnVLS0FKR3gwVnBsQmNERiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609810)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ObtfEXhIW6pJvoGOE5203ozUFahzfcTYnKbRWJtz', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWJQMlA0dnF0UVZ2cHNKdDg1QWFPT3JMTUhqWlQ3M0ZHSTkxajRobyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609841)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'oc906s81ulBkUBw4MZ3yORaSW7oLTDo5d6qNrDUC', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY25obmJsVWllUEw5aG9XOGdZRFNBRFhsQjJCNFFndUo1SG1aRThJYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614362)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'oeV8cQy4tYNsPAJNTi4UyBMhPXceZciVXGsIqMOf', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnFvZWRJSDZIYjc1dVNibTRWU01lWEhpdXN6Y0N4ZUJreWlabW1KQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615613)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'oHCkr390cMvK0vqJe8nJH6bu1UivPAIBbjQ5j22Z', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUxPeExBdVpjTDRUeUhhMm5LWTFHVEloUDd6Ym03OE81ZDd6UWtYeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614637)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Oi31sszzebnDhoEeFpvsWLcQoNhWNGMOwA89Axpp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkRFZGhlcE5WSGRWVlNkVHE0NFNNNGtmT2swRHRpbWV4N1VkZ2hFbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610635)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ojqNhDYPCw0cks5926sBRTWNLtgV3pSq5peZxnuT', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibTVKOW1zZE5iRTJ3OTU0REFlTFRyUk96Y3ZoWVpxbWNCbkxlanNuTiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612591)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'oKaXR3EgtUxeKlldrkWvm5eM4C8NKoC6rx3pZwCH', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibU9malJOcVJTb01jMDhmUGJOMVZaY3JudHA0YWFjdXFXazZQNTd3USI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614515)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'oLvHv7grMVF86BqT1DCUDUVMUH2C4fW3o06vqkZn', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUk9Zd0d0NnNzUWdUdHFOcDRuak5jTThXVDdJa3JldWU1bUJtbml0QSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613782)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'omG2Yodb2m3LVl8FCZYOjERp8dhXiyd1Ghg9SFcm', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRW1hOUhzYjg3ZVloY1VGY1lkMDQybXIxYlN1YVlPUkw5RFNHbndlQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609474)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'OOSRJpphPjfxBtngjM7bT8IhmiSePYhe340Tv0Fa', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmdLMFc5VkJzTkFaNTdnTWZRb0wxb3N4SlRuMERvSEgxdHlpV3IxeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608803)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'OpXs2jYvOZwZRNawx38kuxN5Zw1BMpS9I5Aaz9bz', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzVRZUF5SzR0U2pzZmdyeTZEazZPVTJsOGcwM0hTOWJvbFFHNEwyVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611826)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'oRQfiUSAasQICzXAwiWBKZzAR1wBkt1481kVuTky', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVpGcmFLeUprY3RQWXByN1lhRTdzMmZYR1Q5VnRxUXFZRUk3NHpGRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610941)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'OWgCKMMX59jmvbPquCu65xxdDjnJDh8jj4gNu31M', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibWtyRHIyc2M3Tjh1MjFZUE5QZVpzMmx6MEF2SkJoUUJZemdCcHpRYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797612542)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'oxiV9Y7vMi5tWeWfkPgDqCIIZ3ryjM6biKCrgOjK', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDZzdFRxNmY5OUFGa004UFdIeG9RM0RtNkpiTTc2UnRpS3BCaUEwRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612041)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'p1HyFOQUOxIcS8QYnw2E7xqQDlOZRE8OZ9l2eZCh', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN1ZjWGVGZmJTQTdMN0cyNlF4YjBIY29WdnhGZlNNamxMSTNXOVJOYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609474)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'p7PGvnAZRXoBseFT1dLquI4KnKd7rYSdcmCQPkKF', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTE3ckZpMlN5NTA3UGp0Y0RURGc1bFl2bWlSc2RUQTI3QjdrMXlxTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615003)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'P9GeAIKMD7irRbW2CDrQ0lowDRNrBsCKhvuMrktl', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSU53NG0zbGZ4V3FyYUlVVDZYMWpUWmtxOTNyMDAyVk1pRzA3bDJ1YyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615339)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Pc4u7yLbG54kjlEuaC0qzgrvDuHF1v9p90qFMswv', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWo4VUNKbDNBMGJzVVh6cExxY2huZkpyZEhtOGR2aWJmUTJ4b3VNTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615430)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'pD6JSyGMDEZp8Cb7mZjQ8Q1RQdVgycoaorZOTois', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWtFYngwZGVJVHlVdjM3ME5FYzlIV2Z1OFdaZFNMZ2xURHZ3dWVrUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610177)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'pDPZUMoiGdpmXSaRMrTNkqG5xYIk9NxrpamfWi6J', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkpMRkxZVzkwNWRHRmwyd2Y2YXNTZlppOWJyYXQ2VnppOW56Nm1WZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613965)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'pHg5r4Mces4ld91wogiQxF3FCBOBffIydNkfHav2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVhkYjN6NWFnNTdvQjBFYUZSME9XUkRoMGZ6eVU0T0VsMTI3emZUNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611704)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'piEW9fDfYWcsUnytaWsCxld40ucPoInySYOkAyfZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWJiQks3ejJab1g3alNSQXhIQkpIeWpYbmpCM1VrSXBxT0s1ODhDZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614698)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'pkyZqf6nMykJxdr5TiixXILHGmtovJjP9wnIRSks', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2FQS1BCeFRQWnBJb2dHeU5nRjNBSXJ1WGdMRDhtOHNTYkV4OVRzYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612254)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'PL5MR41Xh7TPdPJTvCJ1d5o1TCvIz1LvbAJK7EPU', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUo1UnV1ZUlKSEZQM0kzcDFTSldZeVFxT3FTVHVwdXdnYkd2bkFDZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611612)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'plK1KLEYRTOObDlijxI2Ww3rR9zqB5Tw571wG3ZY', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWNBVENPZDFtWVdEWU83VVFJNGZvNVM1N0FsVVBqTGw2RGpZdmJoWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615064)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'PLLw2zYfmM1MBr9v1a22AR2IhpTvgtLyPJnCYwFg', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoia044c2FRUUdsdUpDdjVJM2FnWkhFOGJNMkw1Z0pmUnpheTdzUkphQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614515)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'PMYHL0wXxYOYvSwRQFbPGvahDc5MZzRIN1dalA7B', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXN3U21aQm5oWk9Ld2VlZXFzOUh0S0ZHc1hLR0dHQWp2TmhMZk5HYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613751)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ppZVUuNqFRnZgEl3Bw5zu1kJg1loAFztBeBPUWGl', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFk5aXhqcm1QN2oycUdEYWJWSldwNjF5R2xNRlNCQ0pkU1ByVWphUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614087)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'pQziP56RcP7qpCwXYh0rEnb40nAoAcdYvvAP8DRD', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3EwU1RWc2Zwc3ZvWlpBZ0JTbmxoc3J1bVFxdmdmUzhFelJBN2ZiTiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611277)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'prqwHrfgsj1SCYRB0mAifg6KtrUetPNu7hZHznVv', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEtHVWxSSWJoa0d3UGJqdFppVFBSWXdueXpzTmlQVW1oWTFWc2Y4SyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615461)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'PteAsClzug8PWAuTni11lhRSCAIZFogqq5kcJPgo', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzF6NnV2SWNZOTFlUmxPSHJ6TDM5UXQwTWxHaXRGWHVuVHBVaXlIbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611093)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'puplzV9mQncULpi86n7csJyhvHl3k45MvEMiC2nS', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1FGUWJNTDNEZVR3N0dCMGdxZ0dnTFdqa0VUcUVxM2tkc0NSb2FqbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611399)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'pV7AMu4kEkXAfz4YZORDJ0qAMLh2NzvQXB3iKhYP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRk9vZjZQOHA4SHlXYnRHc0JWblRpdjRnY0d1S2FTWWpvQVRqeTZXayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609444)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'pxPC3gR6n6CYQc5T7Qc8M0OlaGas5H9rjidQ9RYo', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFdPd3pDNG9Ta002VlByeTFiQkV4NGJUSmpQc2FyUHE0VkZ6VFV1cCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611521)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'PyLZcfAQlls7jeNw76iKCgnPTs9iVhVR5z6L4XqJ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmVUc3hwd2o0VjNJZGMzZEtOYkE2MVZoS1A4NHVrSEtpM24xc01KaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610879)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'PZ8G8dsnTAes2eUW3u4ZZXhQRnX5VDbh01Hf4v0t', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGlvZnlzRXRoVmN1QkNUMXNYQVl0TW51WUM4cEpPT0JBOXlVUmhoNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610116)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'qFHPARvhdPFjwCl2SW4lrcihTBBHE7RZ8bMQkaAb', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1ZMNDZ3dTFpcGludUJUUDVqOVVJcVF5QW1CMlZBUG5KbUFXT3RCYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611765)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'QhcfL7KYHfSF7EjV43mGQhsy5R9n2McOy2BFpkY0', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3NxOUw5MDFSeFQxS0djSFl0djQzYzNZTGlSdDFsaWtRUjg0cE80ViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610544)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'qhF0524QTmcJY0aTfIciFHEzFpcI0jsynnrWUQnh', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3l1aGxVc2V2YTZ6RVBSZjAxbGpzQjhjY3JsZjNkbEtHQVVPUkJXYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612804)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'QLeBahad8Xzbg0NjXOg1RmMGp2qs3hSHyuzBfEal', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGtzY1VaUkE4eUlhUDdKb1RHczBhcnVYQ1FXcWZGU2pwRWluM21IOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610238)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'QlIsMBQOFrIhKvrCyu3GvenJCcuyRvalTnbDoxTj', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkxUR0kxUUVieURYWDdBTERkZzBXdlM4U2pIYXBBTnhPa1BZWUFKdSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612315)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'qLqYWTgTlTqxWDLoiNJqiCjSXrmJYfEEkYp0eqPp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaEdZRHFkcDJGTWV2c2tnSlNRbDdmRVRDajZBTWdsQTEyN3FOT2R0YyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611460)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'qMusQkHhIb0K0kSlMeUbCj4QcOQkFVW9r8o9Gh3O', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUW5RZzFxeFRXQ3pQQllPUFY0cTh2eWtTeTN5aGdzaERKQW03VHJkUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615034)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'qoU3covZTq3IdXL1vteQfRG733kZWEjkaPVTtAMp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSllDWklyUllwRG8xSjExNE5lUXM3cWVjcHM4b0FPZmVpWEVrZUJxWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609169)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Qq36s6798A1uvbqwXFJCn2pAgrGjgvljsc8CVGOe', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEJwaE1mVVJWeGY1UGhyVUk2QWh6ZFZYNlJlZUFBOVNRaTRMdENQUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613171)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'qUZ3sqOoYUFCZyAgvjsQsMMRUARXLv7hIVlWi7K7', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY05GNWVjWVRQcHFHS2dzQWlLUkV5N09rQlJWS2FlZnltdW10RkswOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610055)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'QvBwip3NGmFMpzCQyNYBCk0R1jxmaziM6laMF0CN', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjQyazVoMHNwWEtxTHI0NTFBYWE4VlFSVEN1dm1KZGlxRE9oR3lmMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614942)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'qXS3WwoX4pGJcwARc97cwIGRB9AzszQfOOg2rRbJ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzBLQkdaYzBDTklhRDh2VjliNDQ2bWhCRUw4UlhQYlVrMDhtVUd3cSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614454)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'qZjKzvzQHUJVnQnJ58sg63D13Q33bRgkCFixL5c2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDVPbFhPeU50S1VjMXFkUTBIZ01JYUFEc25TalBlaUdWQjV6Y09VdSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614301)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'r4tBJPtqa2dr2fDF3n7PpZSQA57fjBaPdZrereoy', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFo0RGxSM09XRHdUWTZ1anEyUXVyT3M0dzNtbnBYclV4TWJIWmRLciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611857)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'R5M8jR252u3jNMOLHnsR0987BMH9ig718HnN1lMD', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMU55SXNxSWNLZFhYc0pFUnFwWnIySlJ0MkE2N09MMWlXdVBBVUNoQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611002)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'r5vfSeDU5Z0hXPHQhoGIAStjPV0M0Afmjw20OaIk', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGIwOHh0eDY5NGRXeWkzN2haaVhJcDN3YXlDWE5FbHlibXRxNmxiSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608895)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'rCa5stsfx4m42kv1vv0e96Nc1ZYuGkHzMsMlFCeG', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFNYUkFKZTZxWDNEdHFIZnpzZDRCUDByaU9mOGJudjh6c1FPZ1ZweiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608620)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'rEGnxs0gCiM78dyJP4uOdoHYX5wjshB3vYoup5gI', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzZoR0VLQ3IxVFg1UDhXaHlFaFFVc093NXl6M2hnVVNqUVJ0MjJ4WiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610513)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'rgHQy2zN9bFHkHyMuTJQZx2pmT1Qy9iSpxJvd6gi', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3VOWTkxNXdxcGlIOEpKd3hTMXJiQ3Z5TW04QXRkb1c5clFDZ0QyOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612712)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'RHSPKK3Wo7rKQ4cSWhRMHSOYeh8YYrGz35qVG8Uc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXJRRUVRRDZTc0Y4SW1QYXROUWx1RDVlMjFNdmlJN2lVSFZiZHkweiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615003)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'RIxdgeqOIhuOoL189aXP3dKdZkEJoBDBwGhqvxF9', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmdtaW00YXlRQk14MHhwOWNlbnRIMmg1S2ZCMklibVp1VUJaeXh1VCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608955)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'RjfvfsZBt3OYgzFrtyrqbN0NZ8xcrWlePWI9RRas', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNVg5M1pvTVdKVVZaYWdBT1NWT3VNNDlSbGd5MEdyaDhRSXNjbTBLaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797608522)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Rn5EjLE33kMWfIKwxakgn2QaBheLQHDFe5OY0X6g', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlhKRG5HMVVwcHNkNHlHWGxJRWthSlE0aUxsekdPNTEzVEg5aVlIdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611216)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'rNIRiJo8MSVgmqGUiBLwUv3N5LjZwO6SRBMluz8Z', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3B0NHFObU1PS1BvTkJBc08wNXJLeTk2M3kyRVJmdlhjMWY2cWgxeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610543)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'rpB26FgzUHDSoCWDPSjk0cTRrAK60632fHBhmNdx', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDZ1QVdaSk84UzFkNmdBaVVwNmpnUm5Db2NFSEN3VkFESXQ4Wmx1WCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612499)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'RpzOVPlvVveKs14ZtXAOhrUseOhhTtgKB0xWVDuU', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHVDZW8xOVhLb3AzeG91OTlOWlR5R1ZWZ05lQzF0QTl6M21GWjgyWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612866)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'RqBcvvJJW3O29g0kD9cgqE9jcwYvngmR51Uh7Ou0', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0pSdlYwbU55RjMwclpFVTROVm1RUjNJVmo2c2FnalA4NEI5TzYzcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609596)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'RUHBKRO5YZ8wbgdpfTF5eQqOikrOcmovxGfJjqjI', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjEwTVdnWkxtQUsyNk05eVh6Y1RGNmMzWWhuMldjR21CU0k5QUpRRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610147)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'RUM2iYzrb8yf9BQzzIi8rVuyc3xZEU6ZUx3fxGfi', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTR3Z2RJMnIyQkl4RzZ5YzNIUHZIWlBzWmVycjV5WTBhZnUzTVpkeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611735)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'rVurA3VpHeFBlqAUPoCQyqinEcnwBBL5uTLkwSkb', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDZmSnNGUkNlQXcxOXdReHdBZU5yN3lQajV0aFE3Ym0wdXZpRHVuVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614637)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'rwAw4X6wgshujGKqgqj7fNG6zZmfHnTokP3Y9Aa5', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVVhSjQ4RG9sdGpIU3VnbGJQOFVhZFd1dlVWcWk4eGFHcVB6MmhYcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614301)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'rWtjkDx5ptSZw0fXmIiA9X3QOsxk7w0PyhZRvJVS', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaDA1UlAyS01tdmloazFFWEFHYUJJaU5UN0E3OExwRkdQbHhuazlNRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610116)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'S4uGk1woNNAiticZaq4JuDNUp1bBdW43ToCbJSti', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0VUaEx2QXNBa0VtSW1lb1Q5clJQUml0MUkwQnBuSnFGMFhsbVRnNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615186)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N's8FdEg4jNfM1IDnvPbyELp0WrdR8h4MONV2DC7zA', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiT1p3RFFHOUJ2OUxPOWRnWWpLSWhBS0pDTnNHelF6bGVNZ2VlRW40dyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797613599)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'sfZMrsb28yYksBRpRBT8Tq7bU5z26ILHrgx3GvN3', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmtlSFpoY2tvS3FjaVNzajhQTEdZcnhXY1E5WnRWbVM2dktxRWVOMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613599)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'SipjrUq8j2KLhzZ1zSijecXHapfkILILbHt4ebXe', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDZWN29PdDEyWXdCenRpWXdpVTQ3WThaSE5YZ3RkenpCcWVYY0ZnWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609383)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'SKB6S5lPXx2gjSM5nqhbfp6LlOV7KCVzpI0Hvvyp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFhpS1BEcWtncDZhUlBuTzByd2U2QkhscWpaSTlaV1FCODc1QWtGcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614057)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'sKhv8pKW5xBYMVyrP32lN1mT8Yy7ApQICqJjigsP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWTZybmFCb0w0azlsdWMyRkthTVFyQTltbXNPT09Dd0dWM1k4bXk4bSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613629)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'SlU5MuI5JJtgZgWMHsBsDOPAC7WvR6KZMyqfCzas', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaERmaXNjNnhFeTNPam5RU2JMNFU3UmFveVVnQ3FqaXBLZ0RJTGZaNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609169)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'SPdzWQas0NlxLHioTde4RehtAI4e77nze4HdIhfe', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVZUYkhFakxzTThEeldUU3NPcHNIWDJqbnZrdTRRWXZySTQ3NTljciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612193)
GO
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'spn1ZaIr6AgKkNyeZuUMOKb9A6FYnIr94WjJ7GF9', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmlkSUxLendQUDVUM1ZSbmFDVDJ5T0E0MHZ3NkxqZUNURHZkQ0RpdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609261)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'SS0qVIAYnLQ6cxP5U0CawaPfl4FHgJsOdxAhVTRd', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkJnaXZxN1Y5cmtldHhMRjhURmhEWUZ2ajVabjJjNjFBTHRJWmc1cyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611949)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'sSteGSPAxY0qslZ35KMrtnEGN9ttejZnFGrY5Xb1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU09rTm9mdm9xbmMwMzB1REdDQ1QyVHZpVklQRG1WOXlOejN3RzFLUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610421)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'SVcpxeTVuHHhGp0omPievUfagJr5wthslsBLJnlq', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlBzTlZWaVE4OURmdmc4MXFyMFVJZGwxN2c5Y1BrRnRJc2VOQlhvUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610788)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'sVEvLHZk9QL9VjpgAHS3EZAybIqUPIP6RdXxyuiB', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRzZtUG13SzVlQXlUMVNQVWdvTzdDS0QydHNQbHRLQmJjOW5wUmZBSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614179)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Sw3RBbApqnOqyqJpX1c0wJ5mzm0PLI4EtHBnSUXt', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoick5KdFZmdkxJNEZROHBWWkQ2eUowR1dnUkhLaTNZcGlGZkhqbE94ciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608925)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'SxagfqMxiu46YU3m8iQ6jNXCtPvANv2OOhkVJDJe', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFNrdlRmWW10VXMzZm9YNjF3TmFMVmM0dHpYYVJMckxVNjdVaGlWSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612988)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Sy2k9jBY58VCDfEG3uQ1eVFE6sUhzmgfLYTKhpgg', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUlaZVBDT1FoSXFtZ2lCdVU4QWhJcVlMcWowT2VXUjNBd3hreTR6QSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611185)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'T1nDiQzx4mtP8S7YPAYQvsII2hC2rUYSqdYg8aI6', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoianhmVjN5bnBweHRKUktiRzZlTVdIV2ZvRmtDYXUwZExJY0dzTEVTcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612560)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N't50eBFbkR5h7oZLOLyjid8VmEbX1SCxGdvcuczFN', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDFIUHRvWVdwUHdtRHZkT0gwMnJvWWIyZDc1aU9hOVR2WmZmb3pSaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615736)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'T7T72AYf4oWwfhglkNzMVHY2PpnadujRQxyQGhzk', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN054dzdnaTBWT05VTGRXdDlIaTBEQ2pOS3J6NlE4ZGowd2JRVEMzYyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609566)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tBS1w1VH82J9PVE6ziwwJ88tL7urhpWd1pcXs0xT', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSlBCRThjdGlqRDFucnV1M2w0UTd2aGFSeE10MVNBU1FPWTRwbTZ4WiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612682)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tDBGv3S75DM7xzi8fp1b29u2c2NACLf7pQQ56D3L', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlBQd3d1aDFpVWprUXBBZWlMYU0zSFRiQ0o5WWE5dDYzSFRza20ycSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611338)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'TDHDJMxUrzeiqxmLG90M970J2yFTU8H5EPqk36RA', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUJHQkJMbGhySmpCeHh5eU1lVjFybVRFUURhZUYyeFdFU3Z3Q3R5ZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610910)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'TeI0SxUSRZhXmiK0Ijbxhv9y4lYeWYdpzBZStRmh', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2VpazRNQ0Y5d1RMV0dCVnNsUDRscnVPcW1TNTVXMnhzMEJwclFZTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609871)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'teu0sqB2MfRBZFHPL30KhteBrEVZQCKaIrCAP8Ah', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlFYY25LWjljM1FQRFdyNjJkYkxZY1JMaW90ZUJhWVl5eDRvSXFOQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610971)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tKA5d8k9kjNE1CRq45zNTQBfBc1JGpvVdv8YHduM', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1NyOG52eVlBNXBKN09NTFFocEdSQkRITnNJRVVuWGtsaGFtMlYyRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610452)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Tn5qrRRneSJvCRcHd75UuU9iZdqWDkzNvvcOGnwh', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkJyS1J3RmV0TG9FT29WbDUwOE84U2J0bjl4UVJBTzc0VGlFSVZ2WCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611796)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tNmPraabMhanFlPJFB80svoaLCzol2UnSBZggDFX', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYm5MS1BWTEFoNTB1aHBJNkI1T1BiOElMUTBtNUI0cHA2bndINEtKTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614973)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tP4Ddn19paCorGqLWYV2Aeba4di92gzkxgpHpnPm', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmc4dFlhbzI1RDRvdU54Y2k3OHBvcXV4YTN2dmR4c2xDbmM5N0w1NyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614545)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tPeuBPsZhtz677a1oWXZ5FCA3ypHPbOHgOCPZ5ej', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlRrTm9MYTNTdWdZanE3R0llVVdMdnN3ZVo3WjRmR21aa0lxOFNFWSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610452)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tQaPqEDpPwaKHXS6ppxjlRbRgsj5utyEhw76dT7H', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGFoNWRPejh4dFpHTXlmeXpIdERVN1M4VTEwdWlxaURKaEFDUlk2TyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610941)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tr5H094EOEwuft95fUrRm6s3OC8tdWO40HzSlRi6', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXJCbnZJaVJRRW94YjZWaGFVYkFrNVNleWF2TnBmbHVXSGVScWFJaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608498)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tRF68DqY3G63WWh5gnY2Dms0wjlaRxoUDmc7GH07', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXdtMVJYVEhSS05PbHRQcHR5bElobGxpQzBtUmxpVFlGa0VSZnhuWSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615278)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'TXRCZayOFLnCMr0Au0IPH6vUory8SZhAMLicuJx8', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3Zic281SExRSjlFTW1vTU9CSGNUTFN4ZWl3c2ZCdlRFVHNtNm41RyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613965)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'tyVoGeAJqpNgi8K85dhGK8eZ5aeGb7GXsW7FZ2Hv', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUE85NUJzQ1A4eEVseWZZUnQ2bkN1Q3lSSTJVUFBEMXRkMVVCcmY1TyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615522)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'U0cETendjsHlz5MHfx17dZp3WzMSMzz0ptxT9P38', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUklPUVpUbldVUmo5T2MxUXdwZW5NbGNSUzFQNnhqZ2hvMmxvOFY5SiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613262)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'UBe2471afB1KvKQaSF0lGadyuJWDqtJca8cxIeyd', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibExIb21ST1ptMDZ0OUtYbjJsTnBTNUkxNnJYbUNZV2xaVTdubFoydSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611307)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'UdzVumoNEugiVeLiWvFGOLfQOqPa9wjfMjsx1Jyg', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidUd1WWJxcVluNFQxUnpFOXhFQmlVNVNVSWRlVHRKWGR3YXV6UFBBRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZXF1ZXN0cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTU6ImxvZ2luX2VtcGxveWVlXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mjt9', 1797611841)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'UmmH8YiCxE5xThSYL6UNGXf218CpcGp8c8SrYicc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ3B5cEtOZWQ5MG5FVEpkRUozaUhScGpoWEpHUVlPb3hZWUJGamFmbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611979)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'uNNqffuXMnyIgbvuqRh6Lhx0Ex8XYs6kW7EWsiGt', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblo5Qm9aRXlrMVZ6YzlIbEpGTXpDU09FdHNkWFpPRGZkb244STduRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610482)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'uNrXb33414AgVsFkvlgxa4coTjgfIkor9rUESK16', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRmNVclBFWXpNcTg1ZnJ4eTBFTVRrZVMzaFBLdmp0QWhYYVBHejNSUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZXF1ZXN0cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTU6ImxvZ2luX2VtcGxveWVlXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mjt9', 1797611512)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'UoHisx5gRioyXitF5nlWnsGr4Eki5nPBxTJMMN8C', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTZGVk5CejJKeFRWcnJqZ3g0MUFMRGxYZHVEdlJTMVgxbk1yU0JLSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614240)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'uqW0c6MlgXF9U0Zjzmy6ngMki5ZVkNvjvoLyWcsL', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmpvMjBqWE03c2p2dDRwQ1dTajVrcW5yMHBZeFdnMlQ1T2s3U3U2QiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610513)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ur6ofM3Obedgs0i7XGCT0w4KFmsjgTHN59M1VqhO', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUW40eEVncEdGcXRzb1AzV0N6T21OM3N6Q3AzNEtuRThvMHlBTjRQciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613079)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'USGX79fYsyeaqVP77bPUyZvO2P293pHa3YMrC2Ny', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTDBOdW4ydDg3Z3gwU1M5bmNNS01EWnlXd2VqYkZmV2V0ZlRBNkFjeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612071)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'USMlcS2sa7EpE7TxOA5MlLyECH1EKmVG1tEH5HuP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXRLbVp2OTFCRGpsZXZ4dVBoaVZmZEtGRTBLN1YxZzJGUDRWM2h3ZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609261)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'USqDkAhBIkREtr5dQ8312lySzKkvNnxxWWJjHAwE', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQkhSa1RRcnk5R040aGIwTkU3NnJWR3hyQ2tTQU9YZ2x1a1B5cXpqQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZXF1ZXN0cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTU6ImxvZ2luX2VtcGxveWVlXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mjt9', 1797611790)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'UvHQz8HagWMNn9JCeb8ZykoryHE7YfZK0WqJZ4Gp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1lwbExadm1xanEzdG83V29Oa2VrTTVmZHJKNW9PalRMejIxNVc2TyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797608803)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'UYNGIYh9DPaDJrL1Gq7cUxu7NzVmeaSTnZgIXn7L', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkFyQVBIaU8zblNEaWNjWjRuaUVlemVZM0hSUXI3V3BsenBNcG8wMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609047)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'v00oIi7UqgRk0fj02JiEuHCzZE24hWaHM2F9viev', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVNxY2lDc2VxcTRIaVNpY2pnb2pOem9RTlhtRmFLMGJhRnZKdmpsbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613293)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'v0EsaC4a8IT60DwzL4UXIq6htOiYeLzqaOOoleOX', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoidElyQTNJckpnd2VnMTBQcVRSNGVDa0dPU000VG1LNnBzV01YZlE0OCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609108)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'V4NdrS3PuL5c2Ao0QlDPFsNaPMvF7cUZwn9Wt53f', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzRSRmhhMVFqb3dmNzRjeVpsdnpWVldxS1FYOEdIREJQNzZXaWphcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611429)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'V8kpPXu9lKGWR3GuFhd9ljfHlFEITND9l1agXx63', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1phZ003VUtDUXB4OW94bXlvVVhQeTZQSlM1bDVDajZERllaa3lVUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612927)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Vf9LRhKMRJBbg58qqTXeMnjLeHdok02YD6At7kpp', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWJCVjJUbnMwZlh5RHZsWldhU2lmZVdzQ3hPOTVOSlZPVUh3c3lOaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610605)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'VFnZEq4Jw9UIyus6jxhZHMJaFHIcVSqhaVYy5qsH', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDBVYVNLcmFJRklzdXFtMlE0MFc0YzJHSUFJcm14akYzS21zTm5RYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615552)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'vGOnAE6u6t4O7CBCHL6PWMcWQ66WCb7HaYH78mUR', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUEliNUtMM2NrRk5NVEZybDVzUTc1bHlucDVIVU96aFU2OFZVcjVzcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615400)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'viPdFEL1I9xf08joWWUnfJNal1oNV0TVcBqruCBP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUswa3BZdXk5aG1SbXJqdFNnbnhhSWo0ODBLZ1I0VHl5ZVZrSE5CQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609230)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'VItU5X4DOrreduSkFDyQ3rbSICVaqKVsOeEkyaWZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFozeUhzWjdpZlh6WUNxclVvZVJFUmhiZUVLdmx0NFVwUThKWVVMTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614912)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'vpSlAD6k3rk5rZ5aLh3oOZ5F9TbTjy93RxD3ePRi', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmkzN2Z3WTM0MTZLZGpKdzNsQ0NkMDJLb1dIeHp0ZXFXaTVGc2I3TyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613812)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'vrhrq6neOccVZTAlJnBk8pwad1tgDcSr2nPR2AMF', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWFtWkJSdTFicTFtZ3lHWDBVRHNzU0RZVGdSdGdUV3ZPeVYzTjk3aSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611918)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'VS6V8a5p1f8glHNuibCSYcGyE6ZVWgUmjpRngoa2', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVh1eFVNSWxtNTdIMnlEQ1JSOXNDbVpPYVB5c2thc2xFS2hDeWNVTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615186)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'VsjtuOXXqykmmuZtn99shYCdqEmTLSTSFdGOlnG1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3ZFaTd6eWJpVE5HQ2NmYmptN1RYTTdCY3ozUUJMVlhTSzA1MEpHNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609413)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'VSLjo64PBUXnmV9Ap3N34tAPk1MCf3zzyOkoVPFh', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3pDSWdSSU9xVUp4cFFDT3owZTJOaDEyMjEzOUxEcTNrZGxPZXl3byI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614331)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'VSPloKDi5ol6myI8UTzNC33Lga7UMYjw3HLPB0n4', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnpTc010VHdGb3NWNjlLbFc4RGtNbTN3UGdlb3FOZ0dySWZaZWpKbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613843)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'vTH7Cg8s4hjmMl1V6JCZ9ZlaCMc9XjcoRF33ahYr', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3lTRnlTbE5ZUklvd3BmbVk3UDhRcWx5eG0wY2ViV1NVcTRlZDlrNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611887)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'w7Y2A44YDRGXovPChGTAe9egyp7I1dwlhVatl9Vq', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHZMcFoyYWVRaWwwT1ZSRjI2SkJsczgzalF3Y2RsYzlPTWdVTnJvbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609902)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'wBwSrY3CASf05V0LjOSvdP1tftXWUzonOfC7O26w', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXpFTzlsS3gyMG01dFliZ2h2Yjd1RjliVGVNdE5qVW8yS2RLQkx2ZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615217)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'wdeeQ5BQH0S59hpcAamypIJEZqouDbc1z2YMX7CH', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUhPbEs3VzU1ZHg1Q2txYTNXV2FwV0JpRURMaUQ2N2xEeU5aandNViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609291)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Wdf0W9i6klbw0u5WSvX251DBl2GL8SW7SWLJ6J5O', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkVQVlFtTkFPRE5QMDlaajRVOEI3Vmd1TjV2QjN0VVozRFNQY2FTSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611673)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'wGBIEI0oVKD9fFdCtUp674gNe4H9ntznsJjzpkCn', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjFKeTA4d2Y5QXlpRUlIY2k5U2FaYkhZeVFQRGx0U0w4UTZXWnRCMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611124)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'WIDG6inwJYQ2xcfQv9K7UoVIgvzk1h0vepBkSoD1', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEpwZ3JBYWkyQ2VrYU5sZ3J0cXhXejFRVllQUVAxRElLNXBtVFBVWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613721)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'WM92QagwT84UQIct6Z9tDXQBtuDhJuwdybep7M4M', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ3Fpdm9mZEllZEJrQ21Kd09Wb2Q0Z0dtYzR5TVBRbUNCSmp4UEdrciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611521)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'WmAntRYNTH3fqlBBvXMNEABDSeOhiIhw8n1Pc3sl', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVlEwUThjeVpxSklnbU9yTVgwcGF4eTZLTFhFdEFEQ2pGaERVaG1CZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797615064)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'WNaec8ki3upw6ZDqqGx2qau6PRyMpDO0WP3zseAj', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWxaUzlTUWgwbUhQR3FFMG9rUHRRUnhFTGs4WEJxb29GY3Q3bms3WCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608589)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'WOT3BQ4psc7ZxQTLVK17eEzusvrHsuDfCLjhqnU8', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWxXcndWSU5WbnZ4M2FOTGtKb1hocWk3UFJuVzRXNlViVWdxem1nZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614423)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Wx2I8KrpYxiPc34UJYDqhSD6r9OAiySXOn2iYhFV', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzc1SkZXaXdYTHNXWW9HamN3S0MwcmJsb1cwNUx5Y3dzVTc2ZkxXdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613935)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'X1o2oBu00Mjf9YTAYIulMedF8z1kny4TFboV2Slh', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHpDQ3ZVZkdCSmtka2ZOZWFNZTZtZEl0QWVOVXRzT2VNeFZibW9lSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614851)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'XBQsyPZgUpNAIbz2cHWBuaBFEPQ7MvynikgiEAHm', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzloSFJzcHlmeTB4U2FiTnY4Qmtua2JRdkFnWUI3RFRvUXM0clZBaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612285)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'XClGInZrAWtRyLKBm1PuE4fNKqK5rzZiQ1AIqyW3', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVI4RFJZTEozSHBQOUNFQ3ZsbXRoOUYzR2FZUlZJQmhiSFJZS25OWSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612163)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'XJzkcq1ORiJmCf2ICBaYiox4uOa3iGqQq7eRLuJs', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZUcxamhpUnJ6UGRVMVVUY0hwa1hNSFZiQlFBdWo5b09sWHFtYWp2aSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609963)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'XNAdKg5s4ZqmjdNWbRU10HRbKITO0y6Y7AagJW7I', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzUydXFSNzBKcGl5dktndkhIYTJZQWs0b2M4WGFYSnh0eEliT2R5SiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612835)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'xOu3BSCJ10WcjwPlagjLlnjfX9pLBT8waKENJlkP', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3JYNWlkZHViVXJzRGVvNFJydE5ueFU0WkVWS2pvc3dhdk5jMkdKOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610238)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'xpy418f5rdtjoeLtY1rKdn1i6u5pCqAn8sgaMFy3', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3VFTFpCdm11Ym9pVUF5V1dwdXpMVm1UcDJVSXV4YWhsSlBoMGJ6MiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797608711)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'xsSJf4R0MT5ETyvj0AD5arEGNeoOFkB1eKJVa8qi', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoianZCNTZLRTY2aG1ya0tLZ0VNQmlUd2xMSm4zNXg1Z2kyWW43VEdzcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613263)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'XUwOOuyaXozxdnn5CmKup7CiuLucK0e0hLZRqYVS', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkVEUndBYmVIMzh2Wjl2bnVReGg1Uzd3MG5QakpkdjNkdTdWM2VFSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797610024)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'xZ7vHVmwsniDg6xC06rSzdvrsr6715UrwStz7FZG', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3RLZXNqZFhTTmVmMVlidjl0Y09adjAzVnA1M21SMTZEb0ZTalJtbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611765)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'y2HxUh4j80ouu0E2bGFQiskZOMrIvxl6ZSs3ZMIU', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWU5WDZTdGxWTTNNOEdyMHZYTlNWT1N2RnZZQ2F2dDhGbkk4SWFVOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612285)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Y7cJobHIxw34akwXwI4dLgxh8ZvNCRXsYhmal260', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3NCenNtdGU3cGE3d3FSZlVrNHBVMlNDTVduZ011S3A5cGpmM3p6QiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611491)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ybguOzJMTB3ZdzilHMFoYY2vjDpIe2VEqLQpf8wC', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiV1kyNVh2M2FXaXpNczVCb2dwSTZ6Q1FXZVgxOW1JQlJXNEJ3RE5MeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797612623)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'YBUy2QCQQY0HyVp2ff7eYcMJeQmT5CGCnZWR2vLT', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicERvUDRwbnpLNGU5VVhHZ2cwZ0NHS3ZmWFJ4azNoOUY1WU4xTDNMRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615125)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ye6svBCKxzjVDemkTIwhxlJZiDm1eSKL9PWBU5iB', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGswaExJY3dYMHVUMEJjSERJdGhUbk4wVmxRUzVRb1JCQ0VXOW1rayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797613201)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'yIJ9bkiTErV4ab1GBk6btLVwuEeF2iptA7ArjGxj', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2hDSzRGbnByNlBtOGV0V2VZRHFuSlNqNlZGNEw4WE1lMVlwY2ZqOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797610819)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'YipOBs6RCX6QvcNRc4ynQ23wFLpjHPeJWH1E4fTM', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVpUQmdyZkk2aU9HRlNUVkluUEk4YzBJYklrQTV2bU5WUzVhdWUxdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615674)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'yjVEZllBUybpRJNwtfmdLAZAUV8aYoBRJWVVabJc', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1dFUms1dHUxd0RaMGR6NFR1bnlJNHBDd0pwTWE5Mk5Xd0xsOTh2USI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797609413)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'YQMjMKF3QmTUP5iZEoJTb4ISATkN7fQqGM8zYdAm', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzE2eGRzZUFYTXhqNlM3U1U0NlNBWElkSllRMGlyc3N4aUlKQjFXeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611063)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'yRVXvkgpRygw4PBcdurwDMT9szVaUoWgo2ZVTw7z', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzVUdFJPQWtpMHJZd2xiZ3JnazRiZU1WVDA3YWFoMmZISjNwSm5vVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797609505)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ySi7IH6xPyksvvxoGaEEqkM5El3Un4pQR7i650a8', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHp5OUl1M2NPVUdrQ0hPRzc2d2NyeVJuYkZwU0hQakF0ZUt5eUdQOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615308)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'Yvy7ldJ0vYmLxnsuYNvcIOvyHAxBfn18C6ol6LLR', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZFZKVEdBSUxIeTJvZkYzNlA4RFk3bHFTc1c0WEJIQ1Fnem1UT3BzbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611368)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'z8fX6Fbm0uQ7XshzrawJjdQm7qR7wfy1TYBc1YN5', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0Q1Nm4xNko0Um9uVFQwbk0xQlBWUkVrVVc1cERERDdoZlg3cnh6MCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797614881)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'z9G0CIJ3tKTlJyL4C8riRXuw5QeQOezWC1GbzO0M', 2, N'127.0.0.1', N'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248', N'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZmFDTG5uUDJya1BvZG40VDFDNHBBWjExazQ5dlhFcGJOdmJPSTF4OCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWNvcmRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1NToibG9naW5fZW1wbG95ZWVfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO30=', 1797613548)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ze7JNr7T4PiYOQDZ5gMpKSELvkPJvOhtEfaWzVnI', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoieERON0I1THJiOExFWERUcE1NRXVDaEswUUZ6UXVROE9FM0R0SExxSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797612743)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ZEyawVsIkvCPYQvmH6cJixm9MBzJTrpcMeG8GSD7', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlhUWjNidjdKVEw3ZUZxcTVGVDhCY0FFY1lXNGdGMDNqMU9ZYmlXTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797614728)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'zmPLpTaUlok2wons1iTn2mqPULuCJnIZtWnN7gAS', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2pvb3I4VlFDMkoxVURWNzE5TDR6NFpEOGs3OVlzd1dYd0VFY1pVRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797615034)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'zns9lP6zf6OIfGT5gFWRcxOFSNOuv4nemXWKM07H', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjRqa292a01YVjZ0RTBZNWl3ZnZwckRqZ1RqOXNlMlA4cFNKM21QTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611796)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'zUpLOTDh5WUr1cwQC3WROgv3h1lrLzfIUKnHtNia', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHRnQkdDQXk2ZjhEQjJWVEd6VVZ2dzlGdTFjcEdrbk40QVc4YkNiUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797613476)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'ZYvS5fizuGjX83JZQvLMqo1rRizE3D67k9ZiuJFZ', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoicEdkT2VaQVJWSXFIaGg3ZXpITjRrZnpGRUVCSjN6b1VPcVVpUGdwZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797611246)
INSERT [dbo].[sessions] ([id], [user_id], [ip_address], [user_agent], [payload], [last_activity]) VALUES (N'zZraW0LXVWSgSqNj7Iy1H3riF81uzF81JNNBHTHj', NULL, N'127.0.0.1', N'opencode/latest/2.4.5/cli', N'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3VXaEY2UloxaE1YZGFUdFB1aThvWm1CSWZUTk83Rk1OaXJVWUtQRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbi1wYWdlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797612163)
GO
SET IDENTITY_INSERT [dbo].[setting_companies] ON 

INSERT [dbo].[setting_companies] ([id], [code], [code_employee], [view_logs_logins], [supplements_requests], [subscription_requests], [add_employees], [subscription_application_form], [created_at], [updated_at]) VALUES (1, N'100000001', N'1469301573', 1, 1, 1, 1, 1, CAST(N'2026-12-20T11:31:23.597' AS DateTime), CAST(N'2026-12-20T11:31:23.597' AS DateTime))
SET IDENTITY_INSERT [dbo].[setting_companies] OFF
GO
SET IDENTITY_INSERT [dbo].[setting_employees] ON 

INSERT [dbo].[setting_employees] ([id], [code], [code_employee], [class_reminders], [login_alerts], [created_at], [updated_at]) VALUES (1, N'893205739', N'1469301573', 1, 0, CAST(N'2025-10-03T11:19:14.677' AS DateTime), CAST(N'2025-10-03T11:19:14.677' AS DateTime))
INSERT [dbo].[setting_employees] ([id], [code], [code_employee], [class_reminders], [login_alerts], [created_at], [updated_at]) VALUES (2, N'861411349', N'1945630573', 1, 0, CAST(N'2026-08-07T14:19:42.780' AS DateTime), CAST(N'2026-08-07T14:19:42.780' AS DateTime))
INSERT [dbo].[setting_employees] ([id], [code], [code_employee], [class_reminders], [login_alerts], [created_at], [updated_at]) VALUES (3, N'243795972', N'415879046', 1, 0, CAST(N'2026-09-18T19:11:30.987' AS DateTime), CAST(N'2026-09-18T19:11:30.987' AS DateTime))
SET IDENTITY_INSERT [dbo].[setting_employees] OFF
GO
SET IDENTITY_INSERT [dbo].[snacks] ON 

INSERT [dbo].[snacks] ([id], [code], [name], [amount], [created_at], [updated_at]) VALUES (2, N'1458766887', N'waters', N'15', CAST(N'2025-10-08T16:10:54.173' AS DateTime), CAST(N'2025-10-08T16:10:54.173' AS DateTime))
SET IDENTITY_INSERT [dbo].[snacks] OFF
GO
SET IDENTITY_INSERT [dbo].[supplements] ON 

INSERT [dbo].[supplements] ([id], [code], [name], [description], [img], [amount], [created_at], [updated_at], [discount]) VALUES (21, N'47299193', N'Whey protein', N'Whey protein is the ideal choice for supporting muscle growth and accelerating recovery after exercise. It combines high quality and rapid absorption, making it the number one choice for athletes. It helps you achieve your goals faster and more efficiently, with a delicious taste and a unique experience.', N'2025-10-8_12-31_AM.jpg', N'1500', CAST(N'2025-10-08T00:31:15.497' AS DateTime), CAST(N'2025-10-08T16:48:05.257' AS DateTime), N'1000')
INSERT [dbo].[supplements] ([id], [code], [name], [description], [img], [amount], [created_at], [updated_at], [discount]) VALUES (23, N'1739744506', N'ISO ADD', N'A sack of ISO Add protein delivers high-quality whey isolate formulated for rapid absorption and lean muscle support. Its smooth mixability and mild flavor make it perfect for post-workout recovery and convenient daily supplementation.', N'2025-10-8_12-38_AM.jpg', N'1500', CAST(N'2025-10-08T00:38:13.520' AS DateTime), CAST(N'2025-10-08T16:48:44.687' AS DateTime), N'1000')
INSERT [dbo].[supplements] ([id], [code], [name], [description], [img], [amount], [created_at], [updated_at], [discount]) VALUES (24, N'1520393376', N'Whey protein ISO', N'A sack of ISO Add protein delivers high-quality whey isolate formulated for rapid absorption and lean muscle support. Its smooth mixability and mild flavor make it perfect for post-workout recovery and convenient daily supplementation.', N'2025-11-12_2-11_PM.jpg', N'1500', CAST(N'2025-10-08T00:38:42.187' AS DateTime), CAST(N'2025-11-12T14:11:07.890' AS DateTime), N'1000')
INSERT [dbo].[supplements] ([id], [code], [name], [description], [img], [amount], [created_at], [updated_at], [discount]) VALUES (25, N'1627129830', N'IntraPro', N'A tub of IntraPro provides an intra-workout blend to sustain energy and support endurance during training. It combines BCAAs, fast-absorbing carbs and electrolytes for hydration and focus, mixing easily for continued performance.', N'2025-10-8_12-39_AM.jpg', N'1500', CAST(N'2025-10-08T00:39:50.313' AS DateTime), CAST(N'2025-10-22T10:55:50.567' AS DateTime), N'2000')
INSERT [dbo].[supplements] ([id], [code], [name], [description], [img], [amount], [created_at], [updated_at], [discount]) VALUES (26, N'1205345473', N'Total War', N'Total War blends turn-based empire management with real-time tactical battles, letting players build economies and diplomacy on the campaign map, then command large-scale, cinematic fights. It’s praised for its historical depth, strategic variety, and satisfying mix of planning and battlefield action.', N'2025-10-8_12-40_AM.jpg', N'1500', CAST(N'2025-10-08T00:40:16.597' AS DateTime), CAST(N'2025-10-08T16:50:26.137' AS DateTime), N'1000')
INSERT [dbo].[supplements] ([id], [code], [name], [description], [img], [amount], [created_at], [updated_at], [discount]) VALUES (28, N'642692012', N'creatine', N'Create a system to supply the analysis number in the month', N'2025-11-12_3-03_PM.jpg', N'1850', CAST(N'2025-11-12T15:03:06.237' AS DateTime), CAST(N'2025-11-12T15:03:06.237' AS DateTime), NULL)
SET IDENTITY_INSERT [dbo].[supplements] OFF
GO
SET IDENTITY_INSERT [dbo].[systems] ON 

INSERT [dbo].[systems] ([id], [code], [name], [code_features], [defult], [amount], [duration], [created_at], [updated_at]) VALUES (1, N'1243575061', N'easy', N'922373129', N'false', N'200', N'1', CAST(N'2025-09-25T11:04:34.383' AS DateTime), CAST(N'2025-09-25T11:04:34.383' AS DateTime))
INSERT [dbo].[systems] ([id], [code], [name], [code_features], [defult], [amount], [duration], [created_at], [updated_at]) VALUES (2, N'1152523311', N'pro', N'615755129', N'false', N'1000', N'2', CAST(N'2025-09-25T11:05:18.017' AS DateTime), CAST(N'2025-10-22T11:15:33.453' AS DateTime))
INSERT [dbo].[systems] ([id], [code], [name], [code_features], [defult], [amount], [duration], [created_at], [updated_at]) VALUES (3, N'1271509912', N'middle', N'181880192', N'false', N'200', N'1', CAST(N'2025-09-25T11:05:54.313' AS DateTime), CAST(N'2025-09-25T11:05:54.313' AS DateTime))
INSERT [dbo].[systems] ([id], [code], [name], [code_features], [defult], [amount], [duration], [created_at], [updated_at]) VALUES (4, N'1731733576', N'plain', N'382887379', N'true', N'25', N'1', CAST(N'2025-09-25T11:08:13.047' AS DateTime), CAST(N'2025-09-25T11:08:13.047' AS DateTime))
SET IDENTITY_INSERT [dbo].[systems] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [activities_code_attachments_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [activities_code_attachments_unique] ON [dbo].[activities]
(
	[code_attachments] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [activities_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [activities_code_unique] ON [dbo].[activities]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [attendance_sessions_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [attendance_sessions_code_client_index] ON [dbo].[attendance_sessions]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [attendance_sessions_entrance_at_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [attendance_sessions_entrance_at_index] ON [dbo].[attendance_sessions]
(
	[entrance_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [attendance_sessions_status_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [attendance_sessions_status_index] ON [dbo].[attendance_sessions]
(
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [client_goals_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [client_goals_code_client_index] ON [dbo].[client_goals]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [client_goals_code_coach_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [client_goals_code_coach_index] ON [dbo].[client_goals]
(
	[code_coach] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [client_qr_codes_barcode_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [client_qr_codes_barcode_index] ON [dbo].[client_qr_codes]
(
	[barcode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [client_qr_codes_barcode_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [client_qr_codes_barcode_unique] ON [dbo].[client_qr_codes]
(
	[barcode] ASC
)
WHERE ([barcode] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [client_qr_codes_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [client_qr_codes_code_client_index] ON [dbo].[client_qr_codes]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [client_qr_codes_purpose_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [client_qr_codes_purpose_index] ON [dbo].[client_qr_codes]
(
	[purpose] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [client_qr_codes_status_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [client_qr_codes_status_index] ON [dbo].[client_qr_codes]
(
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [client_qr_codes_token_hash_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [client_qr_codes_token_hash_unique] ON [dbo].[client_qr_codes]
(
	[token_hash] ASC
)
WHERE ([token_hash] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [clients_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [clients_code_unique] ON [dbo].[clients]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [coach_assignments_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [coach_assignments_code_client_index] ON [dbo].[coach_assignments]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [coach_assignments_code_coach_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [coach_assignments_code_coach_index] ON [dbo].[coach_assignments]
(
	[code_coach] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [coach_assignments_requested_at_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [coach_assignments_requested_at_index] ON [dbo].[coach_assignments]
(
	[requested_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [coach_assignments_status_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [coach_assignments_status_index] ON [dbo].[coach_assignments]
(
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [coach_notes_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [coach_notes_code_client_index] ON [dbo].[coach_notes]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [coach_notes_code_coach_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [coach_notes_code_coach_index] ON [dbo].[coach_notes]
(
	[code_coach] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [coach_profiles_code_employee_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [coach_profiles_code_employee_unique] ON [dbo].[coach_profiles]
(
	[code_employee] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [diet_plan_items_diet_plan_meal_id_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [diet_plan_items_diet_plan_meal_id_index] ON [dbo].[diet_plan_items]
(
	[diet_plan_meal_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [diet_plan_meals_diet_plan_id_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [diet_plan_meals_diet_plan_id_index] ON [dbo].[diet_plan_meals]
(
	[diet_plan_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [diet_plans_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [diet_plans_code_client_index] ON [dbo].[diet_plans]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [diet_plans_code_coach_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [diet_plans_code_coach_index] ON [dbo].[diet_plans]
(
	[code_coach] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [diet_plans_status_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [diet_plans_status_index] ON [dbo].[diet_plans]
(
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [employees_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [employees_code_unique] ON [dbo].[employees]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [failed_jobs_uuid_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [failed_jobs_uuid_unique] ON [dbo].[failed_jobs]
(
	[uuid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [imports_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [imports_code_unique] ON [dbo].[imports]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [inbody_measurements_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [inbody_measurements_code_client_index] ON [dbo].[inbody_measurements]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [inbody_measurements_measured_at_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [inbody_measurements_measured_at_index] ON [dbo].[inbody_measurements]
(
	[measured_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [income_statements_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [income_statements_code_unique] ON [dbo].[income_statements]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [income_statements_state_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [income_statements_state_index] ON [dbo].[income_statements]
(
	[state] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [income_statements_type_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [income_statements_type_index] ON [dbo].[income_statements]
(
	[type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [jobs_queue_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [jobs_queue_index] ON [dbo].[jobs]
(
	[queue] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [lineages_name_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [lineages_name_index] ON [dbo].[lineages]
(
	[name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [memberships_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [memberships_code_client_index] ON [dbo].[memberships]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [memberships_ends_at_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [memberships_ends_at_index] ON [dbo].[memberships]
(
	[ends_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [memberships_status_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [memberships_status_index] ON [dbo].[memberships]
(
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [notifications_code_client_read_at_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [notifications_code_client_read_at_index] ON [dbo].[notifications]
(
	[code_client] ASC,
	[read_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [notifications_code_client_type_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [notifications_code_client_type_index] ON [dbo].[notifications]
(
	[code_client] ASC,
	[type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [notifications_code_employee_read_at_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [notifications_code_employee_read_at_index] ON [dbo].[notifications]
(
	[code_employee] ASC,
	[read_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [notifications_code_employee_type_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [notifications_code_employee_type_index] ON [dbo].[notifications]
(
	[code_employee] ASC,
	[type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [notifications_type_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [notifications_type_index] ON [dbo].[notifications]
(
	[type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [payments_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [payments_code_unique] ON [dbo].[payments]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [qr_scan_logs_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [qr_scan_logs_code_client_index] ON [dbo].[qr_scan_logs]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [qr_scan_logs_qr_code_id_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [qr_scan_logs_qr_code_id_index] ON [dbo].[qr_scan_logs]
(
	[qr_code_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [qr_scan_logs_scanned_at_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [qr_scan_logs_scanned_at_index] ON [dbo].[qr_scan_logs]
(
	[scanned_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [qr_scan_logs_success_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [qr_scan_logs_success_index] ON [dbo].[qr_scan_logs]
(
	[success] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [records_state_created_at_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [records_state_created_at_index] ON [dbo].[records]
(
	[state] ASC,
	[created_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [requests_payments_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [requests_payments_code_unique] ON [dbo].[requests_payments]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [sessions_last_activity_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [sessions_last_activity_index] ON [dbo].[sessions]
(
	[last_activity] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [sessions_user_id_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [sessions_user_id_index] ON [dbo].[sessions]
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [snacks_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [snacks_code_unique] ON [dbo].[snacks]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [supplements_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [supplements_code_unique] ON [dbo].[supplements]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [systems_code_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [systems_code_unique] ON [dbo].[systems]
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [users_email_unique]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [users_email_unique] ON [dbo].[users]
(
	[email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [workout_plan_days_workout_plan_id_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [workout_plan_days_workout_plan_id_index] ON [dbo].[workout_plan_days]
(
	[workout_plan_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [workout_plan_exercises_workout_plan_day_id_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [workout_plan_exercises_workout_plan_day_id_index] ON [dbo].[workout_plan_exercises]
(
	[workout_plan_day_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [workout_plans_code_client_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [workout_plans_code_client_index] ON [dbo].[workout_plans]
(
	[code_client] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [workout_plans_code_coach_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [workout_plans_code_coach_index] ON [dbo].[workout_plans]
(
	[code_coach] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [workout_plans_status_index]    Script Date: 12/23/2026 10:56:31 PM ******/
CREATE NONCLUSTERED INDEX [workout_plans_status_index] ON [dbo].[workout_plans]
(
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[attendance_sessions] ADD  DEFAULT ('open') FOR [status]
GO
ALTER TABLE [dbo].[client_goals] ADD  DEFAULT ('active') FOR [status]
GO
ALTER TABLE [dbo].[client_qr_codes] ADD  DEFAULT ('1') FOR [token_version]
GO
ALTER TABLE [dbo].[client_qr_codes] ADD  DEFAULT ('client_identity') FOR [purpose]
GO
ALTER TABLE [dbo].[client_qr_codes] ADD  DEFAULT ('active') FOR [status]
GO
ALTER TABLE [dbo].[client_qr_codes] ADD  DEFAULT ('0') FOR [scan_count]
GO
ALTER TABLE [dbo].[clients] ADD  DEFAULT ('client') FOR [state]
GO
ALTER TABLE [dbo].[clients] ADD  DEFAULT ('false') FOR [documentation]
GO
ALTER TABLE [dbo].[coach_assignments] ADD  DEFAULT ('client') FOR [requested_by_type]
GO
ALTER TABLE [dbo].[coach_assignments] ADD  DEFAULT ('client_to_coach') FOR [direction]
GO
ALTER TABLE [dbo].[coach_assignments] ADD  DEFAULT ('pending') FOR [status]
GO
ALTER TABLE [dbo].[coach_notes] ADD  DEFAULT ('private_to_coach') FOR [visibility]
GO
ALTER TABLE [dbo].[coach_profiles] ADD  DEFAULT ('10') FOR [max_active_clients]
GO
ALTER TABLE [dbo].[coach_profiles] ADD  DEFAULT ('1') FOR [is_active]
GO
ALTER TABLE [dbo].[diet_plan_items] ADD  DEFAULT ('0') FOR [position]
GO
ALTER TABLE [dbo].[diet_plan_meals] ADD  DEFAULT ('0') FOR [position]
GO
ALTER TABLE [dbo].[diet_plans] ADD  DEFAULT ('1') FOR [version]
GO
ALTER TABLE [dbo].[diet_plans] ADD  DEFAULT ('active') FOR [status]
GO
ALTER TABLE [dbo].[employees] ADD  DEFAULT ('false') FOR [documentation]
GO
ALTER TABLE [dbo].[failed_jobs] ADD  DEFAULT (getdate()) FOR [failed_at]
GO
ALTER TABLE [dbo].[memberships] ADD  DEFAULT ('pending') FOR [status]
GO
ALTER TABLE [dbo].[memberships] ADD  DEFAULT ('0') FOR [amount]
GO
ALTER TABLE [dbo].[memberships] ADD  DEFAULT ('0') FOR [paid]
GO
ALTER TABLE [dbo].[qr_scan_logs] ADD  DEFAULT ('0') FOR [success]
GO
ALTER TABLE [dbo].[setting_clients] ADD  DEFAULT ('0') FOR [class_reminders]
GO
ALTER TABLE [dbo].[setting_clients] ADD  DEFAULT ('0') FOR [payment_date]
GO
ALTER TABLE [dbo].[setting_clients] ADD  DEFAULT ('0') FOR [promotions]
GO
ALTER TABLE [dbo].[setting_companies] ADD  DEFAULT ('1') FOR [view_logs_logins]
GO
ALTER TABLE [dbo].[setting_companies] ADD  DEFAULT ('1') FOR [supplements_requests]
GO
ALTER TABLE [dbo].[setting_companies] ADD  DEFAULT ('1') FOR [subscription_requests]
GO
ALTER TABLE [dbo].[setting_companies] ADD  DEFAULT ('0') FOR [add_employees]
GO
ALTER TABLE [dbo].[setting_companies] ADD  DEFAULT ('1') FOR [subscription_application_form]
GO
ALTER TABLE [dbo].[setting_employees] ADD  DEFAULT ('0') FOR [class_reminders]
GO
ALTER TABLE [dbo].[setting_employees] ADD  DEFAULT ('0') FOR [login_alerts]
GO
ALTER TABLE [dbo].[workout_plan_days] ADD  DEFAULT ('0') FOR [position]
GO
ALTER TABLE [dbo].[workout_plan_exercises] ADD  DEFAULT ('0') FOR [position]
GO
ALTER TABLE [dbo].[workout_plans] ADD  DEFAULT ('1') FOR [version]
GO
ALTER TABLE [dbo].[workout_plans] ADD  DEFAULT ('active') FOR [status]
GO
ALTER TABLE [dbo].[activities]  WITH CHECK ADD  CONSTRAINT [activities_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[activities] CHECK CONSTRAINT [activities_code_client_foreign]
GO
ALTER TABLE [dbo].[activities]  WITH CHECK ADD  CONSTRAINT [activities_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[activities] CHECK CONSTRAINT [activities_code_employee_foreign]
GO
ALTER TABLE [dbo].[activity_attachments]  WITH CHECK ADD  CONSTRAINT [activity_attachments_code_foreign] FOREIGN KEY([code])
REFERENCES [dbo].[activity_elements] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[activity_attachments] CHECK CONSTRAINT [activity_attachments_code_foreign]
GO
ALTER TABLE [dbo].[activity_elements]  WITH CHECK ADD  CONSTRAINT [activity_elements_code_activities_foreign] FOREIGN KEY([code_activities])
REFERENCES [dbo].[activities] ([code_attachments])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[activity_elements] CHECK CONSTRAINT [activity_elements_code_activities_foreign]
GO
ALTER TABLE [dbo].[attendance_sessions]  WITH CHECK ADD  CONSTRAINT [attendance_sessions_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[attendance_sessions] CHECK CONSTRAINT [attendance_sessions_code_client_foreign]
GO
ALTER TABLE [dbo].[cardios]  WITH CHECK ADD  CONSTRAINT [cardios_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[cardios] CHECK CONSTRAINT [cardios_code_client_foreign]
GO
ALTER TABLE [dbo].[client_goals]  WITH CHECK ADD  CONSTRAINT [client_goals_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[client_goals] CHECK CONSTRAINT [client_goals_code_client_foreign]
GO
ALTER TABLE [dbo].[client_goals]  WITH CHECK ADD  CONSTRAINT [client_goals_code_coach_foreign] FOREIGN KEY([code_coach])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[client_goals] CHECK CONSTRAINT [client_goals_code_coach_foreign]
GO
ALTER TABLE [dbo].[client_qr_codes]  WITH CHECK ADD  CONSTRAINT [client_qr_codes_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[client_qr_codes] CHECK CONSTRAINT [client_qr_codes_code_client_foreign]
GO
ALTER TABLE [dbo].[coach_assignments]  WITH CHECK ADD  CONSTRAINT [coach_assignments_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[coach_assignments] CHECK CONSTRAINT [coach_assignments_code_client_foreign]
GO
ALTER TABLE [dbo].[coach_assignments]  WITH CHECK ADD  CONSTRAINT [coach_assignments_code_coach_foreign] FOREIGN KEY([code_coach])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[coach_assignments] CHECK CONSTRAINT [coach_assignments_code_coach_foreign]
GO
ALTER TABLE [dbo].[coach_notes]  WITH CHECK ADD  CONSTRAINT [coach_notes_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[coach_notes] CHECK CONSTRAINT [coach_notes_code_client_foreign]
GO
ALTER TABLE [dbo].[coach_notes]  WITH CHECK ADD  CONSTRAINT [coach_notes_code_coach_foreign] FOREIGN KEY([code_coach])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[coach_notes] CHECK CONSTRAINT [coach_notes_code_coach_foreign]
GO
ALTER TABLE [dbo].[coach_profiles]  WITH CHECK ADD  CONSTRAINT [coach_profiles_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[coach_profiles] CHECK CONSTRAINT [coach_profiles_code_employee_foreign]
GO
ALTER TABLE [dbo].[customer_requests]  WITH CHECK ADD  CONSTRAINT [customer_requests_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
GO
ALTER TABLE [dbo].[customer_requests] CHECK CONSTRAINT [customer_requests_code_client_foreign]
GO
ALTER TABLE [dbo].[customer_requests]  WITH CHECK ADD  CONSTRAINT [customer_requests_code_payment_foreign] FOREIGN KEY([code_payment])
REFERENCES [dbo].[payments] ([code])
GO
ALTER TABLE [dbo].[customer_requests] CHECK CONSTRAINT [customer_requests_code_payment_foreign]
GO
ALTER TABLE [dbo].[diet_plan_items]  WITH CHECK ADD  CONSTRAINT [diet_plan_items_diet_plan_meal_id_foreign] FOREIGN KEY([diet_plan_meal_id])
REFERENCES [dbo].[diet_plan_meals] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[diet_plan_items] CHECK CONSTRAINT [diet_plan_items_diet_plan_meal_id_foreign]
GO
ALTER TABLE [dbo].[diet_plan_meals]  WITH CHECK ADD  CONSTRAINT [diet_plan_meals_diet_plan_id_foreign] FOREIGN KEY([diet_plan_id])
REFERENCES [dbo].[diet_plans] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[diet_plan_meals] CHECK CONSTRAINT [diet_plan_meals_diet_plan_id_foreign]
GO
ALTER TABLE [dbo].[diet_plans]  WITH CHECK ADD  CONSTRAINT [diet_plans_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[diet_plans] CHECK CONSTRAINT [diet_plans_code_client_foreign]
GO
ALTER TABLE [dbo].[diet_plans]  WITH CHECK ADD  CONSTRAINT [diet_plans_code_coach_foreign] FOREIGN KEY([code_coach])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[diet_plans] CHECK CONSTRAINT [diet_plans_code_coach_foreign]
GO
ALTER TABLE [dbo].[feature_systems]  WITH CHECK ADD  CONSTRAINT [feature_systems_code_system_foreign] FOREIGN KEY([code_system])
REFERENCES [dbo].[systems] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[feature_systems] CHECK CONSTRAINT [feature_systems_code_system_foreign]
GO
ALTER TABLE [dbo].[histories]  WITH CHECK ADD  CONSTRAINT [histories_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
GO
ALTER TABLE [dbo].[histories] CHECK CONSTRAINT [histories_code_client_foreign]
GO
ALTER TABLE [dbo].[histories]  WITH CHECK ADD  CONSTRAINT [histories_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
GO
ALTER TABLE [dbo].[histories] CHECK CONSTRAINT [histories_code_employee_foreign]
GO
ALTER TABLE [dbo].[img_in_bodies]  WITH CHECK ADD  CONSTRAINT [img_in_bodies_code_foreign] FOREIGN KEY([code])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[img_in_bodies] CHECK CONSTRAINT [img_in_bodies_code_foreign]
GO
ALTER TABLE [dbo].[imports]  WITH CHECK ADD  CONSTRAINT [imports_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
GO
ALTER TABLE [dbo].[imports] CHECK CONSTRAINT [imports_code_employee_foreign]
GO
ALTER TABLE [dbo].[imports]  WITH CHECK ADD  CONSTRAINT [imports_code_snaks_foreign] FOREIGN KEY([code_snaks])
REFERENCES [dbo].[snacks] ([code])
GO
ALTER TABLE [dbo].[imports] CHECK CONSTRAINT [imports_code_snaks_foreign]
GO
ALTER TABLE [dbo].[imports]  WITH CHECK ADD  CONSTRAINT [imports_code_supplements_foreign] FOREIGN KEY([code_supplements])
REFERENCES [dbo].[supplements] ([code])
GO
ALTER TABLE [dbo].[imports] CHECK CONSTRAINT [imports_code_supplements_foreign]
GO
ALTER TABLE [dbo].[inbody_measurements]  WITH CHECK ADD  CONSTRAINT [inbody_measurements_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[inbody_measurements] CHECK CONSTRAINT [inbody_measurements_code_client_foreign]
GO
ALTER TABLE [dbo].[lineage_in_bodies]  WITH CHECK ADD  CONSTRAINT [lineage_in_bodies_code_foreign] FOREIGN KEY([code])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[lineage_in_bodies] CHECK CONSTRAINT [lineage_in_bodies_code_foreign]
GO
ALTER TABLE [dbo].[lineages]  WITH CHECK ADD  CONSTRAINT [lineages_code_snacks_foreign] FOREIGN KEY([code_snacks])
REFERENCES [dbo].[snacks] ([code])
GO
ALTER TABLE [dbo].[lineages] CHECK CONSTRAINT [lineages_code_snacks_foreign]
GO
ALTER TABLE [dbo].[lineages]  WITH CHECK ADD  CONSTRAINT [lineages_code_supplements_foreign] FOREIGN KEY([code_supplements])
REFERENCES [dbo].[supplements] ([code])
GO
ALTER TABLE [dbo].[lineages] CHECK CONSTRAINT [lineages_code_supplements_foreign]
GO
ALTER TABLE [dbo].[lineages]  WITH CHECK ADD  CONSTRAINT [lineages_code_systems_foreign] FOREIGN KEY([code_systems])
REFERENCES [dbo].[systems] ([code])
GO
ALTER TABLE [dbo].[lineages] CHECK CONSTRAINT [lineages_code_systems_foreign]
GO
ALTER TABLE [dbo].[lineages]  WITH CHECK ADD  CONSTRAINT [lineages_incomestatement_foreign] FOREIGN KEY([IncomeStatement])
REFERENCES [dbo].[income_statements] ([code])
GO
ALTER TABLE [dbo].[lineages] CHECK CONSTRAINT [lineages_incomestatement_foreign]
GO
ALTER TABLE [dbo].[lineages]  WITH CHECK ADD  CONSTRAINT [lineages_inputs_foreign] FOREIGN KEY([inputs])
REFERENCES [dbo].[imports] ([code])
GO
ALTER TABLE [dbo].[lineages] CHECK CONSTRAINT [lineages_inputs_foreign]
GO
ALTER TABLE [dbo].[memberships]  WITH CHECK ADD  CONSTRAINT [memberships_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[memberships] CHECK CONSTRAINT [memberships_code_client_foreign]
GO
ALTER TABLE [dbo].[notifications]  WITH CHECK ADD  CONSTRAINT [notifications_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[notifications] CHECK CONSTRAINT [notifications_code_client_foreign]
GO
ALTER TABLE [dbo].[notifications]  WITH CHECK ADD  CONSTRAINT [notifications_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[notifications] CHECK CONSTRAINT [notifications_code_employee_foreign]
GO
ALTER TABLE [dbo].[notifications]  WITH CHECK ADD  CONSTRAINT [notifications_code_supplements_foreign] FOREIGN KEY([code_supplements])
REFERENCES [dbo].[supplements] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[notifications] CHECK CONSTRAINT [notifications_code_supplements_foreign]
GO
ALTER TABLE [dbo].[notifications]  WITH CHECK ADD  CONSTRAINT [notifications_code_systems_foreign] FOREIGN KEY([code_systems])
REFERENCES [dbo].[systems] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[notifications] CHECK CONSTRAINT [notifications_code_systems_foreign]
GO
ALTER TABLE [dbo].[payment_registries]  WITH CHECK ADD  CONSTRAINT [payment_registries_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
GO
ALTER TABLE [dbo].[payment_registries] CHECK CONSTRAINT [payment_registries_code_employee_foreign]
GO
ALTER TABLE [dbo].[payment_registries]  WITH CHECK ADD  CONSTRAINT [payment_registries_code_payments_foreign] FOREIGN KEY([code_payments])
REFERENCES [dbo].[payments] ([code])
GO
ALTER TABLE [dbo].[payment_registries] CHECK CONSTRAINT [payment_registries_code_payments_foreign]
GO
ALTER TABLE [dbo].[payments]  WITH CHECK ADD  CONSTRAINT [payments_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
GO
ALTER TABLE [dbo].[payments] CHECK CONSTRAINT [payments_code_client_foreign]
GO
ALTER TABLE [dbo].[payments]  WITH CHECK ADD  CONSTRAINT [payments_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
GO
ALTER TABLE [dbo].[payments] CHECK CONSTRAINT [payments_code_employee_foreign]
GO
ALTER TABLE [dbo].[payments]  WITH CHECK ADD  CONSTRAINT [payments_code_request_payment_foreign] FOREIGN KEY([code_request_payment])
REFERENCES [dbo].[requests_payments] ([code])
GO
ALTER TABLE [dbo].[payments] CHECK CONSTRAINT [payments_code_request_payment_foreign]
GO
ALTER TABLE [dbo].[payments]  WITH CHECK ADD  CONSTRAINT [payments_code_snacks_foreign] FOREIGN KEY([code_snacks])
REFERENCES [dbo].[snacks] ([code])
GO
ALTER TABLE [dbo].[payments] CHECK CONSTRAINT [payments_code_snacks_foreign]
GO
ALTER TABLE [dbo].[payments]  WITH CHECK ADD  CONSTRAINT [payments_code_supplements_foreign] FOREIGN KEY([code_supplements])
REFERENCES [dbo].[supplements] ([code])
GO
ALTER TABLE [dbo].[payments] CHECK CONSTRAINT [payments_code_supplements_foreign]
GO
ALTER TABLE [dbo].[payments]  WITH CHECK ADD  CONSTRAINT [payments_code_systems_foreign] FOREIGN KEY([code_systems])
REFERENCES [dbo].[systems] ([code])
GO
ALTER TABLE [dbo].[payments] CHECK CONSTRAINT [payments_code_systems_foreign]
GO
ALTER TABLE [dbo].[qr_scan_logs]  WITH CHECK ADD  CONSTRAINT [qr_scan_logs_qr_code_id_foreign] FOREIGN KEY([qr_code_id])
REFERENCES [dbo].[client_qr_codes] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[qr_scan_logs] CHECK CONSTRAINT [qr_scan_logs_qr_code_id_foreign]
GO
ALTER TABLE [dbo].[records]  WITH CHECK ADD  CONSTRAINT [records_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
GO
ALTER TABLE [dbo].[records] CHECK CONSTRAINT [records_code_client_foreign]
GO
ALTER TABLE [dbo].[records]  WITH CHECK ADD  CONSTRAINT [records_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
GO
ALTER TABLE [dbo].[records] CHECK CONSTRAINT [records_code_employee_foreign]
GO
ALTER TABLE [dbo].[requests_payments]  WITH CHECK ADD  CONSTRAINT [requests_payments_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
GO
ALTER TABLE [dbo].[requests_payments] CHECK CONSTRAINT [requests_payments_code_client_foreign]
GO
ALTER TABLE [dbo].[requests_payments]  WITH CHECK ADD  CONSTRAINT [requests_payments_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
GO
ALTER TABLE [dbo].[requests_payments] CHECK CONSTRAINT [requests_payments_code_employee_foreign]
GO
ALTER TABLE [dbo].[requests_payments]  WITH CHECK ADD  CONSTRAINT [requests_payments_code_snacks_foreign] FOREIGN KEY([code_snacks])
REFERENCES [dbo].[snacks] ([code])
GO
ALTER TABLE [dbo].[requests_payments] CHECK CONSTRAINT [requests_payments_code_snacks_foreign]
GO
ALTER TABLE [dbo].[requests_payments]  WITH CHECK ADD  CONSTRAINT [requests_payments_code_supplements_foreign] FOREIGN KEY([code_supplements])
REFERENCES [dbo].[supplements] ([code])
GO
ALTER TABLE [dbo].[requests_payments] CHECK CONSTRAINT [requests_payments_code_supplements_foreign]
GO
ALTER TABLE [dbo].[requests_payments]  WITH CHECK ADD  CONSTRAINT [requests_payments_code_systems_foreign] FOREIGN KEY([code_systems])
REFERENCES [dbo].[systems] ([code])
GO
ALTER TABLE [dbo].[requests_payments] CHECK CONSTRAINT [requests_payments_code_systems_foreign]
GO
ALTER TABLE [dbo].[setting_clients]  WITH CHECK ADD  CONSTRAINT [setting_clients_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[setting_clients] CHECK CONSTRAINT [setting_clients_code_client_foreign]
GO
ALTER TABLE [dbo].[setting_companies]  WITH CHECK ADD  CONSTRAINT [setting_companies_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[setting_companies] CHECK CONSTRAINT [setting_companies_code_employee_foreign]
GO
ALTER TABLE [dbo].[setting_employees]  WITH CHECK ADD  CONSTRAINT [setting_employees_code_employee_foreign] FOREIGN KEY([code_employee])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[setting_employees] CHECK CONSTRAINT [setting_employees_code_employee_foreign]
GO
ALTER TABLE [dbo].[workout_plan_days]  WITH CHECK ADD  CONSTRAINT [workout_plan_days_workout_plan_id_foreign] FOREIGN KEY([workout_plan_id])
REFERENCES [dbo].[workout_plans] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[workout_plan_days] CHECK CONSTRAINT [workout_plan_days_workout_plan_id_foreign]
GO
ALTER TABLE [dbo].[workout_plan_exercises]  WITH CHECK ADD  CONSTRAINT [workout_plan_exercises_workout_plan_day_id_foreign] FOREIGN KEY([workout_plan_day_id])
REFERENCES [dbo].[workout_plan_days] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[workout_plan_exercises] CHECK CONSTRAINT [workout_plan_exercises_workout_plan_day_id_foreign]
GO
ALTER TABLE [dbo].[workout_plans]  WITH CHECK ADD  CONSTRAINT [workout_plans_code_client_foreign] FOREIGN KEY([code_client])
REFERENCES [dbo].[clients] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[workout_plans] CHECK CONSTRAINT [workout_plans_code_client_foreign]
GO
ALTER TABLE [dbo].[workout_plans]  WITH CHECK ADD  CONSTRAINT [workout_plans_code_coach_foreign] FOREIGN KEY([code_coach])
REFERENCES [dbo].[employees] ([code])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[workout_plans] CHECK CONSTRAINT [workout_plans_code_coach_foreign]
GO
USE [master]
GO
ALTER DATABASE [Team_Gym] SET  READ_WRITE 
GO
