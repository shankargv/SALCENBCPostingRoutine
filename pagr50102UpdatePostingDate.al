page 50102 "Update Posting Date"
{
    PageType = Card;
    ApplicationArea = All;
    Caption = 'Update Posting Date Routine';
    SourceTable = "Job Queue Entry";  // optional; can be blank if you like
    Editable = false;
    UsageCategory = Tasks;  // essential for Tell Me    

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("RoutineName"; RoutineName)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    ShowCaption = false;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Run Now")
            {
                ApplicationArea = All;
                Caption = 'Run Now';
                Image = ExecuteBatch;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Immediately update the posting date on all open documents.';

                trigger OnAction()
                var
                    JobQueueEntry: Record "Job Queue Entry";
                    JobCodeunit: Codeunit "Update Posting Date Job";
                begin
                    CODEUNIT.Run(CODEUNIT::"Update Posting Date Job", JobQueueEntry);
                    // or simply:
                    // JobCodeunit.Run();  -- if 50101 does not use the Rec parameter
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        RoutineName := 'Update Posting Date Routine';
    end;

    var
        RoutineName: Text;
}
