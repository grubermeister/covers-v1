<cfsilent>
	<cf_security version="1" adminOnly="1">
        
    <cfscript>
    local.MaxRows = 1000;
    local.RawStateData = 0;
    url.StateID = 46;
    </cfscript>
        
    <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              StateID           =    "#url.StateID#" 
              MaxRows           =    "#local.MaxRows#"
              returnvariable    =    "markings">
    </cfinvoke>
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<title>Assign: Townmark Date Formats</title> 
    <cf_adminMetaData loadJQuery="1">

    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[0, "desc" ]], 
            stateSave:      false,
            pageLength:     25,
            responsive:     true, 
            lengthMenu:     [[10, 25, 50, 100, 150, 200, -1], [10, 25, 50, 100, 150, 200, "All"]],
            scrollX:        true,
            scrollY:        true,
            scrollCollapse: false,
            bFilter:        true, // search form
            bPaginate:      true, // pagination
            bInfo:          false
        });
    } );
    </script>
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">Assign: Townmark Date Formats</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/townmark-date-formats/">Townmark Date Formats</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Assign</li> 
				</ol>
			</nav>
		</div>
	</div>
</div>
<div class="container">
    <div class="row mt-4">
        <div class="col-lg-12">
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
            <thead>
                <cfif local.RawStateData EQ 1><th data-field="color">RawStateData</th></cfif>
                <th>DateSeen</th>
                <th style="text-align: center;">EKD</th>
                <th>EuDay</th>
                <th>EuMonth</th>
                <th>EuYear</th>
                <th style="text-align: center;">LKD</th>
                <th>LuDay</th>
                <th>LuMonth</th>
                <th>LuYear</th>
                <th>DateFormat</th>
                <th data-field="active" style="text-align: center;">RegEx</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                <tr>
                    <cfif local.RawStateData EQ 1><td>#txtRawStateData#</td></cfif>
                    <td title="#txtRawStateData#">#txtDatesSeen#</td>
                    <td style="text-align: center;">#ynEarliestKnownDate#</td>
                    <td>#nEarliestUseDay#</td>
                    <td>#txtEarliestUseMonth#</td>
                    <td>#txtEarliestUseYear#</td>
                    <td style="text-align: center;">#ynLatestKnownDate#</td>
                    <td>#nLatestUseDay#</td>
                    <td>#txtLatestUseMonth#</td>
                    <td>#txtLatestUseYear#</td>
                    <td>#txtTownmarkDateFormat#</td>
                    <td style="text-align: center;">-</td>
                </tr>
                </cfoutput>
             </tbody>
            </table>
        </div>
    </div>
    <div class="row mt-4">

    </div>
</div>

<cf_adminFooter version="1">

</body>
</html>