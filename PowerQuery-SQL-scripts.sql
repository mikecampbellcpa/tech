--ELA View
select ela.id, ela.templateid, e.description as ela_type, f.name, createddate, completeddate, statusid, e2. resultid, o.description as result
from executivelevelanalyses ela
join executivelevelanalysistemplates e on ela.templateid = e.id
join financialinstitutions f on ela.financialinstitutionid = f.id
join executivelevelanalysisstatuses e2 on ela.statusid = e2.id
join oversightmanagementresults o on ela.resultid = o.id

--Clients
select f.id, f.name, f.relationshipmanagerid, f.relationshipspecialistid
from financialinstitutions f
join financialinstitutiontypes f2 on f.typeid = f2.id

--CONTACTS
select c.id, c.firstname, c.lastname, c.jobdescription, c2.emailaddress
from contacts c
join contactemails c2 on c.id = c2.contactid
where c2.emailaddress like ('%@venminder.com%')

--VENDORS
select v.id, v.name, v.includeinvenminderexchange, v.fulfillmentvendortypeid
from vendors v

--UNDER REVIEW
select
	c.id, c.firstname, c.lastname,
	e.statusname,
	u.executivelevelanalysisid,
	u.lastupdateddate,
    ce.emailaddress
from executivelevelanalysisunderreviewitems u
	join contacts c on u.contactid = c.id
    join contactemails ce on c.id = ce.contactid
	join executivelevelanalysisreviewstatuses e on e.id = u.executivelevelanalysisreviewstatusid
where u.executivelevelanalysisreviewstatusid not in ('af1c600b-0609-41eb-bf80-dfdbdbcf0bcc') --complete
and ce.emailaddress in (
    'Hershey.Long@venminder.com',
    'beacher.ward@venminder.com',
    'chris.grant@venminder.com',
    'erica.lane@venminder.com',
    'jeff.theis@venminder.com',
    'mike.meeks@venminder.com',
    'noel.showers@venminder.com',
    'travis.helton@venminder.com',
    'tyler.helton@venminder.com',
    'mike.campbell@venminder.com',
    'John.burton@venminder.com',
    'greg.bowers@venminder.com',
    'Thoppil.Sukumaran@venminder.com',
	'Jennifer.Buckner@venminder.com'
    )
	

--UNDER REVIEW HISTORY
select 
     h.executivelevelanalysisid
    ,h.contactid
    ,h.executivelevelanalysisreviewstatusid
    ,h.lastupdateddate
    ,h.lastupdatedbyid
    ,h.deleted
    ,concat( trim(c.firstname), ' ', trim(c.lastname))
    ,es.statusname
    ,e2.completeddate
    ,e3.name as elatype
from history.executivelevelanalysisunderreviewitems_history h
join dbo.contacts c on h.lastupdatedbyid = c.id
join contactemails ce on c.id = ce.contactid
join executivelevelanalysisreviewstatuses es on es.id = h.executivelevelanalysisreviewstatusid
join executivelevelanalyses e2 on e2.id = h.executivelevelanalysisid
join executivelevelanalysistemplates e3 on e2.templateid = e3.id
where e2.lastupdateddate >= current_date - interval '1 year'
and ce.emailaddress like ('%@venminder.com%')




--ELA QUEUE
select
    e.id as elaid
    ,e2.name as elatype
    ,e.createddate
    ,e.completeddate
    ,e.lastupdateddate
    ,f.name as client
    ,concat(v.name,v2.name) as vendor
    ,p.name as product
    ,e.reviewlevel
    ,concat(trim(c.firstname), ' ', trim(c.lastname)) as reviewer
    ,concat(trim(c2.firstname), ' ', trim(c2.lastname)) as lastupdatedby
    ,e2.description as elastatus
    ,u2.statusname as reviewstatus
    ,u.contactid as reviewerid
    ,concat(v.name,v2.name) as vendor
    ,concat(v.id,v2.id) as vendorid
