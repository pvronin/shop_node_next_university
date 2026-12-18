--
-- PostgreSQL database dump
--

\restrict MSVpSexFiYV0g1FfL6mM2FkXQBYMspTsvhyGWfA39hNrkZrqTE6Nzocwnt1w4h9

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2026-12-19 02:24:39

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

--
-- TOC entry 5 (class 2615 OID 18484)
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

--
-- TOC entry 4992 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA public IS '';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 18485)
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 18580)
-- Name: addresses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.addresses (
    id integer NOT NULL,
    user_id integer NOT NULL,
    label character varying(100),
    province character varying(100) NOT NULL,
    city character varying(100) NOT NULL,
    postal_code character varying(20) NOT NULL,
    address_line text NOT NULL,
    is_default boolean DEFAULT false NOT NULL,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL
);


ALTER TABLE public.addresses OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 18579)
-- Name: addresses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.addresses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.addresses_id_seq OWNER TO postgres;

--
-- TOC entry 4994 (class 0 OID 0)
-- Dependencies: 230
-- Name: addresses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.addresses_id_seq OWNED BY public.addresses.id;


--
-- TOC entry 221 (class 1259 OID 18502)
-- Name: discounts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.discounts (
    id integer NOT NULL,
    title character varying(100) NOT NULL,
    percent integer NOT NULL,
    start_date timestamp(6) with time zone NOT NULL,
    end_date timestamp(6) with time zone NOT NULL,
    is_active boolean NOT NULL,
    product_id integer NOT NULL
);


ALTER TABLE public.discounts OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 18501)
-- Name: discounts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.discounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.discounts_id_seq OWNER TO postgres;

--
-- TOC entry 4995 (class 0 OID 0)
-- Dependencies: 220
-- Name: discounts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.discounts_id_seq OWNED BY public.discounts.id;


--
-- TOC entry 223 (class 1259 OID 18516)
-- Name: productcategories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.productcategories (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    slug character varying(120) NOT NULL
);


ALTER TABLE public.productcategories OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 18515)
-- Name: productcategories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.productcategories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.productcategories_id_seq OWNER TO postgres;

--
-- TOC entry 4996 (class 0 OID 0)
-- Dependencies: 222
-- Name: productcategories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.productcategories_id_seq OWNED BY public.productcategories.id;


--
-- TOC entry 225 (class 1259 OID 18526)
-- Name: productcomments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.productcomments (
    id integer NOT NULL,
    reviewer_name character varying(255) NOT NULL,
    reviewer_email character varying(254) NOT NULL,
    rating integer NOT NULL,
    comment text NOT NULL,
    date timestamp(6) with time zone NOT NULL,
    product_id integer NOT NULL
);


ALTER TABLE public.productcomments OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 18525)
-- Name: productcomments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.productcomments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.productcomments_id_seq OWNER TO postgres;

--
-- TOC entry 4997 (class 0 OID 0)
-- Dependencies: 224
-- Name: productcomments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.productcomments_id_seq OWNED BY public.productcomments.id;


--
-- TOC entry 227 (class 1259 OID 18542)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    description text NOT NULL,
    price numeric(10,2) NOT NULL,
    thumbnail character varying(500) NOT NULL,
    stock integer NOT NULL,
    dimensions jsonb NOT NULL,
    meta jsonb NOT NULL,
    rating double precision NOT NULL,
    category_relation_id integer
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 18541)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- TOC entry 4998 (class 0 OID 0)
-- Dependencies: 226
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 229 (class 1259 OID 18560)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(50),
    email character varying(255) NOT NULL,
    password_hash character varying(255) NOT NULL,
    first_name character varying(100),
    last_name character varying(100),
    phone character varying(20),
    is_verified boolean DEFAULT false NOT NULL,
    role character varying(30) DEFAULT 'user'::character varying NOT NULL,
    last_login_at timestamp(6) with time zone,
    created_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(6) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 18559)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 4999 (class 0 OID 0)
-- Dependencies: 228
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4795 (class 2604 OID 18583)
-- Name: addresses id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.addresses ALTER COLUMN id SET DEFAULT nextval('public.addresses_id_seq'::regclass);


--
-- TOC entry 4786 (class 2604 OID 18505)
-- Name: discounts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discounts ALTER COLUMN id SET DEFAULT nextval('public.discounts_id_seq'::regclass);


--
-- TOC entry 4787 (class 2604 OID 18519)
-- Name: productcategories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productcategories ALTER COLUMN id SET DEFAULT nextval('public.productcategories_id_seq'::regclass);


--
-- TOC entry 4788 (class 2604 OID 18529)
-- Name: productcomments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productcomments ALTER COLUMN id SET DEFAULT nextval('public.productcomments_id_seq'::regclass);


--
-- TOC entry 4789 (class 2604 OID 18545)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 4790 (class 2604 OID 18563)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4974 (class 0 OID 18485)
-- Dependencies: 219
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
cf5f782f-f25d-47ce-a196-df69feea8b48	47193c84d99657039979d4c70e9870860dd3e5ee8ba3cac0b4cfd1ca09dae73f	2026-02-25 16:28:00.925959+03:30	20260225125800_init	\N	\N	2026-02-25 16:28:00.81557+03:30	1
775dd750-07a9-405e-a658-f7cc96b55201	95f5b8f0fe98900d314dd681c9c35def034e6affbde077dee6dcd8de4fa2babb	2026-02-25 19:16:52.352897+03:30	20260225154652_remove_fullname_phone_from_addresses	\N	\N	2026-02-25 19:16:52.350004+03:30	1
42775602-749f-480c-81cf-23fd1fe8e26f	5c9ff43db1432e5b147496a4ebf571fea205353115726f3fe3e66832679309ca	2026-02-25 19:18:27.846551+03:30	20260225154720_add_partial_unique_default_address	\N	\N	2026-02-25 19:18:27.806927+03:30	1
\.


--
-- TOC entry 4986 (class 0 OID 18580)
-- Dependencies: 231
-- Data for Name: addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.addresses (id, user_id, label, province, city, postal_code, address_line, is_default, created_at, updated_at) FROM stdin;
2	1	خوابگاه	گلستان	گرگان	5621889223	شهرک جامی , خیرین مدرسه ساز 14 , خوابگاه	f	2026-02-25 20:15:08.313132+03:30	2026-11-15 11:07:32.733+03:30
9	1	سر کار	خراسان رضوی	مشهد	9163614638	مشهد . سیدی . خیابان قائم . قائم 35 . پلاک 9 . واحد 2	t	2026-11-15 11:07:29.161+03:30	2026-11-15 11:07:32.734+03:30
\.


--
-- TOC entry 4976 (class 0 OID 18502)
-- Dependencies: 221
-- Data for Name: discounts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.discounts (id, title, percent, start_date, end_date, is_active, product_id) FROM stdin;
4	یلدا	18	2026-01-04 21:28:44+03:30	2026-12-29 21:29:12+03:30	t	148
2	یلدا	15	2026-01-04 21:26:56+03:30	2026-12-10 21:27:03+03:30	t	126
3	یلدا	11	2026-01-04 21:27:29+03:30	2026-12-10 21:27:34+03:30	t	38
5	بلک فرایدی	25	2026-01-01 03:30:00+03:30	2026-12-31 03:30:00+03:30	t	6
1	یلدا	50	2026-01-03 03:30:00+03:30	2026-12-09 20:39:52+03:30	t	156
6	بلک فرایدی	40	2025-01-01 03:30:00+03:30	2027-01-01 03:30:00+03:30	t	15
7	بلک فرایدی	9	2025-01-02 00:00:00+03:30	2030-01-01 03:30:00+03:30	t	45
8	بلک فرایدی	39	2025-01-03 03:30:00+03:30	2031-01-02 00:00:00+03:30	t	88
9	نوروز	5	2025-01-02 00:00:00+03:30	2035-01-01 03:30:00+03:30	t	119
10	نوروز	14	2025-01-03 03:30:00+03:30	2035-01-03 03:30:00+03:30	t	99
11	نوروز	23	2025-01-03 03:30:00+03:30	2036-01-04 03:30:00+03:30	t	129
12	نوروز	13	2025-01-03 03:30:00+03:30	2036-01-04 03:30:00+03:30	t	188
13	نوروز	49	2025-01-03 03:30:00+03:30	2036-01-04 03:30:00+03:30	t	170
\.


--
-- TOC entry 4978 (class 0 OID 18516)
-- Dependencies: 223
-- Data for Name: productcategories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.productcategories (id, name, slug) FROM stdin;
1	mens-shoes	mens-shoes
2	groceries	groceries
3	motorcycle	motorcycle
4	home-decoration	home-decoration
5	womens-bags	womens-bags
6	sunglasses	sunglasses
7	beauty	beauty
8	furniture	furniture
9	mobile-accessories	mobile-accessories
10	laptops	laptops
11	womens-watches	womens-watches
12	tablets	tablets
13	womens-shoes	womens-shoes
14	sports-accessories	sports-accessories
15	smartphones	smartphones
16	womens-dresses	womens-dresses
17	mens-watches	mens-watches
18	mens-shirts	mens-shirts
19	vehicle	vehicle
20	fragrances	fragrances
21	womens-jewellery	womens-jewellery
22	skin-care	skin-care
23	kitchen-accessories	kitchen-accessories
24	tops	tops
\.


