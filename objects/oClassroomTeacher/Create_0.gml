/// oClassroomTeacher : Create
// Display state is pushed by oMG_Classroom each Step — never written here.
manager = noone;
phase   = 0;   // TEACHER_AWAY / WARNING / LOOKING / TURNING — set by manager
phase_t = 0;   // 0-1 normalized progress within current phase — set by manager
