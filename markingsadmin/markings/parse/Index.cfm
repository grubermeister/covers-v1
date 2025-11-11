<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">
        
    <cfif session.admin.ID EQ 1 OR session.admin.ID EQ 3>
        <!--- ok --->
    <cfelse>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>

    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
    <cfparam name="url.lastAction" default="">
    <cfparam name="url.StateID" default="0">

    <!--- Change Current State --->
    <cfif url.StateID NEQ 0>
        <cfinvoke 	component       =    "_components.users" 
                    method          =    "changeAdminState" 
                    StateID         =    #url.StateID#
                    UserID          =    #session.admin.ID#
                    returnvariable  =    "stateChanged">
        </cfinvoke> 
    </cfif>
        
    <cfquery name="StateInfo" datasource="#request.worldcoversDSN#">
    SELECT 	ynCompleted
    FROM 	tblStates
    WHERE 	nStateID = #session.admin.currentStateID#
    </cfquery>

    <cfset nextStateID = session.admin.currentStateID + 1> 
        
    <!--- Get Parse Steps --->
    <cfinvoke component         =    "_components.parseSteps" 
              method            =    "getList" 
              StateID           =    "#session.admin.currentStateID#" 
              returnvariable    =    "parseSteps">
    </cfinvoke> 
        
    <cfif url.action IS "clearExtraText">
        <cfinvoke component         =    "_components.parseMarkings" 
                  method            =    "clearExtraText" 
                  StateID           =    "#session.admin.currentStateID#" 
                  returnvariable    =    "done">
        </cfinvoke>
        
    <cfelseif url.action IS "setParentIDs">
        <cfinvoke component         =    "_components.parseMarkings" 
                  method            =    "setParentIDs" 
                  StateID           =    "#session.admin.currentStateID#" 
                  returnvariable    =    "done">
        </cfinvoke>
        
        <cfinvoke component         =    "_components.parseSteps" 
                  method            =    "updateCompleted" 
                  StateID           =    "#session.admin.currentStateID#" 
                  ParseStepID       =    "21" 
                  Completed         =    "1">
        </cfinvoke>
        
    <cfelseif url.action IS "updateStep">
        <cfinvoke component         =    "_components.parseSteps" 
                  method            =    "updateCompleted" 
                  StateID           =    "#session.admin.currentStateID#" 
                  ParseStepID       =    "#url.Step#" 
                  Completed         =    "#url.Completed#">
        </cfinvoke>
        
        <cfif url.Step EQ 13 AND url.Completed EQ 1>
            <!--- skip remaining rate steps --->
            <cfinvoke component         =    "_components.parseSteps" 
                      method            =    "updateCompleted" 
                      StateID           =    "#session.admin.currentStateID#" 
                      ParseStepID       =    "15" 
                      Completed         =    "1">
            </cfinvoke>
            
            <cfinvoke component         =    "_components.parseSteps" 
                      method            =    "updateCompleted" 
                      StateID           =    "#session.admin.currentStateID#" 
                      ParseStepID       =    "16" 
                      Completed         =    "1">
            </cfinvoke>
            
            <cfinvoke component         =    "_components.parseSteps" 
                      method            =    "updateCompleted" 
                      StateID           =    "#session.admin.currentStateID#" 
                      ParseStepID       =    "17" 
                      Completed         =    "1">
            </cfinvoke>
            
            <cfinvoke component         =    "_components.parseSteps" 
                      method            =    "updateCompleted" 
                      StateID           =    "#session.admin.currentStateID#" 
                      ParseStepID       =    "18" 
                      Completed         =    "1">
            </cfinvoke>
        </cfif>
    <cfelseif url.action IS "move2Notes">
        <cfinvoke component         =    "_components.parseMarkings" 
                  method            =    "move2Notes" 
                  StateID           =    "#session.admin.currentStateID#"> 
        </cfinvoke> 
    </cfif> 

    <cfinvoke component         =    "_components.states" 
              method            =    "getList" 
              ActiveOnly        =    "0" 
              StateID           =    "#session.admin.currentStateID#" 
              returnvariable    =    "qry">
    </cfinvoke>

    <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              StateID           =    "#session.admin.currentStateID#" 
              returnvariable    =    "markings">
    </cfinvoke>

    <cfset local.rawData = "#qry.memCleanHTML#">
    <cfset local.foocount = ListLen(local.rawData, '|')>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Load State Data</title>
    <cf_adminMetaData loadJQuery="1">
        
    <script language="JavaScript">
        function deleteData(item_id) {
        //delete site confirm
            if (confirm("Are you sure you want to DELETE this data?")) {
                location.replace('?action=deleteData&stateID='+ item_id);
            };
        };
        function clearUpdates(item_id) {
        //delete site confirm
            if (confirm("Are you sure you want to CLEAR the updates?")) {
                location.replace('?action=clearUpdates&stateID='+ item_id);
            };
        };
    </script>
        
    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[0, "asc" ]], 
            stateSave:      false,
            pageLength:     10,
            responsive:     true, 
            lengthMenu:     [[10, 25, 50, 100, 150, 200, -1], [10, 25, 50, 100, 150, 200, "All"]],
            scrollX:        true,
            scrollY:        true,
            scrollCollapse: false,
            bFilter:        false, // search form
            bPaginate:      false, // pagination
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
                <label class="text-primary heading">Parse State Data</label>
				<ol class="breadcrumb">
                    <cfoutput>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
					<li class="breadcrumb-item active" aria-current="page">Load State Data</li> 
                    <li class="breadcrumb-item" aria-current="page"><a href="/markingsadmin/markings/list/?stateID=#session.admin.currentStateID#&view=default">View Markings</a></li> 

                    <li class="breadcrumb-item pull-right"><a href="/markingsadmin/markings/town-edits/">Town Edits</a></li>
                    <li class="breadcrumb-item pull-right"><a href="/markingsadmin/markings/date-edits/">Date Edits</a></li>
                    <li class="breadcrumb-item pull-right"><a href="/markingsadmin/markings/shape-edits/">Shape Edits</a></li>
                    <li class="breadcrumb-item pull-right"><a href="/markingsadmin/markings/rate-edits/">Rate Edits</a></li>
                    <cfif session.admin.ID EQ 1 AND 1 EQ 0>
                        <li class="breadcrumb-item pull-right"><a href="/markingsadmin/markings/parse/split-main/">Split Main</a></li>
                    </cfif>
                    </cfoutput>
				</ol>
			</nav>
		</div>
	</div>

    <cfif 1 EQ 0>
        <div class="row mt-4">
            <cfif url.displayAction IS "Deleted">
                <div class="col-lg-12">
                    <div class="alert alert-danger alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong>Data DELETED</strong>
                    </div>
                </div>
            <cfelseif url.displayAction IS "Cleared">
                <div class="col-lg-12">
                    <div class="alert alert-success alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong>Updates CLEARED</strong>
                    </div>
                </div>
            <cfelseif url.displayAction IS "dataWritten">
                <div class="col-lg-12">
                    <div class="alert alert-success alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong>Data Written to Table</strong>
                    </div>
                </div>
            </cfif>

            <cfif url.action IS "clearExtraText">
                <div class="col-lg-12">
                    <div class="alert alert-success alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong>Cleaned Out Extra Text</strong>
                    </div>
                </div>
            <cfelseif url.action IS "setParentIDs">
                <div class="col-lg-12">
                    <div class="alert alert-success alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong>Parent IDs Set</strong>
                    </div>
                </div>
            <cfelseif url.action IS "updateStep">
                <div class="col-lg-12">
                    <div class="alert alert-success alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong>Step <cfoutput>#url.step#</cfoutput> Updated</strong>
                    </div>
                </div>
            </cfif> 

            <cfif !url.lastAction IS "">
                <div class="col-lg-12">
                    <div class="alert alert-danger alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong><cfoutput>#url.lastAction#</cfoutput></strong>
                    </div>
                </div>
            </cfif>

            <cfif !session.LastParsedData IS "">
                <div class="col-lg-12">
                    <div class="alert alert-danger alert-dismissible">
                        <button type="button" class="close" data-dismiss="alert">&times;</button>
                        <strong><cfoutput>#session.LastParsedData#</cfoutput></strong>
                    </div>
                </div>
            </cfif>
            <!--- New View --->
            <div class="col-lg-12">
                <table class="table table-striped table-bordered table-condensed table-hover" id="myTableX" style="width:100%">
                <thead>
                    <th data-field="order" width="30" style="text-align: center;">Order</th>
                    <th data-field="compeleted" width="30" style="text-align: center;">Completed</th>
                    <th data-field="steps">Step</th>
                </thead>
                <cfoutput>
                <tr>
                    <td style="text-align:center;">1</td>
                    <td style="text-align:center;"><a href="?stateID=#session.admin.currentStateID#&step=1&completed=1"><i class="fa fa-check-square-o" title="Completed"></i></a></td>
                    <td>Open InDesign and save as HTML (no classes)</td>
                </tr>
                <tr>
                    <td style="text-align:center;">2</td>
                    <td style="text-align:center;"><a href="?stateID=#session.admin.currentStateID#&step=1&completed=1"><i class="fa fa-check-square-o" title="Completed"></i></a></td>
                    <td>Cleanup HTML</td>
                </tr>
                <tr>
                    <td style="text-align:center;">3</td>
                    <td style="text-align:center;"><a href="?stateID=#session.admin.currentStateID#&step=1&completed=1"><i class="fa fa-check-square-o" title="Completed"></i></a></td>
                    <td><a href="/markingsadmin/settings/states/details/?stateID=#session.admin.currentStateID#">Load HTML into state fields</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">4</td>
                    <td style="text-align:center;"><a href="?stateID=#session.admin.currentStateID#&step=1&completed=1"><i class="fa fa-check-square-o" title="Completed"></i></a></td>
                    <td><a href="/markingsadmin/markings/parse/?stateID=#session.admin.currentStateID#&action=viewmarkings">View Markings HTML (#local.foocount# rows)</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">5</td>
                    <td style="text-align:center;"><a href="?stateID=#session.admin.currentStateID#&step=1&completed=1"><i class="fa fa-check-square-o" title="Completed"></i></a></td>
                    <td>Write data to table (#markings.recordCount# records)</td>
                </tr>
                <tr>
                    <td style="text-align:center;">6</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="1" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/value/?stateID=#session.admin.currentStateID#">Update Marking Value</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">7</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="2" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/elseen/?stateID=#session.admin.currentStateID#">Update E/L Seen Fields</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">8</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="3" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/townmark/?stateID=#session.admin.currentStateID#">Update Town Postmarks</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">9</td>
                    <td style="text-align:center;">-</td> 
                    <td><a href="/markingsadmin/markings/parse/view-working-data/?parseView=1&stateID=#session.admin.currentStateID#">Fix any Postmarks that say "error"</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">10</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="4" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/same-townmark/?stateID=#session.admin.currentStateID#">Update SAME Town Postmarks</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">11</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="5" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/manuscript/?stateID=#session.admin.currentStateID#">Update Manuscript Field</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">12</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="6" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/backstamp/?stateID=#session.admin.currentStateID#">Update Backstamp Field</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">13</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="7" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/dateseen/?stateID=#session.admin.currentStateID#">Update TEMP Date Field</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">14</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="8" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/dateseen-e-l/?stateID=#session.admin.currentStateID#">Move Date Seen to E/L Fields</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">15</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="9" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/splityearranges/?stateID=#session.admin.currentStateID#">Split Year Ranges (i.e. 1843-56)</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">16</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="10" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/colors-all/?stateID=#session.admin.currentStateID#">Load All Colors in txtColors</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">17</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="11" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/date-format/?stateID=#session.admin.currentStateID#">Update Date Format</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">18</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="12" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/shape/?stateID=#session.admin.currentStateID#">Update Shape</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">19</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="13" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/shape-size/?stateID=#session.admin.currentStateID#">Update Shape Size</a></td>
                </tr>

                <tr>
                    <td style="text-align:center;">20</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="15" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/width-only-size/?stateID=#session.admin.currentStateID#">Update Width Only</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">21</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="16" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/updatefreepaidonly/?stateID=#session.admin.currentStateID#">Update Only (Free) and (Paid)</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">22</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="17" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/updatefreeandpaid/?stateID=#session.admin.currentStateID#">Update (FREE,PAID)</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">23</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="18" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/ratelocation/?stateID=#session.admin.currentStateID#">Update Rate Location</a></td>
                </tr>                
                <tr>
                    <td style="text-align:center;">24</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="14" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/framing/?stateID=#session.admin.currentStateID#">Update NOR Framing</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">25</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="19" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/move-rates/?stateID=#session.admin.currentStateID#">Move Rates</a></td>
                </tr> 
                <tr>
                    <td style="text-align:center;">26</td>
                    <td style="text-align:center;"><cf_parseStepCompletedLink Step="21" StateID="#session.admin.currentStateID#" version="1"></td> 
                    <td><a href="/markingsadmin/markings/parse/?action=setParentIDs&stateID=#session.admin.currentStateID#">Set Parent IDs</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">27</td>
                    <td style="text-align:center;">
                        <cfif StateInfo.ynCompleted EQ 0>
                            <a href="/markingsadmin/markings/?StateID=#session.admin.currentStateID#&Completed=1&action=markCompleted"><i class="fa fa-square-o" title="Not Completed"></i></a>
                        <cfelse>
                            <i class="fa fa-check-square-o" title="Completed"></i>
                        </cfif>
                    </td>
                    <td>Mark As Completed</td>
                </tr>
                <tr>
                    <td style="text-align:center;">-</td>
                    <td style="text-align:center;">-</td>
                    <td>-</td>
                </tr>
                <tr>
                    <td style="text-align:center;">-</td>
                    <td style="text-align:center;">-</td>
                    <td><a href="/markingsadmin/markings/parse/?stateID=#session.admin.currentStateID#&action=clearExtraText">Remove Extra Text</a></td>
                </tr>
                <tr>
                    <td style="text-align:center;">-</td>
                    <td style="text-align:center;">-</td>
                    <td><a href="/markingsadmin/markings/parse/view-working-data/?stateID=#session.admin.currentStateID#&parseView=1">View Remaining Text</a></td>
                </tr>
                </cfoutput>
                </tbody>
                </table>
            </div>
        </div>
            
    </cfif>
</div>

<cf_adminFooter version="1">

</body>
</html>