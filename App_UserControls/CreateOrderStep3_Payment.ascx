<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="CreateOrderStep3_Payment.ascx.cs" Inherits="ZASshop.NET.App_UserControls.CreateOrderStep3_Payment" EnableViewState="false" %>

<%@ Register Assembly="ZAScontrols"        Namespace="ZAScontrols"        TagPrefix="zas" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Panel runat="server">
<script type="text/javascript" src="/App_Firma/js/jquery-ui-1.11.4.min.js"></script>
<link href="/App_Firma/js/jquery-ui-1.11.4.min.css" rel="stylesheet" type="text/css" media="screen" />


<script type="text/javascript">

    $.datepicker.regional['cs'] = { 
        closeText: 'Cerrar', 
        prevText: '<%: ZASutility.MyUtility.GetLangResource("Previous")%>', 
        nextText: '<%: ZASutility.MyUtility.GetLangResource("Next")%>', 
        currentText: 'Hoy', 
        monthNames: ['<%: ZASutility.MyUtility.GetLangResource("January")%>', '<%: ZASutility.MyUtility.GetLangResource("February")%>', '<%: ZASutility.MyUtility.GetLangResource("March")%>', '<%: ZASutility.MyUtility.GetLangResource("April")%>', '<%: ZASutility.MyUtility.GetLangResource("May")%>', '<%: ZASutility.MyUtility.GetLangResource("June")%>', '<%: ZASutility.MyUtility.GetLangResource("July")%>', '<%: ZASutility.MyUtility.GetLangResource("August")%>', '<%: ZASutility.MyUtility.GetLangResource("September")%>', '<%: ZASutility.MyUtility.GetLangResource("October")%>', '<%: ZASutility.MyUtility.GetLangResource("November")%>', '<%: ZASutility.MyUtility.GetLangResource("December")%>'],
        monthNamesShort: ['<%: ZASutility.MyUtility.GetLangResource("JanuaryShort")%>', '<%: ZASutility.MyUtility.GetLangResource("FebruaryShort")%>', '<%: ZASutility.MyUtility.GetLangResource("MarchShort")%>', '<%: ZASutility.MyUtility.GetLangResource("AprilShort")%>', '<%: ZASutility.MyUtility.GetLangResource("MayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("JuneShort")%>', '<%: ZASutility.MyUtility.GetLangResource("JulyShort")%>', '<%: ZASutility.MyUtility.GetLangResource("AugustShort")%>', '<%: ZASutility.MyUtility.GetLangResource("SeptemberShort")%>', '<%: ZASutility.MyUtility.GetLangResource("OctoberShort")%>', '<%: ZASutility.MyUtility.GetLangResource("NovemberShort")%>', '<%: ZASutility.MyUtility.GetLangResource("DecemberShort")%>'],
        dayNames: ['<%: ZASutility.MyUtility.GetLangResource("Sunday")%>', '<%: ZASutility.MyUtility.GetLangResource("Mondey")%>', '<%: ZASutility.MyUtility.GetLangResource("Tuesday")%>', '<%: ZASutility.MyUtility.GetLangResource("Wednesday")%>', '<%: ZASutility.MyUtility.GetLangResource("Thursday")%>', '<%: ZASutility.MyUtility.GetLangResource("Friday")%>', '<%: ZASutility.MyUtility.GetLangResource("Saturday")%>'],
        dayNamesShort: ['<%: ZASutility.MyUtility.GetLangResource("SundayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("MondeyShort")%>', '<%: ZASutility.MyUtility.GetLangResource("TuesdayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("WednesdayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("ThursdayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("FridayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("SaturdayShort")%>'],
        dayNamesMin: ['<%: ZASutility.MyUtility.GetLangResource("SundayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("MondeyShort")%>', '<%: ZASutility.MyUtility.GetLangResource("TuesdayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("WednesdayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("ThursdayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("FridayShort")%>', '<%: ZASutility.MyUtility.GetLangResource("SaturdayShort")%>'],
        weekHeader: 'Sm',
        dateFormat: 'dd.mm.yy', 
        firstDay: 1, 
        isRTL: false, 
        showMonthAfterYear: false, 
        yearSuffix: ''
    }; 
    $.datepicker.setDefaults($.datepicker.regional['cs']);

    function pageLoad() { 
        $( ".form-datepicker" ).datepicker({
            dateFormat: 'dd.mm.yy',
            showOn: "both",
            buttonImage: "/App_Firma/Images/calendar.png",
            buttonImageOnly: true,
            buttonText: '<%: ZASutility.MyUtility.GetLangResource("SelectDate")%>',
            minDate: 0
        });
    }
</script>

<br />
<asp:Panel ID="pErrorMessage" runat="server" CssClass="pageCustomError" Visible="false" />

<div class="cartButtons order-buttons">
    <asp:Button ID="btnBackTop" runat="server"
        Text="<%$ Resources: Resource, StepBack %>" CssClass="button btn btn-default" 
        OnClick="btnBack_Click" />
    <asp:Button ID="btnContinueTop" runat="server" 
        Text="<%$ Resources: Resource, BtnContinue %>" class="button btn btn-basic" ValidationGroup="continue"
        onclick="btnContinue_Click" />
