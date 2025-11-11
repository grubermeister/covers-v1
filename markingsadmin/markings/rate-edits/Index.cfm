<cfsilent>
	<cf_security version="1" adminOnly="0">

    <cfparam name="form.lastID" default="0">
    <cfparam name="url.FirstID" default="0">
    <cfset showBorder = 0>

    <cfif isDefined('form.fieldnames')>
        <cfloop index="thefield" list="#form.fieldnames#">
            
            <cfif thefield contains "TXTRATES_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTRATES_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtRates = '#TRIM(TheValue)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
  
            <!--- Rate Value (txtTownmarkRateValue) --->
            <cfif thefield contains "TXTTOWNMARKRATEVALUE_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTTOWNMARKRATEVALUE_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTownmarkRateValue = '#TRIM(TheValue)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>

            <!--- Rate Location (txtTownmarkRateLocation) --->
            <cfif thefield contains "TXTTOWNMARKRATELOCATION_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTTOWNMARKRATELOCATION_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTownmarkRateLocation = '#TRIM(TheValue)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>

            <!--- Rate Text FREE/PAID (txtTownmarkRateText) --->
            <cfif thefield contains "TXTTOWNMARKRATETEXT_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTTOWNMARKRATETEXT_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTownmarkRateText = '#TRIM(TheValue)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
        </cfloop>
    </cfif>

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
                
    <cfquery name="markings" datasource="#request.worldcoversDSN#" maxrows="20">
    SELECT      nRawStateDataID, txtRawStateData, txtWorkingData, txtRatesText, 
                txtRates, txtTownmarkRateValue, txtTownmarkRateLocation, txtTownmarkRateText
    FROM        tblRawStateData
    WHERE 	    ynDeleted = 0
    <cfif form.lastID NEQ 0>
        AND     nRawStateDataID > #form.lastID#
    <cfelse>
        AND     nRawStateDataID >= #url.FirstID#
    </cfif>
    AND         nStateID = #session.admin.currentStateID#
    ORDER BY    nRawStateDataID, nRawStateDataID_parent
    </cfquery>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Rate Editing</title>
    <cf_adminMetaData loadJQuery="1">
    <style>
        .row {margin-bottom:8px;}
        .fieldName {font-weight: bold;}
        .silverBack {background-color:#eee;}
        .whiteBack {background-color:#fff;}
    </style>
</head>

<body>

<cf_adminHeader version="1">

<div class="container"> 
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">
                    Rate Editing
                    <cfif ParameterExists(form.FormAction)><span style="color:red;">saved</span></cfif>
                </label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/list/">Markings</a></li>
					<li class="breadcrumb-item active" aria-current="page">Rate Editing</li> 
				</ol>
			</nav>
		</div>
	</div>

    <!--- Content ---> 
    <cfform method="post" action="/markingsadmin/markings/rate-edits/">
        <div class="row mt-4" style="border-bottom: 1px solid silver; padding-bottom: 2px;">
            <div class="col-lg-2"><strong>Original Data</strong></div>
            <div class="col-lg-3"><strong>Rate (temp)</strong></div>
            <div class="col-lg-2"><strong>Rate Text</strong></div>
            <div class="col-lg-1"><strong>Value</strong></div>
            <div class="col-lg-2"><strong>Location</strong></div>
            <div class="col-lg-2"><strong>Free/Paid</strong></div>
        </div>
        <cfoutput query="markings">
            <div class="row" style="border-bottom: 1px solid silver; padding-bottom: 2px;">
                <div class="col-lg-2"><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a></div>
                <div class="col-lg-3">
                    <cfinput disabled name="txtRatesText_#nRawStateDataID#" value="#txtRatesText#" maxlength="50" class="form-control" type="Text">
                </div>
                <div class="col-lg-2">
                    <cfinput name="txtRates_#nRawStateDataID#" value="#txtRates#" maxlength="50" class="form-control" type="Text">
                </div>
                <div class="col-lg-1">
                    <!--- txtTownmarkRateValue --->
                    <cfset TownmarkRateValue = txtTownmarkRateValue>

                    <select name="txtTownmarkRateValue_#nRawStateDataID#" class="form-control"> 
                        <option value="" <cfif TownmarkRateValue IS ""> selected</cfif>></option>
                        <cfloop query="qryTownmarkRateValues">
                            <option value="#txtTownmarkRateValue#" <cfif TownmarkRateValue IS txtTownmarkRateValue> selected</cfif>>#txtTownmarkRateValue#</option>
                        </cfloop>
                    </select> 
                </div>
                <div class="col-lg-2">
                    <!--- txtTownmarkRateLocation --->
                    <cfset TownmarkRateLocation = txtTownmarkRateLocation>

                    <select name="txtTownmarkRateLocation_#nRawStateDataID#" class="form-control"> 
                        <option value="n/a" <cfif TownmarkRateLocation IS "" OR TownmarkRateLocation IS "n/a"> selected</cfif>>n/a</option>
                        <cfloop query="qryTownmarkRateLocations">
                            <option value="#txtTownmarkRateLocation#" <cfif TownmarkRateLocation IS txtTownmarkRateLocation> selected</cfif>>#txtTownmarkRateLocation#</option>
                        </cfloop>
                    </select> 
                </div>
                <div class="col-lg-2">
                    <!--- txtTownmarkRateText --->
                    <cfset TownmarkRateText = txtTownmarkRateText>

                    <select name="txtTownmarkRateText_#nRawStateDataID#" class="form-control"> 
                        <option value="n/a" <cfif TownmarkRateText IS "" OR TownmarkRateText IS "n/a"> selected</cfif>>n/a</option>
                        <cfloop query="qryTownmarkRateText">
                            <option value="#txtTownmarkRateText#" <cfif TownmarkRateText IS txtTownmarkRateText> selected</cfif>>#txtTownmarkRateText#</option>
                        </cfloop> 
                    </select> 
                </div>
            </div>
            <cfset lastID = nRawStateDataID>
        </cfoutput>
        <div class="row mt-4">
            <div class="col-lg-9">&nbsp;</div>
            <div class="col-lg-3">
                <cfinput name="lastID" value="#lastID#" type="hidden"> 
                <cfinput name="nStateID" value="#session.admin.currentStateID#" type="hidden"> 
                <button type="submit" name="FormAction" value="Save" class="btn btn-primary btn-sm"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> SAVE & NEXT </strong></button>
            </div>
        </div>
    </cfform> 
</div>

<cf_adminFooter version="1">

</body>
</html>