/*
 Navicat Premium Dump SQL

 Source Server         : 海洋
 Source Server Type    : PostgreSQL
 Source Server Version : 160008 (160008)
 Source Host           : localhost:5432
 Source Catalog        : postgres
 Source Schema         : public

 Target Server Type    : PostgreSQL
 Target Server Version : 160008 (160008)
 File Encoding         : 65001

 Date: 12/12/2026 14:35:06
*/


-- ----------------------------
-- Table structure for AdministrativeRegions
-- ----------------------------
DROP TABLE IF EXISTS "public"."AdministrativeRegions";
CREATE TABLE "public"."AdministrativeRegions" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Category" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingRegion" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Scale" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CoastalClassification" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date
)
;
COMMENT ON COLUMN "public"."AdministrativeRegions"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."AdministrativeRegions"."Name" IS '名称';
COMMENT ON COLUMN "public"."AdministrativeRegions"."Category" IS '类别';
COMMENT ON COLUMN "public"."AdministrativeRegions"."BelongingRegion" IS '所属地区';
COMMENT ON COLUMN "public"."AdministrativeRegions"."Scale" IS '比例尺';
COMMENT ON COLUMN "public"."AdministrativeRegions"."CoastalClassification" IS '沿海分类';
COMMENT ON COLUMN "public"."AdministrativeRegions"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."AdministrativeRegions"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for ApparentOpticalQuantity
-- ----------------------------
DROP TABLE IF EXISTS "public"."ApparentOpticalQuantity";
CREATE TABLE "public"."ApparentOpticalQuantity" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SurfaceIrradiance" float8 NOT NULL,
  "UnderwaterUpwardIrradiance" float8 NOT NULL,
  "UnderwaterDownwardIrradiance" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."ApparentOpticalQuantity"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."ApparentOpticalQuantity"."SurfaceIrradiance" IS '海面入社辐照度';
COMMENT ON COLUMN "public"."ApparentOpticalQuantity"."UnderwaterUpwardIrradiance" IS '水下向上辐照度';
COMMENT ON COLUMN "public"."ApparentOpticalQuantity"."UnderwaterDownwardIrradiance" IS '水下向下辐照度';
COMMENT ON COLUMN "public"."ApparentOpticalQuantity"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."ApparentOpticalQuantity"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."ApparentOpticalQuantity"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for BenthicOrganisms
-- ----------------------------
DROP TABLE IF EXISTS "public"."BenthicOrganisms";
CREATE TABLE "public"."BenthicOrganisms" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BenthicOrganismType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BenthicOrganismDensity" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."BenthicOrganisms"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."BenthicOrganisms"."BenthicOrganismType" IS '底栖生物类型';
COMMENT ON COLUMN "public"."BenthicOrganisms"."BenthicOrganismDensity" IS '底栖生物密度';
COMMENT ON COLUMN "public"."BenthicOrganisms"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."BenthicOrganisms"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."BenthicOrganisms"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for Boundaries
-- ----------------------------
DROP TABLE IF EXISTS "public"."Boundaries";
CREATE TABLE "public"."Boundaries" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Category" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Scale" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "AcquisitionTime" date NOT NULL,
  "PublicationDate" date NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."Boundaries"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Boundaries"."Category" IS '类别';
COMMENT ON COLUMN "public"."Boundaries"."Scale" IS '比例尺';
COMMENT ON COLUMN "public"."Boundaries"."AcquisitionTime" IS '获取时间';
COMMENT ON COLUMN "public"."Boundaries"."PublicationDate" IS '公布日期';
COMMENT ON COLUMN "public"."Boundaries"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for ChineseHighSeasSeabedPlaceNames
-- ----------------------------
DROP TABLE IF EXISTS "public"."ChineseHighSeasSeabedPlaceNames";
CREATE TABLE "public"."ChineseHighSeasSeabedPlaceNames" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ChineseName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Pinyin" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "EnglishName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "NamingReason" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "NamingSystem" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."ChineseName" IS '中文名称';
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."Pinyin" IS '拼音';
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."EnglishName" IS '英文名称';
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."BelongingSeaArea" IS '所属海域';
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."NamingReason" IS '命名理由';
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."ChineseHighSeasSeabedPlaceNames"."NamingSystem" IS '命名体系';

-- ----------------------------
-- Table structure for CityCountyDemarcationLines
-- ----------------------------
DROP TABLE IF EXISTS "public"."CityCountyDemarcationLines";
CREATE TABLE "public"."CityCountyDemarcationLines" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BoundaryName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BoundaryStatus" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."CityCountyDemarcationLines"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."CityCountyDemarcationLines"."BoundaryName" IS '界线名称';
COMMENT ON COLUMN "public"."CityCountyDemarcationLines"."BoundaryStatus" IS '界线状态';
COMMENT ON COLUMN "public"."CityCountyDemarcationLines"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."CityCountyDemarcationLines"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."CityCountyDemarcationLines"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."CityCountyDemarcationLines"."Province" IS '所属省';

-- ----------------------------
-- Table structure for CoastalIntertidalZoneMonitoringData
-- ----------------------------
DROP TABLE IF EXISTS "public"."CoastalIntertidalZoneMonitoringData";
CREATE TABLE "public"."CoastalIntertidalZoneMonitoringData" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "IntertidalZoneName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "IntertidalZoneType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."CoastalIntertidalZoneMonitoringData"."Identifier" IS '实体唯一的标识代码';
COMMENT ON COLUMN "public"."CoastalIntertidalZoneMonitoringData"."IntertidalZoneName" IS '沿海潮间带的具体名称';
COMMENT ON COLUMN "public"."CoastalIntertidalZoneMonitoringData"."IntertidalZoneType" IS '沿海潮间带所属的类型';
COMMENT ON COLUMN "public"."CoastalIntertidalZoneMonitoringData"."Province" IS '沿海潮间带所在的省份';
COMMENT ON COLUMN "public"."CoastalIntertidalZoneMonitoringData"."City" IS '沿海潮间带所在的市';
COMMENT ON COLUMN "public"."CoastalIntertidalZoneMonitoringData"."County" IS '沿海潮间带所在的县';
COMMENT ON COLUMN "public"."CoastalIntertidalZoneMonitoringData"."ObservationTime" IS '对沿海潮间带进行监测的时间';

-- ----------------------------
-- Table structure for CoastalSandMineral
-- ----------------------------
DROP TABLE IF EXISTS "public"."CoastalSandMineral";
CREATE TABLE "public"."CoastalSandMineral" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ResourceReserves" float8 NOT NULL,
  "DistributionArea" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MiningStatus" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."CoastalSandMineral"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."CoastalSandMineral"."ResourceReserves" IS '资源储量';
COMMENT ON COLUMN "public"."CoastalSandMineral"."DistributionArea" IS '分布面积';
COMMENT ON COLUMN "public"."CoastalSandMineral"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."CoastalSandMineral"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."CoastalSandMineral"."MiningStatus" IS '开采状态';
COMMENT ON COLUMN "public"."CoastalSandMineral"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for CoastalWetlandMonitoringData
-- ----------------------------
DROP TABLE IF EXISTS "public"."CoastalWetlandMonitoringData";
CREATE TABLE "public"."CoastalWetlandMonitoringData" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WetlandName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WetlandType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."CoastalWetlandMonitoringData"."Identifier" IS '实体唯一的标识代码';
COMMENT ON COLUMN "public"."CoastalWetlandMonitoringData"."WetlandName" IS '滨海湿地的具体名称';
COMMENT ON COLUMN "public"."CoastalWetlandMonitoringData"."WetlandType" IS '滨海湿地所属的类型';
COMMENT ON COLUMN "public"."CoastalWetlandMonitoringData"."Province" IS '滨海湿地所在的省份';
COMMENT ON COLUMN "public"."CoastalWetlandMonitoringData"."City" IS '滨海湿地所在的市';
COMMENT ON COLUMN "public"."CoastalWetlandMonitoringData"."County" IS '滨海湿地所在的县';
COMMENT ON COLUMN "public"."CoastalWetlandMonitoringData"."ObservationTime" IS '对滨海湿地进行监测的时间';

-- ----------------------------
-- Table structure for Coastline
-- ----------------------------
DROP TABLE IF EXISTS "public"."Coastline";
CREATE TABLE "public"."Coastline" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CoastlineNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "AdministrativeDivisionCode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CoastlineLocation" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CoastlineType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CoastlineLength" float8 NOT NULL,
  "UtilizationStatus" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."Coastline"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Coastline"."CoastlineNumber" IS '岸线序号';
