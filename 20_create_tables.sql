/* -----------------------------------------------------------------------------
   SR-Legacy (USDA National Nutrient Database for Standard Reference, Legacy)
   Table DDL based on SR-Legacy Documentation & User Guide (April/July 2018)
   Tables 2–13 define fields, types, nullability, and primary keys.
   ----------------------------------------------------------------------------- */

/* =========================
   1) SUPPORT TABLES
   ========================= */

-- Table 3: Food Group Description (FD_GROUP)
-- Key: FdGrp_Cd
CREATE TABLE FD_GROUP (
  FdGrp_Cd    VARCHAR2(4)   NOT NULL,
  FdGrp_Desc  VARCHAR2(60)  NOT NULL,
  CONSTRAINT PK_FD_GROUP PRIMARY KEY (FdGrp_Cd)
);

COMMENT ON TABLE  FD_GROUP IS 'SR-Legacy food group codes and descriptions (Table 3).';
COMMENT ON COLUMN FD_GROUP.FdGrp_Cd   IS '4-digit code identifying a food group (PK).';
COMMENT ON COLUMN FD_GROUP.FdGrp_Desc IS 'Name of food group.';

-- Table 5: LanguaL Factor Description (LANGDESC)
-- Key: Factor_Code
CREATE TABLE LANGDESC (
  Factor_Code  VARCHAR2(5)   NOT NULL,
  Description  VARCHAR2(140) NOT NULL,
  CONSTRAINT PK_LANGDESC PRIMARY KEY (Factor_Code)
);

COMMENT ON TABLE  LANGDESC IS 'SR-Legacy LanguaL factor code descriptions (Table 5).';
COMMENT ON COLUMN LANGDESC.Factor_Code IS 'LanguaL factor code (PK).';
COMMENT ON COLUMN LANGDESC.Description IS 'Description of LanguaL factor code.';

-- Table 8: Source Code (SRC_CD)
-- Key: Src_Cd
CREATE TABLE SRC_CD (
  Src_Cd      VARCHAR2(2)  NOT NULL,
  SrcCd_Desc  VARCHAR2(60) NOT NULL,
  CONSTRAINT PK_SRC_CD PRIMARY KEY (Src_Cd)
);

COMMENT ON TABLE  SRC_CD IS 'SR-Legacy nutrient data source/type codes (Table 8).';
COMMENT ON COLUMN SRC_CD.Src_Cd     IS '2-digit code indicating type of nutrient data (PK).';
COMMENT ON COLUMN SRC_CD.SrcCd_Desc IS 'Description of source code.';

-- Table 9: Data Derivation Code Description (DERIV_CD)
-- Key: Deriv_Cd
CREATE TABLE DERIV_CD (
  Deriv_Cd    VARCHAR2(4)   NOT NULL,
  Deriv_Desc  VARCHAR2(120) NULL,
  CONSTRAINT PK_DERIV_CD PRIMARY KEY (Deriv_Cd)
);

COMMENT ON TABLE  DERIV_CD IS 'SR-Legacy derivation codes describing how nutrient values were determined (Table 9).';
COMMENT ON COLUMN DERIV_CD.Deriv_Cd   IS 'Derivation code (PK).';
COMMENT ON COLUMN DERIV_CD.Deriv_Desc IS 'Description of derivation code.';

-- Table 7: Nutrient Definition (NUTR_DEF)
-- Key: Nutr_No
CREATE TABLE NUTR_DEF (
  Nutr_No   VARCHAR2(3)  NOT NULL,
  Units     VARCHAR2(7)  NOT NULL,
  Tagname   VARCHAR2(20) NULL,
  NutrDesc  VARCHAR2(60) NOT NULL,
  Num_Dec   NUMBER(1,0)  NOT NULL,
  SR_Order  NUMBER(6,0)  NOT NULL,
  CONSTRAINT PK_NUTR_DEF PRIMARY KEY (Nutr_No)
);

COMMENT ON TABLE  NUTR_DEF IS 'SR-Legacy nutrient master/definitions (Table 7).';
COMMENT ON COLUMN NUTR_DEF.Nutr_No  IS 'Unique 3-digit identifier code for a nutrient (PK).';
COMMENT ON COLUMN NUTR_DEF.Units    IS 'Units of measure (e.g., mg, g, µg).';
COMMENT ON COLUMN NUTR_DEF.Tagname  IS 'INFOODS tagnames (unique abbreviation), may be null.';
COMMENT ON COLUMN NUTR_DEF.NutrDesc IS 'Name of nutrient/food component.';
COMMENT ON COLUMN NUTR_DEF.Num_Dec  IS 'Number of decimal places to which nutrient values are rounded.';
COMMENT ON COLUMN NUTR_DEF.SR_Order IS 'Sort order used in SR reports.';

