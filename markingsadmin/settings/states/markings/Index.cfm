<cfsilent>
	<cf_security version="1" adminOnly="0">
        
    <cfscript>
    local.showWorkingData = 0;
    local.MaxRows = 10000;
    local.updateData = 0;
    local.showNewValue = 0;
    local.ClearWorkingData = 0;
    local.showPoints = 0; 
    local.showBeginPoint = 1; 
    local.showEndPoint = 1; 
    local.showCharCount = 1; 
    local.showValue = 1;
    local.editTownView = 0;
    local.WithImages = 2;
    param name="url.parseView" default="0";
    param name="url.townUpdateView" default="0";
    param name="url.townRatesView" default="0";
    param name="session.col.editTownView" default="0";
    param name="session.col.editRates" default="0";
    param name="url.action" default="";
    param name="url.ID" default="0";
    </cfscript>

    <cfif structKeyExists(url,'WithImages')>
        <cfset local.WithImages = url.WithImages>
    </cfif>
        
    <cfif !ParameterExists(session.col.Order)>
        <cfinvoke component         =    "_components.settings" 
                  method            =    "createColSession">
        </cfinvoke>
    </cfif>
        
    <cfif ParameterExists(url.resetCols)>
        <cfinvoke component             =    "_components.settings" 
                  method                =    "resetColSession">
        </cfinvoke>
        
        <cfscript>
        session.col.editTownView = 0;
        </cfscript>
    </cfif>
        
    <!--- Set Town Update View --->
    <cfif url.parseView EQ 1>
        <cfscript>
        form.colRawData = 1;
        form.colTownPostmark = 1;
        form.colWorkingData = 1;
        form.colOrder = 1;
        form.colIDs = 1;
        form.colEarliestDate = 1;
        form.colLatestDate = 1;
        form.colBackstamp = 1;
        form.colManuscript = 1;
        form.colFullWidth = 1;
        form.colUpdate = 1;
        </cfscript>
    </cfif>
        
    <!--- Set Rates View ---> 
    <cfif url.townRatesView EQ 1>
        <cfscript>
        session.col.editTownView = 1;
        form.colRawData = 1;
        form.colRateText = 1;
        form.colRateValue = 1;
        form.colOrder = 0;
        form.colIDs = 0;
        form.colUpdate = 1; 
        </cfscript>
    </cfif>
        
    <!--- Set Town Update View --->
    <cfif url.townUpdateView EQ 1>
        <cfscript>
        session.col.editTownView = 1;
        form.colRawData = 1;
        form.colTownPostmark = 1;
        form.colTown = 1;
        form.colOrder = 1;
        form.colIDs = 1;
        form.colUpdate = 1;
        </cfscript>
    </cfif>
        
    <cfif url.action IS "deleteMarking"> 
        <cfinvoke 	component		=	"_components.stateMarkings" 
                    method			=	"deleteData" 
                    RawStateDataID  =	"#url.ID#">
        </cfinvoke>
    </cfif>
        
    <cfif ParameterExists(form.colUpdate)>
        <cfinvoke component             =    "_components.settings" 
                  method                =    "updateColumns" 
                  argumentcollection    =    "#form#">
        </cfinvoke>
    </cfif>

    <cfparam name="session.showOriginalData" default="0">
        
    <cfif isDefined('url.showOriginalData')>
        <cfset session.showOriginalData = url.showOriginalData>
    </cfif> 
        
    <cfparam name="url.StateID" default="#session.admin.currentStateID#">
        
    <cfif url.StateID NEQ 0>
        <cfset session.admin.currentStateID = url.StateID>
    </cfif>
        
    <cfinvoke component         =    "_components.states" 
              method            =    "getList" 
              StateID           =    "#url.StateID#" 
              returnvariable    =    "stateInfo">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.users" 
              method            =    "hasStateAccess" 
              StateID           =    "#url.StateID#" 
              UserID            =    "#session.admin.ID#"
              returnvariable    =    "hasAccess">
    </cfinvoke>
        
    <cfif hasAccess.RecordCount EQ 0>
        <cflocation addtoken="No" url="/markingsadmin/dashboard/">
    </cfif>
        
    <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              StateID           =    "#url.StateID#" 
              WithImage         =    "#local.WithImages#" 
              MaxRows           =    "#local.MaxRows#"
              returnvariable    =    "markings">
    </cfinvoke>
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
    <title><cfoutput>#stateInfo.txtState# Markings</cfoutput></title> 

    <cf_adminMetaData loadJQuery="1">

    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[0, "asc" ]], 
            stateSave:      true,
            pageLength:     25,
            responsive:     true, 
            lengthMenu:     [[10, 25, 50, 100, 150, 200, -1], [10, 25, 50, 100, 150, 200, "All"]],
            scrollX:        true,
            scrollY:        true,
            scrollCollapse: false,
            bFilter:        true, // search form
            bPaginate:      true, // pagination
            bInfo:          true
        });
    } );
    </script>
    <script language="javascript"> 
    function toggleIt(showHideDiv, switchTextDiv) {
        var ele = document.getElementById(showHideDiv);
        var text = document.getElementById(switchTextDiv);
        if(ele.style.display == "block") {
            ele.style.display = "none";
            text.innerHTML = "more details";
        }
        else {
            ele.style.display = "block";
            text.innerHTML = "close details";
        }
    }
    </script>
    <script language="JavaScript">
    function toggle(source) {
      checkboxes = document.getElementsByName('nRawStateDataID');
      for(var i=0, n=checkboxes.length;i<n;i++) {
        checkboxes[i].checked = source.checked;
      }
    }
    </script>
    <script language="JavaScript">
        function deleteMarking(item_id) {
        //delete site confirm
            if (confirm("Are you sure you want to delete this Record?")) {
                location.replace('?action=deleteMarking&ID='+ item_id);
            };
        };
    </script>
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <cfoutput>
                <label class="text-primary heading">#stateInfo.txtState# Markings</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <cfif session.admin.isAdmin EQ 1>
                        <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                        <li class="breadcrumb-item"><a href="/markingsadmin/settings/states/">States</a></li>
                    </cfif>
					<li class="breadcrumb-item active" aria-current="page">#stateInfo.txtState# Markings</li>
                    
                    <li class="breadcrumb-item pull-right"><a href="details/" type="button" class="btn btn-danger btn-sm">Add New</a></li>
                    <cfif url.parseView EQ 1>
                        <li class="breadcrumb-item"><a href="/markingsadmin/settings/states/parse/?stateID=#url.stateID#">Parse</a></li>
                    </cfif>
                    <cfif session.col.editRates EQ 0>
                        <li class="breadcrumb-item pull-right"><a href="?townRatesView=1" type="button" class="btn btn-info btn-sm">Rates View</a></li>
                    <cfelse>
                        <li class="breadcrumb-item pull-right"><a href="?resetCols=1" type="button" class="btn btn-info btn-sm">Reset View</a></li>
                    </cfif>
                    <cfif session.col.editTownView EQ 0>
                        <li class="breadcrumb-item pull-right"><a href="javascript:toggleIt('myContent','myHeader');" type="button" class="btn btn-success btn-sm">Columns</a></li>
                        <li class="breadcrumb-item pull-right"><a href="?townUpdateView=1" type="button" class="btn btn-info btn-sm">Town View</a></li>
                    <cfelse>
                        <li class="breadcrumb-item pull-right"><a href="?resetCols=1" type="button" class="btn btn-info btn-sm">Reset View</a></li>
                    </cfif>
				</ol>
                </cfoutput>
			</nav>
		</div>
	</div>