COMMENT ON COLUMN "public"."Coastline"."AdministrativeDivisionCode" IS '行政区划编号';
COMMENT ON COLUMN "public"."Coastline"."Province" IS '省';
COMMENT ON COLUMN "public"."Coastline"."CoastlineLocation" IS '岸线位置';
COMMENT ON COLUMN "public"."Coastline"."CoastlineType" IS '岸线类型';
COMMENT ON COLUMN "public"."Coastline"."CoastlineLength" IS '岸线长度';
COMMENT ON COLUMN "public"."Coastline"."UtilizationStatus" IS '利用现状';
COMMENT ON COLUMN "public"."Coastline"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."Coastline"."City" IS '市';
COMMENT ON COLUMN "public"."Coastline"."County" IS '县';

-- ----------------------------
-- Table structure for CoastlineUtilizationData
-- ----------------------------
DROP TABLE IF EXISTS "public"."CoastlineUtilizationData";
CREATE TABLE "public"."CoastlineUtilizationData" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CoastlineNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "AdministrativeDivision" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CoastlinePrimaryCategory" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "OccupyingCoastlineProjectName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."CoastlineUtilizationData"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."CoastlineUtilizationData"."CoastlineNumber" IS '岸线序号';
COMMENT ON COLUMN "public"."CoastlineUtilizationData"."AdministrativeDivision" IS '行政区划';
COMMENT ON COLUMN "public"."CoastlineUtilizationData"."CoastlinePrimaryCategory" IS '岸线一级类';
COMMENT ON COLUMN "public"."CoastlineUtilizationData"."OccupyingCoastlineProjectName" IS '占用岸线项目名称';
COMMENT ON COLUMN "public"."CoastlineUtilizationData"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for CombustibleIce
-- ----------------------------
DROP TABLE IF EXISTS "public"."CombustibleIce";
CREATE TABLE "public"."CombustibleIce" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ResourceReserves" float8 NOT NULL,
  "DistributionArea" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MiningStatus" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."CombustibleIce"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."CombustibleIce"."ResourceReserves" IS '资源储量';
COMMENT ON COLUMN "public"."CombustibleIce"."DistributionArea" IS '分布面积';
COMMENT ON COLUMN "public"."CombustibleIce"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."CombustibleIce"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."CombustibleIce"."MiningStatus" IS '开采状态';
COMMENT ON COLUMN "public"."CombustibleIce"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for CoralReefs
-- ----------------------------
DROP TABLE IF EXISTS "public"."CoralReefs";
CREATE TABLE "public"."CoralReefs" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "PlotNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Area" float8 NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Remarks" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."CoralReefs"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."CoralReefs"."PlotNumber" IS '图斑编号';
COMMENT ON COLUMN "public"."CoralReefs"."Area" IS '面积';
COMMENT ON COLUMN "public"."CoralReefs"."Province" IS '省';
COMMENT ON COLUMN "public"."CoralReefs"."Remarks" IS '备注';
COMMENT ON COLUMN "public"."CoralReefs"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."CoralReefs"."City" IS '市';
COMMENT ON COLUMN "public"."CoralReefs"."County" IS '县';
COMMENT ON COLUMN "public"."CoralReefs"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for Estuaries
-- ----------------------------
DROP TABLE IF EXISTS "public"."Estuaries";
CREATE TABLE "public"."Estuaries" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "EstuaryName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "EstuaryType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."Estuaries"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Estuaries"."EstuaryName" IS '河口名称';
COMMENT ON COLUMN "public"."Estuaries"."EstuaryType" IS '河口类型';
COMMENT ON COLUMN "public"."Estuaries"."Province" IS '省';
COMMENT ON COLUMN "public"."Estuaries"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."Estuaries"."City" IS '市';
COMMENT ON COLUMN "public"."Estuaries"."County" IS '县';
COMMENT ON COLUMN "public"."Estuaries"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for ForeignRelatedMarineScientificSurveys
-- ----------------------------
DROP TABLE IF EXISTS "public"."ForeignRelatedMarineScientificSurveys";
CREATE TABLE "public"."ForeignRelatedMarineScientificSurveys" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SurveyTask" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SurveyOrganization" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "TaskResponsiblePerson" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SurveyStartDate" date NOT NULL,
  "SurveyEndDate" date NOT NULL,
  "SurveyContent" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."ForeignRelatedMarineScientificSurveys"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."ForeignRelatedMarineScientificSurveys"."SurveyTask" IS '调查任务';
COMMENT ON COLUMN "public"."ForeignRelatedMarineScientificSurveys"."SurveyOrganization" IS '调查单位';
COMMENT ON COLUMN "public"."ForeignRelatedMarineScientificSurveys"."TaskResponsiblePerson" IS '任务负责人';
COMMENT ON COLUMN "public"."ForeignRelatedMarineScientificSurveys"."SurveyStartDate" IS '调查开始日期';
COMMENT ON COLUMN "public"."ForeignRelatedMarineScientificSurveys"."SurveyEndDate" IS '调查结束日期';
COMMENT ON COLUMN "public"."ForeignRelatedMarineScientificSurveys"."SurveyContent" IS '调查内容';

-- ----------------------------
-- Table structure for GlobalPortTideForecastStations
-- ----------------------------
DROP TABLE IF EXISTS "public"."GlobalPortTideForecastStations";
CREATE TABLE "public"."GlobalPortTideForecastStations" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "StandardName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float4 NOT NULL,
  "Latitude" float8 NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."Identifier" IS '实体唯一的标识代码';
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."StandardName" IS '全球港口潮汐预报站点的标准名称';
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."BelongingSeaArea" IS '站点所属的海区';
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."Province" IS '站点所属的省份';
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."City" IS '站点所属的市';
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."County" IS '站点所属的县';
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."Longitude" IS '站点的经度位置';
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."Latitude" IS '站点的纬度位置';
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."DataSource" IS '站点数据的来源';
COMMENT ON COLUMN "public"."GlobalPortTideForecastStations"."ObservationTime" IS '对站点进行观测的时间';

-- ----------------------------
-- Table structure for Gulf
-- ----------------------------
DROP TABLE IF EXISTS "public"."Gulf";
CREATE TABLE "public"."Gulf" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "GulfName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "GulfType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."Gulf"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Gulf"."GulfName" IS '海湾名称';
COMMENT ON COLUMN "public"."Gulf"."GulfType" IS '海湾类型';
COMMENT ON COLUMN "public"."Gulf"."Province" IS '省';
COMMENT ON COLUMN "public"."Gulf"."City" IS '市';
COMMENT ON COLUMN "public"."Gulf"."County" IS '县';
COMMENT ON COLUMN "public"."Gulf"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for InherentOpticalProperties
-- ----------------------------
DROP TABLE IF EXISTS "public"."InherentOpticalProperties";
CREATE TABLE "public"."InherentOpticalProperties" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BeamAttenuationCoefficient" float8 NOT NULL,
  "Wavelength" float8 NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "WaterDepth" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."InherentOpticalProperties"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."InherentOpticalProperties"."BeamAttenuationCoefficient" IS '光束衰减系数';
COMMENT ON COLUMN "public"."InherentOpticalProperties"."Wavelength" IS '波长';
COMMENT ON COLUMN "public"."InherentOpticalProperties"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."InherentOpticalProperties"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."InherentOpticalProperties"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."InherentOpticalProperties"."WaterDepth" IS '水深';

-- ----------------------------
-- Table structure for InternationallyPublishedSubmarinePlaceNames
-- ----------------------------
DROP TABLE IF EXISTS "public"."InternationallyPublishedSubmarinePlaceNames";
CREATE TABLE "public"."InternationallyPublishedSubmarinePlaceNames" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Type" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ConferenceName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Proposer" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ProposalTime" date NOT NULL,
  "Discoverer" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DiscoveryTime" date NOT NULL,
  "DetailedInformation" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "StatusInformation" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."Name" IS '名称';
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."Type" IS '类型';
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."ConferenceName" IS '会议名称';
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."Proposer" IS '提案人';
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."ProposalTime" IS '提案时间';
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."Discoverer" IS '发现人';
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."DiscoveryTime" IS '发现时间';
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."DetailedInformation" IS '详细信息';
COMMENT ON COLUMN "public"."InternationallyPublishedSubmarinePlaceNames"."StatusInformation" IS '状态信息';