--
-- TOC entry 4980 (class 0 OID 18526)
-- Dependencies: 225
-- Data for Name: productcomments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.productcomments (id, reviewer_name, reviewer_email, rating, comment, date, product_id) FROM stdin;
2	Lucas Gordon	lucas.gordon@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	1
1	Eleanor Collins	eleanor.collins@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	1
3	Savannah Gomez	savannah.gomez@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.053+03:30	2
4	Christian Perez	christian.perez@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.053+03:30	2
5	Nicholas Bailey	nicholas.bailey@x.dummyjson.com	1	Poor quality!	2025-04-30 13:11:02.053+03:30	2
6	Alexander Jones	alexander.jones@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	3
7	Elijah Cruz	elijah.cruz@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	3
8	Avery Perez	avery.perez@x.dummyjson.com	1	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	3
9	Liam Garcia	liam.garcia@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	4
10	Ruby Andrews	ruby.andrews@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.053+03:30	4
11	Clara Berry	clara.berry@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.053+03:30	4
12	Benjamin Wilson	benjamin.wilson@x.dummyjson.com	2	Poor quality!	2025-04-30 13:11:02.053+03:30	5
13	Liam Smith	liam.smith@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.053+03:30	5
14	Clara Berry	clara.berry@x.dummyjson.com	1	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	5
15	Layla Young	layla.young@x.dummyjson.com	2	Very disappointed!	2025-04-30 13:11:02.053+03:30	6
16	Daniel Cook	daniel.cook@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	6
17	Jacob Cooper	jacob.cooper@x.dummyjson.com	3	Not as described!	2025-04-30 13:11:02.053+03:30	6
18	Ruby Andrews	ruby.andrews@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	7
19	Leah Henderson	leah.henderson@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	7
20	Xavier Wright	xavier.wright@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	7
21	Nicholas Bailey	nicholas.bailey@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.053+03:30	8
22	Penelope Harper	penelope.harper@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.053+03:30	8
23	Emma Miller	emma.miller@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	8
24	Mateo Bennett	mateo.bennett@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	9
25	Nolan Gonzalez	nolan.gonzalez@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	9
26	Aurora Lawson	aurora.lawson@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	9
27	Cameron Perez	cameron.perez@x.dummyjson.com	1	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	10
28	Daniel Cook	daniel.cook@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	10
29	Addison Wright	addison.wright@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	10
30	Christopher West	christopher.west@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	11
31	Vivian Carter	vivian.carter@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	11
32	Mason Wright	mason.wright@x.dummyjson.com	1	Poor quality!	2025-04-30 13:11:02.053+03:30	11
33	Christian Perez	christian.perez@x.dummyjson.com	3	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	12
34	Lillian Bishop	lillian.bishop@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	12
35	Lillian Simmons	lillian.simmons@x.dummyjson.com	1	Poor quality!	2025-04-30 13:11:02.053+03:30	12
36	Aaliyah Hanson	aaliyah.hanson@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	13
37	Liam Smith	liam.smith@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	13
38	Avery Barnes	avery.barnes@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	13
39	Ella Cook	ella.cook@x.dummyjson.com	2	Waste of money!	2025-04-30 13:11:02.053+03:30	14
40	Clara Berry	clara.berry@x.dummyjson.com	2	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	14
41	Elena Long	elena.long@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.053+03:30	14
42	Logan Torres	logan.torres@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	15
43	Aria Parker	aria.parker@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	15
44	Dylan Wells	dylan.wells@x.dummyjson.com	3	Poor quality!	2025-04-30 13:11:02.053+03:30	15
45	Sophia Brown	sophia.brown@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	16
46	Scarlett Bowman	scarlett.bowman@x.dummyjson.com	1	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	16
47	William Gonzalez	william.gonzalez@x.dummyjson.com	3	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	16
48	Eleanor Tyler	eleanor.tyler@x.dummyjson.com	3	Would not recommend!	2025-04-30 13:11:02.053+03:30	17
49	Alexander Jones	alexander.jones@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	17
50	Natalie Harris	natalie.harris@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.053+03:30	17
51	Noah Lewis	noah.lewis@x.dummyjson.com	3	Would not recommend!	2025-04-30 13:11:02.053+03:30	18
52	Ruby Andrews	ruby.andrews@x.dummyjson.com	3	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	18
53	Ethan Thompson	ethan.thompson@x.dummyjson.com	2	Very disappointed!	2025-04-30 13:11:02.053+03:30	18
54	Mateo Bennett	mateo.bennett@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.053+03:30	19
55	Jackson Evans	jackson.evans@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	19
56	Sadie Morales	sadie.morales@x.dummyjson.com	3	Not worth the price!	2025-04-30 13:11:02.053+03:30	19
57	Victoria McDonald	victoria.mcdonald@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	20
58	Hazel Evans	hazel.evans@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	20
59	Zoe Bennett	zoe.bennett@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.053+03:30	20
60	Lincoln Kelly	lincoln.kelly@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	21
61	Savannah Gomez	savannah.gomez@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.053+03:30	21
62	James Davis	james.davis@x.dummyjson.com	2	Poor quality!	2025-04-30 13:11:02.053+03:30	21
63	Nicholas Edwards	nicholas.edwards@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.053+03:30	22
64	Zachary Lee	zachary.lee@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	22
65	Nova Cooper	nova.cooper@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	22
66	Penelope King	penelope.king@x.dummyjson.com	3	Disappointing product!	2025-04-30 13:11:02.053+03:30	23
67	Eleanor Tyler	eleanor.tyler@x.dummyjson.com	3	Poor quality!	2025-04-30 13:11:02.053+03:30	23
68	Benjamin Foster	benjamin.foster@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.053+03:30	23
69	Caleb Perkins	caleb.perkins@x.dummyjson.com	2	Would not buy again!	2025-04-30 13:11:02.053+03:30	24
70	Isabella Jackson	isabella.jackson@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.053+03:30	24
71	Nathan Dixon	nathan.dixon@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.053+03:30	24
72	Avery Carter	avery.carter@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	25
73	Henry Hill	henry.hill@x.dummyjson.com	3	Would not recommend!	2025-04-30 13:11:02.053+03:30	25
74	Addison Wright	addison.wright@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.053+03:30	25
75	Luna Russell	luna.russell@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	26
76	Noah Lewis	noah.lewis@x.dummyjson.com	1	Waste of money!	2025-04-30 13:11:02.053+03:30	26
77	Clara Berry	clara.berry@x.dummyjson.com	3	Very disappointed!	2025-04-30 13:11:02.053+03:30	26
78	Autumn Gomez	autumn.gomez@x.dummyjson.com	1	Very disappointed!	2025-04-30 13:11:02.053+03:30	27
79	Benjamin Wilson	benjamin.wilson@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	27
80	Nicholas Edwards	nicholas.edwards@x.dummyjson.com	2	Very disappointed!	2025-04-30 13:11:02.053+03:30	27
81	Elijah Cruz	elijah.cruz@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	28
82	Jace Smith	jace.smith@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	28
83	Sadie Morales	sadie.morales@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	28
84	Nolan Gonzalez	nolan.gonzalez@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.053+03:30	29
85	Bella Grant	bella.grant@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	29
86	Aria Flores	aria.flores@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	29
87	Emily Brown	emily.brown@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	30
88	Jackson Morales	jackson.morales@x.dummyjson.com	2	Would not buy again!	2025-04-30 13:11:02.053+03:30	30
89	Nora Russell	nora.russell@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	30
90	Logan Lawson	logan.lawson@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	31
91	Avery Perez	avery.perez@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	31
92	Benjamin Foster	benjamin.foster@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	31
93	Nicholas Bailey	nicholas.bailey@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	32
94	Harper Turner	harper.turner@x.dummyjson.com	3	Would not buy again!	2025-04-30 13:11:02.053+03:30	32
95	Autumn Gomez	autumn.gomez@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.053+03:30	32
96	Avery Barnes	avery.barnes@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	33
97	Sadie Morales	sadie.morales@x.dummyjson.com	2	Not worth the price!	2025-04-30 13:11:02.053+03:30	33
98	Oscar Powers	oscar.powers@x.dummyjson.com	1	Would not buy again!	2025-04-30 13:11:02.053+03:30	33
99	Gabriel Adams	gabriel.adams@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	34
100	Ella Cook	ella.cook@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	34
101	Logan Torres	logan.torres@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	34
102	Eleanor Collins	eleanor.collins@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	35
103	Lily Torres	lily.torres@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	35
104	Ariana Ross	ariana.ross@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	35
105	Aurora Rodriguez	aurora.rodriguez@x.dummyjson.com	3	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	36
106	Miles Stevenson	miles.stevenson@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	36
107	Clara Berry	clara.berry@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	36
108	Maya Reed	maya.reed@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	37
109	Evelyn Gonzalez	evelyn.gonzalez@x.dummyjson.com	3	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	37
110	Jackson Evans	jackson.evans@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	37
111	Sophia Brown	sophia.brown@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.053+03:30	38
112	Grace Perry	grace.perry@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	38
113	Cameron Burke	cameron.burke@x.dummyjson.com	1	Very disappointed!	2025-04-30 13:11:02.053+03:30	38
114	Zachary Lee	zachary.lee@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	39
115	Oscar Powers	oscar.powers@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	39
116	Hannah Robinson	hannah.robinson@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	39
117	Amelia Perez	amelia.perez@x.dummyjson.com	3	Would not buy again!	2025-04-30 13:11:02.053+03:30	40
118	Olivia Wilson	olivia.wilson@x.dummyjson.com	3	Would not buy again!	2025-04-30 13:11:02.053+03:30	40
119	Hunter Gordon	hunter.gordon@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	40
120	Ariana Ross	ariana.ross@x.dummyjson.com	1	Not as described!	2025-04-30 13:11:02.053+03:30	41
121	Carter Baker	carter.baker@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	41
122	Penelope Harper	penelope.harper@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.053+03:30	41
123	Jonathan Pierce	jonathan.pierce@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	42
124	Grayson Coleman	grayson.coleman@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	42
125	Ethan Fletcher	ethan.fletcher@x.dummyjson.com	3	Not as described!	2025-04-30 13:11:02.053+03:30	42
126	Daniel Cook	daniel.cook@x.dummyjson.com	1	Would not buy again!	2025-04-30 13:11:02.053+03:30	43
127	Hunter Gordon	hunter.gordon@x.dummyjson.com	2	Poor quality!	2025-04-30 13:11:02.053+03:30	43
128	Stella Morris	stella.morris@x.dummyjson.com	3	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	43
129	Oscar Powers	oscar.powers@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	44
130	Austin Hudson	austin.hudson@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.053+03:30	44
131	Luke Cooper	luke.cooper@x.dummyjson.com	2	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	44
132	Natalie Harris	natalie.harris@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	45
133	Max Russell	max.russell@x.dummyjson.com	1	Poor quality!	2025-04-30 13:11:02.053+03:30	45
134	Nolan Gonzalez	nolan.gonzalez@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	45
135	Vivian Carter	vivian.carter@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	46
136	Ella Adams	ella.adams@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	46
137	Liam Smith	liam.smith@x.dummyjson.com	3	Poor quality!	2025-04-30 13:11:02.053+03:30	46
138	Benjamin Foster	benjamin.foster@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.053+03:30	47
139	Sophia Jones	sophia.jones@x.dummyjson.com	3	Would not recommend!	2025-04-30 13:11:02.053+03:30	47
140	Natalie Harris	natalie.harris@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	47
141	Lucas Ramirez	lucas.ramirez@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	48
142	Caleb Perkins	caleb.perkins@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	48
143	Nolan Gonzalez	nolan.gonzalez@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	48
144	Alexander Hernandez	alexander.hernandez@x.dummyjson.com	3	Very disappointed!	2025-04-30 13:11:02.053+03:30	49
145	Aurora Rodriguez	aurora.rodriguez@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.053+03:30	49
146	Benjamin Foster	benjamin.foster@x.dummyjson.com	1	Not worth the price!	2025-04-30 13:11:02.053+03:30	49
147	Cameron Perez	cameron.perez@x.dummyjson.com	3	Not worth the price!	2025-04-30 13:11:02.053+03:30	50
148	Benjamin Foster	benjamin.foster@x.dummyjson.com	1	Waste of money!	2025-04-30 13:11:02.053+03:30	50
149	Paisley Bell	paisley.bell@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	50
150	Ella Adams	ella.adams@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	51
151	Ruby Andrews	ruby.andrews@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.053+03:30	51
152	Aurora Lawson	aurora.lawson@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	51
153	Nolan Bryant	nolan.bryant@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	52
154	Luna Perez	luna.perez@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	52
155	Noah Lewis	noah.lewis@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	52
156	Xavier Wright	xavier.wright@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.053+03:30	53
157	Henry Turner	henry.turner@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.053+03:30	53
158	Evelyn Walker	evelyn.walker@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	53
159	Lucas Ramirez	lucas.ramirez@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	54
160	Eleanor Collins	eleanor.collins@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	54
161	Mila Hernandez	mila.hernandez@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	54
162	Harper Garcia	harper.garcia@x.dummyjson.com	3	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	55
163	Lily Torres	lily.torres@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	55
164	Tyler Davis	tyler.davis@x.dummyjson.com	1	Not worth the price!	2025-04-30 13:11:02.053+03:30	55
165	Ava Harris	ava.harris@x.dummyjson.com	1	Would not recommend!	2025-04-30 13:11:02.053+03:30	56
166	Liam Smith	liam.smith@x.dummyjson.com	2	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	56
167	Christian Perez	christian.perez@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.053+03:30	56
168	Isabella Anderson	isabella.anderson@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	57
169	Aaliyah Hanson	aaliyah.hanson@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	57
170	Layla Sullivan	layla.sullivan@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	57
171	Elena Baker	elena.baker@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	58
172	Avery Scott	avery.scott@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	58
173	Mateo Perez	mateo.perez@x.dummyjson.com	2	Would not buy again!	2025-04-30 13:11:02.053+03:30	58
174	Jackson Evans	jackson.evans@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	59
175	Nicholas Bailey	nicholas.bailey@x.dummyjson.com	3	Waste of money!	2025-04-30 13:11:02.053+03:30	59
176	Nathan Reed	nathan.reed@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	59
177	Ella Adams	ella.adams@x.dummyjson.com	1	Would not buy again!	2025-04-30 13:11:02.053+03:30	60
178	Eli Ward	eli.ward@x.dummyjson.com	1	Not as described!	2025-04-30 13:11:02.053+03:30	60
179	James Garcia	james.garcia@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	60
180	Hazel Evans	hazel.evans@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.053+03:30	61
181	Hannah Howard	hannah.howard@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	61
182	Jonathan Pierce	jonathan.pierce@x.dummyjson.com	1	Would not buy again!	2025-04-30 13:11:02.053+03:30	61
183	Isaac Lawrence	isaac.lawrence@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	62
184	Leo Rivera	leo.rivera@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.053+03:30	62
185	Henry Turner	henry.turner@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	62
186	Stella Morris	stella.morris@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	63
187	Henry Adams	henry.adams@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	63
188	Lillian Simmons	lillian.simmons@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.053+03:30	63
189	Aaliyah Martinez	aaliyah.martinez@x.dummyjson.com	2	Very disappointed!	2025-04-30 13:11:02.053+03:30	64
190	Addison Wright	addison.wright@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	64
191	Mateo Nguyen	mateo.nguyen@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	64
192	Jace Smith	jace.smith@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	65
193	Zoe Bennett	zoe.bennett@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	65
194	Michael Johnson	michael.johnson@x.dummyjson.com	2	Poor quality!	2025-04-30 13:11:02.053+03:30	65
195	Nora Russell	nora.russell@x.dummyjson.com	3	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	66
196	Alice Smith	alice.smith@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	66
197	Ethan Fletcher	ethan.fletcher@x.dummyjson.com	2	Very disappointed!	2025-04-30 13:11:02.053+03:30	66
198	Bella Grant	bella.grant@x.dummyjson.com	1	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	67
199	Paisley Bell	paisley.bell@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	67
200	David Martinez	david.martinez@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	67
201	Michael Johnson	michael.johnson@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	68
202	Adrian Flores	adrian.flores@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	68
203	Nicholas Bailey	nicholas.bailey@x.dummyjson.com	1	Not as described!	2025-04-30 13:11:02.053+03:30	68
204	Mia Miller	mia.miller@x.dummyjson.com	3	Disappointing product!	2025-04-30 13:11:02.053+03:30	69
205	Henry Adams	henry.adams@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	69
206	Nora Russell	nora.russell@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	69
207	Xavier Wright	xavier.wright@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	70
208	Stella Hughes	stella.hughes@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	70
209	Jaxon Barnes	jaxon.barnes@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	70
210	Julian Newton	julian.newton@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	71
211	Noah Lewis	noah.lewis@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	71
212	Brayden Hill	brayden.hill@x.dummyjson.com	1	Disappointing product!	2025-04-30 13:11:02.053+03:30	71
213	Ava Taylor	ava.taylor@x.dummyjson.com	1	Would not recommend!	2025-04-30 13:11:02.053+03:30	72
214	Liam Smith	liam.smith@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	72
215	Gabriel Mitchell	gabriel.mitchell@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	72
216	Elena Baker	elena.baker@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	73
217	Owen Fisher	owen.fisher@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	73
218	Sadie Morales	sadie.morales@x.dummyjson.com	2	Waste of money!	2025-04-30 13:11:02.053+03:30	73
219	Jackson Evans	jackson.evans@x.dummyjson.com	3	Waste of money!	2025-04-30 13:11:02.053+03:30	74
220	Elena Baker	elena.baker@x.dummyjson.com	1	Disappointing product!	2025-04-30 13:11:02.053+03:30	74
221	Bella Gonzalez	bella.gonzalez@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.053+03:30	74
222	Samantha Howard	samantha.howard@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	75
223	Benjamin Wilson	benjamin.wilson@x.dummyjson.com	3	Very disappointed!	2025-04-30 13:11:02.053+03:30	75
224	Caleb Nelson	caleb.nelson@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	75
225	Aurora Lawson	aurora.lawson@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	76
226	Ava Taylor	ava.taylor@x.dummyjson.com	3	Very disappointed!	2025-04-30 13:11:02.053+03:30	76
227	Mila Hernandez	mila.hernandez@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.053+03:30	76
228	Claire Foster	claire.foster@x.dummyjson.com	1	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	77
229	Aaliyah Hanson	aaliyah.hanson@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	77
230	Olivia Wilson	olivia.wilson@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	77
231	Hazel Evans	hazel.evans@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	78
232	Christopher West	christopher.west@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	78
233	Aubrey Garcia	aubrey.garcia@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	78
234	Michael Johnson	michael.johnson@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	79
235	Zoe Bennett	zoe.bennett@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	79
236	Mila Hernandez	mila.hernandez@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	79
237	Evan Wright	evan.wright@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	80
238	Hunter Gordon	hunter.gordon@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	80
239	William Gonzalez	william.gonzalez@x.dummyjson.com	1	Not worth the price!	2025-04-30 13:11:02.053+03:30	80
240	Bella Gonzalez	bella.gonzalez@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	81
241	Nathan Reed	nathan.reed@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.053+03:30	81
242	Hazel Gardner	hazel.gardner@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.053+03:30	81
243	Charlotte Lopez	charlotte.lopez@x.dummyjson.com	3	Poor quality!	2025-04-30 13:11:02.053+03:30	82
244	Alice Smith	alice.smith@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	82
245	Ava Taylor	ava.taylor@x.dummyjson.com	2	Disappointing product!	2025-04-30 13:11:02.053+03:30	82
246	Logan Lee	logan.lee@x.dummyjson.com	1	Waste of money!	2025-04-30 13:11:02.053+03:30	83
247	Zachary Lee	zachary.lee@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	83
248	Aurora Rodriguez	aurora.rodriguez@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	83
249	Amelia Perez	amelia.perez@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.053+03:30	84
250	Tyler Davis	tyler.davis@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	84
251	Harper King	harper.king@x.dummyjson.com	1	Disappointing product!	2025-04-30 13:11:02.053+03:30	84
252	Aubrey Wagner	aubrey.wagner@x.dummyjson.com	3	Disappointing product!	2025-04-30 13:11:02.053+03:30	85
253	Evan Reed	evan.reed@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.053+03:30	85
254	Evelyn Gonzalez	evelyn.gonzalez@x.dummyjson.com	2	Very disappointed!	2025-04-30 13:11:02.053+03:30	85
255	Charlotte Lopez	charlotte.lopez@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	86
256	Ellie Stewart	ellie.stewart@x.dummyjson.com	2	Poor quality!	2025-04-30 13:11:02.053+03:30	86
257	Sadie Morales	sadie.morales@x.dummyjson.com	1	Would not recommend!	2025-04-30 13:11:02.053+03:30	86
258	Mateo Nguyen	mateo.nguyen@x.dummyjson.com	3	Would not recommend!	2025-04-30 13:11:02.053+03:30	87
259	Lucas Allen	lucas.allen@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	87
260	Henry Adams	henry.adams@x.dummyjson.com	2	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	87
261	Elena Long	elena.long@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	88
262	Addison Wright	addison.wright@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	88
263	Mason Wright	mason.wright@x.dummyjson.com	1	Waste of money!	2025-04-30 13:11:02.053+03:30	88
264	Aaron Cook	aaron.cook@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.053+03:30	89
265	Noah Lewis	noah.lewis@x.dummyjson.com	2	Very disappointed!	2025-04-30 13:11:02.053+03:30	89
266	Michael Johnson	michael.johnson@x.dummyjson.com	3	Would not recommend!	2025-04-30 13:11:02.053+03:30	89
267	Jackson Morales	jackson.morales@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	90
268	Sophia Jones	sophia.jones@x.dummyjson.com	1	Very disappointed!	2025-04-30 13:11:02.053+03:30	90
269	Logan Torres	logan.torres@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	90
270	Sadie Morales	sadie.morales@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	91
271	Julian Newton	julian.newton@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	91
272	Logan Lee	logan.lee@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	91
273	Aurora Lawson	aurora.lawson@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	92
274	Gabriel Mitchell	gabriel.mitchell@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.053+03:30	92
275	Eli Bennett	eli.bennett@x.dummyjson.com	1	Not worth the price!	2025-04-30 13:11:02.053+03:30	92
276	James Garcia	james.garcia@x.dummyjson.com	1	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	93
277	Avery Barnes	avery.barnes@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	93
278	David Martinez	david.martinez@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	93
279	Eli Ward	eli.ward@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	94
280	Owen Fisher	owen.fisher@x.dummyjson.com	3	Very disappointed!	2025-04-30 13:11:02.053+03:30	94
281	Nathan Reed	nathan.reed@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.053+03:30	94
282	Owen Sullivan	owen.sullivan@x.dummyjson.com	3	Not worth the price!	2025-04-30 13:11:02.053+03:30	95
283	Jonathan Pierce	jonathan.pierce@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	95
284	Adrian Flores	adrian.flores@x.dummyjson.com	1	Would not buy again!	2025-04-30 13:11:02.053+03:30	95
285	Ella Adams	ella.adams@x.dummyjson.com	3	Poor quality!	2025-04-30 13:11:02.053+03:30	96
286	Leo Rivera	leo.rivera@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	96
287	Emma Miller	emma.miller@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.053+03:30	96
288	Alice Smith	alice.smith@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	97
289	Abigail Rivera	abigail.rivera@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.053+03:30	97
290	Daniel Cook	daniel.cook@x.dummyjson.com	3	Waste of money!	2025-04-30 13:11:02.053+03:30	97
291	Luna Perez	luna.perez@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.053+03:30	98
292	Hannah Robinson	hannah.robinson@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	98
293	Aaliyah Hanson	aaliyah.hanson@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	98
294	Chloe Morales	chloe.morales@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	99
295	Mateo Perez	mateo.perez@x.dummyjson.com	3	Very disappointed!	2025-04-30 13:11:02.053+03:30	99
296	Evelyn Walker	evelyn.walker@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	99
297	Christopher West	christopher.west@x.dummyjson.com	3	Would not buy again!	2025-04-30 13:11:02.053+03:30	100
298	Emma Wilson	emma.wilson@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.053+03:30	100
299	Xavier Wright	xavier.wright@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.053+03:30	100
300	Henry Adams	henry.adams@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.053+03:30	101
301	Elijah Cruz	elijah.cruz@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	101
302	William Lopez	william.lopez@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	101
303	Christian Perez	christian.perez@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.053+03:30	102
304	Ruby Andrews	ruby.andrews@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.053+03:30	102
305	Harper Turner	harper.turner@x.dummyjson.com	3	Not worth the price!	2025-04-30 13:11:02.053+03:30	102
306	Max Russell	max.russell@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.053+03:30	103
307	Isaac Lawrence	isaac.lawrence@x.dummyjson.com	3	Would not buy again!	2025-04-30 13:11:02.053+03:30	103
308	Avery Carter	avery.carter@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.053+03:30	103
309	Sadie Morales	sadie.morales@x.dummyjson.com	1	Very disappointed!	2025-04-30 13:11:02.053+03:30	104
310	Lily Torres	lily.torres@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.053+03:30	104
311	Luke Cooper	luke.cooper@x.dummyjson.com	2	Waste of money!	2025-04-30 13:11:02.053+03:30	104
312	Stella Morris	stella.morris@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.053+03:30	105
313	Henry Adams	henry.adams@x.dummyjson.com	2	Not as described!	2025-04-30 13:11:02.053+03:30	105
314	Cameron Burke	cameron.burke@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	105
315	Chloe Morales	chloe.morales@x.dummyjson.com	3	Very unhappy with my purchase!	2025-04-30 13:11:02.053+03:30	106
316	Ava Harrison	ava.harrison@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	106
317	Nicholas Bailey	nicholas.bailey@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.053+03:30	106
318	William Gonzalez	william.gonzalez@x.dummyjson.com	2	Disappointing product!	2025-04-30 13:11:02.053+03:30	107
319	Gabriel Mitchell	gabriel.mitchell@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.053+03:30	107
320	Gabriel Adams	gabriel.adams@x.dummyjson.com	2	Not worth the price!	2025-04-30 13:11:02.053+03:30	107
321	Penelope King	penelope.king@x.dummyjson.com	2	Would not buy again!	2025-04-30 13:11:02.053+03:30	108
322	Isabella Anderson	isabella.anderson@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.053+03:30	108
323	Claire Foster	claire.foster@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.053+03:30	108
324	Max Parker	max.parker@x.dummyjson.com	1	Not worth the price!	2025-04-30 13:11:02.053+03:30	109
325	Maya Reed	maya.reed@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	109
326	Mila Hernandez	mila.hernandez@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	109
327	Luke Cooper	luke.cooper@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	110
328	Caleb Perkins	caleb.perkins@x.dummyjson.com	3	Poor quality!	2025-04-30 13:11:02.053+03:30	110
329	Benjamin Wilson	benjamin.wilson@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	110
330	Ryan Graham	ryan.graham@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	111
331	Nora Russell	nora.russell@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	111
332	Luna Perez	luna.perez@x.dummyjson.com	1	Very dissatisfied!	2025-04-30 13:11:02.053+03:30	111
333	Aubrey Gutierrez	aubrey.gutierrez@x.dummyjson.com	3	Would not recommend!	2025-04-30 13:11:02.053+03:30	112
334	Carter Rivera	carter.rivera@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.053+03:30	112
335	Max Russell	max.russell@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	112
336	Hunter Gordon	hunter.gordon@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.053+03:30	113
337	Nicholas Bailey	nicholas.bailey@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	113
338	Elena Long	elena.long@x.dummyjson.com	1	Disappointing product!	2025-04-30 13:11:02.053+03:30	113
339	Scarlett Bowman	scarlett.bowman@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.053+03:30	114
340	Gabriel Bailey	gabriel.bailey@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.053+03:30	114
341	Henry Hill	henry.hill@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.053+03:30	114
342	Brandon Collins	brandon.collins@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.053+03:30	115
343	Miles Stevenson	miles.stevenson@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.053+03:30	115
344	Grayson Coleman	grayson.coleman@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.053+03:30	115
345	Luna Perez	luna.perez@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.054+03:30	116
346	Samantha Howard	samantha.howard@x.dummyjson.com	2	Not as described!	2025-04-30 13:11:02.054+03:30	116
347	Noah Hernandez	noah.hernandez@x.dummyjson.com	3	Very dissatisfied!	2025-04-30 13:11:02.054+03:30	116
348	Mason Parker	mason.parker@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.054+03:30	117
349	Daniel Cook	daniel.cook@x.dummyjson.com	1	Would not recommend!	2025-04-30 13:11:02.054+03:30	117
350	Isabella Anderson	isabella.anderson@x.dummyjson.com	1	Very disappointed!	2025-04-30 13:11:02.054+03:30	117
351	Liam Garcia	liam.garcia@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.053+03:30	118
352	Victoria McDonald	victoria.mcdonald@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.053+03:30	118
353	Hannah Robinson	hannah.robinson@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.053+03:30	118
354	Abigail Rivera	abigail.rivera@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.053+03:30	119
355	Hunter Gordon	hunter.gordon@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.053+03:30	119
356	Zoe Bennett	zoe.bennett@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.053+03:30	119
357	Aria Ferguson	aria.ferguson@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.054+03:30	120
358	Nova Cooper	nova.cooper@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.054+03:30	120
359	Madison Collins	madison.collins@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.054+03:30	120
360	Jace Smith	jace.smith@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.054+03:30	121
361	Logan Torres	logan.torres@x.dummyjson.com	1	Not as described!	2025-04-30 13:11:02.054+03:30	121
362	Harper Kelly	harper.kelly@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	121
363	Stella Morris	stella.morris@x.dummyjson.com	3	Disappointing product!	2025-04-30 13:11:02.054+03:30	122
364	Nolan Gonzalez	nolan.gonzalez@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.054+03:30	122
365	Benjamin Foster	benjamin.foster@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.054+03:30	122
366	Christian Perez	christian.perez@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.054+03:30	123
367	Liam Gonzalez	liam.gonzalez@x.dummyjson.com	3	Not worth the price!	2025-04-30 13:11:02.054+03:30	123
368	Tristan Scott	tristan.scott@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	123
369	Tyler Davis	tyler.davis@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.054+03:30	124
370	Aria Parker	aria.parker@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.054+03:30	124
371	Lily Torres	lily.torres@x.dummyjson.com	2	Not as described!	2025-04-30 13:11:02.054+03:30	124
372	Scarlett Wright	scarlett.wright@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.054+03:30	125
373	Jacob Cooper	jacob.cooper@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.054+03:30	125
374	Zoe Nicholson	zoe.nicholson@x.dummyjson.com	2	Poor quality!	2025-04-30 13:11:02.054+03:30	125
375	Emily Johnson	emily.johnson@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	126
376	Jaxon Barnes	jaxon.barnes@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.054+03:30	126
377	Nova Cooper	nova.cooper@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	126
378	Christopher West	christopher.west@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.054+03:30	127
379	Mia Miller	mia.miller@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.054+03:30	127
380	Ella Adams	ella.adams@x.dummyjson.com	2	Very dissatisfied!	2025-04-30 13:11:02.054+03:30	127
381	Penelope King	penelope.king@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.054+03:30	128
382	Asher Scott	asher.scott@x.dummyjson.com	2	Very unhappy with my purchase!	2025-04-30 13:11:02.054+03:30	128
383	Henry Adams	henry.adams@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.054+03:30	128
384	Hazel Evans	hazel.evans@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.054+03:30	129
385	Brayden Fleming	brayden.fleming@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.054+03:30	129
386	Madison Stewart	madison.stewart@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	129
387	Emily Brown	emily.brown@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.054+03:30	130
388	Ella Cook	ella.cook@x.dummyjson.com	3	Not as described!	2025-04-30 13:11:02.054+03:30	130
389	Layla Sullivan	layla.sullivan@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.054+03:30	130
390	Julian James	julian.james@x.dummyjson.com	1	Not as described!	2025-04-30 13:11:02.054+03:30	131
391	Lucas Gordon	lucas.gordon@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.054+03:30	131
392	Ava Taylor	ava.taylor@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.054+03:30	131
393	Owen Fisher	owen.fisher@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.054+03:30	132
394	Clara Berry	clara.berry@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.054+03:30	132
395	Tyler Davis	tyler.davis@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.054+03:30	132
396	Tristan Scott	tristan.scott@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.054+03:30	133
397	Christopher West	christopher.west@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.054+03:30	133
398	Amelia Perez	amelia.perez@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.054+03:30	133
399	Samantha Martinez	samantha.martinez@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.054+03:30	134
400	Logan Lee	logan.lee@x.dummyjson.com	3	Very disappointed!	2025-04-30 13:11:02.054+03:30	134
401	Sophia Jones	sophia.jones@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	134
402	Logan Lawson	logan.lawson@x.dummyjson.com	2	Very unhappy with my purchase!	2025-04-30 13:11:02.054+03:30	135
403	Layla Young	layla.young@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.054+03:30	135
404	Asher Scott	asher.scott@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.054+03:30	135
405	Liam Gonzalez	liam.gonzalez@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.054+03:30	136
406	Aurora Barnes	aurora.barnes@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.054+03:30	136
407	Evelyn Walker	evelyn.walker@x.dummyjson.com	2	Not as described!	2025-04-30 13:11:02.054+03:30	136
408	Scarlett Bowman	scarlett.bowman@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.054+03:30	137
409	Tristan Scott	tristan.scott@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	137
410	Eleanor Tyler	eleanor.tyler@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.054+03:30	137
411	Scarlett Wright	scarlett.wright@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.054+03:30	138
412	Carter Baker	carter.baker@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.054+03:30	138
413	Aria Flores	aria.flores@x.dummyjson.com	1	Poor quality!	2025-04-30 13:11:02.054+03:30	138
414	Hazel Gardner	hazel.gardner@x.dummyjson.com	1	Very unhappy with my purchase!	2025-04-30 13:11:02.054+03:30	139
415	Scarlett Wright	scarlett.wright@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.054+03:30	139
416	Nathan Reed	nathan.reed@x.dummyjson.com	3	Would not recommend!	2025-04-30 13:11:02.054+03:30	139
417	Mia Rodriguez	mia.rodriguez@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.054+03:30	140
418	Ella Adams	ella.adams@x.dummyjson.com	2	Would not buy again!	2025-04-30 13:11:02.054+03:30	140
419	Aubrey Garcia	aubrey.garcia@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.054+03:30	140
420	Mason Wright	mason.wright@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.054+03:30	141
421	Tristan Scott	tristan.scott@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.054+03:30	141
422	Max Parker	max.parker@x.dummyjson.com	1	Would not buy again!	2025-04-30 13:11:02.054+03:30	141
423	Julian James	julian.james@x.dummyjson.com	1	Poor quality!	2025-04-30 13:11:02.054+03:30	142
424	Autumn Gomez	autumn.gomez@x.dummyjson.com	1	Poor quality!	2025-04-30 13:11:02.054+03:30	142
425	Liam Gonzalez	liam.gonzalez@x.dummyjson.com	2	Waste of money!	2025-04-30 13:11:02.054+03:30	142
426	Samantha Howard	samantha.howard@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	143
427	Ella Adams	ella.adams@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.054+03:30	143
428	Julian Newton	julian.newton@x.dummyjson.com	3	Poor quality!	2025-04-30 13:11:02.054+03:30	143
429	Henry Turner	henry.turner@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.054+03:30	144
430	Maya Reed	maya.reed@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.054+03:30	144
431	Avery Perez	avery.perez@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.054+03:30	144
432	Gabriel Mitchell	gabriel.mitchell@x.dummyjson.com	3	Very dissatisfied!	2025-04-30 13:11:02.054+03:30	145
433	Grayson Coleman	grayson.coleman@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.054+03:30	145
434	Grace Green	grace.green@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.054+03:30	145
435	Liam Smith	liam.smith@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.054+03:30	146
436	Aubrey Wagner	aubrey.wagner@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	146
437	Scarlett Bowman	scarlett.bowman@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.054+03:30	146
438	Elena Long	elena.long@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	147
439	Leah Gutierrez	leah.gutierrez@x.dummyjson.com	2	Would not recommend!	2025-04-30 13:11:02.054+03:30	147
440	Nathan Dixon	nathan.dixon@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	147
441	Ella Cook	ella.cook@x.dummyjson.com	2	Not worth the price!	2025-04-30 13:11:02.054+03:30	148
442	Cameron Perez	cameron.perez@x.dummyjson.com	2	Waste of money!	2025-04-30 13:11:02.054+03:30	148
443	Mason Wright	mason.wright@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	148
444	Julian Newton	julian.newton@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.054+03:30	149
445	Caleb Perkins	caleb.perkins@x.dummyjson.com	1	Would not buy again!	2025-04-30 13:11:02.054+03:30	149
446	Aria Ferguson	aria.ferguson@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.054+03:30	149
447	Gabriel Bailey	gabriel.bailey@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	150
448	Owen Fisher	owen.fisher@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.054+03:30	150
449	Logan Lawson	logan.lawson@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.054+03:30	150
450	Addison Ward	addison.ward@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	151
451	Max Russell	max.russell@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.054+03:30	151
452	Luna Perez	luna.perez@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	151
453	Mason Parker	mason.parker@x.dummyjson.com	3	Poor quality!	2025-04-30 13:11:02.054+03:30	152
454	Gabriel Bailey	gabriel.bailey@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.054+03:30	152
455	Lincoln Kelly	lincoln.kelly@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.054+03:30	152
456	Carter Rivera	carter.rivera@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.054+03:30	153
457	Eli Ward	eli.ward@x.dummyjson.com	1	Would not recommend!	2025-04-30 13:11:02.054+03:30	153
458	Emma Wilson	emma.wilson@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.054+03:30	153
459	Jonathan Pierce	jonathan.pierce@x.dummyjson.com	3	Would not recommend!	2025-04-30 13:11:02.054+03:30	154
460	Owen Fisher	owen.fisher@x.dummyjson.com	2	Disappointing product!	2025-04-30 13:11:02.054+03:30	154
461	Samantha Martinez	samantha.martinez@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	154
462	Logan Lee	logan.lee@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	155
463	Jack Ward	jack.ward@x.dummyjson.com	3	Very dissatisfied!	2025-04-30 13:11:02.054+03:30	155
464	Julian James	julian.james@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	155
465	Ava Taylor	ava.taylor@x.dummyjson.com	3	Waste of money!	2025-04-30 13:11:02.054+03:30	156
466	Owen Sullivan	owen.sullivan@x.dummyjson.com	3	Disappointing product!	2025-04-30 13:11:02.054+03:30	156
467	Victoria McDonald	victoria.mcdonald@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.054+03:30	156
468	Levi Hicks	levi.hicks@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.054+03:30	157
469	Ariana Ross	ariana.ross@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.054+03:30	157
470	Samantha Howard	samantha.howard@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.054+03:30	157
471	Olivia Wilson	olivia.wilson@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.054+03:30	158
472	Lillian Bishop	lillian.bishop@x.dummyjson.com	2	Not worth the price!	2025-04-30 13:11:02.054+03:30	158
473	Leah Henderson	leah.henderson@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.054+03:30	158
474	Eleanor Collins	eleanor.collins@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.054+03:30	159
475	Leo Rivera	leo.rivera@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	159
476	Carter Rivera	carter.rivera@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	159
477	Christopher West	christopher.west@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.054+03:30	160
478	Owen Sullivan	owen.sullivan@x.dummyjson.com	2	Disappointing product!	2025-04-30 13:11:02.054+03:30	160
479	Aria Roberts	aria.roberts@x.dummyjson.com	2	Very disappointed!	2025-04-30 13:11:02.054+03:30	160
480	Max Russell	max.russell@x.dummyjson.com	1	Waste of money!	2025-04-30 13:11:02.054+03:30	161
481	Lincoln Kelly	lincoln.kelly@x.dummyjson.com	2	Poor quality!	2025-04-30 13:11:02.054+03:30	161
482	Elena Long	elena.long@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.054+03:30	161
483	Victoria McDonald	victoria.mcdonald@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.054+03:30	162
484	Benjamin Foster	benjamin.foster@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.054+03:30	162
485	Addison Ward	addison.ward@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	162
486	Mason Pearson	mason.pearson@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.054+03:30	163
487	Aubrey Garcia	aubrey.garcia@x.dummyjson.com	4	Great product!	2025-04-30 13:11:02.054+03:30	163
488	Charlotte Davis	charlotte.davis@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.054+03:30	163
489	Brayden Fleming	brayden.fleming@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.054+03:30	164
490	Michael Johnson	michael.johnson@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.054+03:30	164
491	Evelyn Sanchez	evelyn.sanchez@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.054+03:30	164
492	Gabriel Hayes	gabriel.hayes@x.dummyjson.com	3	Disappointing product!	2025-04-30 13:11:02.054+03:30	165
493	Samantha Howard	samantha.howard@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.054+03:30	165
494	Luke Cooper	luke.cooper@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.054+03:30	165
495	Mason Pearson	mason.pearson@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.054+03:30	166
496	Luke Cooper	luke.cooper@x.dummyjson.com	3	Not as described!	2025-04-30 13:11:02.054+03:30	166
497	William Lopez	william.lopez@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.054+03:30	166
498	Luna Russell	luna.russell@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.054+03:30	167
499	Harper Garcia	harper.garcia@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.054+03:30	167
500	Harper Turner	harper.turner@x.dummyjson.com	2	Not as described!	2025-04-30 13:11:02.054+03:30	167
501	Lily Torres	lily.torres@x.dummyjson.com	2	Not worth the price!	2025-04-30 13:11:02.054+03:30	168
502	Hazel Evans	hazel.evans@x.dummyjson.com	5	Would buy again!	2025-04-30 13:11:02.054+03:30	168
503	Owen Fisher	owen.fisher@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.054+03:30	168
504	Autumn Gomez	autumn.gomez@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.054+03:30	169
505	Mateo Bennett	mateo.bennett@x.dummyjson.com	2	Not as described!	2025-04-30 13:11:02.054+03:30	169
506	Harper Kelly	harper.kelly@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	169
507	David Martinez	david.martinez@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.054+03:30	170
508	Nathan Dixon	nathan.dixon@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.054+03:30	170
509	Mila Hernandez	mila.hernandez@x.dummyjson.com	1	Very disappointed!	2025-04-30 13:11:02.054+03:30	170
510	Isaac Lawrence	isaac.lawrence@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.054+03:30	171
511	Tyler Davis	tyler.davis@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.054+03:30	171
512	Daniel Cook	daniel.cook@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.054+03:30	171
513	Grace Perry	grace.perry@x.dummyjson.com	3	Waste of money!	2025-04-30 13:11:02.054+03:30	172
514	Evelyn Sanchez	evelyn.sanchez@x.dummyjson.com	3	Not worth the price!	2025-04-30 13:11:02.054+03:30	172
515	Eli Ward	eli.ward@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.054+03:30	172
516	Hunter Gordon	hunter.gordon@x.dummyjson.com	5	Excellent quality!	2025-04-30 13:11:02.054+03:30	173
517	Mason Parker	mason.parker@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.054+03:30	173
518	William Gonzalez	william.gonzalez@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.054+03:30	173
519	Caleb Perkins	caleb.perkins@x.dummyjson.com	2	Would not buy again!	2025-04-30 13:11:02.054+03:30	174
520	Carter Baker	carter.baker@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.054+03:30	174
521	Lucas Ramirez	lucas.ramirez@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.054+03:30	174
522	Ava Harrison	ava.harrison@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.054+03:30	175
523	Liam Garcia	liam.garcia@x.dummyjson.com	1	Not as described!	2025-04-30 13:11:02.054+03:30	175
524	Cameron Perez	cameron.perez@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.054+03:30	175
525	Natalie Price	natalie.price@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.054+03:30	176
526	Emily Johnson	emily.johnson@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.054+03:30	176
527	Henry Hill	henry.hill@x.dummyjson.com	1	Waste of money!	2025-04-30 13:11:02.054+03:30	176
528	Ethan Fletcher	ethan.fletcher@x.dummyjson.com	4	Great value for money!	2025-04-30 13:11:02.054+03:30	177
529	Julian Newton	julian.newton@x.dummyjson.com	3	Very dissatisfied!	2025-04-30 13:11:02.054+03:30	177
530	Savannah Gomez	savannah.gomez@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	177
531	Natalie Price	natalie.price@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	178
532	Sophia Jones	sophia.jones@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.054+03:30	178
533	Leo Rivera	leo.rivera@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.054+03:30	178
534	Lucas Allen	lucas.allen@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	179
535	Benjamin Wilson	benjamin.wilson@x.dummyjson.com	2	Disappointing product!	2025-04-30 13:11:02.054+03:30	179
536	Elena Long	elena.long@x.dummyjson.com	5	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	179
537	Harper Turner	harper.turner@x.dummyjson.com	4	Fast shipping!	2025-04-30 13:11:02.054+03:30	180
538	Luna Russell	luna.russell@x.dummyjson.com	1	Not worth the price!	2025-04-30 13:11:02.054+03:30	180
539	Michael Johnson	michael.johnson@x.dummyjson.com	2	Would not buy again!	2025-04-30 13:11:02.054+03:30	180
540	Avery Perez	avery.perez@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.054+03:30	181
541	Scarlett Wright	scarlett.wright@x.dummyjson.com	3	Very disappointed!	2025-04-30 13:11:02.054+03:30	181
542	Claire Foster	claire.foster@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.054+03:30	181
543	Michael Williams	michael.williams@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	182
544	Samantha Howard	samantha.howard@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.054+03:30	182
545	Xavier Wright	xavier.wright@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.054+03:30	182
546	Elena Long	elena.long@x.dummyjson.com	3	Would not buy again!	2025-04-30 13:11:02.054+03:30	183
547	Layla Sullivan	layla.sullivan@x.dummyjson.com	5	Very satisfied!	2025-04-30 13:11:02.054+03:30	183
548	Xavier Wright	xavier.wright@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	183
549	Alexander Jones	alexander.jones@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.054+03:30	184
550	Eli Ward	eli.ward@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.054+03:30	184
551	Carter Rivera	carter.rivera@x.dummyjson.com	1	Very unhappy with my purchase!	2025-04-30 13:11:02.054+03:30	184
552	Isaac Lawrence	isaac.lawrence@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.054+03:30	185
553	William Gonzalez	william.gonzalez@x.dummyjson.com	2	Not worth the price!	2025-04-30 13:11:02.054+03:30	185
554	Sophia Jones	sophia.jones@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	185
555	Maya Reed	maya.reed@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.054+03:30	186
556	Grace Perry	grace.perry@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.054+03:30	186
557	Eleanor Collins	eleanor.collins@x.dummyjson.com	1	Not as described!	2025-04-30 13:11:02.054+03:30	186
558	Nolan Gonzalez	nolan.gonzalez@x.dummyjson.com	4	Excellent quality!	2025-04-30 13:11:02.054+03:30	187
559	Brayden Fleming	brayden.fleming@x.dummyjson.com	5	Very pleased!	2025-04-30 13:11:02.054+03:30	187
560	Eleanor Tyler	eleanor.tyler@x.dummyjson.com	4	Very pleased!	2025-04-30 13:11:02.054+03:30	187
561	Nathan Reed	nathan.reed@x.dummyjson.com	4	Highly recommended!	2025-04-30 13:11:02.054+03:30	188
562	Connor Baker	connor.baker@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	188
563	Noah Lewis	noah.lewis@x.dummyjson.com	5	Awesome product!	2025-04-30 13:11:02.054+03:30	188
564	Isabella Anderson	isabella.anderson@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.054+03:30	189
565	Luna Perez	luna.perez@x.dummyjson.com	4	Awesome product!	2025-04-30 13:11:02.054+03:30	189
566	Savannah Gomez	savannah.gomez@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.054+03:30	189
567	Gabriel Adams	gabriel.adams@x.dummyjson.com	3	Disappointing product!	2025-04-30 13:11:02.054+03:30	190
568	Evan Reed	evan.reed@x.dummyjson.com	5	Great value for money!	2025-04-30 13:11:02.054+03:30	190
569	Clara Berry	clara.berry@x.dummyjson.com	3	Would not buy again!	2025-04-30 13:11:02.054+03:30	190
570	Gabriel Hayes	gabriel.hayes@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	191
571	Logan Torres	logan.torres@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.054+03:30	191
572	Isabella Jackson	isabella.jackson@x.dummyjson.com	1	Disappointing product!	2025-04-30 13:11:02.054+03:30	191
573	Benjamin Wilson	benjamin.wilson@x.dummyjson.com	3	Not as described!	2025-04-30 13:11:02.054+03:30	192
574	Madison Collins	madison.collins@x.dummyjson.com	5	Highly impressed!	2025-04-30 13:11:02.054+03:30	192
575	Lucas Gray	lucas.gray@x.dummyjson.com	4	Very satisfied!	2025-04-30 13:11:02.054+03:30	192
576	Elena Baker	elena.baker@x.dummyjson.com	4	Highly impressed!	2025-04-30 13:11:02.054+03:30	193
577	Avery Barnes	avery.barnes@x.dummyjson.com	4	Would buy again!	2025-04-30 13:11:02.054+03:30	193
578	Evelyn Sanchez	evelyn.sanchez@x.dummyjson.com	5	Great product!	2025-04-30 13:11:02.054+03:30	193
579	Harper Kelly	harper.kelly@x.dummyjson.com	4	Very happy with my purchase!	2025-04-30 13:11:02.054+03:30	194
580	Gabriel Bailey	gabriel.bailey@x.dummyjson.com	5	Highly recommended!	2025-04-30 13:11:02.054+03:30	194
581	Natalie Price	natalie.price@x.dummyjson.com	5	Fast shipping!	2025-04-30 13:11:02.054+03:30	194
582	kamran	kamraniniasd@gmail.com	4	Best quallity. i love that	2026-02-26 03:30:00+03:30	192
583	ali hosseini	emeil.seyyed.arm@gmail.com	4	asdawasd	2026-06-02 16:21:57.614+03:30	194
584	ali hosseini	emeil.seyyed.arm@gmail.com	4	nice price!	2026-06-13 16:19:19.943+03:30	188
\.


