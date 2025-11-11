<cfsilent>
	<cf_security version="1" adminOnly="0">
    <cfparam name="url.action" default="">
    <cfparam name="url.actionText" default="">
    <cfparam name="form.lastID" default="0">
    <cfparam name="url.FirstID" default="6339">
        
    <cfif form.lastID NEQ 0>
        <cfset url.FirstID = form.lastID + 1>
    </cfif>
        
    <cfif isDefined('form.fieldnames')>
        <cfloop index="thefield" list="#form.fieldnames#">
            <cfif thefield contains "TXTTOWNPOSTMARK_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTTOWNPOSTMARK_", "", "ALL")>
                <cfset TheTownPostmark = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTownPostmark = '#TRIM(TheTownPostmark)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
            <cfif thefield contains "TXTTOWN_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTTOWN_", "", "ALL")>
                <cfset TheTown = evaluate(thefield)>
                    
                <cfinvoke component   =    "_components.towns" 
                          method      =    "addIfNeeded" 
                          Town        =    "#TRIM(TheTown)#"
                          StateID     =    "#form.nStateID#">
                </cfinvoke>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTown = '#TRIM(TheTown)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
        </cfloop>
    </cfif>
        
    <cfquery name="markings" datasource="#request.worldcoversDSN#" maxrows="10">
    SELECT      nRawStateDataID, txtRawStateData, txtTownPostmark, txtTown, txtTerritory
    FROM        tblRawStateData
    WHERE 	    nRawStateDataID > #url.FirstID# 
    AND         nStateID = #session.admin.currentStateID#
    ORDER BY    nRawStateDataID, nRawStateDataID_parent
    </cfquery> 
        
    <cfinvoke component         =    "_components.towns" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              StateID           =    "#session.admin.currentStateID#"
              returnvariable    =    "towns">
    </cfinvoke>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Town Editing</title>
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
                    Town Editing
                    <cfif ParameterExists(form.FormAction)><span style="color:red;">saved</span></cfif>
                    <cfif url.ActionText IS "duped"><span style="color:red;">New Record</span></cfif>
                </label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <cfif session.admin.isAdmin EQ 1>
                        <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                        <li class="breadcrumb-item"><a href="/markingsadmin/settings/states/">States</a></li>
                    </cfif>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/states/markings/">Markings</a></li>
					<li class="breadcrumb-item active" aria-current="page">Town Editing</li> 
				</ol>
			</nav>
		</div>
	</div>
    
    <!--- Content --->
    <cfform method="post" action="/markingsadmin/settings/states/markings/town-edits/" enctype="multipart/form-data">
        <div class="row mt-4" style="border-bottom: 1px solid silver; padding-bottom: 2px;">
            <div class="col-lg-6"><strong>Original Data</strong></div>
            <div class="col-lg-3"><strong>Town Postmark</strong></div>
            <div class="col-lg-3"><strong>Town</strong></div>
        </div>
        <cfoutput query="markings">
            <div class="row" style="border-bottom: 1px solid silver; padding-bottom: 2px;">
                <div class="col-lg-6"><a href="">#txtRawStateData#</a></div>
                <div class="col-lg-3">
                    <cfinput name="TXTTOWNPOSTMARK_#nRawStateDataID#" value="#txtTownPostmark#" maxlength="50" class="form-control" type="Text">
                </div>
                <div class="col-lg-3">
                    <cfif TRIM(txtTown) IS "">
                        
                        <cfset tempValue = TRIM(REReplace("#txtTownPostmark#", "\b(\S)(\S*)\b", "\u\1\L\2", "all"))>
                        <cfset showBorder = 1>
                    <cfelse>
                        <cfset tempValue = txtTown>
                        <cfset showBorder = 0>
                    </cfif>
                    
                    <cfif showBorder EQ 0>
                        <cfinput id="txtTown" type="Text" name="txtTown_#nRawStateDataID#" value="#tempValue#" list="ItemList" maxlength="50" class="form-control" autocomplete="off">
                    <cfelse>
                        <cfinput style="border-color: red;" id="txtTown" type="Text" name="txtTown_#nRawStateDataID#" value="#tempValue#" list="ItemList" maxlength="50" class="form-control" autocomplete="off">
                    </cfif>
                        
                    <datalist id="ItemList">
                        <cfloop query="towns">
                            <option value="#towns.txtTown#">
                        </cfloop>
                    </datalist>    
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
                    
    <!--- 
    <cfif isDefined('form.fieldnames')>
        <cfloop index="thefield" list="#form.fieldnames#">
            <cfif thefield contains "TXTTOWNPOSTMARK_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTTOWNPOSTMARK_", "", "ALL")>
                <cfset TheTownPostmark = evaluate(thefield)>
                <cfoutput>#TheMarkingID# - #TheTownPostmark#<br></cfoutput>
            </cfif>
            <cfif thefield contains "TXTTOWN_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTTOWN_", "", "ALL")>
                <cfset TheTown = evaluate(thefield)>
                <cfoutput>#TheMarkingID# - #TheTown#<br></cfoutput>
            </cfif>
        </cfloop>
    </cfif>
    --->
</div>

<cf_adminFooter version="1">

</body>
</html>