-- Table 13: Sources of Data (DATA_SRC)
-- Key: DataSrc_ID
CREATE TABLE DATA_SRC (
  DataSrc_ID   VARCHAR2(6)   NOT NULL,
  Authors      VARCHAR2(255) NULL,
  Title        VARCHAR2(255) NOT NULL,
  Year         VARCHAR2(4)   NULL,
  Journal      VARCHAR2(135) NULL,
  Vol_City     VARCHAR2(16)  NULL,
  Issue_State  VARCHAR2(5)   NULL,
  Start_Page   VARCHAR2(5)   NULL,
  End_Page     VARCHAR2(5)   NULL,
  CONSTRAINT PK_DATA_SRC PRIMARY KEY (DataSrc_ID)
);

COMMENT ON TABLE  DATA_SRC IS 'SR-Legacy bibliographic/source references (Table 13).';
COMMENT ON COLUMN DATA_SRC.DataSrc_ID  IS 'Unique identification number for the reference/source (PK).';
COMMENT ON COLUMN DATA_SRC.Authors     IS 'Authors or sponsoring organization.';
COMMENT ON COLUMN DATA_SRC.Title       IS 'Title of article or document.';
COMMENT ON COLUMN DATA_SRC.Year        IS 'Year of publication.';
COMMENT ON COLUMN DATA_SRC.Journal     IS 'Journal name.';
COMMENT ON COLUMN DATA_SRC.Vol_City    IS 'Volume number or city.';
COMMENT ON COLUMN DATA_SRC.Issue_State IS 'Issue number or state.';
COMMENT ON COLUMN DATA_SRC.Start_Page  IS 'Starting page.';
COMMENT ON COLUMN DATA_SRC.End_Page    IS 'Ending page.';

/* =========================
   2) CONTENT TABLES
   ========================= */

-- Table 2: Food Description (FOOD_DES)
-- Key: NDB_No
CREATE TABLE FOOD_DES (
  NDB_No        VARCHAR2(5)   NOT NULL,
  FdGrp_Cd      VARCHAR2(4)   NOT NULL,
  Long_Desc     VARCHAR2(200) NOT NULL,
  Shrt_Desc     VARCHAR2(60)  NOT NULL,
  ComName       VARCHAR2(100) NULL,
  ManufacName   VARCHAR2(65)  NULL,
  Survey        VARCHAR2(1)   NULL,
  Ref_desc      VARCHAR2(135) NULL,
  Refuse        NUMBER(2,0)   NULL,
  SciName       VARCHAR2(65)  NULL,
  N_Factor      NUMBER(4,2)   NULL,
  Pro_Factor    NUMBER(4,2)   NULL,
  Fat_Factor    NUMBER(4,2)   NULL,
  CHO_Factor    NUMBER(4,2)   NULL,
  CONSTRAINT PK_FOOD_DES PRIMARY KEY (NDB_No)
);

COMMENT ON TABLE  FOOD_DES IS 'SR-Legacy food master (descriptions, group, factors, refuse) (Table 2).';
COMMENT ON COLUMN FOOD_DES.NDB_No      IS '5-digit Nutrient Database number identifying a food item (PK; keep as text to preserve leading zeros).';
COMMENT ON COLUMN FOOD_DES.FdGrp_Cd    IS '4-digit food group code.';
COMMENT ON COLUMN FOOD_DES.Long_Desc   IS '200-character description of food item.';
COMMENT ON COLUMN FOOD_DES.Shrt_Desc   IS '60-character abbreviated description of food item.';
COMMENT ON COLUMN FOOD_DES.ComName     IS 'Other common/local names for the food.';
COMMENT ON COLUMN FOOD_DES.ManufacName IS 'Manufacturer name, when appropriate.';
COMMENT ON COLUMN FOOD_DES.Survey      IS 'Y if used in FNDDS (may be null/blank).';
COMMENT ON COLUMN FOOD_DES.Ref_desc    IS 'Description of inedible parts (refuse).';
COMMENT ON COLUMN FOOD_DES.Refuse      IS 'Percent refuse by weight.';
COMMENT ON COLUMN FOOD_DES.SciName     IS 'Scientific name (often raw form).';
COMMENT ON COLUMN FOOD_DES.N_Factor    IS 'Factor converting nitrogen to protein.';
COMMENT ON COLUMN FOOD_DES.Pro_Factor  IS 'Factor for calculating calories from protein.';
COMMENT ON COLUMN FOOD_DES.Fat_Factor  IS 'Factor for calculating calories from fat.';
COMMENT ON COLUMN FOOD_DES.CHO_Factor  IS 'Factor for calculating calories from carbohydrate.';

