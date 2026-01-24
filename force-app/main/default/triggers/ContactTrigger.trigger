trigger ContactTrigger on Contact (after insert, after update, after delete, after undelete) {
    // Call the handler calss
    ContactTriggerHandler.handleTrigger(Trigger.new, Trigger.old, Trigger.operationType);
}