CREATE TABLE announcements (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    category VARCHAR(50) DEFAULT 'General',
    created_at TIMESTAMP DEFAULT NOW()
);
INSERT INTO announcements (title, content, category) VALUES
('Welcome to the New Academic Year',
 'Fictional University welcomes all new and returning students. Orientation sessions take place in the main hall during the first week of the semester.',
 'General'),
('Scholarship Applications Open',
 'Applications for the Excellence Scholarship are now open to all enrolled students. Submit your form to the student office before the deadline.',
 'Academic'),
('Recruitment Notice: Part-Time Lecturer',
 'The Computer Science Department is looking for a part-time lecturer for the spring semester. Send your CV to the department office.',
 'General'),
('Exam Timetable Published',
 'The final examination timetable is now available at the administration office. Students should check their room and time carefully.',
 'Academic'),
('Library Extended Opening Hours',
 'During the exam period the library will be open from 8:00 to 22:00 on weekdays.',
 'General'),
('Guest Lecture: AI in Healthcare',
 'The Computer Science department invites all students to a guest lecture on artificial intelligence in healthcare, open to everyone.',
 'Events');
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT NOT NULL
);

INSERT INTO departments (name, description) VALUES
('Mathematics', 'Offers courses in algebra, analysis, probability and statistics, with applications in science, engineering and computing.'),
('Physics', 'Covers mechanics, electromagnetism, optics and modern physics, with laboratory work to develop experimental skills.'),
('Chemistry', 'Teaches general, organic and analytical chemistry, with practical laboratory sessions and applications in industry and the environment.'),
('Computer Science', 'Teaches programming, algorithms, databases, networks and artificial intelligence, with practical projects in every year.'),
('Biology', 'Studies living organisms, from cells and genetics to ecology, with laboratory and field work.'),
('Foreign Languages', 'Provides language courses, mainly English and French, to help students communicate in academic and professional settings.'),
('Follow-up Unit (Science and Techniques of Physical and Sporting Activities)', 'Supports and monitors the students and teaching activities of the Science and Techniques of Physical and Sporting Activities program.'),
('Agronomic Sciences Unit', 'Supports teaching and follow-up in agronomic sciences, covering plant production, soil and sustainable agriculture.'),
('Infotronics Unit', 'Supports teaching in infotronics, which combines computing, electronics and embedded systems.');