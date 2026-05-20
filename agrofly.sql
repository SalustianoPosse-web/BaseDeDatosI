--
-- PostgreSQL database dump
--

\restrict ery3XIXMScUMFmM7YeN8GuPZzveMb68bSRWuhwX6yNfkInXe3l4fRzY249UeEZ0

-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.10

-- Started on 2026-05-20 11:42:43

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
-- TOC entry 218 (class 1259 OID 16518)
-- Name: cliente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cliente (
    id_cliente integer NOT NULL,
    nombre character varying(50) NOT NULL,
    datos_contacto character varying(100)
);


ALTER TABLE public.cliente OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16517)
-- Name: cliente_id_cliente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cliente_id_cliente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cliente_id_cliente_seq OWNER TO postgres;

--
-- TOC entry 4956 (class 0 OID 0)
-- Dependencies: 217
-- Name: cliente_id_cliente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cliente_id_cliente_seq OWNED BY public.cliente.id_cliente;


--
-- TOC entry 222 (class 1259 OID 16537)
-- Name: cultivo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cultivo (
    id_cultivo integer NOT NULL,
    nombre character varying(100) NOT NULL,
    humedad_optima numeric(5,2),
    tiempo_cosecha integer
);


ALTER TABLE public.cultivo OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16536)
-- Name: cultivo_id_cultivo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cultivo_id_cultivo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cultivo_id_cultivo_seq OWNER TO postgres;

--
-- TOC entry 4957 (class 0 OID 0)
-- Dependencies: 221
-- Name: cultivo_id_cultivo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cultivo_id_cultivo_seq OWNED BY public.cultivo.id_cultivo;


--
-- TOC entry 226 (class 1259 OID 16561)
-- Name: drones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.drones (
    id_drones integer NOT NULL,
    nombre character varying(100) NOT NULL,
    datos_contacto character varying(150)
);


ALTER TABLE public.drones OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16560)
-- Name: drones_id_drones_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.drones_id_drones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.drones_id_drones_seq OWNER TO postgres;

--
-- TOC entry 4958 (class 0 OID 0)
-- Dependencies: 225
-- Name: drones_id_drones_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.drones_id_drones_seq OWNED BY public.drones.id_drones;


--
-- TOC entry 229 (class 1259 OID 16574)
-- Name: equip_dron; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.equip_dron (
    id_drone integer NOT NULL,
    id_sensor integer NOT NULL,
    fecha_instalacion date,
    configuracion character varying(200)
);


ALTER TABLE public.equip_dron OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16525)
-- Name: parcelas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.parcelas (
    id_parcelas integer NOT NULL,
    ubicacion_gps character varying(100),
    "tamaño_hectareas" numeric(10,2),
    tipo_suelo character varying(100),
    id_cliente integer NOT NULL
);


ALTER TABLE public.parcelas OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16524)
-- Name: parcelas_id_parcelas_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.parcelas_id_parcelas_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.parcelas_id_parcelas_seq OWNER TO postgres;

--
-- TOC entry 4959 (class 0 OID 0)
-- Dependencies: 219
-- Name: parcelas_id_parcelas_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.parcelas_id_parcelas_seq OWNED BY public.parcelas.id_parcelas;


--
-- TOC entry 224 (class 1259 OID 16544)
-- Name: plantacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.plantacion (
    id_plantacion integer NOT NULL,
    id_parcela integer NOT NULL,
    id_cultivo integer NOT NULL,
    fecha_inicio date,
    fecha_fin date
);


ALTER TABLE public.plantacion OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16543)
-- Name: plantacion_id_plantacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.plantacion_id_plantacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.plantacion_id_plantacion_seq OWNER TO postgres;

--
-- TOC entry 4960 (class 0 OID 0)
-- Dependencies: 223
-- Name: plantacion_id_plantacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.plantacion_id_plantacion_seq OWNED BY public.plantacion.id_plantacion;


--
-- TOC entry 228 (class 1259 OID 16568)
-- Name: sensor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sensor (
    id_sensor integer NOT NULL,
    tipo_sensor character varying(100),
    descripcion character varying(200)
);


ALTER TABLE public.sensor OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16567)
-- Name: sensor_id_sensor_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sensor_id_sensor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sensor_id_sensor_seq OWNER TO postgres;

--
-- TOC entry 4961 (class 0 OID 0)
-- Dependencies: 227
-- Name: sensor_id_sensor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sensor_id_sensor_seq OWNED BY public.sensor.id_sensor;


--
-- TOC entry 231 (class 1259 OID 16590)
-- Name: vuelo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vuelo (
    id_vuelo integer NOT NULL,
    id_drone integer NOT NULL,
    id_parcela integer NOT NULL,
    fecha_hora timestamp without time zone,
    reporte_pdf character varying(200)
);


ALTER TABLE public.vuelo OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 16589)
-- Name: vuelo_id_vuelo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vuelo_id_vuelo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vuelo_id_vuelo_seq OWNER TO postgres;

--
-- TOC entry 4962 (class 0 OID 0)
-- Dependencies: 230
-- Name: vuelo_id_vuelo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vuelo_id_vuelo_seq OWNED BY public.vuelo.id_vuelo;


--
-- TOC entry 4776 (class 2604 OID 16521)
-- Name: cliente id_cliente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cliente ALTER COLUMN id_cliente SET DEFAULT nextval('public.cliente_id_cliente_seq'::regclass);


