*"* ZPO — PO items adapter. Generated (phase 2).
*"* Optional zif_zpo_items_exit runs before/after each FM call.
CLASS zcl_zpo_items DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zpo_items.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zpo_items_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zpo_items_exit.
ENDCLASS.

CLASS zcl_zpo_items IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zpo_items~po_getitems.
    DATA l_acctasscat TYPE BAPIEKPO-ACCTASSCAT.
    DATA l_created_by TYPE BAPIEKKOC-CREATED_BY.
    DATA l_deleted_items TYPE BAPIMMPARA-SELECTION.
    DATA l_doc_date TYPE BAPIEKKO-DOC_DATE.
    DATA l_doc_type TYPE BAPIEKKO-DOC_TYPE.
    DATA l_items_open_for_receipt TYPE BAPIMMPARA-SELECTION.
    DATA l_item_cat TYPE BAPIEKPO-ITEM_CAT.
    DATA l_material TYPE BAPIEKPO-MATERIAL.
    DATA l_material_evg TYPE BAPIMGVMATNR.
    DATA l_material_long TYPE BAPIEKPO-MATERIAL_LONG.
    DATA l_mat_grp TYPE BAPIEKPO-MAT_GRP.
    DATA l_plant TYPE BAPIEKPO-PLANT.
    DATA l_preq_name TYPE BAPIEKPOC-PREQ_NAME.
    DATA l_purchaseorder TYPE BAPIEKKO-PO_NUMBER.
    DATA l_purch_org TYPE BAPIEKKO-PURCH_ORG.
    DATA l_pur_group TYPE BAPIEKKO-PUR_GROUP.
    DATA l_pur_mat TYPE BAPIEKPO-PUR_MAT.
    DATA l_pur_mat_evg TYPE BAPIMGVMATNR.
    DATA l_pur_mat_long TYPE BAPIEKPO-PUR_MAT_LONG.
    DATA l_short_text TYPE BAPIEKPO-SHORT_TEXT.
    DATA l_suppl_plant TYPE BAPIEKKO-SUPPL_PLNT.
    DATA l_trackingno TYPE BAPIEKPO-TRACKINGNO.
    DATA l_vendor TYPE BAPIEKKO-VENDOR.
    DATA l_with_po_headers TYPE BAPIMMPARA-SELECTION.
    DATA l_po_headers TYPE zif_zpo_types=>tt_bapiekkol.
    DATA l_po_items TYPE zif_zpo_types=>tt_bapiekpoc.
    DATA l_return TYPE zif_zpo_types=>tt_bapireturn.
    l_acctasscat = acctasscat.
    l_created_by = created_by.
    l_deleted_items = deleted_items.
    l_doc_date = doc_date.
    l_doc_type = doc_type.
    l_items_open_for_receipt = items_open_for_receipt.
    l_item_cat = item_cat.
    l_material = material.
    l_material_evg = material_evg.
    l_material_long = material_long.
    l_mat_grp = mat_grp.
    l_plant = plant.
    l_preq_name = preq_name.
    l_purchaseorder = purchaseorder.
    l_purch_org = purch_org.
    l_pur_group = pur_group.
    l_pur_mat = pur_mat.
    l_pur_mat_evg = pur_mat_evg.
    l_pur_mat_long = pur_mat_long.
    l_short_text = short_text.
    l_suppl_plant = suppl_plant.
    l_trackingno = trackingno.
    l_vendor = vendor.
    l_with_po_headers = with_po_headers.
    l_po_headers = po_headers.
    l_po_items = po_items.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_po_getitems( CHANGING
        acctasscat = l_acctasscat
        created_by = l_created_by
        deleted_items = l_deleted_items
        doc_date = l_doc_date
        doc_type = l_doc_type
        items_open_for_receipt = l_items_open_for_receipt
        item_cat = l_item_cat
        material = l_material
        material_evg = l_material_evg
        material_long = l_material_long
        mat_grp = l_mat_grp
        plant = l_plant
        preq_name = l_preq_name
        purchaseorder = l_purchaseorder
        purch_org = l_purch_org
        pur_group = l_pur_group
        pur_mat = l_pur_mat
        pur_mat_evg = l_pur_mat_evg
        pur_mat_long = l_pur_mat_long
        short_text = l_short_text
        suppl_plant = l_suppl_plant
        trackingno = l_trackingno
        vendor = l_vendor
        with_po_headers = l_with_po_headers
        po_headers = l_po_headers
        po_items = l_po_items
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_PO_GETITEMS'
      EXPORTING
        ACCTASSCAT             = l_acctasscat
        CREATED_BY             = l_created_by
        DELETED_ITEMS          = l_deleted_items
        DOC_DATE               = l_doc_date
        DOC_TYPE               = l_doc_type
        ITEMS_OPEN_FOR_RECEIPT = l_items_open_for_receipt
        ITEM_CAT               = l_item_cat
        MATERIAL               = l_material
        MATERIAL_EVG           = l_material_evg
        MATERIAL_LONG          = l_material_long
        MAT_GRP                = l_mat_grp
        PLANT                  = l_plant
        PREQ_NAME              = l_preq_name
        PURCHASEORDER          = l_purchaseorder
        PURCH_ORG              = l_purch_org
        PUR_GROUP              = l_pur_group
        PUR_MAT                = l_pur_mat
        PUR_MAT_EVG            = l_pur_mat_evg
        PUR_MAT_LONG           = l_pur_mat_long
        SHORT_TEXT             = l_short_text
        SUPPL_PLANT            = l_suppl_plant
        TRACKINGNO             = l_trackingno
        VENDOR                 = l_vendor
        WITH_PO_HEADERS        = l_with_po_headers
      TABLES
        PO_HEADERS = l_po_headers
        PO_ITEMS   = l_po_items
        RETURN     = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_po_getitems( CHANGING
        acctasscat = l_acctasscat
        created_by = l_created_by
        deleted_items = l_deleted_items
        doc_date = l_doc_date
        doc_type = l_doc_type
        items_open_for_receipt = l_items_open_for_receipt
        item_cat = l_item_cat
        material = l_material
        material_evg = l_material_evg
        material_long = l_material_long
        mat_grp = l_mat_grp
        plant = l_plant
        preq_name = l_preq_name
        purchaseorder = l_purchaseorder
        purch_org = l_purch_org
        pur_group = l_pur_group
        pur_mat = l_pur_mat
        pur_mat_evg = l_pur_mat_evg
        pur_mat_long = l_pur_mat_long
        short_text = l_short_text
        suppl_plant = l_suppl_plant
        trackingno = l_trackingno
        vendor = l_vendor
        with_po_headers = l_with_po_headers
        po_headers = l_po_headers
        po_items = l_po_items
        return = l_return ).
    ENDIF.

    po_headers = l_po_headers.
    po_items = l_po_items.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zpo_items~po_getitemsrel.
    DATA l_items_for_release TYPE BAPIMMPARA-SELECTION.
    DATA l_rel_code TYPE BAPIMMPARA-REL_CODE.
    DATA l_rel_group TYPE BAPIMMPARA-REL_GROUP.
    DATA l_po_headers TYPE zif_zpo_types=>tt_bapiekkol.
    DATA l_po_items TYPE zif_zpo_types=>tt_bapiekpoc.
    DATA l_return TYPE zif_zpo_types=>tt_bapireturn.
    l_items_for_release = items_for_release.
    l_rel_code = rel_code.
    l_rel_group = rel_group.
    l_po_headers = po_headers.
    l_po_items = po_items.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_po_getitemsrel( CHANGING
        items_for_release = l_items_for_release
        rel_code = l_rel_code
        rel_group = l_rel_group
        po_headers = l_po_headers
        po_items = l_po_items
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_PO_GETITEMSREL'
      EXPORTING
        ITEMS_FOR_RELEASE = l_items_for_release
        REL_CODE          = l_rel_code
        REL_GROUP         = l_rel_group
      TABLES
        PO_HEADERS = l_po_headers
        PO_ITEMS   = l_po_items
        RETURN     = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_po_getitemsrel( CHANGING
        items_for_release = l_items_for_release
        rel_code = l_rel_code
        rel_group = l_rel_group
        po_headers = l_po_headers
        po_items = l_po_items
        return = l_return ).
    ENDIF.

    po_headers = l_po_headers.
    po_items = l_po_items.
    return = l_return.
  ENDMETHOD.

ENDCLASS.
