CREATE TABLE announcements (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    category VARCHAR(50) DEFAULT 'General',
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO announcements (title, content, category) VALUES
('Study in Belarus (Academic Year 2027/2028)',
'We inform all students that registrations at Belarusian universities are now officially open for the 2027/2028 academic year, following a training offer received by the Directorate of University Cooperation and Exchanges. Key information: Open to all levels (Bachelor, Master, PhD) and to various fields of study. Languages of instruction: English, Russian or Belarusian, at your choice. How to apply and learn more? Check the full details, admission requirements and registration procedures now on the official portal: https://studyinby.com',
'Academic'),
('Master and PhD Program (GIST) in South Korea (2027-2028)',
'We inform all students that applications are now open for the GIST (Gwangju Institute of Science and Technology) study program in the Republic of Korea, for the fall 2027 intake (2027-2028 academic year), following an offer received by the Directorate of University Cooperation and Exchanges. Key information: Levels: Master and PhD. Fields of specialization: Artificial Intelligence (AI) and Advanced Technologies. Application period: from 9 March 2027 to 8 April 2027. How to apply? Interested students are invited to go directly to the dedicated online platform to submit their application through the following link: https://gist.ac.kr',
'Academic'),
('Recruitment Notice: Part-Time Lecturer',
'The Computer Science Department is calling for applications to recruit a part-time lecturer to teach tutorials (TD) in Algorithmics and Data Structures (ASD) for first-year (L1) students. Minimum requirement: holding a Master degree. How to apply: interested candidates are invited to send their CV to the following email address: scolarite_informatique.fs@univ-boumerdes.dz',
'General'),
('Graduate Files 2026: Birth Certificate and NIN Submission',
'To prepare the files of the 2027 graduates, Bachelor and State Engineer students are informed that they must submit a copy of their birth certificate and their National Identification Number (NIN) at office 5.0.04. This is necessary to correct any errors in their personal data (last name, first name, place of birth, etc.). To avoid going to the civil registry offices, you can obtain these documents directly from the website of the Ministry of the Interior using the following link: https://etatcivil.interieur.gov.dz/ or from the National Portal of Digital Services: https://dzds.dz/ar-dz',
'Academic'),
('Important Notice: Classes Suspended on Saturday 28 November 2026',
'The administration informs all students, professors and administrative staff that, coinciding with the local elections scheduled for Saturday 28 November 2026, classes are exceptionally suspended for the whole day. Classes and pedagogical activities will resume as normal on Sunday 29 November 2026, following the usual schedule. Thank you for your understanding and cooperation. The Administration.',
'General'),
('Library Extended Opening Hours', 'During the exam period the library will be open from 8:00 to 22:00, Sunday to Thursday.', 'Campus'),
('Guest Lecture: AI in Healthcare', 'The Computer Science department invites all students to a free guest lecture in Amphitheater B.', 'Event'),
('Campus Closed for National Holiday', 'The university will be closed on the national holiday. Classes resume the following working day.', 'General');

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