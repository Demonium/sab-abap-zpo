*"* ZPO — PO release strategy BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zpo_release constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zpo_release_exit PUBLIC.

  METHODS before_po_getrelinfo
    CHANGING
      !po_rel_code TYPE BAPIMMPARA-PO_REL_COD
      !purchaseorder TYPE BAPIMMPARA-PO_NUMBER
      !general_release_info TYPE BAPIRLGNPO
      !release_already_posted TYPE BAPIRLCOPO
      !release_prerequisites TYPE BAPIRLCOPO
      !release_final TYPE zif_zpo_types=>tt_bapirlcopo
      !return TYPE zif_zpo_types=>tt_bapireturn.
  METHODS after_po_getrelinfo
    CHANGING
      !po_rel_code TYPE BAPIMMPARA-PO_REL_COD
      !purchaseorder TYPE BAPIMMPARA-PO_NUMBER
      !general_release_info TYPE BAPIRLGNPO
      !release_already_posted TYPE BAPIRLCOPO
      !release_prerequisites TYPE BAPIRLCOPO
      !release_final TYPE zif_zpo_types=>tt_bapirlcopo
      !return TYPE zif_zpo_types=>tt_bapireturn.

  METHODS before_po_release
    CHANGING
      !no_commit TYPE BAPIMMPARA-SELECTION
      !po_rel_code TYPE BAPIMMPARA-PO_REL_COD
      !purchaseorder TYPE BAPIMMPARA-PO_NUMBER
      !use_exceptions TYPE BAPIMMPARA-SELECTION
      !rel_indicator_new TYPE BAPIMMPARA-PO_REL_IND
      !rel_status_new TYPE BAPIMMPARA-REL_STATUS
      !ret_code TYPE SYST-SUBRC
      !return TYPE zif_zpo_types=>tt_bapireturn.
  METHODS after_po_release
    CHANGING
      !no_commit TYPE BAPIMMPARA-SELECTION
      !po_rel_code TYPE BAPIMMPARA-PO_REL_COD
      !purchaseorder TYPE BAPIMMPARA-PO_NUMBER
      !use_exceptions TYPE BAPIMMPARA-SELECTION
      !rel_indicator_new TYPE BAPIMMPARA-PO_REL_IND
      !rel_status_new TYPE BAPIMMPARA-REL_STATUS
      !ret_code TYPE SYST-SUBRC
      !return TYPE zif_zpo_types=>tt_bapireturn.

  METHODS before_po_reset_release
    CHANGING
      !po_rel_code TYPE BAPIMMPARA-PO_REL_COD
      !purchaseorder TYPE BAPIMMPARA-PO_NUMBER
      !use_exceptions TYPE BAPIMMPARA-SELECTION
      !rel_indicator_new TYPE BAPIMMPARA-PO_REL_IND
      !rel_status_new TYPE BAPIMMPARA-REL_STATUS
      !return TYPE zif_zpo_types=>tt_bapireturn.
  METHODS after_po_reset_release
    CHANGING
      !po_rel_code TYPE BAPIMMPARA-PO_REL_COD
      !purchaseorder TYPE BAPIMMPARA-PO_NUMBER
      !use_exceptions TYPE BAPIMMPARA-SELECTION
      !rel_indicator_new TYPE BAPIMMPARA-PO_REL_IND
      !rel_status_new TYPE BAPIMMPARA-REL_STATUS
      !return TYPE zif_zpo_types=>tt_bapireturn.

ENDINTERFACE.
