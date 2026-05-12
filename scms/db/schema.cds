namespace scms;
aspect Audit{
    createdAt : Timestamp;
    createdBy : String;
}
entity Student: Audit{
    key ID: UUID;
    name : String;
  @assert.format: 'email'
    email: String;
    age :Integer;
    enrollment : Composition of many Enrollment on enrollment.student=$self;
}

entity Course :Audit{
   key ID:UUID;
   title : String;
   duration: Integer;
   @assert.range
   level : String enum { Beginner ; Intermediate ; Advanced;}
   enrollment : Association to Enrollment on enrollment.course = $self;
}

entity Enrollment {
    key enrollmentID: UUID;
    student : Association to Student;
     course : Association to Course;
    enrolledOn : Date;
    @assert.range:[0,100]
    progress : Integer;
}