-- Table 4: LanguaL Factor (LANGUAL)
-- Key: (NDB_No, Factor_Code)
CREATE TABLE LANGUAL (
  NDB_No       VARCHAR2(5) NOT NULL,
  Factor_Code  VARCHAR2(5) NOT NULL,
  CONSTRAINT PK_LANGUAL PRIMARY KEY (NDB_No, Factor_Code)
);

COMMENT ON TABLE  LANGUAL IS 'SR-Legacy LanguaL factors assigned to foods (Table 4).';
COMMENT ON COLUMN LANGUAL.NDB_No      IS 'Food identifier (links to FOOD_DES.NDB_No).';
COMMENT ON COLUMN LANGUAL.Factor_Code IS 'LanguaL factor code (links to LANGDESC.Factor_Code).';

-- Table 6: Nutrient Data (NUT_DATA)
-- Key: (NDB_No, Nutr_No)  <-- Important: composite key (doc calls out 2 keys)
CREATE TABLE NUT_DATA (
  NDB_No         VARCHAR2(5)  NOT NULL,
  Nutr_No        VARCHAR2(3)  NOT NULL,
  Nutr_Val       NUMBER(10,3) NOT NULL,
  Num_Data_Pts   NUMBER(5,0)  NOT NULL,
  Std_Error      NUMBER(8,3)  NULL,
  Src_Cd         VARCHAR2(2)  NOT NULL,
  Deriv_Cd       VARCHAR2(4)  NULL,
  Ref_NDB_No     VARCHAR2(5)  NULL,
  Add_Nutr_Mark  VARCHAR2(1)  NULL,
  Num_Studies    NUMBER(2,0)  NULL,
  Min            NUMBER(10,3) NULL,
  Max            NUMBER(10,3) NULL,
  DF             NUMBER(4,0)  NULL,
  Low_EB         NUMBER(10,3) NULL,
  Up_EB          NUMBER(10,3) NULL,
  Stat_cmt       VARCHAR2(10) NULL,
  AddMod_Date    VARCHAR2(10) NULL,
  CONSTRAINT PK_NUT_DATA PRIMARY KEY (NDB_No, Nutr_No)
);

COMMENT ON TABLE  NUT_DATA IS 'SR-Legacy nutrient fact table: nutrient values per 100g plus statistics (Table 6).';
COMMENT ON COLUMN NUT_DATA.NDB_No        IS 'Food identifier (links to FOOD_DES.NDB_No).';
COMMENT ON COLUMN NUT_DATA.Nutr_No       IS 'Nutrient identifier (links to NUTR_DEF.Nutr_No).';
COMMENT ON COLUMN NUT_DATA.Nutr_Val      IS 'Amount per 100g edible portion.';
COMMENT ON COLUMN NUT_DATA.Num_Data_Pts  IS 'Number of analyses used to calculate nutrient value.';
COMMENT ON COLUMN NUT_DATA.Std_Error     IS 'Standard error of the mean (null if cannot be calculated).';
COMMENT ON COLUMN NUT_DATA.Src_Cd        IS 'Type/source of data (links to SRC_CD.Src_Cd).';
COMMENT ON COLUMN NUT_DATA.Deriv_Cd      IS 'Derivation code (links to DERIV_CD.Deriv_Cd), may be null.';
COMMENT ON COLUMN NUT_DATA.Ref_NDB_No    IS 'Reference food used to calculate missing value, may be null.';
COMMENT ON COLUMN NUT_DATA.Add_Nutr_Mark IS 'Fortification/enrichment marker, may be null.';
COMMENT ON COLUMN NUT_DATA.Num_Studies   IS 'Number of studies, may be null.';
COMMENT ON COLUMN NUT_DATA.Min           IS 'Minimum value, may be null.';
COMMENT ON COLUMN NUT_DATA.Max           IS 'Maximum value, may be null.';
COMMENT ON COLUMN NUT_DATA.DF            IS 'Degrees of freedom, may be null.';
COMMENT ON COLUMN NUT_DATA.Low_EB        IS 'Lower 95% error bound, may be null.';
COMMENT ON COLUMN NUT_DATA.Up_EB         IS 'Upper 95% error bound, may be null.';
COMMENT ON COLUMN NUT_DATA.Stat_cmt      IS 'Statistical comments code, may be null.';
COMMENT ON COLUMN NUT_DATA.AddMod_Date   IS 'Date added or last modified (A10 in spec).';

