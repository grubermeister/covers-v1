<cfparam name="Attributes.Version" type="numeric" default="1">
<cfparam name="Attributes.loadAnaltics" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>

	<cfcase value="1">
        <p>&nbsp;</p>
        <p>&nbsp;</p>
        <footer class="footer no-print" id="adFooter">
            <div class="container" style="text-align: center;">
                <p style="padding-top:1em;">Copyright <cfoutput>#Year(Now())# #request.ThisDomain#</cfoutput></p>
            </div>
        </footer>
    </cfcase>
</cfswitch>