--
-- TOC entry 4982 (class 0 OID 18542)
-- Dependencies: 227
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, title, description, price, thumbnail, stock, dimensions, meta, rating, category_relation_id) FROM stdin;
177	Black Women's Gown	The Black Women's Gown is an elegant and timeless evening gown. With a sleek black design, it's perfect for formal events and special occasions, exuding sophistication and style.	129.99	https://cdn.dummyjson.com/product-images/womens-dresses/black-women's-gown/thumbnail.webp	25	{"depth": 25.82, "width": 7.86, "height": 9.02}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0630346013554", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.64	16
165	Short Frock	The Short Frock is a playful and trendy dress with a shorter length. Ideal for casual outings or special occasions, it combines style and comfort for a fashionable look.	24.99	https://cdn.dummyjson.com/product-images/tops/short-frock/thumbnail.webp	22	{"depth": 28.12, "width": 24.29, "height": 6.79}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2022014761829", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.23	24
173	Heshe Women's Leather Bag	The Heshe Women's Leather Bag is a luxurious and high-quality leather bag for the sophisticated woman. With a timeless design and durable craftsmanship, it's a versatile accessory.	129.99	https://cdn.dummyjson.com/product-images/womens-bags/heshe-women's-leather-bag/thumbnail.webp	99	{"depth": 6.62, "width": 28.66, "height": 20.56}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4616258239513", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.92	5
176	Women Handbag Black	The Women Handbag in Black is a classic and versatile accessory that complements various outfits. With a timeless black color and functional design, it's a must-have in every woman's wardrobe.	59.99	https://cdn.dummyjson.com/product-images/womens-bags/women-handbag-black/thumbnail.webp	11	{"depth": 15.82, "width": 29.76, "height": 12.34}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4283648448769", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.89	5
126	Oppo F19 Pro Plus	The Oppo F19 Pro Plus is a feature-rich smartphone with a focus on camera capabilities. It boasts advanced photography features and a powerful performance for a premium user experience.	399.99	https://cdn.dummyjson.com/product-images/smartphones/oppo-f19-pro-plus/thumbnail.webp	78	{"depth": 8.4, "width": 6.78, "height": 25.17}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8576893968169", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.51	15
184	Tropical Earring	The Tropical Earring is a fun and playful accessory inspired by tropical elements. Featuring vibrant colors and a lively design, it's perfect for adding a touch of summer to your look.	19.99	https://cdn.dummyjson.com/product-images/womens-jewellery/tropical-earring/thumbnail.webp	1	{"depth": 16.09, "width": 14.99, "height": 15.76}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7759380216135", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.4	21
156	Green and Black Glasses	The Green and Black Glasses feature a bold combination of green and black colors, adding a touch of vibrancy to your eyewear collection. They are both stylish and eye-catching.	34.99	https://cdn.dummyjson.com/product-images/sunglasses/green-and-black-glasses/thumbnail.webp	24	{"depth": 25.94, "width": 26.13, "height": 9.8}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0635466237296", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.55	6
17	Beef Steak	High-quality beef steak, great for grilling or cooking to your preferred level of doneness.	12.99	https://cdn.dummyjson.com/product-images/groceries/beef-steak/thumbnail.webp	86	{"depth": 18.57, "width": 18.9, "height": 5.77}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5640063409695", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.47	2
12	Annibale Colombo Sofa	The Annibale Colombo Sofa is a sophisticated and comfortable seating option, featuring exquisite design and premium upholstery for your living room.	2499.99	https://cdn.dummyjson.com/product-images/furniture/annibale-colombo-sofa/thumbnail.webp	60	{"depth": 19.06, "width": 12.75, "height": 20.55}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1777662847736", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.92	8
8	Dior J'adore	J'adore by Dior is a luxurious and floral fragrance, known for its blend of ylang-ylang, rose, and jasmine. It embodies femininity and sophistication.	89.99	https://cdn.dummyjson.com/product-images/fragrances/dior-j'adore/thumbnail.webp	98	{"depth": 11.83, "width": 27.67, "height": 28.28}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1445086097250", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.8	20
44	Family Tree Photo Frame	The Family Tree Photo Frame is a sentimental and stylish way to display your cherished family memories. With multiple photo slots, it tells the story of your loved ones.	29.99	https://cdn.dummyjson.com/product-images/home-decoration/family-tree-photo-frame/thumbnail.webp	77	{"depth": 29.11, "width": 17.27, "height": 14.81}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5398738320864", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.53	4
46	Plant Pot	The Plant Pot is a stylish container for your favorite plants. With a sleek design, it complements your indoor or outdoor garden, adding a modern touch to your plant display.	14.99	https://cdn.dummyjson.com/product-images/home-decoration/plant-pot/thumbnail.webp	59	{"depth": 13.49, "width": 9.83, "height": 20.28}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8477070578398", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.01	4
2	Eyeshadow Palette with Mirror	The Eyeshadow Palette with Mirror offers a versatile range of eyeshadow shades for creating stunning eye looks. With a built-in mirror, it's convenient for on-the-go makeup application.	19.99	https://cdn.dummyjson.com/product-images/beauty/eyeshadow-palette-with-mirror/thumbnail.webp	34	{"depth": 27.67, "width": 9.26, "height": 22.47}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9170275171413", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.86	7
4	Red Lipstick	The Red Lipstick is a classic and bold choice for adding a pop of color to your lips. With a creamy and pigmented formula, it provides a vibrant and long-lasting finish.	12.99	https://cdn.dummyjson.com/product-images/beauty/red-lipstick/thumbnail.webp	91	{"depth": 22.17, "width": 18.11, "height": 28.38}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9467746727219", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.36	7
95	Rolex Cellini Date Black Dial	The Rolex Cellini Date with Black Dial is a classic and prestigious watch. With a black dial and date complication, it exudes sophistication and is a symbol of Rolex's heritage.	8999.99	https://cdn.dummyjson.com/product-images/mens-watches/rolex-cellini-date-black-dial/thumbnail.webp	40	{"depth": 17.9, "width": 13.46, "height": 26.1}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9663455783895", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.97	17
98	Rolex Submariner Watch	The Rolex Submariner is a legendary dive watch with a rich history. Known for its durability and water resistance, it's a symbol of adventure and exploration.	13999.99	https://cdn.dummyjson.com/product-images/mens-watches/rolex-submariner-watch/thumbnail.webp	55	{"depth": 8.75, "width": 17.69, "height": 12.48}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7133320173118", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.69	17
114	Kawasaki Z800	The Kawasaki Z800 is a powerful and agile sportbike known for its striking design and performance. It's equipped with advanced features, making it a favorite among motorcycle enthusiasts.	8999.99	https://cdn.dummyjson.com/product-images/motorcycle/kawasaki-z800/thumbnail.webp	52	{"depth": 16.06, "width": 18.3, "height": 18.27}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7320871299196", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.98	3
116	Scooter Motorcycle	The Scooter Motorcycle is a practical and fuel-efficient bike ideal for urban commuting. It features a step-through design and user-friendly controls for easy maneuverability.	2999.99	https://cdn.dummyjson.com/product-images/motorcycle/scooter-motorcycle/thumbnail.webp	84	{"depth": 26.72, "width": 27.31, "height": 19.34}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6595209798181", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.53	3
35	Potatoes	Versatile and starchy potatoes, great for roasting, mashing, or as a side dish.	2.29	https://cdn.dummyjson.com/product-images/groceries/potatoes/thumbnail.webp	13	{"depth": 21.75, "width": 22.65, "height": 9.83}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3590399655074", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.81	2
48	Bamboo Spatula	The Bamboo Spatula is a versatile kitchen tool made from eco-friendly bamboo. Ideal for flipping, stirring, and serving various dishes.	7.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/bamboo-spatula/thumbnail.webp	37	{"depth": 25.94, "width": 21.32, "height": 23.03}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3988181417733", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.27	23
117	Sportbike Motorcycle	The Sportbike Motorcycle is designed for speed and agility, with a sleek and aerodynamic profile. It's suitable for riders looking for a dynamic and thrilling riding experience.	7499.99	https://cdn.dummyjson.com/product-images/motorcycle/sportbike-motorcycle/thumbnail.webp	0	{"depth": 8.38, "width": 22.5, "height": 22.74}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8451323904420", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.94	3
31	Lemon	Zesty and tangy lemons, versatile for cooking, baking, or making refreshing beverages.	0.79	https://cdn.dummyjson.com/product-images/groceries/lemon/thumbnail.webp	31	{"depth": 12.05, "width": 23.77, "height": 9.22}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4871812433378", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.53	2
20	Cooking Oil	Versatile cooking oil suitable for frying, sautéing, and various culinary applications.	4.99	https://cdn.dummyjson.com/product-images/groceries/cooking-oil/thumbnail.webp	10	{"depth": 24.86, "width": 19.95, "height": 27.54}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4874727824518", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.8	2
23	Eggs	Fresh eggs, a versatile ingredient for baking, cooking, or breakfast.	2.99	https://cdn.dummyjson.com/product-images/groceries/eggs/thumbnail.webp	9	{"depth": 16.95, "width": 11.42, "height": 7.44}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3478638588469", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.53	2
26	Green Chili Pepper	Spicy green chili pepper, ideal for adding heat to your favorite recipes.	0.99	https://cdn.dummyjson.com/product-images/groceries/green-chili-pepper/thumbnail.webp	3	{"depth": 19.92, "width": 15.38, "height": 18.12}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9335000538563", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.66	2
28	Ice Cream	Creamy and delicious ice cream, available in various flavors for a delightful treat.	5.49	https://cdn.dummyjson.com/product-images/groceries/ice-cream/thumbnail.webp	27	{"depth": 24.2, "width": 14.83, "height": 15.07}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0788954559076", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.39	2
37	Red Onions	Flavorful and aromatic red onions, perfect for adding depth to your savory dishes.	1.99	https://cdn.dummyjson.com/product-images/groceries/red-onions/thumbnail.webp	82	{"depth": 12.74, "width": 16.01, "height": 24.96}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4716374115631", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.2	2
32	Milk	Fresh and nutritious milk, a staple for various recipes and daily consumption.	3.49	https://cdn.dummyjson.com/product-images/groceries/milk/thumbnail.webp	27	{"depth": 11.29, "width": 12.92, "height": 15.76}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9835034508303", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.61	2
34	Nescafe Coffee	Quality coffee from Nescafe, available in various blends for a rich and satisfying cup.	7.99	https://cdn.dummyjson.com/product-images/groceries/nescafe-coffee/thumbnail.webp	57	{"depth": 29.2, "width": 20.54, "height": 29.49}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8572637994159", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.82	2
29	Juice	Refreshing fruit juice, packed with vitamins and great for staying hydrated.	3.99	https://cdn.dummyjson.com/product-images/groceries/juice/thumbnail.webp	50	{"depth": 28.02, "width": 18.56, "height": 21.46}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6936112580956", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.94	2
30	Kiwi	Nutrient-rich kiwi, perfect for snacking or adding a tropical twist to your dishes.	2.49	https://cdn.dummyjson.com/product-images/groceries/kiwi/thumbnail.webp	99	{"depth": 17.13, "width": 19.4, "height": 18.67}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2530169917252", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.93	2
36	Protein Powder	Nutrient-packed protein powder, ideal for supplementing your diet with essential proteins.	19.99	https://cdn.dummyjson.com/product-images/groceries/protein-powder/thumbnail.webp	80	{"depth": 22.35, "width": 9.01, "height": 12.53}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0435397154434", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.18	2
78	Apple MacBook Pro 14 Inch Space Grey	The MacBook Pro 14 Inch in Space Grey is a powerful and sleek laptop, featuring Apple's M1 Pro chip for exceptional performance and a stunning Retina display.	1999.99	https://cdn.dummyjson.com/product-images/laptops/apple-macbook-pro-14-inch-space-grey/thumbnail.webp	24	{"depth": 14.82, "width": 20.03, "height": 9.54}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5275211560367", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.65	10
62	Ice Cube Tray	The Ice Cube Tray is a practical accessory for making ice cubes in various shapes. Perfect for keeping your drinks cool and adding a fun element to your beverages.	5.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/ice-cube-tray/thumbnail.webp	13	{"depth": 5.31, "width": 26.67, "height": 18.14}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9123541111825", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.71	23
86	Man Short Sleeve Shirt	The Man Short Sleeve Shirt is a breezy and stylish option for warm days. With a comfortable fit and short sleeves, it's perfect for a laid-back yet polished look.	19.99	https://cdn.dummyjson.com/product-images/mens-shirts/man-short-sleeve-shirt/thumbnail.webp	2	{"depth": 9.6, "width": 5.02, "height": 16.57}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9995865660204", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.9	18
124	iPhone X	The iPhone X is a flagship smartphone featuring a bezel-less OLED display, facial recognition technology (Face ID), and impressive performance. It represents a milestone in iPhone design and innovation.	899.99	https://cdn.dummyjson.com/product-images/smartphones/iphone-x/thumbnail.webp	37	{"depth": 14.19, "width": 21.88, "height": 24.19}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3034949322264", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.51	15
93	Brown Leather Belt Watch	The Brown Leather Belt Watch is a stylish timepiece with a classic design. Featuring a genuine leather strap and a sleek dial, it adds a touch of sophistication to your look.	89.99	https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/thumbnail.webp	32	{"depth": 20.18, "width": 16.65, "height": 6.15}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4027206714862", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.19	17
96	Rolex Cellini Moonphase	The Rolex Cellini Moonphase is a masterpiece of horology, featuring a moon phase complication and exquisite design. It reflects Rolex's commitment to precision and elegance.	12999.99	https://cdn.dummyjson.com/product-images/mens-watches/rolex-cellini-moonphase/thumbnail.webp	36	{"depth": 13.17, "width": 26.06, "height": 25.19}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1957304538726", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.58	17
88	Nike Air Jordan 1 Red And Black	The Nike Air Jordan 1 in Red and Black is an iconic basketball sneaker known for its stylish design and high-performance features, making it a favorite among sneaker enthusiasts and athletes.	149.99	https://cdn.dummyjson.com/product-images/mens-shoes/nike-air-jordan-1-red-and-black/thumbnail.webp	7	{"depth": 27, "width": 17.44, "height": 9.52}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7631625812393", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.77	1
89	Nike Baseball Cleats	Nike Baseball Cleats are designed for maximum traction and performance on the baseball field. They provide stability and support for players during games and practices.	79.99	https://cdn.dummyjson.com/product-images/mens-shoes/nike-baseball-cleats/thumbnail.webp	12	{"depth": 19.6, "width": 11.75, "height": 26.65}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2449851358796", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.88	1
38	Rice	High-quality rice, a staple for various cuisines and a versatile base for many dishes.	5.99	https://cdn.dummyjson.com/product-images/groceries/rice/thumbnail.webp	59	{"depth": 17.16, "width": 17.21, "height": 9.88}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7339757397015", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.18	2
39	Soft Drinks	Assorted soft drinks in various flavors, perfect for refreshing beverages.	1.99	https://cdn.dummyjson.com/product-images/groceries/soft-drinks/thumbnail.webp	53	{"depth": 9.33, "width": 19.75, "height": 6.79}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2991169581178", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.75	2
41	Tissue Paper Box	Convenient tissue paper box for everyday use, providing soft and absorbent tissues.	2.49	https://cdn.dummyjson.com/product-images/groceries/tissue-paper-box/thumbnail.webp	86	{"depth": 12.43, "width": 18.75, "height": 17.58}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9446468291745", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.69	2
141	Basketball Rim	The Basketball Rim is a sturdy hoop and net assembly mounted on a basketball backboard. It provides a target for shooting and scoring in the game of basketball.	39.99	https://cdn.dummyjson.com/product-images/sports-accessories/basketball-rim/thumbnail.webp	43	{"depth": 7.27, "width": 15.83, "height": 20.87}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6916173283925", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.6	14
143	Cricket Bat	The Cricket Bat is an essential piece of cricket equipment used by batsmen to hit the cricket ball. It is made of wood and comes in various sizes and designs.	29.99	https://cdn.dummyjson.com/product-images/sports-accessories/cricket-bat/thumbnail.webp	98	{"depth": 16.62, "width": 27.44, "height": 23.65}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1225217575490", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.17	14
100	Apple Airpods	The Apple Airpods offer a seamless wireless audio experience. With easy pairing, high-quality sound, and Siri integration, they are perfect for on-the-go listening.	129.99	https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods/thumbnail.webp	67	{"depth": 11.53, "width": 25.79, "height": 18.38}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1104115683955", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.15	9
118	Attitude Super Leaves Hand Soap	Attitude Super Leaves Hand Soap is a natural and nourishing hand soap enriched with the goodness of super leaves. It cleanses and moisturizes your hands, leaving them feeling fresh and soft.	8.99	https://cdn.dummyjson.com/product-images/skin-care/attitude-super-leaves-hand-soap/thumbnail.webp	94	{"depth": 16.62, "width": 14.05, "height": 8.3}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3566048905322", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.19	22
120	Vaseline Men Body and Face Lotion	Vaseline Men Body and Face Lotion is a specially formulated lotion designed to provide long-lasting moisture to men's skin. It absorbs quickly and helps keep the skin hydrated and healthy.	9.99	https://cdn.dummyjson.com/product-images/skin-care/vaseline-men-body-and-face-lotion/thumbnail.webp	95	{"depth": 24.76, "width": 21.83, "height": 17.38}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8483207319090", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.16	22
121	iPhone 5s	The iPhone 5s is a classic smartphone known for its compact design and advanced features during its release. While it's an older model, it still provides a reliable user experience.	199.99	https://cdn.dummyjson.com/product-images/smartphones/iphone-5s/thumbnail.webp	25	{"depth": 17.72, "width": 5.29, "height": 18.38}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8814683940853", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.83	15
123	iPhone 13 Pro	The iPhone 13 Pro is a cutting-edge smartphone with a powerful camera system, high-performance chip, and stunning display. It offers advanced features for users who demand top-notch technology.	1099.99	https://cdn.dummyjson.com/product-images/smartphones/iphone-13-pro/thumbnail.webp	56	{"depth": 14.29, "width": 12.63, "height": 5.28}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4998438802308", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.12	15
40	Strawberry	Sweet and succulent strawberries, great for snacking, desserts, or blending into smoothies.	3.99	https://cdn.dummyjson.com/product-images/groceries/strawberry/thumbnail.webp	46	{"depth": 28.54, "width": 28.18, "height": 21.25}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0792647462295", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.08	2
42	Water	Pure and refreshing bottled water, essential for staying hydrated throughout the day.	0.99	https://cdn.dummyjson.com/product-images/groceries/water/thumbnail.webp	53	{"depth": 17.79, "width": 18.43, "height": 7.4}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2409829645213", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.96	2
144	Cricket Helmet	The Cricket Helmet is a protective headgear worn by cricket players, especially batsmen and wicketkeepers. It provides protection against fast bowling and bouncers.	44.99	https://cdn.dummyjson.com/product-images/sports-accessories/cricket-helmet/thumbnail.webp	10	{"depth": 21.68, "width": 6.34, "height": 6.25}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2192738034162", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.69	14
146	Feather Shuttlecock	The Feather Shuttlecock is used in the sport of badminton. It features natural feathers and is designed for high-speed play, providing stability and accuracy during matches.	5.99	https://cdn.dummyjson.com/product-images/sports-accessories/feather-shuttlecock/thumbnail.webp	95	{"depth": 18.56, "width": 19.63, "height": 23.73}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5360325610488", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.85	14
142	Cricket Ball	The Cricket Ball is a hard leather ball used in the sport of cricket. It is bowled and batted in the game, and its hardness and seam contribute to the dynamics of cricket play.	12.99	https://cdn.dummyjson.com/product-images/sports-accessories/cricket-ball/thumbnail.webp	30	{"depth": 17.66, "width": 28.51, "height": 20.77}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0027512125380", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.53	14
99	Amazon Echo Plus	The Amazon Echo Plus is a smart speaker with built-in Alexa voice control. It features premium sound quality and serves as a hub for controlling smart home devices.	99.99	https://cdn.dummyjson.com/product-images/mobile-accessories/amazon-echo-plus/thumbnail.webp	61	{"depth": 27.46, "width": 12.68, "height": 15.24}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2256117192038", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.99	9
107	Beats Flex Wireless Earphones	The Beats Flex Wireless Earphones offer a comfortable and versatile audio experience. With magnetic earbuds and up to 12 hours of battery life, they are ideal for everyday use.	49.99	https://cdn.dummyjson.com/product-images/mobile-accessories/beats-flex-wireless-earphones/thumbnail.webp	50	{"depth": 23.09, "width": 17.86, "height": 25.74}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1741271692174", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.24	9
109	Monopod	The Monopod is a versatile camera accessory for stable and adjustable shooting. Perfect for capturing selfies, group photos, and videos with ease.	19.99	https://cdn.dummyjson.com/product-images/mobile-accessories/monopod/thumbnail.webp	48	{"depth": 21.1, "width": 8.8, "height": 12.93}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2915346477518", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.43	9
130	Realme XT	The Realme XT is a feature-rich smartphone with a focus on camera technology. It comes equipped with advanced camera sensors, delivering high-quality photos and videos for photography enthusiasts.	349.99	https://cdn.dummyjson.com/product-images/smartphones/realme-xt/thumbnail.webp	80	{"depth": 6.5, "width": 24.98, "height": 26.73}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6151817227632", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.58	15
132	Samsung Galaxy S8	The Samsung Galaxy S8 is a premium smartphone with an Infinity Display, offering a stunning visual experience. It boasts advanced camera capabilities and cutting-edge technology.	499.99	https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s8/thumbnail.webp	0	{"depth": 15.73, "width": 23.05, "height": 26.88}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5995499013336", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.4	15
134	Vivo S1	The Vivo S1 is a stylish and mid-range smartphone offering a blend of design and performance. It features a vibrant display, capable camera system, and reliable functionality.	249.99	https://cdn.dummyjson.com/product-images/smartphones/vivo-s1/thumbnail.webp	50	{"depth": 6.78, "width": 14.06, "height": 11.79}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8575699153333", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.5	15
135	Vivo V9	The Vivo V9 is a smartphone known for its sleek design and emphasis on capturing high-quality selfies. It features a notch display, dual-camera setup, and a modern design.	299.99	https://cdn.dummyjson.com/product-images/smartphones/vivo-v9/thumbnail.webp	82	{"depth": 13.04, "width": 19.85, "height": 21.83}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4295398764784", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.6	15
128	Realme C35	The Realme C35 is a budget-friendly smartphone with a focus on providing essential features for everyday use. It offers a reliable performance and user-friendly experience.	149.99	https://cdn.dummyjson.com/product-images/smartphones/realme-c35/thumbnail.webp	48	{"depth": 29.53, "width": 25.28, "height": 8.14}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7825844344364", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.2	15
137	American Football	The American Football is a classic ball used in American football games. It is designed for throwing and catching, making it an essential piece of equipment for the sport.	19.99	https://cdn.dummyjson.com/product-images/sports-accessories/american-football/thumbnail.webp	53	{"depth": 21.96, "width": 6.88, "height": 5.82}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0984311727547", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.91	14
145	Cricket Wicket	The Cricket Wicket is a set of three stumps and two bails, forming a wicket used in the sport of cricket. Batsmen aim to protect the wicket while scoring runs.	29.99	https://cdn.dummyjson.com/product-images/sports-accessories/cricket-wicket/thumbnail.webp	25	{"depth": 22.81, "width": 15.99, "height": 15.23}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9514466946651", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.73	14
147	Football	The Football, also known as a soccer ball, is the standard ball used in the sport of football (soccer). It is designed for kicking and passing in the game.	17.99	https://cdn.dummyjson.com/product-images/sports-accessories/football/thumbnail.webp	96	{"depth": 11.71, "width": 28.93, "height": 23.01}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7605305555987", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.28	14
148	Golf Ball	The Golf Ball is a small ball used in the sport of golf. It features dimples on its surface, providing aerodynamic lift and distance when struck by a golf club.	9.99	https://cdn.dummyjson.com/product-images/sports-accessories/golf-ball/thumbnail.webp	84	{"depth": 12.47, "width": 24.89, "height": 23.39}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6940117186155", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.3	14
150	Metal Baseball Bat	The Metal Baseball Bat is a durable and lightweight baseball bat made from metal alloys. It is commonly used in baseball games for hitting and batting practice.	29.99	https://cdn.dummyjson.com/product-images/sports-accessories/metal-baseball-bat/thumbnail.webp	16	{"depth": 7.36, "width": 28.43, "height": 14.3}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7296388268295", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.66	14
152	Tennis Racket	The Tennis Racket is an essential piece of equipment used in the sport of tennis. It features a frame with strings and a grip, allowing players to hit the tennis ball.	49.99	https://cdn.dummyjson.com/product-images/sports-accessories/tennis-racket/thumbnail.webp	6	{"depth": 18.74, "width": 17.7, "height": 16.38}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5611498376196", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.03	14
49	Black Aluminium Cup	The Black Aluminium Cup is a stylish and durable cup suitable for both hot and cold beverages. Its sleek black design adds a modern touch to your drinkware collection.	5.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/black-aluminium-cup/thumbnail.webp	75	{"depth": 10.03, "width": 5.88, "height": 5.11}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5606164195748", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.46	23
160	Samsung Galaxy Tab S8 Plus Grey	The Samsung Galaxy Tab S8 Plus in Grey is a high-performance Android tablet by Samsung. With a large AMOLED display, powerful processor, and S Pen support, it's ideal for productivity and entertainment.	599.99	https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-s8-plus-grey/thumbnail.webp	62	{"depth": 26.85, "width": 6.11, "height": 25.85}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5021907981204", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.68	12
162	Blue Frock	The Blue Frock is a charming and stylish dress for various occasions. With a vibrant blue color and a comfortable design, it adds a touch of elegance to your wardrobe.	29.99	https://cdn.dummyjson.com/product-images/tops/blue-frock/thumbnail.webp	52	{"depth": 8.79, "width": 24.25, "height": 5.91}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6410441827139", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.17	24
163	Girl Summer Dress	The Girl Summer Dress is a cute and breezy dress designed for warm weather. With playful patterns and lightweight fabric, it's perfect for keeping cool and stylish during the summer.	19.99	https://cdn.dummyjson.com/product-images/tops/girl-summer-dress/thumbnail.webp	43	{"depth": 10.1, "width": 26.19, "height": 20.65}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6273976484433", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.77	24
155	Classic Sun Glasses	The Classic Sun Glasses offer a timeless design with a neutral frame and UV-protected lenses. These sunglasses are versatile and suitable for various occasions.	24.99	https://cdn.dummyjson.com/product-images/sunglasses/classic-sun-glasses/thumbnail.webp	1	{"depth": 11.07, "width": 19.87, "height": 16.73}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5771263118885", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.86	6
167	300 Touring	The 300 Touring is a stylish and comfortable sedan, known for its luxurious features and smooth performance.	28999.99	https://cdn.dummyjson.com/product-images/vehicle/300-touring/thumbnail.webp	54	{"depth": 17.28, "width": 19.2, "height": 26.17}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6337799339397", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.05	19
169	Dodge Hornet GT Plus	The Dodge Hornet GT Plus is a compact and agile hatchback, perfect for urban driving with a touch of sportiness.	24999.99	https://cdn.dummyjson.com/product-images/vehicle/dodge-hornet-gt-plus/thumbnail.webp	82	{"depth": 17.8, "width": 19.89, "height": 9.8}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8578515136594", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.65	19
171	Pacifica Touring	The Pacifica Touring is a stylish and well-equipped minivan, offering comfort and convenience for family journeys.	31999.99	https://cdn.dummyjson.com/product-images/vehicle/pacifica-touring/thumbnail.webp	53	{"depth": 18.1, "width": 7.11, "height": 15.51}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2500742117107", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.62	19
153	Volleyball	The Volleyball is a standard ball used in the sport of volleyball. It is designed for passing, setting, and spiking over the net during volleyball matches.	11.99	https://cdn.dummyjson.com/product-images/sports-accessories/volleyball/thumbnail.webp	0	{"depth": 9.94, "width": 17.01, "height": 20.05}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6348576170594", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.84	14
151	Tennis Ball	The Tennis Ball is a standard ball used in the sport of tennis. It is designed for bouncing and hitting with tennis rackets during matches or practice sessions.	6.99	https://cdn.dummyjson.com/product-images/sports-accessories/tennis-ball/thumbnail.webp	28	{"depth": 12.24, "width": 8.04, "height": 20.35}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2793132647969", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.06	14
14	Knoll Saarinen Executive Conference Chair	The Knoll Saarinen Executive Conference Chair is a modern and ergonomic chair, perfect for your office or conference room with its timeless design.	499.99	https://cdn.dummyjson.com/product-images/furniture/knoll-saarinen-executive-conference-chair/thumbnail.webp	26	{"depth": 5.62, "width": 13.81, "height": 7.5}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8919386859966", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.88	8
15	Wooden Bathroom Sink With Mirror	The Wooden Bathroom Sink with Mirror is a unique and stylish addition to your bathroom, featuring a wooden sink countertop and a matching mirror.	799.99	https://cdn.dummyjson.com/product-images/furniture/wooden-bathroom-sink-with-mirror/thumbnail.webp	7	{"depth": 28.46, "width": 7.98, "height": 8.88}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1958104402873", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.59	8
82	New DELL XPS 13 9300 Laptop	The New DELL XPS 13 9300 Laptop is a compact and powerful device, featuring a virtually borderless InfinityEdge display and high-end performance for various tasks.	1499.99	https://cdn.dummyjson.com/product-images/laptops/new-dell-xps-13-9300-laptop/thumbnail.webp	74	{"depth": 21.42, "width": 13.76, "height": 29}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5963805976904", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.67	10
53	Chopping Board	The Chopping Board is an essential kitchen accessory for food preparation. Made from durable material, it provides a safe and hygienic surface for cutting and chopping.	12.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/chopping-board/thumbnail.webp	14	{"depth": 8.51, "width": 15.6, "height": 6.93}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0085585730728", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.7	23
179	Corset With Black Skirt	The Corset With Black Skirt is a chic and versatile outfit that pairs a fashionable corset with a classic black skirt. It offers a trendy and coordinated look for various occasions.	79.99	https://cdn.dummyjson.com/product-images/womens-dresses/corset-with-black-skirt/thumbnail.webp	33	{"depth": 23.95, "width": 17.56, "height": 28.42}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9336695899390", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.52	16
181	Marni Red & Black Suit	The Marni Red & Black Suit is a sophisticated and fashion-forward suit ensemble. With a combination of red and black tones, it showcases a modern design for a bold and confident look.	179.99	https://cdn.dummyjson.com/product-images/womens-dresses/marni-red-&-black-suit/thumbnail.webp	62	{"depth": 25.48, "width": 26.02, "height": 9.93}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7479689140965", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.48	16
182	Green Crystal Earring	The Green Crystal Earring is a dazzling accessory that features a vibrant green crystal. With a classic design, it adds a touch of elegance to your ensemble, perfect for formal or special occasions.	29.99	https://cdn.dummyjson.com/product-images/womens-jewellery/green-crystal-earring/thumbnail.webp	54	{"depth": 12.52, "width": 14.61, "height": 22.92}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1680580323411", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.96	21
186	Calvin Klein Heel Shoes	Calvin Klein Heel Shoes are elegant and sophisticated, designed for formal occasions. With a classic design and high-quality materials, they complement your stylish ensemble.	79.99	https://cdn.dummyjson.com/product-images/womens-shoes/calvin-klein-heel-shoes/thumbnail.webp	93	{"depth": 20.65, "width": 29.12, "height": 20.94}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0196443645959", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.92	13
187	Golden Shoes Woman	The Golden Shoes for Women are a glamorous choice for special occasions. Featuring a golden hue and stylish design, they add a touch of luxury to your outfit.	49.99	https://cdn.dummyjson.com/product-images/womens-shoes/golden-shoes-woman/thumbnail.webp	88	{"depth": 8.8, "width": 16.38, "height": 20.06}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0365072601388", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.26	13
191	Rolex Cellini Moonphase	The Rolex Cellini Moonphase watch is a masterpiece of horology. Featuring a moon phase complication, it showcases the craftsmanship and elegance that Rolex is renowned for.	15999.99	https://cdn.dummyjson.com/product-images/womens-watches/rolex-cellini-moonphase/thumbnail.webp	52	{"depth": 25.04, "width": 12.5, "height": 20.63}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4608359670564", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.83	11
193	Watch Gold for Women	The Gold Women's Watch is a stunning accessory that combines luxury and style. Featuring a gold-plated case and a chic design, it adds a touch of glamour to any outfit.	799.99	https://cdn.dummyjson.com/product-images/womens-watches/watch-gold-for-women/thumbnail.webp	0	{"depth": 7.21, "width": 18.85, "height": 28.59}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8333241081413", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.24	11
58	Fork	The Fork is a classic utensil for various dining and serving purposes. Its durable and ergonomic design makes it a reliable choice for everyday use.	3.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/fork/thumbnail.webp	7	{"depth": 22.57, "width": 12.3, "height": 25.91}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2851192866410", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.11	23
55	Egg Slicer	The Egg Slicer is a convenient tool for slicing boiled eggs evenly. It's perfect for salads, sandwiches, and other dishes where sliced eggs are desired.	6.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/egg-slicer/thumbnail.webp	40	{"depth": 13.18, "width": 10.81, "height": 19.15}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6456249953517", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.09	23
64	Knife	The Knife is an essential kitchen tool for chopping, slicing, and dicing. Its sharp blade and ergonomic handle make it a reliable choice for food preparation.	14.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/knife/thumbnail.webp	7	{"depth": 20.5, "width": 25.19, "height": 18.52}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2258278927819", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.26	23
65	Lunch Box	The Lunch Box is a convenient and portable container for packing and carrying your meals. With compartments for different foods, it's perfect for on-the-go dining.	12.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/lunch-box/thumbnail.webp	94	{"depth": 8.24, "width": 12.45, "height": 19.08}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3287134465440", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.93	23
67	Mug Tree Stand	The Mug Tree Stand is a stylish and space-saving solution for organizing your mugs. Keep your favorite mugs easily accessible and neatly displayed in your kitchen.	15.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/mug-tree-stand/thumbnail.webp	88	{"depth": 27.29, "width": 18.99, "height": 27.14}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4136081478055", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.64	23
5	Red Nail Polish	The Red Nail Polish offers a rich and glossy red hue for vibrant and polished nails. With a quick-drying formula, it provides a salon-quality finish at home.	8.99	https://cdn.dummyjson.com/product-images/beauty/red-nail-polish/thumbnail.webp	79	{"depth": 29.84, "width": 21.63, "height": 16.48}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4063010628104", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.32	7
16	Apple	Fresh and crisp apples, perfect for snacking or incorporating into various recipes.	1.99	https://cdn.dummyjson.com/product-images/groceries/apple/thumbnail.webp	8	{"depth": 9.73, "width": 13.66, "height": 11.01}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7962803553314", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.19	2
18	Cat Food	Nutritious cat food formulated to meet the dietary needs of your feline friend.	8.99	https://cdn.dummyjson.com/product-images/groceries/cat-food/thumbnail.webp	46	{"depth": 21.86, "width": 18.08, "height": 9.26}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1483991328610", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.13	2
11	Annibale Colombo Bed	The Annibale Colombo Bed is a luxurious and elegant bed frame, crafted with high-quality materials for a comfortable and stylish bedroom.	1899.99	https://cdn.dummyjson.com/product-images/furniture/annibale-colombo-bed/thumbnail.webp	88	{"depth": 17.28, "width": 28.16, "height": 25.36}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3610757456581", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.77	8
13	Bedside Table African Cherry	The Bedside Table in African Cherry is a stylish and functional addition to your bedroom, providing convenient storage space and a touch of elegance.	299.99	https://cdn.dummyjson.com/product-images/furniture/bedside-table-african-cherry/thumbnail.webp	64	{"depth": 27.35, "width": 13.47, "height": 24.99}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6441287925979", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.87	8
69	Plate	The Plate is a classic and essential dishware item for serving meals. Its durable and stylish design makes it suitable for everyday use or special occasions.	3.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/plate/thumbnail.webp	66	{"depth": 13.15, "width": 16.46, "height": 5.39}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8084753475328", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.65	23
71	Silver Pot With Glass Cap	The Silver Pot with Glass Cap is a stylish and functional cookware item for boiling, simmering, and preparing delicious meals. Its glass cap allows you to monitor cooking progress.	39.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/silver-pot-with-glass-cap/thumbnail.webp	40	{"depth": 6.69, "width": 21.03, "height": 11.7}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9757232943842", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.22	23
73	Spice Rack	The Spice Rack is a convenient organizer for your spices and seasonings. Keep your kitchen essentials within reach and neatly arranged with this stylish spice rack.	19.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/spice-rack/thumbnail.webp	79	{"depth": 26.34, "width": 28.06, "height": 22.43}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6149284465708", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.87	23
74	Spoon	The Spoon is a versatile kitchen utensil for stirring, serving, and tasting. Its ergonomic design and durable construction make it an essential tool for every kitchen.	4.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/spoon/thumbnail.webp	59	{"depth": 27.78, "width": 8.49, "height": 26.04}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7769627934740", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.03	23
76	Wooden Rolling Pin	The Wooden Rolling Pin is a classic kitchen tool for rolling out dough for baking. Its smooth surface and sturdy handles make it easy to achieve uniform thickness.	11.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/wooden-rolling-pin/thumbnail.webp	80	{"depth": 19.55, "width": 5.92, "height": 10.87}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6934305212813", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.92	23
60	Grater Black	The Grater in Black is a handy kitchen tool for grating cheese, vegetables, and more. Its sleek design and sharp blades make food preparation efficient and easy.	10.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/grater-black/thumbnail.webp	84	{"depth": 24.64, "width": 6.32, "height": 23.11}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2542647841284", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.21	23
43	Decoration Swing	The Decoration Swing is a charming addition to your home decor. Crafted with intricate details, it adds a touch of elegance and whimsy to any room.	59.99	https://cdn.dummyjson.com/product-images/home-decoration/decoration-swing/thumbnail.webp	47	{"depth": 26.05, "width": 23.84, "height": 15.19}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9646971048759", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.16	4
45	House Showpiece Plant	The House Showpiece Plant is an artificial plant that brings a touch of nature to your home without the need for maintenance. It adds greenery and style to any space.	39.99	https://cdn.dummyjson.com/product-images/home-decoration/house-showpiece-plant/thumbnail.webp	28	{"depth": 17.25, "width": 8.55, "height": 14.62}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8433795204995", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.67	4
47	Table Lamp	The Table Lamp is a functional and decorative lighting solution for your living space. With a modern design, it provides both ambient and task lighting, enhancing the atmosphere.	49.99	https://cdn.dummyjson.com/product-images/home-decoration/table-lamp/thumbnail.webp	9	{"depth": 5.65, "width": 8.98, "height": 13.41}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8806138916048", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.55	4
3	Powder Canister	The Powder Canister is a finely milled setting powder designed to set makeup and control shine. With a lightweight and translucent formula, it provides a smooth and matte finish.	14.99	https://cdn.dummyjson.com/product-images/beauty/powder-canister/thumbnail.webp	89	{"depth": 20.59, "width": 29.27, "height": 27.93}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8418883906837", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.64	7
1	Essence Mascara Lash Princess	The Essence Mascara Lash Princess is a popular mascara known for its volumizing and lengthening effects. Achieve dramatic lashes with this long-lasting and cruelty-free formula.	9.99	https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp	99	{"depth": 22.99, "width": 15.14, "height": 13.08}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5784719087687", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.56	7
33	Mulberry	Sweet and juicy mulberries, perfect for snacking or adding to desserts and cereals.	4.99	https://cdn.dummyjson.com/product-images/groceries/mulberry/thumbnail.webp	99	{"depth": 6.31, "width": 12.8, "height": 18.54}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2206629068605", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.95	2
56	Electric Stove	The Electric Stove provides a portable and efficient cooking solution. Ideal for small kitchens or as an additional cooking surface for various culinary needs.	49.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/electric-stove/thumbnail.webp	21	{"depth": 27.49, "width": 24.17, "height": 22.55}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7534096777716", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.11	23
57	Fine Mesh Strainer	The Fine Mesh Strainer is a versatile tool for straining liquids and sifting dry ingredients. Its fine mesh ensures efficient filtering for smooth cooking and baking.	9.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/fine-mesh-strainer/thumbnail.webp	85	{"depth": 15.92, "width": 18.02, "height": 13.23}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8181672477425", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.04	23
59	Glass	The Glass is a versatile and elegant drinking vessel suitable for a variety of beverages. Its clear design allows you to enjoy the colors and textures of your drinks.	4.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/glass/thumbnail.webp	46	{"depth": 26.97, "width": 20.23, "height": 24.56}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4900880403720", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.02	23
61	Hand Blender	The Hand Blender is a versatile kitchen appliance for blending, pureeing, and mixing. Its compact design and powerful motor make it a convenient tool for various recipes.	34.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/hand-blender/thumbnail.webp	84	{"depth": 24.27, "width": 27.31, "height": 21}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1980575898457", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.86	23
63	Kitchen Sieve	The Kitchen Sieve is a versatile tool for sifting and straining dry and wet ingredients. Its fine mesh design ensures smooth results in your cooking and baking.	7.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/kitchen-sieve/thumbnail.webp	68	{"depth": 7.86, "width": 20.68, "height": 6.5}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7119606190291", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.09	23
66	Microwave Oven	The Microwave Oven is a versatile kitchen appliance for quick and efficient cooking, reheating, and defrosting. Its compact size makes it suitable for various kitchen setups.	89.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/microwave-oven/thumbnail.webp	59	{"depth": 13.05, "width": 16.31, "height": 27.45}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7578271198951", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.82	23
68	Pan	The Pan is a versatile and essential cookware item for frying, sautéing, and cooking various dishes. Its non-stick coating ensures easy food release and cleanup.	24.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/pan/thumbnail.webp	90	{"depth": 25.75, "width": 17.14, "height": 21.7}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5159803862015", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.79	23
54	Citrus Squeezer Yellow	The Citrus Squeezer in Yellow is a handy tool for extracting juice from citrus fruits. Its vibrant color adds a cheerful touch to your kitchen gadgets.	8.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/citrus-squeezer-yellow/thumbnail.webp	22	{"depth": 16.29, "width": 17.16, "height": 26.8}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2231952604189", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.63	23
70	Red Tongs	The Red Tongs are versatile kitchen tongs suitable for various cooking and serving tasks. Their vibrant color adds a pop of excitement to your kitchen utensils.	6.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/red-tongs/thumbnail.webp	82	{"depth": 17, "width": 22.86, "height": 26.2}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1919888449594", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.42	23
105	Apple MagSafe Battery Pack	The Apple MagSafe Battery Pack is a portable and convenient way to add extra battery life to your MagSafe-compatible iPhone. Attach it magnetically for a secure connection.	99.99	https://cdn.dummyjson.com/product-images/mobile-accessories/apple-magsafe-battery-pack/thumbnail.webp	1	{"depth": 19.67, "width": 15.4, "height": 11.89}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5157424897794", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.62	9
103	Apple HomePod Mini Cosmic Grey	The Apple HomePod Mini in Cosmic Grey is a compact smart speaker that delivers impressive audio and integrates seamlessly with the Apple ecosystem for a smart home experience.	99.99	https://cdn.dummyjson.com/product-images/mobile-accessories/apple-homepod-mini-cosmic-grey/thumbnail.webp	27	{"depth": 19.81, "width": 16.02, "height": 29.2}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6135642608024", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.62	9
104	Apple iPhone Charger	The Apple iPhone Charger is a high-quality charger designed for fast and efficient charging of your iPhone. Ensure your device stays powered up and ready to go.	19.99	https://cdn.dummyjson.com/product-images/mobile-accessories/apple-iphone-charger/thumbnail.webp	31	{"depth": 5.95, "width": 13.63, "height": 26.25}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0879776541417", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.15	9
108	iPhone 12 Silicone Case with MagSafe Plum	The iPhone 12 Silicone Case with MagSafe in Plum is a stylish and protective case designed for the iPhone 12. It features MagSafe technology for easy attachment of accessories.	29.99	https://cdn.dummyjson.com/product-images/mobile-accessories/iphone-12-silicone-case-with-magsafe-plum/thumbnail.webp	69	{"depth": 23.52, "width": 12.49, "height": 11.29}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8156838251449", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.62	9
7	Chanel Coco Noir Eau De	Coco Noir by Chanel is an elegant and mysterious fragrance, featuring notes of grapefruit, rose, and sandalwood. Perfect for evening occasions.	129.99	https://cdn.dummyjson.com/product-images/fragrances/chanel-coco-noir-eau-de/thumbnail.webp	58	{"depth": 25.98, "width": 24.5, "height": 25.7}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4091737746820", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.26	20
83	Blue & Black Check Shirt	The Blue & Black Check Shirt is a stylish and comfortable men's shirt featuring a classic check pattern. Made from high-quality fabric, it's suitable for both casual and semi-formal occasions.	29.99	https://cdn.dummyjson.com/product-images/mens-shirts/blue-&-black-check-shirt/thumbnail.webp	38	{"depth": 28.61, "width": 27.49, "height": 23.73}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7148674604957", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.64	18
85	Man Plaid Shirt	The Man Plaid Shirt is a timeless and versatile men's shirt with a classic plaid pattern. Its comfortable fit and casual style make it a wardrobe essential for various occasions.	34.99	https://cdn.dummyjson.com/product-images/mens-shirts/man-plaid-shirt/thumbnail.webp	82	{"depth": 10.85, "width": 9.34, "height": 5.97}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2821496314023", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.46	18
87	Men Check Shirt	The Men Check Shirt is a classic and versatile shirt featuring a stylish check pattern. Suitable for various occasions, it adds a smart and polished touch to your wardrobe.	27.99	https://cdn.dummyjson.com/product-images/mens-shirts/men-check-shirt/thumbnail.webp	95	{"depth": 27.33, "width": 23.48, "height": 7.03}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9680331363394", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.72	18
94	Longines Master Collection	The Longines Master Collection is an elegant and refined watch known for its precision and craftsmanship. With a timeless design, it's a symbol of luxury and sophistication.	1499.99	https://cdn.dummyjson.com/product-images/mens-watches/longines-master-collection/thumbnail.webp	100	{"depth": 20.32, "width": 15.39, "height": 10.06}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5984080925625", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.87	17
97	Rolex Datejust	The Rolex Datejust is an iconic and versatile timepiece with a date window. Known for its timeless design and reliability, it's a symbol of Rolex's watchmaking excellence.	10999.99	https://cdn.dummyjson.com/product-images/mens-watches/rolex-datejust/thumbnail.webp	86	{"depth": 27.04, "width": 23.11, "height": 19.97}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8893788734644", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.66	17
90	Puma Future Rider Trainers	The Puma Future Rider Trainers offer a blend of retro style and modern comfort. Perfect for casual wear, these trainers provide a fashionable and comfortable option for everyday use.	89.99	https://cdn.dummyjson.com/product-images/mens-shoes/puma-future-rider-trainers/thumbnail.webp	90	{"depth": 23.13, "width": 17.45, "height": 15.58}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9715091831404", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.9	1
80	Huawei Matebook X Pro	The Huawei Matebook X Pro is a slim and stylish laptop with a high-resolution touchscreen display, offering a premium experience for users on the go.	1399.99	https://cdn.dummyjson.com/product-images/laptops/huawei-matebook-x-pro/thumbnail.webp	75	{"depth": 17.26, "width": 18.21, "height": 22.83}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0592296671061", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.98	10
81	Lenovo Yoga 920	The Lenovo Yoga 920 is a 2-in-1 convertible laptop with a flexible hinge, allowing you to use it as a laptop or tablet, offering versatility and portability.	1099.99	https://cdn.dummyjson.com/product-images/laptops/lenovo-yoga-920/thumbnail.webp	40	{"depth": 17.39, "width": 20.84, "height": 22.68}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5506742916764", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.86	10
101	Apple AirPods Max Silver	The Apple AirPods Max in Silver are premium over-ear headphones with high-fidelity audio, adaptive EQ, and active noise cancellation. Experience immersive sound in style.	549.99	https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods-max-silver/thumbnail.webp	59	{"depth": 27.54, "width": 24.88, "height": 14.9}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4062176053732", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.47	9
119	Olay Ultra Moisture Shea Butter Body Wash	Olay Ultra Moisture Shea Butter Body Wash is a luxurious body wash that hydrates and nourishes your skin with the moisturizing power of shea butter. Enjoy a rich lather and silky-smooth skin.	12.99	https://cdn.dummyjson.com/product-images/skin-care/olay-ultra-moisture-shea-butter-body-wash/thumbnail.webp	34	{"depth": 11.89, "width": 25.23, "height": 28.33}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6532659691643", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.51	22
122	iPhone 6	The iPhone 6 is a stylish and capable smartphone with a larger display and improved performance. It introduced new features and design elements, making it a popular choice in its time.	299.99	https://cdn.dummyjson.com/product-images/smartphones/iphone-6/thumbnail.webp	60	{"depth": 9.67, "width": 11, "height": 9.1}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9922357685013", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.41	15
125	Oppo A57	The Oppo A57 is a mid-range smartphone known for its sleek design and capable features. It offers a balance of performance and affordability, making it a popular choice.	249.99	https://cdn.dummyjson.com/product-images/smartphones/oppo-a57/thumbnail.webp	19	{"depth": 23.68, "width": 7.2, "height": 10.74}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0651223722522", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.94	15
129	Realme X	The Realme X is a mid-range smartphone known for its sleek design and impressive display. It offers a good balance of performance and camera capabilities for users seeking a quality device.	299.99	https://cdn.dummyjson.com/product-images/smartphones/realme-x/thumbnail.webp	12	{"depth": 12.75, "width": 25.59, "height": 21.42}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4948452391831", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.7	15
113	Generic Motorcycle	The Generic Motorcycle is a versatile and reliable bike suitable for various riding preferences. With a balanced design, it provides a comfortable and efficient riding experience.	3999.99	https://cdn.dummyjson.com/product-images/motorcycle/generic-motorcycle/thumbnail.webp	34	{"depth": 17.87, "width": 26.23, "height": 14.04}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2304118422941", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.91	3
115	MotoGP CI.H1	The MotoGP CI.H1 is a high-performance motorcycle inspired by MotoGP racing technology. It offers cutting-edge features and precision engineering for an exhilarating riding experience.	14999.99	https://cdn.dummyjson.com/product-images/motorcycle/motogp-ci.h1/thumbnail.webp	10	{"depth": 12.05, "width": 19.33, "height": 17.31}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1635178066049", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.97	3
106	Apple Watch Series 4 Gold	The Apple Watch Series 4 in Gold is a stylish and advanced smartwatch with features like heart rate monitoring, fitness tracking, and a beautiful Retina display.	349.99	https://cdn.dummyjson.com/product-images/mobile-accessories/apple-watch-series-4-gold/thumbnail.webp	33	{"depth": 7.11, "width": 27.69, "height": 28.03}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3921248718888", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.74	9
111	Selfie Stick Monopod	The Selfie Stick Monopod is a extendable and foldable device for capturing the perfect selfie or group photo. Compatible with smartphones and cameras.	12.99	https://cdn.dummyjson.com/product-images/mobile-accessories/selfie-stick-monopod/thumbnail.webp	11	{"depth": 21.39, "width": 24.76, "height": 26.38}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7063982050226", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.88	9
136	Vivo X21	The Vivo X21 is a premium smartphone with a focus on cutting-edge technology. It features an in-display fingerprint sensor, a high-resolution display, and advanced camera capabilities.	499.99	https://cdn.dummyjson.com/product-images/smartphones/vivo-x21/thumbnail.webp	7	{"depth": 27.88, "width": 22.49, "height": 21.62}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9944308291810", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.26	15
133	Samsung Galaxy S10	The Samsung Galaxy S10 is a flagship device featuring a dynamic AMOLED display, versatile camera system, and powerful performance. It represents innovation and excellence in smartphone technology.	699.99	https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s10/thumbnail.webp	19	{"depth": 27.02, "width": 27.41, "height": 15.26}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4676898229465", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.06	15
154	Black Sun Glasses	The Black Sun Glasses are a classic and stylish choice, featuring a sleek black frame and tinted lenses. They provide both UV protection and a fashionable look.	29.99	https://cdn.dummyjson.com/product-images/sunglasses/black-sun-glasses/thumbnail.webp	60	{"depth": 10.11, "width": 18.51, "height": 15.69}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1045032983803", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.41	6
138	Baseball Ball	The Baseball Ball is a standard baseball used in baseball games. It features a durable leather cover and is designed for pitching, hitting, and fielding in the game of baseball.	8.99	https://cdn.dummyjson.com/product-images/sports-accessories/baseball-ball/thumbnail.webp	100	{"depth": 15.89, "width": 14.42, "height": 22.65}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8981184448425", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.57	14
140	Basketball	The Basketball is a standard ball used in basketball games. It is designed for dribbling, shooting, and passing in the game of basketball, suitable for both indoor and outdoor play.	14.99	https://cdn.dummyjson.com/product-images/sports-accessories/basketball/thumbnail.webp	75	{"depth": 18.75, "width": 27.86, "height": 10.64}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3219724919696", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.66	14
161	Samsung Galaxy Tab White	The Samsung Galaxy Tab in White is a sleek and versatile Android tablet. With a vibrant display, long-lasting battery, and a range of features, it offers a great user experience for various tasks.	349.99	https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-white/thumbnail.webp	92	{"depth": 11.82, "width": 15.05, "height": 5.37}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3477850755498", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.72	12
178	Corset Leather With Skirt	The Corset Leather With Skirt is a bold and edgy ensemble that combines a stylish corset with a matching skirt. Ideal for fashion-forward individuals, it makes a statement at any event.	89.99	https://cdn.dummyjson.com/product-images/womens-dresses/corset-leather-with-skirt/thumbnail.webp	30	{"depth": 11.62, "width": 6.01, "height": 12.6}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2931500162745", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.05	16
180	Dress Pea	The Dress Pea is a stylish and comfortable dress with a pea pattern. Perfect for casual outings, it adds a playful and fun element to your wardrobe, making it a great choice for day-to-day wear.	49.99	https://cdn.dummyjson.com/product-images/womens-dresses/dress-pea/thumbnail.webp	6	{"depth": 12.58, "width": 28.51, "height": 20.99}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8142375980193", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.88	16
164	Gray Dress	The Gray Dress is a versatile and chic option for various occasions. With a neutral gray color, it can be dressed up or down, making it a wardrobe staple for any fashion-forward individual.	34.99	https://cdn.dummyjson.com/product-images/tops/gray-dress/thumbnail.webp	55	{"depth": 18.55, "width": 11.91, "height": 25.72}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5201099489825", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.72	24
166	Tartan Dress	The Tartan Dress features a classic tartan pattern, bringing a timeless and sophisticated touch to your wardrobe. Perfect for fall and winter, it adds a hint of traditional charm.	39.99	https://cdn.dummyjson.com/product-images/tops/tartan-dress/thumbnail.webp	73	{"depth": 12.67, "width": 23.14, "height": 12.44}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3383823083995", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.05	24
172	Blue Women's Handbag	The Blue Women's Handbag is a stylish and spacious accessory for everyday use. With a vibrant blue color and multiple compartments, it combines fashion and functionality.	49.99	https://cdn.dummyjson.com/product-images/womens-bags/blue-women's-handbag/thumbnail.webp	76	{"depth": 25.69, "width": 14.12, "height": 11.89}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0558998280008", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.92	5
183	Green Oval Earring	The Green Oval Earring is a stylish and versatile accessory with a unique oval shape. Whether for casual or dressy occasions, its green hue and contemporary design make it a standout piece.	24.99	https://cdn.dummyjson.com/product-images/womens-jewellery/green-oval-earring/thumbnail.webp	73	{"depth": 5.72, "width": 8.48, "height": 6.24}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4782555577213", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.57	21
185	Black & Brown Slipper	The Black & Brown Slipper is a comfortable and stylish choice for casual wear. Featuring a blend of black and brown colors, it adds a touch of sophistication to your relaxation.	19.99	https://cdn.dummyjson.com/product-images/womens-shoes/black-&-brown-slipper/thumbnail.webp	3	{"depth": 17, "width": 21.35, "height": 26.21}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5732146194724", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.53	13
168	Charger SXT RWD	The Charger SXT RWD is a powerful and sporty rear-wheel-drive sedan, offering a blend of performance and practicality.	32999.99	https://cdn.dummyjson.com/product-images/vehicle/charger-sxt-rwd/thumbnail.webp	57	{"depth": 8.18, "width": 16.77, "height": 23.03}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0376498933302", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.58	19
170	Durango SXT RWD	The Durango SXT RWD is a spacious and versatile SUV, known for its strong performance and family-friendly features.	36999.99	https://cdn.dummyjson.com/product-images/vehicle/durango-sxt-rwd/thumbnail.webp	95	{"depth": 24.36, "width": 19.02, "height": 29.52}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7539220768239", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.07	19
159	iPad Mini 2021 Starlight	The iPad Mini 2021 in Starlight is a compact and powerful tablet from Apple. Featuring a stunning Retina display, powerful A-series chip, and a sleek design, it offers a premium tablet experience.	499.99	https://cdn.dummyjson.com/product-images/tablets/ipad-mini-2021-starlight/thumbnail.webp	47	{"depth": 29.62, "width": 17.03, "height": 5.34}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6267995330420", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.18	12
84	Gigabyte Aorus Men Tshirt	The Gigabyte Aorus Men Tshirt is a cool and casual shirt for gaming enthusiasts. With the Aorus logo and sleek design, it's perfect for expressing your gaming style.	24.99	https://cdn.dummyjson.com/product-images/mens-shirts/gigabyte-aorus-men-tshirt/thumbnail.webp	90	{"depth": 13.27, "width": 22.31, "height": 26.47}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1654388837068", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.18	18
174	Prada Women Bag	The Prada Women Bag is an iconic designer bag that exudes elegance and luxury. Crafted with precision and featuring the Prada logo, it's a statement piece for fashion enthusiasts.	599.99	https://cdn.dummyjson.com/product-images/womens-bags/prada-women-bag/thumbnail.webp	75	{"depth": 13.41, "width": 21.84, "height": 22.19}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9614237439330", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.71	5
127	Oppo K1	The Oppo K1 series offers a range of smartphones with various features and specifications. Known for their stylish design and reliable performance, the Oppo K1 series caters to diverse user preferences.	299.99	https://cdn.dummyjson.com/product-images/smartphones/oppo-k1/thumbnail.webp	55	{"depth": 16.6, "width": 13.89, "height": 10.63}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3106827888743", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.25	15
131	Samsung Galaxy S7	The Samsung Galaxy S7 is a flagship smartphone known for its sleek design and advanced features. It features a high-resolution display, powerful camera, and robust performance.	299.99	https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s7/thumbnail.webp	67	{"depth": 5.63, "width": 13.55, "height": 24.24}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7557912146622", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.3	15
149	Iron Golf	The Iron Golf is a type of golf club designed for various golf shots. It features a solid metal head and is used for approach shots, chipping, and other golfing techniques.	49.99	https://cdn.dummyjson.com/product-images/sports-accessories/iron-golf/thumbnail.webp	90	{"depth": 5.91, "width": 10.15, "height": 19.55}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4196059523236", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.41	14
77	Yellow Peeler	The Yellow Peeler is a handy tool for peeling fruits and vegetables with ease. Its bright yellow color adds a cheerful touch to your kitchen gadgets.	5.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/yellow-peeler/thumbnail.webp	35	{"depth": 17.93, "width": 9.7, "height": 6.43}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8946155386929", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.24	23
102	Apple Airpower Wireless Charger	The Apple AirPower Wireless Charger provides a convenient way to charge your compatible Apple devices wirelessly. Simply place your devices on the charging mat for effortless charging.	79.99	https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpower-wireless-charger/thumbnail.webp	1	{"depth": 10.98, "width": 25.25, "height": 25.44}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3323662242939", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.68	9
175	White Faux Leather Backpack	The White Faux Leather Backpack is a trendy and practical backpack for the modern woman. With a sleek white design and ample storage space, it's perfect for both casual and on-the-go styles.	39.99	https://cdn.dummyjson.com/product-images/womens-bags/white-faux-leather-backpack/thumbnail.webp	39	{"depth": 28.91, "width": 14.31, "height": 23.29}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8983558170212", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.36	5
91	Sports Sneakers Off White & Red	The Sports Sneakers in Off White and Red combine style and functionality, making them a fashionable choice for sports enthusiasts. The red and off-white color combination adds a bold and energetic touch.	119.99	https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-&-red/thumbnail.webp	17	{"depth": 12.84, "width": 14.37, "height": 23.44}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6740319943645", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.77	1
92	Sports Sneakers Off White Red	Another variant of the Sports Sneakers in Off White Red, featuring a unique design. These sneakers offer style and comfort for casual occasions.	109.99	https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-red/thumbnail.webp	62	{"depth": 28.5, "width": 21.43, "height": 9.86}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "0430266023617", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.69	1
19	Chicken Meat	Fresh and tender chicken meat, suitable for various culinary preparations.	9.99	https://cdn.dummyjson.com/product-images/groceries/chicken-meat/thumbnail.webp	97	{"depth": 16.01, "width": 11.03, "height": 22.11}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8829514594521", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.19	2
21	Cucumber	Crisp and hydrating cucumbers, ideal for salads, snacks, or as a refreshing side.	1.49	https://cdn.dummyjson.com/product-images/groceries/cucumber/thumbnail.webp	84	{"depth": 21.34, "width": 12.8, "height": 28.38}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5300066378225", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.07	2
188	Pampi Shoes	Pampi Shoes offer a blend of comfort and style for everyday use. With a versatile design, they are suitable for various casual occasions, providing a trendy and relaxed look.	29.99	https://cdn.dummyjson.com/product-images/womens-shoes/pampi-shoes/thumbnail.webp	49	{"depth": 16.12, "width": 29.43, "height": 22.65}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9686058230535", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.3	13
190	IWC Ingenieur Automatic Steel	The IWC Ingenieur Automatic Steel watch is a durable and sophisticated timepiece. With a stainless steel case and automatic movement, it combines precision and style for watch enthusiasts.	4999.99	https://cdn.dummyjson.com/product-images/womens-watches/iwc-ingenieur-automatic-steel/thumbnail.webp	90	{"depth": 6.09, "width": 24.77, "height": 24.66}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7438522857639", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.93	11
22	Dog Food	Specially formulated dog food designed to provide essential nutrients for your canine companion.	10.99	https://cdn.dummyjson.com/product-images/groceries/dog-food/thumbnail.webp	71	{"depth": 9.29, "width": 16.93, "height": 27.15}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5906686116469", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.55	2
24	Fish Steak	Quality fish steak, suitable for grilling, baking, or pan-searing.	14.99	https://cdn.dummyjson.com/product-images/groceries/fish-steak/thumbnail.webp	74	{"depth": 11.27, "width": 14.95, "height": 26.31}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "9595036192098", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.78	2
25	Green Bell Pepper	Fresh and vibrant green bell pepper, perfect for adding color and flavor to your dishes.	1.29	https://cdn.dummyjson.com/product-images/groceries/green-bell-pepper/thumbnail.webp	33	{"depth": 14.44, "width": 15.33, "height": 26.65}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2365227493323", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.25	2
27	Honey Jar	Pure and natural honey in a convenient jar, perfect for sweetening beverages or drizzling over food.	6.99	https://cdn.dummyjson.com/product-images/groceries/honey-jar/thumbnail.webp	34	{"depth": 17.74, "width": 9.28, "height": 21.72}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "6354306346329", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.97	2
157	Party Glasses	The Party Glasses are designed to add flair to your party outfit. With unique shapes or colorful frames, they're perfect for adding a playful touch to your look during celebrations.	19.99	https://cdn.dummyjson.com/product-images/sunglasses/party-glasses/thumbnail.webp	86	{"depth": 27.53, "width": 19.59, "height": 22.06}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8806276971112", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	2.79	6
158	Sunglasses	The Sunglasses offer a classic and simple design with a focus on functionality. These sunglasses provide essential UV protection while maintaining a timeless look.	22.99	https://cdn.dummyjson.com/product-images/sunglasses/sunglasses/thumbnail.webp	27	{"depth": 10.31, "width": 16.15, "height": 24.59}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "8850931201716", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.02	6
79	Asus Zenbook Pro Dual Screen Laptop	The Asus Zenbook Pro Dual Screen Laptop is a high-performance device with dual screens, providing productivity and versatility for creative professionals.	1799.99	https://cdn.dummyjson.com/product-images/laptops/asus-zenbook-pro-dual-screen-laptop/thumbnail.webp	45	{"depth": 10.89, "width": 16.6, "height": 11.49}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "7392988535158", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.95	10
110	Selfie Lamp with iPhone	The Selfie Lamp with iPhone is a portable and adjustable LED light designed to enhance your selfies and video calls. Attach it to your iPhone for well-lit photos.	14.99	https://cdn.dummyjson.com/product-images/mobile-accessories/selfie-lamp-with-iphone/thumbnail.webp	58	{"depth": 22.83, "width": 5.26, "height": 13.84}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4372781189895", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.55	9
112	TV Studio Camera Pedestal	The TV Studio Camera Pedestal is a professional-grade camera support system for smooth and precise camera movements in a studio setting. Ideal for broadcast and production.	499.99	https://cdn.dummyjson.com/product-images/mobile-accessories/tv-studio-camera-pedestal/thumbnail.webp	15	{"depth": 6.81, "width": 29.84, "height": 11.01}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1488782082307", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.78	9
189	Red Shoes	The Red Shoes make a bold statement with their vibrant red color. Whether for a party or a casual outing, these shoes add a pop of color and style to your wardrobe.	34.99	https://cdn.dummyjson.com/product-images/womens-shoes/red-shoes/thumbnail.webp	7	{"depth": 22.63, "width": 15.21, "height": 11.62}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5817762883655", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.25	13
139	Baseball Glove	The Baseball Glove is a protective glove worn by baseball players. It is designed to catch and field the baseball, providing players with comfort and control during the game.	24.99	https://cdn.dummyjson.com/product-images/sports-accessories/baseball-glove/thumbnail.webp	22	{"depth": 5.85, "width": 23.84, "height": 11.12}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1607433635330", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	3.96	14
50	Black Whisk	The Black Whisk is a kitchen essential for whisking and beating ingredients. Its ergonomic handle and sleek design make it a practical and stylish tool.	9.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/black-whisk/thumbnail.webp	73	{"depth": 20.64, "width": 13.03, "height": 5.99}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3112495795209", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.9	23
51	Boxed Blender	The Boxed Blender is a powerful and compact blender perfect for smoothies, shakes, and more. Its convenient design and multiple functions make it a versatile kitchen appliance.	39.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/boxed-blender/thumbnail.webp	9	{"depth": 17.59, "width": 9.05, "height": 19.45}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4823087836817", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.56	23
10	Gucci Bloom Eau de	Gucci Bloom by Gucci is a floral and captivating fragrance, with notes of tuberose, jasmine, and Rangoon creeper. It's a modern and romantic scent.	79.99	https://cdn.dummyjson.com/product-images/fragrances/gucci-bloom-eau-de/thumbnail.webp	91	{"depth": 11.2, "width": 20.92, "height": 21.68}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3170832177880", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	2.74	20
6	Calvin Klein CK One	CK One by Calvin Klein is a classic unisex fragrance, known for its fresh and clean scent. It's a versatile fragrance suitable for everyday wear.	49.99	https://cdn.dummyjson.com/product-images/fragrances/calvin-klein-ck-one/thumbnail.webp	29	{"depth": 20.72, "width": 29.36, "height": 27.76}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2451534060749", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.37	20
9	Dolce Shine Eau de	Dolce Shine by Dolce & Gabbana is a vibrant and fruity fragrance, featuring notes of mango, jasmine, and blonde woods. It's a joyful and youthful scent.	69.99	https://cdn.dummyjson.com/product-images/fragrances/dolce-shine-eau-de/thumbnail.webp	4	{"depth": 18.3, "width": 27.28, "height": 29.88}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "3023868210708", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.96	20
72	Slotted Turner	The Slotted Turner is a kitchen utensil designed for flipping and turning food items. Its slotted design allows excess liquid to drain, making it ideal for frying and sautéing.	8.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/slotted-turner/thumbnail.webp	88	{"depth": 14.76, "width": 14.41, "height": 27.15}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "4396291569672", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	3.4	23
75	Tray	The Tray is a functional and decorative item for serving snacks, appetizers, or drinks. Its stylish design makes it a versatile accessory for entertaining guests.	16.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/tray/thumbnail.webp	71	{"depth": 9.72, "width": 12.7, "height": 7.52}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "5239514403214", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.62	23
52	Carbon Steel Wok	The Carbon Steel Wok is a versatile cooking pan suitable for stir-frying, sautéing, and deep frying. Its sturdy construction ensures even heat distribution for delicious meals.	29.99	https://cdn.dummyjson.com/product-images/kitchen-accessories/carbon-steel-wok/thumbnail.webp	40	{"depth": 10.11, "width": 27.69, "height": 7.54}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1810862118199", "createdAt": "2025-04-30T09:41:02.053Z", "updatedAt": "2025-04-30T09:41:02.053Z"}	4.05	23
192	Rolex Datejust Women	The Rolex Datejust Women's watch is an iconic timepiece designed for women. With a timeless design and a date complication, it offers both elegance and functionality.	10999.99	https://cdn.dummyjson.com/product-images/womens-watches/rolex-datejust-women/thumbnail.webp	4	{"depth": 28.95, "width": 23.23, "height": 7.19}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "1265605585958", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4	11
194	Women's Wrist Watch	The Women's Wrist Watch is a versatile and fashionable timepiece for everyday wear. With a comfortable strap and a simple yet elegant design, it complements various styles.	129.99	https://cdn.dummyjson.com/product-images/womens-watches/women's-wrist-watch/thumbnail.webp	12	{"depth": 21.61, "width": 26.1, "height": 22.03}	{"qrCode": "https://cdn.dummyjson.com/public/qr-code.png", "barcode": "2093537854573", "createdAt": "2025-04-30T09:41:02.054Z", "updatedAt": "2025-04-30T09:41:02.054Z"}	4.5	11
\.


