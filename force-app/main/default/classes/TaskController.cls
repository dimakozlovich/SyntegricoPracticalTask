public class TaskController {
    @AuraEnabled
    public static List<Task__c> getTasks(){
        return [Select Id, Subject__c, Done__c, DueDate__c from Task__c];
    } 
    @AuraEnabled
    public static void markDone(Id taskId){
        Task__c doneTask = [Select Id, Done__c from Task__c where Id =: taskId];
        doneTask.Done__c = true;
        update doneTask;
    }
}