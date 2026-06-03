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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    shape text NOT NULL,
    have_sm_blackhole boolean,
    constellation text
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
    name character varying(30) NOT NULL,
    is_spherical boolean,
    is_tidally_locked boolean,
    planet_id integer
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
    name character varying(30) NOT NULL,
    planet_type text,
    mass_in_earths numeric(6,2),
    distance_from_star_in_au numeric(5,3),
    number_of_moons integer,
    star_id integer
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
    name character varying(30) NOT NULL,
    star_type text NOT NULL,
    star_mass_in_suns numeric(5,2),
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_remnant; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_remnant (
    star_remnant_id integer NOT NULL,
    name character varying(30) NOT NULL,
    type text,
    solar_masses integer,
    radius_in_km integer
);


ALTER TABLE public.star_remnant OWNER TO freecodecamp;

--
-- Name: star_remnant_star_remnant_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_remnant_star_remnant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_remnant_star_remnant_id_seq OWNER TO freecodecamp;

--
-- Name: star_remnant_star_remnant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_remnant_star_remnant_id_seq OWNED BY public.star_remnant.star_remnant_id;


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
-- Name: star_remnant star_remnant_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_remnant ALTER COLUMN star_remnant_id SET DEFAULT nextval('public.star_remnant_star_remnant_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', true, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', true, 'Andromeda');
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', 'Dwarf Barred Spiral Galaxy', true, 'Mensa and Dorado');
INSERT INTO public.galaxy VALUES (6, 'Triangulum Galaxy (M33)', 'Unbarred Spiral Galaxy', false, 'The Triangle');
INSERT INTO public.galaxy VALUES (4, 'Sombrero galaxy (M104)', 'Lenticular', true, 'Virgo');
INSERT INTO public.galaxy VALUES (3, 'Messier 87', 'Eliptical', true, 'Virgo');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', true, true, 3);
INSERT INTO public.moon VALUES (2, 'Deimos', false, true, 4);
INSERT INTO public.moon VALUES (3, 'Phobos', false, true, 4);
INSERT INTO public.moon VALUES (4, 'Ganymade', true, true, 5);
INSERT INTO public.moon VALUES (6, 'Io', true, true, 5);
INSERT INTO public.moon VALUES (7, 'Europe', true, true, 5);
INSERT INTO public.moon VALUES (8, 'Calisto', true, true, 5);
INSERT INTO public.moon VALUES (9, 'Enceladus', true, true, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', true, true, 6);
INSERT INTO public.moon VALUES (11, 'Hyperion', false, false, 6);
INSERT INTO public.moon VALUES (12, 'Pheobe', false, false, 6);
INSERT INTO public.moon VALUES (13, 'Titania', true, true, 7);
INSERT INTO public.moon VALUES (14, 'Oberon', true, true, 7);
INSERT INTO public.moon VALUES (15, 'Umbriel', true, true, 7);
INSERT INTO public.moon VALUES (16, 'Ariel', true, true, 7);
INSERT INTO public.moon VALUES (17, 'Miranda', true, true, 7);
INSERT INTO public.moon VALUES (18, 'Triton', true, true, 8);
INSERT INTO public.moon VALUES (19, 'Nereid', false, false, 8);
INSERT INTO public.moon VALUES (20, 'Proteus', false, true, 8);
INSERT INTO public.moon VALUES (5, 'Titan', true, true, 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (3, 'Earth', 'Terrestrial', 1.00, 1.000, 1, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', 317.80, 5.200, 115, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', 14.54, 19.200, 29, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', 17.15, 30.100, 16, 1);
INSERT INTO public.planet VALUES (1, 'Mercury', 'Terrestrial', 0.05, 0.387, 0, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Terrestrial', 0.81, 0.723, 0, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Terrestrial', 0.11, 1.520, 2, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', 95.16, 9.540, 274, 1);
INSERT INTO public.planet VALUES (9, 'TRAPPIST-1b', 'Terrestrial', 0.85, 0.011, NULL, 7);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1d', 'Terrestrial', 0.41, 0.021, NULL, 7);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', 'Terrestrial', 0.62, 0.028, NULL, 7);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1f', 'Terrestrial', 0.68, 0.037, NULL, 7);
INSERT INTO public.planet VALUES (13, 'TRAPPIST-1g', 'Terrestrial', 1.34, 0.045, NULL, 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow-White', 1.00, 1);
INSERT INTO public.star VALUES (2, 'AE Andromedae', 'Blue-White', 95.32, 2);
INSERT INTO public.star VALUES (3, 'AF Andromedae', 'Blue', 105.87, 2);
INSERT INTO public.star VALUES (4, 'B324', 'Yellow hypergiant', 35.40, 6);
INSERT INTO public.star VALUES (5, 'R136a1', 'Blue hypergiant', 260.03, 5);
INSERT INTO public.star VALUES (6, 'Sirius A', 'White', 2.06, 1);
INSERT INTO public.star VALUES (7, 'TRAPPIST-1', 'Red Dwarf', 0.08, 1);


--
-- Data for Name: star_remnant; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_remnant VALUES (1, 'Gaia BH1', 'Black Hole', 10, 24);
INSERT INTO public.star_remnant VALUES (2, 'Gaia BH3', 'Black Hole', 33, 97);
INSERT INTO public.star_remnant VALUES (3, 'RX J1856.5−3754', 'Neutron Star', 2, 14);
INSERT INTO public.star_remnant VALUES (4, 'Calvera', 'Pulsar', 2, 15);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_remnant_star_remnant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_remnant_star_remnant_id_seq', 4, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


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
-- Name: star_remnant star_remnant_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_remnant
    ADD CONSTRAINT star_remnant_name_key UNIQUE (name);


--
-- Name: star_remnant star_remnant_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_remnant
    ADD CONSTRAINT star_remnant_pkey PRIMARY KEY (star_remnant_id);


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

