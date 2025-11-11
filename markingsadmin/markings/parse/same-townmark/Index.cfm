<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">

    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
    <cfparam name="url.StateID" default="0">
    <cfparam name="url.ID" default="0">
    <cfparam name="form.nRawStateDataID" default="">
    <cfparam name="local.updateData" default="0">
    <cfparam name="local.showPrevious" default="0">

    <cfset nextStateID = url.StateID + 1> 

    <cfif url.StateID NEQ 0>
        <cfinvoke component         =    "_components.states" 
                  method            =    "getList" 
                  ActiveOnly        =    "0" 
                  StateID           =    "#url.StateID#" 
                  returnvariable    =    "qry">
        </cfinvoke>
        
        <cfinvoke component             =    "_components.stateMarkings" 
                  method                =    "getList" 
                  StateID               =    "#url.StateID#" 
                  IncludeManuscripts    =    "0" 
                  returnvariable        =    "markings">
        </cfinvoke>
    <cfelse>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Update SAME Townmark</title>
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
            pageLength:     -1,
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
                <label class="text-primary heading">Update SAME Townmark - <span style="color:red;"><cfoutput>#qry.txtState#</cfoutput></span></label>
				<ol class="breadcrumb">
                    <cfoutput>
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Updated SAME Townmarks">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">Update SAME Townmark</li> 
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/same-townmark/?stateID=#url.stateID#">Refresh</a></li>
                    <!---  10/12/2022 using form now instead 
                    <li class="breadcrumb-item  pull-right" aria-current="page"><a href="javascript: updateData('#url.stateID#')"><i class="fa fa-floppy-o" style="color:red;" title="Update data"></i></a></li>
                    --->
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
            
            <cfform action="/markingsadmin/markings/parse/same-townmark/?stateID=#url.stateID#" method="post">
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
            <thead>
                <th data-field="dataID">ID</th>
                <th data-field="data">Original Data</th>
                <th data-field="working">Town Postmark</th>
                <cfif local.showPrevious EQ 1><th data-field="prev">Previous</th></cfif>
                <th data-field="parsed">New Townmark</th>
            </thead>
            <tbody>
                <cfset local.previousTownmark = "n/a">
                <cfset local.newTownmark = "">
                    
                <cfoutput query="markings">
                    <cfif TRIM(txtTownPostmark) IS "same" OR TRIM(txtTownPostmark) IS "*" OR TRIM(txtTownPostmark) IS "">
                        <cfset local.newTownmark = local.previousTownmark>
                            
                        <cfif url.action IS "updateData">
                            <cfinvoke component         =    "_components.parseTownmark" 
                                      method            =    "copySameName" 
                                      NewTownMark       =    "#local.newTownmark#"
                                      RawStateDataID    =    "#nRawStateDataID#">
                            </cfinvoke>
                         </cfif>
                    <cfelse>
                        <cfset local.newTownmark = txtTownPostmark>
                    </cfif>
                    <tr>
                        <td>#nRawStateDataID#</td> 
                        <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a></td>
                        <td>#txtTownPostmark#</td>
                        <cfif local.showPrevious EQ 1><td>#local.previousTownmark#</td></cfif>
                        <td>
                            <cfif TRIM(txtTownPostmark) IS "same" OR TRIM(txtTownPostmark) IS "*" OR TRIM(txtTownPostmark) IS "">
                                <cfinput name="nRawStateDataID" value="#nRawStateDataID#" type="Checkbox">  
                                #local.newTownmark#
                            </cfif>
                                
                            <cfif ListFindNoCase(form.nRawStateDataID,nRawStateDataID) NEQ 0>
                                <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#">
                                UPDATE 	tblRawStateData
                                SET 	txtTownPostmark = '#local.newTownmark#'
                                WHERE 	nRawStateDataID = #nRawStateDataID#
                                </cfquery> 
                                
                                <span style="color: red;">(updated)</span>
                            </cfif>
                        </td>
                    </tr>
                    
                    <cfif TRIM(txtTownPostmark) IS NOT "same">
                        <cfset local.previousTownmark = txtTownPostmark>
                    <cfelse>
                        <cfset local.previousTownmark = local.previousTownmark>
                    </cfif>
                </cfoutput>
            </tbody>
            </table> 
            <p><cfinput type="Submit" name="btnSubmit" value="Update"></p>
            </cfform>
            
            <cfif isDefined('form.btnSubmit')>
                <cflocation addtoken="No" url="/markingsadmin/markings/parse/same-townmark/?stateID=#url.stateID#">
            </cfif>
        </div>    
    </div>
</div>
                        
<cfif url.action IS "updateData">
    <cflocation addtoken="No" url="/markingsadmin/markings/parse/same-townmark/?stateID=#url.stateID#&displayAction=updateData">
</cfif>

<cf_adminFooter version="1">

</body>
</html>