-- ----------------------------
-- Table structure for IntertidalZone
-- ----------------------------
DROP TABLE IF EXISTS "public"."IntertidalZone";
CREATE TABLE "public"."IntertidalZone" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "IntertidalZoneType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "IntertidalZoneArea" float8 NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."IntertidalZone"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."IntertidalZone"."IntertidalZoneType" IS '潮间带类型';
COMMENT ON COLUMN "public"."IntertidalZone"."IntertidalZoneArea" IS '潮间带面积';
COMMENT ON COLUMN "public"."IntertidalZone"."Province" IS '省';
COMMENT ON COLUMN "public"."IntertidalZone"."City" IS '市';
COMMENT ON COLUMN "public"."IntertidalZone"."County" IS '县';
COMMENT ON COLUMN "public"."IntertidalZone"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for Island
-- ----------------------------
DROP TABLE IF EXISTS "public"."Island";
CREATE TABLE "public"."Island" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "IslandName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "IslandType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "IslandArea" float8 NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date
)
;
COMMENT ON COLUMN "public"."Island"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Island"."IslandName" IS '海岛名称';
COMMENT ON COLUMN "public"."Island"."IslandType" IS '海岛类型';
COMMENT ON COLUMN "public"."Island"."IslandArea" IS '海岛面积';
COMMENT ON COLUMN "public"."Island"."Province" IS '省';
COMMENT ON COLUMN "public"."Island"."City" IS '市';
COMMENT ON COLUMN "public"."Island"."County" IS '县';
COMMENT ON COLUMN "public"."Island"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for IslandUsageMonitoringData
-- ----------------------------
DROP TABLE IF EXISTS "public"."IslandUsageMonitoringData";
CREATE TABLE "public"."IslandUsageMonitoringData" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "IslandName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "IslandCode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "NewlyIncreasedIslandUsageArea" float8 NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."IslandUsageMonitoringData"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."IslandUsageMonitoringData"."IslandName" IS '所在海岛名称';
COMMENT ON COLUMN "public"."IslandUsageMonitoringData"."IslandCode" IS '海岛代码';
COMMENT ON COLUMN "public"."IslandUsageMonitoringData"."NewlyIncreasedIslandUsageArea" IS '新增用岛面积';
COMMENT ON COLUMN "public"."IslandUsageMonitoringData"."Province" IS '省';
COMMENT ON COLUMN "public"."IslandUsageMonitoringData"."City" IS '市';
COMMENT ON COLUMN "public"."IslandUsageMonitoringData"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for Isobath
-- ----------------------------
DROP TABLE IF EXISTS "public"."Isobath";
CREATE TABLE "public"."Isobath" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Type" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Scale" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WaterDepth" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."Isobath"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Isobath"."Type" IS '类型';
COMMENT ON COLUMN "public"."Isobath"."Scale" IS '比例尺';
COMMENT ON COLUMN "public"."Isobath"."WaterDepth" IS '水深值';
COMMENT ON COLUMN "public"."Isobath"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."Isobath"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."Isobath"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."Isobath"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for LandPlaceNameAnnotations
-- ----------------------------
DROP TABLE IF EXISTS "public"."LandPlaceNameAnnotations";
CREATE TABLE "public"."LandPlaceNameAnnotations" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Category" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CurrentName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Pinyin" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."LandPlaceNameAnnotations"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."LandPlaceNameAnnotations"."Name" IS '名称';
COMMENT ON COLUMN "public"."LandPlaceNameAnnotations"."Category" IS '类别';
COMMENT ON COLUMN "public"."LandPlaceNameAnnotations"."CurrentName" IS '现用名称';
COMMENT ON COLUMN "public"."LandPlaceNameAnnotations"."Pinyin" IS '拼音';
COMMENT ON COLUMN "public"."LandPlaceNameAnnotations"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."LandPlaceNameAnnotations"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MainFunctionalPlanning
-- ----------------------------
DROP TABLE IF EXISTS "public"."MainFunctionalPlanning";
CREATE TABLE "public"."MainFunctionalPlanning" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "FunctionalAreaName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "FunctionalAreaType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MainFunctionalPlanning"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MainFunctionalPlanning"."FunctionalAreaName" IS '功能区名称';
COMMENT ON COLUMN "public"."MainFunctionalPlanning"."FunctionalAreaType" IS '功能区类型';
COMMENT ON COLUMN "public"."MainFunctionalPlanning"."Province" IS '省';
COMMENT ON COLUMN "public"."MainFunctionalPlanning"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."MainFunctionalPlanning"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."MainFunctionalPlanning"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MangroveForests
-- ----------------------------
DROP TABLE IF EXISTS "public"."MangroveForests";
CREATE TABLE "public"."MangroveForests" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "PlotNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Area" float8 NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "RecentRestoration" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MangroveForests"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MangroveForests"."PlotNumber" IS '图斑编号';
COMMENT ON COLUMN "public"."MangroveForests"."Area" IS '面积';
COMMENT ON COLUMN "public"."MangroveForests"."Province" IS '省';
COMMENT ON COLUMN "public"."MangroveForests"."RecentRestoration" IS '近期修复';
COMMENT ON COLUMN "public"."MangroveForests"."City" IS '市';
COMMENT ON COLUMN "public"."MangroveForests"."County" IS '县';
COMMENT ON COLUMN "public"."MangroveForests"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MarineAreaUtilizationData
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineAreaUtilizationData";
CREATE TABLE "public"."MarineAreaUtilizationData" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "UsageMethod" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "NewUsageMethodName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SpecificPurpose" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ProjectID" int4 NOT NULL,
  "ProjectLocationID" int4 NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineAreaUtilizationData"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineAreaUtilizationData"."UsageMethod" IS '使用方式';
COMMENT ON COLUMN "public"."MarineAreaUtilizationData"."NewUsageMethodName" IS '新使用方式名称';
COMMENT ON COLUMN "public"."MarineAreaUtilizationData"."SpecificPurpose" IS '具体用途';
COMMENT ON COLUMN "public"."MarineAreaUtilizationData"."ProjectID" IS '项目ID';
COMMENT ON COLUMN "public"."MarineAreaUtilizationData"."ProjectLocationID" IS '项目位置ID';
COMMENT ON COLUMN "public"."MarineAreaUtilizationData"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MarineAreas
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineAreas";
CREATE TABLE "public"."MarineAreas" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "AreaName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SeawaterQuality" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MarineEcosystemStatus" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ProtectionAndDevelopment" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date
)
;
COMMENT ON COLUMN "public"."MarineAreas"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineAreas"."AreaName" IS '海域名称';
COMMENT ON COLUMN "public"."MarineAreas"."SeawaterQuality" IS '海水水质状况';
COMMENT ON COLUMN "public"."MarineAreas"."MarineEcosystemStatus" IS '海洋生物生态状况';
COMMENT ON COLUMN "public"."MarineAreas"."ProtectionAndDevelopment" IS '保护与利用开发';
COMMENT ON COLUMN "public"."MarineAreas"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MarineEcologicalRedline
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineEcologicalRedline";
CREATE TABLE "public"."MarineEcologicalRedline" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "RedlineName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "RedlineType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Area" float8 NOT NULL,
  "NatureReserveName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineEcologicalRedline"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineEcologicalRedline"."RedlineName" IS '红线名称';
COMMENT ON COLUMN "public"."MarineEcologicalRedline"."RedlineType" IS '红线类型';
COMMENT ON COLUMN "public"."MarineEcologicalRedline"."Area" IS '面积';
COMMENT ON COLUMN "public"."MarineEcologicalRedline"."NatureReserveName" IS '自然保护地名称';
COMMENT ON COLUMN "public"."MarineEcologicalRedline"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."MarineEcologicalRedline"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MarineEcologicalRestorationProjects
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineEcologicalRestorationProjects";
CREATE TABLE "public"."MarineEcologicalRestorationProjects" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ProjectName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL,
  "MainRestorationContent" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineEcologicalRestorationProjects"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineEcologicalRestorationProjects"."ProjectName" IS '项目名称';
COMMENT ON COLUMN "public"."MarineEcologicalRestorationProjects"."Province" IS '省';
COMMENT ON COLUMN "public"."MarineEcologicalRestorationProjects"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."MarineEcologicalRestorationProjects"."MainRestorationContent" IS '主要修复内容';
COMMENT ON COLUMN "public"."MarineEcologicalRestorationProjects"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."MarineEcologicalRestorationProjects"."City" IS '市';
COMMENT ON COLUMN "public"."MarineEcologicalRestorationProjects"."County" IS '县';