-- Table 10: Household Weights and Measures (WEIGHT)
-- Key: (NDB_No, Seq)
CREATE TABLE WEIGHT (
  NDB_No        VARCHAR2(5)  NOT NULL,
  Seq           VARCHAR2(2)  NOT NULL,
  Amount        NUMBER(5,3)  NULL,
  Msre_Desc     VARCHAR2(84) NOT NULL,
  Gm_Wgt        NUMBER(7,1)  NOT NULL,
  Num_Data_Pts  NUMBER(3,0)  NULL,
  Std_Dev       NUMBER(7,3)  NULL,
  CONSTRAINT PK_WEIGHT PRIMARY KEY (NDB_No, Seq)
);

COMMENT ON TABLE  WEIGHT IS 'SR-Legacy household measures and gram weights per food (Table 10).';
COMMENT ON COLUMN WEIGHT.NDB_No       IS 'Food identifier (links to FOOD_DES.NDB_No).';
COMMENT ON COLUMN WEIGHT.Seq          IS 'Sequence number (PK component).';
COMMENT ON COLUMN WEIGHT.Amount       IS 'Unit modifier (e.g., 1 in "1 cup").';
COMMENT ON COLUMN WEIGHT.Msre_Desc    IS 'Measure description (e.g., "cup, diced").';
COMMENT ON COLUMN WEIGHT.Gm_Wgt       IS 'Weight in grams.';
COMMENT ON COLUMN WEIGHT.Num_Data_Pts IS 'Number of data points (may be null).';
COMMENT ON COLUMN WEIGHT.Std_Dev      IS 'Standard deviation (may be null).';

-- Table 11: Footnote (FOOTNOTE)
-- Note: spec explicitly states this file/table has no primary key.
CREATE TABLE FOOTNOTE (
  NDB_No       VARCHAR2(5)   NOT NULL,
  Footnt_No    VARCHAR2(4)   NOT NULL,
  Footnt_Typ   VARCHAR2(1)   NOT NULL,
  Nutr_No      VARCHAR2(3)   NULL,
  Footnt_Txt   VARCHAR2(200) NOT NULL
);

COMMENT ON TABLE  FOOTNOTE IS 'SR-Legacy footnotes for foods/measures/nutrients; no PK per spec (Table 11).';
COMMENT ON COLUMN FOOTNOTE.NDB_No      IS 'Food identifier (links to FOOD_DES.NDB_No).';
COMMENT ON COLUMN FOOTNOTE.Footnt_No   IS 'Sequence number; same footnote may apply to multiple nutrients (no PK).';
COMMENT ON COLUMN FOOTNOTE.Footnt_Typ  IS 'Role of footnote: D (food desc), M (measure), N (nutrient value).';
COMMENT ON COLUMN FOOTNOTE.Nutr_No     IS 'Nutrient identifier when Footnt_Typ = N (may be null).';
COMMENT ON COLUMN FOOTNOTE.Footnt_Txt  IS 'Footnote text.';

-- Table 12: Sources of Data Link (DATSRCLN)
-- Key: (NDB_No, Nutr_No, DataSrc_ID)
CREATE TABLE DATSRCLN (
  NDB_No      VARCHAR2(5) NOT NULL,
  Nutr_No     VARCHAR2(3) NOT NULL,
  DataSrc_ID  VARCHAR2(6) NOT NULL,
  CONSTRAINT PK_DATSRCLN PRIMARY KEY (NDB_No, Nutr_No, DataSrc_ID)
);

