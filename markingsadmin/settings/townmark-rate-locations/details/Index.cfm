<cfsilent>
	<cf_security version="1" adminOnly="1">
        
    <!--- Form submitted --->
    <cfif ParameterExists(form.FormAction)>
        <cfif form.FormAction IS "Update">
            <cfinvoke component="_components.townmarkRateLocations" method="updateData" argumentcollection="#form#"></cfinvoke>
        <cfelseif form.FormAction IS "Add">
            <cfinvoke component="_components.townmarkRateLocations" method="addData" argumentcollection="#form#"></cfinvoke>
            <cflocation addtoken="No" url="/markingsadmin/settings/townmark-rate-locations/">
        </cfif>
    </cfif>

    <cfif ParameterExists(url.TownmarkRateLocationID)>
        <cfinvoke component                 =    "_components.townmarkRateLocations" 
                  method                    =    "getList" 
                  ActiveOnly                =    "0" 
                  TownmarkRateLocationID    =    "#url.TownmarkRateLocationID#" 
                  returnvariable            =    "qry">
        </cfinvoke>

        <cfscript>
        FormAction = "Update"; 
        FormItem = "Rate Location";
        ID = qry.nTownmarkRateLocationID;
        TownmarkRateLocation = qry.txtTownmarkRateLocation;
        TownmarkRateLocationValues = qry.memTownmarkRateLocation;
        Active = qry.ynActive;
        </cfscript>
    <cfelse>
        <cfscript>
        FormAction = "Add"; 
        FormItem = "Rate Location";
        ID = 0;
        TownmarkRateLocation = "";
        TownmarkRateLocationValues = "";
        Active = 1;
        </cfscript>
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Townmark Rate Location</title>

    <cf_adminMetaData loadJQuery="1">
    <style>
        .row {margin-bottom:8px;}
        .fieldName {font-weight: bold;}
    </style>
</head>

<body>

<cf_adminHeader version="1">

<div class="container">
	<div class="row mt-3">
		<div class="col-lg-12">
			<nav aria-label="breadcrumb">
                <label class="text-primary heading">Townmark Rate Location <cfif ParameterExists(form.FormAction)><span style="color:red;">saved</span></cfif></label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/townmark-rate-locations/">Townmark Rate Locations</a></li>
					<li class="breadcrumb-item active" aria-current="page">Townmark Rate Location Details</li> 
				</ol>
			</nav>
		</div>
	</div>
	
    <!--- Content --->
    <cfform method="post" action="/markingsadmin/settings/townmark-rate-locations/details/?TownmarkRateLocationID=#ID#" enctype="multipart/form-data">
	<div class="row mt-4">
		<div class="col-lg-4">
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Rate Location:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtTownmarkRateLocation" type="Text" name="txtTownmarkRateLocation" value="#TownmarkRateLocation#" maxlength="50" class="form-control" required="yes" message="#FormItem# is required">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Values:</div>
                <div class="col-lg-8 fieldValue">
                    <textarea id="memTownmarkRateLocation" name="memTownmarkRateLocation" class="form-control"><cfoutput>#TownmarkRateLocationValues#</cfoutput></textarea>
                    <small id="help" class="form-text text-muted">comma seperated</small>
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Status:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynActive" class="form-control">
                        <option value="1" <cfif Active EQ 1>selected</cfif>>Active</option>
                        <option value="0" <cfif Active EQ 0>selected</cfif>>Inactive</option>
                    </select>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-12">&nbsp;</div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">&nbsp;</div> 
                <div class="col-lg-8 fieldValue">
                    <cfoutput>
                    <cfinput type="hidden" name="nTownmarkRateLocationID" value="#ID#">
                        <button type="submit" name="FormAction" value="#FormAction#" class="btn btn-primary btn-sm"><span class="fa fa-check-circle"></span><strong class="fa-lg text-white"> #FormAction# </strong></button>
                    
                        <a href="../" style="margin-left: 8px;" class="btn btn-danger btn-sm"><span class="fa fa-arrow-circle-o-left text-white"></span><strong class="fa-lg text-white"> Cancel </strong></a>
                    </cfoutput>
                </div>
            </div>
        </div>
        <div class="col-lg-8">

        </div>    
    </div>
    </cfform> 
</div>

<cf_adminFooter version="1">

</body>
</html>