-- ----------------------------
-- Table structure for MarineEcologicalZoning
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineEcologicalZoning";
CREATE TABLE "public"."MarineEcologicalZoning" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ZoneName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ZoneLevel" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ZoneCode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineEcologicalZoning"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineEcologicalZoning"."ZoneName" IS '分区名称';
COMMENT ON COLUMN "public"."MarineEcologicalZoning"."ZoneLevel" IS '分区级别';
COMMENT ON COLUMN "public"."MarineEcologicalZoning"."ZoneCode" IS '分区编码';
COMMENT ON COLUMN "public"."MarineEcologicalZoning"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."MarineEcologicalZoning"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MarineElements
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineElements";
CREATE TABLE "public"."MarineElements" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Category" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date
)
;
COMMENT ON COLUMN "public"."MarineElements"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineElements"."Name" IS '名称';
COMMENT ON COLUMN "public"."MarineElements"."Category" IS '类别';
COMMENT ON COLUMN "public"."MarineElements"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."MarineElements"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."MarineElements"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."MarineElements"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MarineEnvironmentalNoise
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineEnvironmentalNoise";
CREATE TABLE "public"."MarineEnvironmentalNoise" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "NoiseBandSoundPressureLevel" float8 NOT NULL,
  "NoiseSoundPressureSpectrumLevel" float8 NOT NULL,
  "FlowVelocity" float8 NOT NULL,
  "FlowDirection" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SeaCondition" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WindSpeed" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."NoiseBandSoundPressureLevel" IS '噪声频带声压级';
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."NoiseSoundPressureSpectrumLevel" IS '噪声声压谱级';
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."FlowVelocity" IS '流速';
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."FlowDirection" IS '流向';
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."SeaCondition" IS '海况';
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."WindSpeed" IS '风速';
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."MarineEnvironmentalNoise"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for MarineFunctionalZoning
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineFunctionalZoning";
CREATE TABLE "public"."MarineFunctionalZoning" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "FunctionalZoneName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "FunctionalZoneType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Area" float8 NOT NULL,
  "ShorelineLength" float8 NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineFunctionalZoning"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineFunctionalZoning"."FunctionalZoneName" IS '功能区名称';
COMMENT ON COLUMN "public"."MarineFunctionalZoning"."FunctionalZoneType" IS '功能区类型';
COMMENT ON COLUMN "public"."MarineFunctionalZoning"."Area" IS '面积';
COMMENT ON COLUMN "public"."MarineFunctionalZoning"."ShorelineLength" IS '岸线长度';
COMMENT ON COLUMN "public"."MarineFunctionalZoning"."Province" IS '所属省';
COMMENT ON COLUMN "public"."MarineFunctionalZoning"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MarineGravity
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineGravity";
CREATE TABLE "public"."MarineGravity" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Speed" float8 NOT NULL,
  "Course" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "NormalGravityValue" float8 NOT NULL,
  "SpatialAnomalyValue" float8 NOT NULL,
  "BouguerAnomalyValue" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineGravity"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineGravity"."Speed" IS '航速';
COMMENT ON COLUMN "public"."MarineGravity"."Course" IS '航向';
COMMENT ON COLUMN "public"."MarineGravity"."NormalGravityValue" IS '正常重力值';
COMMENT ON COLUMN "public"."MarineGravity"."SpatialAnomalyValue" IS '空间异常值';
COMMENT ON COLUMN "public"."MarineGravity"."BouguerAnomalyValue" IS '布格异常值';
COMMENT ON COLUMN "public"."MarineGravity"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."MarineGravity"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."MarineGravity"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for MarineLuminescence
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineLuminescence";
CREATE TABLE "public"."MarineLuminescence" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "LuminescenceType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "LuminescenceIntensity" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SeaCondition" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WaterDepth" float8 NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineLuminescence"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineLuminescence"."LuminescenceType" IS '发光类型';
COMMENT ON COLUMN "public"."MarineLuminescence"."LuminescenceIntensity" IS '发光强度';
COMMENT ON COLUMN "public"."MarineLuminescence"."SeaCondition" IS '海况';
COMMENT ON COLUMN "public"."MarineLuminescence"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."MarineLuminescence"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."MarineLuminescence"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."MarineLuminescence"."WaterDepth" IS '水深';
COMMENT ON COLUMN "public"."MarineLuminescence"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MarineMagnetism
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineMagnetism";
CREATE TABLE "public"."MarineMagnetism" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "VoyageNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Speed" float8 NOT NULL,
  "Course" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "TotalMagneticFieldValue" float8 NOT NULL,
  "NormalGeomagneticValue" float8 NOT NULL,
  "GeomagneticAnomalyValue" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineMagnetism"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineMagnetism"."VoyageNumber" IS '航次号';
COMMENT ON COLUMN "public"."MarineMagnetism"."Speed" IS '航速';
COMMENT ON COLUMN "public"."MarineMagnetism"."Course" IS '航向';
COMMENT ON COLUMN "public"."MarineMagnetism"."TotalMagneticFieldValue" IS '总磁场值';
COMMENT ON COLUMN "public"."MarineMagnetism"."NormalGeomagneticValue" IS '地磁正常值';
COMMENT ON COLUMN "public"."MarineMagnetism"."GeomagneticAnomalyValue" IS '地磁异常值';
COMMENT ON COLUMN "public"."MarineMagnetism"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."MarineMagnetism"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."MarineMagnetism"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for MarineProtectedAreas
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineProtectedAreas";
CREATE TABLE "public"."MarineProtectedAreas" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "FunctionalZoneName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ReserveName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Type" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ProtectionObject" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Level" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "AdministrativeDepartment" varchar(255) COLLATE "pg_catalog"."default",
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineProtectedAreas"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineProtectedAreas"."FunctionalZoneName" IS '功能分区名称';
COMMENT ON COLUMN "public"."MarineProtectedAreas"."ReserveName" IS '保护区名称';
COMMENT ON COLUMN "public"."MarineProtectedAreas"."Type" IS '类型';
COMMENT ON COLUMN "public"."MarineProtectedAreas"."ProtectionObject" IS '保护对象';
COMMENT ON COLUMN "public"."MarineProtectedAreas"."Level" IS '级别';
COMMENT ON COLUMN "public"."MarineProtectedAreas"."AdministrativeDepartment" IS '主管部门';
COMMENT ON COLUMN "public"."MarineProtectedAreas"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for MarineSoundEnergyPropagationLoss
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineSoundEnergyPropagationLoss";
CREATE TABLE "public"."MarineSoundEnergyPropagationLoss" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DistanceBetweenTransmitterAndReceiver" float8 NOT NULL,
  "SoundSourceDepth" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "LaunchPositionLongitude" float8 NOT NULL,
  "LaunchPositionLatitude" float8 NOT NULL,
  "WaterDepthAtTheLaunchPosition" float8 NOT NULL,
  "ReceivingPositionLongitude" float8 NOT NULL,
  "ReceivingPositionLatitude" float8 NOT NULL,
  "ReceivingPositionWaterDepth" float8 NOT NULL,
  "SoundPropagationLoss" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."DistanceBetweenTransmitterAndReceiver" IS '发射点与接收点距离';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."SoundSourceDepth" IS '声源深度';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."LaunchPositionLongitude" IS '发射位置经度';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."LaunchPositionLatitude" IS '发射位置纬度';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."WaterDepthAtTheLaunchPosition" IS '发射位置水深';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."ReceivingPositionLongitude" IS '接收位置经度';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."ReceivingPositionLatitude" IS '接收位置纬度';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."ReceivingPositionWaterDepth" IS '接收位置水深';
COMMENT ON COLUMN "public"."MarineSoundEnergyPropagationLoss"."SoundPropagationLoss" IS '声传播损失';

-- ----------------------------
-- Table structure for MarineTourismResources
-- ----------------------------
DROP TABLE IF EXISTS "public"."MarineTourismResources";
CREATE TABLE "public"."MarineTourismResources" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "LandscapeName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Type" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."MarineTourismResources"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."MarineTourismResources"."LandscapeName" IS '景观名称';
COMMENT ON COLUMN "public"."MarineTourismResources"."Type" IS '类型';
COMMENT ON COLUMN "public"."MarineTourismResources"."Province" IS '省';
COMMENT ON COLUMN "public"."MarineTourismResources"."City" IS '市';
COMMENT ON COLUMN "public"."MarineTourismResources"."County" IS '县';

-- ----------------------------
-- Table structure for MaritimeSilkRoadChannelTideForecastStations
-- ----------------------------
DROP TABLE IF EXISTS "public"."MaritimeSilkRoadChannelTideForecastStations";
CREATE TABLE "public"."MaritimeSilkRoadChannelTideForecastStations" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "StandardName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "EnglishName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MaritimeSilkRoadChannelTideForecastStations"."Identifier" IS '实体唯一的标识代码';
COMMENT ON COLUMN "public"."MaritimeSilkRoadChannelTideForecastStations"."StandardName" IS '海上丝绸之路航道潮流预报站点的标准名称';
COMMENT ON COLUMN "public"."MaritimeSilkRoadChannelTideForecastStations"."EnglishName" IS '海上丝绸之路航道潮流预报站点的英文名称';
COMMENT ON COLUMN "public"."MaritimeSilkRoadChannelTideForecastStations"."BelongingSeaArea" IS '站点所属的海域';
COMMENT ON COLUMN "public"."MaritimeSilkRoadChannelTideForecastStations"."Longitude" IS '站点的经度位置';
COMMENT ON COLUMN "public"."MaritimeSilkRoadChannelTideForecastStations"."Latitude" IS '站点的纬度位置';
COMMENT ON COLUMN "public"."MaritimeSilkRoadChannelTideForecastStations"."DataSource" IS '站点数据的来源';
COMMENT ON COLUMN "public"."MaritimeSilkRoadChannelTideForecastStations"."ObservationTime" IS '对站点进行观测的时间';

