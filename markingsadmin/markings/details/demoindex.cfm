<cfsilent>
	<!--- put on all admin pages 
    https://azmind.com/bootstrap-fieldset-legend/
    --->
	<cf_security version="1" adminOnly="0">
        
    <cfparam name="url.action" default="">
    <cfparam name="url.ActionText" default="">
    <cfparam name="form.ynDeleted" default="0">

    <cfset local.extraInfoOn = 1><!--- for internal fields --->
        
    <cfif form.ynDeleted EQ 1>
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "deleteData" 
                  RawStateDataID    =    "#form.nRawStateDataID#">
        </cfinvoke>
        
        <cflocation addtoken="No" url="/markingsadmin/markings/list/?actionText=deleted">
    </cfif>
        
    <cfif url.action IS "duplicate">
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "duplicateData" 
                  RawStateDataID    =    "#url.RawStateDataID#" 
                  returnvariable    =    "newRecord">
        </cfinvoke>
        
        <cflocation addtoken="No" url="/markingsadmin/markings/details/?RawStateDataID=#newRecord#&duped=1">
    </cfif>
        
    <!--- Form submitted --->
    <cfif ParameterExists(form.FormAction)>

        <cfif isDefined('form.txtTown') AND form.txtTown IS NOT "">
            <cfinvoke component   =    "_components.towns" 
                      method      =    "addIfNeeded" 
                      Town        =    "#form.txtTown#"
                      StateID    =     "#form.nStateID#">
            </cfinvoke>
        </cfif>

        <cfif form.FormAction IS "Submit for Review">
            <cfinvoke component             =    "_components.stateMarkings" 
                      method                =    "updateData" 
                      argumentcollection    =    "#form#">
            </cfinvoke>
            
            <cflocation addtoken="No" url="/markingsadmin/markings/list/?stateID=#session.admin.currentStateID#" >

        <cfelseif form.FormAction IS "Save and Next">
            <cfinvoke component             =    "_components.stateMarkings" 
                      method                =    "updateData" 
                      argumentcollection    =    "#form#">
            </cfinvoke> 
            
            <cflocation addtoken="No" url="?RawStateDataID=#form.NextID#">
        <cfelseif form.FormAction IS "approveRecord">
   
            <cfinvoke component             =    "_components.demostateMarkings" 
                      method                =    "updateRecordStatus" 
                      argumentcollection    =    "#form#">
            </cfinvoke>  
            
            <!--- <cflocation addtoken="No" url="?RawStateDataID=#form.NextID#"> --->
        <cfelseif form.FormAction IS "rejectRecord">
            <cfinvoke component             =    "_components.stateMarkings" 
                      method                =    "updateRecordStatus" 
                      argumentcollection    =    "#form#">
            </cfinvoke> 
            
            <!--- <cflocation addtoken="No" url="?RawStateDataID=#form.NextID#"> --->
        <cfelseif form.FormAction IS "deleteRecord">
            
             <cfinvoke component             =    "_components.stateMarkings" 
                      method                =    "deleteRecord" 
                      argumentcollection    =    "#form#">
            </cfinvoke> 
            
           <cflocation addtoken="No" url="?RawStateDataID=#form.NextID#">
        <cfelseif form.FormAction IS "Add">
            <cfinvoke component             =    "_components.stateMarkings" 
                      method                =    "addData" 
                      argumentcollection    =    "#form#">
            </cfinvoke>
            
            <cfquery name="qNewID" datasource="#request.worldcoversDSN#">
            SELECT 	MAX(nRawStateDataID) AS NEW_ID
            FROM	tblRawStateData
            </cfquery>

            <cflocation addtoken="No" url="?RawStateDataID=#qNewID.NEW_ID#&ActionText=added">
        </cfif>
    </cfif>
        
    <!--- Get State Info for PDF link --->
    <cfinvoke component         =    "_components.states" 
              method            =    "getList" 
              StateID           =    "#session.admin.currentStateID#" 
              returnvariable    =    "stateInfo">
    </cfinvoke>
            
    <cfinvoke component         =    "_components.states" 
              method            =    "getList" 
              returnvariable    =    "states">
    </cfinvoke>

    <!--- Begin: Values for Form Fields --->
    <cfinvoke component         =    "_components.townmarkColors" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkColors">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.townmarkDateFormats" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkDateFormats">
    </cfinvoke>

    <cfinvoke component         =    "_components.townmarkFraming" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkFraming">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.townmarkLettering" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkLettering">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.townmarkRateLocations" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkRateLocations">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.townmarkRateText" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkRateText">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.townmarkRateValues" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkRateValues">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.townmarkShapes" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkShapes">
    </cfinvoke>

    <!--- <cfinvoke component         =    "_components.stateMarkings.cfc" 
              method            =    "getList" 
             
              returnvariable    =    "qry.TownmarkColors">
    </cfinvoke> --->
                

    <cfif ParameterExists(url.RawStateDataID)>
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  ActiveOnly        =    "0" 
                  RawStateDataID    =    "#url.RawStateDataID#" 
                  returnvariable    =    "qry">
        </cfinvoke>

        <!--- <cfif isDefined('cgi.REMOTE_ADDR') and cgi.REMOTE_ADDR eq '202.141.226.196' >
            <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getListfornewuser" 
                  ActiveOnly        =    "0" 
                  RawStateDataID    =    "#url.RawStateDataID#" 
                  returnvariable    =    "qry2">
        </cfinvoke>
