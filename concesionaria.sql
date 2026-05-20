--
-- PostgreSQL database dump
--

\restrict ucD0PzqeESMTdb7PBkxjCrTcjhga7yZ3SXXQ4JcOqJgeSI4F5LYP1dmky7e20jt

-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.10

-- Started on 2026-05-20 11:43:29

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
-- TOC entry 230 (class 1259 OID 16457)
-- Name: automovil; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.automovil (
    id_chasis character varying(50) NOT NULL,
    precio numeric(10,2) NOT NULL,
    descuento numeric(5,2),
    id_modelo integer NOT NULL
);


ALTER TABLE public.automovil OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16416)
-- Name: caracteristicas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.caracteristicas (
    id_caracteristicas integer NOT NULL,
    nombre character varying(100) NOT NULL
);


ALTER TABLE public.caracteristicas OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16415)
-- Name: caracteristicas_id_caracteristicas_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.caracteristicas_id_caracteristicas_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.caracteristicas_id_caracteristicas_seq OWNER TO postgres;

--
-- TOC entry 4985 (class 0 OID 0)
-- Dependencies: 223
-- Name: caracteristicas_id_caracteristicas_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.caracteristicas_id_caracteristicas_seq OWNED BY public.caracteristicas.id_caracteristicas;


--
-- TOC entry 227 (class 1259 OID 16439)
-- Name: concesionaria; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.concesionaria (
    id_concesionaria integer NOT NULL,
    nombre character varying(150) NOT NULL,
    direccion character varying(200),
    telefono character varying(30)
);


ALTER TABLE public.concesionaria OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16438)
-- Name: concesionaria_id_concesionaria_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.concesionaria_id_concesionaria_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.concesionaria_id_concesionaria_seq OWNER TO postgres;

--
-- TOC entry 4986 (class 0 OID 0)
-- Dependencies: 226
-- Name: concesionaria_id_concesionaria_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.concesionaria_id_concesionaria_seq OWNED BY public.concesionaria.id_concesionaria;


--
-- TOC entry 220 (class 1259 OID 16397)
-- Name: datos_tecnicos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.datos_tecnicos (
    id_datos_tecnicos integer NOT NULL,
    potencia character varying(50),
    cilindrada character varying(50)
);


ALTER TABLE public.datos_tecnicos OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16396)
-- Name: datos_tecnicos_id_datos_tecnicos_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.datos_tecnicos_id_datos_tecnicos_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.datos_tecnicos_id_datos_tecnicos_seq OWNER TO postgres;

--
-- TOC entry 4987 (class 0 OID 0)
-- Dependencies: 219
-- Name: datos_tecnicos_id_datos_tecnicos_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.datos_tecnicos_id_datos_tecnicos_seq OWNED BY public.datos_tecnicos.id_datos_tecnicos;


--
-- TOC entry 218 (class 1259 OID 16390)
-- Name: marca; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.marca (
    id_marca integer NOT NULL,
    nombre character varying(100) NOT NULL
);


ALTER TABLE public.marca OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16389)
-- Name: marca_id_marca_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.marca_id_marca_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.marca_id_marca_seq OWNER TO postgres;

--
-- TOC entry 4988 (class 0 OID 0)
-- Dependencies: 217
-- Name: marca_id_marca_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.marca_id_marca_seq OWNED BY public.marca.id_marca;


--
-- TOC entry 222 (class 1259 OID 16404)
-- Name: modelo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.modelo (
    id_modelo integer NOT NULL,
    nombre character varying(100) NOT NULL,
    id_marca integer NOT NULL
);


ALTER TABLE public.modelo OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16422)
-- Name: modelo_caracteristica; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.modelo_caracteristica (
    id_modelo integer NOT NULL,
    id_caracteristica integer NOT NULL,
    tipo character varying(10) NOT NULL,
    precio numeric(10,2),
    CONSTRAINT modelo_caracteristica_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['serie'::character varying, 'extra'::character varying])::text[])))
);


ALTER TABLE public.modelo_caracteristica OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16403)
-- Name: modelo_id_modelo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.modelo_id_modelo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.modelo_id_modelo_seq OWNER TO postgres;

--
-- TOC entry 4989 (class 0 OID 0)
-- Dependencies: 221
-- Name: modelo_id_modelo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.modelo_id_modelo_seq OWNED BY public.modelo.id_modelo;


--
-- TOC entry 229 (class 1259 OID 16446)
-- Name: servicios_oficiales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.servicios_oficiales (
    id_servicio_oficial integer NOT NULL,
    nombre character varying(150) NOT NULL,
    domicilio character varying(200),
    cuit character varying(20),
    id_concesionaria integer NOT NULL
);


ALTER TABLE public.servicios_oficiales OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 16445)
-- Name: servicios_oficiales_id_servicio_oficial_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.servicios_oficiales_id_servicio_oficial_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.servicios_oficiales_id_servicio_oficial_seq OWNER TO postgres;

--
-- TOC entry 4990 (class 0 OID 0)
-- Dependencies: 228
-- Name: servicios_oficiales_id_servicio_oficial_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.servicios_oficiales_id_servicio_oficial_seq OWNED BY public.servicios_oficiales.id_servicio_oficial;


