<cfsilent>
	<cf_security version="1" adminOnly="0">

    <cfparam name="url.StateID" default="#session.admin.currentStateID#">
    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
        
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
        
    <cfif url.action IS "move2Rates">
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  StateID           =    "#url.StateID#" 
                  RawStateDataID    =    "#url.ID#"
                  returnvariable    =    "markingInfo">
        </cfinvoke>

        <cfif markingInfo.recordCount EQ 1>
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtRates = '#markingInfo.txtWorkingData#'
            WHERE 	nRawStateDataID = #url.ID#
            </cfquery>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = NULL
            WHERE 	nRawStateDataID = #url.ID#
            </cfquery>
        </cfif>

    <cfelseif url.action IS "move2Notes">
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  StateID           =    "#url.StateID#" 
                  RawStateDataID    =    "#url.ID#"
                  returnvariable    =    "markingInfo">
        </cfinvoke>

        <cfif markingInfo.recordCount EQ 1>
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtOther = '#markingInfo.txtWorkingData#'
            WHERE 	nRawStateDataID = #url.ID#
            </cfquery>

            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	txtWorkingData = NULL
            WHERE 	nRawStateDataID = #url.ID#
            </cfquery>
        </cfif>
        
    <cfelseif url.action IS "move2Sizes">
        <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#" maxrows="1">
        SELECT  nRawStateDataID, txtWorkingData, nStateID
        FROM    tblRawStateData
        WHERE 	nRawStateDataID = #url.ID#
        </cfquery> 
        
        <cfinvoke component         =    "_components.parseShapeSizes" 
                  method            =    "getValuesFromX" 
                  RawStateDataID    =    "#url.ID#" 
                  WorkingData       =    "#qryUpdate.txtWorkingData#" 
                  UpdateData        =    "0"
                  returnvariable    =    "parsedInfo"> 
        </cfinvoke>
        
        <cfif isNumeric(parsedInfo.width)>
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	nWidth = #parsedInfo.width#
            WHERE 	nRawStateDataID = #url.ID#
            </cfquery>
        </cfif>

        <cfif isNumeric(parsedInfo.height)>
            <cfquery name="qry" datasource="#request.worldcoversDSN#">
            UPDATE 	tblRawStateData
            SET 	nHeight = #parsedInfo.height#
            WHERE 	nRawStateDataID = #url.ID#
            </cfquery>
        </cfif>
        
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        UPDATE 	tblRawStateData
        SET 	txtWorkingData = NULL, 
                txtTownmarkShape = 'Straight line'
        WHERE 	nRawStateDataID = #url.ID#
        </cfquery>
        
        <cflocation addtoken="No" url="/markingsadmin/markings/parse/move-rates/?stateID=#qryUpdate.nStateID#">
    </cfif>
        
    <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              StateID           =    "#url.StateID#" 
              MaxRows           =    "9999"
              returnvariable    =    "markings">
    </cfinvoke>
        
    <cfif url.action IS "moveALL2Rates">
        <cfloop query="markings">
            <cfif TRIM(txtWorkingData) IS NOT ""> 
                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtRates = '#txtWorkingData#'
                WHERE 	nRawStateDataID = #nRawStateDataID#
                </cfquery>

                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                UPDATE 	tblRawStateData
                SET 	txtWorkingData = NULL
                WHERE 	nRawStateDataID = #nRawStateDataID#
                </cfquery>
            </cfif>
        </cfloop>
        
        <cflocation addtoken="No" url="/markingsadmin/markings/parse/move-rates/?stateID=#url.stateID#&displayAction=updateData">
    </cfif>                    
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
    <title><cfoutput>Move Rates</cfoutput></title> 

    <cf_adminMetaData loadJQuery="1">

    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[0, "asc" ]], 
            stateSave:      true,
            pageLength:     -1,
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
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <cfoutput>
                <label class="text-primary heading">Move Rates</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Move Rates">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">Move Rates</li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/move-rates/?stateID=#url.stateID#">Refresh</a></li>
                    <li class="breadcrumb-item"><a href="?stateID=#url.stateID#&action=moveALL2Rates">Move ALL to Rates</a></li>
				</ol>
                </cfoutput>
			</nav>
		</div>
	</div>
