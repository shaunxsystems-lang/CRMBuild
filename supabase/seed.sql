-- Bulk import of prospect companies from NS Target Account List
-- 111 companies across Construction & Aggregates, Fuel/Propane & Energy,
-- Municipalities & Government, and Trucking & Logistics
-- Run this AFTER schema.sql has been applied.

do $$
declare
  new_company_id uuid;
begin

  insert into companies (name, type, industry, region, tier, address, notes)
  values ('David A. Trefry Excavating Ltd.', 'prospect', 'Excavation/Trucking', 'Yarmouth/Shelburne', '3', 'Yarmouth', 'Est. Fleet Size: 5-10 (backhoes, dozers, excavators, dump trucks) | Full-service excavation outfit with own dump truck fleet - good entry point for far SW NS')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'David Trefry', 'Owner', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Cold-call/drop-in to introduce Dependable as a one-stop shop for their dump truck/equipment maintenance. Lead with: ''When your trucks are down, how far do you have to haul them for repairs?'' - position Dartmouth shop as worth the trip for bigger jobs (rebuilds, tank work) while building toward referrals to other Yarmouth-area outfits. Long-term: become their go-to for CSA inspections if they ever run tankers/vac trucks.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Excavation contractor - Lower Woods Harbour (open 24hrs, full trucking/excavation)', 'prospect', 'Excavation/Trucking', 'Yarmouth/Shelburne', '3', 'Lower Woods Harbour', 'Est. Fleet Size: 5-10 | 24-hour excavation/trucking operation - dump trucks, demolition, road building')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Approach as a ''when you''re stuck'' resource - 24hr operators value a shop that can turn around emergency repairs fast. Pitch fleet mechanical services (brakes, suspension, hydraulics) and offer priority/emergency service terms given their around-the-clock model.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Septic & excavation contractors (Tusket/Meteghan/Pubnico area)', 'prospect', 'Septic/Excavation', 'Yarmouth/Shelburne', '4', 'Tusket/Meteghan/Pubnico', 'Est. Fleet Size: 1-5 trucks each | Cluster of small French-shore excavation/septic outfits, many running dump trucks and some vac trucks')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Bundle these into one SW Nova trip alongside Trefry and the seafood contacts. Pitch: septic pumper trucks need B620-style tank inspections too - introduce Dependable''s tank inspection/repair capability as something most of these small operators don''t have nearby.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Maughans'' Construction', 'prospect', 'Excavation/Septic/Trucking', 'South Shore', '2', 'Lower Branch (Bridgewater area)', 'Est. Fleet Size: 5-10 (excavation, backhoe, trucking) | 45-year family business serving South Shore (Bridgewater, New Germany, Mahone Bay, Lunenburg, Chester, Liverpool) - excavation, trucking, septic pumping & repairs')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'Vern Maughan', 'Owner', '902-543-4004', 'emaughan@live.ca', true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call Vern directly - he''s the owner and decision-maker. Open with the septic pumping/tank angle: ''Do you ever need your pump trucks inspected or repaired? We do CSA B620 and tank repair work in Dartmouth.'' Long relationship potential given 45-year track record and broad South Shore coverage - could become a hub referral source for other South Shore operators.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('NEL Excavation', 'prospect', 'Excavation/Trucking', 'South Shore', '2', 'Bridgewater', 'Est. Fleet Size: 5-10 (excavation & trucking) | South Shore excavation & trucking company, free estimates, serves SW Nova Scotia broadly')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Visit in person if doing a South Shore trip - position Dependable as the ''when your truck breaks down 1.5 hrs from your usual shop'' option. Offer a no-obligation fleet assessment to identify upcoming maintenance/inspection needs before they become breakdowns.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('R Schnare & Son Septic & Excavation Ltd', 'prospect', 'Septic/Vacuum Trucks', 'South Shore', '2', 'Hubbards (Lunenburg County)', 'Est. Fleet Size: Small (vac/septic trucks) | Licensed septic installer/pumper with direct contact - vac truck fleet needs tank inspection & B620 compliance')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'Ashton Coolen', 'Installer/Contact', '902-275-3020', 'ashtoncoolen@gmail.com', true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Direct call to Ashton - lead with B620/tank inspection services since septic trucks legally require this. This is exactly the niche Dependable''s compliance & inspection division is built for. Strong recurring-revenue account if it converts.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('South Nova Excavating Inc.', 'prospect', 'Septic/Vacuum Trucks', 'South Shore', '3', 'Lunenburg area', 'Est. Fleet Size: Small-Medium (excavation + septic/road building) | Excavation, site prep, road construction, well & septic systems - direct phone available')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Operations Manager', '902-521-1488', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call to introduce fleet mechanical + tank inspection services. Since they do road construction too, ask about dump truck/grader maintenance needs as a secondary angle.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Victor Landscaping & Excavation (Nick Victor)', 'prospect', 'Septic/Vacuum Trucks', 'South Shore', '3', 'Lunenburg County', 'Est. Fleet Size: Small (dump truck services) | Mini excavating, dump truck services, land clearing - growing business per reviews')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'Nick Victor', 'Owner', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Lower-priority but easy add-on during a South Shore loop - quick intro call to gauge fleet size and maintenance needs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Scotian Gold Co-operative Ltd.', 'prospect', 'Agri-Food Processing', 'Annapolis Valley', '2', 'Coldbrook (Kentville area)', 'Est. Fleet Size: Medium (refrigerated/produce trucks) | Major apple packing co-op - growing with REGI funding; produce hauling fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations/Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Position as a fleet maintenance partner for their refrigerated/produce trucks ahead of harvest season (Sept-Oct is peak - approach in spring/summer for pre-season inspections). Mention recent government investment in their capacity as a conversation opener about their growth plans and fleet needs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Apple Valley Foods Inc.', 'prospect', 'Agri-Food Processing', 'Annapolis Valley', '3', 'Annapolis Valley', 'Est. Fleet Size: Small-Medium | Food processor expanding production - logistics/fleet needs growing')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Plant/Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Lead with growth angle: ''As you''re scaling production, are your delivery trucks keeping pace?'' Offer a fleet health-check to identify gaps before expansion strains older vehicles.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Nova Agri Inc.', 'prospect', 'Agri-Food Processing', 'Annapolis Valley', '3', 'Annapolis Valley', 'Est. Fleet Size: Small-Medium | Growing agri-processor, recent capital investment in equipment')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Similar growth-angle approach as Apple Valley Foods - ask about their delivery/hauling fleet as part of broader operational efficiency conversation tied to their new equipment investments.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('PK Construction (dump trucks, twin steer/live bottom)', 'prospect', 'Dairy / Milk Hauling', 'Annapolis Valley', '2', 'The Valley', 'Est. Fleet Size: Medium (dump trucks, twin steer, live bottom) | 25-year family business in the Valley specializing in excavation/grading/water-sewer with specialized dump truck fleet (twin steer, live bottom)')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Twin-steer and live-bottom trucks are specialized and need specialized service - lead with that expertise. Ask: ''Who do you currently use for hydraulic/PTO work on your live-bottom trailers?'' Position Dependable''s hydraulic system repair and PTO installation services directly.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Charlie''s Excavation', 'prospect', 'Paving/Excavation', 'Annapolis Valley', '3', 'Port Williams (Kings County)', 'Est. Fleet Size: Small-Medium | Licensed installer/QP, excavation contractor in Valley')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'Owner', 'Charlie', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Quick intro call as part of a Valley sweep - gauge fleet size and whether they run any tank/vac equipment for septic work.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Dexter Construction (Municipal Group of Companies)', 'prospect', 'Heavy Civil / Roadbuilding', 'HRM/Dartmouth', '1', 'Bedford', 'Est. Fleet Size: 200+ | Largest heavy civil contractor in Atlantic Canada; massive fleet (dump trucks, water trucks, equipment) - top priority account, close to shop')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Maintenance Manager', '902-468-7227', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: This is your #1 account - request a meeting with their Fleet Maintenance Manager early. Come prepared with Dependable''s full service menu (new builds, B620, hydraulic/PTO, rebuilds) since they likely have multiple decision-makers across divisions (asphalt, quarry, demolition). Propose starting with overflow/emergency repair work to prove capability before pursuing a larger service agreement. Given the size, expect a longer sales cycle - focus on relationship-building with whoever manages their water trucks and tankers first, since that''s Dependable''s specialty.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Quality Concrete (Stevens Group)', 'prospect', 'Ready-Mix Concrete', 'HRM/Dartmouth', '1', 'Dartmouth (HQ)', 'Est. Fleet Size: 90+ mixer trucks | Largest concrete supplier in Atlantic Canada, HQ minutes from Dependable''s shop - top priority')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Manager / Maintenance Supervisor', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: In-person visit to their Dartmouth HQ - proximity is your biggest selling point (''we''re 10 minutes away, you don''t lose a day to downtime''). Pitch mechanical services for mixer trucks (drivetrain, hydraulics for drum rotation, PTO). Ask about their current shop relationships and whether they have overflow capacity needs, especially during peak construction season.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Municipal Enterprises Limited (Municipal Group waste division)', 'prospect', 'Demolition / Waste Collection', 'HRM/Dartmouth', '1', 'Bedford', 'Est. Fleet Size: Large (collection & roll-off fleet) | Heavy hydraulic/PTO equipment, local to shop - strong fit for PTO/hydraulic service lines')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Manager', '902-468-7227', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Since this is part of Municipal Group, try to leverage any contact made with Dexter Construction. Pitch specifically around hydraulic system repair and PTO installation/repair for collection trucks - this is a recurring wear-item need, good for building a steady service relationship.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('G&R Kelly', 'prospect', 'Heavy Equipment Rental', 'HRM/Dartmouth', '2', 'Bedford', 'Est. Fleet Size: 20-40 | Family-owned since 1969, fleet of loaders, skid steers, tandem dump trucks for aggregate hauling - local to shop')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet/Rental Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Visit in person - their rental fleet needs constant turnaround to stay rentable. Pitch fast-turnaround mechanical service and ask about their current maintenance schedule/vendor. Being close means you can offer same-day pickup/drop-off for downed equipment, a real differentiator.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Kynock Resources Limited', 'prospect', 'Equipment/Float Trucking', 'HRM/Dartmouth', '2', 'HRM', 'Est. Fleet Size: 10-20 (tandem dumps, tri-axle end dumps, float trucks/goosenecks) | Diverse HRM fleet: dump trucks, tri-axle end dumps, and specialized float trucks (goosenecks, step decks, tagalongs) for equipment moves')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Their float trucks and tri-axles have specialized suspension/hydraulic needs (beaver tails, drop sides). Pitch suspension & steering plus hydraulic system repair specifically for the float fleet - a niche most general shops don''t emphasize. Good account to build into a steady mechanical service relationship.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Discount Trucking & Construction Ltd', 'prospect', 'Trucking & Construction Hauling', 'HRM/Dartmouth', '2', 'Halifax', 'Est. Fleet Size: Medium (twin-steer & tandem dump trucks) | HRM-based hauling fleet (twin-steer and tandem dump trucks) serving contractors, landscapers, developers and municipal jobs')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Lead with reliability angle: their business depends on on-time arrivals, so downtime is costly. Offer a preventative maintenance package to minimize breakdowns during active contracts. Local proximity is a strong selling point.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('EARTHCO Premium Soils', 'prospect', 'Landscape Supply/Delivery', 'HRM/Dartmouth', '3', 'Lower Sackville', 'Est. Fleet Size: Medium (late-model dump truck fleet, multiple sizes) | Soil/mulch/gravel delivery company with a ''late model fleet'' across HRM and beyond - direct phone and email available')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Manager', '902-405-7800', 'info@EARTHCOresources.ca', true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: They emphasize a ''late model fleet'' which still needs regular maintenance - call to introduce Dependable''s fleet mechanical services as a way to protect that investment. Direct contact info makes this an easy first call.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Atlantic Road Construction & Paving Limited', 'prospect', 'Paving Contractor', 'HRM/Dartmouth', '2', 'Halifax area', 'Est. Fleet Size: 10-25 | Mid-size paver doing commercial/municipal roadbuilding, local')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Approach seasonally - best timing is late winter/early spring before paving season ramps up, when they''re doing pre-season fleet prep. Pitch comprehensive pre-season inspections and any deferred repairs from the previous season.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('GW Asphalt Paving', 'prospect', 'Paving Contractor', 'HRM/Dartmouth', '3', 'Cole Harbour', 'Est. Fleet Size: 5-15 | Established since 1989, residential & commercial paving')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Similar seasonal approach to Atlantic Road - spring pre-season check-in. Smaller shop so owner is likely the direct decision-maker, easier/faster sales cycle.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Blacktop Asphalt Paving Ltd.', 'prospect', 'Paving Contractor', 'HRM/Dartmouth', '3', 'HRM area', 'Est. Fleet Size: 5-15 | Asphalt & concrete paving plus snow removal fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Two-season pitch opportunity: paving fleet maintenance in spring, plow truck/PTO service in fall. Position Dependable as a year-round partner across both seasonal fleets.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Independent owner-operators hauling for Dexter/OSCO/Quality', 'prospect', 'Aggregates Hauling', 'HRM/Dartmouth', '2', 'HRM and surrounding', 'Est. Fleet Size: 1-5 trucks each | Underserved by big shops, good volume of small recurring jobs')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Build this list out further by asking Dexter/Quality/OSCO contacts who their regular subcontracted haulers are - these owner-operators often have nowhere convenient to get B620 work done and are loyal once you earn their trust.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('OSCO Aggregates - Glenholme & New Canaan locations', 'prospect', 'Aggregates Supplier', 'Truro/Colchester', '2', 'Glenholme/New Canaan (Colchester County)', 'Est. Fleet Size: Shared regional fleet | 35+ years in Maritime aggregates - two NS plant locations near Truro')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Plant Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Visit the Glenholme plant in person if doing a Truro/Cape Breton-bound trip - ask for the plant manager directly. Pitch hauling fleet maintenance and tank/water truck service if they run any dust-control water trucks at the quarry.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Brookfield Concrete & Gravel (HQ)', 'prospect', 'Concrete/Aggregates', 'Truro/Colchester', '3', 'Brookfield, NS', 'Est. Fleet Size: 10-25 | Regional concrete & aggregate supplier, central location')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Plant Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Central location makes this a convenient stop on Truro-area trips. Pitch mixer truck mechanical services similar to Quality Concrete approach, but at a smaller-business pace - likely faster decision-making than the Stevens Group.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Pictou County Excavators Ltd.', 'prospect', 'Excavation/Trucking', 'Pictou County', '2', 'New Glasgow', 'Est. Fleet Size: Medium (multi-generational, 60+ years in business) | Multi-generational family business since 1963 (originally Bert Livingstone Trucking) - serves residential, commercial, industrial & municipal clients across Pictou County')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Strong Tier 2 target - long-established, multi-generational means stable ongoing fleet needs. Lead with their municipal work: ''Since you do municipal contracts, you likely need to keep trucks B620/inspection-ready - is that something you currently outsource?'' Build toward a standing maintenance relationship given their longevity and likely larger fleet.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('N&D Earthworks and Landscaping', 'prospect', 'Excavation/Trucking', 'Pictou County', '3', 'Pictou County', 'Est. Fleet Size: Small (owner-operated) | Small owner-operated excavation/landscaping business serving Pictou County communities')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Quick intro call to gauge fleet size - likely 1-3 trucks. Good for building local reputation/referral network even if the immediate job value is small.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('T. Sampson & Sons Backhoe and Trucking Ltd.', 'prospect', 'Backhoe/Trucking', 'Antigonish/Strait Area', '3', 'Louisdale', 'Est. Fleet Size: 5-15 | Strait area excavation/trucking contractor')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner', '902-345-2331', NULL, true);


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Martin Marietta Materials Canada', 'prospect', 'Aggregates/Quarry', 'Antigonish/Strait Area', '2', 'Port Hastings (Mulgrave area)', 'Est. Fleet Size: Medium-Large (quarry operation) | Major national aggregates company with Strait area quarry - large hauling fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Plant/Quarry Manager', '902-747-2882', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call the plant directly - as a national company they may have corporate vendor agreements, but local plant managers often have discretion for regional service needs. Pitch as a convenient Strait-area alternative for quick turnaround vs. shipping equipment to a national-network shop.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Norvon Enterprises Ltd.', 'prospect', 'General Contracting', 'Antigonish/Strait Area', '3', 'Port Hastings', 'Est. Fleet Size: Small-Medium | Strait area general contractor')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Operations Manager', '902-625-2262', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Bundle into a Strait-area trip alongside Martin Marietta and the Cape Breton accounts - quick intro call to assess fleet size and needs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Chedabucto Aggregates Ltd.', 'prospect', 'Aggregates / Quarry', 'Guysborough County', '3', 'Guysborough County', 'Est. Fleet Size: Small-Medium (hires local haulers) | Quarry operation relying on dump/semi/belly dump trucks - good intro for far-east aggregate segment')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Operations Manager', '902-867-7749', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call to introduce Dependable and ask who their hired local haulers are - this could open doors to multiple small owner-operator accounts in the Guysborough area in one conversation.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Zutphen Contractors Inc.', 'prospect', 'Heavy Civil / Marine Construction', 'Cape Breton/Sydney', '1', 'Sydney area', 'Est. Fleet Size: Large (heavy civil + marine fleet) | One of largest heavy civil & marine contractors in NS, 55+ years - major equipment fleet, top CB target')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: This is your #1 Cape Breton account. Given the distance from Dartmouth, position Dependable as capable of mobile/on-site service for major equipment, plus a destination shop for bigger rebuilds during off-season. Ask about their marine equipment too (barges, dredging support) - tank and hydraulic work may apply there as well. Worth an in-person visit given the account size.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Blinkhorn''s Trucking & Paving', 'prospect', 'Trucking & Paving', 'Cape Breton/Sydney', '2', 'Point Edward', 'Est. Fleet Size: 10-25 | Established CB trucking & paving company - direct phone available')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Fleet Manager', '902-562-3536', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Direct call to the owner - established company likely has decision-making concentrated. Pitch as part of a ''Dependable is expanding service to Cape Breton'' narrative, framing this as an opportunity to get ahead of competitors who haven''t made the trip yet.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Bruno Polegatto Contracting Ltd.', 'prospect', 'Excavation/Trucking', 'Cape Breton/Sydney', '3', 'Industrial Cape Breton', 'Est. Fleet Size: 5-15 | Excavation/trucking contractor, two direct numbers available')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner', '902-727-2090', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Two phone numbers suggests an active, responsive business - try both. Pitch fleet mechanical services with the CB-trip framing above.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Eric Beddow Construction Ltd.', 'prospect', 'Excavation/Septic', 'Cape Breton/Sydney', '3', 'Industrial Cape Breton', 'Est. Fleet Size: 5-15 | Excavation, septic, demolition contractor')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Septic angle applies here too - ask about any pump/vac trucks and B620 inspection needs as a hook.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Carroll Contracting', 'prospect', 'General Contracting', 'Cape Breton/Sydney', '3', 'North Sydney', 'Est. Fleet Size: Small-Medium | Concrete contracting company, North Sydney')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Concrete contractors often run small mixer or pump trucks - ask about their delivery/pump truck fleet specifically.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Barra Construction Ltd.', 'prospect', 'Excavation/Trucking', 'Cape Breton/Sydney', '3', 'Baddeck', 'Est. Fleet Size: Small | Excavation contractors, Baddeck (central CB)')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Central CB location makes this a good waypoint stop between Sydney and western CB accounts.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Cape Breton West Construction Ltd.', 'prospect', 'Excavation/Trucking', 'Cape Breton/Sydney', '4', 'Margaree area', 'Est. Fleet Size: Small | Remote western CB - low priority due to distance from shop but worth a cold call')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Only pursue if already in western CB for another reason (e.g. visiting Cape Breton West Construction''s neighborhood). A simple phone intro is enough for now.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Superline Fuels - Cardlock (Woods Harbour, Yarmouth, Wilmot)', 'prospect', 'Marine/Fuel Cardlock', 'Yarmouth/Shelburne', '2', 'Woods Harbour/Yarmouth', 'Est. Fleet Size: 5-15 | Marine/farm/fleet cardlock - DEF and lube truck opportunities, direct branch number')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Branch Manager', '902-723-2455', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call the Woods Harbour branch directly - ask for the branch manager. Pitch DEF dispensing units and lube trucks given their farm/fleet/marine customer base needs both. Tie this into the broader SW Nova trip with Yarmouth-Boston Transport and the seafood contacts.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('West Nova Fuels / Superline Fuels - Lunenburg/Cookville/Wileville branches', 'prospect', 'Heating Oil/Propane HQ', 'South Shore', '1', 'Wileville/Cookville/Lunenburg', 'Est. Fleet Size: 30-60 across branches | Core operating area of West Nova Fuels with several branches close together - large delivery fleet, high priority')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'HQ', 'Fleet/Operations Manager', '902-543-2594', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call the Wileville main line and ask to speak with whoever manages fleet maintenance across the South Shore branches - this is likely a regional or HQ-level role. Pitch a multi-branch service agreement given the branch density: ''I can service trucks from your Lunenburg, Cookville, and Wileville locations in one regional visit.'' This consolidation angle could be very appealing to a company managing many small branches.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Superline Fuels - Cardlock (Bridgewater)', 'prospect', 'Marine Fuel', 'South Shore', '3', 'Bridgewater', 'Est. Fleet Size: 5-10 | Marine and fleet refuelling cardlock')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Branch Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Fold into the West Nova Fuels regional conversation above rather than a separate cold call - mention this branch specifically when discussing multi-branch service.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Superline Fuels - Kingston/Windsor/Port Williams branches', 'prospect', 'Heating Oil/Propane', 'Annapolis Valley', '2', 'Kingston/Windsor/Port Williams', 'Est. Fleet Size: 15-25 | Cluster of West Nova/Superline branches across the Valley - good geographic cluster for one sales trip')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Regional Branch Manager', '902-765-2769', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Same multi-branch consolidation pitch as South Shore - call Kingston or Windsor branch and ask if there''s a regional fleet contact who covers both. If West Nova Fuels HQ conversation (South Shore) goes well, this becomes a natural expansion of that same account relationship.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('West Nova Fuels Propane Showroom', 'prospect', 'Propane Showroom/Distribution', 'Annapolis Valley', '3', 'Kentville (Park Street)', 'Est. Fleet Size: Shared with branch fleet | Propane showroom location, good intro point for propane bobtail discussion')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Showroom Manager / Fleet Coordinator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: In-person visit works well here since it''s a showroom (customer-facing). Use it as a casual intro - ask who handles their propane bobtail fleet maintenance and inspections, then follow up with that contact directly.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Wilson Fuel Co. Limited', 'prospect', 'Fuel Wholesale/Distribution', 'HRM/Dartmouth', '1', 'Truro (HQ), Halifax office', 'Est. Fleet Size: 50-100+ across Atlantic Canada | Major independent fuel wholesaler/distributor; large delivery tanker fleet - top priority for fuel tanker builds and B620')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Maintenance Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: This is a major account - request a formal meeting rather than a cold call. Prepare a presentation covering fuel tanker new builds, B620 compliance, and tank repair/remount capabilities. Given their scale, ask about their current B620 inspection schedule and whether they have a backup shop for overflow during peak inspection periods. Decision-making likely involves a fleet director, so be prepared for a multi-contact sales process.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Wilsons Home Heating', 'prospect', 'Heating Oil/Propane (non-retail)', 'HRM/Dartmouth', '1', 'Truro HQ + Halifax branches', 'Est. Fleet Size: 20-40 | Post-2023 independent heating oil/propane delivery operation, large fleet near shop')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Since this split off from Wilson Fuel''s retail operations in 2023, they may be re-evaluating vendor relationships - good timing to introduce Dependable. Pitch heating oil/propane delivery truck maintenance with emphasis on winter-readiness (their busiest season) - approach in late summer/early fall for pre-winter fleet checks.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Superior Propane (Halifax/Dartmouth branch)', 'prospect', 'Propane Distribution', 'HRM/Dartmouth', '1', 'Dartmouth', 'Est. Fleet Size: 10-25 | National propane distributor with NS bobtail fleet, local branch - prime propane bobtail new-build target')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Branch/District Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Visit the Dartmouth branch in person given proximity. Lead with propane bobtail new builds and meter/propane calibration services (a Dependable specialty per their service list) - this is a precise match for what Superior Propane needs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Superline Fuels - Marine Cardlock (Sambro)', 'prospect', 'Marine/Industrial Fuel', 'HRM/Dartmouth', '2', 'Sambro (HRM)', 'Est. Fleet Size: 5-10 | Marine refuelling near Halifax - DEF/lube opportunities')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Branch Manager', '902-893-7105', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Local branch - quick in-person visit possible. Pitch DEF and lube truck services for their marine/fleet refuelling operation.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Irving Oil - NS Bulk/Commercial Division', 'prospect', 'Fuel Retail/Wholesale - National', 'HRM/Dartmouth', '3', 'Dartmouth terminal', 'Est. Fleet Size: Large (corporate) | Major player, long sales cycle but large potential volume')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Atlantic Fleet Maintenance Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Treat as a long-term relationship-building project, not a quick win. Start by identifying the right regional contact (likely requires LinkedIn research or an introduction from another contact). Position Dependable as a local/regional alternative for overflow work - Irving has its own extensive network, so the angle is responsiveness and local relationships, not replacing their primary vendors.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Heritage Gas (NS natural gas utility)', 'prospect', 'Energy/Utilities', 'HRM/Dartmouth', '3', 'Halifax/Dartmouth', 'Est. Fleet Size: Small (service trucks) | Service truck fleet, less tanker-focused but worth a call for mechanical services')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Coordinator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Lower priority but easy call - service trucks need routine mechanical work (brakes, diagnostics, ABS). Quick intro to gauge interest, not a major time investment.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Superline Fuels - Truro branch (North Shore/Springhill)', 'prospect', 'Fuel/Propane Branch', 'Truro/Colchester', '1', 'Truro', 'Est. Fleet Size: 10-20 | Central NS hub branch, direct number available - convenient stop on way to Cape Breton or Valley')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Branch Manager', '902-893-7105', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call this branch directly since it''s the hub for North Shore and Springhill operations too - ask if there''s a fleet-wide contact based here given its central role. Convenient stop when traveling to/from Cape Breton.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('CST Canada Co. - Business & Home Heating Division', 'prospect', 'Fuel Reseller/Commercial', 'Truro/Colchester', '3', 'Atlantic Region (check Truro presence)', 'Est. Fleet Size: Large (regional) | One of largest full-service fuel resellers in Eastern Canada')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Atlantic Regional Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Similar to Irving Oil - a longer-term, relationship-building target. Research their NS presence further before investing significant time; may be better pursued after establishing credibility with smaller regional accounts first.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Superline Fuels - Parrsboro/Springhill branch', 'prospect', 'Heating Oil/Propane Branch', 'Cumberland County', '3', 'Parrsboro', 'Est. Fleet Size: 5-10 | Northern NS branch, direct number available')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Branch Manager', '902-254-3019', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Fold into the broader Superline Fuels relationship if the Truro/South Shore conversations progress - mention this branch as part of multi-location service discussions.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Local independent fuel distributors (New Glasgow area)', 'prospect', 'Bulk Fuel Distribution', 'Pictou County', '3', 'New Glasgow/Stellarton', 'Est. Fleet Size: 5-15 | Industrial Pictou area, worth a cold-call sweep')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Branch Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Use the Pictou County Chamber of Commerce directory to identify 2-3 specific independent fuel distributors before your next Pictou-area trip - cold calling without a name first costs more time than the visit is worth.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Independent fuel delivery companies (Antigonish/Port Hawkesbury)', 'prospect', 'Heating Oil/Propane', 'Antigonish/Strait Area', '3', 'Antigonish/Port Hawkesbury', 'Est. Fleet Size: 5-15 each | Strait area independents - gateway to Cape Breton trips')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Dispatch Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Same approach as Pictou - identify 2-3 named companies via Antigonish/Strait Area Chamber directory ahead of a Cape Breton trip, then schedule quick stops along the route.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('MacAskill''s Oil Heat Services', 'prospect', 'Heating Oil/Propane', 'Cape Breton/Sydney', '2', 'Sydney', 'Est. Fleet Size: 5-15 | CB-based oil heat services company, direct number available')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Operations Manager', '902-304-9004', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Direct call - introduce Dependable''s expansion into Cape Breton service. Pitch routine heating oil delivery truck maintenance with a ''we''re now making regular CB trips'' framing to build credibility for future visits.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('D M Rogers Transport', 'prospect', 'Industrial Fuel/Bulk Shipping', 'Cape Breton/Sydney', '2', 'Sydney (Harbourside Commercial Park)', 'Est. Fleet Size: Medium | Locally owned bulk shipping trucking company - top CB freight target, located in industrial park')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Top CB trucking target - call to introduce and ask about their current fleet maintenance/inspection vendor situation. Bulk shipping likely means tank trailers, which plays directly to Dependable''s tank repair and B620 strengths.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Smaller independent oil delivery companies (rural CB)', 'prospect', 'Heating Oil - Independent', 'Cape Breton/Sydney', '4', 'Rural Cape Breton', 'Est. Fleet Size: 1-5 each | Far from shop, smaller jobs - lower priority but easy add-on during CB trips')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: No active pursuit needed yet - keep as a mental note for ''while you''re in the area'' opportunities once you''re making regular CB trips for the higher-tier accounts.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Town of Yarmouth - Public Works', 'prospect', 'Town - Public Works', 'Yarmouth/Shelburne', '2', 'Yarmouth', 'Est. Fleet Size: Small (5-15) | South-west NS municipal fleet, dump trucks/water trucks for roads dept')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works / Fleet Coordinator', '902-742-8528', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call and ask for the Director of Public Works - introduce Dependable and ask about their tender/RFP process for fleet maintenance and B620 inspections. Municipal work often requires being on an approved vendor list, so the first goal is simply getting registered as a potential vendor.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Town of Shelburne - Public Works', 'prospect', 'Town - Public Works', 'Yarmouth/Shelburne', '3', 'Shelburne', 'Est. Fleet Size: Small (5-10) | Small municipal fleet, far SW NS')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Same vendor-registration approach as Yarmouth - a quick call to get on file, no urgency given small fleet size.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Town of Bridgewater - Public Works', 'prospect', 'Town - Public Works', 'South Shore', '2', 'Bridgewater', 'Est. Fleet Size: Small (5-15) | South Shore municipal fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Engineering & Public Works', '902-543-1722', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call to introduce and request inclusion in their vendor/contractor list for fleet repairs and inspections. Good to combine with South Shore private-sector visits (Maughans, NEL Excavation, etc.).');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Municipality of the District of Lunenburg', 'prospect', 'County Municipality', 'South Shore', '2', 'Lunenburg County', 'Est. Fleet Size: Small-Medium (10-20) | Rural county fleet - roads, water, fire support trucks')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works', '902-541-1300', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Ask specifically about their fire department''s tanker trucks when calling - fire apparatus tank/pump service is a Dependable specialty and counties often manage volunteer fire department equipment.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Municipality of the District of Chester', 'prospect', 'County Municipality', 'South Shore', '3', 'Chester', 'Est. Fleet Size: Small (5-15) | South Shore county fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works', '902-275-3554', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Standard vendor-registration call, lower urgency given fleet size - good to bundle with Lunenburg County call.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Town of Kentville - Public Works', 'prospect', 'Town - Public Works', 'Annapolis Valley', '2', 'Kentville', 'Est. Fleet Size: Small (5-10) | Annapolis Valley municipal fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works', '902-679-2502', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Vendor-registration call - bundle with Valley private-sector visits (Scotian Gold, PK Construction, etc.).');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Municipality of the County of Kings', 'prospect', 'County Municipality', 'Annapolis Valley', '2', 'Kentville/Valley', 'Est. Fleet Size: Small-Medium (10-20) | Valley county fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Engineering & Public Works', '902-690-6133', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Same approach - ask about both road fleet and any fire department tanker servicing needs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Halifax Water', 'prospect', 'Regional Municipality - Water/Wastewater', 'HRM/Dartmouth', '1', 'Halifax/Dartmouth (HRM)', 'Est. Fleet Size: Large (vac trucks, water tankers, service fleet 50+) | Largest water utility in NS - vac trucks, water tankers, B620-heavy operation, very close to shop')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Manager / Maintenance Superintendent', '902-490-4000', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: High-value, high-effort account. Request a formal introductory meeting with their fleet maintenance leadership - given proximity to Dependable''s shop, emphasize rapid response time for vac truck and tanker repairs. Ask specifically about their B620 inspection schedule and whether they ever need overflow capacity. This account alone could justify significant relationship-building time given fleet size.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Halifax Regional Municipality (HRM) - Transportation & Public Works', 'prospect', 'Regional Municipality - Public Works', 'HRM/Dartmouth', '1', 'HRM-wide', 'Est. Fleet Size: Very Large (300+ vehicles) | Biggest municipal fleet in province - dump trucks, water trucks, vacuum trucks. Pursue as backup/overflow shop given existing vendors')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Services Manager', '902-490-4000', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call 311 and ask to be directed to Fleet Services - request information on becoming an approved vendor/contractor. Realistically positioned as an overflow/secondary shop given HRM''s likely existing relationships, but worth getting on the approved list now so you''re called when capacity is needed.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Halifax Regional Fire & Emergency (HRFE)', 'prospect', 'Fire Services (Municipal)', 'HRM/Dartmouth', '1', 'HRM-wide', 'Est. Fleet Size: Large (100+ apparatus incl. tankers) | Fire tankers and pumper trucks need specialized tank/pump service - aligns with Dependable''s fire apparatus FAQ')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Maintenance Superintendent', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: This is a strong niche fit - Dependable''s website specifically references fire apparatus expertise. Call HRM 311, ask for HRFE Fleet Maintenance, and lead with: ''We specialize in tank and pump repair for fire apparatus - is this something you currently outsource?'' Worth pursuing as a specialty account even if general fleet work goes elsewhere.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Halifax Transit', 'prospect', 'Transit Authority', 'HRM/Dartmouth', '2', 'HRM', 'Est. Fleet Size: Large (300+ buses, support vehicles) | Large bus fleet has support/service vehicles - longer sales cycle, RFP-driven')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Maintenance Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Lower near-term priority - focus on support/service vehicles (fuel trucks, tow trucks) rather than the bus fleet itself, which likely has dedicated in-house or contracted maintenance. Monitor for RFPs related to support vehicles.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('HRM Solid Waste Resources (curbside collection)', 'prospect', 'Solid Waste / Environmental Services', 'HRM/Dartmouth', '2', 'HRM-wide', 'Est. Fleet Size: Large (collection trucks 50+) | Collection truck fleet needs hydraulic and PTO service')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call 311, ask for Solid Waste Resources fleet contact - pitch hydraulic/PTO repair specifically, as collection trucks wear these components heavily. Frame as a specialty service complementing whatever general maintenance vendor they already use.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Nova Scotia Lands Inc.', 'prospect', 'Provincial Crown Corp', 'HRM/Dartmouth', '3', 'Province-wide (HRM office)', 'Est. Fleet Size: Small-Medium | Crown corporation managing remediation sites - water trucks, vac trucks for environmental work')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Coordinator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Smaller fleet but specialized work (environmental remediation) plays well to vac truck and tank service capabilities. Research their HRM office contact before calling - likely a smaller, more accessible organization than HRM itself.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Town of Truro - Public Works Department', 'prospect', 'Town - Public Works', 'Truro/Colchester', '2', 'Truro', 'Est. Fleet Size: Small-Medium (10-20) | Smaller municipal fleet, faster decision cycle than HRM, central location')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works', '902-893-6078', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Good Tier 2 target - smaller municipalities move faster than HRM. Call directly, introduce Dependable, and ask about both their vendor list process and any upcoming B620 inspection needs for water/tanker trucks.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Nova Scotia Public Works - Central Region Depot', 'prospect', 'Provincial Government Depot', 'Truro/Colchester', '2', 'Truro area', 'Est. Fleet Size: Large (province-wide fleet) | Provincial highway maintenance fleet, central depot near Truro - tender-based but high volume')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Regional Fleet Manager', '902-424-5300', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call the main line and ask specifically about the Central Region depot and their tender process for fleet maintenance/repair contracts. Provincial tenders are formal - get on the bidder''s list even if you don''t win the first one, since repeat bidding builds familiarity with procurement staff.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Town of Amherst - Public Works', 'prospect', 'Town - Public Works', 'Cumberland County', '3', 'Amherst', 'Est. Fleet Size: Small (5-15) | Cumberland County municipal fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works', '902-667-3352', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Standard vendor-registration call - lower priority given distance and fleet size, but easy to combine with a Cumberland/fuel-sector trip.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Town of New Glasgow - Public Works', 'prospect', 'Town - Public Works', 'Pictou County', '2', 'New Glasgow', 'Est. Fleet Size: Small-Medium (10-15) | Pictou County municipal fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works', '902-752-9747', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call to introduce and register as a vendor - bundle with Pictou County Excavators visit since both are in New Glasgow.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Town of Antigonish - Public Works', 'prospect', 'Town - Public Works', 'Antigonish/Strait Area', '3', 'Antigonish', 'Est. Fleet Size: Small (5-10) | Eastern mainland municipal fleet')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works', '902-863-2914', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Vendor-registration call - bundle with Strait-area private sector visits (Martin Marietta, Norvon Enterprises) as part of a CB-bound trip.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('CBRM Water Utility (Cape Breton Regional Municipality)', 'prospect', 'Regional Municipality - Water/Wastewater', 'Cape Breton/Sydney', '1', 'Sydney, Cape Breton', 'Est. Fleet Size: Medium (vac trucks, water tankers) | Second-largest NS municipality; water/wastewater utility runs tanker and vac truck fleet - top CB government target')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Water Utility Operations Manager', '902-563-5280', 'water@cbrm.ns.ca', true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Email water@cbrm.ns.ca to introduce Dependable ahead of a CB trip, then follow up by phone. Pitch vac truck and water tanker B620 inspections/repairs - emphasize that Dependable can now service Cape Breton accounts with reasonable response times. This is your top CB government target alongside Zutphen Contractors.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Cape Breton Regional Municipality - Engineering & Public Works', 'prospect', 'Regional Municipality - Public Works', 'Cape Breton/Sydney', '1', 'Sydney area', 'Est. Fleet Size: Medium-Large (plows, dump trucks, transit support) | Operates Transit Cape Breton (29 buses) plus public works fleet - service & compliance opportunities')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Director of Public Works / Fleet Supervisor', '902-563-5000', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call the CBRM main line and ask for Engineering & Public Works fleet contact - register as a vendor and ask about both road fleet and Transit Cape Breton support vehicle needs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Cape Breton Regional Fire Service', 'prospect', 'Fire Services (Municipal)', 'Cape Breton/Sydney', '2', 'CBRM-wide', 'Est. Fleet Size: Medium (40-60 apparatus) | Fire tanker fleet maintenance and pump repair opportunity')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Maintenance Coordinator', '902-563-5000', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Same fire apparatus specialty pitch as HRFE - this is a strong niche fit regardless of distance, since fire tanker/pump service is specialized and CBRM may have fewer local options than HRM does.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Transit Cape Breton', 'prospect', 'Transit Authority', 'Cape Breton/Sydney', '2', 'Sydney', 'Est. Fleet Size: Medium (29 buses + 4 Handi-Trans) | CB''s transit fleet, support vehicles need service')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'Fleet Maintenance Coordinator', 'Engineering & Public Works', '902-563-5000', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Fold into the broader CBRM Engineering & Public Works conversation rather than a separate call - mention Transit Cape Breton specifically when discussing support vehicle needs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Yarmouth-Boston Transport Inc.', 'prospect', 'Seafood Trucking', 'Yarmouth/Shelburne', '1', 'Yarmouth', 'Est. Fleet Size: Small-Medium specialized reefer/transport | Seafood trucking company - named direct contact with phone AND email already identified, easy first call')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'Kenny Wheelans', 'Owner/Contact', '902-746-0365', 'Yarbostransport@gmail.com', true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Call Kenny directly - this is your easiest first call in SW Nova given the named contact. Pitch reefer truck mechanical service (refrigeration units, drivetrain) and ask if he knows other seafood truckers in the area who might need similar service - seafood trucking is a tight-knit community, so referrals travel fast here.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Yarmouth Bar Fisheries', 'prospect', 'Seafood Processing/Brokerage', 'Yarmouth/Shelburne', '2', 'Yarmouth', 'Est. Fleet Size: Medium (own vessels + trucking) | Indigenous-owned seafood brokerage with own fleet of vessels and trucks for global shipping')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Approach respectfully and ask for the Operations Manager - introduce Dependable''s truck fleet services. Since they ship globally, on-time, reliable trucks are critical to their business - emphasize reliability and quick-turnaround repairs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Scotia Garden Seafood', 'prospect', 'Seafood Processing', 'Yarmouth/Shelburne', '2', 'Yarmouth', 'Est. Fleet Size: Medium | Family-owned seafood harvesting/processing since 1995, operations across SW Nova Scotia')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Family-owned business since 1995 - likely values long-term relationships. Introduce Dependable''s full range of mechanical and tank/reefer services, framing as a long-term partnership rather than a one-off.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Yarmouth Sea Products Ltd.', 'prospect', 'Seafood Processing', 'Yarmouth/Shelburne', '3', 'Yarmouth', 'Est. Fleet Size: Small | Lobster & scallop processor - named direct contact identified')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'Gerard Doucet', 'Owner/Contact', '902-749-6690', 'yarseagerard@gmail.com', true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Direct call to Gerard - small operation so likely 1-3 trucks. Quick intro to gauge interest, low-effort given the named contact already exists.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('D.B. Kenney Fisheries (2014) Ltd.', 'prospect', 'Seafood Processing/Fleet', 'Yarmouth/Shelburne', '2', 'Digby area', 'Est. Fleet Size: Medium (fleet of trucks + vessels) | Major Digby scallop/lobster operation with own fleet of trucks - good fit for refrigerated truck servicing')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Major regional player - request a meeting with whoever manages their truck fleet (separate from vessel operations). Pitch refrigerated truck mechanical services and ask about their current maintenance vendor situation given their fleet size.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Scotia Harvest Inc. (formerly O''Neil Fisheries)', 'prospect', 'Seafood Processing', 'Yarmouth/Shelburne', '2', 'Seabrook (Digby area)', 'Est. Fleet Size: Medium | Vertically integrated seafood company near Digby - direct phone and email available')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', '902-245-6528', 'office@scotiaharvest.com', true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Direct contact info available - call or email to introduce. Vertically integrated operations often have more complex logistics needs, so ask broadly about their fleet (trucks, possibly forklifts/yard equipment too).');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Shelburne Ship Repair (Mersey Seafoods)', 'prospect', 'Ship Repair', 'Yarmouth/Shelburne', '3', 'Shelburne', 'Est. Fleet Size: N/A (facility, not fleet) | Major ship repair facility - while marine-focused, likely has support vehicle fleet (cranes, haul trucks) worth exploring')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Lower priority due to marine focus, but worth one exploratory call - ask if they have any support trucks/cranes/haul equipment that needs land-vehicle mechanical service, distinct from their marine repair work.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('South Shore Logistics 2017 Ltd.', 'prospect', 'Seafood Industry Services', 'South Shore', '2', 'South Shore (Lunenburg/Bridgewater area)', 'Est. Fleet Size: Medium | Seafood Alliance associate member - logistics/supply chain support for seafood sector')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: As a logistics company serving the seafood sector, they likely run a varied fleet - introduce Dependable broadly and ask what types of vehicles they operate before narrowing the pitch.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('South Shore Reefer Services Ltd.', 'prospect', 'Refrigerated Transport', 'South Shore', '2', 'South Shore', 'Est. Fleet Size: Medium (reefer fleet) | Dedicated reefer fleet servicing seafood industry - strong fit for refrigerated truck mechanical service')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Strong fit - ''reefer'' in the name means refrigeration units are core to their business. Pitch mechanical service for both chassis and refrigeration-adjacent components (PTO for reefer units, electrical systems). Ask about their current service provider and any pain points with downtime during peak seafood season.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Clarke Road Transport Inc.', 'prospect', 'General Freight - Large Carrier', 'HRM/Dartmouth', '1', 'Halifax', 'Est. Fleet Size: 300 pieces of equipment | Large freight carrier close to shop - strong candidate for ongoing mechanical service contract')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Maintenance Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: With 300 pieces of equipment, this could be a major standing account - request a formal meeting with the Fleet Maintenance Manager. Come prepared to discuss volume-based service agreements and ask about their current overflow/secondary shop arrangements, since a fleet this size almost certainly needs more than one shop.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('GTL Transportation Inc.', 'prospect', 'General Freight - Mid Carrier', 'HRM/Dartmouth', '1', 'Dartmouth', 'Est. Fleet Size: 104 pieces of equipment | Cross-border carrier with chassis fleet for Port of Halifax drayage; handles hazmat - relevant for tank/compliance work, very close to shop')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Maintenance Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Use the website contact form to request a meeting - mention hazmat handling specifically, since this connects directly to Dependable''s tank inspection/B620 compliance services. Proximity to Dependable''s shop is a strong selling point for quick-turnaround chassis repairs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Atlantic Tiltload Limited', 'prospect', 'Flatbed / Heavy Haul', 'HRM/Dartmouth', '1', 'Dartmouth', 'Est. Fleet Size: 44 pieces of equipment | Heavy haul flatbed carrier with named contact, close to shop - oversize loads need driveline/suspension work')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'Darrin Butcher', 'Primary Contact', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Named contact (Darrin Butcher) makes this an easier first call. Pitch suspension & steering and driveline repair specifically, since oversize/heavy haul puts extra stress on these systems. Proximity means quick turnaround is a real differentiator.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Regional Warehousing & Logistics', 'prospect', 'Flatbed / Heavy Haul', 'HRM/Dartmouth', '2', 'Bedford', 'Est. Fleet Size: 20 pieces of equipment | Flatbed carrier, named contacts identified, close to shop')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'Michael Macdonald', 'Primary) / Darion Mclean (Secondary', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Two named contacts gives flexibility - try Michael Macdonald first. Standard fleet mechanical pitch with proximity/quick-turnaround as the hook.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Wheeler''s Refrigerated Transport Co Inc.', 'prospect', 'Refrigerated Transport', 'HRM/Dartmouth', '2', 'Halifax', 'Est. Fleet Size: 30 pieces of equipment | Refrigerated fleet - reefer units plus chassis maintenance needs')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Maintenance Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Reefer fleet pitch similar to South Shore Reefer Services - emphasize minimizing downtime since refrigerated cargo makes breakdowns more costly (spoilage risk).');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('TDR Transportation and Logistics (Municipal Group)', 'prospect', 'LTL/Truckload Carrier', 'HRM/Dartmouth', '2', 'Dartmouth/Bedford', 'Est. Fleet Size: Medium-Large | Part of Municipal Group - LTL/truckload across Canada/US, Dartmouth-based')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Maintenance Manager', '902-468-7227', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Leverage any existing Dexter Construction/Municipal Group contact for a warm introduction here rather than cold-calling separately - being part of the same parent company means relationship momentum can carry over.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('MoverOne Logistics', 'prospect', 'Moving & Logistics', 'HRM/Dartmouth', '2', 'Halifax', 'Est. Fleet Size: Medium | High-value goods transport company, part of national network')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: High-value goods transport means reliability is paramount - pitch preventative maintenance programs to minimize unplanned downtime risk.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Two Men and a Truck (Dartmouth franchise)', 'prospect', 'Local Moving', 'HRM/Dartmouth', '3', 'Dartmouth', 'Est. Fleet Size: 5-15 | Small local fleet, light/medium duty trucks - direct number available')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Franchise Owner / Fleet Coordinator', '902-444-2636', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Quick call given direct number and proximity - smaller fleet means lighter-duty work but easy relationship to build given local franchise ownership.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Vehicle Exporters / Logistics (Dartmouth)', 'prospect', 'Vehicle Shipping/Logistics', 'HRM/Dartmouth', '3', 'Dartmouth', 'Est. Fleet Size: Medium | Vehicle shipping/logistics company near Port of Halifax - direct number available')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', '902-481-8153', NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Quick call to introduce - ask about their support fleet (car carriers, etc.) and whether mechanical service is currently outsourced locally.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Ruggles Towing Service Ltd.', 'prospect', 'Towing Services', 'HRM/Dartmouth', '2', 'Halifax area', 'Est. Fleet Size: 5-10 | Tow trucks need hydraulic, PTO, and undercarriage service regularly')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Dispatch Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Tow trucks are essentially mobile hydraulic/PTO systems - lead with that expertise directly. Ask about their current maintenance schedule and emergency repair turnaround needs, since tow companies can''t afford long downtime (it''s their core business).');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Port of Halifax drayage operators (various, incl. GTL)', 'prospect', 'Port Drayage', 'HRM/Dartmouth', '2', 'Halifax/Dartmouth (Burnside, Fairview Cove)', 'Est. Fleet Size: 20-100+ chassis each | Drayage fleets run hard with high chassis turnover - good repair volume, walking distance from Dependable shop')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Terminal/Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Research and identify 2-3 specific drayage operators beyond GTL via port directories - the proximity angle (literally walking distance) is extremely compelling for high-chassis-turnover operations that can''t afford to send trucks far for repairs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Local vacuum truck operators (HRM)', 'prospect', 'Vacuum/Environmental Services', 'HRM/Dartmouth', '2', 'HRM', 'Est. Fleet Size: 1-5 trucks each | Vac trucks directly align with Dependable''s vacuum truck service & B620 inspection offerings - high-value niche')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Pull the NS Environment licensed haulers list (publicly available) and identify 5-10 HRM-based operators specifically - this is a high-value niche where Dependable has direct service-line alignment (vacuum truck services + tank inspection). Each could become a recurring inspection/repair account.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Burnside Industrial Park-based couriers/distributors', 'prospect', 'Courier / Last-Mile (Burnside)', 'HRM/Dartmouth', '1', 'Dartmouth (Burnside)', 'Est. Fleet Size: Varies (5-30 each) | Dense industrial park literally next door to Dependable''s shop - convenience factor for quick turnaround, easy walk-in visits')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Walk the park - literally. Pick a few days to visit businesses in person within Burnside, introduce yourself and Dependable, and emphasize ''we''re right here, you can drop a truck off on your way to work.'' This is the lowest-effort, highest-frequency prospecting you can do given the proximity - make it a regular habit.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Central Freightlines Limited', 'prospect', 'General Freight - Mid Carrier', 'Truro/Colchester', '1', 'Truro', 'Est. Fleet Size: 52 pieces of equipment | Established Truro-based carrier with named contacts already identified - good first call, central location')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, 'D. Ronald Macdonald', 'Primary) / Larry Pettigrew (Secondary', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Named contacts make this an easy first call - try D. Ronald Macdonald first. Central Truro location means this could become a convenient ''on the way'' service stop for trips further north/east. Pitch standard fleet mechanical services and gauge interest in a standing relationship.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('RKR Transport Ltd.', 'prospect', 'Flatbed / Heavy Haul', 'Truro/Colchester', '3', 'Truro', 'Est. Fleet Size: 16 pieces of equipment | General freight & flatbed, smaller fleet - quicker decision-making')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Smaller fleet, likely faster decisions - quick call to introduce and gauge fleet condition/needs.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Specialized freight carriers (Pugwash area)', 'prospect', 'Specialized Freight', 'Cumberland County', '4', 'Pugwash', 'Est. Fleet Size: Small (5-15, ~$3.5M revenue) | Smaller specialized carrier in rural Cumberland County')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Research a specific company name via D&B before calling - revenue of $3.5M suggests a real fleet worth pursuing once you''ve identified who it actually is.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Specialized freight carriers (various Pictou County)', 'prospect', 'Specialized Freight', 'Pictou County', '4', 'Pictou County', 'Est. Fleet Size: Small (5-15 each) | Cluster of smaller specialized carriers')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Bundle with Pictou County Excavators visit - identify 1-2 specific named carriers from D&B before the trip.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Specialized freight carriers (Antigonish area)', 'prospect', 'Specialized Freight', 'Antigonish/Strait Area', '3', 'Antigonish', 'Est. Fleet Size: Small (~$1M revenue) | Smaller specialized carrier, gateway to Cape Breton route')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Identify the specific company before your CB trip - a $1M revenue carrier is small but real, worth a 10-minute stop on the way through.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('D M Rogers Transport', 'prospect', 'Bulk Shipping/Trucking', 'Cape Breton/Sydney', '1', 'Sydney (Harbourside Commercial Park)', 'Est. Fleet Size: Medium | Locally owned bulk shipping trucking company - top CB freight target, located in industrial park')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner / Fleet Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: See Fuel/Propane tab - same account, dual relevance. Top CB freight target given bulk shipping (likely includes tank trailers).');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Mill Creek Environmental Services', 'prospect', 'Industrial/Environmental Services', 'Cape Breton/Sydney', '2', 'Sydney area (Harbourside Commercial Park)', 'Est. Fleet Size: Medium (vac truck fleet) | Vacuum truck service, tank cleaning, oil spill response - operates one of largest industrial wastewater facilities in NS. Note: may be a competitor in vac services but their support fleet (trucks/trailers) still needs servicing - explore as both prospect and potential referral partner')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Operations Manager', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Approach carefully - frame the first call around their truck fleet maintenance needs (not their service lines, to avoid appearing competitive). If the conversation goes well, gently explore whether there''s any referral/overflow relationship possible given they may get jobs requiring fabrication/rebuild work beyond their own capability.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Specialized freight carriers (North Sydney/Edwardsville/Albert Bridge area)', 'prospect', 'Specialized Freight', 'Cape Breton/Sydney', '3', 'North Sydney/Edwardsville/Albert Bridge', 'Est. Fleet Size: Small (5-15 each, $0.5-2.8M revenue) | Cluster of small CB specialized carriers - bundle into one CB sales trip')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Identify 2-3 specific named companies from D&B before your CB trip - this cluster is geographically tight (all near Sydney/North Sydney) so easy to combine into one afternoon of visits.');


  insert into companies (name, type, industry, region, tier, address, notes)
  values ('Specialized freight carriers (Cheticamp/Marion Bridge area)', 'prospect', 'Specialized Freight', 'Cape Breton/Sydney', '4', 'Cheticamp/Marion Bridge', 'Est. Fleet Size: Small (5-15 each) | Remote western/eastern CB carriers - lower priority due to distance, but can combine with other CB stops')
  returning id into new_company_id;

  insert into contacts (company_id, name, title, phone, email, is_primary)
  values (new_company_id, NULL, 'Owner-Operator', NULL, NULL, true);

  insert into activities (company_id, type, activity_date, body)
  values (new_company_id, 'Note', current_date, 'PLAN OF ATTACK: Only pursue if combining with a Cape Breton West Construction visit (same general area) - otherwise too remote to justify a dedicated trip yet.');


end $$;