--Query3:
--Finds agents that are handling more than one sale offer and calculates the total value of all the sale offers,
--This helps the agency compare the number and value, of sale offers being handled by each agent
--Business question: Which agents are handling more than one sale offer, and what is the total value of those sale offers?

SELECT
    a.Agent_Name AS "Agent Name",
    a.Agent_Surname AS "Agent Surname",
    COUNT(o.Offer_ID) AS "Number Of Sale Offers",
    SUM(o.Offer_Amount) AS "Total Sale Offer Value (£)"
FROM Agents a
JOIN Offers o
    ON a.Agent_ID = o.Agent_ID
JOIN Properties p
    ON o.Prop_ID = p.Prop_ID
WHERE p.Tenancy_Type = 'Sale'
GROUP BY
    a.Agent_ID,
    a.Agent_Name,
    a.Agent_Surname
HAVING COUNT(o.Offer_ID) > 1
ORDER BY
    "Number Of Sale Offers" DESC,
    "Total Sale Offer Value (£)" DESC;