--
-- TOC entry 4984 (class 0 OID 18560)
-- Dependencies: 229
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, email, password_hash, first_name, last_name, phone, is_verified, role, last_login_at, created_at, updated_at) FROM stdin;
2	shabani	shabani@gmail.com	$2b$12$AChX3vcSA8Ne4Y7Q38iZJehGikJ/HJsAm4QXx1C5/Em65jyfh/wMa	محمد	شعبانی	09367422246	f	user	2026-02-23 18:52:51.235+03:30	2026-02-22 18:04:07.83+03:30	2026-02-23 18:52:23.22+03:30
1	warshade	emeil.seyyed.arm@gmail.com	$2b$10$mCcbw1Us78FWSXIrUnuaLu0MBS9gpeymmVorSLpWSLSR1u//6ahKS	ali	hosseini	09331577818	t	admin	2026-11-15 11:08:59.292+03:30	2026-02-21 18:38:00.591219+03:30	2026-02-21 18:38:00.591219+03:30
7	asdawsadaw	emeil.seyyed.aasdrm@gmail.com	$2b$10$QULsZJLBpBy3itaeoatY9O5mEMosNtxdE8sPs306zI7LMtWC03xqS	سید علی	حسینی	\N	f	user	\N	2026-06-13 14:29:57.534+03:30	2026-06-13 14:29:57.534+03:30
5	asd	waeaea@gmail.com	$2b$10$ZTrJaiYI.LruSimoxQ9EYuJ9jlm8L4DF2HQJ4bHGMoXYgDkbuJWDO	test	sad	\N	f	user	\N	2026-06-02 12:40:02.403+03:30	2026-06-02 12:40:02.403+03:30
3	sohrabi	sohrab@gmail.com	$2b$10$aJirOIyGJNZ3WAildbZmPugXxgqLtcIaA2d2XIBE/F9sRbUs2HYye	سهراب	سپهری	\N	f	user	2026-04-22 14:45:09.149+03:30	2026-04-22 14:44:44.884+03:30	2026-04-22 14:44:44.884+03:30
4	panahis	panahis@gmail.com	$2b$10$6Z8k5wyY3Psk8ZB3wkSmaOLwXO2YoA/rR6B04bdTVhUqhRUs5LiEu	محمدرضا	پناهی	\N	f	user	\N	2026-04-22 15:43:02.745+03:30	2026-04-22 15:43:02.745+03:30
6	asdsaasd	emeasdil.seyyed.arm@gmail.com	$2b$10$SQbZOjfZ3aXVZR6yQgLII.W.8w4EQGeeXT/Hral1yLqqLlJyl7646	سید علی	حسینی	\N	f	user	\N	2026-06-13 14:09:33.475+03:30	2026-06-13 14:09:33.475+03:30
\.


