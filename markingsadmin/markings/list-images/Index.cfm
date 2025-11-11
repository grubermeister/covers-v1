<cfsilent>
	<cf_security version="1" adminOnly="0">
        
    <cfscript>
    local.MaxRows = 10000;
    local.WithImages = 2;
    param name="url.action" default="";
    param name="url.ID" default="0";
    </cfscript>

    <cfif structKeyExists(url,'WithImages')>
        <cfset local.WithImages = url.WithImages>
    </cfif>

    <cfparam name="url.StateID" default="#session.admin.currentStateID#">
        
    <cfif url.StateID NEQ 0>
        <cfset session.admin.currentStateID = url.StateID>
    </cfif>
        
    <cfinvoke component         =    "_components.states" 
              method            =    "getList" 
              StateID           =    "#url.StateID#" 
              returnvariable    =    "stateInfo">
    </cfinvoke>
        
    <cfinvoke component         =    "_components.users" 
              method            =    "hasStateAccess" 
              StateID           =    "#url.StateID#" 
              UserID            =    "#session.admin.ID#"
              returnvariable    =    "hasAccess">
    </cfinvoke>
        
    <cfif hasAccess.RecordCount EQ 0>
        <cflocation addtoken="No" url="/markingsadmin/markings/">
    </cfif>
        
    <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              StateID           =    "#url.StateID#" 
              WithImage         =    "#local.WithImages#" 
              MaxRows           =    "#local.MaxRows#"
              returnvariable    =    "markings">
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
					<li class="breadcrumb-item active" aria-current="page">Images</li>
				</ol>
                </cfoutput>
			</nav>
		</div>
	</div>
</div>

<div class="container">
    <div class="row mt-4">
        <div class="col-lg-12">
            Filter: 
            <cfif local.WithImages EQ 2>
                ALL | 
                <a href="?WithImages=1">With Image</a> | 
                <a href="?WithImages=0">Without Image</a>
            <cfelseif local.WithImages EQ 1>
                <a href="?WithImages=2">ALL</a> | 
                <strong>With Image</strong> | 
                <a href="?WithImages=0">Without Image</a>
            <cfelse>
                <a href="?WithImages=2">ALL</a> | 
                <a href="?WithImages=1">With Image</a> | 
                <strong>Without Image</strong>
            </cfif>
        </div>
    </div>
</div>             

<div class="container">
    <div class="row mt-4">
        <div class="col-lg-12">
            <cfform action="/markingsadmin/markings/list/" method="post">
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%;font-size:.8em;">
            <thead>
                <th data-field="order" style="display: none;">Order</th>
                <th data-field="TownPostmark">TownPostmark</th>
                <th data-field="Town">Town</th>
                <th data-field="Images">Images</th>
            </thead>
            <tbody>
                <cfoutput query="markings">
                <tr>
                    <td style="display: none;">#nRawStateDataID_parent#</td>
                    <td nowrap>
                        <a href="image-admin/?ID=#nRawStateDataID#">#txtTownPostmark#</a>
                    </td>
                    <td nowrap>
                        <a href="image-admin/?ID=#nRawStateDataID#">#txtTown#</a>
                    </td>
                    <td nowrap>
                        <cfinvoke component         =    "_components.townmarkImages" 
                                  method            =    "getCount" 
                                  RawStateDataID    =    "#nRawStateDataID#" 
                                  returnvariable    =    "imageCount">
                        </cfinvoke>

                        <cfif imageCount EQ 0>
                            <a href="image-admin/?ID=#nRawStateDataID#">0</a>
                        <cfelse>
                            <a href="image-admin/?ID=#nRawStateDataID#">#imageCount#</a>
                        </cfif>
                    </td>
                </tr>
                </cfoutput>
             </tbody>
            </table>
            </cfform>
            <p>&nbsp;</p>
            <p>&nbsp;</p>
        </div>
    </div>    
</div>

<cf_adminFooter version="1">

</body>
</html>