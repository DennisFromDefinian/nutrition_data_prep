SET SERVEROUTPUT ON;

DECLARE
  -- >>> EDIT THIS VALUE ONLY <<<
  v_base_uri   VARCHAR2(4000) :=
  'https://<idxsohbctixt>.objectstorage.us-ashburn-1.oci.customer-oci.com/n/<namespace>/b/<bucket_name>/o/sr_legacy%2Fcsv%2F';

  FUNCTION uri(p_filename VARCHAR2) RETURN VARCHAR2 IS
  BEGIN
    RETURN v_base_uri || p_filename;
  END;

  PROCEDURE purge_table(p_table VARCHAR2) IS
  BEGIN
    DBMS_OUTPUT.PUT_LINE('Truncating ' || p_table);
    EXECUTE IMMEDIATE 'TRUNCATE TABLE ' || p_table;
  EXCEPTION
    WHEN OTHERS THEN
      DBMS_OUTPUT.PUT_LINE('⚠ Could not truncate ' || p_table || ' : ' || SQLERRM);
      RAISE;
  END;

  PROCEDURE load_table(p_table VARCHAR2, p_file VARCHAR2) IS
  BEGIN
    purge_table(p_table);

    DBMS_OUTPUT.PUT_LINE('Loading ' || p_table || ' from ' || p_file);

    DBMS_CLOUD.COPY_DATA(
      table_name      => p_table,
      credential_name => 'OCI$RESOURCE_PRINCIPAL',
      file_uri_list   => uri(p_file),
      format          => json_object(
        'type' value 'csv',
        'delimiter' value ',',
        'quote' value '"',
        'skipheaders' value 0,
        'blankasnull' value true,
        'trimspaces' value 'lrtrim',
        'ignoremissingcolumns' value true,
        'truncatecol' value true,
        'conversionerrors' value 'store_null'
      )
    );

    DBMS_OUTPUT.PUT_LINE('✓ Loaded ' || p_table);
  EXCEPTION
    WHEN OTHERS THEN
      DBMS_OUTPUT.PUT_LINE('✗ FAILED ' || p_table || ' : ' || SQLERRM);
      RAISE;
  END;

BEGIN
  -- Load order: dimension tables first
  load_table('FD_GROUP',  'FD_GROUP.csv');
  load_table('LANGDESC',  'LANGDESC.csv');
  load_table('SRC_CD',    'SRC_CD.csv');
  load_table('DERIV_CD',  'DERIV_CD.csv');
  load_table('NUTR_DEF',  'NUTR_DEF.csv');
  load_table('DATA_SRC',  'DATA_SRC.csv');

  load_table('FOOD_DES',  'FOOD_DES.csv');
  load_table('LANGUAL',   'LANGUAL.csv');
  load_table('WEIGHT',    'WEIGHT.csv');
  load_table('FOOTNOTE',  'FOOTNOTE.csv');

  load_table('NUT_DATA',  'NUT_DATA.csv');
  load_table('DATSRCLN',  'DATSRCLN.csv');

  DBMS_OUTPUT.PUT_LINE('All loads completed successfully.');
END;
/