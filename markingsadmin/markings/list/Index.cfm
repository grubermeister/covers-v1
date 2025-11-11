<cfsilent>
	<cf_security version="1" adminOnly="0">
        
    <cfscript>
    local.MaxRows = 10000;
    param name="url.view" default="";
    param name="url.withImages" default="";
    param name="url.Manuscripts" default="";
    param name="url.StateID" default="0";
    param name="session.col.WithImages" default="2";
    param name="session.col.Manuscripts" default="2"; // 1 only, 2 not ms, 3 both
    param name="session.col.View" default="default";
    </cfscript>

    <!--- Change Current State --->
    <cfif url.StateID NEQ 0>
        <cfinvoke 	component       =    "_components.users" 
                    method          =    "changeAdminState" 
                    StateID         =    #url.StateID#
                    UserID          =    #session.admin.ID#
                    returnvariable  =    "stateChanged">
        </cfinvoke> 
    </cfif>
        
    <cfif url.withImages IS NOT "">
        <cfset session.col.WithImages = url.WithImages>
    </cfif>
        
    <cfif url.Manuscripts IS NOT "">
        <cfset session.col.Manuscripts = url.Manuscripts>
    </cfif>
        
    <cfif url.view IS NOT "">
        <cfset session.col.View = url.View>
    </cfif>
        
    <cfif !ParameterExists(session.col.Order)>
        <cfinvoke component         =    "_components.settings" 
                  method            =    "createColSession">
        </cfinvoke>
    </cfif>
        
    <cfif ParameterExists(url.resetCols)>
        <cfinvoke component             =    "_components.settings" 
                  method                =    "resetColSession">
        </cfinvoke>
        
        <cfscript>
        session.col.view = "default";
        </cfscript>
    </cfif>
        
    <cfif ParameterExists(form.colUpdate)>
        <cfinvoke component             =    "_components.settings" 
                  method                =    "updateColumns" 
                  argumentcollection    =    "#form#">
        </cfinvoke>
    </cfif>

    <cfparam name="url.StateID" default="#session.admin.currentStateID#">
        
    <cfif url.StateID NEQ 0>
        <cfset session.admin.currentStateID = url.StateID>
    </cfif> 
    <cfset NextStateID = session.admin.currentStateID + 1>
        
    <cfinvoke component         =    "_components.states" 
              method            =    "getList" 
              StateID           =    "#session.admin.currentStateID#" 
              returnvariable    =    "stateInfo">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.users" 
              method            =    "hasStateAccess" 
              StateID           =    "#session.admin.currentStateID#" 
              UserID            =    "#session.admin.ID#"
              returnvariable    =    "hasAccess">
    </cfinvoke>
        
    <cfif hasAccess.RecordCount EQ 0>
        <cflocation addtoken="No" url="/markingsadmin/markings/?noaccess">
    </cfif>
        
    <cfinvoke component             =    "_components.stateMarkings" 
              method                =    "getList" 
              StateID               =    "#session.admin.currentStateID#" 
              WithImage             =    "#session.col.WithImages#" 
              IncludeManuscripts    =    "#session.col.Manuscripts#" 
              MaxRows               =    "#local.MaxRows#"
              returnvariable        =    "markings">
    </cfinvoke>
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8"> 
    <title><cfoutput>#stateInfo.txtState# Markings</cfoutput></title> 

    <cf_adminMetaData loadJQuery="1">

    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[0, "asc" ]], 
            stateSave:      true,
            pageLength:     50,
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
    <script language="javascript"> 
    function toggleIt(showHideDiv, switchTextDiv) {
        var ele = document.getElementById(showHideDiv);
        var text = document.getElementById(switchTextDiv);
        if(ele.style.display == "block") {
            ele.style.display = "none";
            text.innerHTML = "more details";
        }
        else {
            ele.style.display = "block";
            text.innerHTML = "close details";
        }
    }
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
        function deleteMarking(item_id) {
        //delete site confirm
            if (confirm("Are you sure you want to delete this Record?")) {
                location.replace('?action=deleteMarking&ID='+ item_id);
            };
        };
    </script>
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <cfoutput>
                <label class="text-primary heading">#stateInfo.txtState# Markings</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/markings/">Dashboard</a></li>
					<li class="breadcrumb-item active" aria-current="page">Markings</li>
                    <li class="breadcrumb-item pull-right"><a href="/markingsadmin/markings/details/" type="button" class="btn btn-danger btn-sm">Add New</a></li>
                    <li class="breadcrumb-item pull-right"><a href="javascript:toggleIt('myContent','myHeader');" type="button" class="btn btn-success btn-sm">Columns</a></li>
                    <li class="breadcrumb-item pull-right"><a href="?resetCols=1" type="button" class="btn btn-info btn-sm">Reset View</a></li>
				</ol>
                </cfoutput>
			</nav>
		</div>
	</div>
    <cfif session.admin.ID EQ 1 OR 1 EQ 1>
        <div class="row mt-3">
            <div class="col-lg-12">
                <nav aria-label="breadcrumb">
                    <cfoutput>
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><strong>Views:</strong></li>
                        <cfif session.col.view IS "default">
                            <li class="breadcrumb-item"><u>Default</u></li>
                        <cfelse>
                            <li class="breadcrumb-item"><a href="?view=default">Default</a></li>
                        </cfif>
                            
                        <cfif session.col.view IS "Town">
                            <li class="breadcrumb-item"><u>Town</u></li>
                        <cfelse>
                            <li class="breadcrumb-item"><a href="?view=town">Town</a></li>
                        </cfif>
                            
                        <cfif session.col.view IS "Dates">
                            <li class="breadcrumb-item"><u>Dates</u></li>
                        <cfelse>
                            <li class="breadcrumb-item"><a href="?view=Dates">Dates</a></li>
                        </cfif>
                            
                        <cfif session.col.view IS "Shapes">
                            <li class="breadcrumb-item"><u>Shapes</u></li>
                        <cfelse>
                            <li class="breadcrumb-item"><a href="?view=Shapes">Shapes</a></li>
                        </cfif>
                            
                        <cfif session.col.view IS "Rates">
                            <li class="breadcrumb-item"><u>Rates</u></li>
                        <cfelse>
                            <li class="breadcrumb-item"><a href="?view=Rates">Rates</a></li>
                        </cfif>
                            
                        
                        <li class="breadcrumb-item"><a href="?StateID=#NextStateID#">Next State</a></li>
                            
                        <cfif session.col.Manuscripts EQ 2>
                            <li class="breadcrumb-item pull-right"><a href="?Manuscripts=0">Exclude MS</a></li>
                            <li class="breadcrumb-item pull-right"><a href="?Manuscripts=1">Only MS</a></li>
                            <li class="breadcrumb-item pull-right"><strong>Both</strong></li>
                        <cfelseif session.col.Manuscripts EQ 1>
                            <li class="breadcrumb-item pull-right"><a href="?Manuscripts=0">Exclude MS</a></li>
                            <li class="breadcrumb-item pull-right"><strong>Only MS</strong></li>
                            <li class="breadcrumb-item pull-right"><a href="?Manuscripts=2">Both</a></li>
                        <cfelse>
                            <li class="breadcrumb-item pull-right"><strong>Exclude MS</strong></li>
                            <li class="breadcrumb-item pull-right"><a href="?Manuscripts=1">Only MS</a></li>
                            <li class="breadcrumb-item pull-right"><a href="?Manuscripts=2">Both</a></li>
                        </cfif>
                            
                        <li class="breadcrumb-item pull-right"><a href="">&nbsp;</a></li>
                            
                        <cfif session.col.WithImages EQ 2>
                            <li class="breadcrumb-item pull-right"><a href="?WithImages=0">Without Images</a></li>
                            <li class="breadcrumb-item pull-right"><a href="?WithImages=1">With Images</a></li>
                            <li class="breadcrumb-item pull-right"><strong>All</strong></li>
                        <cfelseif session.col.WithImages EQ 1>
                            <li class="breadcrumb-item pull-right"><a href="?WithImages=0">Without Images</a></li>
                            <li class="breadcrumb-item pull-right"><strong>With Images</strong></li>
                            <li class="breadcrumb-item pull-right"><a href="?WithImages=2">All</a></li>
                        <cfelse>
                            <li class="breadcrumb-item pull-right"><strong>Without Images</strong></li>
                            <li class="breadcrumb-item pull-right"><a href="?WithImages=1">With Images</a></li>
                            <li class="breadcrumb-item pull-right"><a href="?WithImages=2">All</a></li>
                        </cfif>
                        
                    </ol>
                    </cfoutput>
                </nav>
            </div>
        </div>
    </cfif>