</div>

<div class="row">
    <div class="col-md-6">
        <!-- doprava -->
        <div class="orderWayDel order-box">
            <h2 class="h1"><asp:Literal ID="lAlreadyRegistered" runat="server" Text="<%$ Resources: Resource, WayOfDelivery %>" /></h2>
            <p><asp:Literal ID="lAlreadyRegisteredDescription" runat="server" Text="<%$ Resources: Resource, WayOfDeliveryDesc %>" /></p>
            <div class="RegForm">
                <div class="formRow">
                    <!-- delivery -->
                    <div class="payment order-payment">
                        <asp:RadioButtonList ID="rblWayOfDelivery" runat="server" AutoPostBack="true" OnSelectedIndexChanged="rblWayOfDelivery_SelectedIndexChanged" />
                        <asp:PlaceHolder ID="phWayOfDelivery" runat="server" />
                    </div>
                    <!-- /delivery -->
                </div>

                
            </div>
            
        </div>
        <!-- /doprava -->
    </div>
    <div class="col-md-6">
        <!-- platba -->
        <div class="orderWayPay order-box">
            <h2 class="h1"><asp:Literal ID="Literal1" runat="server" Text="<%$ Resources: Resource, WayOfPayment %>" /></h2>
            <p><asp:Literal ID="Literal2" runat="server" Text="<%$ Resources: Resource, WayOfPaymentDesc %>" /></p>
                                
            <div class="RegForm">
                <div class="formRow">
                    <!-- payment -->
                    <div class="payment order-payment">
                        <asp:RadioButtonList ID="rblWayOfPayment" runat="server" AutoPostBack="true" OnSelectedIndexChanged="rblWayOfPayment_SelectedIndexChanged" />
                        
                        <asp:PlaceHolder ID="phWayOfPayment" runat="server" />
                    </div>
                    <!-- /payment -->
                </div>

                
            </div>
            
        </div>
        <!-- /platba -->
    </div>
</div>



<!-- bonus -->
<asp:Panel ID="PaymentByBonusPanel" runat="server" CssClass="orderWayPay order-box">
    <h2 class="h1"><asp:Literal ID="Literal3" runat="server" Text="<%$ Resources: Resource, WayOfPaymentByBonus %>" /></h2>
    <p><asp:Literal ID="Literal4" runat="server" Text="<%$ Resources: Resource, WayOfPaymentByBonusDesc %>" /></p>
						
    <div class="RegForm">
	    <div class="formRow">
			<!-- payment -->
			<div class="payment">		
                <asp:CheckBox ID="cbxPaymentByBonusBonus" runat="server" />
                <asp:Literal ID="Literal5" runat="server" Text="<%$ Resources: Resource, WayOfPaymentByBonusAgree %>" />:
                <strong><asp:Literal ID="lPaymentByBonusBonus" runat="server" /></strong>
			    
			</div>
			<!-- /payment -->
		</div>

        
    </div>
    
</asp:Panel>
<!-- /bonus -->

<!-- slevovy kod -->
<div class="orderWayDel order-box hide-control">
    <h2 class="h1"><asp:Literal ID="Literal8" runat="server" Text="<%$ Resources: Resource, DiscountCodeLabel %>" /></h2>
    <p>
        <asp:Literal ID="Literal9" runat="server" Text="<%$ Resources: Resource, DiscountCodeDesc1 %>" />
        <br />
        <asp:Literal ID="Literal10" runat="server" Text="<%$ Resources: Resource, DiscountCodeDesc2 %>" />
    </p>
						
    <div class="RegFormDiscount">
        <div class="message_discount"><div><%: ZASutility.MyUtility.GetLangResource("WrongDiscountCodeSeted",String.Empty,"Zadali jste špatný slevový kód.") %></div></div>
        <zas:ZasTextBox ID="DiscountCode" runat="server" DetailMode="Insert" Width="" CssClass="form-control hidden discountCodeContainer" />
        <input type="text" class="discountCode" />
    </div>

    
</div>
<!-- /slevovy kod -->

