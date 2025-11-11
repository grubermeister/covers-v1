<cfparam name="Attributes.loadDateSort" type="numeric" default="0">
<cfparam name="Attributes.loadDatePicker" type="numeric" default="0">
<cfparam name="Attributes.loadCKeditor" type="numeric" default="0">
<cfparam name="Attributes.Version" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">
		<!--- show nothing --->
	</cfcase>
    
    <cfcase value="1">
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <meta name="HandheldFriendly" content="true">
        <link rel="shortcut icon" href="/_images/favicon.ico" type="image/x-icon">
        <link rel="icon" href="/_images/favicon.ico" type="image/x-icon">
        <!--- CSS ---> 
        <link href="/_css/bootstrap.min.css" rel="stylesheet" type="text/css"> 
        <link href="/_css/font-awesome.min.css" rel="stylesheet" type="text/css"> 
        <link href="/_css/bootstrap-datepicker.min.css" rel="stylesheet" type="text/css">
        <link href="/_css/app.css" rel="stylesheet" type="text/css">
        <link href="/_css/bootstrapValidator.css" rel="stylesheet" type="text/css">
        <link href="/_scripts/dataTable/css/dataTables.bootstrap.min.css" rel="stylesheet" type="text/css">
        <link href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css" rel="stylesheet">
        <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
        <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
        <!--[if lt IE 9]>
          <script src="//oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
          <script src="//oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
        <![endif]-->

        <script src="//ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
        <script src="//maxcdn.bootstrapcdn.com/bootstrap/3.3.6/js/bootstrap.min.js"></script>
        <script src="//ajax.aspnetcdn.com/ajax/jquery.validate/1.15.0/jquery.validate.min.js"></script>
        <script src="//ajax.aspnetcdn.com/ajax/jquery.validate/1.15.0/additional-methods.min.js"></script>
        <script src="/_scripts/bootstrap-datepicker.min.js"></script>
        <script src="/_scripts/bootstrapValidator.js"></script>
        <script src="/_scripts/dataTable/js/jquery.dataTables.js"></script>
        <script src="/_scripts/dataTable/js/dataTables.bootstrap.min.js"></script>
        <script src="//code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
        <script src="/_scripts/app.js" type="text/javascript"></script>
        <link href="/_css/admin.css" rel="stylesheet" type="text/css"> 

        <meta http-equiv="refresh" content="1800;url=<cfoutput>#request.adminFolder#</cfoutput>/logout/">
    </cfcase> 
</cfswitch>