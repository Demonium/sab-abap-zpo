*"* ZPO — PO header (BUS2012) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zpo_header PUBLIC.

  "! Wraps BAPI_PO_GETDETAIL1.
  METHODS po_getdetail1
    IMPORTING
      !account_assignment TYPE BAPIMMPARA-SELECTION OPTIONAL
      !delivery_address TYPE BAPIMMPARA-SELECTION OPTIONAL
      !header_text TYPE BAPIMMPARA-SELECTION OPTIONAL
      !invoiceplan TYPE BAPIMMPARA-SELECTION OPTIONAL
      !item_text TYPE BAPIMMPARA-SELECTION OPTIONAL
      !purchaseorder TYPE BAPIMEPOHEADER-PO_NUMBER
      !serialnumbers TYPE BAPIMMPARA-SELECTION OPTIONAL
      !services TYPE BAPIMMPARA-SELECTION OPTIONAL
      !version TYPE BAPIMMPARA-SELECTION OPTIONAL
    EXPORTING
      !poexpimpheader TYPE BAPIEIKP
      !poheader TYPE BAPIMEPOHEADER
    CHANGING
      !allversions TYPE zif_zpo_types=>tt_bapimedcm_allversions
      !extensionout TYPE zif_zpo_types=>tt_bapiparex
      !invplanheader TYPE zif_zpo_types=>tt_bapi_invoice_plan_header
      !invplanitem TYPE zif_zpo_types=>tt_bapi_invoice_plan_item
      !poaccount TYPE zif_zpo_types=>tt_bapimepoaccount
      !poaddrdelivery TYPE zif_zpo_types=>tt_bapimepoaddrdelivery
      !pocomponents TYPE zif_zpo_types=>tt_bapimepocomponent
      !pocond TYPE zif_zpo_types=>tt_bapimepocond
      !pocondheader TYPE zif_zpo_types=>tt_bapimepocondheader
      !poconfirmation TYPE zif_zpo_types=>tt_bapiekes
      !pocontractlimits TYPE zif_zpo_types=>tt_bapiesucc
      !poexpimpitem TYPE zif_zpo_types=>tt_bapieipo
      !pohistory TYPE zif_zpo_types=>tt_bapiekbe
      !pohistory_ma TYPE zif_zpo_types=>tt_bapiekbe_ma
      !pohistory_totals TYPE zif_zpo_types=>tt_bapiekbes
      !poitem TYPE zif_zpo_types=>tt_bapimepoitem
      !polimits TYPE zif_zpo_types=>tt_bapiesuhc
      !popartner TYPE zif_zpo_types=>tt_bapiekkop
      !poschedule TYPE zif_zpo_types=>tt_bapimeposchedule
      !poservices TYPE zif_zpo_types=>tt_bapiesllc
      !poshippingexp TYPE zif_zpo_types=>tt_bapimeposhippexp
      !posrvaccessvalues TYPE zif_zpo_types=>tt_bapiesklc
      !potextheader TYPE zif_zpo_types=>tt_bapimepotextheader
      !potextitem TYPE zif_zpo_types=>tt_bapimepotext
      !return TYPE zif_zpo_types=>tt_bapiret2
      !serialnumber TYPE zif_zpo_types=>tt_bapimeposerialno
    RAISING zcx_zpo_error.

  "! Wraps BAPI_PO_CREATE1.
  METHODS po_create1
    IMPORTING
      !memory_complete TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !memory_uncomplete TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !no_authority TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !no_message_req TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !no_messaging TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !no_price_from_po TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !park_complete TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !park_uncomplete TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !poaddrvendor TYPE BAPIMEPOADDRVENDOR OPTIONAL
      !poexpimpheader TYPE BAPIEIKP OPTIONAL
      !poexpimpheaderx TYPE BAPIEIKPX OPTIONAL
      !poheader TYPE BAPIMEPOHEADER
      !poheaderx TYPE BAPIMEPOHEADERX OPTIONAL
      !testrun TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !versions TYPE BAPIMEDCM OPTIONAL
    EXPORTING
      !expheader TYPE BAPIMEPOHEADER
      !exppoexpimpheader TYPE BAPIEIKP
      !exppurchaseorder TYPE BAPIMEPOHEADER-PO_NUMBER
    CHANGING
      !allversions TYPE zif_zpo_types=>tt_bapimedcm_allversions
      !extensionin TYPE zif_zpo_types=>tt_bapiparex
      !extensionout TYPE zif_zpo_types=>tt_bapiparex
      !invplanheader TYPE zif_zpo_types=>tt_bapi_invoice_plan_header
      !invplanheaderx TYPE zif_zpo_types=>tt_bapi_invoice_plan_headerx
      !invplanitem TYPE zif_zpo_types=>tt_bapi_invoice_plan_item
      !invplanitemx TYPE zif_zpo_types=>tt_bapi_invoice_plan_itemx
      !poaccount TYPE zif_zpo_types=>tt_bapimepoaccount
      !poaccountprofitsegment TYPE zif_zpo_types=>tt_bapimepoaccountprofitsegment
      !poaccountx TYPE zif_zpo_types=>tt_bapimepoaccountx
      !poaddrdelivery TYPE zif_zpo_types=>tt_bapimepoaddrdelivery
      !pocomponents TYPE zif_zpo_types=>tt_bapimepocomponent
      !pocomponentsx TYPE zif_zpo_types=>tt_bapimepocomponentx
      !pocond TYPE zif_zpo_types=>tt_bapimepocond
      !pocondheader TYPE zif_zpo_types=>tt_bapimepocondheader
      !pocondheaderx TYPE zif_zpo_types=>tt_bapimepocondheaderx
      !pocondx TYPE zif_zpo_types=>tt_bapimepocondx
      !pocontractlimits TYPE zif_zpo_types=>tt_bapiesucc
      !poexpimpitem TYPE zif_zpo_types=>tt_bapieipo
      !poexpimpitemx TYPE zif_zpo_types=>tt_bapieipox
      !poitem TYPE zif_zpo_types=>tt_bapimepoitem
      !poitemx TYPE zif_zpo_types=>tt_bapimepoitemx
      !polimits TYPE zif_zpo_types=>tt_bapiesuhc
      !popartner TYPE zif_zpo_types=>tt_bapiekkop
      !poschedule TYPE zif_zpo_types=>tt_bapimeposchedule
      !poschedulex TYPE zif_zpo_types=>tt_bapimeposchedulx
      !poservices TYPE zif_zpo_types=>tt_bapiesllc
      !poservicestext TYPE zif_zpo_types=>tt_bapieslltx
      !poshipping TYPE zif_zpo_types=>tt_bapiitemship
      !poshippingexp TYPE zif_zpo_types=>tt_bapimeposhippexp
      !poshippingx TYPE zif_zpo_types=>tt_bapiitemshipx
      !posrvaccessvalues TYPE zif_zpo_types=>tt_bapiesklc
      !potextheader TYPE zif_zpo_types=>tt_bapimepotextheader
      !potextitem TYPE zif_zpo_types=>tt_bapimepotext
      !return TYPE zif_zpo_types=>tt_bapiret2
      !serialnumber TYPE zif_zpo_types=>tt_bapimeposerialno
      !serialnumberx TYPE zif_zpo_types=>tt_bapimeposerialnox
    RAISING zcx_zpo_error.

  "! Wraps BAPI_PO_CHANGE.
  METHODS po_change
    IMPORTING
      !memory_complete TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !memory_uncomplete TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !no_authority TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !no_message_req TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !no_messaging TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !no_price_from_po TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !park_complete TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !park_uncomplete TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !poaddrvendor TYPE BAPIMEPOADDRVENDOR OPTIONAL
      !poexpimpheader TYPE BAPIEIKP OPTIONAL
      !poexpimpheaderx TYPE BAPIEIKPX OPTIONAL
      !poheader TYPE BAPIMEPOHEADER OPTIONAL
      !poheaderx TYPE BAPIMEPOHEADERX OPTIONAL
      !purchaseorder TYPE BAPIMEPOHEADER-PO_NUMBER
      !testrun TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !versions TYPE BAPIMEDCM OPTIONAL
    EXPORTING
      !expheader TYPE BAPIMEPOHEADER
      !exppoexpimpheader TYPE BAPIEIKP
    CHANGING
      !allversions TYPE zif_zpo_types=>tt_bapimedcm_allversions
      !extensionin TYPE zif_zpo_types=>tt_bapiparex
      !extensionout TYPE zif_zpo_types=>tt_bapiparex
      !invplanheader TYPE zif_zpo_types=>tt_bapi_invoice_plan_header
      !invplanheaderx TYPE zif_zpo_types=>tt_bapi_invoice_plan_headerx
      !invplanitem TYPE zif_zpo_types=>tt_bapi_invoice_plan_item
      !invplanitemx TYPE zif_zpo_types=>tt_bapi_invoice_plan_itemx
      !poaccount TYPE zif_zpo_types=>tt_bapimepoaccount
      !poaccountprofitsegment TYPE zif_zpo_types=>tt_bapimepoaccountprofitsegment
      !poaccountx TYPE zif_zpo_types=>tt_bapimepoaccountx
      !poaddrdelivery TYPE zif_zpo_types=>tt_bapimepoaddrdelivery
      !pocomponents TYPE zif_zpo_types=>tt_bapimepocomponent
      !pocomponentsx TYPE zif_zpo_types=>tt_bapimepocomponentx
      !pocond TYPE zif_zpo_types=>tt_bapimepocond
      !pocondheader TYPE zif_zpo_types=>tt_bapimepocondheader
      !pocondheaderx TYPE zif_zpo_types=>tt_bapimepocondheaderx
      !pocondx TYPE zif_zpo_types=>tt_bapimepocondx
      !poconfirmation TYPE zif_zpo_types=>tt_bapiekes
      !pocontractlimits TYPE zif_zpo_types=>tt_bapiesucc
      !poexpimpitem TYPE zif_zpo_types=>tt_bapieipo
      !poexpimpitemx TYPE zif_zpo_types=>tt_bapieipox
      !pohistory TYPE zif_zpo_types=>tt_bapiekbe
      !pohistory_ma TYPE zif_zpo_types=>tt_bapiekbe_ma
      !pohistory_totals TYPE zif_zpo_types=>tt_bapiekbes
      !poitem TYPE zif_zpo_types=>tt_bapimepoitem
      !poitemx TYPE zif_zpo_types=>tt_bapimepoitemx
      !polimits TYPE zif_zpo_types=>tt_bapiesuhc
      !popartner TYPE zif_zpo_types=>tt_bapiekkop
      !poschedule TYPE zif_zpo_types=>tt_bapimeposchedule
      !poschedulex TYPE zif_zpo_types=>tt_bapimeposchedulx
      !poservices TYPE zif_zpo_types=>tt_bapiesllc
      !poservicestext TYPE zif_zpo_types=>tt_bapieslltx
      !poshipping TYPE zif_zpo_types=>tt_bapiitemship
      !poshippingexp TYPE zif_zpo_types=>tt_bapimeposhippexp
      !poshippingx TYPE zif_zpo_types=>tt_bapiitemshipx
      !posrvaccessvalues TYPE zif_zpo_types=>tt_bapiesklc
      !potextheader TYPE zif_zpo_types=>tt_bapimepotextheader
      !potextitem TYPE zif_zpo_types=>tt_bapimepotext
      !return TYPE zif_zpo_types=>tt_bapiret2
      !serialnumber TYPE zif_zpo_types=>tt_bapimeposerialno
      !serialnumberx TYPE zif_zpo_types=>tt_bapimeposerialnox
    RAISING zcx_zpo_error.

  "! Wraps BAPI_PO_CANCEL.
  "! No introspection JSON yet — stub signature.
  METHODS po_cancel RAISING zcx_zpo_error.

ENDINTERFACE.
