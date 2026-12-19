--Query1:
--Shows the property, agent and client for each viewing 
--Allows the agency to see who is viewing each property and whos responsible for the meeting
--Business question: Which clients are viewing each property, and which agent is responsible for the viewing?

SELECT
    p.Address_Line AS "Address line",
    a.Agent_Name AS "Agent Name",
    a.Agent_Surname AS "Agent Surname",
    c.Client_Name AS "Client Name",
    c.Client_Surname AS "Client Surname",
    v.Viewing_Date AS "Viewing Date",
    v.Viewing_Time AS "Viewing Time"
FROM Viewings v
JOIN Properties p
    ON v.Prop_ID = p.Prop_ID
JOIN Agents a
    ON v.Agent_ID = a.Agent_ID
JOIN Clients_Viewings cv
    ON v.Booking_ID = cv.Booking_ID
JOIN Clients c
    ON cv.Client_ID = c.Client_ID
ORDER BY v.Viewing_Date, v.Viewing_Time;