--
-- TOC entry 4778 (class 2604 OID 16540)
-- Name: cultivo id_cultivo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cultivo ALTER COLUMN id_cultivo SET DEFAULT nextval('public.cultivo_id_cultivo_seq'::regclass);


--
-- TOC entry 4780 (class 2604 OID 16564)
-- Name: drones id_drones; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.drones ALTER COLUMN id_drones SET DEFAULT nextval('public.drones_id_drones_seq'::regclass);


--
-- TOC entry 4777 (class 2604 OID 16528)
-- Name: parcelas id_parcelas; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcelas ALTER COLUMN id_parcelas SET DEFAULT nextval('public.parcelas_id_parcelas_seq'::regclass);


--
-- TOC entry 4779 (class 2604 OID 16547)
-- Name: plantacion id_plantacion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.plantacion ALTER COLUMN id_plantacion SET DEFAULT nextval('public.plantacion_id_plantacion_seq'::regclass);


--
-- TOC entry 4781 (class 2604 OID 16571)
-- Name: sensor id_sensor; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sensor ALTER COLUMN id_sensor SET DEFAULT nextval('public.sensor_id_sensor_seq'::regclass);


--
-- TOC entry 4782 (class 2604 OID 16593)
-- Name: vuelo id_vuelo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vuelo ALTER COLUMN id_vuelo SET DEFAULT nextval('public.vuelo_id_vuelo_seq'::regclass);


--
-- TOC entry 4784 (class 2606 OID 16523)
-- Name: cliente cliente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT cliente_pkey PRIMARY KEY (id_cliente);


--
-- TOC entry 4788 (class 2606 OID 16542)
-- Name: cultivo cultivo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cultivo
    ADD CONSTRAINT cultivo_pkey PRIMARY KEY (id_cultivo);


--
-- TOC entry 4792 (class 2606 OID 16566)
-- Name: drones drones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.drones
    ADD CONSTRAINT drones_pkey PRIMARY KEY (id_drones);


--
-- TOC entry 4796 (class 2606 OID 16578)
-- Name: equip_dron equip_dron_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equip_dron
    ADD CONSTRAINT equip_dron_pkey PRIMARY KEY (id_drone, id_sensor);


--
-- TOC entry 4786 (class 2606 OID 16530)
-- Name: parcelas parcelas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcelas
    ADD CONSTRAINT parcelas_pkey PRIMARY KEY (id_parcelas);


--
-- TOC entry 4790 (class 2606 OID 16549)
-- Name: plantacion plantacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.plantacion
    ADD CONSTRAINT plantacion_pkey PRIMARY KEY (id_plantacion);


--
-- TOC entry 4794 (class 2606 OID 16573)
-- Name: sensor sensor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sensor
    ADD CONSTRAINT sensor_pkey PRIMARY KEY (id_sensor);


--
-- TOC entry 4798 (class 2606 OID 16595)
-- Name: vuelo vuelo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vuelo
    ADD CONSTRAINT vuelo_pkey PRIMARY KEY (id_vuelo);


--
-- TOC entry 4802 (class 2606 OID 16579)
-- Name: equip_dron equip_dron_id_drone_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equip_dron
    ADD CONSTRAINT equip_dron_id_drone_fkey FOREIGN KEY (id_drone) REFERENCES public.drones(id_drones);


--
-- TOC entry 4803 (class 2606 OID 16584)
-- Name: equip_dron equip_dron_id_sensor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equip_dron
    ADD CONSTRAINT equip_dron_id_sensor_fkey FOREIGN KEY (id_sensor) REFERENCES public.sensor(id_sensor);


--
-- TOC entry 4799 (class 2606 OID 16531)
-- Name: parcelas parcelas_id_cliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcelas
    ADD CONSTRAINT parcelas_id_cliente_fkey FOREIGN KEY (id_cliente) REFERENCES public.cliente(id_cliente);


--
-- TOC entry 4800 (class 2606 OID 16555)
-- Name: plantacion plantacion_id_cultivo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.plantacion
    ADD CONSTRAINT plantacion_id_cultivo_fkey FOREIGN KEY (id_cultivo) REFERENCES public.cultivo(id_cultivo);


--
-- TOC entry 4801 (class 2606 OID 16550)
-- Name: plantacion plantacion_id_parcela_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.plantacion
    ADD CONSTRAINT plantacion_id_parcela_fkey FOREIGN KEY (id_parcela) REFERENCES public.parcelas(id_parcelas);


--
-- TOC entry 4804 (class 2606 OID 16596)
-- Name: vuelo vuelo_id_drone_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vuelo
    ADD CONSTRAINT vuelo_id_drone_fkey FOREIGN KEY (id_drone) REFERENCES public.drones(id_drones);


--
-- TOC entry 4805 (class 2606 OID 16601)
-- Name: vuelo vuelo_id_parcela_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vuelo
    ADD CONSTRAINT vuelo_id_parcela_fkey FOREIGN KEY (id_parcela) REFERENCES public.parcelas(id_parcelas);


-- Completed on 2026-05-20 11:42:44

--
-- PostgreSQL database dump complete
--

\unrestrict ery3XIXMScUMFmM7YeN8GuPZzveMb68bSRWuhwX6yNfkInXe3l4fRzY249UeEZ0

