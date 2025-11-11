<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Get Count --->
	<cffunction name="getCount" returntype="numeric" output="no">
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	COUNT(nUserID) AS totalUsers
        FROM    tblUsers
		WHERE 	ynDeleted = 0
        AND     nUserID > 1
		</cfquery>

		<cfreturn qry.totalUsers> 
	</cffunction>
            
	<!--- Has State Access --->
	<cffunction name="hasStateAccess" returntype="query" output="no">
        <cfargument name="UserID" required="true" type="numeric" default="0">
        <cfargument name="StateID" required="true" type="numeric" default="0">
            
        <cfset var qry = "">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	s.nStateID, s.txtState
        FROM    ctUserStates ct, tblStates s
		WHERE 	ct.nStateID = s.nStateID
        AND     ct.nUserID = #arguments.UserID#
        AND     ct.nStateID = #arguments.StateID#
		</cfquery>

		<cfreturn qry>
	</cffunction>
            
	<!--- Change State --->
	<cffunction name="changeAdminState" returntype="struct" output="no">
        <cfargument name="UserID" required="true" type="numeric" default="0">
        <cfargument name="StateID" required="true" type="numeric" default="0">
            
        <cfset var qry = "">
            
        <cfset var data = structNew()>
        <cfset data.hasAccess = 0>

        <cfinvoke 	component       =    "_components.users" 
                    method          =    "hasStateAccess" 
                    StateID         =    #arguments.StateID#
                    UserID          =    #arguments.UserID#
                    returnvariable  =    "accessInfo">
        </cfinvoke> 

        <cfif accessInfo.recordCount EQ 1>
            <cfset data.hasAccess = 1>
                
            <cfset session.admin.currentStateID = accessInfo.nStateID>
            <cfset session.admin.currentState = accessInfo.txtState>
        </cfif>  

		<cfreturn data>
	</cffunction>
        
	<!--- Create Session --->
	<cffunction name="createAdminSession" returntype="boolean" output="no">
		<cflock name="stamp-create-admin" type="exclusive" timeout="20">
			<cfscript>
			session.admin = structNew();
			session.admin.id = 0;
            session.admin.isAdmin = 0;
            session.admin.SuperAdmin = 0;
            session.admin.email = 0;
			session.admin.name = "";
			session.admin.roles = "";
            session.admin.stateIDs = "";
            session.admin.currentStateID = 0;
            session.admin.currentState = "";
			session.admin.Loaded = 1;
			</cfscript>
		</cflock>
		
		<cfreturn true>
	</cffunction> 
	
	<!--- User Logout --->
	<cffunction name="adminLogout" returntype="boolean" output="no">
		<cflock name="stamp-logout-admin" type="exclusive" timeout="20">
			<cfscript>
			session.admin.id = 0;
            session.admin.isAdmin = 0;
            session.admin.SuperAdmin = 0;
            session.admin.email = "";
			session.admin.name = "";
			session.admin.roles = "";
            session.admin.stateIDs = "";
            session.admin.currentStateID = 0;
            session.admin.currentState = "";
			</cfscript>
		</cflock>
		
		<cfreturn true>
	</cffunction> 
	
	<!--- User Login --->
	<cffunction name="UserLogin" returntype="boolean" output="no">
    	<cfargument name="TheUsername" required="true" type="string" default="xxx">
		<cfargument name="ThePassword" required="true" type="string" default="xxx">
		<cfargument name="RememberMe" required="true" type="numeric" default="0">
    
        <cfset var qry = "">
        <cfset var qryUserStates = "">
        <cfset var qryDateLogin = "">
		
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		SELECT 	nUserID, nDefaultStateID, txtFirstName, txtLastName, 
                txtEmail, txtPassword, txtKey, ynAdmin, dtLastLogin, 
                nOrder, ynActive, ynDeleted, ynSuperAdmin, dtEntered, dtUpdated
		FROM 	tblUsers
		WHERE 	txtPassword = '#arguments.ThePassword#'
		AND 	txtEmail = '#arguments.TheUsername#'
		AND		ynDeleted = 0
		</cfquery>

		<cfif qry.RecordCount NEQ 0>
			<cfif arguments.RememberMe EQ 1>
				<cfcookie name="username" value="#arguments.TheUsername#" expires="NEVER">
				<cfcookie name="password" value="#arguments.ThePassword#" expires="NEVER">
			<cfelse>
				<cfcookie name="username" value="#arguments.TheUsername#" expires="NOW">
				<cfcookie name="password" value="#arguments.ThePassword#" expires="NOW">
			</cfif>
                    
            <cfquery name="qryDateLogin" datasource="#request.worldcoversDSN#">
            UPDATE 	tblUsers
            SET 	dtLastLogin = #Now()#
            WHERE 	nUserID = #qry.nUserID# 
            </cfquery> 
                    
            <cfinvoke component     =    "_components.users" 
                      method        =    "getUserStates" 
                      UserID        =    "#qry.nUserID#" 
                      returnvariable=    "qryUserStates">
            </cfinvoke>
                    
			<cfscript>
			session.admin.id = qry.nUserID;
            session.admin.isAdmin = qry.ynAdmin;
            session.admin.SuperAdmin = qry.ynSuperAdmin;
            session.admin.email = qry.txtEmail;
			session.admin.name = qry.txtFirstName;
            session.admin.stateIDs = ValueList(qryUserStates.nStateID);
            session.admin.currentStateID = qry.nDefaultStateID;
            stateCFC = createObject("component", "_components.states"); 
            session.admin.currentState = stateCFC.getList(StateID="#session.admin.currentStateID#").txtState;
			session.admin.roles = qry.ynAdmin;
			</cfscript>

			<cfreturn true>
		</cfif>
		
		<cfreturn false> 
	</cffunction>
    
	<!--- Get List --->
	<cffunction name="getList" returntype="query" output="no">
		<cfargument name="UserID" required="false" type="numeric" default="0">
        <cfargument name="Key" required="false" type="string" default="">
		<cfargument name="ActiveOnly" required="false" type="numeric" default="1">
        <cfargument name="Admins" required="false" type="numeric" default="0">
		<cfargument name="OrderBy" required="false" type="string" default="OrderField">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		u.nUserID, u.nDefaultStateID, u.txtFirstName, u.txtLastName, u.txtEmail, u.txtPassword, u.txtKey, u.ynAdmin, u.ynSuperAdmin, 
                    u.dtLastLogin, u.nOrder, u.ynActive, u.ynDeleted, u.dtEntered, u.dtUpdated,
                    (SELECT COUNT(ct.ID)
                    FROM 	ctUserStates ct
                    WHERE 	ct.nUserID = u.nUserID) AS TotalStates
        FROM        tblUsers u
        WHERE		u.ynDeleted = 0
        <cfif session.admin.ID NEQ 1>
        AND         u.nUserID > 1
        </cfif>
		<cfif arguments.ActiveOnly EQ 1>
			AND 	u.ynActive = 1
		</cfif>
		<cfif arguments.Admins EQ 1>
			AND 	u.ynAdmin = 1
		</cfif>
        <cfif arguments.UserID NEQ 0>
        AND			u.nUserID = #arguments.UserID#
		</cfif>
        <cfif arguments.Key IS NOT "">
        AND			u.txtKey = '#arguments.Key#'
		</cfif>
		ORDER BY	u.ynActive DESC, u.txtLastName, u.txtFirstName
        </cfquery>

		<cfreturn qry> 
	</cffunction> 
            
	<!--- Get User States --->
	<cffunction name="getUserStates" returntype="query" output="no">
		<cfargument name="UserID" required="false" type="numeric" default="0">
        <cfargument name="StateID" required="false" type="numeric" default="0">

        <cfset var qry = "">
		
        <cfquery name="qry" datasource="#request.worldcoversDSN#">
        SELECT		u.nUserID, u.nDefaultStateID, u.txtFirstName, u.txtLastName, u.txtEmail, u.txtPassword, u.txtKey, u.ynAdmin, 
                    u.nOrder, u.ynActive, u.ynDeleted, u.dtEntered, u.dtUpdated, 
                    s.nStateID, s.txtState, s.txtStateAbv, ct.memRoles, u.ynSuperAdmin
        FROM        tblUsers u, tblStates s, ctUserStates ct
        WHERE		u.nUserID = ct.nUserID
        AND         s.nStateID = ct.nStateID
        <cfif arguments.UserID NEQ 0>
        AND			ct.nUserID = #arguments.UserID#
		</cfif>
        <cfif arguments.StateID NEQ 0>
        AND			ct.nStateID = #arguments.StateID#
		</cfif>
		ORDER BY	s.txtState
        </cfquery>

		<cfreturn qry> 
	</cffunction> 

	<!--- Update Record --->
	<cffunction name="updateData" returntype="boolean" output="no">
        <cfset var qry = "">
        <cfset var qCustomerInsert = "">
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblUsers
		SET 	<cfif ParameterExists(arguments.nDefaultStateID)>nDefaultStateID = #arguments.nDefaultStateID#,</cfif>
                <cfif ParameterExists(arguments.txtFirstName)>txtFirstName = '#arguments.txtFirstName#',</cfif>
				<cfif ParameterExists(arguments.txtLastName)>txtLastName = '#arguments.txtLastName#',</cfif>
				<cfif ParameterExists(arguments.txtEmail)>txtEmail = '#arguments.txtEmail#',</cfif>
                <cfif ParameterExists(arguments.txtPassword)>txtPassword = '#arguments.txtPassword#',</cfif>
                <cfif ParameterExists(arguments.txtKey)>txtKey = '#arguments.txtKey#',</cfif>
				<cfif ParameterExists(arguments.ynAdmin)>ynAdmin = #arguments.ynAdmin#,</cfif>
				<cfif ParameterExists(arguments.ynSuperAdmin)>ynSuperAdmin = #arguments.ynSuperAdmin#,</cfif>
                <cfif ParameterExists(arguments.ynActive)>ynActive = #arguments.ynActive#,</cfif>
			    dtUpdated = #Now()#
		WHERE 	nUserID = #arguments.nUserID#
		</cfquery>
        
        <cfif ParameterExists(arguments.nStateID)>
            <cfquery name="deleteRows"  datasource="#request.worldcoversDSN#"> 
            DELETE 
            FROM 	ctUserStates
            WHERE 	nUserID = #arguments.nUserID#
            </cfquery>
            
            <cfloop list="#arguments.nStateID#" index="adder">
                <cfquery name="qCustomerInsert" datasource="#request.worldcoversDSN#">  
                INSERT INTO ctUserStates (nUserID, nStateID)
                VALUES (#arguments.nUserID#, #adder#)
                </cfquery>
            </cfloop>
        </cfif>
        
		<cfreturn true> 
	</cffunction> 
	
	<!--- Add Record --->
	<cffunction name="addData" returntype="boolean" output="no">
        <cfset var local.newKey = "">
            
        <cfinvoke 	component       =    "_components.util" 
                    method          =    "generateUniqueKey" 
                    returnvariable  =    "local.newKey">
        </cfinvoke> 
        
		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		INSERT INTO tblUsers (
            <cfif ParameterExists(arguments.nDefaultStateID)>nDefaultStateID,</cfif>
			<cfif ParameterExists(arguments.txtFirstName)>txtFirstName,</cfif> 
			<cfif ParameterExists(arguments.txtLastName)>txtLastName,</cfif> 
			<cfif ParameterExists(arguments.txtEmail)>txtEmail,</cfif>
            <cfif ParameterExists(arguments.txtPassword)>txtPassword,</cfif>
            txtKey, 
            <cfif ParameterExists(arguments.ynAdmin)>ynAdmin,</cfif>
            <cfif ParameterExists(arguments.ynSuperAdmin)>ynSuperAdmin,</cfif>
			<cfif ParameterExists(arguments.ynActive)>ynActive,</cfif> 
			dtUpdated,
            dtEntered
		)
		VALUES (
            <cfif ParameterExists(arguments.nDefaultStateID)>#arguments.nDefaultStateID#,</cfif>
			<cfif ParameterExists(arguments.txtFirstName)>'#arguments.txtFirstName#',</cfif>
			<cfif ParameterExists(arguments.txtLastName)>'#arguments.txtLastName#',</cfif>
			<cfif ParameterExists(arguments.txtEmail)>'#form.txtEmail#',</cfif>
            <cfif ParameterExists(arguments.txtPassword)>'#arguments.txtPassword#',</cfif>
            '#local.newKey#',
            <cfif ParameterExists(arguments.ynAdmin)>#arguments.ynAdmin#,</cfif>
            <cfif ParameterExists(arguments.ynSuperAdmin)>#arguments.ynSuperAdmin#,</cfif>
			<cfif ParameterExists(arguments.ynActive)>#arguments.ynActive#,</cfif>
			#Now()#,
            #Now()#
		)
		</cfquery> 

		<cfreturn true>
	</cffunction>
	
	<!--- Delete Record --->
	<cffunction name="deleteData" returntype="boolean" output="no">
		<cfargument name="UserID" required="true" type="numeric" default="0">

		<cfquery name="qry" datasource="#request.worldcoversDSN#">
		UPDATE 	tblUsers
		SET 	ynDeleted = 1,
				dtUpdated = #Now()#
		WHERE 	nUserID = #arguments.UserID#
		</cfquery>

		<cfreturn true>
	</cffunction>
</cfcomponent> 