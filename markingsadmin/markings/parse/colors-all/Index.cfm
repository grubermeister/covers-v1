<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">

    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
    <cfparam name="url.StateID" default="0">
    <cfparam name="local.updateData" default="0">
    <cfparam name="local.showNewData" default="0">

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
        
    <cfinvoke component         =    "_components.townmarkColors" 
              method            =    "getList" 
              ActiveOnly        =    "1" 
              OrderBy           =    "CombosFirst"
              returnvariable    =    "colors">
    </cfinvoke>

    <cfset local.qryListOfColors = ValueList(colors.txtTownmarkColor)>
        
    <cfif url.action IS "updateData">
        <cfloop query="markings">
            <cfinvoke component         =    "_components.parseColors" 
                      method            =    "getListColors" 
                      RawStateDataID    =    "#nRawStateDataID#" 
                      RawStateData      =    "#txtWorkingData#" 
                      ListOfColor       =    "#local.qryListOfColors#"
                      UpdateData        =    "1"
                      returnvariable    =    "parsedInfo">
            </cfinvoke>
        </cfloop>
        
        <cfinvoke component         =    "_components.parseMarkings" 
                  method            =    "clearExtraText" 
                  StateID           =    "#url.StateID#" 
                  returnvariable    =    "done">
        </cfinvoke> 

        <cflocation addtoken="No" url="/markingsadmin/markings/parse/colors-all/?stateID=#url.stateID#&displayAction=updateData">
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Load All Colors into txtColors</title>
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
                <label class="text-primary heading">Load All Colors</label>
				<ol class="breadcrumb">
                    <cfoutput>
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Updated Colors">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">Load All Colors</li> 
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
                <th data-field="value">All Color</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                    <cfinvoke component         =    "_components.parseColors" 
                              method            =    "getListColors" 
                              RawStateDataID    =    "#nRawStateDataID#" 
                              RawStateData      =    "#txtWorkingData#" 
                              ListOfColor       =    "#local.qryListOfColors#"
                              UpdateData        =    "0"
                              returnvariable    =    "parsedInfo">
                    </cfinvoke>
                    <cfif txtWorkingData IS NOT "">
                        <tr title="#txtRawStateData#">
                            <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#nRawStateDataID#</a></td> 
                            <td>#txtRawStateData#</td>
                            <td>#txtWorkingData#<br><em>#parsedInfo.NewValue#</em></td> 
                            <td>#parsedInfo.returnedData#</td>
                            <td>#txtTownmarkColor#</td>
                        </tr> 
                    </cfif>
                </cfoutput>
            </tbody>
            </table> 
        </div>    
    </div>
</div>

<cf_adminFooter version="1">

</body>
</html>