--
-- TOC entry 5000 (class 0 OID 0)
-- Dependencies: 230
-- Name: addresses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.addresses_id_seq', 9, true);


--
-- TOC entry 5001 (class 0 OID 0)
-- Dependencies: 220
-- Name: discounts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.discounts_id_seq', 13, true);


--
-- TOC entry 5002 (class 0 OID 0)
-- Dependencies: 222
-- Name: productcategories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.productcategories_id_seq', 24, true);


--
-- TOC entry 5003 (class 0 OID 0)
-- Dependencies: 224
-- Name: productcomments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.productcomments_id_seq', 584, true);


--
-- TOC entry 5004 (class 0 OID 0)
-- Dependencies: 226
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 194, true);


--
-- TOC entry 5005 (class 0 OID 0)
-- Dependencies: 228
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 7, true);


--
-- TOC entry 4799 (class 2606 OID 18498)
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 4820 (class 2606 OID 18600)
-- Name: addresses addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.addresses
    ADD CONSTRAINT addresses_pkey PRIMARY KEY (id);


--
-- TOC entry 4801 (class 2606 OID 18514)
-- Name: discounts discounts_discount_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discounts
    ADD CONSTRAINT discounts_discount_pkey PRIMARY KEY (id);


--
-- TOC entry 4806 (class 2606 OID 18524)
-- Name: productcategories productcategories_category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productcategories
    ADD CONSTRAINT productcategories_category_pkey PRIMARY KEY (id);