--
-- TOC entry 232 (class 1259 OID 16468)
-- Name: vendedor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vendedor (
    id_vendedor integer NOT NULL,
    nombre character varying(150) NOT NULL,
    dni character varying(20) NOT NULL,
    domicilio character varying(200),
    id_concesionaria integer NOT NULL
);


ALTER TABLE public.vendedor OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16467)
-- Name: vendedor_id_vendedor_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vendedor_id_vendedor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vendedor_id_vendedor_seq OWNER TO postgres;

--
-- TOC entry 4991 (class 0 OID 0)
-- Dependencies: 231
-- Name: vendedor_id_vendedor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vendedor_id_vendedor_seq OWNED BY public.vendedor.id_vendedor;


--
-- TOC entry 234 (class 1259 OID 16482)
-- Name: venta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.venta (
    id_venta integer NOT NULL,
    id_chasis character varying(50) NOT NULL,
    precio_final numeric(10,2) NOT NULL,
    metodo_pago character varying(20) NOT NULL,
    fecha_entrega date,
    id_concesionaria integer,
    id_servicio_oficial integer,
    CONSTRAINT venta_metodo_pago_check CHECK (((metodo_pago)::text = ANY ((ARRAY['contado'::character varying, 'financiera'::character varying])::text[])))
);


ALTER TABLE public.venta OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 16481)
-- Name: venta_id_venta_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.venta_id_venta_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.venta_id_venta_seq OWNER TO postgres;

--
-- TOC entry 4992 (class 0 OID 0)
-- Dependencies: 233
-- Name: venta_id_venta_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.venta_id_venta_seq OWNED BY public.venta.id_venta;


--
-- TOC entry 236 (class 1259 OID 16505)
-- Name: version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.version (
    id_version integer NOT NULL,
    nombre_version character varying(150) NOT NULL,
    id_datos_tecnicos integer
);


ALTER TABLE public.version OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 16504)
-- Name: version_id_version_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.version_id_version_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.version_id_version_seq OWNER TO postgres;

--
-- TOC entry 4993 (class 0 OID 0)
-- Dependencies: 235
-- Name: version_id_version_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.version_id_version_seq OWNED BY public.version.id_version;


--
-- TOC entry 4793 (class 2604 OID 16419)
-- Name: caracteristicas id_caracteristicas; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.caracteristicas ALTER COLUMN id_caracteristicas SET DEFAULT nextval('public.caracteristicas_id_caracteristicas_seq'::regclass);


--
-- TOC entry 4794 (class 2604 OID 16442)
-- Name: concesionaria id_concesionaria; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concesionaria ALTER COLUMN id_concesionaria SET DEFAULT nextval('public.concesionaria_id_concesionaria_seq'::regclass);


--
-- TOC entry 4791 (class 2604 OID 16400)
-- Name: datos_tecnicos id_datos_tecnicos; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.datos_tecnicos ALTER COLUMN id_datos_tecnicos SET DEFAULT nextval('public.datos_tecnicos_id_datos_tecnicos_seq'::regclass);


--
-- TOC entry 4790 (class 2604 OID 16393)
-- Name: marca id_marca; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marca ALTER COLUMN id_marca SET DEFAULT nextval('public.marca_id_marca_seq'::regclass);


