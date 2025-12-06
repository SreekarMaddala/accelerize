trigger LeadScoreTrigger on Lead (before insert, before update) {
    LeadScoreHandler.handleLeadScore(Trigger.new);
}
