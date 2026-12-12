-- World Database SQL Dump (city, country, countrylanguage)
-- Ready to import into MySQL / XAMPP phpMyAdmin (Database name: world)

DROP TABLE IF EXISTS countrylanguage;
DROP TABLE IF EXISTS city;
DROP TABLE IF EXISTS country;

CREATE TABLE country (
  Code CHAR(3) NOT NULL PRIMARY KEY,
  Name CHAR(52) NOT NULL,
  Continent VARCHAR(20) NOT NULL,
  Region CHAR(26) NOT NULL,
  SurfaceArea FLOAT NOT NULL,
  IndepYear SMALLINT DEFAULT NULL,
  Population INT NOT NULL,
  LifeExpectancy FLOAT DEFAULT NULL,
  GNP FLOAT DEFAULT NULL,
  GNPOld FLOAT DEFAULT NULL,
  LocalName CHAR(45) NOT NULL,
  GovernmentForm CHAR(45) NOT NULL,
  HeadOfState CHAR(60) DEFAULT NULL,
  Capital INT DEFAULT NULL,
  Code2 CHAR(2) NOT NULL
);

CREATE TABLE city (
  ID INT NOT NULL PRIMARY KEY,
  Name CHAR(35) NOT NULL,
  CountryCode CHAR(3) NOT NULL,
  District CHAR(20) NOT NULL,
  Population INT NOT NULL
);

CREATE TABLE countrylanguage (
  CountryCode CHAR(3) NOT NULL,
  Language CHAR(30) NOT NULL,
  IsOfficial CHAR(1) NOT NULL,
  Percentage FLOAT NOT NULL,
  PRIMARY KEY (CountryCode, Language)
);

