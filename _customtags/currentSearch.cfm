<cfparam name="Attributes.Version" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
	<cfcase value="1"> 
        <div class="container">
            <div class="row mt-4">
                <cfoutput>
                <div class="col-lg-2">
                    <strong>StateID:</strong> #session.search.StateID#
                </div>
                <div class="col-lg-2">
                    <strong>Town:</strong> <cfif session.search.Town IS "">all<cfelse>#session.search.Town#</cfif>
                </div>
                <div class="col-lg-2">
                    <strong>Years:</strong> #session.search.BeginYear#-#session.search.EndYear#
                </div>
                <div class="col-lg-2">
                    <strong>Type:</strong> #session.search.Type#
                </div>
                <div class="col-lg-2">
                    <strong>Color:</strong> #session.search.Color#
                </div>
                <div class="col-lg-2">
                    <strong>Result IDs:</strong> #ListLen(session.search.ResultIDs)#
                </div> 
                </cfoutput>
            </div>    
        </div>
	</cfcase>
</cfswitch>