from executivelevelanalyses e
left join executivelevelanalysistemplates e2 on e.templateid = e2.id
left join executivelevelanalysisstatuses e3 on e.statusid = e3.id
left join financialinstitutions f on e.financialinstitutionid = f.id
left join executivelevelanalysisunderreviewitems u on e.id = u.executivelevelanalysisid
left join executiveLevelanalysisreviewstatuses u2 on u.executivelevelanalysisreviewstatusid = u2.id
left join contacts c on u.contactid = c.id
left join contacts c2 on e.lastupdatedbyid = c2.id
--VENDOR
left join executivelevelanalysislinks e4 on e.id = e4.executivelevelanalysisid and e4.entitytype = 'V'
left join vendors v on e4.entityid = v.id
left join executivelevelanalysislinks e5 on e.id = e5.executivelevelanalysisid and e5.entitytype = 'VP'
left join vendordatacenterproducts p on p.id = e5.entityid
left join vendors v2 on p.vendorid = v2.id
--VENDOR
where f.dcstatusid in (0,1,2,3,4)
	AND (e.completeddate >= current_date - interval '12 weeks'
		OR e.createddate >= current_date - interval '12 weeks')

/* ALT FILTER
where e.statusid not in (
	'69c7323c-d576-40ab-8d55-fd29b583a0b3', /*Cancel*/
    'a1c690b8-8239-4a8d-9b7c-a95191083d27', /*Complete*/
    '16d00754-e35b-4af1-b930-cbb3d1dbf5b2'  /*Cancelled and Dismissed*/
	)
	*/
/*
and ur.contactid in ('1aa2b0e3-a956-4464-9ce1-0e7eaa21974c','d9a3ca75-c3de-431c-ad14-fefc6bb5e27d', 'fcb402fe-c08c-477e-bde0-d554db26ca4c') -- Mike Campbell
order by createddate

where iscomplete = '0'
limit 25
*/

--DUPLICATES
select e.id, e.executivelevelanalysisid 
from executivelevelanalysisdatas e
where e.ExecutiveLevelAnalysisDataTypeID = 'EA70CB79-E9C9-4FDD-B926-E1741BD3B70F'
    and e.value = 'true'
    and e.deleted = 'false'
    and e.lastupdateddate >= '2021-01-01'


--PRINT ALL TABLES
SELECT table_schema,table_name,column_name,data_type
FROM information_schema.columns
WHERE table_schema = 'dbo' or table_schema = 'history'
order by 1, 2, 3;


--BETA
select e.*, c.firstname, c.lastname, es.statusname, e2.completeddate, e3.description, e3.name
from history.executivelevelanalysisunderreviewitems_history e
join dbo.contacts c on e.lastupdatedbyid = c.id
join contactemails ce on c.id = ce.contactid
join executivelevelanalysisreviewstatuses es on es.id = e.executivelevelanalysisreviewstatusid
join executivelevelanalyses e2 on e2.id = e.executivelevelanalysisid
join executivelevelanalysistemplates e3 on e2.templateid = e3.id
where e2.completeddate is not null
and e.lastupdateddate > '2023-03-01'
and ce.emailaddress like ('%venminder.com%')

--CLIENT STATUS
select id, name, dcstatusid
	,case 
	when dcstatusid=0 then 'Current Client'
	when dcstatusid=1 then 'Former Client'
	when dcstatusid=2 then 'Paid Test'
	when dcstatusid=3 then 'One-time only'
	when dcstatusid=4 then 'Other'
	when dcstatusid=5 then 'Prospect'
	else 'Unknown' end as StatusText
from financialinstitutions as f
where f.dcstatusid in (
	0 -- current
	,1 -- former client
	,2 -- paid
	,3 -- one-time
	);

--CLIENT COUNT	
select
	d.id id
    ,d.description
	,count(f.dcstatusid) as total
from financialinstitutions f
left join dcstatuses d on f.dcstatusid = d.id
group by f.dcstatusid ,d.id ,d.description
--order by f.dcstatusid ,d.id ,d.description
union
select
    99 as id
    ,'Total' as description
    ,count(id) as total
