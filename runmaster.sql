--
-- PostgreSQL database dump
--

\restrict I12L315KX7NcxpBjXoaJW0GXq2KM7JC0AkikfUtSSnyyPCvgw7LHs2GZDTpmqOq

-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.10

-- Started on 2026-05-20 11:43:58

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
-- TOC entry 224 (class 1259 OID 16670)
-- Name: atleta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.atleta (
    id_atleta integer NOT NULL,
    id_categoria integer NOT NULL,
    peso numeric(5,2),
    altura numeric(5,2),
    fecha_nac date,
    nivel_exp character varying(50)
);


ALTER TABLE public.atleta OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16669)
-- Name: atleta_id_atleta_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.atleta_id_atleta_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.atleta_id_atleta_seq OWNER TO postgres;

--
-- TOC entry 4955 (class 0 OID 0)
-- Dependencies: 223
-- Name: atleta_id_atleta_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.atleta_id_atleta_seq OWNED BY public.atleta.id_atleta;


--
-- TOC entry 226 (class 1259 OID 16682)
-- Name: carrera; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carrera (
    id_carrera integer NOT NULL,
    nombre character varying(100) NOT NULL,
    fecha date,
    distancia numeric(10,2),
    ciudad character varying(100)
);


ALTER TABLE public.carrera OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16681)
-- Name: carrera_id_carrera_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.carrera_id_carrera_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.carrera_id_carrera_seq OWNER TO postgres;

--
-- TOC entry 4956 (class 0 OID 0)
-- Dependencies: 225
-- Name: carrera_id_carrera_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.carrera_id_carrera_seq OWNED BY public.carrera.id_carrera;


--
-- TOC entry 218 (class 1259 OID 16647)
-- Name: categoria; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categoria (
    id_categoria integer NOT NULL,
    tipo_categoria character varying(100) NOT NULL
);


ALTER TABLE public.categoria OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16646)
-- Name: categoria_id_categoria_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categoria_id_categoria_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categoria_id_categoria_seq OWNER TO postgres;

--
-- TOC entry 4957 (class 0 OID 0)
-- Dependencies: 217
-- Name: categoria_id_categoria_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categoria_id_categoria_seq OWNED BY public.categoria.id_categoria;


--
-- TOC entry 220 (class 1259 OID 16654)
-- Name: ejercicios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ejercicios (
    id_ejercicios integer NOT NULL,
    nombre character varying(150) NOT NULL,
    descripcion character varying(200),
    video_exp character varying(200)
);


ALTER TABLE public.ejercicios OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16653)
-- Name: ejercicios_id_ejercicios_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ejercicios_id_ejercicios_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ejercicios_id_ejercicios_seq OWNER TO postgres;

--
-- TOC entry 4958 (class 0 OID 0)
-- Dependencies: 219
-- Name: ejercicios_id_ejercicios_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ejercicios_id_ejercicios_seq OWNED BY public.ejercicios.id_ejercicios;


--
-- TOC entry 222 (class 1259 OID 16663)
-- Name: entrenador; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entrenador (
    id_entrenador integer NOT NULL,
    nombre character varying(50) NOT NULL,
    domicilio character varying(100)
);


ALTER TABLE public.entrenador OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16662)
-- Name: entrenador_id_entrenador_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.entrenador_id_entrenador_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.entrenador_id_entrenador_seq OWNER TO postgres;

--
-- TOC entry 4959 (class 0 OID 0)
-- Dependencies: 221
-- Name: entrenador_id_entrenador_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.entrenador_id_entrenador_seq OWNED BY public.entrenador.id_entrenador;


--
-- TOC entry 230 (class 1259 OID 16701)
-- Name: participacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.participacion (
    id_participacion integer NOT NULL,
    id_atleta integer NOT NULL,
    id_carrera integer NOT NULL,
    tiempo_oficial character varying(20)
);


ALTER TABLE public.participacion OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16700)
-- Name: participacion_id_participacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.participacion_id_participacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.participacion_id_participacion_seq OWNER TO postgres;

--
-- TOC entry 4960 (class 0 OID 0)
-- Dependencies: 229
-- Name: participacion_id_participacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.participacion_id_participacion_seq OWNED BY public.participacion.id_participacion;


--
-- TOC entry 228 (class 1259 OID 16689)
-- Name: sesion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sesion (
    id_sesion integer NOT NULL,
    id_atleta integer NOT NULL,
    fecha_programada date,
    duracion_estimada numeric(5,2),
    nivel_fatiga character varying(50)
);


ALTER TABLE public.sesion OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16717)
-- Name: sesion_ejercicio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sesion_ejercicio (
    id_sesion integer NOT NULL,
    id_ejercicio integer NOT NULL,
    series integer,
    repeticion integer
);


ALTER TABLE public.sesion_ejercicio OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16688)
-- Name: sesion_id_sesion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sesion_id_sesion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sesion_id_sesion_seq OWNER TO postgres;

--
-- TOC entry 4961 (class 0 OID 0)
-- Dependencies: 227
-- Name: sesion_id_sesion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sesion_id_sesion_seq OWNED BY public.sesion.id_sesion;


