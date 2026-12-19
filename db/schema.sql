-- HarbourView Estates - CREATE TABLE SCRIPT
-- Creates the tables, keys and constraints for the database


--Branches: stores the companies branches and contact details

CREATE TABLE Branches (
    Branch_ID SERIAL PRIMARY KEY,
    Branch_Name VARCHAR(50) NOT NULL,
    Branch_Address VARCHAR(100) NOT NULL,
    Branch_Postcode VARCHAR(10) NOT NULL,
    Branch_Phone_Num VARCHAR(20) NOT NULL,
    Branch_Email VARCHAR(100) NOT NULL,

    CONSTRAINT uq_branch_email UNIQUE (Branch_Email)
);

-- Property owners: Stores people who own one or more property and holds their contact details

CREATE TABLE Property_Owners (
    Owner_ID SERIAL PRIMARY KEY,
    Owner_Name VARCHAR(50) NOT NULL,
    Owner_Surname VARCHAR(50) NOT NULL,
    Owner_Phone_Num VARCHAR(20) NOT NULL,
    Owner_Email VARCHAR(100) NOT NULL,

    CONSTRAINT uq_owner_email UNIQUE (Owner_Email)
);

-- Clients: Stores the clients that are registered with the agency, and contact information for them

CREATE TABLE Clients (
    Client_ID SERIAL PRIMARY KEY,
    Client_Name VARCHAR(50) NOT NULL,
    Client_Surname VARCHAR(50) NOT NULL,
    Client_Email VARCHAR(100) NOT NULL,
    Client_Phone_Num VARCHAR(20) NOT NULL,
    Registration_Date DATE NOT NULL DEFAULT CURRENT_DATE,

    CONSTRAINT uq_client_email UNIQUE (Client_Email)
);

-- Agents: Stores the agents and what branch they work for

CREATE TABLE Agents (
    Agent_ID SERIAL PRIMARY KEY,
    Branch_ID INT NOT NULL,
    Agent_Name VARCHAR(50) NOT NULL,
    Agent_Surname VARCHAR(50) NOT NULL,
    Agent_Job_Role VARCHAR(25) NOT NULL,
    Agent_Phone_Num VARCHAR(20) NOT NULL,
    Agent_Email VARCHAR(100) NOT NULL,

    CONSTRAINT fk_agents_branch
        FOREIGN KEY (Branch_ID)
        REFERENCES Branches(Branch_ID),

    CONSTRAINT uq_agent_email UNIQUE (Agent_Email)
);

-- Properties: Stores the properties being managed by the agency 

CREATE TABLE Properties (
    Prop_ID SERIAL PRIMARY KEY,
    Branch_ID INT NOT NULL,
    Tenancy_Type VARCHAR(10) NOT NULL,
    Property_Info VARCHAR(250),
    Postcode VARCHAR(10) NOT NULL,
    Is_Active BOOLEAN NOT NULL DEFAULT TRUE,
    Listing_Date DATE NOT NULL,
    Property_Size INT NOT NULL,
    Bedrooms_Count INT NOT NULL,
    Property_Type VARCHAR(20) NOT NULL,
    Address_Line VARCHAR(100) NOT NULL,
    EPC_Rating CHAR(1),
    Price DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_properties_branch
        FOREIGN KEY (Branch_ID)
        REFERENCES Branches(Branch_ID),

    CONSTRAINT chk_property_tenancy_type
        CHECK (Tenancy_Type IN ('Sale', 'Let')),

    CONSTRAINT chk_property_epc_rating
        CHECK (EPC_Rating IN ('A', 'B', 'C', 'D', 'E', 'F', 'G')),

    CONSTRAINT chk_property_size
        CHECK (Property_Size >= 0),

    CONSTRAINT chk_bedrooms_count
        CHECK (Bedrooms_Count >= 0),

    CONSTRAINT chk_property_price
        CHECK (Price > 0)
);

-- Maintenance: Stores the maintenance requests for the properties

CREATE TABLE Maintenance (
    Req_ID SERIAL PRIMARY KEY,
    Prop_ID INT NOT NULL,
    Req_Date DATE NOT NULL,
    Req_Info VARCHAR(250) NOT NULL,
    Req_Status VARCHAR(15) NOT NULL DEFAULT 'Open',
    Req_Cost DECIMAL(10,2),
    Completed_Date DATE,

    CONSTRAINT fk_maintenance_property
        FOREIGN KEY (Prop_ID)
        REFERENCES Properties(Prop_ID),

    CONSTRAINT chk_maintenance_status
        CHECK (Req_Status IN ('Open', 'In Progress', 'Completed')),

    CONSTRAINT chk_maintenance_cost
        CHECK (Req_Cost > 0),

    CONSTRAINT chk_completed_date
        CHECK (Completed_Date >= Req_Date)
);

-- Property ownership: Links properties to their owners and shows how much of it they own 

CREATE TABLE Property_Ownership (
    Owner_ID INT NOT NULL,
    Prop_ID INT NOT NULL,
    Ownership_Pct DECIMAL(5,2) NOT NULL,
    Ownership_Start_Date DATE NOT NULL,

    CONSTRAINT pk_property_ownership
        PRIMARY KEY (Owner_ID, Prop_ID),

    CONSTRAINT fk_property_ownership_owner
        FOREIGN KEY (Owner_ID)
        REFERENCES Property_Owners(Owner_ID),

    CONSTRAINT fk_property_ownership_property
        FOREIGN KEY (Prop_ID)
        REFERENCES Properties(Prop_ID),

    CONSTRAINT chk_ownership_pct
        CHECK (Ownership_Pct > 0 AND Ownership_Pct <= 100)
);

