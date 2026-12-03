# Productivity and states of the world

## Executive summary
We want to empirically show that a firm's productivity now depends on (1) technology and (2) a bet they made in the past regarding future potential states of the world. Firms position themselves at time t while thinking of t+s, and in t+s there is uncertainty about what the world is going to look like, AKA there are many potential future states of the world. Firms position themselves relative to these future states not just because of their likelihood, but because of each states' stochastic discount factor (~ marginal utility in that scenario). If the SDF is high, an extra unit of the production of that firm is very valuable.

Currently there is a model and now we want to find the empirics to back it up. There are 2 ways to show it:
1. Show that when the probability of future events change firms reallocate capital (we want to show that when the probability of X changes, capital react in a measurable way) (_forward looking behavior of firms_)
2. Show that when a shock hits, firms that were more exposed to that state of the world increased TFP (_"backward induction"_)
    - How do we measure exposure to states? _I would say it has to do with capital accumulation, but the type of capital we look at depends on the shock, and is something we will have to determine once we have the shock we want to look at. E. g with COVID, exposure to the shock was having RNAm tecnology._

**Ideal set-up**
1. Something changes the probability of an event, some firms react and others do not, 
2. The state is realized or not  so
    - Event is realized: those that positioned themselves have a TFP change
    - Event is not realized: those that positioned do not have a TFP change 


We have to find data (establishment/firm level) on sectors that look at the states of the world
- Which sectors are more forward looking

Places to look at:
- Energy: 
    - in energy literature dp they look at TFP and talk about states of the world?
    - ideally plant level data of their capital and production
    - ENERGY GENERATION IN US OR EUROPE MIGHT HAVE OPEN DATA AT THE PLANT LEVEL (ENERGY GENERATED AT WHAT PRICE?)
- Gas stations
- Bloomberg > Bloomberg terminals are available in Doriot & Tanoto Research & Learning Hubs only. In the Tanoto Research & Learning Hub, use the designated computer in the Financial & Research Data Circle (INSEAD SSO required).

## Which sectors are more forward looking

Google: what sectors depend more on future states of the world?

> Technology (especially Artificial Intelligence and Quantum Computing), Renewable Energy, Biotechnology, and Space Exploration are the sectors that depend most heavily on future states of the world. Because these industries rely on long-term R&D, unproven technologies, and evolving regulatory landscapes, their current valuation is almost entirely tied to scenarios that have not yet occurred.

<mark>**long-term R&D, unproven technologies, evolving regulatory landscapes**
- _Using the regulatory landscape could be good for having a clean identification strategy_

Industries with high competition and growth: https://www.mckinsey.com/mgi/our-research/capturing-the-next-big-arenas-of-competition-in-ten-charts
- They might be interesting as they concentrate a LOT of R&D 
    > " In the United States, about two-thirds of all R&D spending was allocated to arenas and arena-adjacent industries."

One firm carrying aggregate productivity gains: https://www.mckinsey.com/mgi/our-research/the-power-of-one-how-standout-firms-grow-national-productivity



# Wholesale electricity markets

Electricity wholesale markets will be our empirical laboratory because:
- All we need to compute can be computed from public data
- We can test indirect ways of inferring the model's objects by comparing them to the actual things

## RTOs/ISOs

Seven organized wholesale markets in the US (RTOs/ISOs)
1. PJM Interconnection (PJM)
    * "PJM manages the electric grid for all or part of Pennsylvania, New Jersey, Maryland, Delaware, Ohio, Michigan, Illinois, Indiana, Virginia, West Virginia, North Carolina, Kentucky, a small part of Tennessee, along with the District of Columbia." [FERC, 2025](db/documentation/Introductory_guide.pdf)
    * All time peak load =  165 GW
2. Midcontinent ISO (MISO)
    * "MISO manages the electric grid for all or part of Montana, North Dakota, South Dakota, Minnesota, Iowa, Wisconsin, Michigan, Indiana, Illinois, Missouri, Kentucky, Arkansas, Mississippi, Louisiana, and Texas." [FERC, 2025](db/documentation/Introductory_guide.pdf)
    * All time peak load = 127 GW
3. California ISO (CAISO)
    * Also runs a regional short-term or imbalance energy market, WEIM, which provide markets for real-time energy sales and puchases
    * All time peak load = 52 GW
4. Southwest Power Pool (SPP)
    * "SPP manages the electric grid for all or part of Arkansas, Iowa, Kansas, Louisiana, Minnesota, Missouri, Montana, Nebraska, New Mexico, North Dakota, Oklahoma, South Dakota, Texas, and Wyoming." [FERC, 2025](db/documentation/Introductory_guide.pdf)
    * Also runs a regional short-term or imbalance energy market, WEIS, which provide markets for real-time energy sales and puchases
    * All time peak load = 53 GW
5. New York ISO (NYISO)
    * All time peak load = 34 GW
6. ISO-New England (ISO-NE)
    * "ISO-New England manages the electric grid for all or part of Connecticut, Massachusetts, Rhode Island, Vermont, New Hampshire, and Maine." [FERC, 2025](db/documentation/Introductory_guide.pdf)
    * All time peak load = 28 GW
7. Electric Reliability Council of Texas (ERCOT)
    * Not subject to FERC jurisdiction because its grid is not connected to those of other states. It is subject to state-level oversight by the Public Utility Comission of Texas and the Texas Legislature [FERC, 2025](db/documentation/Introductory_guide.pdf)
    * All time peak load = 80 GW

![ISO_RTO](image-2.png)

RTOs/ISOs wholesale markets are "the primary mechanism for dispatching resources, managing transmission congestion and pricing electricity" [FERC, 2023](db/documentation/Energy_markets_primer.pdf).


