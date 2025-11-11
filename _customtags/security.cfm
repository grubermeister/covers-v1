<cfparam name="Attributes.Version" type="numeric" default="1">
<cfparam name="Attributes.adminOnly" type="numeric" default="0">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
	<cfcase value="1"> 
        <cfif session.admin.ID EQ 0>
            <cflocation addtoken="No" url="#request.adminFolder#/">
        </cfif>
            
        <cfif Attributes.adminOnly EQ 1 AND session.admin.isAdmin EQ 0>
            <cflocation addtoken="No" url="/markingsadmin/dashboard/?accessDenied">
        </cfif>
	</cfcase>
</cfswitch>