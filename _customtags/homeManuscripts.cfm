<cfparam name="Attributes.Version" type="numeric" default="1">
<cfparam name="Attributes.loadAnaltics" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>
    
	<cfcase value="1"><!--- Manuscripts --->
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getList" 
                  StateID           =    "#session.admin.currentStateID#" 
                  returnvariable    =    "markings">
        </cfinvoke>
        
        <div class="panel panel-green"> 
            <div class="panel-heading">
                <div class="row">
                    <div class="col-xs-3">
                        <i class="fa fa-list" style="font-size:60px;"></i>
                    </div>
                    <div class="col-xs-9 text-right">
                        <cfoutput>
                        <div class="huge">#markings.RecordCount#</div>
                        <div><strong>#Ucase(session.admin.currentState)#</strong> Manuscripts</div>
                        </cfoutput>
                    </div>
                </div>
            </div>
            <div class="panel-footer">
                <cfoutput>
                <span class="pull-left"><a href="/markingsadmin/markings/list/?stateID=#session.admin.currentStateID#" class="pull-left">Edit Manuscripts</a></span>
                <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                <div class="clearfix"></div>
                </cfoutput>
            </div>
        </div>
    </cfcase>
</cfswitch>