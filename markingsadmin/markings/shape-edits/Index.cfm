<cfsilent>
	<cf_security version="1" adminOnly="0">

    <cfparam name="form.lastID" default="0">
    <cfparam name="url.FirstID" default="0">
    <cfset showBorder = 0>
        
    <cfif isDefined('form.fieldnames')> 
        <cfloop index="thefield" list="#form.fieldnames#">
            <!--- 
            <cfif thefield contains "TXTWORKINGDATA_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTWORKINGDATA_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = '#TRIM(TheValue)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
            --->
                      
            <!--- Easliest Month (txtTownmarkShape) --->
            <cfif thefield contains "TXTTOWNMARKSHAPE_">
                <cfset TheMarkingID = ReReplace(thefield, "TXTTOWNMARKSHAPE_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtTownmarkShape = '#TRIM(TheValue)#'
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
                   
            <!--- Width (nWidth) --->
            <cfif thefield contains "NWIDTH_">
                <cfset TheMarkingID = ReReplace(thefield, "NWIDTH_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>
                    
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                <cfif isNumeric(TheValue)>
                SET 	nWidth = #TheValue#
                <cfelse>
                SET 	nWidth = NULL
                </cfif>
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
                    
            <!--- Height (nHeight) --->
            <cfif thefield contains "NHEIGHT_">
                <cfset TheMarkingID = ReReplace(thefield, "NHEIGHT_", "", "ALL")>
                <cfset TheValue = evaluate(thefield)>

                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                <cfif isNumeric(TheValue)>
                SET 	nHeight = #TheValue#
                <cfelse>
                SET 	nHeight = NULL
                </cfif>
                WHERE   nRawStateDataID = #TheMarkingID#
                </cfquery>
            </cfif>
        </cfloop>
    </cfif>

    <cfinvoke component         =    "_components.townmarkShapes" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              returnvariable    =    "qryTownmarkShapes">
    </cfinvoke>
                    
    <cfquery name="markings" datasource="#request.worldcoversDSN#" maxrows="20">
    SELECT      nRawStateDataID, txtRawStateData, txtWorkingData, txtSizes, 
                txtTownmarkShape, nHeight, nWidth, 
                txtTownmarkLettering, txtTownmarkFraming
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
    <title>Shapes Editing</title>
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
                    Shape Editing
                    <cfif ParameterExists(form.FormAction)><span style="color:red;">saved</span></cfif>
                </label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/list/">Markings</a></li>
					<li class="breadcrumb-item active" aria-current="page">Shape Editing</li> 
				</ol>
			</nav>
		</div>
	</div>

    <!--- Content --->
    <cfform method="post" action="/markingsadmin/markings/shape-edits/">
        <div class="row mt-4" style="border-bottom: 1px solid silver; padding-bottom: 2px;">
            <div class="col-lg-4"><strong>Original Data</strong></div>
            <div class="col-lg-3"><strong>Working Data (temp)</strong></div>
            <div class="col-lg-3"><strong>Shape</strong></div>
            <div class="col-lg-1"><strong>Width</strong></div>
            <div class="col-lg-1"><strong>Height</strong></div>
        </div>
        <cfoutput query="markings">
            <div class="row" style="border-bottom: 1px solid silver; padding-bottom: 2px;">
                <div class="col-lg-4"><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a></div>
                <div class="col-lg-3">
                    <cfinput disabled name="TXTSIZES_#nRawStateDataID#" value="#txtSizes#" maxlength="50" class="form-control" type="Text">
                </div>
                <div class="col-lg-3">
                    <cfset thisShape = txtTownmarkShape>
                    <select name="txtTownmarkShape_#nRawStateDataID#" class="form-control">
                        <option value="n/a" <cfif thisShape IS "" OR thisShape IS "n/a"> selected</cfif>>n/a</option>
                        <cfloop query="qryTownmarkShapes">
                            <option value="#txtTownmarkShape#" <cfif thisShape IS txtTownmarkShape> selected</cfif>>#txtTownmarkShape#</option>
                        </cfloop>
                    </select> 
                </div>
                <div class="col-lg-1">
                    <!--- Width --->
                    <cfif TRIM(nWidth) IS "">
                        <cfset showBorder = 1>
                    <cfelse>
                        <cfset showBorder = 0>
                    </cfif>
                        
                    <cfif showBorder EQ 0>
                        <cfinput id="nWidth" size="5" type="Text" name="nWidth_#nRawStateDataID#" value="#nWidth#" maxlength="25" autocomplete="off">
                    <cfelse>
                        <cfinput id="nWidth" size="5" type="Text" name="nWidth_#nRawStateDataID#" value="#nWidth#" maxlength="25" autocomplete="off" style="border-color: red;">
                    </cfif>
                </div>
                <div class="col-lg-1">
                    <!--- Height --->
                    <cfif TRIM(nHeight) IS "">
                        <cfset showBorder = 1>
                    <cfelse>
                        <cfset showBorder = 0>
                    </cfif>
                        
                    <cfif showBorder EQ 0>
                        <cfinput id="nHeight" size="5" type="Text" name="nHeight_#nRawStateDataID#" value="#nHeight#" maxlength="25" autocomplete="off">
                    <cfelse>
                        <cfinput id="nHeight" size="5" type="Text" name="nHeight_#nRawStateDataID#" value="#nHeight#" maxlength="25" autocomplete="off" style="border-color: red;">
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