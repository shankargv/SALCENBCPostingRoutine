codeunit 50101 "Update Posting Date Job"
{
    // This codeunit is what you will schedule in Job Queue
    // Job Queue Entry → Codeunit = 50101

    trigger OnRun()
    var
        CodeunitToRun: Codeunit "Update Posting Date Routine";
    begin
        CodeunitToRun.Run(); // runs table 471 logic above
    end;
}
