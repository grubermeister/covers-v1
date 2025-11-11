<cfparam name="Attributes.Version" type="numeric" default="1">
<cfparam name="Attributes.loadAnaltics" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>

    <cfcase value="1"> 
        <cfinvoke component         =    "_components.states" 
                  method            =    "getListWithCount" 
                  ActiveOnly        =    "0" 
                  returnvariable    =    "states">
        </cfinvoke>
        <!--- <cfdump var="#session.admin#" > --->
        <cfif ListLen(session.admin.StateIDs) GT 0 >
            <cfquery name="states" datasource="#request.worldcoversDSN#">
                SELECT nStateID, txtState
                FROM tblStates
                WHERE 
                <cfif ListLen(session.admin.StateIDs) NEQ 1>
                    nStateID IN (#session.admin.StateIDs#)
                <cfelse>
                    nStateID = #session.admin.currentStateID#
                </cfif>
                ORDER BY txtState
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
        <cfelse>
            <cfoutput> Please Select the state. When you select the state then display the Change State Button. </cfoutput>
        </cfif>
    </cfcase>
</cfswitch>