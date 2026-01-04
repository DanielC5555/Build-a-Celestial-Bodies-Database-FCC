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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(32) NOT NULL,
    has_life boolean
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(32) NOT NULL,
    description text NOT NULL,
    age_in_mil integer,
    has_life boolean,
    distance_from_earth numeric(25,2)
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
    name character varying(32) NOT NULL,
    description text NOT NULL,
    age_in_mil integer,
    has_life boolean,
    distance_from_earth numeric(25,2),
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
    name character varying(32) NOT NULL,
    description text NOT NULL,
    age_in_mil integer,
    has_life boolean,
    distance_from_earth numeric(25,2),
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
    name character varying(32) NOT NULL,
    description text NOT NULL,
    age_in_mil integer,
    has_life boolean,
    distance_from_earth numeric(25,2),
    galaxy_id integer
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, '4 Vesta', false);
INSERT INTO public.asteroid VALUES (2, '1 Ceres', false);
INSERT INTO public.asteroid VALUES (3, '2 Pallas', false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 'Nearest galaxy to milky way', 10000, false, 2.50);
INSERT INTO public.galaxy VALUES (2, 'Milky Way', 'Home galaxy for planet Earth.', 13600, true, 0.00);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third largest in local group.', 5000, false, 2.73);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Bright spiral galixy.', 13000, false, 23.16);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Hat like appearance.', 13200, false, 29.35);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Fith brightest galaxy.', 12000, false, 13.70);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth''s only natural satellite, controls tides', 4500, false, 0.00, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger Martian moon, may break up in future', 4500, false, 0.52, 3);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller Martian moon, likely captured asteroid', 4500, false, 0.52, 3);
INSERT INTO public.moon VALUES (4, 'Io', 'Most volcanically active body in Solar System', 4500, false, 4.20, 3);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon with subsurface ocean, potential life', 4500, true, 4.20, 3);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in Solar System, has magnetic field', 4500, NULL, 4.20, 3);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered, possible subsurface ocean', 4500, NULL, 4.20, 3);
INSERT INTO public.moon VALUES (8, 'Titan', 'Only moon with thick atmosphere, methane lakes', 4500, true, 8.52, 3);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Icy geysers, subsurface ocean with organics', 4500, true, 8.52, 3);
INSERT INTO public.moon VALUES (10, 'Mimas', '''Death Star'' moon with giant crater', 4500, false, 8.52, 3);
INSERT INTO public.moon VALUES (11, 'Titania', 'Largest Uranian moon, possible geological activity', 4500, NULL, 18.21, 3);
INSERT INTO public.moon VALUES (12, 'Oberon', 'Second largest Uranian moon, heavily cratered', 4500, false, 18.21, 3);
INSERT INTO public.moon VALUES (13, 'Triton', 'Captured Kuiper Belt object, active cryovolcanoes', 4500, false, 29.09, 3);
INSERT INTO public.moon VALUES (14, 'Proteus', 'Largest irregular moon, dark and cratered', 4500, false, 29.09, 3);
INSERT INTO public.moon VALUES (15, 'Charon', 'Forms binary system with Pluto, largest relative size', 4500, false, 39.48, 3);
INSERT INTO public.moon VALUES (16, 'Iapetus', 'Two-toned moon with equatorial ridge', 4500, false, 8.52, 3);
INSERT INTO public.moon VALUES (17, 'Miranda', 'Geologically diverse with giant canyons', 4500, false, 18.21, 3);
INSERT INTO public.moon VALUES (18, 'Hyperion', 'Sponge-like appearance, chaotic rotation', 4500, false, 8.52, 3);
INSERT INTO public.moon VALUES (19, 'Rhea', 'Second largest Saturn moon, may have rings', 4500, false, 8.52, 3);
INSERT INTO public.moon VALUES (20, 'Nereid', 'Most eccentric orbit, likely captured object', 4500, false, 29.09, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Extreme temperatures.', 4500, false, 0.61, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Sulfur sky/atmosphere.', 4500, false, 0.28, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Water and earth world.', 4500, true, 0.00, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Planet of iron.', 4500, false, 0.52, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Very big.', 4500, false, 4.20, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Probably has a hexagram because old school cgi was low poly.', 4500, false, 8.52, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Pretty white.', 4500, false, 18.21, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Land of dreams.', 4500, false, 29.09, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 'Closest exoplanet in habitable zone.', 4850, NULL, 4.24, 1);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1e', 'Potentially habitable rocky exoplanet.', 7600, NULL, 40.66, 1);
INSERT INTO public.planet VALUES (11, 'Kepler-452b', 'Earth''s cousin around Sun-like star.', 6000, NULL, 1402.00, 1);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 'First transiting exoplanet.', 4000, false, 159.00, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (2, 'Sirius', 'Brightest star in Earth night sky', 250, false, 8.60, 2);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red supergiant in Orion.', 8, false, 548.00, 2);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 'Red dwarf.', 4850, true, 4.24, 2);
INSERT INTO public.star VALUES (5, 'Vega', 'Star with debris disk.', 455, false, 25.04, 2);
INSERT INTO public.star VALUES (6, 'Polaris', 'Triple star system.', 70, false, 433.00, 2);
INSERT INTO public.star VALUES (1, 'Sun', 'Center of our solar system', 4600, true, 0.00, 2);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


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
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key1 UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_description_key UNIQUE (description);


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
-- Name: moon moon_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_description_key UNIQUE (description);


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
-- Name: planet planet_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_description_key UNIQUE (description);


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
-- Name: star star_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_description_key UNIQUE (description);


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


