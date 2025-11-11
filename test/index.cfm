<cfparam name="url.LastID" default="0">

<cfquery name="getMarkings" datasource="#request.worldcoversDSN#" maxrows="250"> 
SELECT      nRawStateDataID
FROM        tblRawStateData
WHERE 	    ynDeleted = 0
AND         nRawStateDataID > #url.LastID#
ORDER BY    nRawStateDataID
</cfquery> 

<cfif getMarkings.recordCount EQ 0>
    <cflocation addtoken="No" url="/?done">
</cfif>
<cfloop query="getMarkings">
    <cfinvoke 	component       =    "_components.townmarkImages" 
                method          =    "updateImageCount" 
                RawStateDataID  =    "#nRawStateDataID#"
                returnvariable  =    "countDone">
    </cfinvoke>
    
    <cfset local.lastUpdatedID = nRawStateDataID>
</cfloop>


<!doctype html>
<html>
<head>
    <cfoutput>
    <meta charset="utf-8">
    <title>Image Count Update</title>
    <meta http-equiv="refresh" content="2;url=/test/?LastID=#local.lastUpdatedID#">
    </cfoutput>
</head>

<body>
    <cfoutput>
    <strong>RawStateDataID:</strong> #NumberFormat(url.LastID,'9,999')# / 52,456
    </cfoutput>
</body>
</html>