COMMENT ON TABLE  DATSRCLN IS 'SR-Legacy link table between nutrient facts and bibliographic sources (Table 12).';
COMMENT ON COLUMN DATSRCLN.NDB_No     IS 'Food identifier (links to NUT_DATA.NDB_No).';
COMMENT ON COLUMN DATSRCLN.Nutr_No    IS 'Nutrient identifier (links to NUT_DATA.Nutr_No).';
COMMENT ON COLUMN DATSRCLN.DataSrc_ID IS 'Source reference identifier (links to DATA_SRC.DataSrc_ID).';


/* =========================
   3) OPTIONAL: INDEXES (recommended for performance)
   ========================= */

-- Speeds joins/filters on common dimensions
CREATE INDEX IX_FOOD_DES_FDGRP   ON FOOD_DES (FdGrp_Cd);
CREATE INDEX IX_NUT_DATA_NUTRNO  ON NUT_DATA (Nutr_No);
CREATE INDEX IX_NUT_DATA_SRCCD   ON NUT_DATA (Src_Cd);
CREATE INDEX IX_NUT_DATA_DERIVCD ON NUT_DATA (Deriv_Cd);

-- FOOTNOTE has no PK; this helps lookup by food/nutrient
CREATE INDEX IX_FOOTNOTE_NDB_NO  ON FOOTNOTE (NDB_No);
CREATE INDEX IX_FOOTNOTE_NDBNUT  ON FOOTNOTE (NDB_No, Nutr_No);

CREATE INDEX IX_LANGUAL_FACTOR   ON LANGUAL (Factor_Code);

CREATE INDEX IX_DATSRCLN_SRC     ON DATSRCLN (DataSrc_ID);


/* =========================
   4) OPTIONAL: FOREIGN KEYS (often added AFTER loading)
   =========================
   Tip: If you’re bulk-loading with COPY_DATA, you may prefer to load first,
        then add/validate FKs once data is in place.
   These reflect the documented relationships.  */

/*
ALTER TABLE FOOD_DES
  ADD CONSTRAINT FK_FOOD_DES_FD_GROUP
  FOREIGN KEY (FdGrp_Cd) REFERENCES FD_GROUP(FdGrp_Cd);

ALTER TABLE LANGUAL
  ADD CONSTRAINT FK_LANGUAL_FOOD
  FOREIGN KEY (NDB_No) REFERENCES FOOD_DES(NDB_No);

ALTER TABLE LANGUAL
  ADD CONSTRAINT FK_LANGUAL_LANGDESC
  FOREIGN KEY (Factor_Code) REFERENCES LANGDESC(Factor_Code);

ALTER TABLE NUT_DATA
  ADD CONSTRAINT FK_NUT_DATA_FOOD
  FOREIGN KEY (NDB_No) REFERENCES FOOD_DES(NDB_No);

ALTER TABLE NUT_DATA
  ADD CONSTRAINT FK_NUT_DATA_NUTR
  FOREIGN KEY (Nutr_No) REFERENCES NUTR_DEF(Nutr_No);

ALTER TABLE NUT_DATA
  ADD CONSTRAINT FK_NUT_DATA_SRC
  FOREIGN KEY (Src_Cd) REFERENCES SRC_CD(Src_Cd);

ALTER TABLE NUT_DATA
  ADD CONSTRAINT FK_NUT_DATA_DERIV
  FOREIGN KEY (Deriv_Cd) REFERENCES DERIV_CD(Deriv_Cd);

ALTER TABLE WEIGHT
  ADD CONSTRAINT FK_WEIGHT_FOOD
  FOREIGN KEY (NDB_No) REFERENCES FOOD_DES(NDB_No);

ALTER TABLE FOOTNOTE
  ADD CONSTRAINT FK_FOOTNOTE_FOOD
  FOREIGN KEY (NDB_No) REFERENCES FOOD_DES(NDB_No);

ALTER TABLE FOOTNOTE
  ADD CONSTRAINT FK_FOOTNOTE_NUTR
  FOREIGN KEY (Nutr_No) REFERENCES NUTR_DEF(Nutr_No);

ALTER TABLE DATSRCLN
  ADD CONSTRAINT FK_DATSRCLN_NUTDATA
  FOREIGN KEY (NDB_No, Nutr_No) REFERENCES NUT_DATA(NDB_No, Nutr_No);

ALTER TABLE DATSRCLN
  ADD CONSTRAINT FK_DATSRCLN_SRC
  FOREIGN KEY (DataSrc_ID) REFERENCES DATA_SRC(DataSrc_ID);
*/