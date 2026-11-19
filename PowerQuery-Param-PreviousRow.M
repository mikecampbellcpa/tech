/*PERSONAL CODE SNIPPETS*/

//Parameters using Named Cell Method
filepath = Excel.CurrentWorkbook(){[Name="filepath"]}[Content]{0}[Column1],
filename = Excel.CurrentWorkbook(){[Name="filename"]}[Content]{0}[Column1],

Source = if Text.Start(FullPathToFile1, 4) = "http" then Excel.Workbook(Web.Contents(FullPathToFile1), null, true) else Excel.Workbook(File.Contents(FullPathToFile1), null, true),
/*
https://venminder.sharepoint.com/sites/clientcontracting/Shared Documents/Sales Report/2023/
https://venminder.sharepoint.com/sites/Accounting/Shared Documents/General/PowerQuery Reports/Vendor Count/

*/

//Indexing
each Table.AddIndexColumn(_,"IndexGroup",1,1,Int64.Type), type table

https://www.youtube.com/watch?v=_PBX3RPXxHw 
Table.AddIndexColumn([TableName], "Index", 1, 1, Int64.Type) //template for groups (see ELA Queue - LastComment

//Method 1 (Index Method) -  In this method, we insert a 0 based index and use that to refer to a previous row. Below is the code.
let
    Source = Master,
    #"Added Index" = Table.AddIndexColumn(Source, "Index", 0, 1, Int64.Type),
    #"Added Custom" = Table.AddColumn(#"Added Index", "Previous", each if [Index]>0 then #"Added Index"[Units Sold]{[Index]-1} else null)
in
    #"Added Custom"
	

//Method 2 (Merge Method) - In this method, 2 indexes are inserted - One is 0 based and one is 1 based. Then we use these 2 indexes to self join the table. In this method, first record goes down to end of table, hence we need to perform a sort to maintain the original sort order. Below is the code.
let
    Source = Master,
    #"Added Index" = Table.AddIndexColumn(Source, "Index", 0, 1, Int64.Type),
    #"Added Index1" = Table.AddIndexColumn(#"Added Index", "Index.1", 1, 1, Int64.Type),
    #"Merged Queries" = Table.NestedJoin(#"Added Index1", {"Index"}, #"Added Index1", {"Index.1"}, "Added Index1", JoinKind.LeftOuter),
    #"Expanded Added Index1" = Table.ExpandTableColumn(#"Merged Queries", "Added Index1", {"Units Sold"}, {"Previous"}),
    #"Sorted Rows" = Table.Sort(#"Expanded Added Index1",{{"Index", Order.Ascending}}),
    #"Removed Columns" = Table.RemoveColumns(#"Sorted Rows",{"Index", "Index.1"})
in
    #"Removed Columns"
	
//Return Previous Row Value in Power query (BI Gorilla)
https://www.youtube.com/watch?v=Hc3d8rMSXcQ

//ListSheets
=REPLACE(GET.WORKBOOK(1),1,FIND("]",GET.WORKBOOK(1)),"")

//Count WorkingDays between Dates
=SWITCH([Day Of Week Number],7,0,1,0,1) // New Column in Calendar Table
=CALCULATE(SUM('Calendar'[IsWeekday]), DATESBETWEEN('Calendar'[Date],Completed[uploadeddate],Completed[secondprocessorcompleteddate])) // New Column in Data Table
= [Date]+1-WEEKDAY([Date]-7) //Start of Weeks (Sunday)

//Comerica NBK
=IF(F14>DATE(2023,9,30),0,
 IF(F14>DATE(2023,6,30),500000,
 IF(F14>DATE(2023,3,31),1000000,"na")))
 
 //GROUP LIST
 Change List.Sum to Text.Combine...
 = Table.Group(#"Filtered Rows1", {"executivelevelanalysisid"}, {{"Reviewers", each List.Sum([fullname],","), type text}})
 = Table.Group(#"Filtered Rows1", {"executivelevelanalysisid"}, {{"Reviewers", each Text.Combine([fullname],","), type text}})
 //https://www.youtube.com/watch?v=9z6qhaxas4k
 
 //Week Of
 = Date.StartOfWeek (<date>)
 
//List.Contains
each (List.Contains(ClientList,[Name]) = true)),

//Excel Manual Arrays
{"one";"two";"three"}

//Convert time to Base36
=BASE(ROUND(C8*10000,0),36)
=DECIMAL(=DECIMAL(D10,36))

//CALENDARAUTO Table
Calendar = ADDCOLUMNS(CALENDARAUTO()
,"Year",YEAR([Date])
,"YYYYMM",(YEAR([Date])*100)+MONTH([Date])
,"YYYYWW",(YEAR([Date])*100)+WEEKNUM([Date])
,"MonthNbr",MONTH([Date])
,"Month",FORMAT(MONTH([Date]),"mmm")
,"Quarter","Q"&QUARTER([Date])
,"WeekOf",[Date]+1-WEEKDAY(([Date]-7) //Sun-Sat
 )

//CALENDAR Table
//Calendar = ADDCOLUMNS(CALENDARAUTO() 
//Calendar = ADDCOLUMNS(CALENDAR(MIN(Table[DateColumn]),MAX(Table[DateColumn])) 
Calendar = ADDCOLUMNS(CALENDAR(EOMONTH(TODAY(),-60)+1,EOMONTH(TODAY(),0)) 
,"Year",YEAR([Date])
,"YYYYMM",(YEAR([Date])*100)+MONTH([Date])
,"YYYYWW",(YEAR([Date])*100)+WEEKNUM([Date])
,"MonthNbr",MONTH([Date])
,"Month",FORMAT([Date],"mmm")
,"Quarter","Q"&QUARTER([Date])
,"WeekOf",[Date]+1-WEEKDAY(([Date]-7)) //Sun-Sat
)
//,"WeekOf",[Date]+1-WEEKDAY(([Date]-1) Mon-Sun

//Timestamps
=TEXT(SUM((YEAR(NOW())*(10^8)) ,(MONTH(NOW())*(10^6)),(DAY(NOW())*(10^4)),(HOUR(NOW())*(10^2)),(MINUTE(NOW()))                     ),"0000-00-00-0000")
=TEXT(SUM((YEAR(NOW())*(10^10)),(MONTH(NOW())*(10^8)),(DAY(NOW())*(10^6)),(HOUR(NOW())*(10^4)),(MINUTE(NOW())*(10^2)),(SECOND(NOW()))),"00000000-000000")

=BASE(SUM((YEAR(NOW())*(10^8)) ,(MONTH(NOW())*(10^6)),(DAY(NOW())*(10^4)),(HOUR(NOW())*(10^2)),(MINUTE(NOW()))                   ),36)
=BASE(SUM((YEAR(NOW())*(10^10)),(MONTH(NOW())*(10^8)),(DAY(NOW())*(10^6)),(HOUR(NOW())*(10^4)),(MINUTE(NOW())*(10^2)),(SECOND(NOW()))),36)

/*Calendar Table*/
{Number.From(List.Min(Table[Date]))..Number.From(List.Max(Table[Date]))}

/*Using Or in Calculate Function*/
=CALCULATE([Table],Table[Column] in {"criteria1","criteria2"} )
=CALCULATE([Table],Table[Column] = "criteria1" || Table[Column] = "criteria2")
