namespace elms.srv;
using { elms.db as mydb} from '../db/schema';
service myapi {
    //entity User as projection on mydb.User;
  //  entity leaveBalance as projection on mydb.leaveBalance; 
    entity LeaveRequest as projection on mydb.LeaveRequest;
  //  entity LeaveInfo as projection on mydb.LeaveInfo;
   entity Employee as projection on mydb.Employee;
   function getLeaveBalance(EmpId: String) returns String;
    function getEmployeeDetails(EmpId:String) returns String;
    function getLeaveRequest(Status:String) returns array of String;
      action Login(userName:String,password:String) returns String;
   action ApplyLeave(data : myapi.LeaveRequest) returns String;
   function ProcessAllPendingLeaveRequest() returns array of String;
   function checkBalance(EmpId:String,Type:String) returns String;
   action ProcessLeave(lrId:String,Status:String,noOfDay:Integer,empID_EmpId:String) returns String;
   //action UpdateStatus(lrId:String,Status:String) returns String;
}

    // entity Department as projection on mydb.Department;
    //
    // entity LeaveInfo as projection on mydb.LeaveInfo;
    // entity LeaveRequest as projection on mydb.LeaveRequest;
    // entity Holiday as projection on mydb.Holiday;
    // entity leaveApproved as projection on mydb.leaveApproved;
    // entity  Policy as projection on mydb.Policy;
    // entity Attendance as projection on mydb.Attendance;
    // entity Role as projection on mydb.Role;
    // entity Project as projection on mydb.Project;
    // entity Training as projection on mydb.Training;