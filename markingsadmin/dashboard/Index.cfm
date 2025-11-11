<cfsilent>
	<cf_security version="1">
    <cflocation addtoken="No" url="/markingsadmin/markings/">
        
    <!--- 
    <cfquery name="qry" datasource="#request.worldcoversDSN#">
    UPDATE 	tblRawStateData
    SET 	ynDeleted = 1
    WHERE   (nRawStateDataID > 6338
            AND nRawStateDataID < 8007 
            AND txtRawStateData IS NULL)
    </cfquery>
            
    <cfquery name="markings" datasource="#request.worldcoversDSN#">
    SELECT   *
    FROM     tblRawStateData
    WHERE    (nRawStateDataID > 7569) AND (nStateID = 7) AND (ynDeleted = 0)
    </cfquery>

    --->
        
    <cfparam name="url.PID" default="0">
    <cfparam name="url.setState" default="0">
        
    <cfif url.setState NEQ 0 AND isNumeric(url.setState)>
        <cfinvoke 	component       =    "_components.users" 
                    method          =    "hasStateAccess" 
                    StateID         =    #url.setState#
                    UserID          =    #session.admin.ID#
                    returnvariable  =    "accessInfo">
        </cfinvoke> 
        
        <cfif accessInfo.recordCount EQ 1>
            <cfset session.admin.currentStateID = accessInfo.nStateID>
            <cfset session.admin.currentState = accessInfo.txtState>
        </cfif>
    </cfif>
     
    <cfinvoke 	component       =    "_components.users" 
                method          =    "getCount" 
                returnvariable  =    "users">
    </cfinvoke>
        
    <cfinvoke 	component       =    "_components.covers" 
                method          =    "getCount" 
                returnvariable  =    "covers"> 
    </cfinvoke>
        
    <cfinvoke component         =    "_components.stateMarkings" 
              method            =    "getList" 
              StateID           =    "#session.admin.currentStateID#" 
              returnvariable    =    "markings">
    </cfinvoke>
</cfsilent> 

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8"> 
	<title>Dashboard</title>
    <cf_adminMetaData loadJQuery="1">
</head>

<body>

<cf_adminHeader version="1">
    
<div class="container">
	<div class="row">
        <label class="text-primary heading">Dashboard</label>
        <ol class="breadcrumb">
            <li class="active">Dashboard</li>
        </ol>
	</div><!-- container row -->

    <div class="row mt-4">
        <div class="col-lg-4">
            <div class="panel panel-green">
                <div class="panel-heading">
                    <div class="row">
                        <div class="col-xs-3">
                            <i class="fa fa-user" style="font-size:60px;"></i> 
                        </div>
                        <div class="col-xs-9 text-right">
                            <div class="huge"><cfoutput>#users#</cfoutput></div>
                            <div>Users</div>
                        </div>
                    </div>
                </div>
                <div class="panel-footer">
                    <span class="pull-left"><a href="/markingsadmin/settings/users/" class="pull-left">View Users</a></span>
                    <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                    <div class="clearfix"></div>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <div class="panel panel-green">
                <div class="panel-heading">
                    <div class="row">
                        <div class="col-xs-3">
                            <i class="fa fa-list" style="font-size:60px;"></i> 
                        </div>
                        <div class="col-xs-9 text-right">
                            <cfoutput>
                            <div class="huge">#markings.RecordCount#</div>
                            <div><strong>#Ucase(session.admin.currentState)#</strong> Markings</div>
                            </cfoutput>
                        </div>
                    </div>
                </div>
                <div class="panel-footer">
                    <cfoutput>
                    <span class="pull-left"><a href="/markingsadmin/settings/states/markings/?stateID=#session.admin.currentStateID#" class="pull-left">View Markings</a></span>
                    <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                    <div class="clearfix"></div>
                    </cfoutput>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <cfif ListLen(session.admin.StateIDs) NEQ 1>
                <cfquery name="states" datasource="#request.worldcoversDSN#">
                SELECT      nStateID, txtState
                FROM        tblStates
                WHERE		nStateID IN (#session.admin.StateIDs#)
                ORDER BY    txtState
                </cfquery> 

                <style>
                .dropdown-menu {
                    max-height:140px;
                    overflow-y:auto;    
                }
                </style>

                <strong>CHANGE STATE:</strong><br>
                <div class="dropdown">
                    <button class="btn btn-primary dropdown-toggle" type="button" data-toggle="dropdown"><cfoutput>#session.admin.currentState#</cfoutput>
                    <span class="caret"></span></button>
                    <ul class="dropdown-menu">
                        <cfoutput query="states">
                        <cfif nStateID NEQ session.admin.currentStateID>
                        <li><a href="?setState=#nStateID#">#txtState#</a></li>
                        </cfif>
                        </cfoutput>
                    </ul>
                </div>
            </cfif>

            <cfif request.isTestIP AND 1 EQ 0>
                <p>&nbsp;</p>
                <cfdump var="#session.admin#">
            </cfif>
        </div>
    </div>    
</div>

<cf_adminFooter version="1">

</body>
</html>