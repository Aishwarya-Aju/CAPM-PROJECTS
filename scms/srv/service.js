const cds = require('@sap/cds');
module.exports = cds.service.impl(async function(){
    const { Student , Course, Enrollments } = this.entities;
this.on('enroll','Enrollments',async(req)=>{
    const student = req.data.StudentID;
    const course = req.data.courseID;
   const data = {
    "student_ID" : student,
    "course_ID" : course,
    "enrolledOn" : new Date(),
    "progress" : 0
   };
    await INSERT.into(Enrollments).entries(data);
    console.log("Data inserted sucessfully");
});

this.on('updateProgress','Enrollments', async(req)=>{
    const progress = req.data.value;
    const enrollmentID =req.data.enrollmentID;

    await UPDATE(Enrollment).set({"progress" : progress}).where({"enrollmentID":enrollmentID});
    console.log("updated successfully");
})

this.on('getStudentProgress',Enrollments,async(req)=>{
    value =0;
    count =0;
    const result = await Selection.from(Enrollments).where({"student_ID":req.date.StudentID});
    for(let x of result)
    {
        value = value+result.progress;
        count++;
    }
    return value/count;
})
})