<cfsilent>
	<cf_security version="1" adminOnly="1">
        
    <cfif session.admin.ID NEQ 1>
        <cflocation addtoken="No" url="/markingsadmin/dashboard/">
    </cfif>
        
    <cfinvoke component         =    "_components.states" 
              method            =    "getListWithCount" 
              ActiveOnly        =    "0" 
              returnvariable    =    "states">
    </cfinvoke>
</cfsilent>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<title>States</title>
    <cf_adminMetaData loadJQuery="1">

    <script language="JavaScript">
    $(document).ready( function () {
        $('#myTable').DataTable({
            order:          [[0, "asc" ]], 
            stateSave:      true,
            pageLength:     10,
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
                <label class="text-primary heading">States</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
					<li class="breadcrumb-item active" aria-current="page">States</li> 
				</ol>
			</nav>
		</div>
	</div>

    <div class="row mt-4">
        <div class="col-lg-12"> 
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
            <thead>
                <th data-field="state">States</th>
                <th data-field="data" style="text-align: center;">Data</th>
                <th data-field="abrv" style="text-align: center;">Abrv</th>
                <th data-field="markings" style="text-align: center;">Markings</th>
                <th data-field="pdf">PDF File</th>
                <th data-field="html">HTML File</th>
                <th data-field="active" style="text-align: center;">Active</th>
            </thead>
            <tbody>
                <cfoutput query="states">
                <tr>
                    <td><a href="details/?stateID=#nStateID#">#txtState#</a></td>
                    <td style="text-align: center;">
                        <cfif memCleanHTML IS NOT "">
                            <cfif session.admin.id EQ 1>
                                <a href="parse/?stateID=#nStateID#"><i class="fa fa-check-square-o" title="Process Data"></i></a>
                            <cfelse>
                                <i class="fa fa-check-square-o"></i>
                            </cfif>
                        <cfelse>
                            <i class="fa fa-square-o"></i>
                    </cfif>
                    </td>
                    <td style="text-align: center;"><a href="details/?stateID=#nStateID#">#txtStateAbv#</a></td>
                    <td style="text-align: center;"><a href="markings/?stateID=#nStateID#">#TotalMarkings#</a></td>
                    <td><a href="/_data/states/#txtPDF#" target="_blank">#txtPDF#</a></td>
                    <td><a href="/_data/states/#txtFilename#" target="_blank">#txtFilename#</a></td>
                    <td style="text-align: center;">#YesNoFormat(ynActive)#</td>
                </tr>
                </cfoutput>
             </tbody>
            </table>
        </div>
    </div>    
</div>

<cf_adminFooter version="1">

</body>
</html>