<cfdump var="#qry2#" abort="true">
        </cfif> --->
        
        <cfif qry.RecordCount NEQ 1>
            <cflocation url="/markingsadmin/markings/list/?actionText=norecord" addtoken="No">
        </cfif>
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getPrevNext" 
                  StateID           =    "#qry.nStateID#" 
                  CurrentID         =    "#url.RawStateDataID#" 
                  returnvariable    =    "prevNextInfo">
        </cfinvoke> 
      
        
        <cfinvoke component         =    "_components.demostateMarkings" 
                  method            =    "getSubmitterAndApprover" 
                  recordId         =    "#url.RawStateDataID#" 
                  returnvariable    =    "stakeholders">
        </cfinvoke> 
       
        <cfscript>
        FormAction = "Submit for Review"; 
        PagePurpose = "Edit Data"; 
        ID = qry.nRawStateDataID;
        StateID = qry.nStateID;
        ParentID = qry.nRawStateDataID_parent;
        RawStateData = qry.txtRawStateData;
        WorkingData = qry.txtWorkingData;
        Postmark = qry.txtPostmark;
        TownPostmark = qry.txtTownPostmark;
        Territory = qry.txtTerritory;
        Town = qry.txtTown;
        DateSeen = qry.txtDatesSeen;
        Rates = qry.txtRates;
        RatesText = qry.txtRatesText;
        Sizes = qry.txtSizes;
        TownmarkShape = qry.txtTownmarkShape;
        TownmarkLettering = qry.txtTownmarkLettering;
        TownmarkDateFormat = qry.txtTownmarkDateFormat;
        TownmarkFraming = qry.txtTownmarkFraming;
        TownmarkRateLocation =qry.txtTownmarkRateLocation;
        TownmarkRateText = qry.txtTownmarkRateText;
        TownmarkRateValue = qry.txtTownmarkRateValue;
        Colors = qry.txtColors;
        TownmarkColor = qry.txtTownmarkColor;
        CoverHeight = qry.nHeight;
        CoverWidth = qry.nWidth;
        Other = qry.txtOther;
        Value = qry.txtValue;
        Backstamp = qry.ynBackstamp;
        Manuscript = qry.ynManuscript;
        EarliestKnownDate = qry.ynEarliestKnownDate;
        LatestKnownDate = qry.ynLatestKnownDate;
        EarliestUseDay = qry.nEarliestUseDay; 
        EarliestUseMonth = qry.txtEarliestUseMonth; 
        EarliestUseYear = qry.nEarliestUseYear; 
        LatestUseDay = qry.nLatestUseDay; 
        LatestUseMonth = qry.txtLatestUseMonth; 
        LatestUseYear = qry.nLatestUseYear; 
        Processed = qry.ynProcessed;
        Deleted = qry.ynDeleted;
        PDFPage = qry.txtPDFPage;
        PublishedID = qry.txtPublishedID;
        ForReview = qry.ynForReview;
        Image1 = qry.txtDefaultImage;
        ManuscriptTownmarks = qry.ynManuscriptTownmarks;
        EarliestYear = qry.nEarliestUseYear; 
        LatestYear = qry.nLatestUseYear; 
        NextID = prevNextInfo.NextID;
        NextRawData = prevNextInfo.NextRawData;
        PrevID = prevNextInfo.PrevID; 
        PrevRawData = prevNextInfo.PrevRawData;
        ReasonForReview = qry.txtReasonForReview;
        MarkedBy = qry.txtMarkedBy;
        DateMarkedForReview = qry.dtMarkedForReview;

        dtEntered = qry.dtEntered; 
        memNotes = qry.memNotes; 
        nImageCount = qry.nImageCount; 
        txtLatestUseYear = qry.txtLatestUseYear; 
        txtEarliestUseYear = qry.txtEarliestUseYear; 
        // DTUPDATED = qry.DTUPDATED; 
        nGroupOrder = qry.nGroupOrder; 
        approve_status = qry.approve_status; 
        // request_status = qry.request_status;
        EmailCheck = qry.ynEmailCheck;
        txtUserEmail = qry.txtUserEmail;
        </cfscript>
            
        <cfinvoke component         =    "_components.users" 
                  method            =    "hasStateAccess" 
                  StateID           =    "#qry.nStateID#" 
                  UserID            =    "#session.admin.ID#"
                  returnvariable    =    "hasAccess">
        </cfinvoke>

        <cfif hasAccess.RecordCount EQ 0>
            <cflocation addtoken="No" url="/markingsadmin/dashboard/">
        </cfif>
    <cfelse> 
        <cfscript>
        FormAction = "Add"; 
        PagePurpose = "Add Data"; 
        ID = 0;
        StateID = session.admin.CurrentStateID;
        ParentID = 0;
        RawStateData = "";
        WorkingData = "";
        Postmark = "";
        TownPostmark = "";
        Territory = "";
        Town = "";
        DateSeen = "";
        Rates = "";
        RateText = "";
        Sizes = "";
        TownmarkShape = ""; 
        TownmarkLettering = ""; 
        TownmarkDateFormat = "";
        TownmarkFraming = "";
        TownmarkRateLocation = "";
        TownmarkRateText = "";
        TownmarkRateValue = "";
        Colors = "";
        TownmarkColor = "";
        CoverHeight = "";
        CoverWidth = "";
        Other = "";
        Value = "";
        Backstamp = 0;
        Manuscript = 0;
        EarliestKnownDate = 0;
        LatestKnownDate = 0;
        EarliestUseDay = "";
        EarliestUseMonth = "";
        EarliestUseYear = "";
        LatestUseDay = "";
        LatestUseMonth = "";
        LatestUseYear = "";
        Processed = 0;
        Deleted = 0;
        PDFPage = "";
        PublishedID = "";
        Image1 = "";
        ForReview = 0;
        ManuscriptTownmarks = 0;
        EarliestYear = 1700; 
        LatestYear = 1870; 
        NextID = 0;
        NextRawData = "";
        PrevID = 0; 
        PrevRawData = "";
        ReasonForReview = "";
        MarkedBy = "";
        DateMarkedForReview = ""; 

        dtEntered = ""; 
        memNotes = ""; 
        nImageCount = ""; 
        txtLatestUseYear = ""; 
        txtEarliestUseYear = ""; 
        // DTUPDATED = ""; 
        nGroupOrder = ""; 
        approve_status = "";
        // request_status = "";
        EmailCheck  = 1;
        </cfscript>
    </cfif>
            
    <cfinvoke component         =    "_components.towns" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              StateID           =    "#stateInfo.nStateID#"
              returnvariable    =    "towns">
    </cfinvoke>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Marking Details</title>

    <cf_adminMetaData loadJQuery="1">
    <script language="JavaScript">
        function dupItem(item_id) {
            if (confirm("Are you sure you want to DUPLICATE this Postmark?")) {
                location.replace('?action=duplicate&RawStateDataID='+ item_id);
            };
        };
        function delItem(item_id) {
            if (confirm("Are you sure you want to DELETE this Postmark?")) {
                location.replace('?action=delete&RawStateDataID='+ item_id);
            };
        };
    </script>
        
    <script>
    window.onload = function() {
      var input = document.getElementById("txtWorkingData").focus();
    }
    </script>
        
    <style>
    .row {margin-bottom:8px;}
    .fieldName {font-weight: bold;}

    fieldset.scheduler-border {
        border: 1px groove #ddd !important;
        background-color:whitesmoke;
        padding: 0 1.4em 1.4em 1.4em !important;
        margin: 0 0 1.5em 0 !important;
        -webkit-box-shadow:  0px 0px 0px 0px #000;
                box-shadow:  0px 0px 0px 0px #000;
    }

    legend.scheduler-border {
        font-size: 1.2em !important;
        font-weight: bold !important;
        text-align: left !important;
    }
    legend.scheduler-border {
        width:inherit; /* Or auto */
        padding:0 10px; /* To give a bit of padding on the left and right */
        border-bottom:none;
        
    }
    </style>
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">
                    Data Details demo page
                    <cfif ParameterExists(form.FormAction)><span style="color:red;">saved</span></cfif>
                    <cfif url.ActionText IS "duped"><span style="color:red;">New Record</span></cfif>
                    <cfif url.ActionText IS "added"><span style="color:red;">New Record</span></cfif>
                </label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/list/">Markings</a></li>
                    <cfif session.admin.ID EQ 1 AND 1 EQ 0>
                        <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=<cfoutput>#StateID#</cfoutput>&lastAction=Viewed Details">Parse Steps</a></li>
                        <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/move-rates/?stateID=<cfoutput>#StateID#</cfoutput>">Move Rates</a></li>
                    </cfif>
					<li class="breadcrumb-item active" aria-current="page">Data Details</li> 
				</ol>
			</nav>
		</div>
    </div>
    <!--- <cfset columnInfo = getMetaData(qry)>

    <cfdump var="#columnInfo#" abort="true"> --->
        
   <cfquery name="getChangedData" datasource="#request.worldcoversDSN#" >
            SELECT * FROM tblRawStateData WHERE nRawStateDataID = #ID# and ynDeleted = 0
   </cfquery>
        <!--- <cfdump var="#getChangedData#" abort="true"> --->
    <!--- Content --->
    <cfform method="post" action="/markingsadmin/markings/details/demoindex.cfm?RawStateDataID=#ID#" enctype="multipart/form-data" id="myForm">
	<div class="row mt-4">
		<div class="col-lg-8">
            <cfif request.isTestIP AND local.extraInfoOn EQ 1>
                <div class="row mb-2">
                    <div class="col-lg-4 fieldName" title="txtWorkingData">
                        Working Data <cfoutput>#ID#</cfoutput>: (internal use) 
                        <cfif session.admin.ID EQ 1>
                            <a id="enableWorkingData" href="javascript:void(0);" onclick="enableWorkingData();"><i class="fa fa-pencil-square-o" aria-hidden="true"></i></a>
                        </cfif>
                    </div>
                    <div class="col-lg-8 fieldValue">
                        <cfinput id="txtWorkingData" type="Text" name="txtWorkingData" disabled value="#WorkingData#" maxlength="250" class="form-control">
                        <cfoutput>TEMP: #qry.txtRawStateDataTemp#</cfoutput>
                    </div>
                </div>
                <div class="row mb-2">
                    <hr>
                </div>
            </cfif>
                
            <fieldset class="scheduler-border">
                <legend class="scheduler-border">Location Information</legend>
                <div class="control-group">
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtPostmark" style="color: red;">
                            Postmark: (internal use) 
                            <cfif session.admin.isAdmin EQ 1>
                                <a id="enablePostmark" href="javascript:void(0);" onclick="enablePostmark();"><i class="fa fa-pencil-square-o" aria-hidden="true"></i></a>
                            </cfif>
                        </div>
                        <div class="col-lg-8 fieldValue">
                            <cfinput id="txtPostmark" disabled type="Text" name="txtPostmark" value="#Postmark#" maxlength="50" class="form-control">
                        </div>
                        <!--- <cfif cgi.REMOTE_ADDR eq '202.141.226.196'>
                        <cfdump var="#Postmark#" abort="true">
                        </cfif> --->
                    </div> 
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="nStateID">State:</div>
                        <div class="col-lg-8 fieldValue">
                            <select name="nStateID" class="form-control"  >
                                <cfoutput query="states">
                                    <option value="#nStateID#"   <cfif StateID EQ nStateID>selected</cfif>  >#txtState#</option>
                                </cfoutput>
                            </select>
                        </div>
                    </div>
                    
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTownPostmark">Town Postmark:</div>
                        <div class="col-lg-8 fieldValue">
                          <cfoutput>
                                <input id="txtTownPostmark" type="Text" name="txtTownPostmark" value="#TownPostmark#" maxlength="150" class="form-control"  <cfif getChangedData.txtTownPostmark NEQ TownPostmark> style="color:red;" </cfif> >
                          </cfoutput>
                        </div>
                    </div>
                    
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTown">Town:</div>
                        <div class="col-lg-8 fieldValue">
                            <cfoutput>
                            <input id="txtTown" type="Text" name="txtTown" value="#Town#" list="ItemList" maxlength="50" class="form-control" autocomplete="off" <cfif getChangedData.txtTown NEQ Town> style="color:red;" </cfif> >
                            </cfoutput>
                            <datalist id="ItemList">
                                <cfoutput query="towns">
                                    <option value="#towns.txtTown#">
                                </cfoutput>
                            </datalist>
                        </div>
                    </div>
                    
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTerritory">Territory:</div>
                        <div class="col-lg-8 fieldValue">
                          <cfoutput>
                            <input id="txtTerritory" type="Text" name="txtTerritory" value="#Territory#" maxlength="50" class="form-control" <cfif getChangedData.txtTerritory NEQ Territory> style="color:red;" </cfif> >
                          </cfoutput>
                        </div>
                    </div>
                </div>
            </fieldset>

            <fieldset class="scheduler-border">
                <legend class="scheduler-border">Date Information</legend>
                <div class="control-group">
                    <cfif request.isTestIP AND local.extraInfoOn EQ 1>
                        
                        <!--- <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="txtDatesSeen" style="color: red;">
                                Date Seen: (internal use) 
                                <a id="enableDatesSeen" href="javascript:void(0);" onclick="enableDatesSeen();"><i class="fa fa-pencil-square-o" aria-hidden="true"></i></a>
                            </div>
                            <div class="col-lg-8 fieldValue">
                                <cfinput id="txtDatesSeen" disabled type="Text" name="txtDatesSeen" value="#DateSeen#" maxlength="50" class="form-control">
                            </div>
                        </div>  --->
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="ynEarliestKnownDate" style="color: red;">(E):</div>
                            <div class="col-lg-4 fieldValue"><cfoutput>#YesNoFormat(EarliestKnownDate)#</cfoutput></div>
                        </div>
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="ynLatestKnownDate" style="color: red;">(L):</div>
                            <div class="col-lg-4 fieldValue"><cfoutput>#YesNoFormat(LatestKnownDate)#</cfoutput></div>
                        </div>
                    
                    </cfif>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="nEarliestUseDay - txtEarliestUseMonth - nEarliestUseYear">Earliest Use:</div>
                        <div class="col-lg-8 fieldValue">
                            <div class="row mb-2">
                                <div class="col-lg-4">
                                    <cfoutput>
                                        <select id="txtEarliestUseMonth" name="txtEarliestUseMonth" class="form-control">
                                            <option value="">Select Month</option>
                                            <cfloop index="month" from="1" to="12">
                                                <option value="#month#" <cfif month EQ EarliestUseMonth>selected</cfif>>#MonthAsString(month)#</option>
                                            </cfloop>
                                        </select>
                                    </cfoutput>
                                </div>
                                <div class="col-lg-4">
                                    <cfoutput>
                                    <input id="nEarliestUseDay" type="Text" name="nEarliestUseDay" value="#EarliestUseDay#" maxlength="50" class="form-control" validate="integer" message="Earliest Use DAY must be an integer" placeholder="Day"  <cfif getChangedData.nEarliestUseDay NEQ EarliestUseDay> style="color:red;" </cfif> >
                                    </cfoutput>
                                </div>
                                <div class="col-lg-4">
                                    <cfoutput>
                                    <input id="nEarliestUseYear" type="Text" name="nEarliestUseYear" value="#EarliestYear#" validate="integer"  message="Please enter Earliest Use Year" maxlength="4" class="form-control" placeholder="Year" <cfif isDefined('url.ID') and getChangedData.nEarliestUseYear NEQ EarliestYear> style="color:red;" </cfif> >
                                    </cfoutput>
                                </div>
                            </div>
                         </div>
                    </div>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="nLatestUseDay - txtLatestUseMonth - nLatestUseYear">Latest Use:</div>
                        <div class="col-lg-8 fieldValue">
                            <div class="row mb-2">
                                <div class="col-lg-4">
                                    <cfoutput>
                                        <select id="txtLatestUseMonth" name="txtLatestUseMonth" class="form-control">
                                            <option value="">Select Month</option>
                                            <cfloop index="month" from="1" to="12">
                                                <option value="#month#" <cfif month EQ LatestUseMonth>selected</cfif>>#MonthAsString(month)#</option>
                                            </cfloop>
                                        </select>
                                    </cfoutput>
                                </div>
                                <div class="col-lg-4">
                                    <cfoutput>
                                        <input id="nLatestUseDay" type="Text" name="nLatestUseDay" value="#LatestUseDay#" maxlength="50" class="form-control" validate="integer" message="Latest Use DAY must be an integer" placeholder="Day" 
                                        <cfif getChangedData.nLatestUseDay NEQ LatestUseDay>style="color:red;"</cfif>>
                                    </cfoutput>
                                </div>
                                <div class="col-lg-4">
                                    <cfoutput>
                                    <input id="nLatestUseYear" type="Text" name="nLatestUseYear" value="#LatestYear#" validate="integer"  message="Please enter Latest Use Year" maxlength="4" class="form-control" placeholder="Year" <cfif isDefined('url.ID') and  getChangedData.nLatestUseYear NEQ LatestYear>style="color:red;"</cfif> >
                                    </cfoutput>
                                </div>
                            </div>
                         </div>
                    </div>
                    
                    
                    <div class="row mb-2" >
                        <div class="col-lg-4 fieldName" title="txtDatesSeen" >
                            Years Seen (if range):
                                <!--- Date Seen: (internal use) 
                                <a id="enableDatesSeen" href="javascript:void(0);" onclick="enableDatesSeen();"><i class="fa fa-pencil-square-o" aria-hidden="true"></i></a> --->
                            </div>
                            <div class="col-lg-8 fieldValue">
                                <cfoutput>
                                <input id="txtDatesSeen"  type="Text" name="txtDatesSeen" value="#DateSeen#" maxlength="50" class="form-control" <cfif getChangedData.txtDatesSeen NEQ DateSeen>style="color:red;"</cfif> >
                                </cfoutput>
                            </div>
                    </div>
                   

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTownmarkDateFormat">Date Format:</div>
                        <div class="col-lg-8 fieldValue">
                            <select name="txtTownmarkDateFormat" class="form-control" >
                                <option value="" <cfif TownmarkDateFormat IS "" OR TownmarkDateFormat IS "n/a"> selected</cfif>>n/a</option>
                                <cfoutput query="qryTownmarkDateFormats">
                                    <option value="#txtTownmarkDateFormat#" <cfif TownmarkDateFormat IS txtTownmarkDateFormat> selected</cfif>  >#txtTownmarkDateFormat#</option>
                                </cfoutput>
                            </select> 
                        </div>
                    </div>
                </div>
            </fieldset>
            
            <fieldset class="scheduler-border">
                <legend class="scheduler-border">Shape Information</legend>
                <div class="control-group">
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtSizes" style="color: red;">
                            Shape/Size: (internal use)
                            <cfif session.admin.isAdmin EQ 1>
                                <a id="enableSizes" href="javascript:void(0);" onclick="enableSizes();"><i class="fa fa-pencil-square-o" aria-hidden="true"></i></a>
                            </cfif>
                        </div>
                        <div class="col-lg-8 fieldValue">
                            <cfinput id="txtSizes" disabled type="Text" name="txtSizes" value="#Sizes#" maxlength="150" class="form-control">
                        </div>
                    </div> 
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTownmarkShape">Townmark Shape:</div>
                        <div class="col-lg-8 fieldValue" id="displayedValueContainer" >
                            <select name="txtTownmarkShape" class="form-control check-form-control" onchange="checkAndColorize()" id="txtTownmarkShape" >
                                <option value="" <cfif TownmarkShape IS "" OR TownmarkShape IS "n/a"> selected</cfif>>n/a</option>
                                <cfoutput query="qryTownmarkShapes">
                                    <option value="#txtTownmarkShape#" <cfif TownmarkShape IS txtTownmarkShape> selected</cfif>>#txtTownmarkShape#</option>
                                </cfoutput>
                            </select> 
                        </div>
                        
                    </div> 

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="nWidth - nHeight">Dimensions:</div>
                        <div class="col-lg-8 fieldValue">
                            <div class="row mb-2"> 
                                <div class="col-lg-6">
                                    <cfoutput>
                                    <input id="nWidth" type="Text" name="nWidth" value="#CoverWidth#" maxlength="50" class="form-control" validate="float" message="Width must be a number" placeholder="Width" <cfif getChangedData.nWidth NEQ CoverWidth>style="color:red;"</cfif> >
                                    </cfoutput>
                                </div>
                                <div class="col-lg-6">
                                    <cfoutput>
                                   <input id="nHeight" type="Text" name="nHeight" value="#CoverHeight#" maxlength="50" class="form-control" validate="float" message="Height must be a number" placeholder="Height" <cfif getChangedData.nHeight NEQ CoverHeight>style="color:red;"</cfif> >
                                    </cfoutput>
                                </div>
                            </div>
                         </div>
                    </div>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTownmarkLettering">Lettering:</div> 
                        <div class="col-lg-8 fieldValue">
                            <select name="txtTownmarkLettering" class="form-control">
                                <cfoutput query="qryTownmarkLettering">
                                    <option value="#txtTownmarkLettering#" <cfif TownmarkLettering IS txtTownmarkLettering> selected</cfif>>#txtTownmarkLettering#</option>
                                </cfoutput>
                            </select> 
                        </div>
                    </div>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTownmarkFraming">Framing:</div>
                        <div class="col-lg-8 fieldValue">
                            <select name="txtTownmarkFraming" class="form-control"> 
                                <option value="" <cfif TownmarkFraming IS "" OR TownmarkFraming IS "n/a"> selected</cfif>>n/a</option>
                                <cfoutput query="qryTownmarkFraming">
                                    <option value="#txtTownmarkFraming#" <cfif TownmarkFraming IS txtTownmarkFraming> selected</cfif>>#txtTownmarkFraming#</option>
                                </cfoutput>
                            </select> 
                        </div>
                    </div>
                </div>
            </fieldset>
    
          <fieldset class="scheduler-border">
            <legend class="scheduler-border">Rate Information</legend>
                <div class="control-group">
                    <cfif request.isTestIP AND local.extraInfoOn EQ 1>
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="txtRatesText" style="color: red;">
                                Rates Text: (internal use)
                                <cfif session.admin.isAdmin EQ 1>
                                    <a id="enableRatesText" href="javascript:void(0);" onclick="enableRatesText();"><i class="fa fa-pencil-square-o" aria-hidden="true"></i></a>
                                </cfif>
                            </div>
                            <div class="col-lg-8 fieldValue">
                                <cfinput id="txtRatesText" disabled type="Text" name="txtRatesText" value="#RatesText#" maxlength="250" class="form-control">
                            </div>
                        </div>
                    </cfif>
                    
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtRates">Rate Text:</div>
                        <div class="col-lg-8 fieldValue">
                            <cfoutput>
                            <input id="txtRates" type="Text" name="txtRates" value="#Rates#" maxlength="250" class="form-control" <cfif getChangedData.txtRates NEQ Rates>style="color:red;"</cfif> >
                            </cfoutput>
                        </div>
                    </div>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTownmarkRateLocation">Rate Location:</div>
                        <div class="col-lg-8 fieldValue">
                            <select name="txtTownmarkRateLocation" class="form-control"> 
                                <option value="" <cfif TownmarkRateLocation IS "" OR TownmarkRateLocation IS "n/a"> selected</cfif>>n/a</option>
                                <cfoutput query="qryTownmarkRateLocations">
                                    <option value="#txtTownmarkRateLocation#" <cfif TownmarkRateLocation IS txtTownmarkRateLocation> selected</cfif>>#txtTownmarkRateLocation#</option>
                                </cfoutput>
                            </select> 
                        </div>
                    </div>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTownmarkRateText">Free/Paid:</div>
                        <div class="col-lg-8 fieldValue">
                            <select name="txtTownmarkRateText" class="form-control"> 
                                <option value="" <cfif TownmarkRateText IS "" OR TownmarkRateText IS "n/a"> selected</cfif>>n/a</option>
                                <cfoutput query="qryTownmarkRateText">
                                    <option value="#txtTownmarkRateText#" <cfif TownmarkRateText IS txtTownmarkRateText> selected</cfif>>#txtTownmarkRateText#</option>
                                </cfoutput>
                            </select> 
                        </div>
                    </div>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTownmarkRateValue">Rate Value:</div>
                        <div class="col-lg-8 fieldValue">
                            <select name="txtTownmarkRateValue" class="form-control"> 
                                <option value="" <cfif TownmarkRateValue IS ""> selected</cfif>></option>
                                <cfoutput query="qryTownmarkRateValues">
                                    <option value="#txtTownmarkRateValue#" <cfif TownmarkRateValue IS txtTownmarkRateValue> selected</cfif>>#txtTownmarkRateValue#</option>
                                </cfoutput>
                            </select> 
                        </div>
                    </div>
                </div>
            </fieldset> 

            <fieldset class="scheduler-border">
                <legend class="scheduler-border">Misc Information</legend>
                <div class="control-group">
                    <cfif request.isTestIP AND local.extraInfoOn EQ 1>
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="txtColors" style="color: red;">
                                Colors: (internal use)
                                <cfif session.admin.isAdmin EQ 1>
                                    <a id="enableColors" href="javascript:void(0);" onclick="enableColors();"><i class="fa fa-pencil-square-o" aria-hidden="true"></i></a>
                                </cfif>
                            </div>
                            <div class="col-lg-8 fieldValue">
                                <cfinput id="txtColors" disabled type="Text" name="txtColors" value="#Colors#" maxlength="250" class="form-control">
                            </div>
                        </div>
                    </cfif>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtTownmarkColor">
                            Color(s):<br>
                            <span style="font-size:.8em; font-weight: normal; color:grey;"><em>use ctrl-select for multiple colors</em></span>
                        </div>
                        <div class="col-lg-8 fieldValue">
                            <select name="txtTownmarkColor" class="form-control" multiple size="6"> 
                                <option value="" <cfif TownmarkColor IS "" OR TownmarkColor IS "n/a"> selected</cfif>>n/a</option>
                                <cfoutput query="qryTownmarkColors">
                                    <cfset selectThis = 0>
                                    <cfloop list="#TownmarkColor#" index="adder">
                                        <cfif adder IS txtTownmarkColor>
                                            <cfset selectThis = 1>
                                            <cfbreak>
                                        </cfif>
                                    </cfloop>
                                    <option value="#txtTownmarkColor#" <cfif selectThis EQ 1> selected</cfif>>#txtTownmarkColor#</option>
                                </cfoutput>
                            </select>
                        </div>
                    </div>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="ynManuscript">Contains Manuscript:</div> 
                        <div class="col-lg-8 fieldValue">
                            <select name="ynManuscript" class="form-control">
                                <option value="0" <cfif Manuscript EQ 0>  selected</cfif>>No</option>
                                <option value="1" <cfif Manuscript EQ 1>selected</cfif>>Yes</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="ynBackstamp">Backstamp:</div> 
                        <div class="col-lg-8 fieldValue">
                            <select name="ynBackstamp" class="form-control" id="ynBackstamp">
                                <option value="0" <cfif Backstamp EQ 0>selected</cfif>>No</option>
                                <option value="1" <cfif Backstamp EQ 1>selected</cfif>>Yes</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtOther">Notes:</div>
                        <div class="col-lg-8 fieldValue">
                            <cfoutput>
                            <input id="txtOther" type="Text" name="txtOther" value="#Other#" class="form-control" <cfif getChangedData.txtOther NEQ Other > style="color:red;" </cfif> >
                            </cfoutput>
                        </div>
                    </div>
                    
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="ynManuscriptTownmarks">Manuscript:</div> 
                        <div class="col-lg-8 fieldValue">
                            <select name="ynManuscriptTownmarks" class="form-control">
                                <option value="0" <cfif ManuscriptTownmarks EQ 0>selected</cfif>>No</option>
                                <option value="1" <cfif ManuscriptTownmarks EQ 1>selected</cfif>>Yes</option>
                            </select>
                        </div>
                    </div>

                    <cfif session.admin.isAdmin EQ 1> 
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName">Deleted:</div> 
                            <div class="col-lg-8 fieldValue">
                                <select name="ynDeleted" class="form-control">
                                    <option value="0" <cfif Deleted EQ 0>selected</cfif>>No</option>
                                    <option value="1" <cfif Deleted EQ 1>selected</cfif>>Yes</option>
                                </select>
                            </div>
                        </div>
                    </cfif>
                </div>
            </fieldset>

            <fieldset class="scheduler-border">
                <legend class="scheduler-border">For Review</legend>
                <div class="control-group">
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="ynForReview">Mark for Review:</div> 
                        <div class="col-lg-8 fieldValue">
                            <select name="ynForReview" id="ynForReview" class="form-control">
                                <option value="0" <cfif ForReview EQ 0>selected</cfif>>No</option>
                                <option value="1" <cfif ForReview EQ 1>selected</cfif>>Yes</option>
                            </select>
                        </div>
                    </div>

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtOther">Reason for Review:</div>
                        <div class="col-lg-8 fieldValue">
                            
                            <input type="Text" name="txtReasonForReview" id="txtReasonForReview" value="<cfoutput>#ReasonForReview#</cfoutput>" class="form-control" maxlength="50" <cfif getChangedData.txtReasonForReview NEQ ReasonForReview > style="color:red;" ></cfif>>
                            
                        </div>
                    </div>

                    <cfif ForReview EQ 1>
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="txtOther">Marked By:</div>
                            <div class="col-lg-8 fieldValue">
                                <cfoutput>#MarkedBy#</cfoutput>
                            </div>
                        </div>
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="txtOther">Date Marked:</div>
                            <div class="col-lg-8 fieldValue">
                                <cfoutput>
                                #DateFormat(DateMarkedForReview, 'mm/dd/yyyy')# @ 
                                #TimeFormat(DateMarkedForReview, 'h:mm TT')#
                                </cfoutput>
                            </div>
                        </div>
                    </cfif>
                </div>
            </fieldset> 

            <fieldset class="scheduler-border">
                <legend class="scheduler-border">New Fields</legend>
                <div class="control-group">
                    <!--- <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="ynForReview">Mark for Review:</div> 
                        <div class="col-lg-8 fieldValue">
                            <select name="ynForReview" id="ynForReview" class="form-control">
                                <option value="0" <cfif ForReview EQ 0>selected</cfif>>No</option>
                                <option value="1" <cfif ForReview EQ 1>selected</cfif>>Yes</option>
                            </select>
                        </div>
                    </div> --->

                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtOther">Entered:</div>
                        <div class="col-lg-8 fieldValue">
                            <input type="Text" name="dtEntered" id="dtEntered" value="<cfoutput>#dateFormat(dtEntered, 'yyyy-mm-dd')#</cfoutput>" class="form-control" maxlength="50">
                        </div>
                    </div>
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtOther">memNotes:</div>
                        <div class="col-lg-8 fieldValue">
                            <input type="Text" name="memNotes" id="memNotes" value="<cfoutput>#memNotes#</cfoutput>" class="form-control" maxlength="50" <cfif getChangedData.memNotes NEQ memNotes  > style="color:red;" </cfif> >
                        </div>
                    </div>
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtOther">Image Count:</div>
                        <div class="col-lg-8 fieldValue">
                            <input type="Text" name="nImageCount" id="nImageCount" value="<cfoutput>#nImageCount#</cfoutput>" class="form-control" maxlength="50" <cfif getChangedData.nImageCount NEQ nImageCount>style="color:red;"</cfif> >
                        </div>
                    </div>
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtOther">Earliest Use Year:</div>
                        <div class="col-lg-8 fieldValue">
                            <input type="Text" name="txtEarliestUseYear" id="txtEarliestUseYear" value="<cfoutput>#txtEarliestUseYear#</cfoutput>" class="form-control" maxlength="50" <cfif getChangedData.txtEarliestUseYear NEQ txtEarliestUseYear >style="color:red;"</cfif> >
                        </div>
                    </div>
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtOther">Latest Use Year:</div>
                        <div class="col-lg-8 fieldValue">
                            <input type="Text" name="txtLatestUseYear" id="txtLatestUseYear" value="<cfoutput>#txtLatestUseYear#</cfoutput>" class="form-control" maxlength="50" <cfif getChangedData.txtLatestUseYear NEQ txtLatestUseYear >style="color:red;"</cfif> >
                        </div>
                    </div>
                    <!--- <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtOther">DTUPDATED:</div>
                        <div class="col-lg-8 fieldValue">
                            <input type="Text" name="DTUPDATED" id="DTUPDATED" value="<cfoutput>#DTUPDATED#</cfoutput>" class="form-control" maxlength="50">
                        </div>
                    </div> --->
                    <div class="row mb-2">
                        <div class="col-lg-4 fieldName" title="txtOther">Group Order:</div>
                        <div class="col-lg-8 fieldValue">
                            <input type="Text" name="nGroupOrder" id="nGroupOrder" value="<cfoutput>#nGroupOrder#</cfoutput>" class="form-control" maxlength="50" <cfif getChangedData.nGroupOrder NEQ nGroupOrder >style="color:red;"</cfif> >
                        </div>
                    </div>

                    <cfif session.admin.isAdmin EQ 1> 
                        <cfif  getChangedData.recordCount NEQ 0> 
                            <div class="row mb-2">
                                <div class="col-lg-4 fieldName" title="txtOther">Submitter Email:</div>
                                <div class="col-lg-8 fieldValue">
                                    <input type="Text" name="txtUserEmail" id="txtUserEmail" value="<cfoutput>#txtUserEmail#</cfoutput>" class="form-control" maxlength="50" <cfif structKeyExists(getChangedData, "txtUserEmail") AND getChangedData.txtUserEmail NEQ txtUserEmail>style="color:red;"</cfif> readonly>
                                </div>
                            </div>
                        </cfif>

                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="txtOther">Submitter Full Name:</div>
                            <div class="col-lg-8 fieldValue">
                                <input type="Text" name="submitterFullName" id="submitterFullName" value="<cfoutput>#stakeHolders.submitterFullName#</cfoutput>" class="form-control" readonly>
                            </div>
                        </div>
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="txtOther">Approver Full Name:</div>
                            <div class="col-lg-8 fieldValue">
                                <input type="Text" name="approverFullName" id="approverFullName" value="<cfoutput>#stakeHolders.approverFullName#</cfoutput>" class="form-control" readonly>
                            </div>
                        </div>
                    </cfif>

                    <!--- <cfif cgi.REMOTE_ADDR eq '110.39.156.90'> --->
                        <cfif session.admin.isAdmin EQ 0 >
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="ynEmailCheck">Please email me when this record has been reviewed by the administrator:</div>
                            <div class="col-lg-8 fieldValue">
                                <input type="checkbox" name="ynEmailCheck" id="ynEmailCheck" <cfif EmailCheck EQ 1 >checked</cfif>  value = 1 >
                            </div>
                        </div>
                    </cfif>
                    <!--- </cfif> --->

                    <!--- <cfif ForReview EQ 1>
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="txtOther">Marked By:</div>
                            <div class="col-lg-8 fieldValue">
                                <cfoutput>#MarkedBy#</cfoutput>
                            </div>
                        </div>
                        <div class="row mb-2">
                            <div class="col-lg-4 fieldName" title="txtOther">Date Marked:</div>
                            <div class="col-lg-8 fieldValue">
                                <cfoutput>
                                #DateFormat(DateMarkedForReview, 'mm/dd/yyyy')# @ 
                                #TimeFormat(DateMarkedForReview, 'h:mm TT')#
                                </cfoutput>
                            </div>
                        </div>
                    </cfif> --->
                </div>
            </fieldset> 

            <div class="row mb-2">
                <div class="col-lg-2 fieldName">&nbsp;</div> 
                <div class="col-lg-10 fieldValue">
                    <cfoutput>
                    <cfinput type="hidden" name="nRawStateDataID" value="#ID#">
                    <cfinput type="hidden" name="NextID" value="#NextID#"> 
                    <!---<cfinput type="hidden" name="nStateID" value="#StateID#"> --->
                    

                    <cfif session.admin.isadmin EQ 1 and isDefined("RawStateDataID")>
                        <!--- <cfdump var="#approve_status#"> --->
                        <cfif  approve_status eq '' OR approve_status eq 'Pending'  >
                            <button name="FormAction" class="btn btn-primary btn-sm"  value="approveRecord" onclick="return approveRecord()"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> Approve Records</strong> </button>
                        </cfif>
                        
                        <cfif  approve_status eq '' OR approve_status eq 'Pending'  >
                            <button name="FormAction" class="btn btn-primary btn-sm"  value="rejectRecord" onclick="return rejectRecord()"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> Reject Record</strong> </button>                        
                        </cfif>
                    </cfif>

                    <cfif ID NEQ 0 AND NextID NEQ 0>
                        <button type="submit" name="FormAction" value="Save and Next" class="btn btn-sucess btn-sm"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> Submit for Review and Next </strong></button>
                    </cfif>

                    <br>
                        
                    <button type="submit" name="FormAction" value="#FormAction#" class="btn btn-primary btn-sm">  <span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> #FormAction# Data </strong></button>

                    <cfif isDefined("RawStateDataID") >
                        <button type="submit" name="FormAction" value="deleteRecord" class="btn btn-primary btn-sm" onclick="return confirmDelete()">
                            <span class="glyphicon glyphicon-ok-sign"></span>
                            <strong class="fa-lg"> Delete Record </strong>
                        </button>
                    </cfif>
                    
                    <!--- <cfif session.admin.isadmin EQ 1 and isDefined("RawStateDataID")>
                    </cfif> --->
                        
                    <a href="/markingsadmin/markings/" class="btn btn-danger btn-sm"><strong class="fa-lg">Cancel</strong></a>
                    </cfoutput>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <cfif ID NEQ 0>
                <cfoutput>
                    <div class="panel panel-primary">
                        <div class="panel-heading">
                            <div class="row text-center" style="margin-bottom:0;">
                                <strong>Original ASCC Text:</strong>
                            </div>
                        </div>
                        <div class="panel-footer">
                            #RawStateData#
                            <cfif 1 EQ 0><br><em>Town Postmark (E/L) (Date Seen; Size; Color) Value</em></cfif>
                        </div>
                    </div>
                    
                    <cfif PrevID NEQ 0>
                        <div class="panel panel-green"> 
                            <div class="panel-heading">
                                <div class="row text-center" style="margin-bottom:0;">
                                    <a href="?RawStateDataID=#PrevID#" style="color:white;"><strong>Previous Record:</strong></a>
                                </div>
                            </div>
                            <div class="panel-footer">#PrevRawData#</div>
                        </div>
                    </cfif>
                    
                    <cfif NextID NEQ 0>
                        <div class="panel panel-success"> 
                            <div class="panel-heading">
                                <div class="row text-center" style="margin-bottom:0;">
                                    <a href="?RawStateDataID=#NextID#" style="color:##3c763d;"><strong>Next Record:</strong></a>
                                </div>
                            </div>
                            <div class="panel-footer">#NextRawData#</div>
                        </div>
                    </cfif>
                </cfoutput>
            </cfif>
                
            <cfif ID NEQ 0>
                <cfoutput> 
                    <p style="margin-top:2em;">
                    
                    <cfif PrevID NEQ 0>
                        <a href="?RawStateDataID=#PrevID#" class="btn btn-success btn-sm">PREVIOUS</a>
                    </cfif>
                        
                    <!--- <a href="javascript: dupItem('#ID#')" class="btn btn-warning btn-sm">Duplicate</a> --->
                    <a href="/markingsadmin/markings/list-images/image-admin/?ID=#ID#" class="btn btn-primary btn-sm">Images</a>
                        
                    <!--- <a href="javascript: delItem('#ID#')" class="btn btn-danger btn-sm">Delete</a> --->
                    <cfif NextID NEQ 0>
                        <a href="?RawStateDataID=#NextID#" class="btn btn-success btn-sm">NEXT</a>
                    <cfelse>
                        <a href="JavaScript:void(0);" class="btn btn-danger btn-sm">THE END</a>
                    </cfif>

                    
                
                    <cfif session.admin.isadmin EQ 1 >
                    <cfquery name="checkImageStatus" datasource="#request.worldcoversDSN#" >
                        SELECT TOP 1 * FROM tblTownmarkImages WHERE nRawStateDataID = #RawStateDataID#  and ynDeleted = 0  and imageStatus !='Approved' ORDER By nTownmarkImageID DESC
                    </cfquery>

                    

                        <cfif checkImageStatus.imageStatus EQ 'Pending' >
                    <p style="color:red;" > Images are uploaded, Waiting for Approval </p>

                        <cfelseif checkImageStatus.imageStatus EQ 'Deleting' >        
                            <p style="color:red;" > Images are Deleted by user, Waiting for Approval </p>
                        <cfelseif checkImageStatus.recordCount NEQ 0 >
                            <p style="color:red;" > Check Images </p>
                        <cfelse>
                        </cfif>

                  </cfif>
                
                    </p>
                </cfoutput>
                
                <cfif ParentID NEQ 0 AND ParentID NEQ ID>
                    <cfinvoke component         =    "_components.stateMarkings" 
                              method            =    "getList" 
                              ActiveOnly        =    "0" 
                              RawStateDataID    =    "#ParentID#" 
                              returnvariable    =    "qryOriginal">
                    </cfinvoke>
                    
                    <cfoutput>
                    <strong><u>Original Record:</u></strong><br>
                    <a href="?RawStateDataID=#qryOriginal.nRawStateDataID#">#qryOriginal.txtRawStateData#</a>
                    </cfoutput>
                </cfif>
                
                <cfinvoke component             =    "_components.stateMarkings" 
                          method                =    "getList" 
                          RawStateDataID_parent =    "#ID#" 
                          returnvariable        =    "dups">
                </cfinvoke>

                <cfif dups.RecordCount GT 1>
                    <br >
                    <strong><u>Duplicate Records:</u></strong><br>
                    <cfoutput query="dups">
                        <cfif nRawStateDataID NEQ ID>
                            Marking ID: #nRawStateDataID#<br><a href="?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a><br /><br />
                        </cfif>
                    </cfoutput>
                </cfif>
            </cfif>
        </div>    
    </div>
    </cfform> 
