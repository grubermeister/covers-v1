<cfparam name="Attributes.Version" type="numeric" default="1">
<cfparam name="Attributes.StateID" type="numeric" default="0">
<cfparam name="Attributes.Step" type="numeric" default="0">
    
<!--- Get Parse Steps --->
<cfinvoke component         =    "_components.parseSteps" 
          method            =    "getList" 
          StateID           =    "#Attributes.StateID#" 
          Step              =    "#Attributes.Step#" 
          returnvariable    =    "parseStepInfo">
</cfinvoke>

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
	<cfcase value="1"> 
        <cfoutput>
        <cfif parseStepInfo.ynCompleted EQ 1>
            <a href="?stateID=#Attributes.stateID#&step=#Attributes.Step#&completed=0&action=updateStep"><i class="fa fa-check-square-o" title="Step #Attributes.Step# - Completed"></i></a>
        <cfelse>
            <a href="?stateID=#Attributes.stateID#&step=#Attributes.Step#&completed=1&action=updateStep"><i class="fa fa-square-o" title="Step #Attributes.Step# - Not Completed"></i></a>
        </cfif>
        </cfoutput>
	</cfcase>
</cfswitch>