from financialinstitutions f
order by id;

/*
select
    case when dcstatusid=0 then '0 Current Client'
	when dcstatusid=1 then '1 Former Client'
	when dcstatusid=2 then '2 Paid Test'
	when dcstatusid=3 then '3 One time only'
	when dcstatusid=4 then '4 Other'
	when dcstatusid=5 then '5 Prospect'
    when dcstatusid=6 then '6 Internal Test Client'
	else 'Unknown' end as StatusText
	,count(dcstatusid)
from financialinstitutions
group by StatusText
order by StatusText
	*/
	
	
--SERVICE ORDER COMMENTS
select s.description,s.addeddate,s.addedbyid,s.serviceorderitemid,s.serviceorderid,s2.executivelevelanalysisid
from serviceordercomments s
left outer join serviceorderitems s2 on s.serviceorderitemid = s2.id
where  s.addeddate >= current_date - interval '3 months'
order by s.addeddate desc

--Vendor Success - ELA Queue
select
	et.name as ELA_Type
	,et.description
	,e.createddate
	,f.name as client
	,concat(c.firstname, ' ', c.lastname) as assignedto
	,e2.description as status
	,f.servicespecialistid
	,concat(c2.firstname, ' ', c2.lastname) as servicespecialist
	,ur.contactid as assignedtoid
    ,s.id serviceorderitemid
from executivelevelanalyses e
left join financialinstitutions f on e.financialinstitutionid = f.id
left join executivelevelanalysistemplates et on e.templateid = et.id
left join executivelevelanalysisunderreviewitems ur on e.id = ur.executivelevelanalysisid
left join executivelevelanalysisstatuses e2 on e.statusid = e2.id
left join contacts c on ur.contactid = c.id
left join contacts c2 on f.servicespecialistid = c2.id
left join serviceorderitems s on e.id = s.executivelevelanalysisid
where e.statusid not in ( '69c7323c-d576-40ab-8d55-fd29b583a0b3','a1c690b8-8239-4a8d-9b7c-a95191083d27','16d00754-e35b-4af1-b930-cbb3d1dbf5b2' )
    and f.dcstatusid in (0,1,2,3,4)
	
	
--Vendor Success - Service Specialists
select distinct (servicespecialistid),c.firstname,c.lastname
from financialinstitutions
join contacts c on financialinstitutions.servicespecialistid = c.id
where dcstatusid in (0,1,2,3,4)

--ELA HISTORY
with
ela as ( --using group by to eliminate duplicate timestamps
	select
		id as elaid
		,lastupdateddate
		,lastupdatedbyid
		,statusid
		,statuschangedate
	from History.ExecutiveLevelAnalyses_History
	where lastupdateddate >= current_date - interval '1 months'
	group by lastupdateddate, lastupdatedbyid, id, statusid, statuschangedate
	order by id, lastupdateddate desc
	),
c1 as --contacts
(
	select 
		c.id
		,concat(trim(firstname), ' ', trim(lastname)) as updatedby
		,c2.emailaddress as email
	from contacts c
	join contactemails c2 on c.id = c2.contactid
	where c2.emailaddress like ('%@venminder.com%')
	),
s1 as --statuses
(
	select 
		id as statusid
		,description as status
	from ExecutiveLevelAnalysisStatuses
	)

select 
	ela.elaid
	,ela.lastupdateddate
	,ela.statuschangedate
	,s1.status
	,c1.updatedby
    ,ela.lastupdatedbyid
