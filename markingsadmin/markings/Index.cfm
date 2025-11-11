<cfsilent>
	<cf_security version="1">

    <cfparam name="url.PID" default="0">
    <cfparam name="url.setState" default="0">
    <cfparam name="url.action" default="">
    <cfparam name="url.StateID" default="0">
    <cfparam name="url.completed" default="0">
    <cfparam name="url.userType" default="">
    <cfparam name="url.ClearCache" default="0">
        
    <cfset local.showStates = 0> 
    <cfset local.showExtra = 0>
    <cfset local.totalMarkings = 0>
    <cfset local.totalRemaining = 0>
    <cfset local.totalTownsRemaining = 0>
    <cfset local.totalDatesRemaining = 0>
    <cfset local.totalImagesRemaining = 0>
        
    <cfif url.userType IS NOT "">
        <cfif url.userType IS "admin">
            <cfset session.admin.isAdmin = 1>
        <cfelseif url.userType IS "user">
            <cfset session.admin.isAdmin = 0>
        </cfif>
    </cfif>
        
    <cfif session.admin.ID EQ 1 OR session.admin.ID EQ 3>
        <cfset local.showStates = 0>
    </cfif>
        
    <!--- Change Current State ---> 
    <cfif url.setState NEQ 0 AND isNumeric(url.setState)>
        <cfinvoke 	component       =    "_components.users" 
                    method          =    "changeAdminState" 
                    StateID         =    "#url.setState#"
                    UserID          =    "#session.admin.ID#"
                    returnvariable  =    "stateChanged">
        </cfinvoke>
    </cfif>

    <cfif session.admin.isAdmin EQ 1> 
        <cfinvoke 	component       =    "_components.stateMarkings" 
                    method          =    "getMarkedForReview" 
                    returnvariable  =    "MarkedForReview">
        </cfinvoke>
    </cfif>
