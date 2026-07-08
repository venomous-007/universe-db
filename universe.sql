--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: cluster; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.cluster (
    cluster_id integer NOT NULL,
    name character varying NOT NULL,
    discovery_year integer NOT NULL,
    description text
);


ALTER TABLE public.cluster OWNER TO freecodecamp;

--
-- Name: cluster_cluster_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.cluster_cluster_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cluster_cluster_id_seq OWNER TO freecodecamp;

--
-- Name: cluster_cluster_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.cluster_cluster_id_seq OWNED BY public.cluster.cluster_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    cluster_id integer NOT NULL,
    type character varying,
    diameter_ly numeric,
    star_count integer,
    has_black_hole boolean,
    is_barred boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying NOT NULL,
    planet_id integer NOT NULL,
    year integer,
    radius_km numeric,
    period numeric,
    is_locked boolean,
    description text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    star_id integer NOT NULL,
    type character varying,
    period integer,
    moon_count integer,
    distance numeric,
    is_habitable boolean,
    has_ring boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying,
    temp integer,
    mass numeric,
    is_variable boolean,
    has_planetary_system boolean
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: cluster cluster_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cluster ALTER COLUMN cluster_id SET DEFAULT nextval('public.cluster_cluster_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: cluster; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.cluster VALUES (1, 'local group', 1936, 'Group containing the Milky Way, Andromeda, and ~80 smaller galaxies');
INSERT INTO public.cluster VALUES (2, 'virgo cluster', 1784, 'Large cluster of ~1300 galaxies in Virgo');
INSERT INTO public.cluster VALUES (3, 'coma cluster', 1785, 'Rich cluster used by Zwicky to infer dark matter');
INSERT INTO public.cluster VALUES (4, 'fornax cluster', 1926, 'Second-richest cluster within 100 Mly');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'milky way', 1, 'spiral', 105, 250, true, true);
INSERT INTO public.galaxy VALUES (2, 'andromeda', 1, 'spiral', 220, 100, true, true);
INSERT INTO public.galaxy VALUES (3, 'triangulum', 1, 'spiral', 60, 400, false, false);
INSERT INTO public.galaxy VALUES (4, 'messier 87', 2, 'elliptical', 120, 100, true, false);
INSERT INTO public.galaxy VALUES (5, 'NGC 4874', 3, 'elliptical', 100, 400, true, false);
INSERT INTO public.galaxy VALUES (6, 'NGC 1399', 4, 'elliptical', 450, 400, true, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon', 3, -4600, 1737.40, 27.320, true, 'Cratered regolith with basaltic maria');
INSERT INTO public.moon VALUES (2, 'phobos', 4, 1877, 11.27, 0.319, true, 'Heavily cratered, irregular shape');
INSERT INTO public.moon VALUES (3, 'deimos', 4, 1877, 6.20, 1.263, true, 'Smooth, dusty surface');
INSERT INTO public.moon VALUES (4, 'Io', 5, 1610, 1821.60, 1.796, true, 'Volcanically active, sulfur-covered');
INSERT INTO public.moon VALUES (5, 'europa', 5, 1610, 1560.80, 3.551, true, 'Icy crust over subsurface ocean');
INSERT INTO public.moon VALUES (6, 'ganymede', 5, 1610, 2410.2, 16.38, true, 'Largest moon, mix of cratered and grooved terrain');
INSERT INTO public.moon VALUES (7, 'callisto', 5, 1610, 2410.30, 16.668, true, 'Ancient heavily cratered surface');
INSERT INTO public.moon VALUES (8, 'titan', 6, 1655, 2574.70, 15.945, true, 'Thick nitrogen atmosphere, methane lakes');
INSERT INTO public.moon VALUES (9, 'rhea', 6, 1672, 763.80, 4.518, true, 'Icy, cratered surface');
INSERT INTO public.moon VALUES (10, 'iapteus', 6, 1671, 734.50, 79.520, true, 'Two-toned coloring, equatorial ridge');
INSERT INTO public.moon VALUES (11, 'dione', 6, 1684, 561.20, 2.737, true, 'Wispy terrain, ice cliffs');
INSERT INTO public.moon VALUES (12, 'tethys', 6, 1684, 531.10, 1.888, true, 'Large impact crater Odysseus');
INSERT INTO public.moon VALUES (13, 'titana', 7, 1787, 788.40, 8.706, true, 'Canyons and fault lines');
INSERT INTO public.moon VALUES (14, 'oberona', 7, 1787, 761.40, 13.461, true, 'Heavily cratered, dark surface');
INSERT INTO public.moon VALUES (15, 'miranda', 7, 1948, 235.80, 1.413, true, 'Chaotic, patchwork terrain');
INSERT INTO public.moon VALUES (16, 'triton', 8, 1846, 1353.20, 5.877, true, 'Retrograde orbit, nitrogen geysers');
INSERT INTO public.moon VALUES (17, 'nereid', 8, 1949, 170.00, 360.130, false, 'Highly eccentric orbit');
INSERT INTO public.moon VALUES (18, 'sirius Ab I', 9, 2010, 900.00, 12.400, true, 'Rocky, tidally heated surface');
INSERT INTO public.moon VALUES (19, 'betelgeuse I-a', 10, 2015, 1500.00, 20.100, false, 'Ash-covered from stellar mass loss');
INSERT INTO public.moon VALUES (20, 'proxima b I', 11, 2018, 400.00, 3.200, true, 'Hypothesized rocky moon');
INSERT INTO public.moon VALUES (21, 'proxima c I', 12, 2019, 600.00, 45.700, true, 'Cold, ice-covered surface');
INSERT INTO public.moon VALUES (22, 'alphetraz I-a', 13, 2012, 1100.00, 30.500, true, 'Gas giant moon with faint rings');
INSERT INTO public.moon VALUES (23, 'mirach I-a', 14, 2016, 850.00, 60.200, true, 'Frozen nitrogen surface');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'mercury', 1, 'terrestrial', 88, 0, 0.3900, false, false);
INSERT INTO public.planet VALUES (2, 'venus', 1, 'terrestrial', 225, 0, 0.7200, false, false);
INSERT INTO public.planet VALUES (3, 'earth', 1, 'terrestrail', 365, 1, 1.000, true, false);
INSERT INTO public.planet VALUES (4, 'mars', 1, 'terrestrial', 687, 2, 1.5200, false, false);
INSERT INTO public.planet VALUES (5, 'jupiter', 1, 'gas giant', 4333, 4, 5.200, false, true);
INSERT INTO public.planet VALUES (6, 'saturn', 1, 'gas gaint', 10759, 5, 9.5400, false, true);
INSERT INTO public.planet VALUES (7, 'uranus', 1, 'ice giant', 30687, 3, 19.200, false, true);
INSERT INTO public.planet VALUES (8, 'neptune', 1, 'ice giant', 60190, 2, 30.060, false, true);
INSERT INTO public.planet VALUES (9, 'sirius ab', 1, 'gas giant', 500, 1, 2.100, false, false);
INSERT INTO public.planet VALUES (10, 'betelguese I', 3, 'rogue giant', 1200, 1, 3.400, false, false);
INSERT INTO public.planet VALUES (11, 'proxima b', 4, 'super-earth', 1907, 1, 1.4890, false, false);
INSERT INTO public.planet VALUES (12, 'proxima c', 4, 'terrestrial', 11, 1, 0.0485, true, false);
INSERT INTO public.planet VALUES (13, 'alpheratz I', 5, 'gas giant', 900, 1, 4.000, false, true);
INSERT INTO public.planet VALUES (14, 'mirach I', 6, 'ice giant', 2200, 1, 6.700, false, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'sun', 1, 'G2V', 5778, 1.000, false, true);
INSERT INTO public.star VALUES (2, 'sirius', 1, 'A1V', 9940, 2.020, false, false);
INSERT INTO public.star VALUES (3, 'betelgeuse', 1, 'M1-2Ia', 3600, 16.500, true, true);
INSERT INTO public.star VALUES (4, 'proxima centauri', 1, 'M5.5Ve', 3042, 0.122, true, true);
INSERT INTO public.star VALUES (5, 'alpheratz', 2, 'B9p', 13800, 3.800, false, true);
INSERT INTO public.star VALUES (6, 'mirach', 3, 'MOII', 3817, 2.500, false, true);


--
-- Name: cluster_cluster_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.cluster_cluster_id_seq', 4, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 23, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: cluster cluster_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cluster
    ADD CONSTRAINT cluster_name_key UNIQUE (name);


--
-- Name: cluster cluster_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cluster
    ADD CONSTRAINT cluster_pkey PRIMARY KEY (cluster_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy galaxy_cluster_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_cluster_id_fkey FOREIGN KEY (cluster_id) REFERENCES public.cluster(cluster_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