INSERT INTO country VALUES ('IND', 'India', 'Asia', 'Southern and Central Asia', 3287263.0, 1947, 1013662000, 62.5, 447114.0, 430572.0, 'Bharat/India', 'Federal Republic', 'Kocheril Raman Narayanan', 1109, 'IN');
INSERT INTO country VALUES ('USA', 'United States', 'North America', 'North America', 9363520.0, 1776, 278357000, 77.1, 8510700.0, 8110900.0, 'United States', 'Federal Republic', 'George W. Bush', 3813, 'US');
INSERT INTO country VALUES ('CHN', 'China', 'Asia', 'Eastern Asia', 9572900.0, -1523, 1277558000, 71.4, 982268.0, 917719.0, 'Zhongquo', 'People''sRepublic', 'Jiang Zemin', 1891, 'CN');
INSERT INTO country VALUES ('JPN', 'Japan', 'Asia', 'Eastern Asia', 377829.0, -660, 126714000, 80.7, 3787042.0, 4192638.0, 'Nihon/Nippon', 'Constitutional Monarchy', 'Akihito', 1532, 'JP');
INSERT INTO country VALUES ('DEU', 'Germany', 'Europe', 'Western Europe', 357022.0, 1955, 82164700, 77.4, 2133367.0, 2102826.0, 'Deutschland', 'Federal Republic', 'Johannes Rau', 3068, 'DE');
INSERT INTO country VALUES ('GBR', 'United Kingdom', 'Europe', 'British Islands', 242900.0, 1066, 59623400, 77.7, 1378330.0, 1296830.0, 'United Kingdom', 'Constitutional Monarchy', 'Elisabeth II', 456, 'GB');
INSERT INTO country VALUES ('FRA', 'France', 'Europe', 'Western Europe', 551500.0, 843, 59225700, 78.8, 1424285.0, 1392448.0, 'France', 'Republic', 'Jacques Chirac', 2974, 'FR');
INSERT INTO country VALUES ('BRA', 'Brazil', 'South America', 'South America', 8547403.0, 1822, 170115000, 62.9, 776739.0, 804108.0, 'Brasil', 'Federal Republic', 'Fernando Henrique Cardoso', 211, 'BR');
INSERT INTO country VALUES ('AUS', 'Australia', 'Oceania', 'Australia and New Zealand', 7741220.0, 1901, 18886000, 79.8, 351182.0, 392911.0, 'Australia', 'Constitutional Monarchy, Federation', 'Elisabeth II', 135, 'AU');
INSERT INTO country VALUES ('CAN', 'Canada', 'North America', 'North America', 9970610.0, 1867, 31147000, 79.4, 598862.0, 625626.0, 'Canada', 'Constitutional Monarchy, Federation', 'Elisabeth II', 1822, 'CA');
INSERT INTO country VALUES ('AFG', 'Afghanistan', 'Asia', 'Southern and Central Asia', 652090.0, 1919, 22720000, 45.9, 5976.0, NULL, 'Afganistan/Afqanestan', 'Islamic Emirate', 'Mohammad Omar', 1, 'AF');
INSERT INTO country VALUES ('NGA', 'Nigeria', 'Africa', 'Western Africa', 923768.0, 1960, 111506000, 51.6, 65707.0, 58623.0, 'Nigeria', 'Federal Republic', 'Olusegun Obasanjo', 2754, 'NG');
INSERT INTO country VALUES ('KEN', 'Kenya', 'Africa', 'Eastern Africa', 580367.0, 1963, 30080000, 48.0, 9217.0, 10241.0, 'Kenya', 'Republic', 'Daniel arap Moi', 1881, 'KE');
INSERT INTO country VALUES ('ETH', 'Ethiopia', 'Africa', 'Eastern Africa', 1104300.0, -1000, 62565000, 45.2, 6353.0, 6180.0, 'YeItyopiya', 'Republic', 'Negasso Gidada', 756, 'ET');
INSERT INTO country VALUES ('ZAF', 'South Africa', 'Africa', 'Southern Africa', 1221037.0, 1910, 40377000, 51.1, 116729.0, 129092.0, 'South Africa', 'Republic', 'Thabo Mbeki', 716, 'ZA');
INSERT INTO country VALUES ('PAK', 'Pakistan', 'Asia', 'Southern and Central Asia', 796095.0, 1947, 156483000, 61.1, 61289.0, 58549.0, 'Pakistan', 'Republic', 'Mohammad Rafiq Tarar', 2831, 'PK');
INSERT INTO country VALUES ('BGD', 'Bangladesh', 'Asia', 'Southern and Central Asia', 143998.0, 1971, 129155000, 60.2, 32852.0, 31966.0, 'Bangladesh', 'Republic', 'Shahabuddin Ahmad', 150, 'BD');
INSERT INTO country VALUES ('NPL', 'Nepal', 'Asia', 'Southern and Central Asia', 147181.0, 1769, 23930000, 57.8, 4768.0, 4837.0, 'Nepal', 'Constitutional Monarchy', 'Gyanendra Bir Bikram', 2729, 'NP');
INSERT INTO country VALUES ('NLD', 'Netherlands', 'Europe', 'Western Europe', 41526.0, 1581, 15864000, 78.3, 371362.0, 360478.0, 'Nederland', 'Constitutional Monarchy', 'Beatrix', 5, 'NL');
INSERT INTO country VALUES ('RUS', 'Russian Federation', 'Europe', 'Eastern Europe', 17075400.0, 1991, 146934000, 67.2, 276608.0, 442989.0, 'Rossija', 'Federal Republic', 'Vladimir Putin', 3580, 'RU');

