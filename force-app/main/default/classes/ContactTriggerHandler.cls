public with sharing class ContactTriggerHandler {

    public static void handleTrigger(List<Contact> newContacts, List<Contact> oldContacts, System.TriggerOperation operationType) {
        System.debug('ContactTriggerHandler invoked with operation: ' + operationType);
        System.debug('New Contacts: ' + newContacts);
        System.debug('Old Contacts: ' + oldContacts);
        // Check the trigger context
        if(operationType == System.TriggerOperation.AFTER_INSERT) {
            handleAfterInsert(newContacts);
        } else if(operationType == System.TriggerOperation.AFTER_UPDATE) {
            handleAfterUpdate(newContacts, oldContacts);
        } else if(operationType == System.TriggerOperation.AFTER_DELETE) {
            handleAfterDelete(oldContacts);
        } else if(operationType == System.TriggerOperation.AFTER_UNDELETE) {
            handleAfterUndelete(newContacts);
        }
    }

    private static void handleAfterInsert(List<Contact> newContacts) {
        // Logic for after insert
        for(Contact con : newContacts) {
            // Example: Log inserted contact names
            System.debug('Inserted Contact: ' + con.Name);
        }
    }

    private static void handleAfterUpdate(List<Contact> newContacts, List<Contact> oldContacts) {
        // Logic for after update
        for(Integer i = 0; i < newContacts.size(); i++) {
            Contact newCon = newContacts[i];
            Contact oldCon = oldContacts[i];
            // Example: Log updated contact names
            System.debug('Updated Contact from: ' + oldCon.Name + ' to: ' + newCon.Name);
        }
    }

    private static void handleAfterDelete(List<Contact> oldContacts) {
        // Logic for after delete
        for(Contact con : oldContacts) {
            // Example: Log deleted contact names
            System.debug('Deleted Contact: ' + con.Name);
        }
    }

    private static void handleAfterUndelete(List<Contact> newContacts) {
        // Logic for after undelete
        for(Contact con : newContacts) {
            // Example: Log undeleted contact names
            System.debug('Undeleted Contact: ' + con.Name);
        }
    }
}
