USE [master]
GO
/****** Object:  Database [DB_OnlineSuperMarket]    Script Date: 11/05/1405 09:01:45 ******/
CREATE DATABASE [DB_OnlineSuperMarket]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'DB_OnlineSuperMarket', FILENAME = N'D:\SAVE\SOFTwares\Microsoft SQL Server\DATA\DB_OnlineSuperMarket\DB_OnlineSuperMarket.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'DB_OnlineSuperMarket_log', FILENAME = N'D:\SAVE\SOFTwares\Microsoft SQL Server\DATA\DB_OnlineSuperMarket\DB_OnlineSuperMarket_log.ldf' , SIZE = 73728KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [DB_OnlineSuperMarket].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET ARITHABORT OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET  DISABLE_BROKER 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET RECOVERY FULL 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET  MULTI_USER 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET DB_CHAINING OFF 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET QUERY_STORE = OFF
GO
USE [DB_OnlineSuperMarket]
GO
/****** Object:  Table [dbo].[Tbl_Brand]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_Brand](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[name] [nvarchar](max) NULL,
 CONSTRAINT [PK_Tbl_Brand] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_CategoryFirstLevel]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_CategoryFirstLevel](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[name] [nvarchar](max) NULL,
 CONSTRAINT [PK_Tbl_Category] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_CategorySecondLevel]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_CategorySecondLevel](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryFirstLevelID] [int] NULL,
	[name] [nvarchar](max) NULL,
 CONSTRAINT [PK_Tbl_Category_SecondLevel] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_City]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_City](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[ProvinceID] [int] NULL,
	[cityName] [nvarchar](50) NULL,
 CONSTRAINT [PK_Tbl_City] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_Customer]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_Customer](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[firstName] [nvarchar](50) NULL,
	[lastName] [nvarchar](50) NULL,
	[telephone] [nvarchar](50) NULL,
 CONSTRAINT [PK_Tbl_Customer] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_CustomerAddress]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_CustomerAddress](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerID] [int] NULL,
	[longitude] [int] NULL,
	[latitude] [int] NULL,
	[CityID] [int] NULL,
	[address] [nvarchar](max) NULL,
	[houseNumber] [nvarchar](50) NULL,
	[zipCode] [nvarchar](50) NULL,
	[setDate] [nchar](10) NULL,
	[status] [nchar](10) NULL,
 CONSTRAINT [PK_Tbl_CustomerAddress] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_Discount]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_Discount](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[ProductPriceID] [int] NULL,
	[discountPercentage] [int] NULL,
	[startDate] [date] NULL,
	[endDate] [date] NULL,
 CONSTRAINT [PK_Tbl_Discount] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_Inventory]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_Inventory](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[StoreID] [int] NULL,
	[ProductID] [int] NULL,
	[arrivalDate] [date] NULL,
	[number] [int] NULL,
	[productPrice] [int] NULL,
	[description] [nvarchar](max) NULL,
 CONSTRAINT [PK_Tbl_Inventory] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_Order]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_Order](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[StoreAddressID] [int] NULL,
	[CustomerAddressID] [int] NULL,
	[orderDate] [date] NULL,
	[orderTime] [time](7) NULL,
	[description] [nvarchar](max) NULL,
 CONSTRAINT [PK_Tbl_Factor] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_OrderItem]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_OrderItem](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[OrderID] [int] NULL,
	[ProductPriceID] [int] NULL,
	[DiscountID] [int] NULL,
	[number] [int] NULL,
 CONSTRAINT [PK_Tbl_FactorItem] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_Product]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_Product](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[StoreID] [int] NULL,
	[name] [nvarchar](max) NULL,
	[number] [int] NULL,
	[CategorySecondLevelID] [int] NULL,
	[BrandID] [int] NULL,
	[description] [nvarchar](max) NULL,
 CONSTRAINT [PK_Tbl_Products] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_ProductPrice]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_ProductPrice](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[ProductID] [int] NULL,
	[price] [int] NULL,
	[setDate] [date] NULL,
	[setTime] [time](7) NULL,
 CONSTRAINT [PK_Tbl_ProductPrice] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_Province]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_Province](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[provinceName] [nvarchar](50) NULL,
 CONSTRAINT [PK_Tbl_Province] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_Store]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_Store](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[storeName] [nvarchar](max) NULL,
	[aboutUs] [nvarchar](max) NULL,
 CONSTRAINT [PK_Tbl_Store] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tbl_StoreAddress]    Script Date: 11/05/1405 09:01:45 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tbl_StoreAddress](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[StoreID] [int] NULL,
	[Longitude] [int] NULL,
	[Latitude] [int] NULL,
	[CityID] [int] NULL,
	[address] [nvarchar](max) NULL,
	[houseNumber] [nvarchar](50) NULL,
	[zipCode] [nvarchar](50) NULL,
	[setDate] [date] NULL,
	[status] [bit] NULL,
 CONSTRAINT [PK_Tbl_StoreAddress] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Tbl_CategoryFirstLevel] ON 
GO
INSERT [dbo].[Tbl_CategoryFirstLevel] ([ID], [name]) VALUES (1, N'لبنیات')
GO
INSERT [dbo].[Tbl_CategoryFirstLevel] ([ID], [name]) VALUES (2, N'تنقلات')
GO
INSERT [dbo].[Tbl_CategoryFirstLevel] ([ID], [name]) VALUES (3, N'مواد پروتئینی و تخم مرغ')
GO
INSERT [dbo].[Tbl_CategoryFirstLevel] ([ID], [name]) VALUES (4, N'میوه و سبزیجات')
GO
INSERT [dbo].[Tbl_CategoryFirstLevel] ([ID], [name]) VALUES (5, N'ادویه و افزودنی ها')
GO
INSERT [dbo].[Tbl_CategoryFirstLevel] ([ID], [name]) VALUES (6, N'کالاهای اساسی و خوار و بار')
GO
INSERT [dbo].[Tbl_CategoryFirstLevel] ([ID], [name]) VALUES (7, N'کنسرو و غذای آماده')
GO
SET IDENTITY_INSERT [dbo].[Tbl_CategoryFirstLevel] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_CategorySecondLevel] ON 
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (1, 6, N'روغن')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (2, 6, N'برنج')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (3, 2, N'پفک و اسنک')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (4, 2, N'شکلات و فرآورده‌ های کاکائویی')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (5, 3, N'گوشت مرغ')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (6, 3, N'گوشت گوسفند')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (7, 1, N'پنیر')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (8, 1, N'کره')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (9, 1, N'ماست')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (10, 1, N'شیر')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (11, 1, N'خامه')
GO
INSERT [dbo].[Tbl_CategorySecondLevel] ([ID], [CategoryFirstLevelID], [name]) VALUES (12, 2, N'کیک و کلوچه')
GO
SET IDENTITY_INSERT [dbo].[Tbl_CategorySecondLevel] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_City] ON 
GO
INSERT [dbo].[Tbl_City] ([ID], [ProvinceID], [cityName]) VALUES (1, 1, N'Shiraz')
GO
INSERT [dbo].[Tbl_City] ([ID], [ProvinceID], [cityName]) VALUES (2, 1, N'Lar')
GO
INSERT [dbo].[Tbl_City] ([ID], [ProvinceID], [cityName]) VALUES (3, 2, N'Esfahan')
GO
INSERT [dbo].[Tbl_City] ([ID], [ProvinceID], [cityName]) VALUES (4, 3, N'Tehran')
GO
INSERT [dbo].[Tbl_City] ([ID], [ProvinceID], [cityName]) VALUES (5, 4, N'Mashhad')
GO
INSERT [dbo].[Tbl_City] ([ID], [ProvinceID], [cityName]) VALUES (6, 7, N'Ahvaz')
GO
SET IDENTITY_INSERT [dbo].[Tbl_City] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_Customer] ON 
GO
INSERT [dbo].[Tbl_Customer] ([ID], [firstName], [lastName], [telephone]) VALUES (3, N'f1', N'l1', NULL)
GO
INSERT [dbo].[Tbl_Customer] ([ID], [firstName], [lastName], [telephone]) VALUES (4, N'f2', N'l2', NULL)
GO
INSERT [dbo].[Tbl_Customer] ([ID], [firstName], [lastName], [telephone]) VALUES (5, N'f3', N'l3', NULL)
GO
SET IDENTITY_INSERT [dbo].[Tbl_Customer] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_CustomerAddress] ON 
GO
INSERT [dbo].[Tbl_CustomerAddress] ([ID], [CustomerID], [longitude], [latitude], [CityID], [address], [houseNumber], [zipCode], [setDate], [status]) VALUES (2, 3, NULL, NULL, 1, N'afifabad', NULL, NULL, NULL, N'0         ')
GO
INSERT [dbo].[Tbl_CustomerAddress] ([ID], [CustomerID], [longitude], [latitude], [CityID], [address], [houseNumber], [zipCode], [setDate], [status]) VALUES (3, 3, NULL, NULL, 1, N'maaliabad', NULL, NULL, NULL, N'1         ')
GO
INSERT [dbo].[Tbl_CustomerAddress] ([ID], [CustomerID], [longitude], [latitude], [CityID], [address], [houseNumber], [zipCode], [setDate], [status]) VALUES (4, 4, NULL, NULL, 2, NULL, NULL, NULL, NULL, N'1         ')
GO
SET IDENTITY_INSERT [dbo].[Tbl_CustomerAddress] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_Discount] ON 
GO
INSERT [dbo].[Tbl_Discount] ([ID], [ProductPriceID], [discountPercentage], [startDate], [endDate]) VALUES (1, NULL, 10, CAST(N'2025-03-06' AS Date), CAST(N'2025-04-09' AS Date))
GO
SET IDENTITY_INSERT [dbo].[Tbl_Discount] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_Inventory] ON 
GO
INSERT [dbo].[Tbl_Inventory] ([ID], [StoreID], [ProductID], [arrivalDate], [number], [productPrice], [description]) VALUES (1, 1, 1, CAST(N'2025-02-19' AS Date), 10, 15, NULL)
GO
INSERT [dbo].[Tbl_Inventory] ([ID], [StoreID], [ProductID], [arrivalDate], [number], [productPrice], [description]) VALUES (2, 1, 1, CAST(N'2025-03-06' AS Date), 20, 20, NULL)
GO
INSERT [dbo].[Tbl_Inventory] ([ID], [StoreID], [ProductID], [arrivalDate], [number], [productPrice], [description]) VALUES (3, 1, 2, CAST(N'2025-03-06' AS Date), 20, 1200, NULL)
GO
INSERT [dbo].[Tbl_Inventory] ([ID], [StoreID], [ProductID], [arrivalDate], [number], [productPrice], [description]) VALUES (4, 1, 5, CAST(N'2025-03-06' AS Date), 45, 110, NULL)
GO
INSERT [dbo].[Tbl_Inventory] ([ID], [StoreID], [ProductID], [arrivalDate], [number], [productPrice], [description]) VALUES (5, 2, 1, CAST(N'2025-03-06' AS Date), 100, 27, NULL)
GO
INSERT [dbo].[Tbl_Inventory] ([ID], [StoreID], [ProductID], [arrivalDate], [number], [productPrice], [description]) VALUES (6, 2, 2, CAST(N'2025-03-10' AS Date), 500, 12, NULL)
GO
SET IDENTITY_INSERT [dbo].[Tbl_Inventory] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_Order] ON 
GO
INSERT [dbo].[Tbl_Order] ([ID], [StoreAddressID], [CustomerAddressID], [orderDate], [orderTime], [description]) VALUES (8, 1, 2, CAST(N'2025-02-19' AS Date), NULL, NULL)
GO
INSERT [dbo].[Tbl_Order] ([ID], [StoreAddressID], [CustomerAddressID], [orderDate], [orderTime], [description]) VALUES (9, 1, 2, CAST(N'2025-02-19' AS Date), NULL, NULL)
GO
INSERT [dbo].[Tbl_Order] ([ID], [StoreAddressID], [CustomerAddressID], [orderDate], [orderTime], [description]) VALUES (10, 1, 2, CAST(N'2025-03-10' AS Date), NULL, NULL)
GO
INSERT [dbo].[Tbl_Order] ([ID], [StoreAddressID], [CustomerAddressID], [orderDate], [orderTime], [description]) VALUES (13, 1, 3, CAST(N'2025-03-10' AS Date), NULL, NULL)
GO
INSERT [dbo].[Tbl_Order] ([ID], [StoreAddressID], [CustomerAddressID], [orderDate], [orderTime], [description]) VALUES (14, 1, 4, CAST(N'2025-02-19' AS Date), NULL, NULL)
GO
INSERT [dbo].[Tbl_Order] ([ID], [StoreAddressID], [CustomerAddressID], [orderDate], [orderTime], [description]) VALUES (15, 2, 2, CAST(N'2025-03-10' AS Date), NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Tbl_Order] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_OrderItem] ON 
GO
INSERT [dbo].[Tbl_OrderItem] ([ID], [OrderID], [ProductPriceID], [DiscountID], [number]) VALUES (1, 8, NULL, 1, 5)
GO
INSERT [dbo].[Tbl_OrderItem] ([ID], [OrderID], [ProductPriceID], [DiscountID], [number]) VALUES (2, 8, NULL, NULL, 10)
GO
INSERT [dbo].[Tbl_OrderItem] ([ID], [OrderID], [ProductPriceID], [DiscountID], [number]) VALUES (3, 8, NULL, NULL, 50)
GO
INSERT [dbo].[Tbl_OrderItem] ([ID], [OrderID], [ProductPriceID], [DiscountID], [number]) VALUES (4, 15, NULL, NULL, 7)
GO
INSERT [dbo].[Tbl_OrderItem] ([ID], [OrderID], [ProductPriceID], [DiscountID], [number]) VALUES (5, 15, NULL, NULL, 5)
GO
SET IDENTITY_INSERT [dbo].[Tbl_OrderItem] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_Product] ON 
GO
INSERT [dbo].[Tbl_Product] ([ID], [StoreID], [name], [number], [CategorySecondLevelID], [BrandID], [description]) VALUES (1, NULL, N'شیر پرچرب میهن', NULL, 10, NULL, NULL)
GO
INSERT [dbo].[Tbl_Product] ([ID], [StoreID], [name], [number], [CategorySecondLevelID], [BrandID], [description]) VALUES (2, NULL, N'شیر کاکائو نیم چرب', NULL, 10, NULL, NULL)
GO
INSERT [dbo].[Tbl_Product] ([ID], [StoreID], [name], [number], [CategorySecondLevelID], [BrandID], [description]) VALUES (3, NULL, N'خامه نیم چرب پاک', NULL, 11, NULL, NULL)
GO
INSERT [dbo].[Tbl_Product] ([ID], [StoreID], [name], [number], [CategorySecondLevelID], [BrandID], [description]) VALUES (4, NULL, N'کیک وانیل کاکائویی تاینی', NULL, 12, NULL, NULL)
GO
INSERT [dbo].[Tbl_Product] ([ID], [StoreID], [name], [number], [CategorySecondLevelID], [BrandID], [description]) VALUES (5, NULL, N'کروسان پچ پچ', NULL, 12, NULL, NULL)
GO
INSERT [dbo].[Tbl_Product] ([ID], [StoreID], [name], [number], [CategorySecondLevelID], [BrandID], [description]) VALUES (6, NULL, N'کیک شکلاتی نظری', NULL, 12, NULL, NULL)
GO
INSERT [dbo].[Tbl_Product] ([ID], [StoreID], [name], [number], [CategorySecondLevelID], [BrandID], [description]) VALUES (7, NULL, N'p5', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Tbl_Product] ([ID], [StoreID], [name], [number], [CategorySecondLevelID], [BrandID], [description]) VALUES (8, NULL, N'p6', NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Tbl_Product] ([ID], [StoreID], [name], [number], [CategorySecondLevelID], [BrandID], [description]) VALUES (9, NULL, N'p7', NULL, NULL, NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Tbl_Product] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_Province] ON 
GO
INSERT [dbo].[Tbl_Province] ([ID], [provinceName]) VALUES (1, N'Fars')
GO
INSERT [dbo].[Tbl_Province] ([ID], [provinceName]) VALUES (2, N'Esfahan')
GO
INSERT [dbo].[Tbl_Province] ([ID], [provinceName]) VALUES (3, N'Tehran')
GO
INSERT [dbo].[Tbl_Province] ([ID], [provinceName]) VALUES (4, N'Khorasan Razavi')
GO
INSERT [dbo].[Tbl_Province] ([ID], [provinceName]) VALUES (5, N'Azarbayjan Gharbi')
GO
INSERT [dbo].[Tbl_Province] ([ID], [provinceName]) VALUES (6, N'Azarbayjan Sharghi')
GO
INSERT [dbo].[Tbl_Province] ([ID], [provinceName]) VALUES (7, N'Khoozestan')
GO
SET IDENTITY_INSERT [dbo].[Tbl_Province] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_Store] ON 
GO
INSERT [dbo].[Tbl_Store] ([ID], [storeName], [aboutUs]) VALUES (1, N's1', NULL)
GO
INSERT [dbo].[Tbl_Store] ([ID], [storeName], [aboutUs]) VALUES (2, N's2', NULL)
GO
SET IDENTITY_INSERT [dbo].[Tbl_Store] OFF
GO
SET IDENTITY_INSERT [dbo].[Tbl_StoreAddress] ON 
GO
INSERT [dbo].[Tbl_StoreAddress] ([ID], [StoreID], [Longitude], [Latitude], [CityID], [address], [houseNumber], [zipCode], [setDate], [status]) VALUES (1, 1, NULL, NULL, 1, N'zand', NULL, NULL, NULL, 1)
GO
INSERT [dbo].[Tbl_StoreAddress] ([ID], [StoreID], [Longitude], [Latitude], [CityID], [address], [houseNumber], [zipCode], [setDate], [status]) VALUES (2, 1, NULL, NULL, 2, NULL, NULL, NULL, NULL, 0)
GO
INSERT [dbo].[Tbl_StoreAddress] ([ID], [StoreID], [Longitude], [Latitude], [CityID], [address], [houseNumber], [zipCode], [setDate], [status]) VALUES (3, 2, NULL, NULL, 1, N'molasadra', NULL, NULL, NULL, 1)
GO
SET IDENTITY_INSERT [dbo].[Tbl_StoreAddress] OFF
GO
ALTER TABLE [dbo].[Tbl_CategorySecondLevel]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_Category_SecondLevel_Tbl_Category_FirstLevel] FOREIGN KEY([CategoryFirstLevelID])
REFERENCES [dbo].[Tbl_CategoryFirstLevel] ([ID])
GO
ALTER TABLE [dbo].[Tbl_CategorySecondLevel] CHECK CONSTRAINT [FK_Tbl_Category_SecondLevel_Tbl_Category_FirstLevel]
GO
ALTER TABLE [dbo].[Tbl_City]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_City_Tbl_Province] FOREIGN KEY([ProvinceID])
REFERENCES [dbo].[Tbl_Province] ([ID])
GO
ALTER TABLE [dbo].[Tbl_City] CHECK CONSTRAINT [FK_Tbl_City_Tbl_Province]
GO
ALTER TABLE [dbo].[Tbl_CustomerAddress]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_CustomerAddress_Tbl_Customer] FOREIGN KEY([CustomerID])
REFERENCES [dbo].[Tbl_Customer] ([ID])
GO
ALTER TABLE [dbo].[Tbl_CustomerAddress] CHECK CONSTRAINT [FK_Tbl_CustomerAddress_Tbl_Customer]
GO
ALTER TABLE [dbo].[Tbl_Discount]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_Discount_Tbl_ProductPrice] FOREIGN KEY([ProductPriceID])
REFERENCES [dbo].[Tbl_ProductPrice] ([ID])
GO
ALTER TABLE [dbo].[Tbl_Discount] CHECK CONSTRAINT [FK_Tbl_Discount_Tbl_ProductPrice]
GO
ALTER TABLE [dbo].[Tbl_Order]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_Order_Tbl_CustomerAddress] FOREIGN KEY([CustomerAddressID])
REFERENCES [dbo].[Tbl_CustomerAddress] ([ID])
GO
ALTER TABLE [dbo].[Tbl_Order] CHECK CONSTRAINT [FK_Tbl_Order_Tbl_CustomerAddress]
GO
ALTER TABLE [dbo].[Tbl_Order]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_Order_Tbl_StoreAddress] FOREIGN KEY([StoreAddressID])
REFERENCES [dbo].[Tbl_StoreAddress] ([ID])
GO
ALTER TABLE [dbo].[Tbl_Order] CHECK CONSTRAINT [FK_Tbl_Order_Tbl_StoreAddress]
GO
ALTER TABLE [dbo].[Tbl_OrderItem]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_FactorItem_Tbl_Factor] FOREIGN KEY([OrderID])
REFERENCES [dbo].[Tbl_Order] ([ID])
GO
ALTER TABLE [dbo].[Tbl_OrderItem] CHECK CONSTRAINT [FK_Tbl_FactorItem_Tbl_Factor]
GO
ALTER TABLE [dbo].[Tbl_Product]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_Product_Tbl_Brand] FOREIGN KEY([BrandID])
REFERENCES [dbo].[Tbl_Brand] ([ID])
GO
ALTER TABLE [dbo].[Tbl_Product] CHECK CONSTRAINT [FK_Tbl_Product_Tbl_Brand]
GO
ALTER TABLE [dbo].[Tbl_Product]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_Product_Tbl_Category_SecondLevel] FOREIGN KEY([CategorySecondLevelID])
REFERENCES [dbo].[Tbl_CategorySecondLevel] ([ID])
GO
ALTER TABLE [dbo].[Tbl_Product] CHECK CONSTRAINT [FK_Tbl_Product_Tbl_Category_SecondLevel]
GO
ALTER TABLE [dbo].[Tbl_Product]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_Product_Tbl_Store] FOREIGN KEY([StoreID])
REFERENCES [dbo].[Tbl_Store] ([ID])
GO
ALTER TABLE [dbo].[Tbl_Product] CHECK CONSTRAINT [FK_Tbl_Product_Tbl_Store]
GO
ALTER TABLE [dbo].[Tbl_ProductPrice]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_ProductPrice_Tbl_Product] FOREIGN KEY([ProductID])
REFERENCES [dbo].[Tbl_Product] ([ID])
GO
ALTER TABLE [dbo].[Tbl_ProductPrice] CHECK CONSTRAINT [FK_Tbl_ProductPrice_Tbl_Product]
GO
ALTER TABLE [dbo].[Tbl_StoreAddress]  WITH CHECK ADD  CONSTRAINT [FK_Tbl_StoreAddress_Tbl_Store] FOREIGN KEY([StoreID])
REFERENCES [dbo].[Tbl_Store] ([ID])
GO
ALTER TABLE [dbo].[Tbl_StoreAddress] CHECK CONSTRAINT [FK_Tbl_StoreAddress_Tbl_Store]
GO
USE [master]
GO
ALTER DATABASE [DB_OnlineSuperMarket] SET  READ_WRITE 
GO
