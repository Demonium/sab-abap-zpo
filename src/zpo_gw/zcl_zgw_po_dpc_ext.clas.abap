*"* ZPO — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zpo_<area>) and calls its port method.
CLASS zcl_zgw_po_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_po_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_header TYPE REF TO zcl_zpo_header.
    DATA lo_items TYPE REF TO zcl_zpo_items.
    DATA lo_release TYPE REF TO zcl_zpo_release.
    CASE iv_entity_set_name.
      WHEN 'PurchaseOrderSet'.
        CREATE OBJECT lo_header.
        " assistance class: zcl_zpo_header ; read FM: BAPI_PO_GETDETAIL1
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_header->zif_zpo_header~po_getdetail1( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'PurchaseOrderReleaseInfoSet'.
        CREATE OBJECT lo_release.
        " assistance class: zcl_zpo_release ; read FM: BAPI_PO_GETRELINFO
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_release->zif_zpo_release~po_getrelinfo( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'PurchaseOrderItemSet'.
        CREATE OBJECT lo_items.
        " assistance class: zcl_zpo_items ; read FM: BAPI_PO_GETITEMS
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_items->zif_zpo_items~po_getitems( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_header TYPE REF TO zcl_zpo_header.
    DATA lo_release TYPE REF TO zcl_zpo_release.
    CASE iv_action_name.
      WHEN 'PoCreate'.
        CREATE OBJECT lo_header.
        " assistance class: zcl_zpo_header ; write FM: BAPI_PO_CREATE1
        " TODO bind it_parameter -> adapter params
        " lo_header->zif_zpo_header~po_create1( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'PoChange'.
        CREATE OBJECT lo_header.
        " assistance class: zcl_zpo_header ; write FM: BAPI_PO_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_header->zif_zpo_header~po_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'PoCancel'.
        CREATE OBJECT lo_header.
        " assistance class: zcl_zpo_header ; write FM: BAPI_PO_CANCEL
        " TODO bind it_parameter -> adapter params
        " lo_header->zif_zpo_header~po_cancel( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'PoRelease'.
        CREATE OBJECT lo_release.
        " assistance class: zcl_zpo_release ; write FM: BAPI_PO_RELEASE
        " TODO bind it_parameter -> adapter params
        " lo_release->zif_zpo_release~po_release( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'PoResetRelease'.
        CREATE OBJECT lo_release.
        " assistance class: zcl_zpo_release ; write FM: BAPI_PO_RESET_RELEASE
        " TODO bind it_parameter -> adapter params
        " lo_release->zif_zpo_release~po_reset_release( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
