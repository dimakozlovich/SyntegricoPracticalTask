
@isTest
public class TaskControllerTest {
   @TestSetup
   static void makeData(){
    for(Integer i = 0; i < 5; i++)
        {
        Task__c task = new Task__c();
        task.Subject__c = 'Task'+i;
        task.Done__c = false;
        insert task;
        }
    }



    @isTest
    static void testGetTasks()
    {
        List<Task__c> tasks = TaskController.getTasks();
        Assert.areEqual(5, tasks.size());
    }


    @isTest
    static void markDone()
    {
        List<Task__c> task = [Select Id, Done__c from Task__c Limit 1];
        TaskController.markDone(task[0].Id);
        Task__c updatedTask = [select Id, Done__c from Task__c where Id =: task[0].Id];
        Assert.areEqual(updatedTask.Done__c, true);
    }
}