from ela
left join c1 on ela.lastupdatedbyid = c1.id
left join s1 on ela.statusid = s1.statusid

	
/*ELA STATUSES ()
 0 | 00000000-0000-0000-0000-000000000000 | Legacy
 1 | 6654e59f-e167-4203-9479-f24bb7187eff | New Order
 2 | cca5dc5c-6dc9-4584-bb47-a930674e52fd | Waiting for Information (Client)
 3 | 34cfcb14-4c89-4eef-a5e2-36492d6aa292 | Waiting for Information (Vendor Specialist)
 4 | a04e148d-2f20-485e-8345-91903190852c | Attention Required (Vendor Specialist)
 4 | bae2b46e-7c90-4cc9-8283-5591c2eb5670 | Waiting for Information (Partner Relationship)
 5 | 5ebf90b5-4655-4143-b85b-9b330c87a07d | Under Review (CISSP)
 6 | 84655454-50e3-47b4-b295-289e5c5e5bf2 | Under Review (Venminder Specialist)
 7 | 0a468277-4022-4f25-8ce3-aa60b5c175bf | Ready to Complete
 8 | 69c7323c-d576-40ab-8d55-fd29b583a0b3 | Cancel
 9 | a1c690b8-8239-4a8d-9b7c-a95191083d27 | Complete
10 | 16d00754-e35b-4af1-b930-cbb3d1dbf5b2 | Cancelled and Dismissed
11 | 2c8b8ff0-a734-41a3-9a7f-b0e8927b96cb | New Client Information Available
12 | ae339651-f103-44c9-a872-95cb847940c9 | Under Review (Contracting)
13 | 757e910c-a7f9-4c58-9135-379877bc3ca9 | Under Review (Paralegal)
14 | 999a94ab-ae16-4635-a941-b051623a7c02 | Under Review (CPA)
15 | c3fe19fc-2377-451a-a559-1bcc6e12646d | Under Review (PKM)
16 | 57105d47-d1f3-4528-99f7-473b32aa51a4 | Attention Required (Payment Failed)
17 | c9f5f6a6-cecb-419a-b0b4-5bbbc1cdc32f | Pending
18 | 9d0bc0d8-970a-47f7-85d6-65856480e474 | Under Review (Venmonitor SME)
19 | cf0ea270-3c32-4020-94c7-b08ec5edec60 | Waiting for Information (Service Specialist)

*/

/*UNDER REVIEW STATUSES (executivelevelanalysisreviewstatuses)
 1 | 00000000-0000-0000-0000-000000000000 | Unassigned
 2 | 09915f3e-faad-41a2-ad12-0e37ce579fbc | RUSH
 3 | 617c1706-a934-4154-a9e7-f7e2f593729e | Awaiting final review by CISSP
 4 | 8859d584-8c9c-4948-92a1-96544095c80f | Need Vendor Specialist attention
 5 | a256abb6-6976-4a25-b263-e59006c59d2d | Ready for specialist review
 6 | af1c600b-0609-41eb-bf80-dfdbdbcf0bcc | Complete
 7 | f1e8d21b-cd5b-4831-870f-6f0424d40da9 | Needs re-review
*/



--Sandbox
SELECT a, b
FROM t1
INNER JOIN (
   -- subquery here:
   SELECT x1, y1
   FROM t2
   WHERE ...
) AS some_alias
WHERE t1.x = some_alias.x1
  AND t1.y = some_alias.y1;

--temp tables using with
with
temp1 as (select a,b from t1),
temp2 as (select c,d from t2)
select temp1.a,temp2.a from temp1
left join temp1 on temp1.a = temp2.c 

--TIMEZONES
(t.datecolumn at time zone 'UTC')::timestamp as t.datecolumn
((t.datecolumn at time zone 'UTC') at time zone 'EDT')::timestamp as t.datecolumn

/*Customer Orders with Transaction Details*/
with 
	cd as
    (
        select c2.customerorderid,c2.createddate as createddate2,c2.effectivedate,c2.annualprice,c2.monthlyprice,c2.term,c2.autorenewalterm,
               row_number() over (partition by c2.customerorderid order by c2.effectivedate desc) as rn2
        from customerordertransactiondetails c2
    ),

    co as
    (
        select f.id,f.name,c1.id coid,c1.createddate as createddate1,c1.originaleffectivedate,c1.expirationdate,c.firstname,c.lastname,
               row_number() over (partition by c1.owningentityid order by c1.originaleffectivedate desc) as rn1
        from customerorders c1
        left join financialinstitutions f on f.id = c1.owningentityid
        left join contacts c on c.id = f.servicespecialistid
        where f.dcstatusid = 7
    )

