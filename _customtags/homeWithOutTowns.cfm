<cfparam name="Attributes.Version" type="numeric" default="1">

<cfswitch expression="#Attributes.version#">
	<cfcase value="0">  
		<!--- show nothing --->
	</cfcase>

	<cfcase value="1">
        <cfinvoke component         =    "_components.stateMarkings" 
                  method            =    "getCountWithoutTown" 
                  StateID           =    "#session.admin.currentStateID#" 
                  returnvariable    =    "withoutTown">
        </cfinvoke>
        
        <div class="panel panel-green"> 
            <div class="panel-heading">
                <div class="row">
                    <div class="col-xs-3">
                        <i class="fa fa-home" aria-hidden="true" style="font-size:60px;"></i>
                    </div>
                    <div class="col-xs-9 text-right">
                        <cfoutput>
                        <div class="huge">#withoutTown#</div>
                        <div><strong>#Ucase('Without Town')#</strong></div>
                        </cfoutput>
                    </div>
                </div>
            </div>
            <div class="panel-footer">
                <cfoutput>
                <span class="pull-left"><a href="/markingsadmin/markings/town-edits/?stateID=#session.admin.currentStateID#" class="pull-left">Edit Towns</a></span>
                <span class="pull-right"><i class="fa fa-arrow-circle-right"></i></span>
                <div class="clearfix"></div>
                </cfoutput>
            </div>
        </div>
    </cfcase>
</cfswitch>