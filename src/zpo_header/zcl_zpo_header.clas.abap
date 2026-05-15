*"* ZPO — PO header (BUS2012) adapter. Generated (phase 2).
*"* Optional zif_zpo_header_exit runs before/after each FM call.
CLASS zcl_zpo_header DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zpo_header.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zpo_header_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zpo_header_exit.
ENDCLASS.

CLASS zcl_zpo_header IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zpo_header~po_getdetail1.
    DATA l_account_assignment TYPE BAPIMMPARA-SELECTION.
    DATA l_delivery_address TYPE BAPIMMPARA-SELECTION.
    DATA l_header_text TYPE BAPIMMPARA-SELECTION.
    DATA l_invoiceplan TYPE BAPIMMPARA-SELECTION.
    DATA l_item_text TYPE BAPIMMPARA-SELECTION.
    DATA l_purchaseorder TYPE BAPIMEPOHEADER-PO_NUMBER.
    DATA l_serialnumbers TYPE BAPIMMPARA-SELECTION.
    DATA l_services TYPE BAPIMMPARA-SELECTION.
    DATA l_version TYPE BAPIMMPARA-SELECTION.
    DATA l_poexpimpheader TYPE BAPIEIKP.
    DATA l_poheader TYPE BAPIMEPOHEADER.
    DATA l_allversions TYPE zif_zpo_types=>tt_bapimedcm_allversions.
    DATA l_extensionout TYPE zif_zpo_types=>tt_bapiparex.
    DATA l_invplanheader TYPE zif_zpo_types=>tt_bapi_invoice_plan_header.
    DATA l_invplanitem TYPE zif_zpo_types=>tt_bapi_invoice_plan_item.
    DATA l_poaccount TYPE zif_zpo_types=>tt_bapimepoaccount.
    DATA l_poaddrdelivery TYPE zif_zpo_types=>tt_bapimepoaddrdelivery.
    DATA l_pocomponents TYPE zif_zpo_types=>tt_bapimepocomponent.
    DATA l_pocond TYPE zif_zpo_types=>tt_bapimepocond.
    DATA l_pocondheader TYPE zif_zpo_types=>tt_bapimepocondheader.
    DATA l_poconfirmation TYPE zif_zpo_types=>tt_bapiekes.
    DATA l_pocontractlimits TYPE zif_zpo_types=>tt_bapiesucc.
    DATA l_poexpimpitem TYPE zif_zpo_types=>tt_bapieipo.
    DATA l_pohistory TYPE zif_zpo_types=>tt_bapiekbe.
    DATA l_pohistory_ma TYPE zif_zpo_types=>tt_bapiekbe_ma.
    DATA l_pohistory_totals TYPE zif_zpo_types=>tt_bapiekbes.
    DATA l_poitem TYPE zif_zpo_types=>tt_bapimepoitem.
    DATA l_polimits TYPE zif_zpo_types=>tt_bapiesuhc.
    DATA l_popartner TYPE zif_zpo_types=>tt_bapiekkop.
    DATA l_poschedule TYPE zif_zpo_types=>tt_bapimeposchedule.
    DATA l_poservices TYPE zif_zpo_types=>tt_bapiesllc.
    DATA l_poshippingexp TYPE zif_zpo_types=>tt_bapimeposhippexp.
    DATA l_posrvaccessvalues TYPE zif_zpo_types=>tt_bapiesklc.
    DATA l_potextheader TYPE zif_zpo_types=>tt_bapimepotextheader.
    DATA l_potextitem TYPE zif_zpo_types=>tt_bapimepotext.
    DATA l_return TYPE zif_zpo_types=>tt_bapiret2.
    DATA l_serialnumber TYPE zif_zpo_types=>tt_bapimeposerialno.
    l_account_assignment = account_assignment.
    l_delivery_address = delivery_address.
    l_header_text = header_text.
    l_invoiceplan = invoiceplan.
    l_item_text = item_text.
    l_purchaseorder = purchaseorder.
    l_serialnumbers = serialnumbers.
    l_services = services.
    l_version = version.
    l_allversions = allversions.
    l_extensionout = extensionout.
    l_invplanheader = invplanheader.
    l_invplanitem = invplanitem.
    l_poaccount = poaccount.
    l_poaddrdelivery = poaddrdelivery.
    l_pocomponents = pocomponents.
    l_pocond = pocond.
    l_pocondheader = pocondheader.
    l_poconfirmation = poconfirmation.
    l_pocontractlimits = pocontractlimits.
    l_poexpimpitem = poexpimpitem.
    l_pohistory = pohistory.
    l_pohistory_ma = pohistory_ma.
    l_pohistory_totals = pohistory_totals.
    l_poitem = poitem.
    l_polimits = polimits.
    l_popartner = popartner.
    l_poschedule = poschedule.
    l_poservices = poservices.
    l_poshippingexp = poshippingexp.
    l_posrvaccessvalues = posrvaccessvalues.
    l_potextheader = potextheader.
    l_potextitem = potextitem.
    l_return = return.
    l_serialnumber = serialnumber.

    IF mo_exit IS BOUND.
      mo_exit->before_po_getdetail1( CHANGING
        account_assignment = l_account_assignment
        delivery_address = l_delivery_address
        header_text = l_header_text
        invoiceplan = l_invoiceplan
        item_text = l_item_text
        purchaseorder = l_purchaseorder
        serialnumbers = l_serialnumbers
        services = l_services
        version = l_version
        poexpimpheader = l_poexpimpheader
        poheader = l_poheader
        allversions = l_allversions
        extensionout = l_extensionout
        invplanheader = l_invplanheader
        invplanitem = l_invplanitem
        poaccount = l_poaccount
        poaddrdelivery = l_poaddrdelivery
        pocomponents = l_pocomponents
        pocond = l_pocond
        pocondheader = l_pocondheader
        poconfirmation = l_poconfirmation
        pocontractlimits = l_pocontractlimits
        poexpimpitem = l_poexpimpitem
        pohistory = l_pohistory
        pohistory_ma = l_pohistory_ma
        pohistory_totals = l_pohistory_totals
        poitem = l_poitem
        polimits = l_polimits
        popartner = l_popartner
        poschedule = l_poschedule
        poservices = l_poservices
        poshippingexp = l_poshippingexp
        posrvaccessvalues = l_posrvaccessvalues
        potextheader = l_potextheader
        potextitem = l_potextitem
        return = l_return
        serialnumber = l_serialnumber ).
    ENDIF.

    CALL FUNCTION 'BAPI_PO_GETDETAIL1'
      EXPORTING
        ACCOUNT_ASSIGNMENT = l_account_assignment
        DELIVERY_ADDRESS   = l_delivery_address
        HEADER_TEXT        = l_header_text
        INVOICEPLAN        = l_invoiceplan
        ITEM_TEXT          = l_item_text
        PURCHASEORDER      = l_purchaseorder
        SERIALNUMBERS      = l_serialnumbers
        SERVICES           = l_services
        VERSION            = l_version
      IMPORTING
        POEXPIMPHEADER = l_poexpimpheader
        POHEADER       = l_poheader
      TABLES
        ALLVERSIONS       = l_allversions
        EXTENSIONOUT      = l_extensionout
        INVPLANHEADER     = l_invplanheader
        INVPLANITEM       = l_invplanitem
        POACCOUNT         = l_poaccount
        POADDRDELIVERY    = l_poaddrdelivery
        POCOMPONENTS      = l_pocomponents
        POCOND            = l_pocond
        POCONDHEADER      = l_pocondheader
        POCONFIRMATION    = l_poconfirmation
        POCONTRACTLIMITS  = l_pocontractlimits
        POEXPIMPITEM      = l_poexpimpitem
        POHISTORY         = l_pohistory
        POHISTORY_MA      = l_pohistory_ma
        POHISTORY_TOTALS  = l_pohistory_totals
        POITEM            = l_poitem
        POLIMITS          = l_polimits
        POPARTNER         = l_popartner
        POSCHEDULE        = l_poschedule
        POSERVICES        = l_poservices
        POSHIPPINGEXP     = l_poshippingexp
        POSRVACCESSVALUES = l_posrvaccessvalues
        POTEXTHEADER      = l_potextheader
        POTEXTITEM        = l_potextitem
        RETURN            = l_return
        SERIALNUMBER      = l_serialnumber.

    IF mo_exit IS BOUND.
      mo_exit->after_po_getdetail1( CHANGING
        account_assignment = l_account_assignment
        delivery_address = l_delivery_address
        header_text = l_header_text
        invoiceplan = l_invoiceplan
        item_text = l_item_text
        purchaseorder = l_purchaseorder
        serialnumbers = l_serialnumbers
        services = l_services
        version = l_version
        poexpimpheader = l_poexpimpheader
        poheader = l_poheader
        allversions = l_allversions
        extensionout = l_extensionout
        invplanheader = l_invplanheader
        invplanitem = l_invplanitem
        poaccount = l_poaccount
        poaddrdelivery = l_poaddrdelivery
        pocomponents = l_pocomponents
        pocond = l_pocond
        pocondheader = l_pocondheader
        poconfirmation = l_poconfirmation
        pocontractlimits = l_pocontractlimits
        poexpimpitem = l_poexpimpitem
        pohistory = l_pohistory
        pohistory_ma = l_pohistory_ma
        pohistory_totals = l_pohistory_totals
        poitem = l_poitem
        polimits = l_polimits
        popartner = l_popartner
        poschedule = l_poschedule
        poservices = l_poservices
        poshippingexp = l_poshippingexp
        posrvaccessvalues = l_posrvaccessvalues
        potextheader = l_potextheader
        potextitem = l_potextitem
        return = l_return
        serialnumber = l_serialnumber ).
    ENDIF.

    poexpimpheader = l_poexpimpheader.
    poheader = l_poheader.
    allversions = l_allversions.
    extensionout = l_extensionout.
    invplanheader = l_invplanheader.
    invplanitem = l_invplanitem.
    poaccount = l_poaccount.
    poaddrdelivery = l_poaddrdelivery.
    pocomponents = l_pocomponents.
    pocond = l_pocond.
    pocondheader = l_pocondheader.
    poconfirmation = l_poconfirmation.
    pocontractlimits = l_pocontractlimits.
    poexpimpitem = l_poexpimpitem.
    pohistory = l_pohistory.
    pohistory_ma = l_pohistory_ma.
    pohistory_totals = l_pohistory_totals.
    poitem = l_poitem.
    polimits = l_polimits.
    popartner = l_popartner.
    poschedule = l_poschedule.
    poservices = l_poservices.
    poshippingexp = l_poshippingexp.
    posrvaccessvalues = l_posrvaccessvalues.
    potextheader = l_potextheader.
    potextitem = l_potextitem.
    return = l_return.
    serialnumber = l_serialnumber.
  ENDMETHOD.

  METHOD zif_zpo_header~po_create1.
    DATA l_memory_complete TYPE BAPIFLAG-BAPIFLAG.
    DATA l_memory_uncomplete TYPE BAPIFLAG-BAPIFLAG.
    DATA l_no_authority TYPE BAPIFLAG-BAPIFLAG.
    DATA l_no_message_req TYPE BAPIFLAG-BAPIFLAG.
    DATA l_no_messaging TYPE BAPIFLAG-BAPIFLAG.
    DATA l_no_price_from_po TYPE BAPIFLAG-BAPIFLAG.
    DATA l_park_complete TYPE BAPIFLAG-BAPIFLAG.
    DATA l_park_uncomplete TYPE BAPIFLAG-BAPIFLAG.
    DATA l_poaddrvendor TYPE BAPIMEPOADDRVENDOR.
    DATA l_poexpimpheader TYPE BAPIEIKP.
    DATA l_poexpimpheaderx TYPE BAPIEIKPX.
    DATA l_poheader TYPE BAPIMEPOHEADER.
    DATA l_poheaderx TYPE BAPIMEPOHEADERX.
    DATA l_testrun TYPE BAPIFLAG-BAPIFLAG.
    DATA l_versions TYPE BAPIMEDCM.
    DATA l_expheader TYPE BAPIMEPOHEADER.
    DATA l_exppoexpimpheader TYPE BAPIEIKP.
    DATA l_exppurchaseorder TYPE BAPIMEPOHEADER-PO_NUMBER.
    DATA l_allversions TYPE zif_zpo_types=>tt_bapimedcm_allversions.
    DATA l_extensionin TYPE zif_zpo_types=>tt_bapiparex.
    DATA l_extensionout TYPE zif_zpo_types=>tt_bapiparex.
    DATA l_invplanheader TYPE zif_zpo_types=>tt_bapi_invoice_plan_header.
    DATA l_invplanheaderx TYPE zif_zpo_types=>tt_bapi_invoice_plan_headerx.
    DATA l_invplanitem TYPE zif_zpo_types=>tt_bapi_invoice_plan_item.
    DATA l_invplanitemx TYPE zif_zpo_types=>tt_bapi_invoice_plan_itemx.
    DATA l_poaccount TYPE zif_zpo_types=>tt_bapimepoaccount.
    DATA l_poaccountprofitsegment TYPE zif_zpo_types=>tt_bapimepoaccountprofitsegment.
    DATA l_poaccountx TYPE zif_zpo_types=>tt_bapimepoaccountx.
    DATA l_poaddrdelivery TYPE zif_zpo_types=>tt_bapimepoaddrdelivery.
    DATA l_pocomponents TYPE zif_zpo_types=>tt_bapimepocomponent.
    DATA l_pocomponentsx TYPE zif_zpo_types=>tt_bapimepocomponentx.
    DATA l_pocond TYPE zif_zpo_types=>tt_bapimepocond.
    DATA l_pocondheader TYPE zif_zpo_types=>tt_bapimepocondheader.
    DATA l_pocondheaderx TYPE zif_zpo_types=>tt_bapimepocondheaderx.
    DATA l_pocondx TYPE zif_zpo_types=>tt_bapimepocondx.
    DATA l_pocontractlimits TYPE zif_zpo_types=>tt_bapiesucc.
    DATA l_poexpimpitem TYPE zif_zpo_types=>tt_bapieipo.
    DATA l_poexpimpitemx TYPE zif_zpo_types=>tt_bapieipox.
    DATA l_poitem TYPE zif_zpo_types=>tt_bapimepoitem.
    DATA l_poitemx TYPE zif_zpo_types=>tt_bapimepoitemx.
    DATA l_polimits TYPE zif_zpo_types=>tt_bapiesuhc.
    DATA l_popartner TYPE zif_zpo_types=>tt_bapiekkop.
    DATA l_poschedule TYPE zif_zpo_types=>tt_bapimeposchedule.
    DATA l_poschedulex TYPE zif_zpo_types=>tt_bapimeposchedulx.
    DATA l_poservices TYPE zif_zpo_types=>tt_bapiesllc.
    DATA l_poservicestext TYPE zif_zpo_types=>tt_bapieslltx.
    DATA l_poshipping TYPE zif_zpo_types=>tt_bapiitemship.
    DATA l_poshippingexp TYPE zif_zpo_types=>tt_bapimeposhippexp.
    DATA l_poshippingx TYPE zif_zpo_types=>tt_bapiitemshipx.
    DATA l_posrvaccessvalues TYPE zif_zpo_types=>tt_bapiesklc.
    DATA l_potextheader TYPE zif_zpo_types=>tt_bapimepotextheader.
    DATA l_potextitem TYPE zif_zpo_types=>tt_bapimepotext.
    DATA l_return TYPE zif_zpo_types=>tt_bapiret2.
    DATA l_serialnumber TYPE zif_zpo_types=>tt_bapimeposerialno.
    DATA l_serialnumberx TYPE zif_zpo_types=>tt_bapimeposerialnox.
    l_memory_complete = memory_complete.
    l_memory_uncomplete = memory_uncomplete.
    l_no_authority = no_authority.
    l_no_message_req = no_message_req.
    l_no_messaging = no_messaging.
    l_no_price_from_po = no_price_from_po.
    l_park_complete = park_complete.
    l_park_uncomplete = park_uncomplete.
    l_poaddrvendor = poaddrvendor.
    l_poexpimpheader = poexpimpheader.
    l_poexpimpheaderx = poexpimpheaderx.
    l_poheader = poheader.
    l_poheaderx = poheaderx.
    l_testrun = testrun.
    l_versions = versions.
    l_allversions = allversions.
    l_extensionin = extensionin.
    l_extensionout = extensionout.
    l_invplanheader = invplanheader.
    l_invplanheaderx = invplanheaderx.
    l_invplanitem = invplanitem.
    l_invplanitemx = invplanitemx.
    l_poaccount = poaccount.
    l_poaccountprofitsegment = poaccountprofitsegment.
    l_poaccountx = poaccountx.
    l_poaddrdelivery = poaddrdelivery.
    l_pocomponents = pocomponents.
    l_pocomponentsx = pocomponentsx.
    l_pocond = pocond.
    l_pocondheader = pocondheader.
    l_pocondheaderx = pocondheaderx.
    l_pocondx = pocondx.
    l_pocontractlimits = pocontractlimits.
    l_poexpimpitem = poexpimpitem.
    l_poexpimpitemx = poexpimpitemx.
    l_poitem = poitem.
    l_poitemx = poitemx.
    l_polimits = polimits.
    l_popartner = popartner.
    l_poschedule = poschedule.
    l_poschedulex = poschedulex.
    l_poservices = poservices.
    l_poservicestext = poservicestext.
    l_poshipping = poshipping.
    l_poshippingexp = poshippingexp.
    l_poshippingx = poshippingx.
    l_posrvaccessvalues = posrvaccessvalues.
    l_potextheader = potextheader.
    l_potextitem = potextitem.
    l_return = return.
    l_serialnumber = serialnumber.
    l_serialnumberx = serialnumberx.

    IF mo_exit IS BOUND.
      mo_exit->before_po_create1( CHANGING
        memory_complete = l_memory_complete
        memory_uncomplete = l_memory_uncomplete
        no_authority = l_no_authority
        no_message_req = l_no_message_req
        no_messaging = l_no_messaging
        no_price_from_po = l_no_price_from_po
        park_complete = l_park_complete
        park_uncomplete = l_park_uncomplete
        poaddrvendor = l_poaddrvendor
        poexpimpheader = l_poexpimpheader
        poexpimpheaderx = l_poexpimpheaderx
        poheader = l_poheader
        poheaderx = l_poheaderx
        testrun = l_testrun
        versions = l_versions
        expheader = l_expheader
        exppoexpimpheader = l_exppoexpimpheader
        exppurchaseorder = l_exppurchaseorder
        allversions = l_allversions
        extensionin = l_extensionin
        extensionout = l_extensionout
        invplanheader = l_invplanheader
        invplanheaderx = l_invplanheaderx
        invplanitem = l_invplanitem
        invplanitemx = l_invplanitemx
        poaccount = l_poaccount
        poaccountprofitsegment = l_poaccountprofitsegment
        poaccountx = l_poaccountx
        poaddrdelivery = l_poaddrdelivery
        pocomponents = l_pocomponents
        pocomponentsx = l_pocomponentsx
        pocond = l_pocond
        pocondheader = l_pocondheader
        pocondheaderx = l_pocondheaderx
        pocondx = l_pocondx
        pocontractlimits = l_pocontractlimits
        poexpimpitem = l_poexpimpitem
        poexpimpitemx = l_poexpimpitemx
        poitem = l_poitem
        poitemx = l_poitemx
        polimits = l_polimits
        popartner = l_popartner
        poschedule = l_poschedule
        poschedulex = l_poschedulex
        poservices = l_poservices
        poservicestext = l_poservicestext
        poshipping = l_poshipping
        poshippingexp = l_poshippingexp
        poshippingx = l_poshippingx
        posrvaccessvalues = l_posrvaccessvalues
        potextheader = l_potextheader
        potextitem = l_potextitem
        return = l_return
        serialnumber = l_serialnumber
        serialnumberx = l_serialnumberx ).
    ENDIF.

    CALL FUNCTION 'BAPI_PO_CREATE1'
      EXPORTING
        MEMORY_COMPLETE   = l_memory_complete
        MEMORY_UNCOMPLETE = l_memory_uncomplete
        NO_AUTHORITY      = l_no_authority
        NO_MESSAGE_REQ    = l_no_message_req
        NO_MESSAGING      = l_no_messaging
        NO_PRICE_FROM_PO  = l_no_price_from_po
        PARK_COMPLETE     = l_park_complete
        PARK_UNCOMPLETE   = l_park_uncomplete
        POADDRVENDOR      = l_poaddrvendor
        POEXPIMPHEADER    = l_poexpimpheader
        POEXPIMPHEADERX   = l_poexpimpheaderx
        POHEADER          = l_poheader
        POHEADERX         = l_poheaderx
        TESTRUN           = l_testrun
        VERSIONS          = l_versions
      IMPORTING
        EXPHEADER         = l_expheader
        EXPPOEXPIMPHEADER = l_exppoexpimpheader
        EXPPURCHASEORDER  = l_exppurchaseorder
      TABLES
        ALLVERSIONS            = l_allversions
        EXTENSIONIN            = l_extensionin
        EXTENSIONOUT           = l_extensionout
        INVPLANHEADER          = l_invplanheader
        INVPLANHEADERX         = l_invplanheaderx
        INVPLANITEM            = l_invplanitem
        INVPLANITEMX           = l_invplanitemx
        POACCOUNT              = l_poaccount
        POACCOUNTPROFITSEGMENT = l_poaccountprofitsegment
        POACCOUNTX             = l_poaccountx
        POADDRDELIVERY         = l_poaddrdelivery
        POCOMPONENTS           = l_pocomponents
        POCOMPONENTSX          = l_pocomponentsx
        POCOND                 = l_pocond
        POCONDHEADER           = l_pocondheader
        POCONDHEADERX          = l_pocondheaderx
        POCONDX                = l_pocondx
        POCONTRACTLIMITS       = l_pocontractlimits
        POEXPIMPITEM           = l_poexpimpitem
        POEXPIMPITEMX          = l_poexpimpitemx
        POITEM                 = l_poitem
        POITEMX                = l_poitemx
        POLIMITS               = l_polimits
        POPARTNER              = l_popartner
        POSCHEDULE             = l_poschedule
        POSCHEDULEX            = l_poschedulex
        POSERVICES             = l_poservices
        POSERVICESTEXT         = l_poservicestext
        POSHIPPING             = l_poshipping
        POSHIPPINGEXP          = l_poshippingexp
        POSHIPPINGX            = l_poshippingx
        POSRVACCESSVALUES      = l_posrvaccessvalues
        POTEXTHEADER           = l_potextheader
        POTEXTITEM             = l_potextitem
        RETURN                 = l_return
        SERIALNUMBER           = l_serialnumber
        SERIALNUMBERX          = l_serialnumberx.

    IF mo_exit IS BOUND.
      mo_exit->after_po_create1( CHANGING
        memory_complete = l_memory_complete
        memory_uncomplete = l_memory_uncomplete
        no_authority = l_no_authority
        no_message_req = l_no_message_req
        no_messaging = l_no_messaging
        no_price_from_po = l_no_price_from_po
        park_complete = l_park_complete
        park_uncomplete = l_park_uncomplete
        poaddrvendor = l_poaddrvendor
        poexpimpheader = l_poexpimpheader
        poexpimpheaderx = l_poexpimpheaderx
        poheader = l_poheader
        poheaderx = l_poheaderx
        testrun = l_testrun
        versions = l_versions
        expheader = l_expheader
        exppoexpimpheader = l_exppoexpimpheader
        exppurchaseorder = l_exppurchaseorder
        allversions = l_allversions
        extensionin = l_extensionin
        extensionout = l_extensionout
        invplanheader = l_invplanheader
        invplanheaderx = l_invplanheaderx
        invplanitem = l_invplanitem
        invplanitemx = l_invplanitemx
        poaccount = l_poaccount
        poaccountprofitsegment = l_poaccountprofitsegment
        poaccountx = l_poaccountx
        poaddrdelivery = l_poaddrdelivery
        pocomponents = l_pocomponents
        pocomponentsx = l_pocomponentsx
        pocond = l_pocond
        pocondheader = l_pocondheader
        pocondheaderx = l_pocondheaderx
        pocondx = l_pocondx
        pocontractlimits = l_pocontractlimits
        poexpimpitem = l_poexpimpitem
        poexpimpitemx = l_poexpimpitemx
        poitem = l_poitem
        poitemx = l_poitemx
        polimits = l_polimits
        popartner = l_popartner
        poschedule = l_poschedule
        poschedulex = l_poschedulex
        poservices = l_poservices
        poservicestext = l_poservicestext
        poshipping = l_poshipping
        poshippingexp = l_poshippingexp
        poshippingx = l_poshippingx
        posrvaccessvalues = l_posrvaccessvalues
        potextheader = l_potextheader
        potextitem = l_potextitem
        return = l_return
        serialnumber = l_serialnumber
        serialnumberx = l_serialnumberx ).
    ENDIF.

    expheader = l_expheader.
    exppoexpimpheader = l_exppoexpimpheader.
    exppurchaseorder = l_exppurchaseorder.
    allversions = l_allversions.
    extensionin = l_extensionin.
    extensionout = l_extensionout.
    invplanheader = l_invplanheader.
    invplanheaderx = l_invplanheaderx.
    invplanitem = l_invplanitem.
    invplanitemx = l_invplanitemx.
    poaccount = l_poaccount.
    poaccountprofitsegment = l_poaccountprofitsegment.
    poaccountx = l_poaccountx.
    poaddrdelivery = l_poaddrdelivery.
    pocomponents = l_pocomponents.
    pocomponentsx = l_pocomponentsx.
    pocond = l_pocond.
    pocondheader = l_pocondheader.
    pocondheaderx = l_pocondheaderx.
    pocondx = l_pocondx.
    pocontractlimits = l_pocontractlimits.
    poexpimpitem = l_poexpimpitem.
    poexpimpitemx = l_poexpimpitemx.
    poitem = l_poitem.
    poitemx = l_poitemx.
    polimits = l_polimits.
    popartner = l_popartner.
    poschedule = l_poschedule.
    poschedulex = l_poschedulex.
    poservices = l_poservices.
    poservicestext = l_poservicestext.
    poshipping = l_poshipping.
    poshippingexp = l_poshippingexp.
    poshippingx = l_poshippingx.
    posrvaccessvalues = l_posrvaccessvalues.
    potextheader = l_potextheader.
    potextitem = l_potextitem.
    return = l_return.
    serialnumber = l_serialnumber.
    serialnumberx = l_serialnumberx.
  ENDMETHOD.

  METHOD zif_zpo_header~po_change.
    DATA l_memory_complete TYPE BAPIFLAG-BAPIFLAG.
    DATA l_memory_uncomplete TYPE BAPIFLAG-BAPIFLAG.
    DATA l_no_authority TYPE BAPIFLAG-BAPIFLAG.
    DATA l_no_message_req TYPE BAPIFLAG-BAPIFLAG.
    DATA l_no_messaging TYPE BAPIFLAG-BAPIFLAG.
    DATA l_no_price_from_po TYPE BAPIFLAG-BAPIFLAG.
    DATA l_park_complete TYPE BAPIFLAG-BAPIFLAG.
    DATA l_park_uncomplete TYPE BAPIFLAG-BAPIFLAG.
    DATA l_poaddrvendor TYPE BAPIMEPOADDRVENDOR.
    DATA l_poexpimpheader TYPE BAPIEIKP.
    DATA l_poexpimpheaderx TYPE BAPIEIKPX.
    DATA l_poheader TYPE BAPIMEPOHEADER.
    DATA l_poheaderx TYPE BAPIMEPOHEADERX.
    DATA l_purchaseorder TYPE BAPIMEPOHEADER-PO_NUMBER.
    DATA l_testrun TYPE BAPIFLAG-BAPIFLAG.
    DATA l_versions TYPE BAPIMEDCM.
    DATA l_expheader TYPE BAPIMEPOHEADER.
    DATA l_exppoexpimpheader TYPE BAPIEIKP.
    DATA l_allversions TYPE zif_zpo_types=>tt_bapimedcm_allversions.
    DATA l_extensionin TYPE zif_zpo_types=>tt_bapiparex.
    DATA l_extensionout TYPE zif_zpo_types=>tt_bapiparex.
    DATA l_invplanheader TYPE zif_zpo_types=>tt_bapi_invoice_plan_header.
    DATA l_invplanheaderx TYPE zif_zpo_types=>tt_bapi_invoice_plan_headerx.
    DATA l_invplanitem TYPE zif_zpo_types=>tt_bapi_invoice_plan_item.
    DATA l_invplanitemx TYPE zif_zpo_types=>tt_bapi_invoice_plan_itemx.
    DATA l_poaccount TYPE zif_zpo_types=>tt_bapimepoaccount.
    DATA l_poaccountprofitsegment TYPE zif_zpo_types=>tt_bapimepoaccountprofitsegment.
    DATA l_poaccountx TYPE zif_zpo_types=>tt_bapimepoaccountx.
    DATA l_poaddrdelivery TYPE zif_zpo_types=>tt_bapimepoaddrdelivery.
    DATA l_pocomponents TYPE zif_zpo_types=>tt_bapimepocomponent.
    DATA l_pocomponentsx TYPE zif_zpo_types=>tt_bapimepocomponentx.
    DATA l_pocond TYPE zif_zpo_types=>tt_bapimepocond.
    DATA l_pocondheader TYPE zif_zpo_types=>tt_bapimepocondheader.
    DATA l_pocondheaderx TYPE zif_zpo_types=>tt_bapimepocondheaderx.
    DATA l_pocondx TYPE zif_zpo_types=>tt_bapimepocondx.
    DATA l_poconfirmation TYPE zif_zpo_types=>tt_bapiekes.
    DATA l_pocontractlimits TYPE zif_zpo_types=>tt_bapiesucc.
    DATA l_poexpimpitem TYPE zif_zpo_types=>tt_bapieipo.
    DATA l_poexpimpitemx TYPE zif_zpo_types=>tt_bapieipox.
    DATA l_pohistory TYPE zif_zpo_types=>tt_bapiekbe.
    DATA l_pohistory_ma TYPE zif_zpo_types=>tt_bapiekbe_ma.
    DATA l_pohistory_totals TYPE zif_zpo_types=>tt_bapiekbes.
    DATA l_poitem TYPE zif_zpo_types=>tt_bapimepoitem.
    DATA l_poitemx TYPE zif_zpo_types=>tt_bapimepoitemx.
    DATA l_polimits TYPE zif_zpo_types=>tt_bapiesuhc.
    DATA l_popartner TYPE zif_zpo_types=>tt_bapiekkop.
    DATA l_poschedule TYPE zif_zpo_types=>tt_bapimeposchedule.
    DATA l_poschedulex TYPE zif_zpo_types=>tt_bapimeposchedulx.
    DATA l_poservices TYPE zif_zpo_types=>tt_bapiesllc.
    DATA l_poservicestext TYPE zif_zpo_types=>tt_bapieslltx.
    DATA l_poshipping TYPE zif_zpo_types=>tt_bapiitemship.
    DATA l_poshippingexp TYPE zif_zpo_types=>tt_bapimeposhippexp.
    DATA l_poshippingx TYPE zif_zpo_types=>tt_bapiitemshipx.
    DATA l_posrvaccessvalues TYPE zif_zpo_types=>tt_bapiesklc.
    DATA l_potextheader TYPE zif_zpo_types=>tt_bapimepotextheader.
    DATA l_potextitem TYPE zif_zpo_types=>tt_bapimepotext.
    DATA l_return TYPE zif_zpo_types=>tt_bapiret2.
    DATA l_serialnumber TYPE zif_zpo_types=>tt_bapimeposerialno.
    DATA l_serialnumberx TYPE zif_zpo_types=>tt_bapimeposerialnox.
    l_memory_complete = memory_complete.
    l_memory_uncomplete = memory_uncomplete.
    l_no_authority = no_authority.
    l_no_message_req = no_message_req.
    l_no_messaging = no_messaging.
    l_no_price_from_po = no_price_from_po.
    l_park_complete = park_complete.
    l_park_uncomplete = park_uncomplete.
    l_poaddrvendor = poaddrvendor.
    l_poexpimpheader = poexpimpheader.
    l_poexpimpheaderx = poexpimpheaderx.
    l_poheader = poheader.
    l_poheaderx = poheaderx.
    l_purchaseorder = purchaseorder.
    l_testrun = testrun.
    l_versions = versions.
    l_allversions = allversions.
    l_extensionin = extensionin.
    l_extensionout = extensionout.
    l_invplanheader = invplanheader.
    l_invplanheaderx = invplanheaderx.
    l_invplanitem = invplanitem.
    l_invplanitemx = invplanitemx.
    l_poaccount = poaccount.
    l_poaccountprofitsegment = poaccountprofitsegment.
    l_poaccountx = poaccountx.
    l_poaddrdelivery = poaddrdelivery.
    l_pocomponents = pocomponents.
    l_pocomponentsx = pocomponentsx.
    l_pocond = pocond.
    l_pocondheader = pocondheader.
    l_pocondheaderx = pocondheaderx.
    l_pocondx = pocondx.
    l_poconfirmation = poconfirmation.
    l_pocontractlimits = pocontractlimits.
    l_poexpimpitem = poexpimpitem.
    l_poexpimpitemx = poexpimpitemx.
    l_pohistory = pohistory.
    l_pohistory_ma = pohistory_ma.
    l_pohistory_totals = pohistory_totals.
    l_poitem = poitem.
    l_poitemx = poitemx.
    l_polimits = polimits.
    l_popartner = popartner.
    l_poschedule = poschedule.
    l_poschedulex = poschedulex.
    l_poservices = poservices.
    l_poservicestext = poservicestext.
    l_poshipping = poshipping.
    l_poshippingexp = poshippingexp.
    l_poshippingx = poshippingx.
    l_posrvaccessvalues = posrvaccessvalues.
    l_potextheader = potextheader.
    l_potextitem = potextitem.
    l_return = return.
    l_serialnumber = serialnumber.
    l_serialnumberx = serialnumberx.

    IF mo_exit IS BOUND.
      mo_exit->before_po_change( CHANGING
        memory_complete = l_memory_complete
        memory_uncomplete = l_memory_uncomplete
        no_authority = l_no_authority
        no_message_req = l_no_message_req
        no_messaging = l_no_messaging
        no_price_from_po = l_no_price_from_po
        park_complete = l_park_complete
        park_uncomplete = l_park_uncomplete
        poaddrvendor = l_poaddrvendor
        poexpimpheader = l_poexpimpheader
        poexpimpheaderx = l_poexpimpheaderx
        poheader = l_poheader
        poheaderx = l_poheaderx
        purchaseorder = l_purchaseorder
        testrun = l_testrun
        versions = l_versions
        expheader = l_expheader
        exppoexpimpheader = l_exppoexpimpheader
        allversions = l_allversions
        extensionin = l_extensionin
        extensionout = l_extensionout
        invplanheader = l_invplanheader
        invplanheaderx = l_invplanheaderx
        invplanitem = l_invplanitem
        invplanitemx = l_invplanitemx
        poaccount = l_poaccount
        poaccountprofitsegment = l_poaccountprofitsegment
        poaccountx = l_poaccountx
        poaddrdelivery = l_poaddrdelivery
        pocomponents = l_pocomponents
        pocomponentsx = l_pocomponentsx
        pocond = l_pocond
        pocondheader = l_pocondheader
        pocondheaderx = l_pocondheaderx
        pocondx = l_pocondx
        poconfirmation = l_poconfirmation
        pocontractlimits = l_pocontractlimits
        poexpimpitem = l_poexpimpitem
        poexpimpitemx = l_poexpimpitemx
        pohistory = l_pohistory
        pohistory_ma = l_pohistory_ma
        pohistory_totals = l_pohistory_totals
        poitem = l_poitem
        poitemx = l_poitemx
        polimits = l_polimits
        popartner = l_popartner
        poschedule = l_poschedule
        poschedulex = l_poschedulex
        poservices = l_poservices
        poservicestext = l_poservicestext
        poshipping = l_poshipping
        poshippingexp = l_poshippingexp
        poshippingx = l_poshippingx
        posrvaccessvalues = l_posrvaccessvalues
        potextheader = l_potextheader
        potextitem = l_potextitem
        return = l_return
        serialnumber = l_serialnumber
        serialnumberx = l_serialnumberx ).
    ENDIF.

    CALL FUNCTION 'BAPI_PO_CHANGE'
      EXPORTING
        MEMORY_COMPLETE   = l_memory_complete
        MEMORY_UNCOMPLETE = l_memory_uncomplete
        NO_AUTHORITY      = l_no_authority
        NO_MESSAGE_REQ    = l_no_message_req
        NO_MESSAGING      = l_no_messaging
        NO_PRICE_FROM_PO  = l_no_price_from_po
        PARK_COMPLETE     = l_park_complete
        PARK_UNCOMPLETE   = l_park_uncomplete
        POADDRVENDOR      = l_poaddrvendor
        POEXPIMPHEADER    = l_poexpimpheader
        POEXPIMPHEADERX   = l_poexpimpheaderx
        POHEADER          = l_poheader
        POHEADERX         = l_poheaderx
        PURCHASEORDER     = l_purchaseorder
        TESTRUN           = l_testrun
        VERSIONS          = l_versions
      IMPORTING
        EXPHEADER         = l_expheader
        EXPPOEXPIMPHEADER = l_exppoexpimpheader
      TABLES
        ALLVERSIONS            = l_allversions
        EXTENSIONIN            = l_extensionin
        EXTENSIONOUT           = l_extensionout
        INVPLANHEADER          = l_invplanheader
        INVPLANHEADERX         = l_invplanheaderx
        INVPLANITEM            = l_invplanitem
        INVPLANITEMX           = l_invplanitemx
        POACCOUNT              = l_poaccount
        POACCOUNTPROFITSEGMENT = l_poaccountprofitsegment
        POACCOUNTX             = l_poaccountx
        POADDRDELIVERY         = l_poaddrdelivery
        POCOMPONENTS           = l_pocomponents
        POCOMPONENTSX          = l_pocomponentsx
        POCOND                 = l_pocond
        POCONDHEADER           = l_pocondheader
        POCONDHEADERX          = l_pocondheaderx
        POCONDX                = l_pocondx
        POCONFIRMATION         = l_poconfirmation
        POCONTRACTLIMITS       = l_pocontractlimits
        POEXPIMPITEM           = l_poexpimpitem
        POEXPIMPITEMX          = l_poexpimpitemx
        POHISTORY              = l_pohistory
        POHISTORY_MA           = l_pohistory_ma
        POHISTORY_TOTALS       = l_pohistory_totals
        POITEM                 = l_poitem
        POITEMX                = l_poitemx
        POLIMITS               = l_polimits
        POPARTNER              = l_popartner
        POSCHEDULE             = l_poschedule
        POSCHEDULEX            = l_poschedulex
        POSERVICES             = l_poservices
        POSERVICESTEXT         = l_poservicestext
        POSHIPPING             = l_poshipping
        POSHIPPINGEXP          = l_poshippingexp
        POSHIPPINGX            = l_poshippingx
        POSRVACCESSVALUES      = l_posrvaccessvalues
        POTEXTHEADER           = l_potextheader
        POTEXTITEM             = l_potextitem
        RETURN                 = l_return
        SERIALNUMBER           = l_serialnumber
        SERIALNUMBERX          = l_serialnumberx.

    IF mo_exit IS BOUND.
      mo_exit->after_po_change( CHANGING
        memory_complete = l_memory_complete
        memory_uncomplete = l_memory_uncomplete
        no_authority = l_no_authority
        no_message_req = l_no_message_req
        no_messaging = l_no_messaging
        no_price_from_po = l_no_price_from_po
        park_complete = l_park_complete
        park_uncomplete = l_park_uncomplete
        poaddrvendor = l_poaddrvendor
        poexpimpheader = l_poexpimpheader
        poexpimpheaderx = l_poexpimpheaderx
        poheader = l_poheader
        poheaderx = l_poheaderx
        purchaseorder = l_purchaseorder
        testrun = l_testrun
        versions = l_versions
        expheader = l_expheader
        exppoexpimpheader = l_exppoexpimpheader
        allversions = l_allversions
        extensionin = l_extensionin
        extensionout = l_extensionout
        invplanheader = l_invplanheader
        invplanheaderx = l_invplanheaderx
        invplanitem = l_invplanitem
        invplanitemx = l_invplanitemx
        poaccount = l_poaccount
        poaccountprofitsegment = l_poaccountprofitsegment
        poaccountx = l_poaccountx
        poaddrdelivery = l_poaddrdelivery
        pocomponents = l_pocomponents
        pocomponentsx = l_pocomponentsx
        pocond = l_pocond
        pocondheader = l_pocondheader
        pocondheaderx = l_pocondheaderx
        pocondx = l_pocondx
        poconfirmation = l_poconfirmation
        pocontractlimits = l_pocontractlimits
        poexpimpitem = l_poexpimpitem
        poexpimpitemx = l_poexpimpitemx
        pohistory = l_pohistory
        pohistory_ma = l_pohistory_ma
        pohistory_totals = l_pohistory_totals
        poitem = l_poitem
        poitemx = l_poitemx
        polimits = l_polimits
        popartner = l_popartner
        poschedule = l_poschedule
        poschedulex = l_poschedulex
        poservices = l_poservices
        poservicestext = l_poservicestext
        poshipping = l_poshipping
        poshippingexp = l_poshippingexp
        poshippingx = l_poshippingx
        posrvaccessvalues = l_posrvaccessvalues
        potextheader = l_potextheader
        potextitem = l_potextitem
        return = l_return
        serialnumber = l_serialnumber
        serialnumberx = l_serialnumberx ).
    ENDIF.

    expheader = l_expheader.
    exppoexpimpheader = l_exppoexpimpheader.
    allversions = l_allversions.
    extensionin = l_extensionin.
    extensionout = l_extensionout.
    invplanheader = l_invplanheader.
    invplanheaderx = l_invplanheaderx.
    invplanitem = l_invplanitem.
    invplanitemx = l_invplanitemx.
    poaccount = l_poaccount.
    poaccountprofitsegment = l_poaccountprofitsegment.
    poaccountx = l_poaccountx.
    poaddrdelivery = l_poaddrdelivery.
    pocomponents = l_pocomponents.
    pocomponentsx = l_pocomponentsx.
    pocond = l_pocond.
    pocondheader = l_pocondheader.
    pocondheaderx = l_pocondheaderx.
    pocondx = l_pocondx.
    poconfirmation = l_poconfirmation.
    pocontractlimits = l_pocontractlimits.
    poexpimpitem = l_poexpimpitem.
    poexpimpitemx = l_poexpimpitemx.
    pohistory = l_pohistory.
    pohistory_ma = l_pohistory_ma.
    pohistory_totals = l_pohistory_totals.
    poitem = l_poitem.
    poitemx = l_poitemx.
    polimits = l_polimits.
    popartner = l_popartner.
    poschedule = l_poschedule.
    poschedulex = l_poschedulex.
    poservices = l_poservices.
    poservicestext = l_poservicestext.
    poshipping = l_poshipping.
    poshippingexp = l_poshippingexp.
    poshippingx = l_poshippingx.
    posrvaccessvalues = l_posrvaccessvalues.
    potextheader = l_potextheader.
    potextitem = l_potextitem.
    return = l_return.
    serialnumber = l_serialnumber.
    serialnumberx = l_serialnumberx.
  ENDMETHOD.

  METHOD zif_zpo_header~po_cancel.
    " BAPI_PO_CANCEL: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zpo_error( ).
  ENDMETHOD.

ENDCLASS.
