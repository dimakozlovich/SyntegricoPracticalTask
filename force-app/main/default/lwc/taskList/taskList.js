import { LightningElement, track } from 'lwc';
import getTasks from '@salesforce/apex/TaskController.getTasks';
import markDone from '@salesforce/apex/TaskController.markDone';

export default class TaskList extends LightningElement {
    
    @track tasks = [];

    get InProgressTasks() {
        return this.tasks.filter(item => item.Done__c == false);
    }

    get CompletedTasks() {
        return this.tasks.filter(item => item.Done__c == true);
    }

    renderedCallback() {
        this.retrieveTasks();
    }

    retrieveTasks() {
        getTasks()
            .then(result => {
                this.tasks = result;
            })
            .catch(error => {
                console.log(error);
            });
    }

    updateTask(id) {
        markDone({ taskId: id })
            .then(result => {
                this.retrieveTasks();
                console.log(result);
            })
            .catch(error => {
                console.log(error);
            });
    }

    handleDoneTask(event) {
        const taskId = event.target.dataset.id;
        this.updateTask(taskId);
    }
}