</div>
    
<div class="container" id="myContent" style="display:none;"> 
    <cfform method="post" action="/markingsadmin/settings/states/markings/">
        <div class="row" style="margin:.5em 0 1em 0; padding-top:1em; padding-bottom:1em; background-color:whitesmoke; border: 1px solid grey;">
            <div class="col-lg-12">
                <div class="row">
                    <div class="col-lg-2">
                        <input name="colRawData" value="1" type="checkbox" <cfif session.col.RawData EQ 1>checked</cfif>> Raw Data
                    </div>
                    <div class="col-lg-2"> 
                        <input name="colOrder" value="1" type="checkbox" <cfif session.col.Order EQ 1>checked</cfif>> Order
                    </div>
                    <div class="col-lg-2">
                        <input name="colIDs" value="1" type="checkbox" <cfif session.col.IDs EQ 1>checked</cfif>> IDs
                    </div>
                    <div class="col-lg-2">
                        <input name="colTownPostmark" value="1" type="checkbox" <cfif session.col.TownPostmark EQ 1>checked</cfif>> Town Postmark
                    </div>
                    <div class="col-lg-2">
                        <input name="colTown" value="1" type="checkbox" <cfif session.col.Town EQ 1>checked</cfif>> Town
                    </div>
                    <div class="col-lg-2">
                        <input name="colTerritory" value="1" type="checkbox" <cfif session.col.Territory EQ 1>checked</cfif>> Territory
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-2">
                        <input name="colDateSeen" value="1" type="checkbox" <cfif session.col.DateSeen EQ 1>checked</cfif>> Date Seen
                    </div>
                    <div class="col-lg-2">
                        <input name="colEarliestDate" value="1" type="checkbox" <cfif session.col.EarliestDate EQ 1>checked</cfif>> Earliest Date
                    </div>
                    <div class="col-lg-2">
                        <input name="colLatestDate" value="1" type="checkbox" <cfif session.col.LatestDate EQ 1>checked</cfif>> Latest Date
                    </div>
                    <div class="col-lg-2">
                        <input name="colDateFormat" value="1" type="checkbox" <cfif session.col.DateFormat EQ 1>checked</cfif>> Date Format
                    </div>
                    <div class="col-lg-2">
                        <input name="colShape" value="1" type="checkbox" <cfif session.col.Shape EQ 1>checked</cfif>> Shape
                    </div>
                    <div class="col-lg-2">
                        <input name="colLettering" value="1" type="checkbox" <cfif session.col.Lettering EQ 1>checked</cfif>> Lettering
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-2">
                        <input name="colFraming" value="1" type="checkbox" <cfif session.col.Framing EQ 1>checked</cfif>> Framing
                    </div>
                    <div class="col-lg-2">
                        <input name="colRateLocation" value="1" type="checkbox" <cfif session.col.RateLocation EQ 1>checked</cfif>> Rate Location
                    </div>
                    <div class="col-lg-2">
                        <input name="colRateText" value="1" type="checkbox" <cfif session.col.RateText EQ 1>checked</cfif>> Rate Text
                    </div>
                    <div class="col-lg-2">
                        <input name="colRateValue" value="1" type="checkbox" <cfif session.col.RateValue EQ 1>checked</cfif>> Rate Value
                    </div>
                    <div class="col-lg-2">
                        <input name="colColor" value="1" type="checkbox" <cfif session.col.Color EQ 1>checked</cfif>> Color
                    </div>
                    <div class="col-lg-2">
                        <input name="colSize" value="1" type="checkbox" <cfif session.col.Size EQ 1>checked</cfif>> Size
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-2">
                        <input name="colManuscript" value="1" type="checkbox" <cfif session.col.Manuscript EQ 1>checked</cfif>> Manuscript
                    </div>
                    <div class="col-lg-2">
                        <input name="colBackstamp" value="1" type="checkbox" <cfif session.col.Backstamp EQ 1>checked</cfif>> Backstamp
                    </div>
                    <div class="col-lg-2">
                        <input name="colImages" value="1" type="checkbox" <cfif session.col.Images EQ 1>checked</cfif>> Images
                    </div>
                    <div class="col-lg-2">
                        <input name="colOtherChar" value="1" type="checkbox" <cfif session.col.OtherChar EQ 1>checked</cfif>> Other
                    </div>
                    <div class="col-lg-2">
                        <input name="colWorkingData" value="1" type="checkbox" <cfif session.col.WorkingData EQ 1>checked</cfif>> Working Data
                    </div>
                    <div class="col-lg-2">
                        <input name="colFullWidth" value="1" type="checkbox" <cfif session.col.FullWidth EQ 1>checked</cfif>> <strong>Page Full Width</strong>
                    </div>

                </div>
                <div class="row">
                    <div class="col-lg-12">
                        <a href="/markingsadmin/settings/states/markings/?resetCols" style="margin-left: 8px;" class="btn btn-danger btn-sm"><strong class="fa-lg text-white"> Reset </strong></a>
                        
                        <button type="submit" name="colUpdate" value="Save" class="btn btn-primary btn-sm"><span class="fa fa-check-circle"></span><strong class="fa-lg text-white"> Save </strong></button>
                    </div>

                </div>
            </div>
        </div>
    </cfform>