--
-- TOC entry 4810 (class 2606 OID 18540)
-- Name: productcomments productcomment_review_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productcomments
    ADD CONSTRAINT productcomment_review_pkey PRIMARY KEY (id);


--
-- TOC entry 4814 (class 2606 OID 18558)
-- Name: products products_product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_product_pkey PRIMARY KEY (id);


--
-- TOC entry 4817 (class 2606 OID 18578)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4821 (class 1259 OID 18610)
-- Name: addresses_user_id_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX addresses_user_id_idx ON public.addresses USING btree (user_id);


--
-- TOC entry 4802 (class 1259 OID 18601)
-- Name: discounts_discount_product_id_fb618410; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX discounts_discount_product_id_fb618410 ON public.discounts USING btree (product_id);


--
-- TOC entry 4822 (class 1259 OID 20211)
-- Name: one_default_address_per_user; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX one_default_address_per_user ON public.addresses USING btree (user_id) WHERE (is_default = true);


--
-- TOC entry 4803 (class 1259 OID 18604)
-- Name: productcategories_category_name_8822d12d_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX productcategories_category_name_8822d12d_like ON public.productcategories USING btree (name);


--
-- TOC entry 4804 (class 1259 OID 18602)
-- Name: productcategories_category_name_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX productcategories_category_name_key ON public.productcategories USING btree (name);


