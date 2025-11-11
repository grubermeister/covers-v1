<cfsilent>
	<!--- put on all admin pages --->
	<cf_security version="1" adminOnly="1">
        
    <cfif session.admin.ID NEQ 1>
        <cflocation addtoken="No" url="/markingsadmin/dashboard/">
    </cfif>
        
    <!--- Form submitted --->
    <cfif ParameterExists(form.FormAction)>
        <cfif form.FormAction IS "Update">
            <cfparam name="form.ynRemoveFile" default="0">
                
            <cfinvoke component="_components.states" method="updateData" argumentcollection="#form#"></cfinvoke>
        <cfelseif form.FormAction IS "Add">
            <cfinvoke component="_components.states" method="addData" argumentcollection="#form#"></cfinvoke>
        </cfif>
        <cflocation addtoken="No" url="/markingsadmin/settings/states/">
    </cfif>

    <cfif ParameterExists(url.StateID)>
        <cfinvoke component         =    "_components.states" 
                  method            =    "getList" 
                  ActiveOnly        =    "0" 
                  StateID           =    "#url.StateID#" 
                  returnvariable    =    "qry">
        </cfinvoke>

        <cfscript>
        FormAction = "Update"; 
        PagePurpose = "Edit State"; 
        ID = qry.nStateID;
        StateName = qry.txtState;
        StateAbv = qry.txtStateAbv;
        Filename = qry.txtFilename;
        PDFfilename = qry.txtPDF;
        CleanHTML = qry.memCleanHTML;
        ManuscriptHTML = qry.memManuscriptHTML;
        Completed = qry.ynCompleted;
        Active = qry.ynActive;
        Deleted = qry.ynDeleted;
        </cfscript>
    <cfelse>
        <cfscript>
        FormAction = "Add"; 
        PagePurpose = "Add State"; 
        ID = 0;
        StateName = "";
        StateAbv = "";
        Filename = "";
        PDFfilename = "";
        CleanHTML = "";
        ManuscriptHTML = "";
        Completed = 0;
        Active = 1;
        Deleted = 0;
        </cfscript>
    </cfif>
</cfsilent>

<!doctype html>
<html lang="en">
<head>
    <title>State Details</title>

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
                <label class="text-primary heading">
                    <cfoutput>#StateName#</cfoutput>
                    <cfif ParameterExists(form.Action)><span style="color:red;">saved</span></cfif>
                </label>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="/markingsadmin/dashboard/">Dashboard</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/">Settings</a></li>
                    <li class="breadcrumb-item"><a href="/markingsadmin/settings/states/">States</a></li>
					<li class="breadcrumb-item active" aria-current="page">State Details</li> 
				</ol>
			</nav>
		</div>
	</div>
	
    <!--- Content --->
    <cfform method="post" action="/markingsadmin/settings/states/details/" enctype="multipart/form-data">
	<div class="row mt-4">
		<div class="col-lg-4">
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">State Name:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtState" type="Text" name="txtState" value="#StateName#" maxlength="50" class="form-control" disabled required="no" message="State Name is required">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Abbreviation:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtStateAbv" type="Text" name="txtStateAbv" value="#StateAbv#" maxlength="50" class="form-control" disabled required="no" message="Abbreviation is required">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">HTML File:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtFilename" type="File" name="txtFilename" value="#Filename#" maxlength="100" class="form-control">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">PDF File:</div>
                <div class="col-lg-8 fieldValue">
                    <cfinput id="txtPDF" type="File" name="txtPDF" value="#PDFfilename#" maxlength="100" class="form-control">
                </div>
            </div>
            <div class="row mb-2">
                <div class="col-lg-4 fieldName">Completed:</div> 
                <div class="col-lg-8 fieldValue">
                    <select name="ynCompleted" class="form-control">
                        <option value="0" <cfif Completed EQ 0>selected</cfif>>No</option>
                        <option value="1" <cfif Completed EQ 1>selected</cfif>>Yes</option>
                    </select>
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
                    <cfinput type="hidden" name="txtState" value="#StateName#">
                    <cfinput type="hidden" name="nStateID" value="#ID#">
                    <button type="submit" name="FormAction" value="#FormAction#" class="btn btn-primary btn-sm"><span class="glyphicon glyphicon-ok-sign"></span><strong class="fa-lg"> #FormAction# State </strong>
                    </cfoutput>
                </div>
            </div>
        </div>
        <div class="col-lg-8">
            <cfif 1 EQ 0>
                <strong>Markings:</strong><br>
                <cftextarea name="memCleanHTML" cols="50" rows="20" value="#cleanHTML#"></cftextarea>
                <br>

                <strong>Manuscripts:</strong><br>
                <cftextarea name="memManuscriptHTML" cols="50" rows="20" value="#ManuscriptHTML#"></cftextarea>
            </cfif>
        </div>    
    </div>
    </cfform> 
</div>

<cf_adminFooter version="1">

</body>
</html>