--
-- TOC entry 4792 (class 2604 OID 16407)
-- Name: modelo id_modelo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelo ALTER COLUMN id_modelo SET DEFAULT nextval('public.modelo_id_modelo_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 16449)
-- Name: servicios_oficiales id_servicio_oficial; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.servicios_oficiales ALTER COLUMN id_servicio_oficial SET DEFAULT nextval('public.servicios_oficiales_id_servicio_oficial_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 16471)
-- Name: vendedor id_vendedor; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendedor ALTER COLUMN id_vendedor SET DEFAULT nextval('public.vendedor_id_vendedor_seq'::regclass);


--
-- TOC entry 4797 (class 2604 OID 16485)
-- Name: venta id_venta; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venta ALTER COLUMN id_venta SET DEFAULT nextval('public.venta_id_venta_seq'::regclass);


--
-- TOC entry 4798 (class 2604 OID 16508)
-- Name: version id_version; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.version ALTER COLUMN id_version SET DEFAULT nextval('public.version_id_version_seq'::regclass);


--
-- TOC entry 4816 (class 2606 OID 16461)
-- Name: automovil automovil_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.automovil
    ADD CONSTRAINT automovil_pkey PRIMARY KEY (id_chasis);


--
-- TOC entry 4808 (class 2606 OID 16421)
-- Name: caracteristicas caracteristicas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.caracteristicas
    ADD CONSTRAINT caracteristicas_pkey PRIMARY KEY (id_caracteristicas);


--
-- TOC entry 4812 (class 2606 OID 16444)
-- Name: concesionaria concesionaria_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concesionaria
    ADD CONSTRAINT concesionaria_pkey PRIMARY KEY (id_concesionaria);


--
-- TOC entry 4804 (class 2606 OID 16402)
-- Name: datos_tecnicos datos_tecnicos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.datos_tecnicos
    ADD CONSTRAINT datos_tecnicos_pkey PRIMARY KEY (id_datos_tecnicos);


--
-- TOC entry 4802 (class 2606 OID 16395)
-- Name: marca marca_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.marca
    ADD CONSTRAINT marca_pkey PRIMARY KEY (id_marca);


--
-- TOC entry 4810 (class 2606 OID 16427)
-- Name: modelo_caracteristica modelo_caracteristica_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelo_caracteristica
    ADD CONSTRAINT modelo_caracteristica_pkey PRIMARY KEY (id_modelo, id_caracteristica);


--
-- TOC entry 4806 (class 2606 OID 16409)
-- Name: modelo modelo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelo
    ADD CONSTRAINT modelo_pkey PRIMARY KEY (id_modelo);


--
-- TOC entry 4814 (class 2606 OID 16451)
-- Name: servicios_oficiales servicios_oficiales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.servicios_oficiales
    ADD CONSTRAINT servicios_oficiales_pkey PRIMARY KEY (id_servicio_oficial);


--
-- TOC entry 4818 (class 2606 OID 16475)
-- Name: vendedor vendedor_dni_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendedor
    ADD CONSTRAINT vendedor_dni_key UNIQUE (dni);


--
-- TOC entry 4820 (class 2606 OID 16473)
-- Name: vendedor vendedor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendedor
    ADD CONSTRAINT vendedor_pkey PRIMARY KEY (id_vendedor);


--
-- TOC entry 4822 (class 2606 OID 16488)
-- Name: venta venta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT venta_pkey PRIMARY KEY (id_venta);


--
-- TOC entry 4824 (class 2606 OID 16510)
-- Name: version version_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.version
    ADD CONSTRAINT version_pkey PRIMARY KEY (id_version);


--
-- TOC entry 4829 (class 2606 OID 16462)
-- Name: automovil automovil_id_modelo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.automovil
    ADD CONSTRAINT automovil_id_modelo_fkey FOREIGN KEY (id_modelo) REFERENCES public.modelo(id_modelo);


--
-- TOC entry 4826 (class 2606 OID 16433)
-- Name: modelo_caracteristica modelo_caracteristica_id_caracteristica_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelo_caracteristica
    ADD CONSTRAINT modelo_caracteristica_id_caracteristica_fkey FOREIGN KEY (id_caracteristica) REFERENCES public.caracteristicas(id_caracteristicas);


--
-- TOC entry 4827 (class 2606 OID 16428)
-- Name: modelo_caracteristica modelo_caracteristica_id_modelo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelo_caracteristica
    ADD CONSTRAINT modelo_caracteristica_id_modelo_fkey FOREIGN KEY (id_modelo) REFERENCES public.modelo(id_modelo);


--
-- TOC entry 4825 (class 2606 OID 16410)
-- Name: modelo modelo_id_marca_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelo
    ADD CONSTRAINT modelo_id_marca_fkey FOREIGN KEY (id_marca) REFERENCES public.marca(id_marca);


--
-- TOC entry 4828 (class 2606 OID 16452)
-- Name: servicios_oficiales servicios_oficiales_id_concesionaria_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.servicios_oficiales
    ADD CONSTRAINT servicios_oficiales_id_concesionaria_fkey FOREIGN KEY (id_concesionaria) REFERENCES public.concesionaria(id_concesionaria);


--
-- TOC entry 4830 (class 2606 OID 16476)
-- Name: vendedor vendedor_id_concesionaria_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendedor
    ADD CONSTRAINT vendedor_id_concesionaria_fkey FOREIGN KEY (id_concesionaria) REFERENCES public.concesionaria(id_concesionaria);


--
-- TOC entry 4831 (class 2606 OID 16489)
-- Name: venta venta_id_chasis_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT venta_id_chasis_fkey FOREIGN KEY (id_chasis) REFERENCES public.automovil(id_chasis);


--
-- TOC entry 4832 (class 2606 OID 16494)
-- Name: venta venta_id_concesionaria_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT venta_id_concesionaria_fkey FOREIGN KEY (id_concesionaria) REFERENCES public.concesionaria(id_concesionaria);


--
-- TOC entry 4833 (class 2606 OID 16499)
-- Name: venta venta_id_servicio_oficial_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT venta_id_servicio_oficial_fkey FOREIGN KEY (id_servicio_oficial) REFERENCES public.servicios_oficiales(id_servicio_oficial);


--
-- TOC entry 4834 (class 2606 OID 16511)
-- Name: version version_id_datos_tecnicos_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.version
    ADD CONSTRAINT version_id_datos_tecnicos_fkey FOREIGN KEY (id_datos_tecnicos) REFERENCES public.datos_tecnicos(id_datos_tecnicos);


-- Completed on 2026-05-20 11:43:29

--
-- PostgreSQL database dump complete
--

\unrestrict ucD0PzqeESMTdb7PBkxjCrTcjhga7yZ3SXXQ4JcOqJgeSI4F5LYP1dmky7e20jt

