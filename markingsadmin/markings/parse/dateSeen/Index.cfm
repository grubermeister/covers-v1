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
        
    <cfif isDefined('form.btnSubmit')>
        <cfloop list="#form.nRawStateDataID#" index="adder">
            <cfquery name="qryUpdate" datasource="#request.worldcoversDSN#" maxrows="1">
            SELECT  nRawStateDataID, txtWorkingData, nStateID
            FROM    tblRawStateData
            WHERE 	nRawStateDataID = #adder#
            </cfquery> 
            
            <cfinvoke component         =    "_components.parseDateSeen" 
                      method            =    "getDateString" 
                      RawStateDataID    =    "#qryUpdate.nRawStateDataID#" 
                      RawStateData      =    "#qryUpdate.txtWorkingData#" 
                      UpdateData        =    "1"
                      returnvariable    =    "parsedInfo">
            </cfinvoke>
        </cfloop> 
        
        <cfinvoke component         =    "_components.parseMarkings" 
                  method            =    "clearExtraText" 
                  StateID           =    "#url.StateID#" 
                  returnvariable    =    "done">
        </cfinvoke> 
        
        <cflocation addtoken="No" url="/markingsadmin/markings/parse/dateseen/?stateID=#qryUpdate.nStateID#">
    </cfif>
        
    <cfif url.action IS "updateData">
        <cfloop query="markings">
            <cfif TRIM(txtDatesSeen) IS "">
                <cfinvoke component         =    "_components.parseDateSeen" 
                          method            =    "getDateString" 
                          RawStateDataID    =    "#nRawStateDataID#" 
                          RawStateData      =    "#txtWorkingData#" 
                          UpdateData        =    "1"
                          returnvariable    =    "parsedInfo">
                </cfinvoke>
            </cfif>
        </cfloop>
        
        <cfinvoke component         =    "_components.parseMarkings" 
                  method            =    "clearExtraText" 
                  StateID           =    "#url.StateID#" 
                  returnvariable    =    "done">
        </cfinvoke> 

        <cflocation addtoken="No" url="/markingsadmin/markings/parse/dateseen/?stateID=#url.stateID#&displayAction=updateData">
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Update TEMP Date Seen Field</title>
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
    function toggle(source) {
      checkboxes = document.getElementsByName('nRawStateDataID');
      for(var i=0, n=checkboxes.length;i<n;i++) {
        checkboxes[i].checked = source.checked;
      }
    }
    </script>
        
    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[2, "asc" ]], 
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
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">Update TEMP Date Seen Field</label>
				<ol class="breadcrumb">
                    <cfoutput>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Updated TEMP Date Field">Parse Steps</a></li>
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
            <p><input type="checkbox" onClick="toggle(this)" /> Select All</p>
            <cfform method="post" action="/markingsadmin/markings/parse/dateseen/?stateID=#url.stateID#">
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
            <thead>
                <th data-field="dataID">ID</th>
                <cfif local.showRawData EQ 1>
                    <th data-field="data">Original Data</th>
                </cfif>
                <th data-field="working">Working Data</th>
                <th data-field="parsed" nowrap>Parsed</th>
                <th data-field="value" nowrap>TEMP DateSeen</th>
                <th data-field="flagged">Flagged</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                    <cfif TRIM(txtWorkingData) IS NOT "" AND TRIM(txtDatesSeen) IS "">
                        <cfinvoke component         =    "_components.parseDateSeen" 
                                  method            =    "getDateString" 
                                  RawStateDataID    =    "#nRawStateDataID#" 
                                  RawStateData      =    "#txtWorkingData#" 
                                  UpdateData        =    "0"
                                  returnvariable    =    "parsedInfo">
                        </cfinvoke> 

                        <tr>
                            <td title="#txtRawStateData#"><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#nRawStateDataID#</a></td> 
                            <cfif local.showRawData EQ 1>
                                <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a></td> 
                            </cfif>
                            <td>#txtWorkingData#<br><em>#parsedInfo.NewValue#</em></td> 
                            <td nowrap>
                                <cfif TRIM(parsedInfo.returnedData) IS NOT "">
                                    <cfinput name="nRawStateDataID" value="#nRawStateDataID#" type="Checkbox"> #parsedInfo.returnedData#
                                </cfif>
                            </td> 
                            <td nowrap>#txtDatesSeen#</td>
                            <cfif ynForReview EQ 0> 
                                <td style="text-align:center;">#YesNoFormat(ynForReview)#</td>
                            <cfelse>
                                <td style="text-align:center;background-color: red; color:white;">#YesNoFormat(ynForReview)#</td>
                            </cfif>
                        </tr>
                    </cfif>
                </cfoutput>
            </tbody>
            </table> 
            <p><cfinput type="Submit" name="btnSubmit" value="Update"></p>
            </cfform>
        </div>    
    </div>
</div>

<cf_adminFooter version="1">

</body>
</html>