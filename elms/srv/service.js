const cds = require('@sap/cds');
const { SELECT, UPDATE } = require('@sap/cds/lib/ql/cds-ql');
module.exports = cds.service.impl( function(){
  // const { User,leaveBalance,Employee,LeaveRequest,LeaveInfo} = this.entities;
     const { User,leaveBalance,Employee,LeaveRequest,LeaveInfo} = cds.entities;
//     console.log(User);
  this.on('Login',async(req)=>{
        const { userName,password} = req.data;
        console.log(req.data);
        console.log(userName);
        console.log(password);
        const emp = await SELECT.one.from('User')
           .where({ userName, password });
           if (!emp) {
        req.error(401, 'Invalid credentials');
                   }
  return 'Login successful';
     });


     this.on('getLeaveBalance',async(req)=>{
        const {EmpId} = req.data;
        const Balance = await SELECT.from(leaveBalance).where({empID_EmpId:EmpId});
                if (!Balance) {
        req.error(400, 'Enter the correct Employee ID to check the leave Balance');
                     }
               return Balance;
           });
      this.on('getEmployeeDetails',async(req)=>{
        const {EmpId} = req.data;
        const empdetails = await SELECT.from(Employee).where({EmpId:EmpId});
        if (!empdetails) {
        req.error(404, 'Employee Not Found');
                     }
                    return empdetails;
           });

       this.on('ApplyLeave', async (req) => {
       
        const {lrId, empId,startDate, endDate, leaveType, leaveStatus, leaveDetails } = req.data.data;
        const start = new Date(startDate);
        const end = new Date(endDate);
        const noOfDays = Math.ceil((end - start)/(1000*60*60*24)) + 1;

            const leaveRequestData = {
            lrId,
            startDate,
            endDate,
            leaveType,
            leaveStatus,
            empId_EmpId: empId?.EmpId,
            leaveDetails: {
                Reason: leaveDetails?.Reason,
                noOfDay: noOfDays
            }
        };

        await INSERT.into(LeaveRequest).entries(leaveRequestData);
        console.log("leave applied successfully");
        return `Leave applied successfully. Total days: ${noOfDays}`;
    });
  
    this.on('getLeaveRequest', async(req)=>{
        let arr = [];
        const leaveStatus = req.data.Status;
        const PendingRequest = await SELECT.from(LeaveRequest).where({leaveStatus:leaveStatus});
        console.log(PendingRequest);
        PendingRequest.forEach(element => {
            
           //console.log(element);
            arr.push(element);
          //  console.log(arr);
        });
        return arr;
    });
this.on('ProcessAllPendingLeaveRequest', async(req)=>{
       const AllPendingRequest = await SELECT.from(LeaveRequest).where({leaveStatus:'Pending'});
       
    console.log(AllPendingRequest);
    for(let element of AllPendingRequest){     
           // console.log(element);
         const lrId = element.lrId;
         const EmpId = element.empId_EmpId;
         const Type = element.leaveType;
       
        const fetchdaysneeded = await SELECT.one.from(LeaveInfo).columns('noOfDay').where({ leaveRequests_lrId: lrId });
        const need = fetchdaysneeded?.noOfDay;
       // console.log("dayss neededd",need);
        //console.log("lrid retrived is ",lrId);
        //console.log("THE REspective EMPID",EmpId);
        //console.log("the leave Type",Type);
            const Balance = await this.send({
                event: 'checkBalance',
                data: { EmpId: EmpId, Type: Type }
            });
            console.log(EmpId,"available  balance",Balance);    
         //   console.log(typeof(need));
         //   console.log(typeof(Balance.balance));
if(need <=(Balance.balance))
{
    const result = await this.send({
                event: 'ProcessLeave',
                data: { lrId: lrId, Status: 'Accepted',noOfDay:need,empID_EmpId:EmpId }
            });
    console.log(result);
}
else{
    const result = await this.send({
                event: 'ProcessLeave',
                data: { lrId: lrId, Status: 'Rejected',noOfDay:need,empID_EmpId:EmpId}
            });
    console.log(result);
}
    }
        });
       
this.on('checkBalance',async(req)=>{
  const { EmpId,Type } = req.data;
  console.log("type passes",Type)
    const bal = await SELECT.one
        .from(leaveBalance).columns(`${Type}`,'balance')
        .where({ empID_EmpId: EmpId });
    return bal;
});


this.on('ProcessLeave',async(req)=> {
const {lrId,Status,noOfDay,empID_EmpId} = req.data;
const data = await SELECT.one.from(leaveBalance).where({empID_EmpId:empID_EmpId});
const newbal = (data.balance) - noOfDay;
if(Status ==='Accepted'){
await UPDATE(leaveBalance).set({balance:newbal}).where({empID_EmpId:empID_EmpId});
await UPDATE(LeaveRequest).set({leaveStatus:Status}).where({lrId:lrId});
return 'Leave ${Status} and processed sucessfully';
}
return 'Leave ${Status} , Insufficient Balance ';
})
});