Each RTO/ISO has its own rulebook that is subject to FERC's approval (RTO's/ISO's tariff).

**pricing**: 
- "While RTO/ISO energy and ancillary service markets operate to price electricity at a level that compensates resources for their energy supply and meet other requirements of their tariffs, instances do occur where additional cost recovery is needed – this is commonly known as uplift. The need for uplift may arise, for example, when unplanned transmission and generation outages occur, resulting in actual operations differing from the assumptions included in the market models underlying the energy and ancillary service markets."
- "Offer Caps Each RTO/ISO caps a resource’s supply offer at $1,000. If a resource's costs exceed $1,000, they may request authority to offer at a higher price that reflects their verified costs. Offers up to $2,000 may be used by the RTO/ISO to set the locational marginal price"
- **Locational Marginal Price**: "transmission limitations may require the market to adjust the offers selected, (...). The LMP reflects the marginal cost of serving load at the specific location, given the set of resources that are being dispatched and the limitations of the transmission system. LMP has three elements: an energy charge, a congestion charge, and a charge for transmission system energy losses.". **If there are no transmission constrains, "LMPs will not vary significantly across the RTO/ISO footprint.** However, when transmission congestion occurs, LMPs will vary across the footprint because operators are not able to dispatch the least-cost generators across the entire region (...) **the highest variable cost unit that must be dispatched to meet load within transmission-constrained boundaries will set the LMP in that area. All sellers receive the LMP for their location and all buyers pay the price for their location**"
    - Electricity transmission systems get congested when power flows exceed the physical or security limits of lines, transformers or substations. (Google AI)
    - To relieve congestion they change the output of generation at different locations of the grid >> "The market-based LMP sends price signals that reflect congestion costs to market participants. Thus, LMPs take into account both the impact of specific generators on the constrained facility and the cost to change (redispatch) the generation output to serve load. This process is known as security-constrained economic dispatch."

WE KNOW THAT 2/3 OF US POPULATION LIVE IN ISO/RTO GEOGRAPHIC FOOTPRINTS. HOWEVER, I WANT TO KNOW HOW MUCH OF WHOLESALE ELECTRICITY (OR HOW MUCH OF THE ELECTRICITY SOLD TO LSEs GOES THROUGH THE RTO/ISO MARKET? THE WHOLESALE ELECTRICITY MARKET IS ONLY A GOOD EXPERIMENTAL GROUND IF THE GENERATORS AND PLANTS THAT PARTICIPATE ARE MAINLY CONSTRAINED AND INCENTIVICED BY THE MARKET RULES OF THE ISO/RTO. IF INSTEAD, HALF OF WHAT THESE PLANTS ARE GENERATING IS BEING SOLD THROUGH OTHER MARKETS WITH DIFFERENT RULES, THE INCENTIVE AND PRICING STRUCTURE WOULD NOT HAVE AS MUCH OF AN IMPACT ON THE CAPITAL INVESTMENT DECISIONS OF PLANTS)


## Plants
Plant costs:
- Capital investment costs: what is cost fo build the plant >> K
- Operational cost: what is spent to maintain and run the plant, e. g fuel cost, maintenance


**Plant generation by fuel type** [FERC, 2023](db/documentation/Energy_markets_primer.pdf):
- Natural gas-fired generation (~ 1/3 of US electricity generation): steam boilers, gas turbines, combined cycle generation
    - Steam boiler: 
        - "burns gas in a large boiler furnace to generate steam at both high pressure and high temperature. The steam is then run through a turbine that is attached to a generator, which spins and produces electricity".
        - Few built in recent years because they are not as economical or easy to site as other newer tech
    - Gas turbines/simple cycle turbines:
        - peakers: not designed to run on a continuous basis. Instead, they are meant to serve the highest demand during peak periods, or when there is a system-wide shortage
        - inexpensive to build but are expensive to operate because they are relatively inefficient, providing low power output for the amount of gas burned, and have high maintenance costs
    - Combines cycle power plants (boiler and simple cycle hybrid)
        - "incorporates a gas-combustion turbine unit along with an associated generator, and a heat recovery steam generator along with its own steam turbine"
- Coal-fired generation (~ 22% of US electricity): 
    - Baseload units: they tend to "run continuously and are not especially flexible in raising ot lowering their power output"
    - They "generate power by creating steam which is used to spin a very large turbine"
    - High initial capital costs but low marginal cost and strong power generation capacity
- Oil-fired generation
    - Steam boilers
    - Combustion turbines
    - Dual fuel plants
- Nuclear plants
    - "High capital and fixed costs, but low variable costs"
    - "They typically run at full power for 18 or 24 months, which is the duration of a unit’s fuel cycle, and are then taken offline for refueling and maintenance."
- Renewable generation
    - Capacity tends to be nameplate capacity, **BUT** nameplace capacity and actual capacity varies because of age, weat, maintenance, and ambient conditions >> capacity factors (ratio of verage generation to nameplate capacity)
    - Renewable sources: wind, solar, hydroelectric, geothermal, biomass, biogas.



## Interconnections
The systems are connected like this

![interconnections](image-1.png)

Demand peaks
- Seasonal: "Seasonal peaks vary regionally, although the highest levels of power load in almost all regions of the United States occur during summer heat waves, in the late afternoon. However, a minority of regions reach their peak load when the weather is extremely cold. These are primarily areas with significant space-heating requirements and little summer air conditioning load, such as the far northern areas of the United States" [FERC, 2023](db/documentation/Energy_markets_primer.pdf)
- Daily: afternoons


![alt text](image.png)






# SOURCES

[FERC, 2023](db/documentation/Energy_markets_primer.pdf)

[FERC, 2025](db/documentation/Introductory_guide.pdf)