</div>
    
<div class="container" id="myContent" style="display:none;"> 
    <cfform method="post" action="/markingsadmin/markings/list/">
        <div class="row" style="margin:.5em 0 1em 0; padding-top:1em; padding-bottom:1em; background-color:whitesmoke; border: 1px solid grey;">
            <div class="col-lg-12">
                <div class="row">
                    <div class="col-lg-2">
                        <input name="colRawData" value="1" type="checkbox" <cfif session.col.RawData EQ 1>checked</cfif>> Raw Data
                    </div>
                    <div class="col-lg-2"> 
                        <input name="colOrder" value="1" type="checkbox" <cfif session.col.Order EQ 1>checked</cfif>> Order
                    </div>
                    <div class="col-lg-2">
                        <input name="colIDs" value="1" type="checkbox" <cfif session.col.IDs EQ 1>checked</cfif>> IDs
                    </div>
                    <div class="col-lg-2">
                        <input name="colTownPostmark" value="1" type="checkbox" <cfif session.col.TownPostmark EQ 1>checked</cfif>> Town Postmark
                    </div>
                    <div class="col-lg-2">
                        <input name="colTown" value="1" type="checkbox" <cfif session.col.Town EQ 1>checked</cfif>> Town
                    </div>
                    <div class="col-lg-2">
                        <input name="colTerritory" value="1" type="checkbox" <cfif session.col.Territory EQ 1>checked</cfif>> Territory
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-2">
                        <input name="colDateSeen" value="1" type="checkbox" <cfif session.col.DateSeen EQ 1>checked</cfif>> Date Seen
                    </div>
                    <div class="col-lg-2">
                        <input name="colEarliestDate" value="1" type="checkbox" <cfif session.col.EarliestDate EQ 1>checked</cfif>> Earliest Date
                    </div>
                    <div class="col-lg-2">
                        <input name="colLatestDate" value="1" type="checkbox" <cfif session.col.LatestDate EQ 1>checked</cfif>> Latest Date
                    </div>
                    <div class="col-lg-2">
                        <input name="colDateFormat" value="1" type="checkbox" <cfif session.col.DateFormat EQ 1>checked</cfif>> Date Format
                    </div>
                    <div class="col-lg-2">
                        <input name="colShape" value="1" type="checkbox" <cfif session.col.Shape EQ 1>checked</cfif>> Shape
                    </div>
                    <div class="col-lg-2">
                        <input name="colLettering" value="1" type="checkbox" <cfif session.col.Lettering EQ 1>checked</cfif>> Lettering
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-2">
                        <input name="colFraming" value="1" type="checkbox" <cfif session.col.Framing EQ 1>checked</cfif>> Framing
                    </div>
                    <div class="col-lg-2">
                        <input name="colRateLocation" value="1" type="checkbox" <cfif session.col.RateLocation EQ 1>checked</cfif>> Rate Location
                    </div>
                    <div class="col-lg-2">
                        <input name="colRateText" value="1" type="checkbox" <cfif session.col.RateText EQ 1>checked</cfif>> Rate Text
                    </div>
                    <div class="col-lg-2">
                        <input name="colRateValue" value="1" type="checkbox" <cfif session.col.RateValue EQ 1>checked</cfif>> Rate Value
                    </div>
                    <div class="col-lg-2">
                        <input name="colColor" value="1" type="checkbox" <cfif session.col.Color EQ 1>checked</cfif>> Color
                    </div>
                    <div class="col-lg-2">
                        <input name="colSize" value="1" type="checkbox" <cfif session.col.Size EQ 1>checked</cfif>> Size
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-2">
                        <input name="colManuscript" value="1" type="checkbox" <cfif session.col.Manuscript EQ 1>checked</cfif>> Manuscript
                    </div>
                    <div class="col-lg-2">
                        <input name="colBackstamp" value="1" type="checkbox" <cfif session.col.Backstamp EQ 1>checked</cfif>> Backstamp
                    </div>
                    <div class="col-lg-2">
                        <input name="colImages" value="1" type="checkbox" <cfif session.col.Images EQ 1>checked</cfif>> Images
                    </div>
                    <div class="col-lg-2">
                        <input name="colOtherChar" value="1" type="checkbox" <cfif session.col.OtherChar EQ 1>checked</cfif>> Other
                    </div>
                    <div class="col-lg-2">
                        <input name="colWorkingData" value="1" type="checkbox" <cfif session.col.WorkingData EQ 1>checked</cfif>> Working Data
                    </div>
                    <div class="col-lg-2">
                        <input name="colFullWidth" value="1" type="checkbox" <cfif session.col.FullWidth EQ 1>checked</cfif>> <strong>Page Full Width</strong>
                    </div>

                </div>
                <div class="row">
                    <div class="col-lg-12">
                        <a href="/markingsadmin/markings/list/?resetCols" style="margin-left: 8px;" class="btn btn-danger btn-sm"><strong class="fa-lg text-white"> Reset </strong></a>
                        
                        <button type="submit" name="colUpdate" value="Save" class="btn btn-primary btn-sm"><span class="fa fa-check-circle"></span><strong class="fa-lg text-white"> Save </strong></button>
                    </div>

                </div>
            </div>
        </div>
    </cfform>
</div>

<div <cfif session.col.FullWidth EQ 1>class="container-fluid"<cfelse>class="container"</cfif>>
    <div class="row mt-4">
        <div class="col-lg-12">
            <cf_markingsList view="#session.col.View#">
        </div>
    </div>    
</div>

<cf_adminFooter version="1">

</body>
</html>