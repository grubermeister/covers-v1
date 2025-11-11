<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">

    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
    <cfparam name="url.StateID" default="0">
    <cfparam name="local.updateData" default="0">
    <cfparam name="local.showRawData" default="0">

    <cfif url.StateID NEQ 0>
        <cfinvoke component         =    "_components.states" 
                  method            =    "getList" 
                  ActiveOnly        =    "0" 
                  StateID           =    "#url.StateID#" 
                  returnvariable    =    "qry">
        </cfinvoke>
        
        <cfinvoke component             =    "_components.stateMarkings" 
                  method                =    "getList" 
                  IncludeManuscripts    =    "0" 
                  StateID               =    "#url.StateID#" 
                  returnvariable        =    "markings">
        </cfinvoke>
    <cfelse>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Split Year Ranges (i.e. 1843-56)</title>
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
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">Split Year Ranges (i.e. 1843-56)</label>
				<ol class="breadcrumb">
                    <cfoutput>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Split Year Ranges">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">Update Date Seen Field</li> 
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
                <th data-field="working">Date Seen</th>
                <th data-field="newEY" nowrap>New EY</th>
                <th data-field="newLY" nowrap>New LY</th>
                <th data-field="currentEY" nowrap>Earliest Year</th>
                <th data-field="currentLY" nowrap>Latest Year</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                    <cfif txtDatesSeen IS NOT "">
                        <cfset local.newVAR = "">
                        <cfset local.NewEY = "">
                        <cfset local.NewLY = "">
                        <cfset local.showOnList = 0>
                        
                        <cfif txtDatesSeen CONTAINS "c">
                            <cfset local.newVAR = ReReplace(txtDatesSeen, 'c', '', "ALL")>
                            <cfset local.NewEY = local.newVAR - 5>
                            <cfset local.NewLY = local.newVAR + 5>
                            <cfset local.showOnList = 1>
                        <cfelseif txtDatesSeen CONTAINS "s">
                            <cfset local.newVAR = ReReplace(txtDatesSeen, 's', '', "ALL")>
                            <cfset local.newVAR = Left(local.newVAR, 3)>
                            <cfset local.NewEY = local.newVAR & '0'>
                            <cfset local.NewLY = local.newVAR & '9'>
                            <cfset local.showOnList = 1>
                        <cfelseif txtDatesSeen CONTAINS "-">
                            <cfset local.NewEY = Left(txtDatesSeen, 4)>
                            <cfset local.newVAR = Left(txtDatesSeen, 2)>
                            <cfset local.NewLY = local.newVAR & Right(txtDatesSeen,2)>
                            <cfset local.showOnList = 1>
                        <cfelse>
                            <cfset local.showOnList = 0>
                        </cfif>
                        
                        <cfif local.showOnList EQ 1>
                            <cfif url.action IS "updateData">
                                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                                UPDATE 	tblRawStateData
                                SET 	nEarliestUseYear = #local.NewEY#,
                                        nLatestUseYear = #local.NewLY#,
                                        txtDatesSeen = NULL
                                WHERE 	nRawStateDataID = #nRawStateDataID#
                                </cfquery> 
                            </cfif>
                            
                            <tr title="#txtRawStateData#">
                                <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#nRawStateDataID#</a></td> 
                                <td>#txtDatesSeen#</td> 
                                <td nowrap>#local.NewEY#</td> 
                                <td nowrap>#local.NewLY#</td> 
                                <td nowrap>#nEarliestUseYear#</td>
                                <td nowrap>#nLatestUseYear#</td>
                            </tr>
                        </cfif>
                    </cfif>
                </cfoutput>

                <cfif url.action IS "updateData">
                    <cflocation addtoken="No" url="/markingsadmin/markings/parse/splityearranges/?stateID=#url.stateID#&displayAction=updateData">
                </cfif>
            </tbody>
            </table> 
        </div>    
    </div>
</div>

<cf_adminFooter version="1">

</body>
</html>