-- ----------------------------
-- Table structure for MaritimeSilkRoadPortTideForecastStations
-- ----------------------------
DROP TABLE IF EXISTS "public"."MaritimeSilkRoadPortTideForecastStations";
CREATE TABLE "public"."MaritimeSilkRoadPortTideForecastStations" (
  "identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "StandardName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "EnglishName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."MaritimeSilkRoadPortTideForecastStations"."identifier" IS '实体唯一的标识代码';
COMMENT ON COLUMN "public"."MaritimeSilkRoadPortTideForecastStations"."StandardName" IS '海上丝绸之路港口潮汐预报站点的标准名称';
COMMENT ON COLUMN "public"."MaritimeSilkRoadPortTideForecastStations"."EnglishName" IS '海上丝绸之路港口潮汐预报站点的英文名称';
COMMENT ON COLUMN "public"."MaritimeSilkRoadPortTideForecastStations"."BelongingSeaArea" IS '站点所属的海域';
COMMENT ON COLUMN "public"."MaritimeSilkRoadPortTideForecastStations"."Longitude" IS '站点的经度位置';
COMMENT ON COLUMN "public"."MaritimeSilkRoadPortTideForecastStations"."Latitude" IS '站点的纬度位置';
COMMENT ON COLUMN "public"."MaritimeSilkRoadPortTideForecastStations"."DataSource" IS '站点数据的来源';
COMMENT ON COLUMN "public"."MaritimeSilkRoadPortTideForecastStations"."ObservationTime" IS '对站点进行观测的时间';

-- ----------------------------
-- Table structure for Microorganisms
-- ----------------------------
DROP TABLE IF EXISTS "public"."Microorganisms";
CREATE TABLE "public"."Microorganisms" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MicroorganismType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MicroorganismDensity" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."Microorganisms"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Microorganisms"."MicroorganismType" IS '微生物类型';
COMMENT ON COLUMN "public"."Microorganisms"."MicroorganismDensity" IS '微生物密度';
COMMENT ON COLUMN "public"."Microorganisms"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."Microorganisms"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."Microorganisms"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for Nekton
-- ----------------------------
DROP TABLE IF EXISTS "public"."Nekton";
CREATE TABLE "public"."Nekton" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "NektonType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "NektonDensity" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."Nekton"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Nekton"."NektonType" IS '游泳动物类型';
COMMENT ON COLUMN "public"."Nekton"."NektonDensity" IS '游泳动物密度';
COMMENT ON COLUMN "public"."Nekton"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."Nekton"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."Nekton"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for OceanBuoys
-- ----------------------------
DROP TABLE IF EXISTS "public"."OceanBuoys";
CREATE TABLE "public"."OceanBuoys" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BuoyStationCode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "PlatformType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingBureau" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationElements" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."OceanBuoys"."Identifier" IS '实体唯一的标识代码';
COMMENT ON COLUMN "public"."OceanBuoys"."BuoyStationCode" IS '海洋浮标站对应的代码';
COMMENT ON COLUMN "public"."OceanBuoys"."PlatformType" IS '海洋浮标的平台类型';
COMMENT ON COLUMN "public"."OceanBuoys"."BelongingBureau" IS '海洋浮标所属的局名称';
COMMENT ON COLUMN "public"."OceanBuoys"."ObservationElements" IS '海洋浮标进行观测的要素';
COMMENT ON COLUMN "public"."OceanBuoys"."Longitude" IS '海洋浮标的经度位置';
COMMENT ON COLUMN "public"."OceanBuoys"."Latitude" IS '海洋浮标的纬度位置';
COMMENT ON COLUMN "public"."OceanBuoys"."DataSource" IS '海洋浮标数据的来源';
COMMENT ON COLUMN "public"."OceanBuoys"."ObservationTime" IS '对海洋浮标进行观测的时间';

-- ----------------------------
-- Table structure for OceanCurrents
-- ----------------------------
DROP TABLE IF EXISTS "public"."OceanCurrents";
CREATE TABLE "public"."OceanCurrents" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CurrentSpeed" float8 NOT NULL,
  "CurrentDirection" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SeaCondition" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WindSpeed" float8 NOT NULL,
  "WindDirection" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."OceanCurrents"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."OceanCurrents"."CurrentSpeed" IS '流速';
COMMENT ON COLUMN "public"."OceanCurrents"."CurrentDirection" IS '流向';
COMMENT ON COLUMN "public"."OceanCurrents"."SeaCondition" IS '海况';
COMMENT ON COLUMN "public"."OceanCurrents"."WindSpeed" IS '风速';
COMMENT ON COLUMN "public"."OceanCurrents"."WindDirection" IS '风向';
COMMENT ON COLUMN "public"."OceanCurrents"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."OceanCurrents"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."OceanCurrents"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."OceanCurrents"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for OceanRadar
-- ----------------------------
DROP TABLE IF EXISTS "public"."OceanRadar";
CREATE TABLE "public"."OceanRadar" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "StationName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "StationCode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingCentralStation" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CentralStationCode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingBureau" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ScanningArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."OceanRadar"."Identifier" IS '实体唯一的标识代码';
COMMENT ON COLUMN "public"."OceanRadar"."StationName" IS '海洋雷达站的具体名称';
COMMENT ON COLUMN "public"."OceanRadar"."StationCode" IS '海洋雷达站对应的代码';
COMMENT ON COLUMN "public"."OceanRadar"."BelongingCentralStation" IS '海洋雷达站所属的中心站名称';
COMMENT ON COLUMN "public"."OceanRadar"."CentralStationCode" IS '所属中心站对应的代码';
COMMENT ON COLUMN "public"."OceanRadar"."BelongingBureau" IS '海洋雷达站所属的局名称';
COMMENT ON COLUMN "public"."OceanRadar"."ScanningArea" IS '海洋雷达的测扫区域';
COMMENT ON COLUMN "public"."OceanRadar"."DataSource" IS '海洋雷达数据的来源';
COMMENT ON COLUMN "public"."OceanRadar"."ObservationTime" IS '对海洋雷达进行观测的时间';

-- ----------------------------
-- Table structure for OceanStations
-- ----------------------------
DROP TABLE IF EXISTS "public"."OceanStations";
CREATE TABLE "public"."OceanStations" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "StationName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "StationCode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingCenterStation" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CenterStationCode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BelongingBureau" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."OceanStations"."Identifier" IS '实体唯一的标识代码';
COMMENT ON COLUMN "public"."OceanStations"."StationName" IS '海洋台站的具体名称';
COMMENT ON COLUMN "public"."OceanStations"."StationCode" IS '海洋台站对应的代码';
COMMENT ON COLUMN "public"."OceanStations"."BelongingCenterStation" IS '海洋台站所属的中心站名称';
COMMENT ON COLUMN "public"."OceanStations"."CenterStationCode" IS '所属中心站对应的代码';
COMMENT ON COLUMN "public"."OceanStations"."BelongingBureau" IS '海洋台站所属的局名称';
COMMENT ON COLUMN "public"."OceanStations"."ObservationTime" IS '对海洋台站进行观测的时间';

-- ----------------------------
-- Table structure for OceanThermalEnergy
-- ----------------------------
DROP TABLE IF EXISTS "public"."OceanThermalEnergy";
CREATE TABLE "public"."OceanThermalEnergy" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MaxThermalEnergyReserve" float8 NOT NULL,
  "MinThermalEnergyReserve" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."OceanThermalEnergy"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."OceanThermalEnergy"."MaxThermalEnergyReserve" IS '温差能蕴藏量最大值';
COMMENT ON COLUMN "public"."OceanThermalEnergy"."MinThermalEnergyReserve" IS '温差能蕴藏量最小值';
COMMENT ON COLUMN "public"."OceanThermalEnergy"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."OceanThermalEnergy"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."OceanThermalEnergy"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for OceanWaves
-- ----------------------------
DROP TABLE IF EXISTS "public"."OceanWaves";
CREATE TABLE "public"."OceanWaves" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SignificantWaveHeight" float8 NOT NULL,
  "MaximumWaveHeight" float8 NOT NULL,
  "WaveDirection" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WaveType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WaveLevel" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SignificantWavePeriod" float8,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."OceanWaves"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."OceanWaves"."SignificantWaveHeight" IS '有效波高';
COMMENT ON COLUMN "public"."OceanWaves"."MaximumWaveHeight" IS '最大波高';
COMMENT ON COLUMN "public"."OceanWaves"."WaveDirection" IS '波向';
COMMENT ON COLUMN "public"."OceanWaves"."WaveType" IS '波型';
COMMENT ON COLUMN "public"."OceanWaves"."WaveLevel" IS '波级';
COMMENT ON COLUMN "public"."OceanWaves"."SignificantWavePeriod" IS '有效波周期';
COMMENT ON COLUMN "public"."OceanWaves"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."OceanWaves"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."OceanWaves"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for OffshoreWindEnergy
-- ----------------------------
DROP TABLE IF EXISTS "public"."OffshoreWindEnergy";
CREATE TABLE "public"."OffshoreWindEnergy" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MaxOceanWindPowerDensity" float8 NOT NULL,
  "MinOceanWindPowerDensity" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."OffshoreWindEnergy"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."OffshoreWindEnergy"."MaxOceanWindPowerDensity" IS '海洋风能功率密度最大值';
COMMENT ON COLUMN "public"."OffshoreWindEnergy"."MinOceanWindPowerDensity" IS '海洋风能功率密度最小值';
COMMENT ON COLUMN "public"."OffshoreWindEnergy"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."OffshoreWindEnergy"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."OffshoreWindEnergy"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for Phytoplankton
-- ----------------------------
DROP TABLE IF EXISTS "public"."Phytoplankton";
CREATE TABLE "public"."Phytoplankton" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "PhytoplanktonType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "PhytoplanktonDensity" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."Phytoplankton"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Phytoplankton"."PhytoplanktonType" IS '浮游植物类型';
COMMENT ON COLUMN "public"."Phytoplankton"."PhytoplanktonDensity" IS '浮游植物密度';
COMMENT ON COLUMN "public"."Phytoplankton"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."Phytoplankton"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."Phytoplankton"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for ProvincialDemarcationLines
-- ----------------------------
DROP TABLE IF EXISTS "public"."ProvincialDemarcationLines";
CREATE TABLE "public"."ProvincialDemarcationLines" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "BoundaryName" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."ProvincialDemarcationLines"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."ProvincialDemarcationLines"."BoundaryName" IS '界线名称';
COMMENT ON COLUMN "public"."ProvincialDemarcationLines"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for RareAndEndangeredSpecies
-- ----------------------------
DROP TABLE IF EXISTS "public"."RareAndEndangeredSpecies";
CREATE TABLE "public"."RareAndEndangeredSpecies" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Type" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ConservationGoal" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date
)
;
COMMENT ON COLUMN "public"."RareAndEndangeredSpecies"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."RareAndEndangeredSpecies"."Name" IS '名称';
COMMENT ON COLUMN "public"."RareAndEndangeredSpecies"."Type" IS '类型';
COMMENT ON COLUMN "public"."RareAndEndangeredSpecies"."ConservationGoal" IS '保护目标';
COMMENT ON COLUMN "public"."RareAndEndangeredSpecies"."Province" IS '省';
COMMENT ON COLUMN "public"."RareAndEndangeredSpecies"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."RareAndEndangeredSpecies"."City" IS '市';
COMMENT ON COLUMN "public"."RareAndEndangeredSpecies"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for SalinityGradientEnergy
-- ----------------------------
DROP TABLE IF EXISTS "public"."SalinityGradientEnergy";
CREATE TABLE "public"."SalinityGradientEnergy" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Code" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SalinityGradientPower" float8 NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."SalinityGradientEnergy"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SalinityGradientEnergy"."Name" IS '名称';
COMMENT ON COLUMN "public"."SalinityGradientEnergy"."Code" IS '代码';
COMMENT ON COLUMN "public"."SalinityGradientEnergy"."SalinityGradientPower" IS '盐差能功率';
COMMENT ON COLUMN "public"."SalinityGradientEnergy"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SalinityGradientEnergy"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."SalinityGradientEnergy"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."SalinityGradientEnergy"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."SalinityGradientEnergy"."BelongingSeaArea" IS '所属海区';