</div>

<div class="container">
    <div class="row mt-4">
        <div class="col-lg-12">
            Filter: 

            <cfif local.WithImages EQ 2>
                ALL | 
                <a href="?WithImages=1">With Image</a> | 
                <a href="?WithImages=0">Without Image</a>
            <cfelseif local.WithImages EQ 1>
                <a href="?WithImages=2">ALL</a> | 
                With Image | 
                <a href="?WithImages=0">Without Image</a>
            <cfelse>
                <a href="?WithImages=2">ALL</a> | 
                <a href="?WithImages=1">With Image</a> | 
                Without Image
            </cfif>
        </div>
    </div>
</div>             

<div <cfif session.col.FullWidth EQ 1>class="container-fluid"<cfelse>class="container"</cfif>>
    <div class="row mt-4">
        <div class="col-lg-12">
            <cfform action="/markingsadmin/settings/states/markings/" method="post">
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;font-size:.8em;">
            <thead>
                <th data-field="order" style="display: none;">Order</th>
                <cfif session.col.editTownView EQ 1>
                    <th data-field="selectColm"><input type="checkbox" onClick="toggle(this)" /></th>
                </cfif>
                <cfif session.col.RawData EQ 1>
                    <th data-field="RawData">Original Data</th>
                </cfif>
                <cfif session.col.WorkingData EQ 1>
                    <th data-field="WorkingData">Working Data</th>
                </cfif>
                <cfif session.col.TownPostmark EQ 1>
                    <th data-field="TownPostmark">TownPostmark</th>
                </cfif>
                <cfif session.col.Town EQ 1>
                    <th data-field="Town">Town</th>
                </cfif>
                <cfif session.col.Order EQ 1>
                    <th data-field="order" title="Parent ID">Order</th>
                <cfelse>
                    <th data-field="order" style="display: none;">Order</th>
                </cfif>
                <cfif session.col.IDs EQ 1>
                    <th data-field="DataID">ID</th>
                    <th data-field="ParentID" class="text-center">Dup</th>
                </cfif>
                <cfif session.col.Territory EQ 1>
                    <th data-field="Territory">Territory</th>
                </cfif>
                <cfif session.col.DateSeen EQ 1>
                    <th data-field="DateSeen">DateSeen</th>
                </cfif>
                <cfif session.col.EarliestDate EQ 1>
                    <th data-field="EarliestDate">Earliest Date</th>
                </cfif>
                <cfif session.col.LatestDate EQ 1>
                    <th data-field="LatestDate">Latest Date</th>
                </cfif>
                <cfif session.col.DateFormat EQ 1>
                    <th data-field="DateFormat">Date Format</th>
                </cfif>
                <cfif session.col.Shape EQ 1>
                    <th data-field="Shape">Shape</th>
                </cfif>
                <cfif session.col.Lettering EQ 1>
                    <th data-field="Lettering">Lettering</th>
                </cfif>
                    
                <cfif session.col.Framing EQ 1>
                    <th data-field="Framing">Framing</th>
                </cfif>
                <cfif session.col.RateLocation EQ 1>
                    <th data-field="RateLocation">Rate Location</th>
                </cfif>
                <cfif session.col.RateText EQ 1>
                    <th data-field="RateText">Rate Text</th>
                </cfif>
                <cfif session.col.RateValue EQ 1>
                    <!--- <th data-field="RateValue">Rate Value</th> --->
                    <th data-field="RateValue">Rates</th>
                </cfif>
                    
                <cfif session.col.Backstamp EQ 1>
                    <th data-field="Backstamp">Back</th>
                </cfif>
                <cfif session.col.Manuscript EQ 1>
                    <th data-field="Manuscript">Ms.</th>
                </cfif>
                <cfif session.col.Color EQ 1>
                    <th data-field="Color">Color(s)</th>
                </cfif>
                <cfif session.col.Size EQ 1>
                    <th data-field="Size">Size</th>
                </cfif>
                <cfif session.col.OtherChar EQ 1>
                    <th data-field="Other">Other Characteristics</th>
                </cfif>
                <cfif session.col.Images EQ 1>
                    <th data-field="Images">Images</th>
                </cfif>
                <th data-field="Delete" class="no-sort"></th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                <tr>
                    <td style="display: none;">#nRawStateDataID_parent#</td>
                    <cfif session.col.editTownView EQ 1>
                        <td>
                            <cfinput name="nRawStateDataID" value="#nRawStateDataID#" type="Checkbox" required="Yes" message="No marking selected">
                        </td>
                    </cfif>
                    <cfif session.col.RawData EQ 1>
                        <td><a href="details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a></td>
                    </cfif>
                   <cfif session.col.WorkingData EQ 1>
                        <td nowrap>#txtWorkingData#</td>
                    </cfif>
                    <cfif session.col.TownPostmark EQ 1>
                        <td nowrap>
                            <a href="details/?RawStateDataID=#nRawStateDataID#">#txtTownPostmark#</a>
                        </td>
                    </cfif>
                    <cfif session.col.Town EQ 1>
                        <td nowrap>
                            <cfif txtTown IS NOT "">
                                <a href="town-edits/?FirstID=#nRawStateDataID#">#txtTown#</a>
                            <cfelse>
                                <a href="town-edits/?FirstID=#nRawStateDataID#">[edit]</a>
                            </cfif>
                        </td>
                    </cfif>
                    <cfif session.col.Order EQ 1>
                        <td title="Parent ID">#nRawStateDataID_parent#</td>
                    <cfelse>
                        <td title="Parent ID" style="display: none;">#nRawStateDataID_parent#</td>
                    </cfif>
                    <cfif session.col.IDs EQ 1>
                        <td><a href="details/?RawStateDataID=#nRawStateDataID#">#nRawStateDataID#</a></td>
                        <td class="text-center"><cfif nRawStateDataID_parent NEQ nRawStateDataID><a href="details/?RawStateDataID=#nRawStateDataID_parent#">#nRawStateDataID_parent#</a></cfif></td>
                    </cfif>
                    <cfif session.col.Territory EQ 1>
                        <td nowrap>#txtTerritory#</td>    
                    </cfif>
                    <cfif session.col.DateSeen EQ 1>
                        <td nowrap>
                            <cfif TRIM(txtLatestUseYear) IS NOT "">
                                #txtLatestUseMonth#
                                <cfif isNumeric(nLatestUseDay)>#nLatestUseDay#, </cfif>
                                #txtLatestUseYear#
                            <cfelseif TRIM(txtEarliestUseYear) IS NOT "">
                                #txtEarliestUseMonth#
                                <cfif isNumeric(nEarliestUseDay)>#nEarliestUseDay#, </cfif>
                                #txtEarliestUseYear#
                            <cfelse>
                                #txtDatesSeen#
                            </cfif>
                            <!--- #txtDatesSeen# --->
                        </td>
                    </cfif>
                        
                    <cfif session.col.EarliestDate EQ 1> 
                        <td nowrap>
                            <!---#ynEarliestKnownDate#--->
                            <cfif txtEarliestUseMonth IS NOT "">#txtEarliestUseMonth# </cfif>
                            <cfif nEarliestUseDay IS NOT "">#nEarliestUseDay#, </cfif>
                            <cfif txtEarliestUseYear IS NOT "">#txtEarliestUseYear# </cfif>
                        </td>
                    </cfif>
                    <cfif session.col.LatestDate EQ 1>
                        <td nowrap>
                            <!---#ynLatestKnownDate#--->
                            <cfif txtLatestUseMonth IS NOT "">#txtLatestUseMonth# </cfif>
                            <cfif nLatestUseDay IS NOT "">#nLatestUseDay#,  </cfif>
                            <cfif txtLatestUseYear IS NOT "">#txtLatestUseYear#</cfif>
                        </td>
                    </cfif>
                    <cfif session.col.DateFormat EQ 1>
                        <td nowrap>#txtTownmarkDateFormat#</td>
                    </cfif>
                    <cfif session.col.Shape EQ 1>
                        <td nowrap>#txtTownmarkShape#</td>
                    </cfif>
                    <cfif session.col.Lettering EQ 1>
                        <td nowrap>#txtTownmarkLettering#</td>
                    </cfif>
                        
                    <cfif session.col.Framing EQ 1>
                        <td nowrap>#txtTownmarkFraming#</td>
                    </cfif>
                    <cfif session.col.RateLocation EQ 1>
                        <td nowrap>#txtTownmarkRateLocation#</td>
                    </cfif>
                    <cfif session.col.RateText EQ 1>
                        <td nowrap>#txtTownmarkRateText#</td>
                    </cfif>
                    <cfif session.col.RateValue EQ 1>
                        <!--<td nowrap>
                             #txtValue#
                            #txtTownmarkRateValue#
                         </td> ---> 
                        <td nowrap>
                            #txtRates#
                        </td>
                    </cfif>
                        
                    <cfif session.col.Backstamp EQ 1>
                        <td nowrap>
                            <cfif ynBackstamp EQ 1>Yes</cfif>
                        </td>
                    </cfif>
                    <cfif session.col.Manuscript EQ 1>
                        <td nowrap>
                            <cfif ynManuscript EQ 1 OR ynManuscriptTownmarks EQ 1>Yes</cfif>
                        </td>
                    </cfif>
                    <cfif session.col.Color EQ 1>
                        <td nowrap><!---#txtTownmarkColor#--->#txtColors#</td>
                    </cfif>
                    <cfif session.col.Size EQ 1>
                        <td nowrap>
                            <cfif nHeight IS NOT "">
                                #nHeight#h
                            </cfif>
                            <cfif nWidth IS NOT "">
                                #nWidth#w
                            </cfif>
                        </td>
                    </cfif>
                    <cfif session.col.OtherChar EQ 1>
                        <td>#txtOther#</td>
                    </cfif>
                    <cfif session.col.Images EQ 1>
                        <td nowrap>
                            <cfinvoke component         =    "_components.townmarkImages" 
                                      method            =    "getCount" 
                                      RawStateDataID    =    "#nRawStateDataID#" 
                                      returnvariable    =    "imageCount">
                            </cfinvoke>

                            
                            <cfif imageCount EQ 0>
                                
                                <a href="images/?ID=#nRawStateDataID#"><i class="fa fa-picture-o" aria-hidden="true" title="Image Admin"></i></a>
                            <cfelse>
                                <!--- 
                                <cfquery name="qry1" datasource="#request.worldcoversDSN#" maxrows="1">
                                SELECT      txtFilename
                                FROM        tblTownmarkImages
                                WHERE 	    nRawStateDataID = #nRawStateDataID#
                                </cfquery> 
                                
                                <cfquery name="qryU" datasource="#request.worldcoversDSN#">
                                UPDATE 	tblRawStateData
                                SET 	txtDefaultImage = '#qry1.txtFilename#'
                                WHERE 	nRawStateDataID = #nRawStateDataID#
                                </cfquery>
                                --->
                                
                                <a href="images/?ID=#nRawStateDataID#"><i class="fa fa-picture-o" aria-hidden="true" title="Image Admin"></i> #imageCount#</a>
                            </cfif>
                            <!--- 
                            <cfif txtDefaultImage IS NOT "">
                                <a href="/_images/markings/#txtDefaultImage#" target="_blank"><i class="fa fa-picture-o" aria-hidden="true" title="View Image 1"></i></a>
                            </cfif>
                            --->
                        </td>
                    </cfif>
                    <td style="text-align: center;">
                        <a href="javascript: deleteMarking('#nRawStateDataID#')"><i class="fa fa-trash" style="color:red;" title="DELETE: #txtTownPostmark#" aria-hidden="true"></i></a>
                    </td>
                </tr>
                </cfoutput>
             </tbody>
            </table>
                    
            <!---            
            <cfinvoke component         =    "_components.towns" 
                      method            =    "getList" 
                      ActiveOnly        =    "1" 
                      StateID           =    "#session.admin.currentStateID#"
                      returnvariable    =    "towns">
            </cfinvoke>
            
            <div class="row mb-2">
                <div class="col-lg-4 fieldName"></div>
                <div class="col-lg-4 fieldValue">
                    Town:
                    <cfinput id="txtTown" type="Text" name="txtTown" list="ItemList" maxlength="50" class="form-control" autocomplete="off" required="yes" message="Please enter town name">
                    <datalist id="ItemList">
                        <cfoutput query="towns">
                            <option value="#towns.txtTown#">
                        </cfoutput>
                    </datalist>
                    <cfinput type="Submit" name="btnChangeTown" value="Update Town Values">
                </div>
                <div class="col-lg-4">&nbsp;</div>
            </div>
            --->
                    
            </cfform>
            <p>&nbsp;</p>
            <p>&nbsp;</p>
        </div>
    </div>    
</div>

<cf_adminFooter version="1">

</body>
</html>