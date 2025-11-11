<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">
        
    <!--- Form submitted --->
    <cfif ParameterExists(form.FormAction)>
        <cfif form.FormAction IS "Update">
            <cfinvoke component="_components.abbreviations" method="updateData" argumentcollection="#form#"></cfinvoke>
        <cfelseif form.FormAction IS "Add">
            <cfinvoke component="_components.abbreviations" method="addData" argumentcollection="#form#"></cfinvoke>
        </cfif>
        <cflocation addtoken="No" url="/markingsadmin/settings/abbreviations/">
    </cfif>

    <cfif ParameterExists(url.AbbvID)>
        <cfinvoke component         =    "_components.abbreviations" 
                  method            =    "getList" 
                  ActiveOnly        =    "0" 
                  ID                =    "#url.AbbvID#" 
                  returnvariable    =    "qry">
        </cfinvoke>

        <cfscript>
        FormAction = "Update"; 
        PagePurpose = "Edit Abbreviation"; 
        ID = qry.ID;
        Abbreviation = qry.txtAbbreviation;
        Meaning = qry.txtMeaning;
        Active = qry.ynActive;
        </cfscript>
    <cfelse>
        <cfscript>
        FormAction = "Add"; 
        PagePurpose = "Add Abbreviation"; 
        ID = 0;
        Abbreviation = "";
        Meaning = "";
        Active = 1;
        </cfscript>
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>Abbreviation Details</title>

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
                <label class="text-primary heading">Abbreviation Details <cfif ParameterExists(form.Action)><span style="color:red;">saved</span></cfif></label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/abbreviations/">Abbreviations</a></li>
					<li class="breadcrumb-item active" aria-current="page">Abbreviation Details</li> 
				</ol>
			</nav>
		</div>
	</div>
	
    <!--- Content --->
    <cfform method="post" action="/markingsadmin/settings/abbreviations/details/" enctype="multipart/form-data">
	<div class="row mt-4">
		<div class="col-lg-4">
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Abbreviation:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtAbbreviation" type="Text" name="txtAbbreviation" value="#Abbreviation#" maxlength="50" class="form-control" required="yes" message="Abbreviation is required">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Meaning:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtMeaning" type="Text" name="txtMeaning" value="#Meaning#" maxlength="50" class="form-control" required="yes" message="Meaning is required">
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
                    <cfinput type="hidden" name="ID" value="#ID#">
                    <button type="submit" name="FormAction" value="#FormAction#" class="btn btn-primary btn-sm"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> #FormAction# Abbreviation </strong>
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