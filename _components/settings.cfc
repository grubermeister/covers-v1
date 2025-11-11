<cfcomponent>
	<cffunction name="init" access="public" returntype="any">
		<cfreturn this>
	</cffunction>
        
	<!--- Create Session session.col.WorkingData --->
	<cffunction name="createColSession" returntype="boolean" output="no">
        <cfscript>
        session.col = structNew();
        param name="session.col.EditTownView" default="0";
        param name="session.col.View" default="default";
        param name="session.col.WithImages" default="2";
        param name="session.col.Manuscripts" default="2"; 
        param name="session.col.Order" default="0";
        param name="session.col.IDs" default="1";
        param name="session.col.RawData" default="0";
        param name="session.col.WorkingData" default="1";
        param name="session.col.TownPostmark" default="1";
        param name="session.col.Town" default="1";
        param name="session.col.Territory" default="0";
        param name="session.col.DateSeen" default="0";
        param name="session.col.EarliestDate" default="1";
        param name="session.col.LatestDate" default="1";
        param name="session.col.DateFormat" default="0";
        param name="session.col.Shape" default="1";
        param name="session.col.Lettering" default="0";
        param name="session.col.Framing" default="0";
        param name="session.col.RateLocation" default="0";
        param name="session.col.RateText" default="0";
        param name="session.col.RateValue" default="1";
        param name="session.col.Color" default="1";
        param name="session.col.Size" default="1";
        param name="session.col.Manuscript" default="0";
        param name="session.col.Backstamp" default="0";
        param name="session.col.OtherChar" default="0";
        param name="session.col.Images" default="0";
        param name="session.col.editRates" default="0";
        param name="session.col.FullWidth" default="0";
        param name="session.col.TerritoryPublic" default="0";
        param name="session.col.ShapePublic" default="0";
        param name="session.col.RateTextPublic" default="0";
        param name="session.col.RateValuePublic" default="0";
        param name="session.col.ManuscriptPublic" default="0";
        param name="session.col.RawDataPublic" default="0";
        </cfscript>

		<cfreturn true> 
	</cffunction> 
        
	<!--- Reset Session --->
	<cffunction name="resetColSession" returntype="boolean" output="no">
        <cfset structclear(session.col)>    
        
        <cfinvoke component         =    "_components.settings" 
                  method            =    "createColSession">
        </cfinvoke>

		<cfreturn true>
	</cffunction> 
	
	<!--- update Columns --->
	<cffunction name="updateColumns" returntype="boolean" output="no">
        <cfscript>
        param name="arguments.colEditTownView" default="0";
        param name="arguments.colOrder" default="0";
        param name="arguments.colIDs" default="0";
        param name="arguments.colRawData" default="0";
        param name="arguments.colWorkingData" default="0";
        param name="arguments.colTownPostmark" default="0";
        param name="arguments.colTown" default="0";
        param name="arguments.colTerritory" default="0";
        param name="arguments.colDateSeen" default="0";
        param name="arguments.colEarliestDate" default="0";
        param name="arguments.colLatestDate" default="0";
        param name="arguments.colDateFormat" default="0";
        param name="arguments.colShape" default="0";
        param name="arguments.colLettering" default="0";
        param name="arguments.colFraming" default="0";
        param name="arguments.colRateLocation" default="0";
        param name="arguments.colRateText" default="0";
        param name="arguments.colRateValue" default="0";
        param name="arguments.colColor" default="0";
        param name="arguments.colSize" default="0";
        param name="arguments.colManuscript" default="0";
        param name="arguments.colBackstamp" default="0";
        param name="arguments.colOtherChar" default="0";
        param name="arguments.colImages" default="0";
        param name="arguments.colFullWidth" default="0";
       </cfscript>
        
        <cfscript>
        session.col.EditTownView = arguments.colEditTownView;
        session.col.Order = arguments.colOrder;
        session.col.IDs = arguments.colIDs;
        session.col.RawData = arguments.colRawData;
        session.col.WorkingData = arguments.colWorkingData;
        session.col.TownPostmark = arguments.colTownPostmark;
        session.col.Town = arguments.colTown;
        session.col.Territory = arguments.colTerritory;
        session.col.DateSeen = arguments.colDateSeen;
        session.col.EarliestDate = arguments.colEarliestDate;
        session.col.LatestDate = arguments.colLatestDate;
        session.col.DateFormat = arguments.colDateFormat;
        session.col.Shape = arguments.colShape;
        session.col.Lettering = arguments.colLettering;
        session.col.Framing = arguments.colFraming;
        session.col.RateLocation = arguments.colRateLocation;
        session.col.RateText = arguments.colRateText;
        session.col.RateValue = arguments.colRateValue;
        session.col.Color = arguments.colColor;
        session.col.Size = arguments.colSize;
        session.col.Manuscript = arguments.colManuscript;
        session.col.Backstamp = arguments.colBackstamp;
        session.col.OtherChar = arguments.colOtherChar;
        session.col.Images = arguments.colImages;
        session.col.FullWidth = arguments.colFullWidth;
       </cfscript>
		
		<cfreturn true>
	</cffunction> 

     <cffunction name="updateColumnsforSearchResult" returntype="boolean" output="no">
         
        
        <cfscript>
            param name="arguments.colTerritoryPublic" default="0";
            param name="arguments.colShapePublic" default="0";
            param name="arguments.colRateTextPublic" default="0";
            param name="arguments.colRateValuePublic" default="0";
            param name="arguments.colManuscriptPublic" default="0";
            param name="arguments.colRawDataPublic" default="0";
            
        </cfscript>

        <cfif arguments.UPDATECOLUMN eq 'Save'>   
            <cfscript>
                session.col.TerritoryPublic = arguments.colTerritoryPublic;
                session.col.ShapePublic = arguments.colShapePublic;
                session.col.RateTextPublic = arguments.colRateTextPublic;
                session.col.RateValuePublic = arguments.colRateValuePublic;
                session.col.ManuscriptPublic = arguments.colManuscriptPublic;
                session.col.RawDataPublic = arguments.colRawDataPublic;
                
            </cfscript>
        <cfelse>
            <cfscript>
                session.col.TerritoryPublic = '0';
                session.col.ShapePublic = '0';
                session.col.RateTextPublic = '0';
                session.col.RateValuePublic = '0';
                session.col.ManuscriptPublic = '0';
                session.col.RawDataPublic = '0';                
            </cfscript>
        </cfif>
        <cfreturn true>
    </cffunction> 


</cfcomponent> 