<cfparam name="Attributes.Version" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
	<cfcase value="1"> 
        <!doctype html>
        <html>
        <head> 
            <meta charset="utf-8">
            <meta name="viewport" content="width=device-width, initial-scale=1" />
            <meta name="HandheldFriendly" content="true">
            <title>Alabama - American Stampless Cover Catalog</title>
            <meta name="description" content="Alabama - American Stampless Cover Catalog" />
            <cf_metadata version="1"> 
        </head>

        <body> 
            <!--- Top Nav --->
            <cf_topNav Version="1">

            <p>Markings</p>

            <!--- Footer --->
            <cf_footer Version="1">   
        </body>
        </html>
	</cfcase>
</cfswitch>