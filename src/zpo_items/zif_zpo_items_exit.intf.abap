*"* ZPO — PO items BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zpo_items constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zpo_items_exit PUBLIC.

  METHODS before_po_getitems
    CHANGING
      !acctasscat TYPE BAPIEKPO-ACCTASSCAT
      !created_by TYPE BAPIEKKOC-CREATED_BY
      !deleted_items TYPE BAPIMMPARA-SELECTION
      !doc_date TYPE BAPIEKKO-DOC_DATE
      !doc_type TYPE BAPIEKKO-DOC_TYPE
      !items_open_for_receipt TYPE BAPIMMPARA-SELECTION
      !item_cat TYPE BAPIEKPO-ITEM_CAT
      !material TYPE BAPIEKPO-MATERIAL
      !material_evg TYPE BAPIMGVMATNR
      !material_long TYPE BAPIEKPO-MATERIAL_LONG
      !mat_grp TYPE BAPIEKPO-MAT_GRP
      !plant TYPE BAPIEKPO-PLANT
      !preq_name TYPE BAPIEKPOC-PREQ_NAME
      !purchaseorder TYPE BAPIEKKO-PO_NUMBER
      !purch_org TYPE BAPIEKKO-PURCH_ORG
      !pur_group TYPE BAPIEKKO-PUR_GROUP
      !pur_mat TYPE BAPIEKPO-PUR_MAT
      !pur_mat_evg TYPE BAPIMGVMATNR
      !pur_mat_long TYPE BAPIEKPO-PUR_MAT_LONG
      !short_text TYPE BAPIEKPO-SHORT_TEXT
      !suppl_plant TYPE BAPIEKKO-SUPPL_PLNT
      !trackingno TYPE BAPIEKPO-TRACKINGNO
      !vendor TYPE BAPIEKKO-VENDOR
      !with_po_headers TYPE BAPIMMPARA-SELECTION
      !po_headers TYPE zif_zpo_types=>tt_bapiekkol
      !po_items TYPE zif_zpo_types=>tt_bapiekpoc
      !return TYPE zif_zpo_types=>tt_bapireturn.
  METHODS after_po_getitems
    CHANGING
      !acctasscat TYPE BAPIEKPO-ACCTASSCAT
      !created_by TYPE BAPIEKKOC-CREATED_BY
      !deleted_items TYPE BAPIMMPARA-SELECTION
      !doc_date TYPE BAPIEKKO-DOC_DATE
      !doc_type TYPE BAPIEKKO-DOC_TYPE
      !items_open_for_receipt TYPE BAPIMMPARA-SELECTION
      !item_cat TYPE BAPIEKPO-ITEM_CAT
      !material TYPE BAPIEKPO-MATERIAL
      !material_evg TYPE BAPIMGVMATNR
      !material_long TYPE BAPIEKPO-MATERIAL_LONG
      !mat_grp TYPE BAPIEKPO-MAT_GRP
      !plant TYPE BAPIEKPO-PLANT
      !preq_name TYPE BAPIEKPOC-PREQ_NAME
      !purchaseorder TYPE BAPIEKKO-PO_NUMBER
      !purch_org TYPE BAPIEKKO-PURCH_ORG
      !pur_group TYPE BAPIEKKO-PUR_GROUP
      !pur_mat TYPE BAPIEKPO-PUR_MAT
      !pur_mat_evg TYPE BAPIMGVMATNR
      !pur_mat_long TYPE BAPIEKPO-PUR_MAT_LONG
      !short_text TYPE BAPIEKPO-SHORT_TEXT
      !suppl_plant TYPE BAPIEKKO-SUPPL_PLNT
      !trackingno TYPE BAPIEKPO-TRACKINGNO
      !vendor TYPE BAPIEKKO-VENDOR
      !with_po_headers TYPE BAPIMMPARA-SELECTION
      !po_headers TYPE zif_zpo_types=>tt_bapiekkol
      !po_items TYPE zif_zpo_types=>tt_bapiekpoc
      !return TYPE zif_zpo_types=>tt_bapireturn.

  METHODS before_po_getitemsrel
    CHANGING
      !items_for_release TYPE BAPIMMPARA-SELECTION
      !rel_code TYPE BAPIMMPARA-REL_CODE
      !rel_group TYPE BAPIMMPARA-REL_GROUP
      !po_headers TYPE zif_zpo_types=>tt_bapiekkol
      !po_items TYPE zif_zpo_types=>tt_bapiekpoc
      !return TYPE zif_zpo_types=>tt_bapireturn.
  METHODS after_po_getitemsrel
    CHANGING
      !items_for_release TYPE BAPIMMPARA-SELECTION
      !rel_code TYPE BAPIMMPARA-REL_CODE
      !rel_group TYPE BAPIMMPARA-REL_GROUP
      !po_headers TYPE zif_zpo_types=>tt_bapiekkol
      !po_items TYPE zif_zpo_types=>tt_bapiekpoc
      !return TYPE zif_zpo_types=>tt_bapireturn.

ENDINTERFACE.
