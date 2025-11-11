<cfsilent>
	<!--- put on all admin pages 
    https://azmind.com/bootstrap-fieldset-legend/
    --->
	<cf_security version="1" adminOnly="0">
    <cfparam name="url.action" default="">
    <cfparam name="url.ActionText" default="">
    <cfparam name="form.ynRemoveImage1" default="0">
    <cfparam name="form.ynRemoveImage2" default="0">
    <cfset local.extraInfoOn = 1>
        
    <cfif url.action IS "duplicate">
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "duplicateData" 
                  RawStateDataID    =    "#url.RawStateDataID#" 
                  returnvariable    =    "newRecord">
        </cfinvoke>
        
        <cflocation addtoken="No" url="/markingsadmin/settings/states/markings/details/?RawStateDataID=#newRecord#&duped=1">

    <cfelseif url.action IS "delete">
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "deleteData" 
                  RawStateDataID    =    "#url.RawStateDataID#">
        </cfinvoke>
        
        <cflocation addtoken="No" url="/markingsadmin/settings/states/markings/">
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

        <cfif form.FormAction IS "Update">
            <cfinvoke component             =    "_components.stateMarkings" 
                      method                =    "updateData" 
                      argumentcollection    =    "#form#">
            </cfinvoke>
            
        <cfelseif form.FormAction IS "Save and Next">
            <cfinvoke component             =    "_components.stateMarkings" 
                      method                =    "updateData" 
                      argumentcollection    =    "#form#">
            </cfinvoke> 
            
            <cflocation addtoken="No" url="?RawStateDataID=#form.NextRecord#">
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

    <cfif ParameterExists(url.RawStateDataID)>
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  ActiveOnly        =    "0" 
                  RawStateDataID    =    "#url.RawStateDataID#" 
                  returnvariable    =    "qry">
        </cfinvoke>
        
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getNext" 
                  ActiveOnly        =    "0" 
                  StateID           =    "#qry.nStateID#" 
                  RawStateDataID    =    "#url.RawStateDataID#" 
                  returnvariable    =    "nextRecord">
        </cfinvoke>
        
        <cfset NextRecord = nextRecord>
        <cfset PrevRecord = url.RawStateDataID - 1>
        
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  ActiveOnly        =    "0" 
                  RawStateDataID    =    "#NextRecord#" 
                  returnvariable    =    "qryNext"> 
        </cfinvoke>

        <cfscript>
        FormAction = "Update"; 
        PagePurpose = "Edit Data"; 
        ID = qry.nRawStateDataID;
        StateID = qry.nStateID;
        ParentID = qry.nRawStateDataID_parent;
        RawStateData = qry.txtRawStateData;
        WorkingData = qry.txtWorkingData;
        TownPostmark = qry.txtTownPostmark;
        Territory = qry.txtTerritory;
        Town = qry.txtTown;
        DateSeen = qry.txtDatesSeen;
        Rates = qry.txtRates;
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
        EarliestUseYear = qry.txtEarliestUseYear; 
        LatestUseDay = qry.nLatestUseDay; 
        LatestUseMonth = qry.txtLatestUseMonth; 
        LatestUseYear = qry.txtLatestUseYear; 
        Processed = qry.ynProcessed;
        Deleted = qry.ynDeleted;
        NextRawStateData = qryNext.txtRawStateData;
        NextWorkingData = qryNext.txtWorkingData;
        PDFPage = qry.txtPDFPage;
        PublishedID = qry.txtPublishedID;
        ForReview = qry.ynForReview;
        Image1 = qry.txtDefaultImage;
        ManuscriptTownmarks = qry.ynManuscriptTownmarks;
        EarliestYear = qry.nEarliestUseYear; 
        LatestYear = qry.nLatestUseYear; 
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
        TownPostmark = "";
        Territory = "";
        Town = "";
        DateSeen = "";
        Rates = "";
        TownmarkShape = ""; 
        TownmarkLettering = "";
        TownmarkDateFormat = "";
        TownmarkFraming = "";
        TownmarkRateLocation = "";
        TownmarkRateText = "";
        TownmarkRateValue = "";
        Colors = "";
        TownmarkColor = "n/a";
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
        NextRawStateData = "";
        NextWorkingData = "";
        NextRecord = 0;
        PrevRecord = 0; 
        PDFPage = "";
        PublishedID = "";
        Image1 = "";
        ForReview = 0;
        ManuscriptTownmarks = 0;
        EarliestYear = 1700; 
        LatestYear = 1870; 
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
    <style>
        .row {margin-bottom:8px;}
        .fieldName {font-weight: bold;}
    </style>
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">
                    Data Details 
                    <cfif ParameterExists(form.FormAction)><span style="color:red;">saved</span></cfif>
                    <cfif url.ActionText IS "duped"><span style="color:red;">New Record</span></cfif>
                    <cfif url.ActionText IS "added"><span style="color:red;">New Record</span></cfif>
                </label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <cfif session.admin.isAdmin EQ 1>
                        <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                        <li class="breadcrumb-item"><a href="/markingsadmin/settings/states/">States</a></li>
                    </cfif>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/states/markings/">Markings</a></li>
					<li class="breadcrumb-item active" aria-current="page">Data Details</li> 
				</ol>
			</nav>
		</div>
	</div>

    <!--- Content --->
    <cfform method="post" action="/markingsadmin/settings/states/markings/details/?RawStateDataID=#ID#" enctype="multipart/form-data">
	<div class="row mt-4">
        <div class="col-lg-12">
            <div class="row mb-2 text-center"> 
                <strong>Original ASCC Text:</strong> <cfoutput>#RawStateData#</cfoutput>
                <cfif request.isTestIP AND local.extraInfoOn EQ 1>
                    <br><strong>Town Postmark (E/L) (Date Seen; Size; Color) Value</strong>
                </cfif>
            </div>
        </div>
		<div class="col-lg-8">
            <cfif request.isTestIP AND local.extraInfoOn EQ 1>
                <div class="row mb-2">
                    <div class="col-lg-4 fieldName">Working Data: (internal use)</div>
                    <div class="col-lg-8 fieldValue">
                        <cfinput id="txtWorkingData" type="Text" name="txtWorkingData" value="#WorkingData#" maxlength="250" class="form-control">
                    </div>
                </div>
                <div class="row mb-2">
                    <div class="col-lg-4 fieldName">Colors: (internal use)</div>
                    <div class="col-lg-8 fieldValue">
                        <cfinput id="txtColors" disabled type="Text" name="txtColors" value="#Colors#" maxlength="250" class="form-control">
                    </div>
                </div>
                <div class="row mb-2">
                    &nbsp;
                </div>
            </cfif>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">State:</div>
                <div class="col-lg-8 fieldValue">
                    <select name="nStateID" class="form-control">
                        <cfoutput query="states">
                            <option value="#nStateID#" <cfif StateID EQ nStateID>selected</cfif>>#txtState#</option>
                        </cfoutput>
                    </select>
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Town Postmark:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtTownPostmark" type="Text" name="txtTownPostmark" value="#TownPostmark#" maxlength="150" class="form-control">
                </div>
            </div>
            <cfif !request.isTestIP>
                <div class="row mb-2">
                    <div class="col-lg-4 fieldName">Town:</div>
                    <div class="col-lg-8 fieldValue">
                        <cfinput id="txtTown" type="Text" name="txtTown" value="#Town#" list="ItemList" maxlength="50" class="form-control" autocomplete="off">
                        <datalist id="ItemList">
                            <cfoutput query="towns">
                                <option value="#towns.txtTown#">
                            </cfoutput>
                        </datalist>
                    </div>
                </div>
                <div class="row mb-2">
                    <div class="col-lg-4 fieldName">Territory:</div>
                    <div class="col-lg-8 fieldValue">
                        <cfinput id="txtTerritory" type="Text" name="txtTerritory" value="#Territory#" maxlength="50" class="form-control">
                    </div>
                </div>
            </cfif>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Date Seen:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtDatesSeen" type="Text" name="txtDatesSeen" value="#DateSeen#" maxlength="50" class="form-control">
                </div>
            </div>
            <!---<div class="row mb-2">
                <div class="col-lg-4 fieldName">Earliest Known Date:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynEarliestKnownDate" class="form-control">
                        <option value="0" <cfif EarliestKnownDate EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif EarliestKnownDate EQ 1>selected</cfif>>Yes</option>
                    </select>
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Latest Known Date:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynLatestKnownDate" class="form-control">
                        <option value="0" <cfif LatestKnownDate EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif LatestKnownDate EQ 1>selected</cfif>>Yes</option>
                    </select>
                </div>
            </div>--->
    
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Earliest Use:</div>
                <div class="col-lg-8 fieldValue">
                    <div class="row mb-2">
                        <div class="col-lg-4">
                            <cfinput id="nEarliestUseDay" type="Text" name="nEarliestUseDay" value="#EarliestUseDay#" maxlength="50" class="form-control" validate="integer" message="Earliest Use DAY must be an integer" placeholder="Day">
                        </div>
                        <div class="col-lg-4">
                           <cfinput id="txtEarliestUseMonth" type="Text" name="txtEarliestUseMonth" value="#EarliestUseMonth#" maxlength="50" class="form-control" placeholder="Month">
                        </div>
                        <div class="col-lg-4">
                            <cfinput id="nEarliestUseYear" type="Text" name="nEarliestUseYear" value="#EarliestYear#" validate="integer" required="Yes" message="Please enter Earliest Use Year" maxlength="4" class="form-control" placeholder="Year (required)">
                            <!---
                            <cfinput id="txtEarliestUseYear" type="Text" name="txtEarliestUseYear" value="#EarliestUseYear#" maxlength="50" class="form-control"  placeholder="Year">
                            --->
                        </div>
                    </div>
                 </div>
            </div>
                        
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Latest Use:</div>
                <div class="col-lg-8 fieldValue">
                    <div class="row mb-2">
                        <div class="col-lg-4">
                            <cfinput id="nLatestUseDay" type="Text" name="nLatestUseDay" value="#LatestUseDay#" maxlength="50" class="form-control" validate="integer" message="Latest Use DAY must be an integer" placeholder="Day">
                        </div>
                        <div class="col-lg-4">
                           <cfinput id="txtLatestUseMonth" type="Text" name="txtLatestUseMonth" value="#LatestUseMonth#" maxlength="50" class="form-control" placeholder="Month">
                        </div>
                        <div class="col-lg-4">
                            <cfinput id="nLatestUseYear" type="Text" name="nLatestUseYear" value="#LatestYear#" validate="integer" required="Yes" message="Please enter Latest Use Year" maxlength="4" class="form-control" placeholder="Year (required)">
                            <!---
                            <cfinput id="txtLatestUseYear" type="Text" name="txtLatestUseYear" value="#LatestUseYear#" maxlength="50" class="form-control"  placeholder="Year">
                            --->
                        </div>
                    </div>
                 </div>
            </div>
                        
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Date Format:</div>
                <div class="col-lg-8 fieldValue">
                    <select name="txtTownmarkDateFormat" class="form-control">
                        <option value="n/a" <cfif TownmarkDateFormat IS "" OR TownmarkDateFormat IS "n/a"> selected</cfif>>n/a</option>
                        <cfoutput query="qryTownmarkDateFormats">
                            <option value="#txtTownmarkDateFormat#" <cfif TownmarkDateFormat IS txtTownmarkDateFormat> selected</cfif>>#txtTownmarkDateFormat#</option>
                        </cfoutput>
                    </select> 
                </div>
            </div>
            
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Townmark Shape:</div>
                <div class="col-lg-8 fieldValue">
                    <select name="txtTownmarkShape" class="form-control">
                        <option value="n/a" <cfif TownmarkShape IS "" OR TownmarkShape IS "n/a"> selected</cfif>>n/a</option>
                        <cfoutput query="qryTownmarkShapes">
                            <option value="#txtTownmarkShape#" <cfif TownmarkShape IS txtTownmarkShape> selected</cfif>>#txtTownmarkShape#</option>
                        </cfoutput>
                    </select> 
                </div>
            </div>
                
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Dimensions:</div>
                <div class="col-lg-8 fieldValue">
                    <div class="row mb-2"> 
                        <div class="col-lg-6">
                            <cfinput id="nWidth" type="Text" name="nWidth" value="#CoverWidth#" maxlength="50" class="form-control" validate="float" message="Width must be a number" placeholder="Width">
                        </div>
                        <div class="col-lg-6">
                           <cfinput id="nHeight" type="Text" name="nHeight" value="#CoverHeight#" maxlength="50" class="form-control" validate="float" message="Height must be a number" placeholder="Height">
                        </div>
                    </div>
                 </div>
            </div>
            
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Lettering:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="txtTownmarkLettering" class="form-control">
                        <cfoutput query="qryTownmarkLettering">
                            <option value="#txtTownmarkLettering#" <cfif TownmarkLettering IS txtTownmarkLettering> selected</cfif>>#txtTownmarkLettering#</option>
                        </cfoutput>
                    </select> 
                </div>
            </div>
        
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Framing:</div>
                <div class="col-lg-8 fieldValue">
                    <select name="txtTownmarkFraming" class="form-control"> 
                        <option value="n/a" <cfif TownmarkFraming IS "" OR TownmarkFraming IS "n/a"> selected</cfif>>n/a</option>
                        <cfoutput query="qryTownmarkFraming">
                            <option value="#txtTownmarkFraming#" <cfif TownmarkFraming IS txtTownmarkFraming> selected</cfif>>#txtTownmarkFraming#</option>
                        </cfoutput>
                    </select> 
                </div>
            </div>
        
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Rate Text:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtRates" type="Text" name="txtRates" value="#Rates#" maxlength="250" class="form-control">
                </div>
            </div>

            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Rate Location:</div>
                <div class="col-lg-8 fieldValue">
                    <select name="txtTownmarkRateLocation" class="form-control"> 
                        <option value="n/a" <cfif TownmarkRateLocation IS "" OR TownmarkRateLocation IS "n/a"> selected</cfif>>n/a</option>
                        <cfoutput query="qryTownmarkRateLocations">
                            <option value="#txtTownmarkRateLocation#" <cfif TownmarkRateLocation IS txtTownmarkRateLocation> selected</cfif>>#txtTownmarkRateLocation#</option>
                        </cfoutput>
                    </select> 
                </div>
            </div>

            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Free/Paid:</div>
                <div class="col-lg-8 fieldValue">
                    <select name="txtTownmarkRateText" class="form-control"> 
                        <option value="n/a" <cfif TownmarkRateText IS "" OR TownmarkRateText IS "n/a"> selected</cfif>>n/a</option>
                        <cfoutput query="qryTownmarkRateText">
                            <option value="#txtTownmarkRateText#" <cfif TownmarkRateText IS txtTownmarkRateText> selected</cfif>>#txtTownmarkRateText#</option>
                        </cfoutput>
                    </select> 
                </div>
            </div>

            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Rate Value:</div>
                <div class="col-lg-8 fieldValue">
                    <select name="txtTownmarkRateValue" class="form-control"> 
                        <option value="" <cfif TownmarkRateValue IS ""> selected</cfif>></option>
                        <cfoutput query="qryTownmarkRateValues">
                            <option value="#txtTownmarkRateValue#" <cfif TownmarkRateValue IS txtTownmarkRateValue> selected</cfif>>#txtTownmarkRateValue#</option>
                        </cfoutput>
                    </select> 
                </div>
            </div>

            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Colors:</div>
                <div class="col-lg-8 fieldValue">
                    <select name="txtTownmarkColor" class="form-control" multiple size="6"> 
                        <option value="n/a" <cfif Colors IS "" OR Colors IS "n/a"> selected</cfif>>n/a</option>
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

            <!---
                <div class="row mb-2">
                    <div class="col-lg-4 fieldName">Color:</div>
                    <div class="col-lg-8 fieldValue">
                        <select name="txtTownmarkColor" class="form-control"> 
                            <option value="n/a" <cfif TownmarkColor IS "" OR TownmarkColor IS "n/a"> selected</cfif>>n/a</option>
                            <cfoutput query="qryTownmarkColors">
                                <option value="#txtTownmarkColor#" <cfif TownmarkColor IS txtTownmarkColor> selected</cfif>>#txtTownmarkColor#</option>
                            </cfoutput>
                        </select>
                    </div>
                </div>
            --->

            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Manuscript:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynManuscript" class="form-control">
                        <option value="0" <cfif Manuscript EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif Manuscript EQ 1>selected</cfif>>Yes</option>
                    </select>
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Backstamp:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynBackstamp" class="form-control">
                        <option value="0" <cfif Backstamp EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif Backstamp EQ 1>selected</cfif>>Yes</option>
                    </select>
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Other Characteristics:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtOther" type="Text" name="txtOther" value="#Other#" class="form-control">
                </div>
            </div>
            <!--- 
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">PDF Page:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtPDFPage" type="Text" name="txtPDFPage" value="#PDFPage#" maxlength="50" class="form-control">
                </div>
            </div>
            --->
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Est. Value:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtValue" type="Text" name="txtValue" value="#Value#" maxlength="50" class="form-control">
                </div>
            </div>
            <!--- 
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Main Image: 
                    <cfif Image1 IS NOT ""><a href="/_images/markings/<cfoutput>#Image1#</cfoutput>" target="_blank"><i class="fa fa-picture-o" aria-hidden="true" title="View Image 1"></i></a></cfif>
                </div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtDefaultImage" type="File" name="txtDefaultImage" value="#Image1#" class="form-control">
                    <cfinput id="ynRemoveImage1" type="CheckBox" name="ynRemoveImage1" value="1"><em> Remove Image</em>
                </div>
            </div>
            --->
            <div class="row mb-2">
                <div class="col-lg-4 fieldName" style="color:red;">Manuscript/Townmarks:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynManuscriptTownmarks" class="form-control">
                        <option value="0" <cfif ManuscriptTownmarks EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif ManuscriptTownmarks EQ 1>selected</cfif>>Yes</option>
                    </select>
                </div>
            </div>
                
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">For Review:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynForReview" class="form-control">
                        <option value="0" <cfif ForReview EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif ForReview EQ 1>selected</cfif>>Yes</option>
                    </select>
                </div>
            </div>
            <!--- 
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Deleted:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynDeleted" class="form-control">
                        <option value="0" <cfif Deleted EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif Deleted EQ 1>selected</cfif>>Yes</option>
                    </select>
                </div>
            </div>
            --->
            <div class="row">
                <div class="col-lg-12">&nbsp;</div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">&nbsp;</div> 
                <div class="col-lg-8 fieldValue">
                    <cfoutput>
                    <cfinput type="hidden" name="nRawStateDataID" value="#ID#">
                    <cfinput type="hidden" name="NextRecord" value="#NextRecord#"> 
                    <!---<cfinput type="hidden" name="nStateID" value="#StateID#">--->
                    <cfif ID NEQ 0 AND NextRecord NEQ 0>
                        <button type="submit" name="FormAction" value="Save and Next" class="btn btn-sucess btn-sm"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> Save and Next </strong></button>
                    </cfif>
                        
                    <button type="submit" name="FormAction" value="#FormAction#" class="btn btn-primary btn-sm"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> #FormAction# Data </strong></button>
                        
                    <a href="/markingsadmin/settings/states/markings/" class="btn btn-danger btn-sm"><strong class="fa-lg">Cancel</strong></a>
                    </cfoutput>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <cfif ID NEQ 0>
                <cfoutput>
                    <cfinvoke component         =    "_components.stateMarkings" 
                              method            =    "getList" 
                              ActiveOnly        =    "0" 
                              RawStateDataID    =    "#PrevRecord#" 
                              returnvariable    =    "qryPrev">
                    </cfinvoke>

                    <p><strong>Previous Record:</strong><br />
                    #qryPrev.txtRawStateData#</p>
                    <hr>
                    <p><strong>Next Record:</strong><br />
                    #NextRawStateData#</p>
                </cfoutput>
            </cfif>
                
            <cfif ID NEQ 0>
                <cfoutput> 
                    <p style="margin-top:2em;">
                    <!---
                    <cfif TRIM(stateInfo.txtPDF) IS NOT "">
                        <a href="/_data/states/#stateInfo.txtPDF#" target="_blank" class="btn btn-info btn-sm">View PDF</a>    
                    </cfif>
                    --->
                    
                    <!--- <a href="javascript: dupItem('#ID#')" class="btn btn-warning btn-sm">Duplicate</a> --->
                        
                    <a href="/markingsadmin/settings/states/markings/images/?ID=#url.RawStateDataID#" class="btn btn-primary btn-sm">Images</a>
                        
                    <!--- <a href="javascript: delItem('#ID#')" class="btn btn-danger btn-sm">Delete</a> --->

                    <a href="?RawStateDataID=#NextRecord#" class="btn btn-success btn-sm">NEXT</a>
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

<cf_adminFooter version="1">

</body>
</html>