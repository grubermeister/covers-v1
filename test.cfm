<!--- Nouman --->
<CFHTTP url="https://cafc.whda.com/feed/" method="GET" resolveurl="Yes" throwOnError="Yes" />
<cfdump var="#CFHTTP#" abort="true">