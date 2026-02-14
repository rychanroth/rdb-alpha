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
-- Name: flower; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.flower (
    flower_id integer NOT NULL,
    name character varying(100) NOT NULL,
    flower_description text
);


ALTER TABLE public.flower OWNER TO freecodecamp;

--
-- Name: flowers_flower_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.flowers_flower_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.flowers_flower_id_seq OWNER TO freecodecamp;

--
-- Name: flowers_flower_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.flowers_flower_id_seq OWNED BY public.flower.flower_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_masculine_metrix integer,
    galaxy_feminine_metrix integer,
    galaxy_mass numeric(10,5),
    is_active boolean,
    galaxy_description text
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
    name character varying(100) NOT NULL,
    moon_masculine_metrix integer,
    moon_feminine_metrix integer,
    moon_mass numeric(10,5),
    is_active boolean,
    planet_id integer,
    moon_description text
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
    name character varying(100) NOT NULL,
    planet_masculine_metrix integer,
    planet_feminine_metrix integer,
    planet_mass numeric(10,5),
    is_active boolean,
    star_id integer,
    planet_description text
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
    name character varying(100) NOT NULL,
    star_masculine_metrix integer,
    star_feminine_metrix integer,
    star_mass numeric(10,5),
    is_active boolean,
    galaxy_id integer,
    star_description text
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
-- Name: flower flower_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.flower ALTER COLUMN flower_id SET DEFAULT nextval('public.flowers_flower_id_seq'::regclass);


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
-- Data for Name: flower; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.flower VALUES (1, 'Rose', 'The classic symbol of love and beauty');
INSERT INTO public.flower VALUES (2, 'Tulip', 'A brightly colored spring-blooming perennial');
INSERT INTO public.flower VALUES (3, 'Sunflower', 'Known for following the sun across the sky');
INSERT INTO public.flower VALUES (4, 'Lily', 'Large, prominent flowers often used in ceremonies');
INSERT INTO public.flower VALUES (5, 'Daisy', 'Simple yet elegant with white petals and yellow centers');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 12, 16, 20.00000, true, 'Our home galaxy');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 12, 12, 1.70000, true, 'Large Sprial Galaxy');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 21, 11, 0.80000, true, 'Unusually bright nucleus');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 11, 21, 1.60000, false, 'Interacting Grand-Design Spiral Galaxy');
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 22, 11, 0.40000, true, 'Dark Band Absorbing Dust');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 21, 21, 0.50000, true, 'Third-Largest Member');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 50, 50, 0.07346, true, 3, 'Earths only natural satellite');
INSERT INTO public.moon VALUES (2, 'Phobos', 60, 40, 0.00001, true, 4, 'Larger inner moon of Mars');
INSERT INTO public.moon VALUES (3, 'Deimos', 40, 60, 0.00000, true, 4, 'Smaller outer moon of Mars');
INSERT INTO public.moon VALUES (4, 'Io', 55, 45, 0.08931, true, 5, 'Most geologically active body in solar system');
INSERT INTO public.moon VALUES (5, 'Europa', 30, 70, 0.04800, true, 5, 'Has a subsurface ocean of liquid water');
INSERT INTO public.moon VALUES (6, 'Ganymede', 90, 10, 0.14819, true, 5, 'Largest moon in the solar system');
INSERT INTO public.moon VALUES (7, 'Callisto', 20, 80, 0.10759, true, 5, 'Most heavily cratered object in solar system');
INSERT INTO public.moon VALUES (8, 'Titan', 85, 15, 0.13452, true, 6, 'Has a dense atmosphere and liquid lakes');
INSERT INTO public.moon VALUES (9, 'Enceladus', 25, 75, 0.00011, true, 6, 'Shoots plumes of water ice into space');
INSERT INTO public.moon VALUES (10, 'Mimas', 10, 90, 0.00004, true, 6, 'Looks remarkably like the Death Star');
INSERT INTO public.moon VALUES (11, 'Triton', 50, 50, 0.02140, true, 7, 'Orbits its planet in the opposite direction');
INSERT INTO public.moon VALUES (12, 'Charon', 45, 55, 0.00159, true, 12, 'Half the size of its parent dwarf planet');
INSERT INTO public.moon VALUES (13, 'Titania', 35, 65, 0.00350, true, 11, 'Largest moon of Uranus');
INSERT INTO public.moon VALUES (14, 'Oberon', 65, 35, 0.00300, true, 11, 'Second largest moon of Uranus');
INSERT INTO public.moon VALUES (15, 'Rhea', 44, 56, 0.00230, true, 6, 'Second largest moon of Saturn');
INSERT INTO public.moon VALUES (16, 'Iapetus', 77, 23, 0.00180, true, 6, 'Has a distinct two-toned coloration');
INSERT INTO public.moon VALUES (17, 'Dione', 33, 67, 0.00110, true, 6, 'Orbits within Saturns E-ring');
INSERT INTO public.moon VALUES (18, 'Tethys', 22, 78, 0.00060, true, 6, 'Composed almost entirely of water ice');
INSERT INTO public.moon VALUES (19, 'Umbriel', 11, 89, 0.00120, true, 11, 'Darkest of the large Uranian moons');
INSERT INTO public.moon VALUES (20, 'Ariel', 55, 45, 0.00130, true, 11, 'Brightest moon of Uranus');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 10, 90, 0.33000, true, 1, 'Smallest planet in the Solar System');
INSERT INTO public.planet VALUES (2, 'Venus', 40, 60, 4.87000, true, 1, 'Hottest planet with thick atmosphere');
INSERT INTO public.planet VALUES (3, 'Earth', 50, 50, 5.97000, true, 1, 'Our home and only known life-bearer');
INSERT INTO public.planet VALUES (4, 'Mars', 70, 30, 0.64200, true, 1, 'The red planet with vast deserts');
INSERT INTO public.planet VALUES (5, 'Jupiter', 90, 10, 1898.00000, true, 1, 'Largest gas giant in our system');
INSERT INTO public.planet VALUES (6, 'Saturn', 80, 20, 568.00000, true, 1, 'Famous for its spectacular ring system');
INSERT INTO public.planet VALUES (7, 'Proxima b', 55, 45, 1.27000, true, 4, 'Potentially habitable exoplanet');
INSERT INTO public.planet VALUES (8, 'Sirius b Planet', 30, 70, 2.50000, false, 2, 'Hypothetical planet orbiting Sirius');
INSERT INTO public.planet VALUES (9, 'Betelgeuse Prime', 15, 85, 12.00000, true, 3, 'Massive world near a dying star');
INSERT INTO public.planet VALUES (10, 'Rigel VII', 85, 15, 8.40000, true, 5, 'Class M planet from star trek lore');
INSERT INTO public.planet VALUES (11, 'Vega Minor', 45, 55, 3.20000, false, 6, 'Dusty rocky world orbiting Vega');
INSERT INTO public.planet VALUES (12, 'Kepler-186f', 50, 50, 1.10000, true, 4, 'First Earth-size planet in habitable zone');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 50, 50, 1.00000, true, 1, 'The center of our solar system');
INSERT INTO public.star VALUES (2, 'Sirius', 80, 20, 2.02000, true, 1, 'The brightest star in the night sky');
INSERT INTO public.star VALUES (3, 'Betelgeuse', 10, 90, 11.60000, true, 2, 'A massive red supergiant in Orion');
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 35, 65, 0.12210, true, 1, 'The closest known star to the Sun');
INSERT INTO public.star VALUES (5, 'Rigel', 75, 25, 21.00000, true, 2, 'A blue supergiant star in the constellation Orion');
INSERT INTO public.star VALUES (6, 'Vega', 45, 55, 2.13500, false, 3, 'A bright star in the constellation of Lyra');


--
-- Name: flowers_flower_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.flowers_flower_id_seq', 5, true);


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
-- Name: flower flower_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.flower
    ADD CONSTRAINT flower_name_key UNIQUE (name);


--
-- Name: flower flower_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.flower
    ADD CONSTRAINT flower_pkey PRIMARY KEY (flower_id);


--
-- Name: galaxy galaxy_galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_name_key UNIQUE (name);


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