</div>

<div class="container">
    <div class="row mt-4">
        <div class="col-lg-12">
            <cfif url.displayAction IS "updateData">
                <div class="col-lg-12">
                    <div class="alert alert-success alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong>Data UPDATES</strong>
                    </div>
                </div>
            </cfif> 
            
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;font-size:.8em;">
            <thead>
                <th data-field="ID">ID</th>
                <th data-field="PID">PID</th>
                <th data-field="WorkingData">Working Data</th>
                <th data-field="sizeR">Size in Rate</th>
                <th data-field="size">update Size</th>
                <th data-field="clear">move 2 rate</th>
                <th data-field="rates">Rates</th>
                <th data-field="notes">move 2 notes</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                    <cfif TRIM(txtWorkingData) IS NOT ""> 
                        <cfif url.action IS "move2Sizes" AND url.ID EQ nRawStateDataID>
                            <cfinvoke component         =    "_components.parseShapeSizes" 
                                      method            =    "getValuesFromX" 
                                      RawStateDataID    =    "#nRawStateDataID#" 
                                      WorkingData       =    "#txtWorkingData#" 
                                      UpdateData        =    "0"
                                      returnvariable    =    "parsedInfo"> 
                            </cfinvoke>
                        </cfif>
                        
                        <tr title="#txtRawStateData#">
                            <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#nRawStateDataID#</a></td>
                            <td>#nRawStateDataID_parent#</td>
                            <td nowrap>#txtWorkingData#</td>
                            <td>
                                <cftry>
                                    <cfset local.ValueToRemove = "">
                                    <cfset local.newValue = txtWorkingData>
                                    <cfset local.newValue = Replace(local.newValue, ')', '', "ALL")>
                                    <cfset local.newValue = Replace(local.newValue, '(', '', "ALL")>

                                    <cfset local.EndPoint = FINDNOCASE(';', "#local.newValue#", 0)>

                                    <cfif isNumeric(local.EndPoint)>
                                        <cfset local.CharCount = local.EndPoint - 1>        
                                    </cfif>

                                    <cfset local.getWidth = MID(local.newValue, 1, local.CharCount)>

                                    <cfif isnumeric(local.getWidth)>
                                        <cfset local.ValueToRemove = local.getWidth & ';'>
                                        <cfset local.newValue = Replace(txtWorkingData, '#local.ValueToRemove#', '', "ALL")>

                                        <a href="?stateID=#url.stateID#&action=moveSizeInRate&ID=#nRawStateDataID#">(W,***)</a>
                                        #local.getWidth# - #local.newValue#
                                    </cfif>

                                    <cfcatch type="Any"> 
                                        error
                                    </cfcatch>
                                </cftry>
                                        
                                <cfif url.action IS "moveSizeInRate" AND url.ID EQ nRawStateDataID>
                                    <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                                    UPDATE 	tblRawStateData
                                    SET 	txtTownmarkShape = 'Straight line',
                                            nWidth = #local.getWidth#, 
                                            txtWorkingData = '#local.newValue#'
                                    WHERE 	nRawStateDataID = #nRawStateDataID#
                                    </cfquery>

                                    <span style="color:red;">updated</span>
                                </cfif> 
                            </td> 
                            <td>
                                <a href="?stateID=#url.stateID#&action=move2Sizes&ID=#nRawStateDataID#">(WxH) or (W)</a>
                                <cfif url.action IS "move2Sizes" AND url.ID EQ nRawStateDataID>
                                    <cfif isnumeric(parsedInfo.width)>#parsedInfo.width# x</cfif>
                                    <cfif isnumeric(parsedInfo.height)>#parsedInfo.height#</cfif>
                                </cfif>
                            </td> 
                            <td><a href="?stateID=#url.stateID#&action=move2Rates&ID=#nRawStateDataID#">rate</a></td>
                            <td nowrap>#txtRates#</td>
                            <td><a href="?stateID=#url.stateID#&action=move2Notes&ID=#nRawStateDataID#">notes</a></td>
                        </tr>
                    </cfif>
                </cfoutput>
             </tbody>
            </table>
            <p>&nbsp;</p>
        </div>
    </div>    
</div>

<cf_adminFooter version="1">

</body>
</html>