-- ----------------------------
-- Table structure for SeaSurfaceIlluminance
-- ----------------------------
DROP TABLE IF EXISTS "public"."SeaSurfaceIlluminance";
CREATE TABLE "public"."SeaSurfaceIlluminance" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SurfaceIlluminance" float8 NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."SeaSurfaceIlluminance"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SeaSurfaceIlluminance"."SurfaceIlluminance" IS '表面照度';
COMMENT ON COLUMN "public"."SeaSurfaceIlluminance"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SeaSurfaceIlluminance"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."SeaSurfaceIlluminance"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for SeaSurfaceMeteorology
-- ----------------------------
DROP TABLE IF EXISTS "public"."SeaSurfaceMeteorology";
CREATE TABLE "public"."SeaSurfaceMeteorology" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SeaSurfaceEffectiveVisibility" float8 NOT NULL,
  "SeaSurfaceMinimumVisibility" float8 NOT NULL,
  "TotalCloudCover" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "LowCloudCover" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CloudShape" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WindDirection" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WindSpeed" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."SeaSurfaceEffectiveVisibility" IS '海面有效能见度';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."SeaSurfaceMinimumVisibility" IS '海面最小能见度';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."TotalCloudCover" IS '总云量';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."LowCloudCover" IS '低云量';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."CloudShape" IS '云状';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."WindDirection" IS '风向';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."WindSpeed" IS '风速';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SeaSurfaceMeteorology"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for SeaUsageMonitoringData
-- ----------------------------
DROP TABLE IF EXISTS "public"."SeaUsageMonitoringData";
CREATE TABLE "public"."SeaUsageMonitoringData" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WaysOfUsingTheSea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SeaUseTypeCoding" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "NewSeaAreaAddedSeaUseTypeCoding" float8 NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."SeaUsageMonitoringData"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SeaUsageMonitoringData"."WaysOfUsingTheSea" IS '用海方式';
COMMENT ON COLUMN "public"."SeaUsageMonitoringData"."SeaUseTypeCoding" IS '用海类型编码';
COMMENT ON COLUMN "public"."SeaUsageMonitoringData"."NewSeaAreaAddedSeaUseTypeCoding" IS '新增用海面积';
COMMENT ON COLUMN "public"."SeaUsageMonitoringData"."Province" IS '省';
COMMENT ON COLUMN "public"."SeaUsageMonitoringData"."City" IS '市';
COMMENT ON COLUMN "public"."SeaUsageMonitoringData"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for SeagrassBed
-- ----------------------------
DROP TABLE IF EXISTS "public"."SeagrassBed";
CREATE TABLE "public"."SeagrassBed" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Area" float8 NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Remarks" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "City" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "County" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."SeagrassBed"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SeagrassBed"."Name" IS '名称';
COMMENT ON COLUMN "public"."SeagrassBed"."Area" IS '面积';
COMMENT ON COLUMN "public"."SeagrassBed"."Province" IS '省';
COMMENT ON COLUMN "public"."SeagrassBed"."Remarks" IS '备注';
COMMENT ON COLUMN "public"."SeagrassBed"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."SeagrassBed"."City" IS '市';
COMMENT ON COLUMN "public"."SeagrassBed"."County" IS '县';
COMMENT ON COLUMN "public"."SeagrassBed"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for SeawaterSoundSpeed
-- ----------------------------
DROP TABLE IF EXISTS "public"."SeawaterSoundSpeed";
CREATE TABLE "public"."SeawaterSoundSpeed" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CalculatedSoundSpeed" float8 NOT NULL,
  "MeasuredSoundSpeed" float8 NOT NULL,
  "Temperature" float8 NOT NULL,
  "Salinity" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."SeawaterSoundSpeed"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SeawaterSoundSpeed"."CalculatedSoundSpeed" IS '计算声速';
COMMENT ON COLUMN "public"."SeawaterSoundSpeed"."MeasuredSoundSpeed" IS '实测声速';
COMMENT ON COLUMN "public"."SeawaterSoundSpeed"."Temperature" IS '温度';
COMMENT ON COLUMN "public"."SeawaterSoundSpeed"."Salinity" IS '盐度';
COMMENT ON COLUMN "public"."SeawaterSoundSpeed"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."SeawaterSoundSpeed"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."SeawaterSoundSpeed"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SeawaterSoundSpeed"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for SeawaterTemperatureSalinity
-- ----------------------------
DROP TABLE IF EXISTS "public"."SeawaterTemperatureSalinity";
CREATE TABLE "public"."SeawaterTemperatureSalinity" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Temperature" float8 NOT NULL,
  "DewPointHumidity" float8 NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "Salinity" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WaterDepth" float8 NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."SeawaterTemperatureSalinity"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SeawaterTemperatureSalinity"."Temperature" IS '温度';
