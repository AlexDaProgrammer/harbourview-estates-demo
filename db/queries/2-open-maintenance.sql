--Query2:
--Shows which maintenance requests are still open and which properties have been waiting the longest
--Bussiness question: Which maintenance requests are still open and which properties have been waiting the longest for their requests to be completed?

SELECT
    m.Req_ID AS "Request ID",
    p.Prop_ID AS "Property ID",
    p.Address_Line AS "Address Line",
    m.Req_Date AS "Request Date",
    m.Req_Status AS "Status",
    m.Req_Info AS "Maintenance Details"
FROM Maintenance AS m
JOIN Properties AS p
    ON m.Prop_ID = p.Prop_ID
WHERE m.Req_Status <> 'Completed'
ORDER BY m.Req_Date ASC;
