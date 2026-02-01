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
-- Name: body_assessment; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.body_assessment (
    body_assessment_id integer NOT NULL,
    name character varying(100) NOT NULL,
    body_type text NOT NULL,
    body_id integer NOT NULL,
    current_survivability_rating integer,
    future_prospect_rating integer,
    notes text,
    created_at timestamp without time zone DEFAULT now(),
    CONSTRAINT body_assessment_current_survivability_rating_check CHECK (((current_survivability_rating >= 1) AND (current_survivability_rating <= 5))),
    CONSTRAINT body_assessment_future_prospect_rating_check CHECK (((future_prospect_rating >= 1) AND (future_prospect_rating <= 5)))
);


ALTER TABLE public.body_assessment OWNER TO freecodecamp;

--
-- Name: body_assessment_body_assessment_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.body_assessment_body_assessment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.body_assessment_body_assessment_id_seq OWNER TO freecodecamp;

--
-- Name: body_assessment_body_assessment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.body_assessment_body_assessment_id_seq OWNED BY public.body_assessment.body_assessment_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    diameter_in_ly integer,
    age_in_millions_of_years numeric,
    description text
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
    name character varying(50) NOT NULL,
    diameter_in_km integer,
    age_in_millions_of_years numeric,
    descrition text,
    is_spherical boolean,
    planet_id integer NOT NULL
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
    name character varying(50) NOT NULL,
    diameter_in_km integer,
    age_in_millions_of_years numeric,
    descrition text,
    has_life boolean,
    star_id integer NOT NULL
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
    name character varying(50) NOT NULL,
    diameter_in_km integer,
    age_in_millions_of_years numeric,
    description text,
    star_type character varying(1),
    galaxy_id integer NOT NULL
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
-- Name: body_assessment body_assessment_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.body_assessment ALTER COLUMN body_assessment_id SET DEFAULT nextval('public.body_assessment_body_assessment_id_seq'::regclass);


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
-- Data for Name: body_assessment; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.body_assessment VALUES (1, 'Baseline Habitability', 'planet', 3, 5, 5, 'Only known body with stable surface life.', '2026-01-31 19:08:26.322263');
INSERT INTO public.body_assessment VALUES (2, 'Near-Term Colonization Potential', 'planet', 4, 2, 3, 'Harsh environment but reachable and resource-rich.', '2026-01-31 19:08:41.203664');
INSERT INTO public.body_assessment VALUES (3, 'Outer System Long-Term Prospects', 'moon', 8, 1, 4, 'Extreme cold but strong prebiotic chemistry potential.', '2026-01-31 19:08:52.464934');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 105700, 13600, 'A barred spiral galaxy containing the Solar System, with billions of stars and planetary systems.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 220000, 10000, 'The nearest major galaxy to the Milky Way, expected to collide and merge with it in several billion years.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 60000, 12000, 'A spiral galaxy in the Local Group, smaller than the Milky Way but rich in star-forming regions.');
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 120000, 13000, 'A giant elliptical galaxy famous for hosting a supermassive black hole imaged by the Event Horizon Telescope.');
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', 14000, 13000, 'A satellite galaxy of the Milky Way, irregular in shape and active in star formation.');
INSERT INTO public.galaxy VALUES (6, 'Sombrero Galaxy', 50000, 11000, 'A spiral galaxy with a bright nucleus and a prominent dust lane, resembling a sombrero hat.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3474, 4500, 'Earth’s only natural satellite.', true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 4500, 'Larger and closer moon of Mars.', false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 12, 4500, 'Smaller outer moon of Mars.', false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 3643, 4500, 'Volcanically active moon.', true, 7);
INSERT INTO public.moon VALUES (5, 'Europa', 3121, 4500, 'Icy moon with subsurface ocean.', true, 7);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5268, 4500, 'Largest moon in the Solar System.', true, 7);
INSERT INTO public.moon VALUES (7, 'Callisto', 4820, 4500, 'Heavily cratered icy moon.', true, 7);
INSERT INTO public.moon VALUES (8, 'Titan', 5150, 4500, 'Moon with thick atmosphere and methane lakes.', true, 8);
INSERT INTO public.moon VALUES (9, 'Enceladus', 504, 4500, 'Icy moon with water geysers.', true, 8);
INSERT INTO public.moon VALUES (10, 'Mimas', 396, 4500, 'Small moon with large impact crater.', true, 8);
INSERT INTO public.moon VALUES (11, 'Prox-b I', 1800, 4800, 'Hypothetical moon of Proxima b.', true, 5);
INSERT INTO public.moon VALUES (12, 'Prox-b II', 900, 4800, 'Rocky irregular satellite.', false, 5);
INSERT INTO public.moon VALUES (13, 'Sirius-Ab Alpha', 2200, 242, 'Large moon orbiting a gas giant.', true, 7);
INSERT INTO public.moon VALUES (14, 'Sirius-Ab Beta', 1100, 242, 'Captured icy satellite.', true, 7);
INSERT INTO public.moon VALUES (15, 'Betel-Prime I', 6000, 10000, 'Massive moon affected by stellar radiation.', true, 9);
INSERT INTO public.moon VALUES (16, 'Betel-Prime II', 3200, 10000, 'Tidally locked volcanic moon.', true, 9);
INSERT INTO public.moon VALUES (17, 'Rigel-I Alpha', 4100, 8000, 'Hot moon with thin atmosphere.', true, 11);
INSERT INTO public.moon VALUES (18, 'Rigel-I Beta', 2100, 8000, 'Dense rocky moon.', true, 11);
INSERT INTO public.moon VALUES (19, 'SD-Alpha I', 7000, 3000, 'Extremely large moon orbiting a luminous planet.', true, 12);
INSERT INTO public.moon VALUES (20, 'SD-Alpha II', 1500, 3000, 'Irregular captured moon.', false, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4879, 4500, 'Small rocky planet closest to its star.', false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 12104, 4500, 'Rocky planet with extreme greenhouse effect.', false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 12742, 4500, 'Only known planet to support life.', true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 6779, 4500, 'Cold desert planet with signs of ancient water.', false, 1);
INSERT INTO public.planet VALUES (5, 'Proxima b', 11400, 4800, 'Exoplanet within the habitable zone of Proxima Centauri.', false, 2);
INSERT INTO public.planet VALUES (6, 'Proxima c', 13000, 4800, 'Cold super-Earth orbiting Proxima Centauri.', false, 2);
INSERT INTO public.planet VALUES (7, 'Sirius Ab', 24000, 242, 'Gas giant orbiting the Sirius star system.', false, 3);
INSERT INTO public.planet VALUES (8, 'Sirius Ac', 15000, 242, 'Ice giant in a distant orbit around Sirius.', false, 3);
INSERT INTO public.planet VALUES (9, 'Betel Prime', 180000, 10000, 'Massive gas planet orbiting Betelgeuse.', false, 4);
INSERT INTO public.planet VALUES (10, 'Betel Minor', 90000, 10000, 'Unstable planet affected by stellar expansion.', false, 4);
INSERT INTO public.planet VALUES (11, 'Rigel I', 140000, 8000, 'Hot gas giant with intense radiation.', false, 5);
INSERT INTO public.planet VALUES (12, 'S Doradus Alpha', 200000, 3000, 'Extremely large gas planet near a luminous blue variable star.', false, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', NULL, 4600, 'A G-type main-sequence star at the center of the Solar System, providing energy necessary for life on Earth.', 'G', 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', NULL, 4800, 'A small red dwarf star and the closest known star to the Sun.', 'M', 1);
INSERT INTO public.star VALUES (3, 'Sirius', NULL, 242, 'The brightest star in Earth’s night sky, part of a binary star system.', 'A', 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', NULL, 10000, 'A red supergiant star nearing the end of its life cycle and expected to go supernova.', 'M', 1);
INSERT INTO public.star VALUES (5, 'Rigel', NULL, 8000, 'A blue supergiant star with extremely high luminosity compared to the Sun.', 'B', 1);
INSERT INTO public.star VALUES (6, 'S Doradus', NULL, 3000, 'One of the most luminous stars known, located in the Large Magellanic Cloud.', 'B', 5);


--
-- Name: body_assessment_body_assessment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.body_assessment_body_assessment_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: body_assessment body_assessment_name_body_type_body_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.body_assessment
    ADD CONSTRAINT body_assessment_name_body_type_body_id_key UNIQUE (name, body_type, body_id);


--
-- Name: body_assessment body_assessment_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.body_assessment
    ADD CONSTRAINT body_assessment_pkey PRIMARY KEY (body_assessment_id);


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

