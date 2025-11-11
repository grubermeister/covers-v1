<cfsilent>
	<cf_security version="1" adminOnly="1">
        
    <cfinvoke component         =    "_components.townmarkLettering" 
              method            =    "getList" 
              ActiveOnly        =    "0" 
              returnvariable    =    "townmarkLettering">
    </cfinvoke>
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<title>Townmark Lettering</title> 
    <cf_adminMetaData loadJQuery="1">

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
                <label class="text-primary heading">Townmark Lettering</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Townmark Lettering</li> 
                    <li class="breadcrumb-item pull-right"><a href="/markingsadmin/settings/townmark-Lettering/details/" type="button" class="btn btn-success btn-sm">Add Lettering</a></li>
				</ol>
			</nav>
		</div>
	</div>

    <div class="row mt-4">
        <div class="col-lg-12">
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
            <thead>
                <th data-field="lettering">Lettering</th>
                <th data-field="values">Values</th>
                <th data-field="id">ID</th>
                <th data-field="active" style="text-align: center;">Active</th>
            </thead>
            <tbody>
                <cfoutput query="townmarkLettering">
                <tr>
                    <td><a href="details/?TownmarkLetteringID=#nTownmarkLetteringID#">#txtTownmarkLettering#</a></td>
                    <td><a href="details/?TownmarkLetteringID=#nTownmarkLetteringID#">#memTownmarkLettering#</a></td>
                    <td><a href="details/?TownmarkLetteringID=#nTownmarkLetteringID#">#nTownmarkLetteringID#</a></td>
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