</cfsilent>
<!--- 
Postmark/Location - /markingsadmin/markings/town-edits/ *
Date Information - /markingsadmin/markings/date-edits/ *
Shape/Size Information - /markingsadmin/markings/shape-edits/
Rate Information - /markingsadmin/markings/rate-edits/
Colors - ?
--->
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8"> 
	<title>Markings Dashboard</title>
    <cf_adminMetaData loadJQuery="1">
        
    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[4, "desc" ]], 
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
	<div class="row">
        <label class="text-primary heading">
            <cfoutput>Dashboard: <span class="text-danger">#session.admin.CurrentState#</span></cfoutput>
        </label>
        <ol class="breadcrumb">
            <li class="active">Dashboard</li>
        </ol>
	</div><!-- container row -->

    <!---
    <div class="row mt-4"> 
        <div class="col-lg-3">
            <cf_homeMarkings version="2">
        </div>
    </div>
    --->
    
    <div class="row mt-4">
        <div class="col-lg-3">
            <cf_homeMarkings version="1">
            <cfif session.admin.ID EQ 1 AND local.showExtra EQ 1>
                <a href="/markingsadmin/markings/shape-edits/" class="btn btn-primary" role="button">Edit Shape/Size</a>
            </cfif>
        </div>
        <!--- <div class="col-lg-3">
            <cf_homeWithOutTowns version="1">
            <cfif session.admin.ID EQ 1 AND local.showExtra EQ 1>
                <a href="/markingsadmin/markings/rate-edits/" class="btn btn-primary" role="button">Edit Rate Info</a>
            </cfif>
        </div> --->
        <div class="col-lg-3">
            <cf_homeWithOutImages version="1">
            
        </div>
        <div class="col-lg-3">
            <!--- <cf_homeWithOutDates version="1"> --->
   
            <cf_homeStateDropdown version="1">
        </div>
    </div>
    
    <cfif session.admin.ID EQ 1 OR session.admin.ID EQ 3 OR session.admin.ID EQ 6>
        <div class="row mt-4">
            CHIP: For testing purposes:<br> 
            <cfif session.admin.isAdmin EQ 1> 
                <a href="#" class="btn btn-success">Admin ON</a>
                <a href="?userType=User" class="btn btn-primary">Switch to User</a>
            <cfelse>    
                <a href="?userType=Admin" class="btn btn-primary">Switch to Admin</a>
                <a href="#" class="btn btn-success">User ON</a>
            </cfif>
        </div>
    </cfif>
        
    <cfif session.admin.ID EQ 1 AND 1 EQ 0>
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getCachedList" 
                  ClearCache        =    "#url.ClearCache#" 
                  returnvariable    =    "MarkingsCached">
        </cfinvoke>

        <!--- Display Session Variables --->
        <div class="row mt-4">
            <cfoutput>
            Last Cached: #DateTimeFormat(application.LastCached.Markings, 'mm/dd/yyyy h:mm TT')#<br />
            Records: #MarkingsCached.recordCount#<br>
            ExecutionTime: #MarkingsCached.getMetaData().getExtendedMetaData().executionTime#<br>
            Cached: #MarkingsCached.getMetaData().getExtendedMetaData().cached#<br>
            <a href="?ClearCache=1">Force Run</a>
            </cfoutput>
        </div>
    </cfif>
        
    <cfif session.admin.isAdmin EQ 1 AND MarkedForReview.RecordCount NEQ 0> 

        <div class="row mt-4">
            <div class="col-lg-12">&nbsp;</div>
        </div>

        <div class="row mt-5">
            <div class="alert alert-danger">
                <strong>Alert!</strong> Data is waiting for Approval\Rejection.
            </div>
        </div>

        <div class="row mt-4">
            <div class="col-lg-12">&nbsp;</div>
        </div>
        
        <div class="row mt-4">
            <div class="col-lg-12" style="background-color: aliceblue;"><h3>Marked for Review</h3></div>
        </div>
        
        <!--- <cfif cgi.REMOTE_ADDR eq '202.141.226.196' >
            <cfdump var="#server#" abort="true">
        </cfif> --->

        <div class="row mt-4">
            <div class="col-lg-12">
                <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
                <thead>
                    <th data-field="postmark">Postmark</th>
                    <th data-field="state">State</th>
                    <th data-field="marked">Reason</th>
                    <th data-field="markedBy">Marked By</th>
                    <th data-field="reason">Date</th>
                    <th data-field="request">Request Status</th>
                </thead>
                <tbody>
                    <cfoutput query="MarkedForReview">
                        
                        
                    <tr>
                        <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#txtTownPostmark#</a></td>
                        <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#txtState#</a></td>
                        <td>#txtReasonForReview#</td>
                        <td>#txtMarkedBy#</td>
                        <td>
                            #DateFormat(dtMarkedForReview, 'mm/dd/yyyy')# @ 
                            #TimeFormat(dtMarkedForReview, 'h:mm TT')#
                        </td>
                        <td>#request_status#</td>
                    </tr>
                    </cfoutput>
                </tbody>
                </table>
            </div>
        </div>
    </cfif>

    <!--- List of States --->
    <cfif local.showStates EQ 1>
        <cfinvoke component         =    "_components.states" 
                  method            =    "getListWithCount" 
                  ActiveOnly        =    "0" 
                  returnvariable    =    "states">
        </cfinvoke>

        <div class="row mt-4">
            <div class="col-lg-12">
                <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
                <thead>
                    <th data-field="state">States</th>
                    <th data-field="towns" style="text-align: center;">Without Towns</th>
                    <th data-field="towns" style="text-align: center;">Without Images</th>
                    <cfif session.admin.ID EQ 1 AND local.showExtra EQ 1>
                        <th data-field="towns" style="text-align: center;">Without Dates</th>
                    </cfif>
                    <th data-field="markings" style="text-align: center;">Total Markings</th>
                </thead>
                <tbody>
                    <cfoutput query="states">
                        <cfinvoke component         =    "_components.stateMarkings" 
                                  method            =    "getCountWithoutTown" 
                                  StateID           =    "#nStateID#" 
                                  returnvariable    =    "withoutTowns">
                        </cfinvoke>
                        
                        <cfinvoke component         =    "_components.stateMarkings" 
                                  method            =    "getCountWithoutDates" 
                                  StateID           =    "#nStateID#" 
                                  returnvariable    =    "withoutDates">
                        </cfinvoke>
                        
                        <cfinvoke component         =    "_components.stateMarkings" 
                                  method            =    "getCountWithoutImage" 
                                  StateID           =    "#nStateID#" 
                                  returnvariable    =    "withoutImage">
                        </cfinvoke> 
                        
                        <cfset local.totalMarkings = local.totalMarkings + TotalMarkings>
                        <cfset local.totalTownsRemaining = local.totalTownsRemaining + withoutTowns>
                        <cfset local.totalDatesRemaining = local.totalDatesRemaining + withoutDates>
                        <cfset local.totalImagesRemaining = local.totalImagesRemaining + withoutImage>
                        <tr>
                            <td>
                                <cfif session.admin.id EQ 1 AND 1 EQ 0>
                                    <a href="/markingsadmin/markings/parse/?stateID=#nStateID#">#txtState#</a>
                                <cfelse>
                                    <a href="?setState=#nStateID#">#txtState#</a>
                                </cfif> 
                                <cfif session.admin.currentStateID EQ nStateID>
                                    <i class="fa fa-bookmark" aria-hidden="true"></i>
                                <cfelse>
                                    <a href="?setState=#nStateID#" title="Set State as Current"><i class="fa fa-bookmark-o" aria-hidden="true"></i></a>
                                </cfif>
                            </td>
                            <td style="text-align: center;">
                                #NumberFormat(withoutTowns, '9,999')#
                            </td>
                            <td style="text-align: center;">
                                #NumberFormat(withoutImage, '9,999')#
                            </td>
                            <cfif session.admin.ID EQ 1 AND local.showExtra EQ 1>
                                <td style="text-align: center;">
                                    #NumberFormat(withoutDates, '9,999')#
                                </td>
                            </cfif>
                            <td style="text-align: center;"><a href="/markingsadmin/markings/list/?stateID=#nStateID#">#TotalMarkings#</a></td>
                        </tr>
                    </cfoutput>
                </tbody>
                <cfoutput> 
                <tfoot>
                <tr>
                    <td style="text-align: center;"></td>
                    <td style="text-align: center;">#NumberFormat(local.totalTownsRemaining, '9,999')#</td>
                    <td style="text-align: center;">#NumberFormat(local.totalImagesRemaining, '9,999')#</td>
                    <cfif session.admin.ID EQ 1 AND local.showExtra EQ 1>
                        <td style="text-align: center;">#NumberFormat(local.totalDatesRemaining, '9,999')#</td>
                    </cfif>
                    <td style="text-align: center;">#NumberFormat(local.totalMarkings, '9,999')#</td>
                </tr>
                </tfoot>
                </cfoutput>
                </table>
            </div>
        </div>   
    </cfif>

</div>


    <!--- <cfdump var="#server#" abort="true"> --->


<cf_adminFooter version="1">

</body>
</html>