select *
from co
left join cd on cd.customerorderid = co.coid
where co.rn1 = 1 and cd.rn2 = 1
order by cd.annualprice desc

/*Vendor Specialists*/
left join documentacquisitionspecialistvendors v3 on v2.id = v3.vendorid


/*Vendor Data Center Products*/
left join executivelevelanalysislinks e2 on e.id = e2.executivelevelanalysisid and e2.entitytype ='VP'
left join vendordatacenterproducts p on e2.entityid = p.id
 

--CISSP TEAM
select distinct u.lastupdatedbyid, (concat(c.firstname,' ',c.lastname))
from history.executivelevelanalysisunderreviewitems_history u
left join contacts c on u.lastupdatedbyid = c.id
where u.executivelevelanalysisreviewstatusid in (
    '617c1706-a934-4154-a9e7-f7e2f593729e'
    ,'af1c600b-0609-41eb-bf80-dfdbdbcf0bcc'
    )
and u.lastupdateddate >= current_date - interval '3 months'
/*
lastupdatedbyid,concat
29ceb92f-55f4-42ae-a5a9-9d5772f76650,Jeff Theis
401d751a-5fdf-4a60-ba4c-6c9768b499e0,Mike Meeks
544a1740-9153-4889-9b54-1cceb7d7cb7e,Napoleon Williams
6959aea5-8775-4761-a07a-31f5b2fd345e,Erica  Lane
7b99827d-7267-4265-af10-275bff32cfda,Noel Showers
8ce5568c-ca53-42f1-9cc6-745db4d1fe1e,Beacher Ward
9b99c02d-4f90-43e3-9706-313f1bcf9ad8,Donnie Long
a36858ff-558d-4ddd-89eb-72e6689f63b8,Chris Grant
abf4550c-f4a3-4ef4-aba0-e02e87e7c8bc,Lisa-Mae Hill
bd325db2-f457-444e-b50e-298c403d1f23,Travis  Helton
dc2f961b-75c3-45f2-9de6-8b373d0f9f9f,Lucas Gauna
ddd6ea39-c3c0-472e-a1b3-320093f9ce5c,Tyler Helton
*/

--CLIENT LIST
select
    f.id as clientid
    ,f.name as clientname
    ,s.description as status
    ,concat(trim(c.firstname),' ',trim(c.lastname)) as relationshipmanager
    ,concat(trim(c2.firstname),' ',trim(c2.lastname)) as relationshipspecialist
    ,concat(trim(c3.firstname),' ',trim(c3.lastname)) as servicespecialist
    ,concat (trim(f.address1),' ',trim(f.address2)) as address
    ,f.city
    ,f.state
    ,f.zipcode5 as zip
    ,f2.description as type
    ,f.uri as website
    ,f.comments
from financialinstitutions f
left join financialinstitutiontypes f2 on f.typeid = f2.id
left join dcstatuses s on f.dcstatusid = s.id
left join contacts c on f.relationshipmanagerid = c.id
left join contacts c2 on f.relationshipspecialistid = c2.id
left join contacts c3 on f.servicespecialistid = c3.id
where dcstatusid not in (0,5,6)

--DATE TRUNC
date_trunc('month',current_date)

--TOP X 
with clientlist as (
select id,clientid,rundate,expectedexpirationdate as expectedexpdate1
,row_number() over (partition by clientid order by rundate desc) as rn
from clientusagenumbers
)

select c.*
from clientlist c
left join financialinstitutions f on c.clientid = f.id
where f.dcstatusid = 7
and rn = 1;

/*YYYY-MM*/
select to_char(current_date,'YYYYMM');
select to_char(current_date,'YYYY-MM');