--
-- TOC entry 4779 (class 2604 OID 16673)
-- Name: atleta id_atleta; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atleta ALTER COLUMN id_atleta SET DEFAULT nextval('public.atleta_id_atleta_seq'::regclass);


--
-- TOC entry 4780 (class 2604 OID 16685)
-- Name: carrera id_carrera; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carrera ALTER COLUMN id_carrera SET DEFAULT nextval('public.carrera_id_carrera_seq'::regclass);


--
-- TOC entry 4776 (class 2604 OID 16650)
-- Name: categoria id_categoria; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria ALTER COLUMN id_categoria SET DEFAULT nextval('public.categoria_id_categoria_seq'::regclass);


--
-- TOC entry 4777 (class 2604 OID 16657)
-- Name: ejercicios id_ejercicios; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ejercicios ALTER COLUMN id_ejercicios SET DEFAULT nextval('public.ejercicios_id_ejercicios_seq'::regclass);


--
-- TOC entry 4778 (class 2604 OID 16666)
-- Name: entrenador id_entrenador; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entrenador ALTER COLUMN id_entrenador SET DEFAULT nextval('public.entrenador_id_entrenador_seq'::regclass);


--
-- TOC entry 4782 (class 2604 OID 16704)
-- Name: participacion id_participacion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.participacion ALTER COLUMN id_participacion SET DEFAULT nextval('public.participacion_id_participacion_seq'::regclass);


--
-- TOC entry 4781 (class 2604 OID 16692)
-- Name: sesion id_sesion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sesion ALTER COLUMN id_sesion SET DEFAULT nextval('public.sesion_id_sesion_seq'::regclass);


--
-- TOC entry 4790 (class 2606 OID 16675)
-- Name: atleta atleta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atleta
    ADD CONSTRAINT atleta_pkey PRIMARY KEY (id_atleta);


--
-- TOC entry 4792 (class 2606 OID 16687)
-- Name: carrera carrera_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carrera
    ADD CONSTRAINT carrera_pkey PRIMARY KEY (id_carrera);


--
-- TOC entry 4784 (class 2606 OID 16652)
-- Name: categoria categoria_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_pkey PRIMARY KEY (id_categoria);


--
-- TOC entry 4786 (class 2606 OID 16661)
-- Name: ejercicios ejercicios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ejercicios
    ADD CONSTRAINT ejercicios_pkey PRIMARY KEY (id_ejercicios);


--
-- TOC entry 4788 (class 2606 OID 16668)
-- Name: entrenador entrenador_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entrenador
    ADD CONSTRAINT entrenador_pkey PRIMARY KEY (id_entrenador);


--
-- TOC entry 4796 (class 2606 OID 16706)
-- Name: participacion participacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.participacion
    ADD CONSTRAINT participacion_pkey PRIMARY KEY (id_participacion);


--
-- TOC entry 4798 (class 2606 OID 16721)
-- Name: sesion_ejercicio sesion_ejercicio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sesion_ejercicio
    ADD CONSTRAINT sesion_ejercicio_pkey PRIMARY KEY (id_sesion, id_ejercicio);


--
-- TOC entry 4794 (class 2606 OID 16694)
-- Name: sesion sesion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sesion
    ADD CONSTRAINT sesion_pkey PRIMARY KEY (id_sesion);


--
-- TOC entry 4799 (class 2606 OID 16676)
-- Name: atleta atleta_id_categoria_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.atleta
    ADD CONSTRAINT atleta_id_categoria_fkey FOREIGN KEY (id_categoria) REFERENCES public.categoria(id_categoria);


--
-- TOC entry 4801 (class 2606 OID 16707)
-- Name: participacion participacion_id_atleta_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.participacion
    ADD CONSTRAINT participacion_id_atleta_fkey FOREIGN KEY (id_atleta) REFERENCES public.atleta(id_atleta);


--
-- TOC entry 4802 (class 2606 OID 16712)
-- Name: participacion participacion_id_carrera_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.participacion
    ADD CONSTRAINT participacion_id_carrera_fkey FOREIGN KEY (id_carrera) REFERENCES public.carrera(id_carrera);


--
-- TOC entry 4803 (class 2606 OID 16727)
-- Name: sesion_ejercicio sesion_ejercicio_id_ejercicio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sesion_ejercicio
    ADD CONSTRAINT sesion_ejercicio_id_ejercicio_fkey FOREIGN KEY (id_ejercicio) REFERENCES public.ejercicios(id_ejercicios);


--
-- TOC entry 4804 (class 2606 OID 16722)
-- Name: sesion_ejercicio sesion_ejercicio_id_sesion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sesion_ejercicio
    ADD CONSTRAINT sesion_ejercicio_id_sesion_fkey FOREIGN KEY (id_sesion) REFERENCES public.sesion(id_sesion);


--
-- TOC entry 4800 (class 2606 OID 16695)
-- Name: sesion sesion_id_atleta_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sesion
    ADD CONSTRAINT sesion_id_atleta_fkey FOREIGN KEY (id_atleta) REFERENCES public.atleta(id_atleta);


-- Completed on 2026-05-20 11:43:58

--
-- PostgreSQL database dump complete
--

\unrestrict I12L315KX7NcxpBjXoaJW0GXq2KM7JC0AkikfUtSSnyyPCvgw7LHs2GZDTpmqOq