<!-- ostatni -->
<asp:Panel ID="Panel2" runat="server" CssClass="orderReg stats order-box">
        <h2 class="h1"><asp:Literal ID="Literal6" runat="server" Text="<%$ Resources: Resource, OtherOrderData %>" /></h2>
        <p><asp:Literal ID="Literal7" runat="server" Text="<%$ Resources: Resource, OtherOrderDataDesc %>" /></p>

        <asp:Panel ID="panelKomplet" runat="server" CssClass="RegForm">
            <span class="formLabel help">
                <asp:Label ID="lKomplet" runat="server" Text="<%$ Resources: Resource, CreateOrderKomplet %>"></asp:Label>
				<span class="questionmark">?</span>
            </span>
            <asp:CheckBox ID="cbxKomplet" runat="server" />
            <ajax:BalloonPopupExtender ID="pce_Komplet" runat="server"
                TargetControlID="lKomplet" BalloonPopupControlID="lKompletToolTip"
                Position="Auto" BalloonStyle="Rectangle" BalloonSize="Small" UseShadow="false" ScrollBars="Auto"
                CustomCssUrl="" CustomClassName=""
                DisplayOnMouseOver="false" DisplayOnFocus="false" DisplayOnClick="true" />
            <asp:Label ID="lKompletToolTip" runat="server" Text="<%$ Resources: Resource, CreateOrderKompletToolTip %>"></asp:Label>
        </asp:Panel>

        <asp:Panel ID="panelOrderNumber" runat="server" CssClass="RegForm">
            <span class="formLabel help">
                <asp:Label ID="lOrderNumber" runat="server" Text="<%$ Resources: Resource, CreateOrderYoursOrderNumber %>"></asp:Label>
				<span class="questionmark">?</span>
            </span>
            <zas:ZasTextBox ID="cislo_obj" runat="server" DetailMode="Insert" MaxLength="20" CssClass="form-control" />
            <ajax:BalloonPopupExtender ID="bpe_OrderNumber" runat="server"
                TargetControlID="lOrderNumber" BalloonPopupControlID="lOrderNumberToolTip"
                Position="Auto" BalloonStyle="Rectangle" BalloonSize="Small" UseShadow="false" ScrollBars="Auto"
                CustomCssUrl="" CustomClassName=""
                DisplayOnMouseOver="false" DisplayOnFocus="false" DisplayOnClick="true" />
            <asp:Label ID="lOrderNumberToolTip" runat="server" Text="<%$ Resources: Resource, CreateOrderYoursOrderNumberToolTip %>"></asp:Label>
        </asp:Panel>

        <asp:Panel ID="panelDateOfDelivery" runat="server" CssClass="RegForm">
            <span class="formLabel help">
                <asp:Label ID="lDateOfDelivery" runat="server" Text="<%$ Resources: Resource, CreateOrderDateOfDelivery %>"></asp:Label>
				<span class="questionmark">?</span>
            </span>
            <zas:ZasTextBox ID="dat_dodani" runat="server" DetailMode="Insert" Width="100" MaxLength="10" Type="Date" CssClass="form-control form-datepicker" />
            <asp:Image ID="iDateOfDelivery" runat="server" ImageUrl="~/App_Firma/Images/calendar.png" Visible="false" />
            <ajax:CalendarExtender ID="ceDateOfDelivery" runat="server"
                TargetControlID="dat_dodani"
                CssClass="MyCalendar"
                Format="dd.MM.yyyy" TodaysDateFormat="dd. MMMM yyyy" EndDate="1/1/2999"
                PopupButtonID="iDateOfDElivery"
                PopupPosition="BottomLeft"
                Enabled="false" />
            <ajax:FilteredTextBoxExtender ID="ftbeDateOfDelivery" runat="server" TargetControlID="dat_dodani" FilterType="Custom, Numbers" ValidChars="." />
            <ajax:BalloonPopupExtender ID="bpe_DateOfDelivery" runat="server"
                TargetControlID="lDateOfDelivery" BalloonPopupControlID="lDateOfDeliveryToolTip"
                Position="Auto" BalloonStyle="Rectangle" BalloonSize="Small" UseShadow="false" ScrollBars="Auto"
                CustomCssUrl="" CustomClassName=""
                DisplayOnMouseOver="false" DisplayOnFocus="false" DisplayOnClick="true" />
            <asp:RequiredFieldValidator ID="rfvDateOfDelivery" runat="server" Enabled="false"
                ErrorMessage="<%$ Resources: Resource, RequiredItem %>" ValidationGroup="continue"
                ControlToValidate="dat_dodani" />

            <asp:Label ID="lDateOfDeliveryToolTip" runat="server" Text="<%$ Resources: Resource, CreateOrderDateOfDeliveryToolTip %>"></asp:Label>
            <asp:Label ID="extCondDateOfDelivery" runat="server" Visible="false" />
        </asp:Panel>

        <asp:Panel ID="panelDescription" runat="server" CssClass="RegForm">
            <span class="formLabel">
                <asp:Label ID="lDescription" runat="server" Text="<%$ Resources: Resource, 	CreateOrderYoursDescription %>"></asp:Label>
            </span>
            <zas:ZasTextBox ID="poznamka" runat="server" DetailMode="Insert" MaxLength="255" Type="Text" TextMode="MultiLine" Rows="3" Columns="40" CssClass="form-control" />
        </asp:Panel>
</asp:Panel>
<!-- /ostatni -->

<div class="cartButtons order-buttons">
    <asp:HyperLink ID="hpBack" runat="server" NavigateUrl="<%$ Resources: Resource, PageDefaultForUrl %>" Text="<%$ Resources: Resource, BasketAfterActionBack %>"  CssClass="btn btn-default" />
    <asp:Button ID="btnBackBottom" runat="server"
        Text="<%$ Resources: Resource, StepBack %>" CssClass="button btn btn-default" 
        OnClick="btnBack_Click" />
    <asp:Button ID="btnContinueBottom" runat="server"
        Text="<%$ Resources: Resource, BtnContinue %>" CssClass="button btn btn-basic" ValidationGroup="continue"
        OnClick="btnContinue_Click" />
</div>
</asp:Panel>