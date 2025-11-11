<cfsilent>
	<cf_security version="1" adminOnly="0">

    <cfparam name="url.StateID" default="#session.admin.currentStateID#">
    <cfparam name="url.action" default="">
    <cfparam name="url.showOriginal" default="0">
        
    <cfset nextStateID = url.StateID + 1>
                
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

    <cfif hasAccess.RecordCount EQ 0 OR 1 EQ 2>
        <cflocation addtoken="No" url="/markingsadmin/dashboard/">
    </cfif>
        
    <cfif url.action IS "clear">
        <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
        UPDATE 	tblRawStateData
        SET 	txtWorkingData = NULL
        WHERE 	nRawStateDataID = #url.ID#
        </cfquery>

    <cfelseif url.action IS "flag">
        <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
        UPDATE 	tblRawStateData
        SET 	ynForReview = 1
        WHERE 	nRawStateDataID = #url.ID#
        </cfquery>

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
    </cfif>
        
    <cfinvoke component             =    "_components.stateMarkings" 
              method                =    "getList" 
              IncludeManuscripts    =    "0" 
              StateID               =    "#url.StateID#" 
              returnvariable        =    "markings">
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
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Viewed Remaining Data">Parse Steps</a></li>
                    <cfif nextStateID NEQ 56>
                        <li class="breadcrumb-item"><a href="?stateID=#nextStateID#">Next State</a></li>
                    </cfif>
					<li class="breadcrumb-item active" aria-current="page">#stateInfo.txtState# Markings</li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/view-working-data/?stateID=#url.stateID#&parseView=1&showOriginal=1">Show Original</a></li>
				</ol>
                </cfoutput>
			</nav>
		</div>
	</div>
</div>

<div class="container">
    <div class="row mt-4">
        <div class="col-lg-12">
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;font-size:.8em;">
            <thead>
                <th data-field="order" style="display: none;">Order</th>
                <th data-field="ID">ID</th>
                <!---<th data-field="PID">PID</th>--->
                <cfif url.showOriginal EQ 1>
                    <th data-field="RawData">Original Data</th>
                </cfif>
                <!---<th data-field="clear">clear</th>--->
                <th data-field="WorkingData">Working Data</th>
                <th data-field="Postmark">Postmark</th>
                <th data-field="DateSeen">DateSeen</th>
                <th data-field="Size">Size</th>
                <th data-field="Colors">Colors</th>
                <th data-field="Rates">Rates</th>
                <th data-field="Value">Value</th>           
                <th data-field="flagged">Flag</th>
                <th data-field="delete">Flag</th>
                <th data-field="notes">notes</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                <cfif TRIM(txtWorkingData) IS NOT ""> 
                    <tr>
                        <td style="display: none;">#nRawStateDataID_parent#</td>
                        <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#&showOriginal=#url.showOriginal#">#nRawStateDataID#</a></td>
                        <!---<td>#nRawStateDataID_parent#</td>--->
                        <cfif url.showOriginal EQ 1>
                            <td>#txtRawStateData#</td>
                        </cfif>
                        <!---<td><a href="?stateID=#url.stateID#&action=clear&ID=#nRawStateDataID#&showOriginal=#url.showOriginal#">clear</a></td>--->
                        <td>#txtWorkingData#</td>
                        
                        <td nowrap title="#txtRawStateData#">#txtTownPostmark#</td>
                        <td nowrap>#txtDatesSeen#</td>
                        <td nowrap>#txtSizes# (#nHeight#-#nWidth#)</td>
                        <td nowrap>#txtTownmarkColor#</td>
                        <td nowrap>#txtRates#</td>
                        <td nowrap>#txtValue#</td>
                        
                        <td><cfif ynForReview EQ 1>x</cfif></td>
                        <td><a href="?stateID=#url.stateID#&action=flag&ID=#nRawStateDataID#&showOriginal=#url.showOriginal#">flag</a></td>
                        <td><a href="?stateID=#url.stateID#&action=move2Notes&ID=#nRawStateDataID#&showOriginal=#url.showOriginal#">notes</a></td>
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