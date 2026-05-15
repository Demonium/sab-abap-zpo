*"* ZPO — PO release strategy adapter. Generated (phase 2).
*"* Optional zif_zpo_release_exit runs before/after each FM call.
CLASS zcl_zpo_release DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zpo_release.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zpo_release_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zpo_release_exit.
ENDCLASS.

CLASS zcl_zpo_release IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zpo_release~po_getrelinfo.
    DATA l_po_rel_code TYPE BAPIMMPARA-PO_REL_COD.
    DATA l_purchaseorder TYPE BAPIMMPARA-PO_NUMBER.
    DATA l_general_release_info TYPE BAPIRLGNPO.
    DATA l_release_already_posted TYPE BAPIRLCOPO.
    DATA l_release_prerequisites TYPE BAPIRLCOPO.
    DATA l_release_final TYPE zif_zpo_types=>tt_bapirlcopo.
    DATA l_return TYPE zif_zpo_types=>tt_bapireturn.
    l_po_rel_code = po_rel_code.
    l_purchaseorder = purchaseorder.
    l_release_final = release_final.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_po_getrelinfo( CHANGING
        po_rel_code = l_po_rel_code
        purchaseorder = l_purchaseorder
        general_release_info = l_general_release_info
        release_already_posted = l_release_already_posted
        release_prerequisites = l_release_prerequisites
        release_final = l_release_final
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_PO_GETRELINFO'
      EXPORTING
        PO_REL_CODE   = l_po_rel_code
        PURCHASEORDER = l_purchaseorder
      IMPORTING
        GENERAL_RELEASE_INFO   = l_general_release_info
        RELEASE_ALREADY_POSTED = l_release_already_posted
        RELEASE_PREREQUISITES  = l_release_prerequisites
      TABLES
        RELEASE_FINAL = l_release_final
        RETURN        = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_po_getrelinfo( CHANGING
        po_rel_code = l_po_rel_code
        purchaseorder = l_purchaseorder
        general_release_info = l_general_release_info
        release_already_posted = l_release_already_posted
        release_prerequisites = l_release_prerequisites
        release_final = l_release_final
        return = l_return ).
    ENDIF.

    general_release_info = l_general_release_info.
    release_already_posted = l_release_already_posted.
    release_prerequisites = l_release_prerequisites.
    release_final = l_release_final.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zpo_release~po_release.
    DATA l_no_commit TYPE BAPIMMPARA-SELECTION.
    DATA l_po_rel_code TYPE BAPIMMPARA-PO_REL_COD.
    DATA l_purchaseorder TYPE BAPIMMPARA-PO_NUMBER.
    DATA l_use_exceptions TYPE BAPIMMPARA-SELECTION.
    DATA l_rel_indicator_new TYPE BAPIMMPARA-PO_REL_IND.
    DATA l_rel_status_new TYPE BAPIMMPARA-REL_STATUS.
    DATA l_ret_code TYPE SYST-SUBRC.
    DATA l_return TYPE zif_zpo_types=>tt_bapireturn.
    l_no_commit = no_commit.
    l_po_rel_code = po_rel_code.
    l_purchaseorder = purchaseorder.
    l_use_exceptions = use_exceptions.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_po_release( CHANGING
        no_commit = l_no_commit
        po_rel_code = l_po_rel_code
        purchaseorder = l_purchaseorder
        use_exceptions = l_use_exceptions
        rel_indicator_new = l_rel_indicator_new
        rel_status_new = l_rel_status_new
        ret_code = l_ret_code
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_PO_RELEASE'
      EXPORTING
        NO_COMMIT      = l_no_commit
        PO_REL_CODE    = l_po_rel_code
        PURCHASEORDER  = l_purchaseorder
        USE_EXCEPTIONS = l_use_exceptions
      IMPORTING
        REL_INDICATOR_NEW = l_rel_indicator_new
        REL_STATUS_NEW    = l_rel_status_new
        RET_CODE          = l_ret_code
      TABLES
        RETURN = l_return
      EXCEPTIONS
        AUTHORITY_CHECK_FAIL   = 1
        DOCUMENT_NOT_FOUND     = 2
        ENQUEUE_FAIL           = 3
        PREREQUISITE_FAIL      = 4
        RELEASE_ALREADY_POSTED = 5
        RESPONSIBILITY_FAIL    = 6
        OTHERS                 = 7.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zpo_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_po_release( CHANGING
        no_commit = l_no_commit
        po_rel_code = l_po_rel_code
        purchaseorder = l_purchaseorder
        use_exceptions = l_use_exceptions
        rel_indicator_new = l_rel_indicator_new
        rel_status_new = l_rel_status_new
        ret_code = l_ret_code
        return = l_return ).
    ENDIF.

    rel_indicator_new = l_rel_indicator_new.
    rel_status_new = l_rel_status_new.
    ret_code = l_ret_code.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zpo_release~po_reset_release.
    DATA l_po_rel_code TYPE BAPIMMPARA-PO_REL_COD.
    DATA l_purchaseorder TYPE BAPIMMPARA-PO_NUMBER.
    DATA l_use_exceptions TYPE BAPIMMPARA-SELECTION.
    DATA l_rel_indicator_new TYPE BAPIMMPARA-PO_REL_IND.
    DATA l_rel_status_new TYPE BAPIMMPARA-REL_STATUS.
    DATA l_return TYPE zif_zpo_types=>tt_bapireturn.
    l_po_rel_code = po_rel_code.
    l_purchaseorder = purchaseorder.
    l_use_exceptions = use_exceptions.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_po_reset_release( CHANGING
        po_rel_code = l_po_rel_code
        purchaseorder = l_purchaseorder
        use_exceptions = l_use_exceptions
        rel_indicator_new = l_rel_indicator_new
        rel_status_new = l_rel_status_new
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_PO_RESET_RELEASE'
      EXPORTING
        PO_REL_CODE    = l_po_rel_code
        PURCHASEORDER  = l_purchaseorder
        USE_EXCEPTIONS = l_use_exceptions
      IMPORTING
        REL_INDICATOR_NEW = l_rel_indicator_new
        REL_STATUS_NEW    = l_rel_status_new
      TABLES
        RETURN = l_return
      EXCEPTIONS
        AUTHORITY_CHECK_FAIL     = 1
        DOCUMENT_NOT_FOUND       = 2
        ENQUEUE_FAIL             = 3
        NO_NEW_RELEASE_INDICATOR = 4
        NO_RELEASE_ALREADY       = 5
        PREREQUISITE_FAIL        = 6
        RELEASE_ALREADY_POSTED   = 7
        RESPONSIBILITY_FAIL      = 8
        OTHERS                   = 9.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zpo_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_po_reset_release( CHANGING
        po_rel_code = l_po_rel_code
        purchaseorder = l_purchaseorder
        use_exceptions = l_use_exceptions
        rel_indicator_new = l_rel_indicator_new
        rel_status_new = l_rel_status_new
        return = l_return ).
    ENDIF.

    rel_indicator_new = l_rel_indicator_new.
    rel_status_new = l_rel_status_new.
    return = l_return.
  ENDMETHOD.

ENDCLASS.
