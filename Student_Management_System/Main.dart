// create read update delete search and sort
import 'Student.dart';
void main(){

  Student s1 = Student ("Liaqat",22,"lahr",3.3);
  Student s2 = Student ("Maisam",24,"skardu",2.3);
  Student s3 = Student ("ijlal",22,"asore",1.3);
  Student s4 = Student ("karamat",22,"lahr",3.4);
  Student s5 = Student ("musa",24,"skardu",3.5);
  Student s6 = Student ("Ayaz",22,"asore",2.7);
  List<Student> studentsData = [];
  // Add Student
  studentsData.add(s1);
  studentsData.add(s2);
  studentsData.add(s3);
  studentsData.add(s4);
  studentsData.add(s5);
  studentsData.add(s6);

  // read
  for(Student s in studentsData){
    s.showStudentData();
  }

  // search
  String name ="Liaqat";
  Student search = studentsData.firstWhere((s) {
    return s.name == name;
  } );
  search.showStudentData();
  // delete
  studentsData.remove(search);


  print("data after remove");
  for(Student s in studentsData){
    s.showStudentData();
  }
  // delete with index
  studentsData.removeAt(studentsData.length-1);
  print("data after remove with index");
  for(Student s in studentsData){
    s.showStudentData();
  }
  studentsData.removeAt(3);
  print("data after remove with index");
  for(Student s in studentsData){
    s.showStudentData();
  }


  // sort
  studentsData.sort( (s1 ,s2){
    return s1.cgpa.compareTo(s2.cgpa);
  });
  print("data after sort");
  for(Student s in studentsData){
    s.showStudentData();
  }
// sort decending
  studentsData.sort( (s1 ,s2){
    return s2.cgpa.compareTo(s1.cgpa);
  });
  print("data after sort decending");
  for(Student s in studentsData){
    s.showStudentData();
  }

}