*"* ZPO — PO items port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zpo_items PUBLIC.

  "! Wraps BAPI_PO_GETITEMS.
  METHODS po_getitems
    IMPORTING
      !acctasscat TYPE BAPIEKPO-ACCTASSCAT OPTIONAL
      !created_by TYPE BAPIEKKOC-CREATED_BY OPTIONAL
      !deleted_items TYPE BAPIMMPARA-SELECTION OPTIONAL
      !doc_date TYPE BAPIEKKO-DOC_DATE OPTIONAL
      !doc_type TYPE BAPIEKKO-DOC_TYPE OPTIONAL
      !items_open_for_receipt TYPE BAPIMMPARA-SELECTION OPTIONAL
      !item_cat TYPE BAPIEKPO-ITEM_CAT OPTIONAL
      !material TYPE BAPIEKPO-MATERIAL OPTIONAL
      !material_evg TYPE BAPIMGVMATNR OPTIONAL
      !material_long TYPE BAPIEKPO-MATERIAL_LONG OPTIONAL
      !mat_grp TYPE BAPIEKPO-MAT_GRP OPTIONAL
      !plant TYPE BAPIEKPO-PLANT OPTIONAL
      !preq_name TYPE BAPIEKPOC-PREQ_NAME OPTIONAL
      !purchaseorder TYPE BAPIEKKO-PO_NUMBER OPTIONAL
      !purch_org TYPE BAPIEKKO-PURCH_ORG OPTIONAL
      !pur_group TYPE BAPIEKKO-PUR_GROUP OPTIONAL
      !pur_mat TYPE BAPIEKPO-PUR_MAT OPTIONAL
      !pur_mat_evg TYPE BAPIMGVMATNR OPTIONAL
      !pur_mat_long TYPE BAPIEKPO-PUR_MAT_LONG OPTIONAL
      !short_text TYPE BAPIEKPO-SHORT_TEXT OPTIONAL
      !suppl_plant TYPE BAPIEKKO-SUPPL_PLNT OPTIONAL
      !trackingno TYPE BAPIEKPO-TRACKINGNO OPTIONAL
      !vendor TYPE BAPIEKKO-VENDOR OPTIONAL
      !with_po_headers TYPE BAPIMMPARA-SELECTION OPTIONAL
    CHANGING
      !po_headers TYPE zif_zpo_types=>tt_bapiekkol
      !po_items TYPE zif_zpo_types=>tt_bapiekpoc
      !return TYPE zif_zpo_types=>tt_bapireturn
    RAISING zcx_zpo_error.

  "! Wraps BAPI_PO_GETITEMSREL.
  METHODS po_getitemsrel
    IMPORTING
      !items_for_release TYPE BAPIMMPARA-SELECTION OPTIONAL
      !rel_code TYPE BAPIMMPARA-REL_CODE OPTIONAL
      !rel_group TYPE BAPIMMPARA-REL_GROUP OPTIONAL
    CHANGING
      !po_headers TYPE zif_zpo_types=>tt_bapiekkol
      !po_items TYPE zif_zpo_types=>tt_bapiekpoc
      !return TYPE zif_zpo_types=>tt_bapireturn
    RAISING zcx_zpo_error.

ENDINTERFACE.
