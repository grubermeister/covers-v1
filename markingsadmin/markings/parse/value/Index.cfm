<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">

    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
    <cfparam name="url.StateID" default="0">
    <cfparam name="local.updateData" default="0">

    <cfif url.StateID NEQ 0>
        <cfinvoke component         =    "_components.states" 
                  method            =    "getList" 
                  ActiveOnly        =    "0" 
                  StateID           =    "#url.StateID#" 
                  returnvariable    =    "qry">
        </cfinvoke>
        
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  StateID           =    "#url.StateID#" 
                  returnvariable    =    "markings">
        </cfinvoke>
    <cfelse>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>
        
    <cfif url.action IS "updateData">
        <cfloop query="markings">
            <cfif TRIM(txtValue) IS "">
                <cfinvoke component         =    "_components.parseValue" 
                          method            =    "parseData" 
                          RawStateDataID    =    "#nRawStateDataID#" 
                          RawStateData      =    "#txtWorkingData#" 
                          UpdateData        =    "1"
                          returnvariable    =    "parsedInfo">
                </cfinvoke>
            </cfif>
        </cfloop>
        
        <cfset session.LastParsedData = "Update Value">

        <cflocation addtoken="No" url="/markingsadmin/markings/parse/value/?stateID=#url.stateID#&displayAction=updateData">
    </cfif>
</cfsilent>

<!doctype html> 
<html lang="en">
<head>
    <title>Update Value</title>
    <cf_adminMetaData loadJQuery="1">
        
    <script language="JavaScript">
        function updateData(item_id) {
        //delete site confirm
            if (confirm("Are you sure you want to update this data?")) {
                location.replace('?stateID=<cfoutput>#url.stateID#</cfoutput>&action=updateData');
            };
        };
    </script>
        
    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[0, "asc" ]], 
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
                <label class="text-primary heading">Update Value - <span style="color:red;"><cfoutput>#qry.txtState#</cfoutput></span></label>
				<ol class="breadcrumb">
                    <cfoutput>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Marking Values">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">Update Value</li> 
                    <li class="breadcrumb-item"><a href="?stateID=#url.stateID#">Reload Page</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/view-working-data/?stateID=#url.stateID#&parseView=1">View Working Data</a></li>
                    <li class="breadcrumb-item  pull-right" aria-current="page"><a href="javascript: updateData('#url.stateID#')"><i class="fa fa-floppy-o" style="color:red;" title="Update data"></i></a></li>
                    </cfoutput>
				</ol>
			</nav>
		</div>
	</div>

    <div class="row">
		<div class="col-lg-12">
            <!--- View Markings --->
            <cfif url.displayAction IS "updateData">
                <div class="col-lg-12">
                    <div class="alert alert-success alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong>Data UPDATES</strong>
                    </div>
                </div>
            </cfif>

            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
            <thead>
                <th data-field="dataID">ID</th>
                <th data-field="data">Original Data</th>
                <th data-field="working">Working Data</th>
                <th data-field="parsed">Parsed</th>
                <th data-field="value">Value</th>
                <th data-field="flagged">Flagged</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                    <cfinvoke component         =    "_components.parseValue" 
                              method            =    "parseData" 
                              RawStateDataID    =    "#nRawStateDataID#" 
                              RawStateData      =    "#txtWorkingData#" 
                              UpdateData        =    "0"
                              returnvariable    =    "parsedInfo">
                    </cfinvoke>
                    
                    <tr>
                        <td>#nRawStateDataID#</td>
                        <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a></td> 
                        <td>#txtWorkingData#<br><em>#parsedInfo.NewValue#</em></td> 
                        <td>#parsedInfo.returnedData#</td> 
                        <td>#txtValue#</td>
                        <cfif ynForReview EQ 0> 
                            <td style="text-align:center;">#YesNoFormat(ynForReview)#</td>
                        <cfelse>
                            <td style="text-align:center;background-color: red; color:white;">#YesNoFormat(ynForReview)#</td>
                        </cfif>
                    </tr>
                </cfoutput>
            </tbody>
            </table> 
        </div>    
    </div>
</div>

<cf_adminFooter version="1">

</body>
</html>