# Lead Assignment Automation

This Salesforce project automates lead assignment based on calculated lead scores using Apex triggers, handlers, and Flows.

## Project Purpose

The project creates a custom field `Lead_Score__c` on the Lead object and calculates scores based on:
- Lead Source: +30 if "Web"
- Company Size: +40 if NumberOfEmployees > 1000
- Industry: +20 if "Technology"
- Default Score: 10

After score calculation, a Flow assigns leads:
- If score > 50, assign to "High Priority Leads Queue"
- If score <= 50, assign to "Standard Sales Rep" user
- Send an email alert to the assigned owner with subject "New Lead Assigned" and lead details.

## How to Deploy Using SFDX

1. Ensure Salesforce CLI is installed and authenticated to your Developer Org.

2. Navigate to the project directory:
   ```
   cd LeadAssignmentAutomation
   ```

3. Deploy the metadata to your org:
   ```
   sfdx force:source:deploy --sourcepath force-app --targetusername your-org-username
   ```

4. If needed, pull existing metadata:
   ```
   sfdx force:source:pull --targetusername your-org-username
   ```

5. Create the queue manually in the org if not deployed:
   - Go to Setup > Queues > New Queue
   - Name: High Priority Leads Queue
   - Developer Name: High_Priority_Leads_Queue
   - Supported Objects: Lead
   - Queue Members: Add users or roles

6. Create the user "Standard Sales Rep" if not exists.

## How to Test the Trigger

1. Create or update a Lead record in Salesforce.
2. Check the `Lead_Score__c` field is populated correctly based on the logic.
3. Example:
   - Lead Source: Web, Industry: Technology, Employees: 1500 → Score: 10 + 30 + 40 + 20 = 100

## How to Test the Flow

1. Create a Lead with score > 50.
2. Verify the Lead is assigned to the "High Priority Leads Queue".
3. Check for email alert sent to queue members.

1. Create a Lead with score <= 50.
2. Verify the Lead is assigned to "Standard Sales Rep".
3. Check for email alert sent to the user.

## Expected Output

- Custom field `Lead_Score__c` created on Lead.
- Apex trigger `LeadScoreTrigger` fires on before insert/update.
- Handler `LeadScoreHandler` calculates scores bulkified.
- Flow `LeadAssignmentFlow` assigns leads and sends alerts.
- Queue "High Priority Leads Queue" created.

## SFDX Commands

- Create Apex class: `sfdx force:apex:class:create --classname LeadScoreHandler --outputdir force-app/main/default/classes`
- Create Apex trigger: `sfdx force:apex:trigger:create --triggername LeadScoreTrigger --sobject Lead --event 'before insert,before update' --outputdir force-app/main/default/triggers`
- Pull metadata: `sfdx force:source:pull --targetusername your-org-username`
- Deploy: `sfdx force:source:deploy --sourcepath force-app --targetusername your-org-username`
- Test: `sfdx force:apex:test:run --tests LeadScoreHandlerTest --targetusername your-org-username`
