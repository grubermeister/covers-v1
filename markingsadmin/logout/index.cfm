<cfif IsDefined("session.admin.Loaded")>
	<cfinvoke component="_components.users" method="adminLogout"></cfinvoke>
</cfif>

<cflocation addtoken="No" url="#request.adminFolder#/">
