<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">

    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
    <cfparam name="url.StateID" default="0">
    <cfparam name="local.updateData" default="0">
        
    <cfset nextStateID = url.StateID + 1> 
        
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
        
        <cfset local.rawData = "#qry.memManuscriptHTML#">
        <cfset local.foocount = ListLen(local.rawData, '|')>
    <cfelse>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>
        
    <cfif url.action IS "updateData">
        <cfloop list="#local.rawData#" delimiters="#CHR(13)#" index="adder">
            <cfinvoke component         =    "_components.loadManuscripts" 
                      method            =    "parseData" 
                      RawStateData      =    "#adder#" 
                      returnvariable    =    "parsedInfo">
            </cfinvoke>

            <cfquery name="qInsert" datasource="#request.worldcoversDSN#">  
            INSERT INTO tblRawStateData (nStateID, txtRawStateData, txtTownPostmark, txtDatesSeen, txtValue, ynManuscriptTownmarks)
            VALUES (#url.StateID#, '#adder#', '#parsedInfo.returnedTown#', '#parsedInfo.returnedYears#', '#parsedInfo.returnedValue#',1)
            </cfquery> 
        </cfloop> 

        <cflocation addtoken="No" url="/markingsadmin/markings/parse/load-manuscripts/?stateID=#url.stateID#&displayAction=updateData">
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Load Manuscripts</title>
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
                <label class="text-primary heading">Load Manuscripts</label>
				<ol class="breadcrumb">
                    <cfoutput>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">Load Manuscripts</li> 
                    <cfif nextStateID NEQ 56>
                        <li class="breadcrumb-item"><a href="?stateID=#nextStateID#">Next State</a></li>
                    </cfif>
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
                <th data-field="data">Data</th>
                <th data-field="data">Town</th>
                <th data-field="data">Year</th>
                <th data-field="data">Value</th>
            </thead>
            <tbody>
                <cfloop list="#local.rawData#" delimiters="#CHR(13)#" index="adder"> 
                    <cfinvoke component         =    "_components.loadManuscripts" 
                              method            =    "parseData" 
                              RawStateData      =    "#adder#" 
                              returnvariable    =    "parsedInfo"> 
                    </cfinvoke>
                    
                    <cfoutput>
                    <tr>
                        <td>#adder#</td>
                        <td>#parsedInfo.returnedTown#</td>
                        <td>#parsedInfo.returnedYears#</td>
                        <td>#parsedInfo.returnedValue#</td>
                    </tr> 
                    </cfoutput>
                </cfloop>
            </tbody> 
            </table> 
        </div>    
    </div>
</div>

<cf_adminFooter version="1">

</body>
</html>