</div>



    <script>
    $(document).ready(function() {
      // Add change event listener to the select field
      $('#ynForReview').change(function() {
        // If the selected option has value 0, set the text field as required
        if ($(this).val() === '1') {
          $('#txtReasonForReview').prop('required', true);
        } else {
          // Otherwise, remove the required attribute from the text field
          $('#txtReasonForReview').prop('required', false);
        }
      });
    });



    function confirmDelete() {
    // Display a confirmation dialog
    var isConfirmed = confirm("Are you sure you want to delete this record?");

    // If the user clicks OK, submit the form
        if (isConfirmed) {
            return true;
        } else {
        return false;
        }
    }

    function approveRecord() {
    // Display a confirmation dialog
    var isConfirmed = confirm("Are you sure you want to Approve this record?");

    // If the user clicks OK, submit the form
        if (isConfirmed) {
            return true;
        } else {
        return false;
        }
    }

    function rejectRecord() {
    // Display a confirmation dialog
    var isConfirmed = confirm("Are you sure you want to Reject this record?");

    // If the user clicks OK, submit the form
        if (isConfirmed) {
            return true;
        } else {
        return false;
        }
    }
    </script>

    <script>
        function enableAll() 
        {   
            $( "#txtWorkingData" ).prop( "disabled", true );
            $( "#txtPostmark" ).prop( "disabled", true );
            $( "#txtDatesSeen" ).prop( "disabled", true );
            $( "#txtSizes" ).prop( "disabled", true );
            $( "#txtRatesText" ).prop( "disabled", true );
            $( "#txtColors" ).prop( "disabled", true );
        }
        function enableWorkingData() 
        {   
            $( "#txtWorkingData" ).prop( "disabled", false );
        }
        function enablePostmark() 
        {   
            $( "#txtPostmark" ).prop( "disabled", false );
        }
        function enableDatesSeen() 
        {   
            $( "#txtDatesSeen" ).prop( "disabled", false );
        }
        function enableSizes() 
        {   
            $( "#txtSizes" ).prop( "disabled", false );
        }
        function enableRatesText() 
        {   
            $( "#txtRatesText" ).prop( "disabled", false );
        }
        function enableColors() 
        {   
            $( "#txtColors" ).prop( "disabled", false );
        }
    </script>


<script>
    function checkAndColorize() {
        var selectElement = document.getElementById('txtTownmarkShape');
        var selectedValue = selectElement.value;
        var getChangedDataTxtTownmarkShape = JSON.parse('<cfoutput>#SerializeJSON(getChangedData.txtTownmarkShape)#</cfoutput>');
        
        console.log('Selected Value:', selectedValue);
        console.log('getChangedData TxtTownmarkShape:', getChangedDataTxtTownmarkShape);

        var selectedOption = selectElement.options[selectElement.selectedIndex];
        
        if (selectedValue !== getChangedDataTxtTownmarkShape) {
            
            console.log('Values are different, applying red color.');
            selectedOption.style.color = 'red';
        } else {
            
            console.log('Values are the same, resetting color.');
            selectedOption.style.color = ''; 
        }
    }

    // Call the function on document load
    window.onload = function() {
        checkAndColorize();
    };
</script>



<!--- <style>
    .selected-option {
color: green; 
}
.check-form-control {
    color: red;  
}
.check-form-control option {
    color: black;  
}
</style> --->

    



<cf_adminFooter version="1">

</body>
</html>