COMMENT ON COLUMN "public"."SeawaterTemperatureSalinity"."DewPointHumidity" IS '露点湿度';
COMMENT ON COLUMN "public"."SeawaterTemperatureSalinity"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SeawaterTemperatureSalinity"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."SeawaterTemperatureSalinity"."Salinity" IS '盐度';
COMMENT ON COLUMN "public"."SeawaterTemperatureSalinity"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."SeawaterTemperatureSalinity"."WaterDepth" IS '水深';
COMMENT ON COLUMN "public"."SeawaterTemperatureSalinity"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for SubmarineAcousticSedimentAttenuation
-- ----------------------------
DROP TABLE IF EXISTS "public"."SubmarineAcousticSedimentAttenuation";
CREATE TABLE "public"."SubmarineAcousticSedimentAttenuation" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SoundAttenuationCoefficient" float8 NOT NULL,
  "SoundWaveFrequency" float8 NOT NULL,
  "SedimentThickness" float8 NOT NULL,
  "WaterDepth" float8 NOT NULL,
  "SeaCondition" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentAttenuation"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentAttenuation"."SoundAttenuationCoefficient" IS '声衰减系数';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentAttenuation"."SoundWaveFrequency" IS '声波频率';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentAttenuation"."SedimentThickness" IS '沉积物厚度';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentAttenuation"."WaterDepth" IS '水深';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentAttenuation"."SeaCondition" IS '海况等级';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentAttenuation"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentAttenuation"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentAttenuation"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for SubmarineAcousticSedimentSoundSpeed
-- ----------------------------
DROP TABLE IF EXISTS "public"."SubmarineAcousticSedimentSoundSpeed";
CREATE TABLE "public"."SubmarineAcousticSedimentSoundSpeed" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SoundSpeed" float8 NOT NULL,
  "SoundWaveFrequency" float8 NOT NULL,
  "SedimentThickness" float8 NOT NULL,
  "WaterDepth" float8 NOT NULL,
  "SeaCondition" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentSoundSpeed"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentSoundSpeed"."SoundSpeed" IS '声速';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentSoundSpeed"."SoundWaveFrequency" IS '声波频率';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentSoundSpeed"."SedimentThickness" IS '沉积物厚度';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentSoundSpeed"."WaterDepth" IS '水深';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentSoundSpeed"."SeaCondition" IS '海况等级';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentSoundSpeed"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentSoundSpeed"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SubmarineAcousticSedimentSoundSpeed"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for SubmarineChemicalElements
-- ----------------------------
DROP TABLE IF EXISTS "public"."SubmarineChemicalElements";
CREATE TABLE "public"."SubmarineChemicalElements" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MaxElementValue" float8 NOT NULL,
  "MinElementValue" float8 NOT NULL,
  "Grade" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."SubmarineChemicalElements"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SubmarineChemicalElements"."MaxElementValue" IS '要素最大值';
COMMENT ON COLUMN "public"."SubmarineChemicalElements"."MinElementValue" IS '要素最小值';
COMMENT ON COLUMN "public"."SubmarineChemicalElements"."Grade" IS '级别';
COMMENT ON COLUMN "public"."SubmarineChemicalElements"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SubmarineChemicalElements"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."SubmarineChemicalElements"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."SubmarineChemicalElements"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for SubmarineMetalMines
-- ----------------------------
DROP TABLE IF EXISTS "public"."SubmarineMetalMines";
CREATE TABLE "public"."SubmarineMetalMines" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ResourceReserves" float8 NOT NULL,
  "DistributionArea" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MiningStatus" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."SubmarineMetalMines"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SubmarineMetalMines"."ResourceReserves" IS '资源储量';
COMMENT ON COLUMN "public"."SubmarineMetalMines"."DistributionArea" IS '分布面积';
COMMENT ON COLUMN "public"."SubmarineMetalMines"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."SubmarineMetalMines"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."SubmarineMetalMines"."MiningStatus" IS '开采状态';
COMMENT ON COLUMN "public"."SubmarineMetalMines"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for SubmarineOilAndGas
-- ----------------------------
DROP TABLE IF EXISTS "public"."SubmarineOilAndGas";
CREATE TABLE "public"."SubmarineOilAndGas" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ResourceReserves" float8 NOT NULL,
  "DistributionArea" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."SubmarineOilAndGas"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SubmarineOilAndGas"."ResourceReserves" IS '资源储量';
COMMENT ON COLUMN "public"."SubmarineOilAndGas"."DistributionArea" IS '分布面积';
COMMENT ON COLUMN "public"."SubmarineOilAndGas"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."SubmarineOilAndGas"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."SubmarineOilAndGas"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for SubmarinePhosphateMines
-- ----------------------------
DROP TABLE IF EXISTS "public"."SubmarinePhosphateMines";
CREATE TABLE "public"."SubmarinePhosphateMines" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ResourceReserves" float8 NOT NULL,
  "DistributionArea" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."SubmarinePhosphateMines"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SubmarinePhosphateMines"."ResourceReserves" IS '资源储量';
COMMENT ON COLUMN "public"."SubmarinePhosphateMines"."DistributionArea" IS '分布面积';
COMMENT ON COLUMN "public"."SubmarinePhosphateMines"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."SubmarinePhosphateMines"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."SubmarinePhosphateMines"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for SubmarineSedimentGrainSize
-- ----------------------------
DROP TABLE IF EXISTS "public"."SubmarineSedimentGrainSize";
CREATE TABLE "public"."SubmarineSedimentGrainSize" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MaxGrainSize" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MinGrainSize" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Grade" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date
)
;
COMMENT ON COLUMN "public"."SubmarineSedimentGrainSize"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SubmarineSedimentGrainSize"."MaxGrainSize" IS '粒度最大值';
COMMENT ON COLUMN "public"."SubmarineSedimentGrainSize"."MinGrainSize" IS '粒度最小值';
COMMENT ON COLUMN "public"."SubmarineSedimentGrainSize"."Grade" IS '级别';
COMMENT ON COLUMN "public"."SubmarineSedimentGrainSize"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SubmarineSedimentGrainSize"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."SubmarineSedimentGrainSize"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."SubmarineSedimentGrainSize"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for SubmarineSedimentTypes
-- ----------------------------
DROP TABLE IF EXISTS "public"."SubmarineSedimentTypes";
CREATE TABLE "public"."SubmarineSedimentTypes" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SedimentType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."SubmarineSedimentTypes"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SubmarineSedimentTypes"."SedimentType" IS '沉积物类型';
COMMENT ON COLUMN "public"."SubmarineSedimentTypes"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SubmarineSedimentTypes"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."SubmarineSedimentTypes"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."SubmarineSedimentTypes"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for SuspendedMatterSection
-- ----------------------------
DROP TABLE IF EXISTS "public"."SuspendedMatterSection";
CREATE TABLE "public"."SuspendedMatterSection" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ElementValue" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "ObservationLayerDepth" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."SuspendedMatterSection"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SuspendedMatterSection"."ElementValue" IS '要素值';
COMMENT ON COLUMN "public"."SuspendedMatterSection"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."SuspendedMatterSection"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SuspendedMatterSection"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."SuspendedMatterSection"."ObservationLayerDepth" IS '观测深度';
COMMENT ON COLUMN "public"."SuspendedMatterSection"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for SuspendedMatterSurvey
-- ----------------------------
DROP TABLE IF EXISTS "public"."SuspendedMatterSurvey";
CREATE TABLE "public"."SuspendedMatterSurvey" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MaxElementValue" float8 NOT NULL,
  "MinElementValue" float8 NOT NULL,
  "Level" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL,
  "ObservationLayerDepth" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."SuspendedMatterSurvey"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."SuspendedMatterSurvey"."MaxElementValue" IS '要素最大值';
COMMENT ON COLUMN "public"."SuspendedMatterSurvey"."MinElementValue" IS '要素最小值';
COMMENT ON COLUMN "public"."SuspendedMatterSurvey"."Level" IS '级别';
COMMENT ON COLUMN "public"."SuspendedMatterSurvey"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."SuspendedMatterSurvey"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."SuspendedMatterSurvey"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."SuspendedMatterSurvey"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."SuspendedMatterSurvey"."ObservationLayerDepth" IS '观测层深度';

-- ----------------------------
-- Table structure for TerritorialSeaBaselinePoints
-- ----------------------------
DROP TABLE IF EXISTS "public"."TerritorialSeaBaselinePoints";
CREATE TABLE "public"."TerritorialSeaBaselinePoints" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Country" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "PublicationDate" date NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."TerritorialSeaBaselinePoints"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."TerritorialSeaBaselinePoints"."Name" IS '名称';
COMMENT ON COLUMN "public"."TerritorialSeaBaselinePoints"."Country" IS '国家';
COMMENT ON COLUMN "public"."TerritorialSeaBaselinePoints"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."TerritorialSeaBaselinePoints"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."TerritorialSeaBaselinePoints"."PublicationDate" IS '公布日期';
COMMENT ON COLUMN "public"."TerritorialSeaBaselinePoints"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for TerritorialSeaBaselines
-- ----------------------------
DROP TABLE IF EXISTS "public"."TerritorialSeaBaselines";
CREATE TABLE "public"."TerritorialSeaBaselines" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Country" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "PublicationDate" date NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Level" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "CompetentDepartment" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."TerritorialSeaBaselines"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."TerritorialSeaBaselines"."Name" IS '名称';
COMMENT ON COLUMN "public"."TerritorialSeaBaselines"."Country" IS '国家';
COMMENT ON COLUMN "public"."TerritorialSeaBaselines"."PublicationDate" IS '公布日期';
COMMENT ON COLUMN "public"."TerritorialSeaBaselines"."DataSource" IS '数据来源';
COMMENT ON COLUMN "public"."TerritorialSeaBaselines"."Level" IS '级别';
COMMENT ON COLUMN "public"."TerritorialSeaBaselines"."CompetentDepartment" IS '主管部门';

