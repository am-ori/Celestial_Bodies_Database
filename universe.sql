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
-- Name: dwarf_planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.dwarf_planet (
    dwarf_planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    discovery_year integer NOT NULL,
    has_moons boolean NOT NULL,
    description text
);


ALTER TABLE public.dwarf_planet OWNER TO freecodecamp;

--
-- Name: dwarf_planet_dwarf_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.dwarf_planet_dwarf_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dwarf_planet_dwarf_planet_id_seq OWNER TO freecodecamp;

--
-- Name: dwarf_planet_dwarf_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.dwarf_planet_dwarf_planet_id_seq OWNED BY public.dwarf_planet.dwarf_planet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_type character varying(30) NOT NULL,
    distance_from_earth_mly numeric(8,3),
    diameter_light_years integer,
    is_spiral boolean NOT NULL,
    is_in_local_group boolean NOT NULL,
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
    planet_id integer NOT NULL,
    diameter_km integer NOT NULL,
    discovery_year integer,
    is_largest_moon_of_planet boolean NOT NULL,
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
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(30) NOT NULL,
    orbital_period_days numeric(10,2),
    has_rings boolean NOT NULL,
    has_known_life boolean NOT NULL,
    description text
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
    galaxy_id integer NOT NULL,
    spectral_type character varying(10) NOT NULL,
    distance_from_earth_ly numeric(10,5),
    temperature_k integer,
    is_visible_to_naked_eye boolean NOT NULL,
    has_confirmed_planets boolean NOT NULL,
    description text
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
-- Name: dwarf_planet dwarf_planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dwarf_planet ALTER COLUMN dwarf_planet_id SET DEFAULT nextval('public.dwarf_planet_dwarf_planet_id_seq'::regclass);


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
-- Data for Name: dwarf_planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.dwarf_planet VALUES (1, 'Ceres', 1, 1801, false, 'The largest object in the asteroid belt');
INSERT INTO public.dwarf_planet VALUES (2, 'Pluto', 1, 1930, true, 'The best-known dwarf planet, in the Kuiper belt');
INSERT INTO public.dwarf_planet VALUES (3, 'Haumea', 1, 2004, true, 'An egg-shaped dwarf planet that spins very fast');
INSERT INTO public.dwarf_planet VALUES (4, 'Makemake', 1, 2005, true, 'A dwarf planet in the Kuiper belt');
INSERT INTO public.dwarf_planet VALUES (5, 'Eris', 1, 2005, true, 'The most massive known dwarf planet');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred spiral', 0.000, 100000, true, true, 'The galaxy that contains our Solar System');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2.500, 220000, true, true, 'The nearest large galaxy to the Milky Way');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 2.700, 60000, true, true, 'The third largest galaxy in the Local Group');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'Irregular', 0.160, 14000, false, true, 'A satellite galaxy of the Milky Way');
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 'Irregular', 0.200, 7000, false, true, 'A dwarf satellite galaxy of the Milky Way');
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Spiral', 23.000, 76000, true, false, 'A spiral galaxy interacting with a smaller companion galaxy');
INSERT INTO public.galaxy VALUES (7, 'Sombrero', 'Spiral', 29.000, 50000, true, false, 'A galaxy with a bright core and a prominent dust lane');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3475, NULL, true, 'Earth''s only natural satellite');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22, 1877, true, 'The larger and closer of the two moons of Mars');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12, 1877, false, 'The smaller and more distant moon of Mars');
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, 1610, false, 'The most volcanically active body in the Solar System');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3122, 1610, false, 'An icy moon thought to hide a subsurface ocean');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268, 1610, true, 'The largest moon in the Solar System');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4821, 1610, false, 'A heavily cratered moon of Jupiter');
INSERT INTO public.moon VALUES (8, 'Titan', 6, 5150, 1655, true, 'The only moon with a thick atmosphere');
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 504, 1789, false, 'An icy moon that sprays water vapor into space');
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 396, 1789, false, 'A small moon with one very large crater');
INSERT INTO public.moon VALUES (11, 'Rhea', 6, 1527, 1672, false, 'The second largest moon of Saturn');
INSERT INTO public.moon VALUES (12, 'Iapetus', 6, 1469, 1671, false, 'A moon with one dark side and one bright side');
INSERT INTO public.moon VALUES (13, 'Dione', 6, 1123, 1684, false, 'An icy moon of Saturn');
INSERT INTO public.moon VALUES (14, 'Tethys', 6, 1062, 1684, false, 'An icy moon of Saturn made mostly of water ice');
INSERT INTO public.moon VALUES (15, 'Titania', 7, 1578, 1787, true, 'The largest moon of Uranus');
INSERT INTO public.moon VALUES (16, 'Oberon', 7, 1523, 1787, false, 'The second largest moon of Uranus');
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 1169, 1851, false, 'A dark, heavily cratered moon of Uranus');
INSERT INTO public.moon VALUES (18, 'Ariel', 7, 1158, 1851, false, 'A bright moon of Uranus with many canyons');
INSERT INTO public.moon VALUES (19, 'Miranda', 7, 472, 1948, false, 'A small moon of Uranus with a varied landscape');
INSERT INTO public.moon VALUES (20, 'Triton', 8, 2707, 1846, true, 'The largest moon of Neptune, which orbits backwards');
INSERT INTO public.moon VALUES (21, 'Proteus', 8, 420, 1989, false, 'The second largest moon of Neptune');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 87.97, false, false, 'The smallest planet and the closest to the Sun');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 224.70, false, false, 'The hottest planet, with a thick carbon dioxide atmosphere');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 365.26, false, true, 'The only planet known to have life');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 686.98, false, false, 'The red planet');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas giant', 4332.59, true, false, 'The largest planet in the Solar System');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas giant', 10759.22, true, false, 'Famous for its large and bright ring system');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant', 30688.50, true, false, 'An ice giant that rotates on its side');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice giant', 60182.00, true, false, 'The farthest known planet from the Sun');
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Terrestrial', 11.19, false, false, 'A planet in the habitable zone of Proxima Centauri');
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1b', 9, 'Terrestrial', 1.51, false, false, 'The innermost known planet of TRAPPIST-1');
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1c', 9, 'Terrestrial', 2.42, false, false, 'The second planet of TRAPPIST-1');
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1d', 9, 'Terrestrial', 4.05, false, false, 'The third planet of TRAPPIST-1');
INSERT INTO public.planet VALUES (13, 'TRAPPIST-1e', 9, 'Terrestrial', 6.10, false, false, 'A rocky planet in the habitable zone of TRAPPIST-1');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 0.00002, 5772, true, true, 'The star at the center of our Solar System');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5Ve', 4.24000, 3042, false, true, 'The closest known star to the Sun');
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 1, 'G2V', 4.37000, 5790, true, false, 'A Sun-like star in the closest star system to the Sun');
INSERT INTO public.star VALUES (4, 'Sirius', 1, 'A1V', 8.60000, 9940, true, false, 'The brightest star in the night sky');
INSERT INTO public.star VALUES (5, 'Vega', 1, 'A0V', 25.00000, 9602, true, false, 'The brightest star in the constellation Lyra');
INSERT INTO public.star VALUES (6, 'Betelgeuse', 1, 'M1-2Ia', 550.00000, 3600, true, false, 'A red supergiant in the constellation Orion');
INSERT INTO public.star VALUES (7, 'Rigel', 1, 'B8Ia', 860.00000, 12100, true, false, 'A blue supergiant in the constellation Orion');
INSERT INTO public.star VALUES (8, 'Polaris', 1, 'F7Ib', 433.00000, 6015, true, false, 'The North Star, which sits almost above Earth''s north pole');
INSERT INTO public.star VALUES (9, 'TRAPPIST-1', 1, 'M8V', 40.70000, 2566, false, true, 'A small red dwarf with seven known Earth-sized planets');


--
-- Name: dwarf_planet_dwarf_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.dwarf_planet_dwarf_planet_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 9, true);


--
-- Name: dwarf_planet dwarf_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dwarf_planet
    ADD CONSTRAINT dwarf_planet_name_key UNIQUE (name);


--
-- Name: dwarf_planet dwarf_planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dwarf_planet
    ADD CONSTRAINT dwarf_planet_pkey PRIMARY KEY (dwarf_planet_id);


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
-- Name: dwarf_planet dwarf_planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dwarf_planet
    ADD CONSTRAINT dwarf_planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

