*"* ZPO — PO release strategy port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zpo_release PUBLIC.

  "! Wraps BAPI_PO_GETRELINFO.
  METHODS po_getrelinfo
    IMPORTING
      !po_rel_code TYPE BAPIMMPARA-PO_REL_COD OPTIONAL
      !purchaseorder TYPE BAPIMMPARA-PO_NUMBER
    EXPORTING
      !general_release_info TYPE BAPIRLGNPO
      !release_already_posted TYPE BAPIRLCOPO
      !release_prerequisites TYPE BAPIRLCOPO
    CHANGING
      !release_final TYPE zif_zpo_types=>tt_bapirlcopo
      !return TYPE zif_zpo_types=>tt_bapireturn
    RAISING zcx_zpo_error.

  "! Wraps BAPI_PO_RELEASE.
  METHODS po_release
    IMPORTING
      !no_commit TYPE BAPIMMPARA-SELECTION OPTIONAL
      !po_rel_code TYPE BAPIMMPARA-PO_REL_COD
      !purchaseorder TYPE BAPIMMPARA-PO_NUMBER
      !use_exceptions TYPE BAPIMMPARA-SELECTION OPTIONAL
    EXPORTING
      !rel_indicator_new TYPE BAPIMMPARA-PO_REL_IND
      !rel_status_new TYPE BAPIMMPARA-REL_STATUS
      !ret_code TYPE SYST-SUBRC
    CHANGING
      !return TYPE zif_zpo_types=>tt_bapireturn
    RAISING zcx_zpo_error.

  "! Wraps BAPI_PO_RESET_RELEASE.
  METHODS po_reset_release
    IMPORTING
      !po_rel_code TYPE BAPIMMPARA-PO_REL_COD
      !purchaseorder TYPE BAPIMMPARA-PO_NUMBER
      !use_exceptions TYPE BAPIMMPARA-SELECTION OPTIONAL
    EXPORTING
      !rel_indicator_new TYPE BAPIMMPARA-PO_REL_IND
      !rel_status_new TYPE BAPIMMPARA-REL_STATUS
    CHANGING
      !return TYPE zif_zpo_types=>tt_bapireturn
    RAISING zcx_zpo_error.

ENDINTERFACE.