-- ----------------------------
-- Table structure for TidalEnergy
-- ----------------------------
DROP TABLE IF EXISTS "public"."TidalEnergy";
CREATE TABLE "public"."TidalEnergy" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MaxTidalEnergyPowerDensity" float8 NOT NULL,
  "MinTidalEnergyPowerDensity" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."TidalEnergy"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."TidalEnergy"."MaxTidalEnergyPowerDensity" IS '潮汐能功率密度最大值';
COMMENT ON COLUMN "public"."TidalEnergy"."MinTidalEnergyPowerDensity" IS '潮汐能功率密度最小值';
COMMENT ON COLUMN "public"."TidalEnergy"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."TidalEnergy"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."TidalEnergy"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for TransparencyAndWaterColor
-- ----------------------------
DROP TABLE IF EXISTS "public"."TransparencyAndWaterColor";
CREATE TABLE "public"."TransparencyAndWaterColor" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Transparency" float8 NOT NULL,
  "WaterColor" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "SeaCondition" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WaterDepth" float8 NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."TransparencyAndWaterColor"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."TransparencyAndWaterColor"."Transparency" IS '透明度';
COMMENT ON COLUMN "public"."TransparencyAndWaterColor"."WaterColor" IS '水色';
COMMENT ON COLUMN "public"."TransparencyAndWaterColor"."SeaCondition" IS '海况';
COMMENT ON COLUMN "public"."TransparencyAndWaterColor"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."TransparencyAndWaterColor"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."TransparencyAndWaterColor"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."TransparencyAndWaterColor"."WaterDepth" IS '水深';
COMMENT ON COLUMN "public"."TransparencyAndWaterColor"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for UpperAirMeteorology
-- ----------------------------
DROP TABLE IF EXISTS "public"."UpperAirMeteorology";
CREATE TABLE "public"."UpperAirMeteorology" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "UpperAirPressure" float8 NOT NULL,
  "Temperature" float8 NOT NULL,
  "RelativeHumidity" float8 NOT NULL,
  "DewPoint" float8 NOT NULL,
  "WindDirection" varchar(255) COLLATE "pg_catalog"."default",
  "WindSpeed" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL
)
;
COMMENT ON COLUMN "public"."UpperAirMeteorology"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."UpperAirMeteorology"."UpperAirPressure" IS '高空气压';
COMMENT ON COLUMN "public"."UpperAirMeteorology"."Temperature" IS '温度';
COMMENT ON COLUMN "public"."UpperAirMeteorology"."RelativeHumidity" IS '相对湿度';
COMMENT ON COLUMN "public"."UpperAirMeteorology"."DewPoint" IS '露点';
COMMENT ON COLUMN "public"."UpperAirMeteorology"."WindDirection" IS '风向';
COMMENT ON COLUMN "public"."UpperAirMeteorology"."WindSpeed" IS '风速';
COMMENT ON COLUMN "public"."UpperAirMeteorology"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."UpperAirMeteorology"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."UpperAirMeteorology"."Latitude" IS '纬度';

-- ----------------------------
-- Table structure for WaterDepthPoints
-- ----------------------------
DROP TABLE IF EXISTS "public"."WaterDepthPoints";
CREATE TABLE "public"."WaterDepthPoints" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Type" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Scale" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "WaterDepth" float8 NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."WaterDepthPoints"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."WaterDepthPoints"."Type" IS '类型';
COMMENT ON COLUMN "public"."WaterDepthPoints"."Scale" IS '比例尺';
COMMENT ON COLUMN "public"."WaterDepthPoints"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."WaterDepthPoints"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."WaterDepthPoints"."WaterDepth" IS '水深';
COMMENT ON COLUMN "public"."WaterDepthPoints"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for WaterLevel
-- ----------------------------
DROP TABLE IF EXISTS "public"."WaterLevel";
CREATE TABLE "public"."WaterLevel" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WaterLevelValue" float8 NOT NULL,
  "TotalPressure" float8 NOT NULL,
  "OnSiteWaterTemperature" float8 NOT NULL,
  "OnSiteAtmosphericPressure" float8 NOT NULL,
  "Longitude" float8 NOT NULL,
  "Latitude" float8 NOT NULL,
  "StationNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date NOT NULL
)
;
COMMENT ON COLUMN "public"."WaterLevel"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."WaterLevel"."WaterLevelValue" IS '水位';
COMMENT ON COLUMN "public"."WaterLevel"."TotalPressure" IS '总压强';
COMMENT ON COLUMN "public"."WaterLevel"."OnSiteWaterTemperature" IS '现场水温';
COMMENT ON COLUMN "public"."WaterLevel"."OnSiteAtmosphericPressure" IS '现场气压';
COMMENT ON COLUMN "public"."WaterLevel"."Longitude" IS '经度';
COMMENT ON COLUMN "public"."WaterLevel"."Latitude" IS '纬度';
COMMENT ON COLUMN "public"."WaterLevel"."StationNumber" IS '站号';
COMMENT ON COLUMN "public"."WaterLevel"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for WaveEnergy
-- ----------------------------
DROP TABLE IF EXISTS "public"."WaveEnergy";
CREATE TABLE "public"."WaveEnergy" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "MaxWavePowerDensity" float8 NOT NULL,
  "MinWavePowerDensity" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."WaveEnergy"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."WaveEnergy"."MaxWavePowerDensity" IS '波浪能功率密度最大值';
COMMENT ON COLUMN "public"."WaveEnergy"."MinWavePowerDensity" IS '波浪能功率密度最小值';
COMMENT ON COLUMN "public"."WaveEnergy"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."WaveEnergy"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."WaveEnergy"."DataSource" IS '数据来源';

-- ----------------------------
-- Table structure for Wetlands
-- ----------------------------
DROP TABLE IF EXISTS "public"."Wetlands";
CREATE TABLE "public"."Wetlands" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "PlotNumber" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "WetlandType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ConservationObjective" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Level" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "Area" float8 NOT NULL,
  "Province" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ObservationTime" date
)
;
COMMENT ON COLUMN "public"."Wetlands"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Wetlands"."PlotNumber" IS '图斑编号';
COMMENT ON COLUMN "public"."Wetlands"."WetlandType" IS '湿地类型';
COMMENT ON COLUMN "public"."Wetlands"."ConservationObjective" IS '保护目标';
COMMENT ON COLUMN "public"."Wetlands"."Level" IS '等级';
COMMENT ON COLUMN "public"."Wetlands"."Area" IS '面积';
COMMENT ON COLUMN "public"."Wetlands"."Province" IS '省';
COMMENT ON COLUMN "public"."Wetlands"."ObservationTime" IS '观测时间';

-- ----------------------------
-- Table structure for Zooplankton
-- ----------------------------
DROP TABLE IF EXISTS "public"."Zooplankton";
CREATE TABLE "public"."Zooplankton" (
  "Identifier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ZooplanktonType" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "ZooplanktonDensity" float8 NOT NULL,
  "ObservationTime" date NOT NULL,
  "BelongingSeaArea" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "DataSource" varchar(255) COLLATE "pg_catalog"."default" NOT NULL
)
;
COMMENT ON COLUMN "public"."Zooplankton"."Identifier" IS '标识码';
COMMENT ON COLUMN "public"."Zooplankton"."ZooplanktonType" IS '浮游动物类型';
COMMENT ON COLUMN "public"."Zooplankton"."ZooplanktonDensity" IS '浮游动物密度';
COMMENT ON COLUMN "public"."Zooplankton"."ObservationTime" IS '观测时间';
COMMENT ON COLUMN "public"."Zooplankton"."BelongingSeaArea" IS '所属海区';
COMMENT ON COLUMN "public"."Zooplankton"."DataSource" IS '数据来源';

-- ----------------------------
-- Primary Key structure for table CoralReefs
-- ----------------------------
ALTER TABLE "public"."CoralReefs" ADD CONSTRAINT "CoralReefs_pkey" PRIMARY KEY ("Identifier");

-- ----------------------------
-- Primary Key structure for table Gulf
-- ----------------------------
ALTER TABLE "public"."Gulf" ADD CONSTRAINT "Gulf_pkey" PRIMARY KEY ("Identifier");
