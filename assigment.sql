-- =============================================
-- Project: School Management Database
-- Authors: MEKOUENG SOUP KILIAN VEREL & MOFOR NKENGLEFACK DIAMOND
-- Date: December 2026
-- =============================================


BEGIN;

CREATE TABLE IF NOT EXISTS public.administration
(
    id integer PRIMARY KEY,
    name character varying NOT NULL,
    email character varying NOT NULL,
    password character varying NOT NULL,
    tel integer NOT NULL
);

CREATE TABLE IF NOT EXISTS public.management
(
    code integer PRIMARY KEY,
    name character varying,
    tel integer NOT NULL,
    email character varying NOT NULL,
    address character varying NOT NULL,
    FOREIGN KEY (code) REFERENCES public.administration (id)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS public.class
(
    id integer PRIMARY KEY,
    name character varying(244) NOT NULL,
    level integer NOT NULL,
    academic_year date NOT NULL,
    course_title character varying NOT NULL
);

CREATE TABLE IF NOT EXISTS public.course
(
    id integer PRIMARY KEY,
    title character varying NOT NULL,
    credit_hours integer NOT NULL,
    description character varying
);

CREATE TABLE IF NOT EXISTS public.teacher
(
    id integer PRIMARY KEY,
    name character varying NOT NULL,
    admin_id integer NOT NULL,
    course_title character varying NOT NULL,
    specialisation character varying NOT NULL,
    email character varying NOT NULL,
    tel integer NOT NULL,
    CONSTRAINT fk_teacher_admin FOREIGN KEY (admin_id) REFERENCES public.administration (id)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS public.student
(
    id integer PRIMARY KEY,
    stud_name character varying(244) NOT NULL,
    dob date,
    tel numeric NOT NULL,
    email character varying,
    class_id integer,
    gender "char",
    enroll_date date NOT NULL,
    CONSTRAINT fk_student_class FOREIGN KEY (class_id) REFERENCES public.class (id)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS public.teacher_course
(
    teacher_id integer,
    course_id integer,
    PRIMARY KEY (teacher_id, course_id),
    FOREIGN KEY (teacher_id) REFERENCES public.teacher (id)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    FOREIGN KEY (course_id) REFERENCES public.course (id)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS public.class_course
(
    class_id integer,
    course_id integer,
    PRIMARY KEY (class_id, course_id),
    FOREIGN KEY (class_id) REFERENCES public.class (id)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    FOREIGN KEY (course_id) REFERENCES public.course (id)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS public.student_course
(
    student_id integer,
    course_id integer,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES public.student (id)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    FOREIGN KEY (course_id) REFERENCES public.course (id)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

END;
