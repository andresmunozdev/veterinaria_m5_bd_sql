--
-- PostgreSQL database dump
--

\restrict 3hXE8cBOQhhr5gGGTgz2e7F5xzVP32317LNNSjEaCqsaH9dRzIwOenonAALQgca

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.2

-- Started on 2026-03-09 00:43:09 -03

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE clinica_veterinaria;
--
-- TOC entry 3864 (class 1262 OID 16969)
-- Name: clinica_veterinaria; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE clinica_veterinaria WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'C';


ALTER DATABASE clinica_veterinaria OWNER TO postgres;

\unrestrict 3hXE8cBOQhhr5gGGTgz2e7F5xzVP32317LNNSjEaCqsaH9dRzIwOenonAALQgca
\connect clinica_veterinaria
\restrict 3hXE8cBOQhhr5gGGTgz2e7F5xzVP32317LNNSjEaCqsaH9dRzIwOenonAALQgca

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 3858 (class 0 OID 17011)
-- Dependencies: 226
-- Data for Name: atencion; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.atencion VALUES (1, '2025-03-01', 'Chequeo general', 1, 1);
INSERT INTO public.atencion VALUES (3, '2025-03-07', 'Consulta cardiológica', 3, 3);
INSERT INTO public.atencion VALUES (4, '2026-03-09', 'Control preventivo felino', 4, 1);


--
-- TOC entry 3852 (class 0 OID 16971)
-- Dependencies: 220
-- Data for Name: dueno; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.dueno VALUES (3, 'Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');
INSERT INTO public.dueno VALUES (1, 'Juan Pérez', 'Nueva Dirección 2026', '555-1234');
INSERT INTO public.dueno VALUES (2, 'Ana Gómez', 'Avenida Siempre Viva 456', '999-8877');


--
-- TOC entry 3854 (class 0 OID 16982)
-- Dependencies: 222
-- Data for Name: mascota; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.mascota VALUES (1, 'Rex', 'Perro', '2020-05-10', 1);
INSERT INTO public.mascota VALUES (2, 'Luna', 'Gato', '2019-02-20', 2);
INSERT INTO public.mascota VALUES (3, 'Fido', 'Perro', '2021-03-15', 3);
INSERT INTO public.mascota VALUES (4, 'Michi', 'Gato', '2026-03-09', 2);


--
-- TOC entry 3856 (class 0 OID 17001)
-- Dependencies: 224
-- Data for Name: profesional; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.profesional VALUES (1, 'Dr. Martínez', 'Veterinario');
INSERT INTO public.profesional VALUES (2, 'Dr. Pérez', 'Especialista en dermatología');
INSERT INTO public.profesional VALUES (3, 'Dr. López', 'Cardiólogo veterinario');


--
-- TOC entry 3869 (class 0 OID 0)
-- Dependencies: 225
-- Name: atencion_id_atencion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.atencion_id_atencion_seq', 4, true);


--
-- TOC entry 3870 (class 0 OID 0)
-- Dependencies: 219
-- Name: dueno_id_dueno_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dueno_id_dueno_seq', 3, true);


--
-- TOC entry 3871 (class 0 OID 0)
-- Dependencies: 221
-- Name: mascota_id_mascota_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mascota_id_mascota_seq', 4, true);


--
-- TOC entry 3872 (class 0 OID 0)
-- Dependencies: 223
-- Name: profesional_id_profesional_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.profesional_id_profesional_seq', 3, true);


-- Completed on 2026-03-09 00:43:09 -03

--
-- PostgreSQL database dump complete
--

\unrestrict 3hXE8cBOQhhr5gGGTgz2e7F5xzVP32317LNNSjEaCqsaH9dRzIwOenonAALQgca

