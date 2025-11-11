<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">

    <cfparam name="url.action" default="">
    <cfparam name="url.displayAction" default="">
    <cfparam name="url.StateID" default="0">
    <cfparam name="url.CurrentParse" default="MonthDayYear">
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
        
    <cfif url.action IS "updateData">
        <cfif url.CurrentParse IS "YearsOnly">
            <cfloop query="markings">
                <cfif txtDatesSeen IS NOT "">
                    <cfinvoke component         =    "_components.parseDateSeen" 
                              method            =    "parseYearsOnly" 
                              RawStateDataID    =    "#nRawStateDataID#" 
                              RawStateData      =    "#txtDatesSeen#" 
                              EarliestKnownDate =    "#ynEarliestKnownDate#" 
                              LatestKnownDate   =    "#ynLatestKnownDate#" 
                              UpdateData        =    "1"
                              returnvariable    =    "parsedInfo">
                    </cfinvoke>
                </cfif>
            </cfloop> 
            
        <cfelseif url.CurrentParse IS "MonthDayYear">
            <cfloop query="markings">
                <cfif txtDatesSeen IS NOT "">
                    <cfinvoke component         =    "_components.parseDateSeen" 
                              method            =    "parseMonthDayYear" 
                              RawStateDataID    =    "#nRawStateDataID#" 
                              RawStateData      =    "#txtDatesSeen#" 
                              EarliestKnownDate =    "#ynEarliestKnownDate#" 
                              LatestKnownDate   =    "#ynLatestKnownDate#" 
                              UpdateData        =    "1"
                              returnvariable    =    "parsedInfo">
                    </cfinvoke>
                </cfif>
            </cfloop> 
            
        </cfif>
        <cflocation addtoken="No" url="/markingsadmin/markings/parse/dateseen-e-l/?stateID=#url.stateID#&displayAction=updateData">
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Copy TEMP Date Seen Field to E\L</title> 
    <cf_adminMetaData loadJQuery="1">
        
    <script language="JavaScript">
        function updateData(item_id) {
        //delete site confirm
            if (confirm("Are you sure you want to update this data?")) {
                location.replace('?stateID=<cfoutput>#url.stateID#&currentParse=#url.currentParse#</cfoutput>&action=updateData');
            };
        };
    </script>
        
    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[12, "desc" ]], 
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
                <cfif url.CurrentParse IS "YearsOnly">
                    <label class="text-primary heading">Copy YEARS Only data to E\L</label>
                <cfelseif url.CurrentParse IS "MonthDayYear">
                    <label class="text-primary heading">Copy MM D, YYY data to E\L</label>
                </cfif>
				<ol class="breadcrumb">
                    <cfoutput>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/markings/parse/?stateID=#url.stateID#&lastAction=Move TEMP Dates">Parse Steps</a></li>
					<li class="breadcrumb-item active" aria-current="page">Update E\L Date Seen Field</li> 
                    <li class="breadcrumb-item  pull-right" aria-current="page"><a href="javascript: updateData('#url.stateID#')"><i class="fa fa-floppy-o" style="color:red;" title="Update data"></i></a></li>
                    </cfoutput>
				</ol>
			</nav>
		</div>
	</div>
    <!---
    <div class="row">
		<div class="col-lg-12">
            <p style="text-align: center;">
                <cfoutput>
                <cfif url.CurrentParse IS "YearsOnly">
                    <a href="?stateID=#url.stateID#&currentParse=YearsOnly" class="btn btn-success" role="button">Years Only</a>
                <cfelse>
                    <a href="?stateID=#url.stateID#&currentParse=YearsOnly" class="btn btn-primary" role="button">Years Only</a>
                </cfif>
                    
                <cfif url.CurrentParse IS "MonthDayYear">
                    <a href="?stateID=#url.stateID#&currentParse=MonthDayYear" class="btn btn-success" role="button">Month Day, Year</a>
                <cfelse>
                    <a href="?stateID=#url.stateID#&currentParse=MonthDayYear" class="btn btn-primary" role="button">Month Day, Year</a>
                </cfif>
                </cfoutput>
            </p>
        </div>
    </div>
    --->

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
                <cfif local.showRawData EQ 1>
                    <th data-field="data">Original Data</th>
                </cfif>
                <th data-field="working">Temp Date Seen</th>
                <th data-field="early" style="border-left: 1px solid black;">E</th>
                <th data-field="early-month">eMonth</th>
                <th data-field="early-day">eDay</th>
                <th data-field="early-year">eYear</th>
                <th data-field="early-data">eData</th>
                <th data-field="late" style="border-left: 1px solid black;">L</th>
                <th data-field="late-month">lMonth</th>
                <th data-field="late-day">lDay</th>
                <th data-field="late-year">lYear</th>
                <th data-field="late-data">lData</th>
                <th data-field="flagged">Error</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                    <cfset local.MarkAsError = 0>
                        
                    <cfif txtDatesSeen IS NOT "">
                        <cfif url.CurrentParse IS "YearsOnly">
                            <cfinvoke component         =    "_components.parseDateSeen" 
                                      method            =    "parseYearsOnly" 
                                      RawStateDataID    =    "#nRawStateDataID#" 
                                      RawStateData      =    "#txtDatesSeen#" 
                                      EarliestKnownDate =    "#ynEarliestKnownDate#" 
                                      LatestKnownDate   =    "#ynLatestKnownDate#" 
                                      UpdateData        =    "0"
                                      returnvariable    =    "parsedInfo">
                            </cfinvoke>

                        <cfelseif url.CurrentParse IS "MonthDayYear">
                            <cfinvoke component         =    "_components.parseDateSeen" 
                                      method            =    "parseMonthDayYear" 
                                      RawStateDataID    =    "#nRawStateDataID#" 
                                      RawStateData      =    "#txtDatesSeen#" 
                                      EarliestKnownDate =    "#ynEarliestKnownDate#" 
                                      LatestKnownDate   =    "#ynLatestKnownDate#" 
                                      UpdateData        =    "0"
                                      returnvariable    =    "parsedInfo">
                            </cfinvoke>
                        </cfif>

                        <tr title="#txtRawStateData#" <cfif parsedInfo.MarkAsError EQ 1>style="background-color: red; color:white;"</cfif>>
                            <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#nRawStateDataID#</a></td> 
                            <cfif local.showRawData EQ 1>
                                <td><a href="/markingsadmin/markings/details/?RawStateDataID=#nRawStateDataID#">#txtRawStateData#</a></td> 
                            </cfif>
                            <td title="#txtRawStateData#">#txtDatesSeen#<br><em>#parsedInfo.NewData#</em></td> 
                            <td style="border-left: 1px solid black;">#YesNoFormat(ynEarliestKnownDate)#</td>
                            <td>#parsedInfo.EarliestMonth#</td> 
                            <td>#parsedInfo.EarliestDay#</td> 
                            <td>#parsedInfo.EarliestYear#</td> 
                            <td>#txtLatestUseMonth# #nEarliestUseDay# #txtEarliestUseYear#</td>
                            
                            <td style="border-left: 1px solid black;">#YesNoFormat(ynLatestKnownDate)#</td>
                            <td>#parsedInfo.LatestMonth#</td> 
                            <td>#parsedInfo.LatestDay#</td> 
                            <td>#parsedInfo.LatestYear#</td> 
                            <td>#txtEarliestUseMonth# #nLatestUseDay# #txtLatestUseYear#</td>
                            <td>#parsedInfo.MarkAsError#</td>
                            <!--- <td>#YesNoFormat(ynForReview)#</td> --->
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