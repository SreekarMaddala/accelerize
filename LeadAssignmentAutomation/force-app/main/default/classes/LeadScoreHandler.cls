public class LeadScoreHandler {
    public static void handleLeadScore(List<Lead> leads) {
        for (Lead l : leads) {
            Integer score = 10; // Default score
            if (l.LeadSource == 'Web') {
                score += 30;
            }
            if (l.NumberOfEmployees != null && l.NumberOfEmployees > 1000) {
                score += 40;
            }
            if (l.Industry == 'Technology') {
                score += 20;
            }
            l.Lead_Score__c = score;
        }
    }
}