-- Price log: Records the old and new prices of the properties 

CREATE TABLE Price_Log (
    Log_ID SERIAL PRIMARY KEY,
    Prop_ID INT NOT NULL,
    Old_Price DECIMAL(10,2) NOT NULL,
    New_Price DECIMAL(10,2) NOT NULL,
    Change_Date DATE NOT NULL,

    CONSTRAINT fk_price_log_property
        FOREIGN KEY (Prop_ID)
        REFERENCES Properties(Prop_ID),

    CONSTRAINT chk_old_price
        CHECK (Old_Price > 0),

    CONSTRAINT chk_new_price
        CHECK (New_Price > 0)
);

-- Requirements: Stores the clients Requirements (clients can have multiple Requirements)

CREATE TABLE Requirements (
    Requirement_ID SERIAL PRIMARY KEY,
    Client_ID INT NOT NULL,
    Tenancy_Type VARCHAR(10) NOT NULL,
    Property_Type VARCHAR(20) NOT NULL,
    Min_Bedrooms INT NOT NULL,
    Max_Price DECIMAL(10,2) NOT NULL,
    Preferred_Area VARCHAR(50) NOT NULL,
    Notes VARCHAR(255),

    CONSTRAINT fk_requirements_client
        FOREIGN KEY (Client_ID)
        REFERENCES Clients(Client_ID),

    CONSTRAINT chk_requirement_tenancy_type
        CHECK (Tenancy_Type IN ('Sale', 'Let')),

    CONSTRAINT chk_min_bedrooms
        CHECK (Min_Bedrooms >= 0),

    CONSTRAINT chk_max_price
        CHECK (Max_Price > 0)
);

-- Viewings: Stores the properties viewing bookings, and the agent responsible 

CREATE TABLE Viewings (
    Booking_ID SERIAL PRIMARY KEY,
    Prop_ID INT NOT NULL,
    Viewing_Status VARCHAR(10) NOT NULL DEFAULT 'Booked',
    Viewing_Date DATE NOT NULL,
    Viewing_Time TIME NOT NULL,
    Agent_ID INT NOT NULL,

    CONSTRAINT fk_viewings_property
        FOREIGN KEY (Prop_ID)
        REFERENCES Properties(Prop_ID),

    CONSTRAINT fk_viewings_agent
        FOREIGN KEY (Agent_ID)
        REFERENCES Agents(Agent_ID),

    CONSTRAINT chk_viewing_status
        CHECK (Viewing_Status IN ('Booked', 'Completed', 'Cancelled'))
);

-- Clients viewings: Links clients viewings and records the attendance and feedback
-- Future viewings or not yet attended viewings use Attended = FALSE

CREATE TABLE Clients_Viewings (
    Client_ID INT NOT NULL,
    Booking_ID INT NOT NULL,
    Attended BOOLEAN NOT NULL,
    Client_Feedback VARCHAR(255),
    Client_Follow_Up BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT pk_clients_viewings
        PRIMARY KEY (Client_ID, Booking_ID),

    CONSTRAINT fk_clients_viewings_client
        FOREIGN KEY (Client_ID)
        REFERENCES Clients(Client_ID),

    CONSTRAINT fk_clients_viewings_booking
        FOREIGN KEY (Booking_ID)
        REFERENCES Viewings(Booking_ID)
);

-- Offers: Stores offers made by the clients for properties, and the agent handling the offer.

CREATE TABLE Offers (
    Offer_ID SERIAL PRIMARY KEY,
    Client_ID INT NOT NULL,
    Offer_Date DATE NOT NULL,
    Offer_Amount DECIMAL(10,2) NOT NULL,
    Contract_Start DATE,
    Contract_End DATE,
    Offer_Status VARCHAR(10) NOT NULL DEFAULT 'Pending',
    Prop_ID INT NOT NULL,
    Agent_ID INT NOT NULL,

    CONSTRAINT fk_offers_client
        FOREIGN KEY (Client_ID)
        REFERENCES Clients(Client_ID),

    CONSTRAINT fk_offers_property
        FOREIGN KEY (Prop_ID)
        REFERENCES Properties(Prop_ID),

    CONSTRAINT fk_offers_agent
        FOREIGN KEY (Agent_ID)
        REFERENCES Agents(Agent_ID),

    CONSTRAINT chk_offer_amount
        CHECK (Offer_Amount > 0),

    CONSTRAINT chk_offer_status
        CHECK (Offer_Status IN ('Pending', 'Accepted', 'Rejected', 'Withdrawn')),

    CONSTRAINT chk_contract_dates
        CHECK (
            Contract_End IS NULL
            OR Contract_Start IS NULL
            OR Contract_End > Contract_Start
        ),

    CONSTRAINT chk_contract_status
        CHECK (
            Offer_Status = 'Accepted'
            OR (Contract_Start IS NULL AND Contract_End IS NULL)
        )
);

-- Counter offers: Stores any counter offers made

CREATE TABLE Counter_Offers (
    Counter_Offer_ID SERIAL PRIMARY KEY,
    Offer_ID INT NOT NULL,
    Counter_Offer_Amount DECIMAL(10,2) NOT NULL,
    Counter_Offer_Status VARCHAR(10) NOT NULL,
    Counter_Offer_Date DATE NOT NULL,

    CONSTRAINT fk_counter_offers_offer
        FOREIGN KEY (Offer_ID)
        REFERENCES Offers(Offer_ID),

    CONSTRAINT chk_counter_offer_amount
        CHECK (Counter_Offer_Amount > 0),

    CONSTRAINT chk_counter_offer_status
        CHECK (
            Counter_Offer_Status IN ('Pending', 'Accepted', 'Rejected')
        )
);
