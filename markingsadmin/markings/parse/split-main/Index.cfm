<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">
        
    <cfif session.admin.ID EQ 1 OR session.admin.ID EQ 3>
        <!--- ok --->
    <cfelse>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>
        
    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
    <cfparam name="local.errors" default="">
    <cfparam name="local.TownPostmark" default="">
    <cfparam name="local.DatesSeen" default="">
    <cfparam name="local.Sizes" default="">
    <cfparam name="local.Rates" default="">
    <cfparam name="local.Colors" default="">
    <cfparam name="local.Other" default="">
    <cfparam name="local.Value" default="">
    <cfparam name="session.RestCount" default="0">
    <cfparam name="session.CompletedCount" default="0">
    <cfparam name="url.ResetCount" default="0">
    <cfparam name="url.ResetTotal" default="0">
    <cfparam name="url.AddToRestCount" default="0">
    <cfparam name="url.RestCountText" default="0">
    <cfparam name="form.ExtraCityInfo" default="0">
        
    <cfif url.ResetCount EQ 1>
        <cfset session.RestCount = 0>
    </cfif>
            
    <cfif url.ResetTotal EQ 1>
        <cfset session.CompletedCount = 0>
    </cfif>
        
    <cfif url.AddToRestCount EQ 1>
        <cfset session.RestCount = session.RestCount + 1>
        <cfset session.CompletedCount = session.CompletedCount + 1>
    </cfif>
        
    <cfif StructKeyExists(form, 'nRawStateDataID')> 
        <cfif form.FormAction IS "Parse Record">
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtRawStateDataTemp = <cfqueryparam value="#TRIM(form.txtRawStateDataTemp)#" cfsqltype="CF_SQL_VARCHAR">
            WHERE 	nRawStateDataID = #form.nRawStateDataID#
            </cfquery>
        <cfelseif form.FormAction IS "SaveAndNext">
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtPostmark = <cfqueryparam value="#TRIM(form.txtPostmark)#" cfsqltype="CF_SQL_VARCHAR">,
                    txtDatesSeen = <cfqueryparam value="#TRIM(form.txtDatesSeen)#" cfsqltype="CF_SQL_VARCHAR">,
                    txtSizes = <cfqueryparam value="#TRIM(form.txtSizes)#" cfsqltype="CF_SQL_VARCHAR">,
                    txtRatesText = <cfqueryparam value="#TRIM(form.txtRatesText)#" cfsqltype="CF_SQL_VARCHAR">,
                    txtColors = <cfqueryparam value="#TRIM(form.txtColors)#" cfsqltype="CF_SQL_VARCHAR">,
                    txtOther  = <cfqueryparam value="#TRIM(form.txtOther)#" cfsqltype="CF_SQL_VARCHAR">, 
                    ynProcessed = 1
            WHERE 	nRawStateDataID = #form.nRawStateDataID#
            </cfquery>
            
            <cfif session.RestCount LT 100>
                <cflocation addtoken="No" url="/markingsadmin/markings/parse/split-main/">
            <cfelse>
                <cflocation addtoken="No" url="/markingsadmin/markings/parse/split-main/?RestCountText=1&ResetCount=1">
            </cfif>
        </cfif>
    </cfif>
        
    <cfquery name="getOne" datasource="#request.worldcoversDSN#" maxrows="1">
    SELECT      nRawStateDataID, txtRawStateData, txtRawStateDataTemp, txtWorkingData, 
                txtTownPostmark, txtTownmarkColor, txtOther, txtRatesText, 
                txtPostmark, txtDatesSeen, txtSizes, txtRates, txtColors, 
                ynProcessed
    FROM        tblRawStateData
    WHERE 	    ynDeleted = 0
    AND         ynManuscriptTownmarks = 0
    <cfif StructKeyExists(form, 'nRawStateDataID')> 
        AND     nRawStateDataID = #form.nRawStateDataID#
    <cfelse>
        AND     ynProcessed = 0
    </cfif>
    AND         nStateID = #session.admin.currentStateID#
    ORDER BY    nRawStateDataID
    </cfquery> 
        
    <cfif getOne.recordCount EQ 0>
        <cflocation addtoken="No" url="/markingsadmin/markings/parse/?done">
    </cfif>
        
    <cfquery name="remaining" datasource="#request.worldcoversDSN#">
    SELECT      COUNT(nRawStateDataID) AS theCount
    FROM        tblRawStateData
    WHERE 	    ynDeleted = 0
    AND         ynProcessed = 0
    AND         ynManuscriptTownmarks = 0
    AND         nStateID = #session.admin.currentStateID#
    </cfquery> 
        
    <cfquery name="totalRemaining" datasource="#request.worldcoversDSN#">
    SELECT      COUNT(r.nRawStateDataID) AS theCount
    FROM        tblRawStateData r, tblStates s
    WHERE 	    r.nStateID = s.nStateID
    AND         r.ynDeleted = 0
    AND         r.ynProcessed = 0
    AND         r.ynManuscriptTownmarks = 0
    </cfquery> 
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Split Main Data</title>
    <cf_adminMetaData loadJQuery="1">
    <style>
        .valignText {padding-top:.5em;}
    </style>
    <script>
        function setTextToCurrentPos() {
            var curPos = document.getElementById("txtRawStateDataTemp").selectionStart;
            console.log(curPos);
            let x = $("#txtRawStateDataTemp").val();
            let text_to_insert = $("#insert").val();
            $("#txtRawStateDataTemp").val(x.slice(0, curPos) + ';' + x.slice(curPos));
        }
    </script>
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">Split Main Data</label>
				<ol class="breadcrumb">
                    <cfoutput>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">Split Main Data</li> 
                    <li class="breadcrumb-item" aria-current="page"><a href="/markingsadmin/markings/list/?stateID=#session.admin.currentStateID#&view=default">View Markings</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/split-main/?resettotal=1">Reset Total: #session.CompletedCount#</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/split-main/?resetcount=1">Reset Count: #session.RestCount#</a></li>
                    </cfoutput>
				</ol>
			</nav>
		</div>
	</div>

	<div class="row mt-4">
        <div class="col-lg-12">
            <h1 align="center">Postmarks (Dates Seen; Shape; Rate; Color) Notes</h1>
        </div>
    </div>
    <div class="row">
        <div class="col-lg-12">&nbsp;</div>
    </div>
    <div class="row">
        <div class="col-lg-6">
            <cfoutput query="getOne">#txtRawStateData#</cfoutput>
        </div>
        <div class="col-lg-3">
            <cfoutput>
                Completed: #session.CompletedCount#
            </cfoutput>
        </div>
        <div class="col-lg-3">
            <cfoutput>
                Remaining: #NumberFormat(remaining.theCount,'9,999')# - #NumberFormat(totalRemaining.theCount,'9,999')#
            </cfoutput>
        </div>
    </div>
    <div class="row">
        <div class="col-lg-12">&nbsp;</div>
    </div>
    <div class="row">
        <div class="col-lg-12">
            <cfif url.RestCountText EQ 1>
                <h1 align="center" style="color:red; font-size: 2em;">Break Time</h1>
            </cfif>
            
            <!--- Get One --->
            <cfform method="POST" action="/markingsadmin/markings/parse/split-main/?AddToRestCount=0">
                <fieldset class="scheduler-border">
                    <div class="control-group">
                        <cfoutput>
                        <div class="row mb-2">
                            <div class="col-lg-3 fieldName" title="#getOne.nRawStateDataID#">
                                txtRawStateDataTemp: 
                                <a href="/markingsadmin/markings/details/?RawStateDataID=#getOne.nRawStateDataID#" target="_blank"><i class="fa fa-external-link" aria-hidden="true"></i></a>
                            </div>
                            <div class="col-lg-8 fieldValue">
                                <cfset local.NewValue = getOne.txtRawStateDataTemp>
                                    
                                <cfif !StructKeyExists(form, 'nRawStateDataID')> 
                                    <!--- only run if form not already submitted --->
                                    <cfif isNumeric(Right(getOne.txtRawStateDataTemp,1))>
                                        <cfinvoke component         =    "_components.parseValue" 
                                                  method            =    "parseData" 
                                                  RawStateDataID    =    "#getOne.nRawStateDataID#" 
                                                  RawStateData      =    "#getOne.txtRawStateDataTemp#" 
                                                  UpdateData        =    "0"
                                                  returnvariable    =    "RawData">
                                        </cfinvoke>

                                        <cfif TRIM(RawData.NewValue) IS NOT "">
                                            <cfset local.NewValue = RawData.NewValue>
                                        </cfif>
                                    </cfif>

                                    <cfif FindNoCase('(E)', local.NewValue)>
                                        <cfset local.NewValue = Replace(local.NewValue, '(E)', '(E);', "one")>
                                    <cfelseif FindNoCase('(L)', local.NewValue)>
                                        <cfset local.NewValue = Replace(local.NewValue, '(L)', '(L);', "one")>
                                    <cfelseif FindNoCase(')(', local.NewValue)>
                                        <cfset local.NewValue = Replace(local.NewValue, ')(', ');(', "one")>
                                    <cfelse>
                                        <cfset local.NewValue = Replace(local.NewValue, '(', ';(', "one")>
                                        <cfset local.NewValue = Replace(local.NewValue, ';;(', ';(', "all")>
                                    </cfif>
                                </cfif>
                                        
                                <cfset local.CountSemiColons = ListLen(local.NewValue, ';', 1)>

                                <cfif local.CountSemiColons EQ 4>
                                    <cfif FindNoCase(';Black', local.NewValue) NEQ 0>
                                        <cfset local.NewValue = Replace(local.NewValue, ';Black', ';;Black', "all")>
                                    <cfelseif FindNoCase(';Blue', local.NewValue) NEQ 0>
                                        <cfset local.NewValue = Replace(local.NewValue, ';Blue', ';;Blue', "all")>
                                    <cfelseif FindNoCase(';Red', local.NewValue) NEQ 0>
                                        <cfset local.NewValue = Replace(local.NewValue, ';Red', ';;Red', "all")>
                                    </cfif>
                                </cfif>
                                    
                                <cfset local.CountSemiColons = ListLen(local.NewValue, ';', 1)>
                                        
                                <cfinput onclick="setTextToCurrentPos()" autocomplete="off" id="txtRawStateDataTemp" type="Text" name="txtRawStateDataTemp" value="#TRIM(local.NewValue)#" maxlength="250" class="form-control">
                            </div>
                        </div>
                        </cfoutput>
                    </div>
                </fieldset> 

                
                                
                <div class="row mb-2">
                    <div class="col-lg-4 fieldName">&nbsp;</div>  
                    <div class="col-lg-8 fieldValue">
                        <cfinput type="hidden" name="nRawStateDataID" value="#getOne.nRawStateDataID#">
                        <cfif local.CountSemiColons LT 5> 
                            <cfinput type="Submit" name="FormAction" value="Parse Record">
                        <cfelse>
                            <cfinput type="Submit" name="FormAction" value="Parse Record" style="background-color:lightgreen;color;white;">
                        </cfif>
                        <!---
                        <input name="ExtraCityInfo" value="1" type="checkbox" <cfif form.ExtraCityInfo EQ 1>checked</cfif>> extra
                        --->
                    </div>
                </div>
            </cfform>
        </div>
    </div>

    <!--- Parse Data ---> 
    <cfif StructKeyExists(form, 'nRawStateDataID')> 
        <div class="row mt-4">
            <div class="col-lg-12">
                <cfparam name="local.TownPostmark" default="">
                <cfparam name="local.DatesSeen" default="">
                <cfparam name="local.Sizes" default="">
                <cfparam name="local.Rates" default="">
                <cfparam name="local.Colors" default="">
                <cfparam name="local.Other" default="">
                <!--- Check if 3 semicolons (txtRawStateDataTemp) --->
                <cfset local.CountSemiColons = ListLen(getOne.txtRawStateDataTemp, ';', 1)>
                
                <cfif local.CountSemiColons LT 5>
                    <p style="color:red;font-weight:bold;">ERROR: Only <cfoutput>#local.CountSemiColons#</cfoutput> 
                    Semicolons. Needs to be at least 5.</p>
                <cfelse>
                    <!--- Get Dates Seen (txtPostmark) --->
                    <cfset local.TownPostmark = ListGetAt(getOne.txtRawStateDataTemp, 1, ';', 1)>
                    
                    <!--- Get Dates Seen (txtDatesSeen) --->
                    <cfset local.DatesSeen = ListGetAt(getOne.txtRawStateDataTemp, 2, ';', 1)>
                    <cfset local.DatesSeen = Replace(local.DatesSeen, '(', '', "ALL")>
                    <cfset local.DatesSeen = Replace(local.DatesSeen, ')', '', "ALL")>
                    <cfset local.DatesSeen = Replace(local.DatesSeen, '--', '', "ALL")>

                    <!--- Get Shape (txtSizes) --->
                    <cfset local.Sizes = ListGetAt(getOne.txtRawStateDataTemp, 3, ';', 1)>
                    <cfset local.Sizes = Replace(local.Sizes, '(', '', "ALL")>
                    <cfset local.Sizes = Replace(local.Sizes, ')', '', "ALL")>

                    <!--- Get Rate (txtRates) --->
                    <cfset local.Rates = ListGetAt(getOne.txtRawStateDataTemp, 4, ';', 1)>
                    <cfset local.Rates = Replace(local.Rates, '(', '', "ALL")>
                    <cfset local.Rates = Replace(local.Rates, ')', '', "ALL")>

                    <!--- Get Colors (txtColors) --->
                    <cfset local.Colors = ListGetAt(getOne.txtRawStateDataTemp, 5, ';', 1)>
                    <cfset local.Colors = Replace(local.Colors, '(', '', "ALL")>
                    <cfset local.Colors = Replace(local.Colors, ')', '', "ALL")>

                    <!--- Get Notes (txtOther) --->
                    <cftry>
                        <cfset local.Other = ListGetAt(getOne.txtRawStateDataTemp, 6, ';', 1)>
                        <cfset local.Other = Replace(local.Other, '(', '', "ALL")>
                        <cfset local.Other = Replace(local.Other, ')', '', "ALL")>
                        <cfset local.Other = Replace(local.Other, '--', '', "ALL")>
                           
                        <cfcatch type="Any">
                            <!--- no note --->
                            <cfset local.Other = "">
                        </cfcatch>
                    </cftry>
                            
                    <!--- Get Value (txtOther) --->
                    <cftry>
                        <cfset local.Value = ListGetAt(getOne.txtRawStateDataTemp, 7, ';', 1)>
                           
                        <cfcatch type="Any">
                            <!--- no note --->
                            <cfset local.Value = "">
                        </cfcatch>
                    </cftry>

                    <!--- display any errors --->
                    <cfoutput>
                    #local.errors#
                    </cfoutput>

                    <cfform method="POST" action="/markingsadmin/markings/parse/split-main/?AddToRestCount=1">
                        <fieldset class="scheduler-border">
                            <cfoutput>
                            <div class="row mb-2">
                                <div class="col-lg-4 fieldName">&nbsp;</div>  
                                <div class="col-lg-2 fieldValue">
                                    <cfoutput>
                                    <cfinput type="hidden" name="ynProcessed" value="1">
                                    <cfinput type="hidden" name="nRawStateDataID" value="#getOne.nRawStateDataID#">
                                    <button type="submit" name="FormAction" value="SaveAndNext" class="btn btn-primary btn-sm"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> Save & Next </strong></button>
                                    </cfoutput>
                                </div>
                            </div>
                            <div class="control-group" style="background-color:whitesmoke; margin-top: .5em;">
                                <div class="row mb-2">
                                    <!--- 
                                    <div class="col-lg-2 fieldName valignText" title="txtTownPostmark">&nbsp;<strong>txtTownPostmark</strong></div>
                                    <div class="col-lg-3 fieldValue valignText">#getOne.txtTownPostmark#</div>
                                    --->
                                    <div class="col-lg-4 fieldName valignText" title="txtPostmark" style="text-align: right;"><strong>txtPostmark</strong></div>
                                    <div class="col-lg-3 fieldValue">
                                        <cfinput id="txtPostmark" type="Text" name="txtPostmark" autocomplete="off" value="#local.TownPostmark#" maxlength="250" class="form-control">
                                    </div>
                                    <div class="col-lg-5"></div>
                                </div>
                            </div>

                            <div class="control-group" style="background-color:white; margin-top: .5em;">
                                <div class="row mb-2">
                                    <!--- 
                                    <div class="col-lg-2 fieldName valignText" title="txtDatesSeen">&nbsp;<strong>txtDatesSeen</strong></div>
                                    <div class="col-lg-3 fieldValue valignText">#getOne.txtDatesSeen#</div>
                                    --->
                                    <div class="col-lg-4 fieldName valignText" title="txtDatesSeen" style="text-align: right;"><strong>txtDatesSeen</strong></div>
                                    <div class="col-lg-3 fieldValue">
                                        <cfinput id="txtDatesSeen" style="border-color:red;" type="Text" autocomplete="off" name="txtDatesSeen" value="#local.DatesSeen#" maxlength="250" class="form-control">
                                    </div>
                                    <div class="col-lg-5"></div>
                                </div>
                            </div>

                            <div class="control-group" style="background-color:whitesmoke; margin-top: .5em;">
                                <div class="row mb-2">
                                    <!--- 
                                    <div class="col-lg-2 fieldName valignText" title="txtSizes">&nbsp;<strong>txtSizes</strong></div>
                                    <div class="col-lg-3 fieldValue valignText">#getOne.txtSizes#</div>
                                    --->
                                    <div class="col-lg-4 fieldName valignText" title="txtSizes" style="text-align: right;"><strong>txtSizes (Ms;YD;NOR)</strong></div>
                                    <div class="col-lg-3 fieldValue">
                                        <cfinput id="txtSizes" type="Text" name="txtSizes" autocomplete="off" value="#local.Sizes#" maxlength="250" class="form-control">
                                    </div>
                                    <div class="col-lg-5"></div>
                                </div>
                            </div>

                            <div class="control-group" style="background-color:white; margin-top: .5em;">
                                <div class="row mb-2">
                                    <!--- 
                                    <div class="col-lg-2 fieldName valignText" title="txtRates">&nbsp;<strong>txtRates</strong></div>
                                    <div class="col-lg-3 fieldValue valignText">#getOne.txtRates#</div>
                                    --->
                                    <div class="col-lg-4 fieldName valignText" title="txtRates" style="text-align: right;"><strong>txtRatesText (WAY)</strong></div>
                                    <div class="col-lg-3 fieldValue">
                                        <cfinput id="txtRatesText" type="Text" name="txtRatesText" autocomplete="off" value="#local.Rates#" maxlength="250" class="form-control">
                                    </div>
                                    <div class="col-lg-5"></div>
                                </div>
                            </div>

                            <div class="control-group" style="background-color:whitesmoke; margin-top: .5em;">
                                <div class="row mb-2">
                                    <!--- 
                                    <div class="col-lg-2 fieldName valignText" title="txtColors">&nbsp;<strong>txtTownmarkColors</strong></div>
                                    <div class="col-lg-3 fieldValue valignText">#getOne.txtTownmarkColor#</div>
                                    --->
                                    <div class="col-lg-4 fieldName valignText" title="txtColors" style="text-align: right;"><strong>txtColors</strong></div>
                                    <div class="col-lg-3 fieldValue">
                                        <cfinput style="border-color:red;" id="txtColors" type="Text" autocomplete="off" name="txtColors" value="#local.Colors#" maxlength="250" class="form-control">
                                    </div>
                                    <div class="col-lg-5"></div>
                                </div>
                            </div>

                            <div class="control-group" style="background-color:white; margin-top: .5em;">
                                <div class="row mb-2">
                                    <!--- 
                                    <div class="col-lg-2 fieldName valignText" title="txtOther">&nbsp;<strong>txtOther</strong></div>
                                    <div class="col-lg-3 fieldValue valignText">#getOne.txtOther#</div>
                                    --->
                                    <div class="col-lg-4 fieldName valignText" title="txtOther" style="text-align: right;"><strong>txtOther</strong></div>
                                    <div class="col-lg-3 fieldValue">
                                        <cfinput id="txtOther" type="Text" name="txtOther" autocomplete="off" value="#local.Other#" maxlength="250" class="form-control">
                                    </div>
                                    <div class="col-lg-5"></div>
                                </div>
                            </div>
                            </cfoutput>
                        </fieldset> 
                    </cfform>
                </cfif>
            </div>
        </div>
    </cfif>
</div>

<cf_adminFooter version="1">

</body>
</html>