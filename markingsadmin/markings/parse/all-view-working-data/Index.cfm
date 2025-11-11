<cfsilent>
	<cf_security version="1" adminOnly="0">

    <cfparam name="url.action" default="">
    <cfparam name="url.showOriginal" default="0">
    <cfparam name="url.dateView" default="0">
        
    <cfset local.dateView = 0>
        
    <cfif isNumeric(url.dateView)>
        <cfset local.dateView = url.dateView>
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
              method                =    "getListALLexceptCT" 
              IncludeManuscripts    =    "0" 
              returnvariable        =    "ALLmarkings">
    </cfinvoke>
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
    <title><cfoutput>ALL State Markings</cfoutput></title> 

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
                <label class="text-primary heading">ALL State Markings</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Viewed Working Data">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">ALL State Markings</li>
                    <cfif local.dateView EQ 0>
                        <li class="breadcrumb-item"><a href="?dateView=1">Date View</a></li>
                    <cfelse>
                         <li class="breadcrumb-item"><a href="?dateView=0">Normal View</a></li>
                    </cfif>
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
                <cfif url.showOriginal EQ 1>
                    <th data-field="RawData">Original Data</th>
                </cfif>
                <th data-field="State">State</th>
                <th data-field="WorkingData">Working Data</th>
                <cfif local.dateView EQ 1>
                    <th data-field="Early">Early</th>
                    <th data-field="Last">Last</th>
                    <th data-field="Seen">Seen</th>
                    <th data-field="delete">Flag</th>
                    <th data-field="notes">notes</th>
                <cfelse>
                    <th data-field="Postmark">Postmark</th>
                    <th data-field="Size">Size</th>
                    <th data-field="Colors">Colors</th>
                    <th data-field="Rates">Rates</th>
                    <th data-field="delete">Flag</th>
                    <th data-field="notes">notes</th>
                </cfif>
            </thead>
            <tbody>
                <cfoutput query="ALLmarkings">
                <cfif TRIM(txtWorkingData) IS NOT ""> 
                    <tr>
                        <td style="display: none;">#nRawStateDataID_parent#</td>
                        <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#&showOriginal=#url.showOriginal#">#nRawStateDataID#</a></td>
                        <cfif url.showOriginal EQ 1>
                            <td>#txtRawStateData#</td>
                        </cfif>
                        <td>#txtState#</td>
                        <td title="#txtRawStateData#">#txtWorkingData#</td>
                        <cfif local.dateView EQ 1>
                            <td nowrap>#txtEarliestUseYear# - #nEarliestUseYear#</td>
                            <td nowrap>#txtLatestUseYear# - #nLatestUseYear#</td>
                            <td nowrap>#txtDatesSeen#</td>
                            <td>-</td>
                            <td>-</td>
                        <cfelse>
                            <td nowrap>#txtTownPostmark#</td>
                            <td nowrap>#txtSizes# (#nHeight#-#nWidth#)</td>
                            <td nowrap>#txtTownmarkColor#</td>
                            <td nowrap>#txtRates#</td>
                            <td><a href="?action=flag&ID=#nRawStateDataID#&showOriginal=#url.showOriginal#">flag</a></td>
                            <td><a href="?action=move2Notes&ID=#nRawStateDataID#&showOriginal=#url.showOriginal#">notes</a></td>
                        </cfif>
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