<cfsilent>
	<cf_security version="1" adminOnly="1">
        
    <cfinvoke component         =    "_components.townmarkRateText" 
              method            =    "getList" 
              ActiveOnly        =    "0" 
              returnvariable    =    "townmarkRateText">
    </cfinvoke>
</cfsilent>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<title>Townmark Rate Text</title> 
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
                <label class="text-primary heading">Townmark Rate Text</label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Townmark Rate Text</li> 
                    <li class="breadcrumb-item pull-right"><a href="/markingsadmin/settings/townmark-rate-text/details/" type="button" class="btn btn-success btn-sm">Add Rate Text</a></li>
				</ol>
			</nav>
		</div>
	</div>

    <div class="row mt-4">
        <div class="col-lg-12">
            <table class="table table-striped table-bordered table-condensed table-hover" id="myTable" style="width:100%">
            <thead>
                <th data-field="color">Rate Text</th>
                <th data-field="Values">Values</th>
                <th data-field="id">ID</th>
                <th data-field="active" style="text-align: center;">Active</th>
            </thead>
            <tbody>
                <cfoutput query="townmarkRateText">
                <tr>
                    <td><a href="details/?TownmarkRateTextID=#nTownmarkRateTextID#">#txtTownmarkRateText#</a></td>
                    <td><a href="details/?TownmarkRateTextID=#nTownmarkRateTextID#">#memTownmarkRateText#</a></td>
                    <td><a href="details/?TownmarkRateTextID=#nTownmarkRateTextID#">#nTownmarkRateTextID#</a></td>
                    <td style="text-align: center;">#YesNoFormat(ynActive)#</td>
                </tr>
                </cfoutput>
             </tbody>
            </table>
        </div>
    </div>
    <div class="row mt-4">

    </div>
</div>

<cf_adminFooter version="1">

</body>
</html>