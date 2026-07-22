Global class StatemanagementApexSchedule implements System.Schedulable {
    Global void execute (System.SchedulableContext scontext)
     {
        StatemanagementApex ScApex = new StatemanagementApex();

        Database.executeBatch(ScApex,5);

    }
}