INSERT INTO city VALUES (1, 'Kabul', 'AFG', 'Kabol', 1780000);
INSERT INTO city VALUES (2, 'Qandahar', 'AFG', 'Qandahar', 237500);
INSERT INTO city VALUES (5, 'Amsterdam', 'NLD', 'Noord-Holland', 731200);
INSERT INTO city VALUES (135, 'Canberra', 'AUS', 'Capital Region', 322723);
INSERT INTO city VALUES (136, 'Sydney', 'AUS', 'New South Wales', 3276207);
INSERT INTO city VALUES (150, 'Dhaka', 'BGD', 'Dhaka', 3612850);
INSERT INTO city VALUES (211, 'Brasilia', 'BRA', 'Distrito Federal', 1969868);
INSERT INTO city VALUES (206, 'Sao Paulo', 'BRA', 'Sao Paulo', 9968485);
INSERT INTO city VALUES (456, 'London', 'GBR', 'England', 7285000);
INSERT INTO city VALUES (716, 'Pretoria', 'ZAF', 'Gauteng', 658630);
INSERT INTO city VALUES (756, 'Addis Abeba', 'ETH', 'Addis Abeba', 2495000);
INSERT INTO city VALUES (1024, 'Mumbai (Bombay)', 'IND', 'Maharashtra', 10500000);
INSERT INTO city VALUES (1025, 'Delhi', 'IND', 'Delhi', 7206704);
INSERT INTO city VALUES (1026, 'Calcutta [Kolkata]', 'IND', 'West Bengal', 4399819);
INSERT INTO city VALUES (1027, 'Chennai (Madras)', 'IND', 'Tamil Nadu', 3841396);
INSERT INTO city VALUES (1028, 'Hyderabad', 'IND', 'Andhra Pradesh', 2964638);
INSERT INTO city VALUES (1029, 'Ahmedabad', 'IND', 'Gujarat', 2876710);
INSERT INTO city VALUES (1030, 'Bangalore', 'IND', 'Karnataka', 2660088);
INSERT INTO city VALUES (1031, 'Kanpur', 'IND', 'Uttar Pradesh', 1874409);
INSERT INTO city VALUES (1032, 'Nagpur', 'IND', 'Maharashtra', 1624752);
INSERT INTO city VALUES (1033, 'Lucknow', 'IND', 'Uttar Pradesh', 1619115);
INSERT INTO city VALUES (1034, 'Pune', 'IND', 'Maharashtra', 1566651);
INSERT INTO city VALUES (1035, 'Surat', 'IND', 'Gujarat', 1498817);
INSERT INTO city VALUES (1036, 'Jaipur', 'IND', 'Rajasthan', 1458483);
INSERT INTO city VALUES (1037, 'Indore', 'IND', 'Madhya Pradesh', 1091674);
INSERT INTO city VALUES (1038, 'Bhopal', 'IND', 'Madhya Pradesh', 1062771);
INSERT INTO city VALUES (1109, 'New Delhi', 'IND', 'Delhi', 301297);
INSERT INTO city VALUES (1532, 'Tokyo', 'JPN', 'Tokyo-to', 7980230);
INSERT INTO city VALUES (1533, 'Jokohama [Yokohama]', 'JPN', 'Kanagawa', 3339594);
INSERT INTO city VALUES (1822, 'Ottawa', 'CAN', 'Ontario', 335277);
INSERT INTO city VALUES (1810, 'Toronto', 'CAN', 'Ontario', 688275);
INSERT INTO city VALUES (1881, 'Nairobi', 'KEN', 'Nairobi', 2290000);
INSERT INTO city VALUES (1890, 'Shanghai', 'CHN', 'Shanghai', 9696300);
INSERT INTO city VALUES (1891, 'Peking', 'CHN', 'Peking', 7472000);
INSERT INTO city VALUES (2729, 'Kathmandu', 'NPL', 'Central', 591835);
INSERT INTO city VALUES (2733, 'Lagos', 'NGA', 'Lagos', 1518000);
INSERT INTO city VALUES (2822, 'Karachi', 'PAK', 'Sindh', 9269265);
INSERT INTO city VALUES (2823, 'Lahore', 'PAK', 'Punjab', 5063499);
INSERT INTO city VALUES (2974, 'Paris', 'FRA', 'Ile-de-France', 2125246);
INSERT INTO city VALUES (3068, 'Berlin', 'DEU', 'Berliini', 3386667);
INSERT INTO city VALUES (3580, 'Moscow', 'RUS', 'Moscow (City)', 8389200);
INSERT INTO city VALUES (3793, 'New York', 'USA', 'New York', 8008278);
INSERT INTO city VALUES (3794, 'Los Angeles', 'USA', 'California', 3694820);
INSERT INTO city VALUES (3795, 'Chicago', 'USA', 'Illinois', 2896016);
INSERT INTO city VALUES (3796, 'Houston', 'USA', 'Texas', 1953631);
INSERT INTO city VALUES (3797, 'Philadelphia', 'USA', 'Pennsylvania', 1517550);
INSERT INTO city VALUES (3798, 'Phoenix', 'USA', 'Arizona', 1321045);
INSERT INTO city VALUES (3799, 'San Diego', 'USA', 'California', 1223400);
INSERT INTO city VALUES (3800, 'Dallas', 'USA', 'Texas', 1188580);
INSERT INTO city VALUES (3801, 'San Antonio', 'USA', 'Texas', 1144646);
INSERT INTO city VALUES (3802, 'Detroit', 'USA', 'Michigan', 951270);
INSERT INTO city VALUES (3803, 'San Jose', 'USA', 'California', 894943);
INSERT INTO city VALUES (3813, 'Washington', 'USA', 'District of Columbia', 572059);

