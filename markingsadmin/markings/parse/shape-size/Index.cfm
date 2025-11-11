<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">

    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
    <cfparam name="url.StateID" default="0">
    <cfparam name="local.updateData" default="0">
    <cfparam name="local.showNewData" default="1"> 
    <cfparam name="url.showOriginal" default="0">
    <cfparam name="url.ID" default="0">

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
        
    <cfif url.action IS "updateData">
        <cfif url.ID NEQ 0>
            <cfinvoke component             =    "_components.stateMarkings" 
                      method                =    "getList" 
                      IncludeManuscripts    =    "0" 
                      StateID               =    "#url.StateID#" 
                      RawStateDataID        =    "#url.ID#"
                      returnvariable        =    "markingsInfo">
            </cfinvoke>
            
            <cfinvoke component         =    "_components.parseShape" 
                      method            =    "updateShapeSize" 
                      RawStateDataID    =    "#url.ID#" 
                      WorkingData       =    "#markingsInfo.txtWorkingData#" 
                      TownmarkShape     =    "#markingsInfo.txtTownmarkShape#" 
                      UpdateData        =    "1"
                      returnvariable    =    "parsedInfo"> 
            </cfinvoke>
        <cfelse>
            <cfloop query="markings">
                <cfif TRIM(txtWorkingData) IS NOT "" AND txtTownmarkShape IS NOT "">
                    <cfif !isNumeric(nWidth) AND !isNumeric(nHeight)>
                        <cfinvoke component         =    "_components.parseShape" 
                                  method            =    "updateShapeSize" 
                                  RawStateDataID    =    "#nRawStateDataID#" 
                                  WorkingData       =    "#txtWorkingData#" 
                                  TownmarkShape     =    "#txtTownmarkShape#" 
                                  UpdateData        =    "1"
                                  returnvariable    =    "parsedInfo"> 
                        </cfinvoke>
                    </cfif>
                </cfif>
            </cfloop>
        </cfif>
        
        <cfinvoke component         =    "_components.parseMarkings" 
                  method            =    "clearExtraText" 
                  StateID           =    "#url.StateID#" 
                  returnvariable    =    "done">
        </cfinvoke> 

        <cflocation addtoken="No" url="/markingsadmin/markings/parse/shape-size/?stateID=#url.stateID#&displayAction=updateData">
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Update Size</title>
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
                <label class="text-primary heading">Update Size</label>
				<ol class="breadcrumb">
                    <cfoutput>
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Updated Shape Sizes">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">Update Size</li> 
                    <li class="breadcrumb-item  pull-right" aria-current="page"><a href="javascript: updateData('#url.stateID#')"><i class="fa fa-floppy-o" style="color:red;" title="Update data"></i></a></li>
                    </cfoutput>
				</ol>
			</nav>
		</div>
	</div>

    <div class="row">
		<div class="col-lg-12">
            <p>Check for "error", "hh", "ww" before updating</p>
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
                <th data-field="working">Working Data</th>
                <th data-field="Shape">Shape</th>
                <th data-field="parsed">Parsed</th>
                <th data-field="info">Info</th>
                <th data-field="value">Size</th> 
                <th data-field="flagged" style="text-align: center;">Flagged</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                    <cfif TRIM(txtWorkingData) IS NOT "" AND txtTownmarkShape IS NOT "">
                        <cfif !isNumeric(nWidth) AND !isNumeric(nHeight)>
                            <cfinvoke component         =    "_components.parseShape" 
                                      method            =    "updateShapeSize" 
                                      RawStateDataID    =    "#nRawStateDataID#" 
                                      WorkingData       =    "#txtWorkingData#" 
                                      TownmarkShape     =    "#txtTownmarkShape#" 
                                      UpdateData        =    "0"
                                      returnvariable    =    "parsedInfo"> 
                            </cfinvoke>

                            <tr title="#txtRawStateData#">
                                <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#nRawStateDataID#</a></td>
                                <td title="#txtRawStateData#">
                                    #txtWorkingData#<br><em>#parsedInfo.NewValue#</em>
                                    <!--- #parsedInfo.NewShapeValue# (shape text) --->
                                </td>
                                <td>#txtTownmarkShape#</td>
                                <td nowrap>
                                    <cfif isNumeric(parsedInfo.width)>#parsedInfo.width#(w)<br></cfif>
                                    <cfif isNumeric(parsedInfo.height)>#parsedInfo.height#(h)<br></cfif> 

                                    <a href="?stateID=#url.stateID#&ID=#nRawStateDataID#&action=updateData"><i class="fa fa-floppy-o" style="color:red;" title="Update record"></i></a>
                                </td>
                                <td></td>
                                <td nowrap>
                                    <cfif isNumeric(nWidth)>#nWidth#(w)</cfif>
                                    <cfif isNumeric(nWidth) AND isNumeric(nHeight)> x </cfif>
                                    <cfif isNumeric(nHeight)>#nHeight#(h)</cfif>
                                </td>
                                <cfif ynForReview EQ 0> 
                                    <td style="text-align:center;">#YesNoFormat(ynForReview)#</td>
                                <cfelse>
                                    <td style="text-align:center;background-color: red; color:white;">#YesNoFormat(ynForReview)#</td>
                                </cfif> 
                            </tr>
                        </cfif>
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