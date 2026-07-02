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
    name character varying(50) NOT NULL,
    description text,
    distance_from_earth bigint,
    age_in_millions_of_years numeric(3,1),
    galaxy_type_id integer NOT NULL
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
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_types_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_types_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_types_galaxy_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    has_life boolean,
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
    description text,
    age_in_millions_of_years integer,
    has_life boolean,
    is_spherical boolean,
    planet_type_id integer NOT NULL,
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
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_types_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_types_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_types_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    distance_from_earth integer,
    age_in_millions_of_years numeric(3,1),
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_type galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type ALTER COLUMN galaxy_type_id SET DEFAULT nextval('public.galaxy_types_galaxy_type_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_types_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy, containing the Solar System', 0, 0.1, 2);
INSERT INTO public.galaxy VALUES (2, 'Andromeda (M31)', 'The nearest major galaxy, set to collide with ours in 4 billion years.', 2537000, 0.1, 1);
INSERT INTO public.galaxy VALUES (3, 'Triangulum (M33)', 'The third-largest member of our Local Group of galaxies.', 2730000, 0.1, 1);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'A chaotic, gas-rich satellite dwarf galaxy orbiting the Milky Way.', 163000, 0.1, 4);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 'A smaller companion dwarf galaxy heavily disrupted by the Milky Way.', 200000, 0.6, 4);
INSERT INTO public.galaxy VALUES (6, 'Sombrero Galaxy', 'Famous for its exceptionally bright nucleus and large central bulge.', 31100000, 0.1, 5);
INSERT INTO public.galaxy VALUES (7, 'Whirlpool Galaxy', 'A stunning ""grand-design"" spiral actively interacting with a smaller companion.', 23000000, 40.0, 1);
INSERT INTO public.galaxy VALUES (8, 'Messier 87 (M87)', 'A supergiant elliptical containing the first black hole ever photographed.', 53500000, 0.1, 3);
INSERT INTO public.galaxy VALUES (9, 'Centaurus A', 'The closest active radio galaxy to Earth, likely born from a massive collision.', 13700000, 0.1, 3);
INSERT INTO public.galaxy VALUES (10, 'Pinwheel Galaxy', 'A massive, face-on spiral galaxy roughly twice the size of the Milky Way.', 21000000, 0.1, 1);
INSERT INTO public.galaxy VALUES (11, 'Cigar Galaxy (M82)', 'A starburst galaxy generating stars 10 times faster than the Milky Way.', 12000000, 60.0, 6);
INSERT INTO public.galaxy VALUES (12, 'Sculptor Galaxy', 'A dusty barred spiral undergoing a period of intense star formation.', 11400000, 0.8, 2);


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type VALUES (1, 'Spiral', 'A flattened, rotating disk with distinct pinwheel-like arms of young stars and dust.');
INSERT INTO public.galaxy_type VALUES (2, 'Barred Spiral', 'A spiral galaxy featuring a central, bar-shaped structure of stars spanning across its middle.');
INSERT INTO public.galaxy_type VALUES (3, 'Elliptical', 'Spherical or egg-shaped galaxies made mostly of older stars, with almost no dust or gas.');
INSERT INTO public.galaxy_type VALUES (4, 'Irregular', 'Galaxies lacking a distinct, regular shape, often due to gravitational interactions with others.');
INSERT INTO public.galaxy_type VALUES (5, 'Lenticular', 'An intermediate type with a central bulge and disk, but no spiral arms (looks like a lens).');
INSERT INTO public.galaxy_type VALUES (6, 'Starburst', 'A galaxy undergoing an exceptionally high, violent rate of star formation.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'The only natural satellite of Earth, responsible for our tides.', 4510, false, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'A small, lumpy moon of Mars, likely a captured asteroid.', 4500, false, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'The smaller, outer moon of Mars; also likely captured.', 4500, false, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'The most volcanically active body in the Solar System.', 4500, false, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Features a subsurface ocean beneath a thick icy crust.', 4500, false, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'The largest moon in the Solar System.', 4500, false, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered surface; the oldest-looking landscape in the system.', 4500, false, true, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'The only moon with a dense atmosphere and liquid methane lakes.', 4500, false, true, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Famous for icy geysers erupting from its south pole.', 4500, false, true, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Famous for its giant Herschel crater.', 4500, false, true, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 'A small, icy, airless body orbiting Saturn.', 4500, false, true, 6);
INSERT INTO public.moon VALUES (12, 'Iapetus', 'Known for its distinctive two-tone coloration.', 4500, false, true, 6);
INSERT INTO public.moon VALUES (13, 'Titania', 'The largest of the moons of Uranus.', 4500, false, true, 7);
INSERT INTO public.moon VALUES (14, 'Oberon', 'An old, heavily cratered, and icy moon of Uranus.', 4500, false, true, 7);
INSERT INTO public.moon VALUES (15, 'Umbriel', 'The darkest of the major moons of Uranus.', 4500, false, true, 7);
INSERT INTO public.moon VALUES (16, 'Ariel', 'Features some of the youngest and brightest surfaces on Uranus.', 4500, false, true, 7);
INSERT INTO public.moon VALUES (17, 'Triton', 'The largest moon of Neptune, which orbits in a retrograde direction.', 4500, false, true, 8);
INSERT INTO public.moon VALUES (18, 'Nereid', 'Has one of the most eccentric orbits in the system.', 4500, false, false, 8);
INSERT INTO public.moon VALUES (19, 'Charon', 'The largest moon of Pluto; orbits a common center of gravity.', 4500, false, true, 9);
INSERT INTO public.moon VALUES (20, 'Nix', 'A small, irregularly shaped moon of the Pluto-Charon system.', 4500, false, false, 9);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest planet, closest to the Sun; extreme temperature shifts.', 4500, false, true, 1, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Similar in size to Earth but with a runaway greenhouse effect.', 4500, false, true, 1, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'The only known planet to support liquid water and life.', 4540, true, true, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'The "Red Planet," home to the tallest volcano in the system.', 4600, false, true, 1, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'The largest planet; a gas giant with a Great Red Spot storm.', 4600, false, true, 3, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Known for its extensive and complex ring system.', 4500, false, true, 3, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'An ice giant that rotates on its side.', 4500, false, true, 4, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Known for its deep blue color and supersonic winds.', 4500, false, true, 4, 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 'A dwarf planet in the Kuiper Belt with a complex surface.', 4500, false, true, 5, 1);
INSERT INTO public.planet VALUES (10, 'Proxima b', 'A potential Earth-sized planet orbiting the closest star to us.', 4850, false, true, 5, 6);
INSERT INTO public.planet VALUES (11, 'Sirius', 'A theorized mini-neptune candidate in the Sirius system.', 240, false, true, 6, 3);
INSERT INTO public.planet VALUES (12, 'R136a1-b', 'A massive planet candidate orbiting the most massive star known.', 1, false, true, 5, 7);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'Terrestrial', 'Rocky, Earth-like planets with solid surfaces and thin or no atmospheres.');
INSERT INTO public.planet_type VALUES (2, 'Gas Giant', 'Massive planets composed primarily of hydrogen and helium, like Jupiter and Saturn.');
INSERT INTO public.planet_type VALUES (3, 'Ice Giant', 'Planets composed mostly of elements heavier than hydrogen and helium, such as oxygen, carbon, nitrogen, and sulfur (e.g., Uranus, Neptune).');
INSERT INTO public.planet_type VALUES (4, 'Dwarf Planet', 'A celestial body that orbits the sun but has not "cleared the neighborhood" around its orbit.');
INSERT INTO public.planet_type VALUES (5, 'Super-Earth', 'Planets with a greater mass than the Earth but significantly below those of our ice giants.');
INSERT INTO public.planet_type VALUES (6, 'Mini-Neptune', 'Planets smaller than Neptune but with thick, hydrogen-rich atmospheres.');
INSERT INTO public.planet_type VALUES (7, 'Rogue Planet', 'A planetary-mass object that does not orbit a star and drifts through interstellar space.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'A yellow dwarf and the gravitational center of our Solar System.', 4600, 0.0, 1);
INSERT INTO public.star VALUES (3, 'Sirius A', 'The brightest star in the night sky of Earth.', 240, 8.6, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'A massive red supergiant nearing a supernova event.', 8, 54.8, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 'A brilliant blue supergiant in the Orion constellation.', 8, 86.0, 1);
INSERT INTO public.star VALUES (6, 'Proxima Centauri', 'A red dwarf that is the closest known star to the Sun.', 4850, 4.2, 1);
INSERT INTO public.star VALUES (7, 'Vega', 'A rapidly rotating, slightly flattened star; a former North Star.', 455, 25.0, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 12, true);


--
-- Name: galaxy_types_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_types_galaxy_type_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_types_planet_type_id_seq', 7, true);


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
-- Name: galaxy_type galaxy_types_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_types_name_key UNIQUE (name);


--
-- Name: galaxy_type galaxy_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_types_pkey PRIMARY KEY (galaxy_type_id);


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
-- Name: planet_type planet_types_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_types_name_key UNIQUE (name);


--
-- Name: planet_type planet_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_type_id);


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
-- Name: galaxy galaxy_galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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

