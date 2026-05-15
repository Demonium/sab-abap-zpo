*"* ZPO — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_po_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_po_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType PurchaseOrder ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'PurchaseOrder' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TransportMode' iv_abap_fieldname = 'TRANSPORT_MODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Customs' iv_abap_fieldname = 'CUSTOMS' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'PurchaseOrderSet' iv_entity_type_name = 'PurchaseOrder' ).

    " --- EntityType PurchaseOrderReleaseInfo ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'PurchaseOrderReleaseInfo' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoNumber' iv_abap_fieldname = 'PO_NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelGroup' iv_abap_fieldname = 'REL_GROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelGrpTx' iv_abap_fieldname = 'REL_GRP_TX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelStrat' iv_abap_fieldname = 'REL_STRAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelStrTx' iv_abap_fieldname = 'REL_STR_TX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelInd' iv_abap_fieldname = 'REL_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelIndTx' iv_abap_fieldname = 'REL_IND_TX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelCode' iv_abap_fieldname = 'REL_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelCodTx' iv_abap_fieldname = 'REL_COD_TX' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'PurchaseOrderReleaseInfoSet' iv_entity_type_name = 'PurchaseOrderReleaseInfo' ).

    " --- EntityType PurchaseOrderItem ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'PurchaseOrderItem' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoNumber' iv_abap_fieldname = 'PO_NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoItem' iv_abap_fieldname = 'PO_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DeleteInd' iv_abap_fieldname = 'DELETE_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Status' iv_abap_fieldname = 'STATUS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ChangedOn' iv_abap_fieldname = 'CHANGED_ON' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ShortText' iv_abap_fieldname = 'SHORT_TEXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Material' iv_abap_fieldname = 'MATERIAL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PurMat' iv_abap_fieldname = 'PUR_MAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CoCode' iv_abap_fieldname = 'CO_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Plant' iv_abap_fieldname = 'PLANT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'StoreLoc' iv_abap_fieldname = 'STORE_LOC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Trackingno' iv_abap_fieldname = 'TRACKINGNO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MatGrp' iv_abap_fieldname = 'MAT_GRP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'InfoRec' iv_abap_fieldname = 'INFO_REC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'VendMat' iv_abap_fieldname = 'VEND_MAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TargetQty' iv_abap_fieldname = 'TARGET_QTY' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Quantity' iv_abap_fieldname = 'QUANTITY' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Unit' iv_abap_fieldname = 'UNIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OrderprUn' iv_abap_fieldname = 'ORDERPR_UN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConvNum1' iv_abap_fieldname = 'CONV_NUM1' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConvDen1' iv_abap_fieldname = 'CONV_DEN1' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConvNum2' iv_abap_fieldname = 'CONV_NUM2' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConvDen2' iv_abap_fieldname = 'CONV_DEN2' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NetPrice' iv_abap_fieldname = 'NET_PRICE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PriceUnit' iv_abap_fieldname = 'PRICE_UNIT' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NetValue' iv_abap_fieldname = 'NET_VALUE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GrosValue' iv_abap_fieldname = 'GROS_VALUE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'QuotDead' iv_abap_fieldname = 'QUOT_DEAD' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GrPrTime' iv_abap_fieldname = 'GR_PR_TIME' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxCode' iv_abap_fieldname = 'TAX_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SettGrp1' iv_abap_fieldname = 'SETT_GRP1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'QualInsp' iv_abap_fieldname = 'QUAL_INSP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'InfoUpd' iv_abap_fieldname = 'INFO_UPD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PrntPrice' iv_abap_fieldname = 'PRNT_PRICE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'EstPrice' iv_abap_fieldname = 'EST_PRICE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NumRemind' iv_abap_fieldname = 'NUM_REMIND' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Reminder1' iv_abap_fieldname = 'REMINDER1' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Reminder2' iv_abap_fieldname = 'REMINDER2' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Reminder3' iv_abap_fieldname = 'REMINDER3' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Overdeltol' iv_abap_fieldname = 'OVERDELTOL' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Unlimited' iv_abap_fieldname = 'UNLIMITED' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'UnderTol' iv_abap_fieldname = 'UNDER_TOL' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ValType' iv_abap_fieldname = 'VAL_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ValCat' iv_abap_fieldname = 'VAL_CAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RejInd' iv_abap_fieldname = 'REJ_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Comment' iv_abap_fieldname = 'COMMENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DelCompl' iv_abap_fieldname = 'DEL_COMPL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FinalInv' iv_abap_fieldname = 'FINAL_INV' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ItemCat' iv_abap_fieldname = 'ITEM_CAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Acctasscat' iv_abap_fieldname = 'ACCTASSCAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Consumpt' iv_abap_fieldname = 'CONSUMPT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Distrib' iv_abap_fieldname = 'DISTRIB' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PartInv' iv_abap_fieldname = 'PART_INV' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GrInd' iv_abap_fieldname = 'GR_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GrNonVal' iv_abap_fieldname = 'GR_NON_VAL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'IrInd' iv_abap_fieldname = 'IR_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GrBasediv' iv_abap_fieldname = 'GR_BASEDIV' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AcknReqd' iv_abap_fieldname = 'ACKN_REQD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AcknowlNo' iv_abap_fieldname = 'ACKNOWL_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Agreement' iv_abap_fieldname = 'AGREEMENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AgmtItem' iv_abap_fieldname = 'AGMT_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ReconDate' iv_abap_fieldname = 'RECON_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Agrcumqty' iv_abap_fieldname = 'AGRCUMQTY' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FirmZone' iv_abap_fieldname = 'FIRM_ZONE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TradeOff' iv_abap_fieldname = 'TRADE_OFF' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BomExpl' iv_abap_fieldname = 'BOM_EXPL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Exclusion' iv_abap_fieldname = 'EXCLUSION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BaseUnit' iv_abap_fieldname = 'BASE_UNIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Shipping' iv_abap_fieldname = 'SHIPPING' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OutlTargv' iv_abap_fieldname = 'OUTL_TARGV' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NondItax' iv_abap_fieldname = 'NOND_ITAX' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelordQty' iv_abap_fieldname = 'RELORD_QTY' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PriceDate' iv_abap_fieldname = 'PRICE_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocCat' iv_abap_fieldname = 'DOC_CAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'EffValue' iv_abap_fieldname = 'EFF_VALUE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Commitment' iv_abap_fieldname = 'COMMITMENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Customer' iv_abap_fieldname = 'CUSTOMER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Address' iv_abap_fieldname = 'ADDRESS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CondGroup' iv_abap_fieldname = 'COND_GROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NoCDisc' iv_abap_fieldname = 'NO_C_DISC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'UpdateGrp' iv_abap_fieldname = 'UPDATE_GRP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PlanDel' iv_abap_fieldname = 'PLAN_DEL' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NetWeight' iv_abap_fieldname = 'NET_WEIGHT' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Weightunit' iv_abap_fieldname = 'WEIGHTUNIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxJurCd' iv_abap_fieldname = 'TAX_JUR_CD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PrintRel' iv_abap_fieldname = 'PRINT_REL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SpecStock' iv_abap_fieldname = 'SPEC_STOCK' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Setreserno' iv_abap_fieldname = 'SETRESERNO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Settlitmno' iv_abap_fieldname = 'SETTLITMNO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NotChgbl' iv_abap_fieldname = 'NOT_CHGBL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CtrKeyQm' iv_abap_fieldname = 'CTR_KEY_QM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CertType' iv_abap_fieldname = 'CERT_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'EanUpc' iv_abap_fieldname = 'EAN_UPC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConfCtrl' iv_abap_fieldname = 'CONF_CTRL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RevLev' iv_abap_fieldname = 'REV_LEV' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Fund' iv_abap_fieldname = 'FUND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FundsCtr' iv_abap_fieldname = 'FUNDS_CTR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CmmtItem' iv_abap_fieldname = 'CMMT_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BaPartner' iv_abap_fieldname = 'BA_PARTNER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PtrAssBa' iv_abap_fieldname = 'PTR_ASS_BA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProfitCtr' iv_abap_fieldname = 'PROFIT_CTR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PartnerPc' iv_abap_fieldname = 'PARTNER_PC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PriceCtr' iv_abap_fieldname = 'PRICE_CTR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GrossWght' iv_abap_fieldname = 'GROSS_WGHT' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Volume' iv_abap_fieldname = 'VOLUME' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Volumeunit' iv_abap_fieldname = 'VOLUMEUNIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Incoterms1' iv_abap_fieldname = 'INCOTERMS1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Incoterms2' iv_abap_fieldname = 'INCOTERMS2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Advance' iv_abap_fieldname = 'ADVANCE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PriorVend' iv_abap_fieldname = 'PRIOR_VEND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SubRange' iv_abap_fieldname = 'SUB_RANGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PckgNo' iv_abap_fieldname = 'PCKG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Statistic' iv_abap_fieldname = 'STATISTIC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'HlItem' iv_abap_fieldname = 'HL_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GrToDate' iv_abap_fieldname = 'GR_TO_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SupplVend' iv_abap_fieldname = 'SUPPL_VEND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ScVendor' iv_abap_fieldname = 'SC_VENDOR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConfMatl' iv_abap_fieldname = 'CONF_MATL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MatCat' iv_abap_fieldname = 'MAT_CAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'KanbanInd' iv_abap_fieldname = 'KANBAN_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Address2' iv_abap_fieldname = 'ADDRESS2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'IntObjNo' iv_abap_fieldname = 'INT_OBJ_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ers' iv_abap_fieldname = 'ERS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Grsettfrom' iv_abap_fieldname = 'GRSETTFROM' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LastTrans' iv_abap_fieldname = 'LAST_TRANS' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TransTime' iv_abap_fieldname = 'TRANS_TIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SerNo' iv_abap_fieldname = 'SER_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Promotion' iv_abap_fieldname = 'PROMOTION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AllocTbl' iv_abap_fieldname = 'ALLOC_TBL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AtItem' iv_abap_fieldname = 'AT_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Points' iv_abap_fieldname = 'POINTS' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PointsUn' iv_abap_fieldname = 'POINTS_UN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SeasonTy' iv_abap_fieldname = 'SEASON_TY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SeasonYr' iv_abap_fieldname = 'SEASON_YR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SettGrp2' iv_abap_fieldname = 'SETT_GRP_2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SettGrp3' iv_abap_fieldname = 'SETT_GRP_3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SettItem' iv_abap_fieldname = 'SETT_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MlAkt' iv_abap_fieldname = 'ML_AKT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Remshlife' iv_abap_fieldname = 'REMSHLIFE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Rfq' iv_abap_fieldname = 'RFQ' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RfqItem' iv_abap_fieldname = 'RFQ_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConfigOrg' iv_abap_fieldname = 'CONFIG_ORG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Quotausage' iv_abap_fieldname = 'QUOTAUSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SpstckPhy' iv_abap_fieldname = 'SPSTCK_PHY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PreqNo' iv_abap_fieldname = 'PREQ_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PreqItem' iv_abap_fieldname = 'PREQ_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MatType' iv_abap_fieldname = 'MAT_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SiCat' iv_abap_fieldname = 'SI_CAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SubItems' iv_abap_fieldname = 'SUB_ITEMS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subtotal1' iv_abap_fieldname = 'SUBTOTAL_1' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subtotal2' iv_abap_fieldname = 'SUBTOTAL_2' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subtotal3' iv_abap_fieldname = 'SUBTOTAL_3' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subtotal4' iv_abap_fieldname = 'SUBTOTAL_4' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subtotal5' iv_abap_fieldname = 'SUBTOTAL_5' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subtotal6' iv_abap_fieldname = 'SUBTOTAL_6' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SubitmKey' iv_abap_fieldname = 'SUBITM_KEY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MaxCmg' iv_abap_fieldname = 'MAX_CMG' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MaxCpgo' iv_abap_fieldname = 'MAX_CPGO' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RetItem' iv_abap_fieldname = 'RET_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AtRelev' iv_abap_fieldname = 'AT_RELEV' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OrdReas' iv_abap_fieldname = 'ORD_REAS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DelTypRt' iv_abap_fieldname = 'DEL_TYP_RT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PrdteCtrl' iv_abap_fieldname = 'PRDTE_CTRL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ManufProf' iv_abap_fieldname = 'MANUF_PROF' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ManuMat' iv_abap_fieldname = 'MANU_MAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MfrNo' iv_abap_fieldname = 'MFR_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MfrNoExt' iv_abap_fieldname = 'MFR_NO_EXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ItemCatExt' iv_abap_fieldname = 'ITEM_CAT_EXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PoUnitIso' iv_abap_fieldname = 'PO_UNIT_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OrderprUnIso' iv_abap_fieldname = 'ORDERPR_UN_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BaseUomIso' iv_abap_fieldname = 'BASE_UOM_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'WeightunitIso' iv_abap_fieldname = 'WEIGHTUNIT_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'VolumeunitIso' iv_abap_fieldname = 'VOLUMEUNIT_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PointsUnIso' iv_abap_fieldname = 'POINTS_UN_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConfMatlExternal' iv_abap_fieldname = 'CONF_MATL_EXTERNAL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConfMatlGuid' iv_abap_fieldname = 'CONF_MATL_GUID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConfMatlVersion' iv_abap_fieldname = 'CONF_MATL_VERSION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MaterialExternal' iv_abap_fieldname = 'MATERIAL_EXTERNAL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MaterialGuid' iv_abap_fieldname = 'MATERIAL_GUID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MaterialVersion' iv_abap_fieldname = 'MATERIAL_VERSION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PurMatExternal' iv_abap_fieldname = 'PUR_MAT_EXTERNAL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PurMatGuid' iv_abap_fieldname = 'PUR_MAT_GUID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PurMatVersion' iv_abap_fieldname = 'PUR_MAT_VERSION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GrantNbr' iv_abap_fieldname = 'GRANT_NBR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CmmtItemLong' iv_abap_fieldname = 'CMMT_ITEM_LONG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FuncAreaLong' iv_abap_fieldname = 'FUNC_AREA_LONG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BudgetPeriod' iv_abap_fieldname = 'BUDGET_PERIOD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MaterialLong' iv_abap_fieldname = 'MATERIAL_LONG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PurMatLong' iv_abap_fieldname = 'PUR_MAT_LONG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConfMatlLong' iv_abap_fieldname = 'CONF_MATL_LONG' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'PurchaseOrderItemSet' iv_entity_type_name = 'PurchaseOrderItem' ).

    " --- FunctionImport PoCreate (BAPI_PO_CREATE1) ---
    lo_action = model->create_action( iv_action_name = 'PoCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'MemoryComplete' iv_abap_fieldname = 'MEMORY_COMPLETE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'MemoryUncomplete' iv_abap_fieldname = 'MEMORY_UNCOMPLETE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoAuthority' iv_abap_fieldname = 'NO_AUTHORITY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoMessageReq' iv_abap_fieldname = 'NO_MESSAGE_REQ' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoMessaging' iv_abap_fieldname = 'NO_MESSAGING' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoPriceFromPo' iv_abap_fieldname = 'NO_PRICE_FROM_PO' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ParkComplete' iv_abap_fieldname = 'PARK_COMPLETE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ParkUncomplete' iv_abap_fieldname = 'PARK_UNCOMPLETE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poaddrvendor' iv_abap_fieldname = 'POADDRVENDOR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poexpimpheader' iv_abap_fieldname = 'POEXPIMPHEADER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poexpimpheaderx' iv_abap_fieldname = 'POEXPIMPHEADERX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poheader' iv_abap_fieldname = 'POHEADER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poheaderx' iv_abap_fieldname = 'POHEADERX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Versions' iv_abap_fieldname = 'VERSIONS' )->set_type_edm_string( ).

    " --- FunctionImport PoChange (BAPI_PO_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'PoChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'MemoryComplete' iv_abap_fieldname = 'MEMORY_COMPLETE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'MemoryUncomplete' iv_abap_fieldname = 'MEMORY_UNCOMPLETE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoAuthority' iv_abap_fieldname = 'NO_AUTHORITY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoMessageReq' iv_abap_fieldname = 'NO_MESSAGE_REQ' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoMessaging' iv_abap_fieldname = 'NO_MESSAGING' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoPriceFromPo' iv_abap_fieldname = 'NO_PRICE_FROM_PO' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ParkComplete' iv_abap_fieldname = 'PARK_COMPLETE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ParkUncomplete' iv_abap_fieldname = 'PARK_UNCOMPLETE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poaddrvendor' iv_abap_fieldname = 'POADDRVENDOR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poexpimpheader' iv_abap_fieldname = 'POEXPIMPHEADER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poexpimpheaderx' iv_abap_fieldname = 'POEXPIMPHEADERX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poheader' iv_abap_fieldname = 'POHEADER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Poheaderx' iv_abap_fieldname = 'POHEADERX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Purchaseorder' iv_abap_fieldname = 'PURCHASEORDER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Versions' iv_abap_fieldname = 'VERSIONS' )->set_type_edm_string( ).

    " --- FunctionImport PoCancel (BAPI_PO_CANCEL) ---
    lo_action = model->create_action( iv_action_name = 'PoCancel' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport PoRelease (BAPI_PO_RELEASE) ---
    lo_action = model->create_action( iv_action_name = 'PoRelease' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'NoCommit' iv_abap_fieldname = 'NO_COMMIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PoRelCode' iv_abap_fieldname = 'PO_REL_CODE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Purchaseorder' iv_abap_fieldname = 'PURCHASEORDER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'UseExceptions' iv_abap_fieldname = 'USE_EXCEPTIONS' )->set_type_edm_string( ).

    " --- FunctionImport PoResetRelease (BAPI_PO_RESET_RELEASE) ---
    lo_action = model->create_action( iv_action_name = 'PoResetRelease' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'PoRelCode' iv_abap_fieldname = 'PO_REL_CODE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Purchaseorder' iv_abap_fieldname = 'PURCHASEORDER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'UseExceptions' iv_abap_fieldname = 'USE_EXCEPTIONS' )->set_type_edm_string( ).

  ENDMETHOD.
ENDCLASS.
