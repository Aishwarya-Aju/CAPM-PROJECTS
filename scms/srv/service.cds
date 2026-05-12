using { scms as db} from '../db/schema';
service TrainingService {
  entity Students as projection on db.Student;
  entity Courses as projection on db.Course;
  entity Enrollments as projection on db.Enrollment;
  action enroll(studentID : UUID, courseID:UUID);
action updateProgress(enrollmentID: UUID, value: Integer);
function getStudentProgress(studentID: UUID) returns Integer;
}