--
-- TOC entry 4807 (class 1259 OID 18605)
-- Name: productcategories_category_slug_cf095243_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX productcategories_category_slug_cf095243_like ON public.productcategories USING btree (slug);


--
-- TOC entry 4808 (class 1259 OID 18603)
-- Name: productcategories_category_slug_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX productcategories_category_slug_key ON public.productcategories USING btree (slug);


--
-- TOC entry 4811 (class 1259 OID 18606)
-- Name: productcomment_review_product_id_3b33a816; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX productcomment_review_product_id_3b33a816 ON public.productcomments USING btree (product_id);


--
-- TOC entry 4812 (class 1259 OID 18607)
-- Name: products_product_category_relation_id_802ba1b2; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX products_product_category_relation_id_802ba1b2 ON public.products USING btree (category_relation_id);


--
-- TOC entry 4815 (class 1259 OID 18609)
-- Name: users_email_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX users_email_key ON public.users USING btree (email);


--
-- TOC entry 4818 (class 1259 OID 18608)
-- Name: users_username_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX users_username_key ON public.users USING btree (username);


--
-- TOC entry 4826 (class 2606 OID 18626)
-- Name: addresses addresses_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.addresses
    ADD CONSTRAINT addresses_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4823 (class 2606 OID 18611)
-- Name: discounts discounts_discount_product_id_fb618410_fk_products_product_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discounts
    ADD CONSTRAINT discounts_discount_product_id_fb618410_fk_products_product_id FOREIGN KEY (product_id) REFERENCES public.products(id);


--
-- TOC entry 4824 (class 2606 OID 18616)
-- Name: productcomments productcomment_revie_product_id_3b33a816_fk_products_; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productcomments
    ADD CONSTRAINT productcomment_revie_product_id_3b33a816_fk_products_ FOREIGN KEY (product_id) REFERENCES public.products(id);


--
-- TOC entry 4825 (class 2606 OID 18621)
-- Name: products products_product_category_relation_id_802ba1b2_fk_productca; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_product_category_relation_id_802ba1b2_fk_productca FOREIGN KEY (category_relation_id) REFERENCES public.productcategories(id);


--
-- TOC entry 4993 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;


-- Completed on 2026-12-19 02:24:40

--
-- PostgreSQL database dump complete
--

\unrestrict MSVpSexFiYV0g1FfL6mM2FkXQBYMspTsvhyGWfA39hNrkZrqTE6Nzocwnt1w4h9


-- Local image paths: files are stored under frontend-next/public/images.
UPDATE public.products
SET thumbnail = '/images/products/' || id::text || '.webp';

UPDATE public.products
SET meta = jsonb_set(meta, '{qrCode}', to_jsonb('/images/qr-code.png'::text), true)
WHERE meta ? 'qrCode';
