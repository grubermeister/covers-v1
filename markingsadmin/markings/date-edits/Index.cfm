<cfsilent>
	<cf_security version="1" adminOnly="0">

    <cfparam name="form.lastID" default="0">
    <cfparam name="url.FirstID" default="0">
    <cfset showBorder = 0>
        
    <cfif isDefined('form.fieldnames')>
        <cfloop index="thefield" list="#form.fieldnames#">
            <!---
            <cfif thefield contains "TXTDATESSEEN_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTDATESSEEN_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtDatesSeen = '#TRIM(TheValue)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
            --->
                    
            <!--- Easliest Month (txtEarliestUseMonth) --->
            <cfif thefield contains "TXTEARLIESTUSEMONTH_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTEARLIESTUSEMONTH_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtEarliestUseMonth = '#TRIM(TheValue)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
                    
            <!--- Easliest Day (nEarliestUseDay) --->
            <cfif thefield contains "NEARLIESTUSEDAY_">
                <cfset TheMarkingID = ReReplace(thefield, "NEARLIESTUSEDAY_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                <cfif isNumeric(TheValue)>
                SET 	nEarliestUseDay = #TheValue#
                <cfelse>
                SET 	nEarliestUseDay = NULL
                </cfif>
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
                    
            <!--- Easliest Year (nEarliestUseYear) --->
            <cfif thefield contains "NEARLIESTUSEYEAR_">
                <cfset TheMarkingID = ReReplace(thefield, "NEARLIESTUSEYEAR_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                <cfif isNumeric(TheValue)>
                SET 	nEarliestUseYear = #TheValue#
                <cfelse>
                SET 	nEarliestUseYear = NULL
                </cfif>
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
                    
            <!--- Latest Month (txtLatestUseMonth) --->
            <cfif thefield contains "TXTLATESTUSEMONTH_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTLATESTUSEMONTH_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtLatestUseMonth = '#TRIM(TheValue)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
                   
            <!--- Latest Day (nLatestUseDay) --->
            <cfif thefield contains "NLATESTUSEDAY_">
                <cfset TheMarkingID = ReReplace(thefield, "NLATESTUSEDAY_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                <cfif isNumeric(TheValue)>
                SET 	nLatestUseDay = #TheValue#
                <cfelse>
                SET 	nLatestUseDay = NULL
                </cfif>
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
                    
            <!--- Latest Year (nLatestUseYear) --->
            <cfif thefield contains "NLATESTUSEYEAR_">
                <cfset TheMarkingID = ReReplace(thefield, "NLATESTUSEYEAR_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                <cfif isNumeric(TheValue)>
                SET 	nLatestUseYear = #TheValue#
                <cfelse>
                SET 	nLatestUseYear = NULL
                </cfif>
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
        </cfloop>
    </cfif>
                    
    <cfquery name="markings" datasource="#request.worldcoversDSN#" maxrows="20">
    SELECT      nRawStateDataID, txtRawStateData, txtDatesSeen, 
                txtEarliestUseMonth, nEarliestUseDay, nEarliestUseYear, 
                txtLatestUseMonth, nLatestUseDay, nLatestUseYear, txtTownmarkDateFormat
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
    <title>Date Editing</title>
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
                    Date Editing
                    <cfif ParameterExists(form.FormAction)><span style="color:red;">saved</span></cfif>
                </label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/list/">Markings</a></li>
					<li class="breadcrumb-item active" aria-current="page">Date Editing</li> 
				</ol>
			</nav>
		</div>
	</div>

    <!--- Content --->
    <cfform method="post" action="/markingsadmin/markings/date-edits/">
        <div class="row mt-4" style="border-bottom: 1px solid silver; padding-bottom: 2px;">
            <div class="col-lg-4"><strong>Original Data</strong></div>
            <div class="col-lg-2"><strong>Date Seen (temp)</strong></div>
            <div class="col-lg-3"><strong>Earliest Date</strong></div>
            <div class="col-lg-3"><strong>Latest Date</strong></div>
        </div>
        <cfoutput query="markings">
            <div class="row" style="border-bottom: 1px solid silver; padding-bottom: 2px;">
                <div class="col-lg-4"><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a></div>
                <div class="col-lg-2">
                    <cfinput disabled name="TXTDATESSEEN_#nRawStateDataID#" value="#txtDatesSeen#" maxlength="50" class="form-control" type="Text">
                </div>
                <div class="col-lg-3">
                    <!--- Easliest Month --->
                    <cfif TRIM(txtEarliestUseMonth) IS "">
                        <cfset showBorder = 1>
                    <cfelse>
                        <cfset showBorder = 0>
                    </cfif>
                        
                    <cfif showBorder EQ 0>
                        <cfinput id="txtEarliestUseMonth" size="5" type="Text" name="txtEarliestUseMonth_#nRawStateDataID#" value="#txtEarliestUseMonth#" maxlength="25" autocomplete="off" placeholder="Month">
                    <cfelse>
                        <cfinput id="txtEarliestUseMonth" size="5" type="Text" name="txtEarliestUseMonth_#nRawStateDataID#" value="#txtEarliestUseMonth#" maxlength="25" autocomplete="off" placeholder="Month" style="border-color: red;">
                    </cfif>
                        
                    <!--- Easliest Day --->
                    <cfif TRIM(nEarliestUseDay) IS "">
                        <cfset showBorder = 1>
                    <cfelse>
                        <cfset showBorder = 0>
                    </cfif>
                        
                    <cfif showBorder EQ 0>
                        <cfinput id="nEarliestUseDay" size="5" type="Text" validate="integer" name="nEarliestUseDay_#nRawStateDataID#" value="#nEarliestUseDay#" maxlength="25" autocomplete="off" placeholder="Day" message="Earliest Day must be an integer">
                    <cfelse>
                        <cfinput id="nEarliestUseDay" size="5" type="Text" validate="integer" name="nEarliestUseDay_#nRawStateDataID#" value="#nEarliestUseDay#" maxlength="25" autocomplete="off" placeholder="Day" message="Earliest Day must be an integer" style="border-color: red;">
                    </cfif>

                    <!--- Easliest Year --->
                    <cfif TRIM(nEarliestUseYear) IS "">
                        <cfset showBorder = 1>
                    <cfelse>
                        <cfset showBorder = 0>
                    </cfif>
                        
                    <cfif showBorder EQ 0>
                        <cfinput id="nEarliestUseYear" size="5" type="Text" validate="integer" name="nEarliestUseYear_#nRawStateDataID#" value="#nEarliestUseYear#" maxlength="25" autocomplete="off" placeholder="Year" message="Earliest Year must be an integer">
                    <cfelse>
                        <cfinput id="nEarliestUseYear" size="5" type="Text" validate="integer" name="nEarliestUseYear_#nRawStateDataID#" value="#nEarliestUseYear#" maxlength="25" autocomplete="off" placeholder="Year" message="Earliest Year must be an integer" style="border-color: red;">
                    </cfif>
                </div>
                <div class="col-lg-3">
                    <!--- Latest Month --->
                    <cfif TRIM(txtLatestUseMonth) IS "">
                        <cfset showBorder = 1>
                    <cfelse>
                        <cfset showBorder = 0>
                    </cfif>
                        
                    <cfif showBorder EQ 0>
                        <cfinput id="txtLatestUseMonth" size="5" type="Text" name="txtLatestUseMonth_#nRawStateDataID#" value="#txtLatestUseMonth#" maxlength="25" autocomplete="off" placeholder="Month">
                    <cfelse>
                        <cfinput id="txtLatestUseMonth" size="5" type="Text" name="txtLatestUseMonth_#nRawStateDataID#" value="#txtLatestUseMonth#" maxlength="25" autocomplete="off" placeholder="Month" style="border-color: red;">
                    </cfif>
                        
                    <!--- Latest Day --->
                    <cfif TRIM(nLatestUseDay) IS "">
                        <cfset showBorder = 1>
                    <cfelse>
                        <cfset showBorder = 0> 
                    </cfif>
                        
                    <cfif showBorder EQ 0>
                        <cfinput id="nLatestUseDay" size="5" type="Text" validate="integer" name="nLatestUseDay_#nRawStateDataID#" value="#nLatestUseDay#" maxlength="25" autocomplete="off" placeholder="Day" message="Day must be an integer">
                    <cfelse>
                        <cfinput id="nLatestUseDay" size="5" type="Text" validate="integer" name="nLatestUseDay_#nRawStateDataID#" value="#nLatestUseDay#" maxlength="25" autocomplete="off" placeholder="Day" message="Day must be an integer" style="border-color: red;">
                    </cfif>
                        
                    <!--- Latest Year --->
                    <cfif TRIM(nLatestUseYear) IS "">
                        <cfset showBorder = 1>
                    <cfelse>
                        <cfset showBorder = 0>
                    </cfif>
                        
                    <cfif showBorder EQ 0>
                        <cfinput id="nLatestUseYear" size="5" type="Text" validate="integer" name="nLatestUseYear_#nRawStateDataID#" value="#nLatestUseYear#" maxlength="25" autocomplete="off" placeholder="Year" message="Year must be an integer">
                    <cfelse>
                        <cfinput id="nLatestUseYear" size="5" type="Text" validate="integer" name="nLatestUseYear_#nRawStateDataID#" value="#nLatestUseYear#" maxlength="25" autocomplete="off" placeholder="Year" message="Year must be an integer" style="border-color: red;">
                    </cfif>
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