INSERT INTO countrylanguage VALUES ('IND', 'Hindi', 'T', 39.9);
INSERT INTO countrylanguage VALUES ('IND', 'Bengali', 'F', 8.2);
INSERT INTO countrylanguage VALUES ('IND', 'Telugu', 'F', 7.8);
INSERT INTO countrylanguage VALUES ('IND', 'Marathi', 'F', 7.4);
INSERT INTO countrylanguage VALUES ('IND', 'Tamil', 'F', 6.3);
INSERT INTO countrylanguage VALUES ('IND', 'Urdu', 'F', 5.1);
INSERT INTO countrylanguage VALUES ('IND', 'Gujarati', 'F', 4.8);
INSERT INTO countrylanguage VALUES ('IND', 'Kannada', 'F', 3.9);
INSERT INTO countrylanguage VALUES ('IND', 'Malayalam', 'F', 3.6);
INSERT INTO countrylanguage VALUES ('IND', 'Punjabi', 'F', 2.8);
INSERT INTO countrylanguage VALUES ('USA', 'English', 'T', 86.2);
INSERT INTO countrylanguage VALUES ('USA', 'Spanish', 'F', 7.5);
INSERT INTO countrylanguage VALUES ('USA', 'French', 'F', 0.7);
INSERT INTO countrylanguage VALUES ('USA', 'German', 'F', 0.7);
INSERT INTO countrylanguage VALUES ('USA', 'Chinese', 'F', 0.6);
INSERT INTO countrylanguage VALUES ('CHN', 'Chinese', 'T', 92.0);
INSERT INTO countrylanguage VALUES ('CHN', 'Zhuang', 'F', 1.4);
INSERT INTO countrylanguage VALUES ('JPN', 'Japanese', 'T', 99.1);
INSERT INTO countrylanguage VALUES ('DEU', 'German', 'T', 91.3);
INSERT INTO countrylanguage VALUES ('GBR', 'English', 'T', 97.3);
INSERT INTO countrylanguage VALUES ('FRA', 'French', 'T', 93.6);
INSERT INTO countrylanguage VALUES ('BRA', 'Portuguese', 'T', 97.5);
INSERT INTO countrylanguage VALUES ('AUS', 'English', 'T', 81.2);
INSERT INTO countrylanguage VALUES ('CAN', 'English', 'T', 60.4);
INSERT INTO countrylanguage VALUES ('CAN', 'French', 'T', 23.4);
INSERT INTO countrylanguage VALUES ('AFG', 'Pashto', 'T', 52.4);
INSERT INTO countrylanguage VALUES ('AFG', 'Dari', 'T', 32.1);
INSERT INTO countrylanguage VALUES ('NGA', 'Hausa', 'F', 21.1);
INSERT INTO countrylanguage VALUES ('NGA', 'Yoruba', 'F', 21.4);
INSERT INTO countrylanguage VALUES ('KEN', 'Swahili', 'T', 0.1);
INSERT INTO countrylanguage VALUES ('ETH', 'Amharic', 'F', 30.0);
INSERT INTO countrylanguage VALUES ('ZAF', 'Zulu', 'T', 22.7);
INSERT INTO countrylanguage VALUES ('ZAF', 'English', 'T', 8.5);
INSERT INTO countrylanguage VALUES ('PAK', 'Punjabi', 'F', 48.2);
INSERT INTO countrylanguage VALUES ('PAK', 'Urdu', 'T', 7.6);
INSERT INTO countrylanguage VALUES ('BGD', 'Bengali', 'T', 97.7);
INSERT INTO countrylanguage VALUES ('NPL', 'Nepali', 'T', 50.4);
INSERT INTO countrylanguage VALUES ('NLD', 'Dutch', 'T', 95.6);
INSERT INTO countrylanguage VALUES ('RUS', 'Russian', 'T', 86.6);
