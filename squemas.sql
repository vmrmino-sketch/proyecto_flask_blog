--
-- PostgreSQL database dump
--

\restrict YtQMYFATViznsYhNm3N5ybBYEZj6JwtFURLGEahnS6IXStfxZQFIG1Rw7m1Sfve

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2026-07-08 22:48:00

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 218 (class 1259 OID 17083)
-- Name: activos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.activos (
    id integer NOT NULL,
    ticker character varying(10) NOT NULL,
    nombre character varying(50) NOT NULL
);


ALTER TABLE public.activos OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17082)
-- Name: activos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.activos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.activos_id_seq OWNER TO postgres;

--
-- TOC entry 4777 (class 0 OID 0)
-- Dependencies: 217
-- Name: activos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.activos_id_seq OWNED BY public.activos.id;


--
-- TOC entry 220 (class 1259 OID 17090)
-- Name: articulos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.articulos (
    id integer NOT NULL,
    titulo character varying(100) NOT NULL,
    contenido text NOT NULL,
    activo_id integer
);


ALTER TABLE public.articulos OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17089)
-- Name: articulos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.articulos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.articulos_id_seq OWNER TO postgres;

--
-- TOC entry 4778 (class 0 OID 0)
-- Dependencies: 219
-- Name: articulos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.articulos_id_seq OWNED BY public.articulos.id;


--
-- TOC entry 4616 (class 2604 OID 17086)
-- Name: activos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activos ALTER COLUMN id SET DEFAULT nextval('public.activos_id_seq'::regclass);


--
-- TOC entry 4617 (class 2604 OID 17093)
-- Name: articulos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulos ALTER COLUMN id SET DEFAULT nextval('public.articulos_id_seq'::regclass);


--
-- TOC entry 4769 (class 0 OID 17083)
-- Dependencies: 218
-- Data for Name: activos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.activos (id, ticker, nombre) FROM stdin;
1	TAO	Bittensor
2	RENDER	Render Token
\.


--
-- TOC entry 4771 (class 0 OID 17090)
-- Dependencies: 220
-- Data for Name: articulos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.articulos (id, titulo, contenido, activo_id) FROM stdin;
1	Análisis de TAO	El precio rebotó en el nivel 0.618 de Fibonacci.	1
2	Proyección de RENDER	Preparando estrategia de Muro de Hierro para este activo.	2
\.


--
-- TOC entry 4779 (class 0 OID 0)
-- Dependencies: 217
-- Name: activos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.activos_id_seq', 2, true);


--
-- TOC entry 4780 (class 0 OID 0)
-- Dependencies: 219
-- Name: articulos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.articulos_id_seq', 2, true);


--
-- TOC entry 4619 (class 2606 OID 17088)
-- Name: activos activos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activos
    ADD CONSTRAINT activos_pkey PRIMARY KEY (id);


--
-- TOC entry 4621 (class 2606 OID 17097)
-- Name: articulos articulos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulos
    ADD CONSTRAINT articulos_pkey PRIMARY KEY (id);


--
-- TOC entry 4622 (class 2606 OID 17098)
-- Name: articulos articulos_activo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articulos
    ADD CONSTRAINT articulos_activo_id_fkey FOREIGN KEY (activo_id) REFERENCES public.activos(id);


-- Completed on 2026-07-08 22:48:01

--
-- PostgreSQL database dump complete
--

\unrestrict YtQMYFATViznsYhNm3N5ybBYEZj6JwtFURLGEahnS6IXStfxZQFIG1Rw7m1Sfve

