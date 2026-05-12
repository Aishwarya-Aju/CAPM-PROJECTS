using { cuid } from '@sap/cds/common';
namespace elms.db;

entity Employee {
   key EmpId: String; 
    firstname: String;
    lastname:String;
    email:String;
    phone: String;
    dept: Association to Department;
    doj:Date;
    ReportingManager: Association to Employee;
    role : Association to Role;
    projects: Association to many EmployeeProject on projects.employee = $self;
    trainings: Association to many EmployeeTraining on trainings.employee =$self;
    user : composition of User on user.empId = $self;
}
  entity User {
     key  empId:Association to one Employee;
       userName:String;
       password:String;
       secQuestion:String;
       secAnswer: String;
    }

entity Training{
    Key trainingID: String;
    title : String;
    duration: Integer; 
    employees : composition of many EmployeeTraining on employees.training = $self;
}

entity EmployeeTraining{
    key employee : Association to Employee;
    key training : Association to Training;
}
entity Project{
Key projectID :String;
projectName: String;
deadLine: Date;
employees : Association to many EmployeeProject on employees.project=$self;
}
entity EmployeeProject{
key project : Association to Project;
key employee: Association to Employee;
}
entity Department {
    key deptId: String;
    deptName:String;
    branch: String;
    manager:Association to Employee;
    phone:String;
    deptMail:String;
    roles : Association to many DepartmentRole on roles.dept =$self;
}

entity Role{
    key roleId:String;
        roleName: String;
        roleType:String;
        depts: Association to many DepartmentRole on depts.role =$self;
}

entity DepartmentRole{
    key role : Association to Role;
    key dept :Association to Department;
}

entity LeaveRequest{
   key lrId:String;                   
    startDate: Date;
    endDate: Date;
   leaveType : String enum {sickLeave; casualLeave; earnedLeave; lop};
   leaveStatus:String enum{Pending;Approved;Rejected};
   empId:Association to one Employee;
   leaveDetails: composition of one LeaveInfo on leaveDetails.leaveRequests=$self;  
    
}
entity LeaveInfo{
    key leaveRequests :Association to one LeaveRequest;
    Reason:String;
    noOfDay:Integer;
    
}

entity Policy{
    key policyid: String;
    desc:String;
    carryforwardlimit: Integer;
    maxleave:Integer;
    expNeeded:Integer;
    wfhallowed:Integer;
}
entity leaveApproved: cuid{
    irId: Association to one LeaveRequest;
    approverid:Association to one Employee;
    startDate: Date;
    endDate: Date;
    isPaid: Boolean;
}
entity leaveBalance{
    key balanceId : String;
    empID: Association to one Employee;
    balance:Integer;
    casualLeave:Integer;
    sickLeave:Integer;
    earnedLeave:Integer;
    attendanceId:Association to one Attendance;
}
entity Attendance {
    key attendanceId:String;
    empId:Association to one Employee;
    doj:Date;
    totalDays:Integer;
    daysPresent: Integer;
    daysAbsent:Integer;
    wfhtaken:Integer;
    permission:Integer;
    }
  

    entity Holiday{
        key holidayId :String;
        holidayDate:Date;
        holidayName:String;
        holidayType:String;
        status:String
    }
    