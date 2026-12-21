--
-- PostgreSQL database dump
--

\restrict aTXtIgYzPhqHQ1MJf78y9MWHCYYp0vcjdWy8qLgsH7ejvNf483a0HezCZJZEIca

-- Dumped from database version 16.16 (Ubuntu 16.16-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.16 (Ubuntu 16.16-0ubuntu0.24.04.1)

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
-- Name: autores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.autores (
    id_autor integer NOT NULL,
    nome character varying(100) NOT NULL,
    nacionalidade character varying(50)
);


--
-- Name: autores_id_autor_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.autores_id_autor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: autores_id_autor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.autores_id_autor_seq OWNED BY public.autores.id_autor;


--
-- Name: livros; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livros (
    id_livro integer NOT NULL,
    titulo character varying(200) NOT NULL,
    ano integer,
    id_autor integer NOT NULL
);


--
-- Name: livros_id_livro_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.livros_id_livro_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: livros_id_livro_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.livros_id_livro_seq OWNED BY public.livros.id_livro;


--
-- Name: autores id_autor; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.autores ALTER COLUMN id_autor SET DEFAULT nextval('public.autores_id_autor_seq'::regclass);


--
-- Name: livros id_livro; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros ALTER COLUMN id_livro SET DEFAULT nextval('public.livros_id_livro_seq'::regclass);


--
-- Data for Name: autores; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.autores (id_autor, nome, nacionalidade) FROM stdin;
1	Machado de Assis	Brasileira
2	Clarice Lispector	Brasileira
\.


--
-- Data for Name: livros; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.livros (id_livro, titulo, ano, id_autor) FROM stdin;
1	Dom Casmurro	1899	1
2	A Hora da Estrela	1977	2
3	Quincas Borba	1891	1
\.


--
-- Name: autores_id_autor_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.autores_id_autor_seq', 2, true);


--
-- Name: livros_id_livro_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.livros_id_livro_seq', 3, true);


--
-- Name: autores autores_nome_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.autores
    ADD CONSTRAINT autores_nome_key UNIQUE (nome);


--
-- Name: autores autores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.autores
    ADD CONSTRAINT autores_pkey PRIMARY KEY (id_autor);


--
-- Name: livros livros_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros
    ADD CONSTRAINT livros_pkey PRIMARY KEY (id_livro);


--
-- Name: livros livros_titulo_id_autor_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros
    ADD CONSTRAINT livros_titulo_id_autor_key UNIQUE (titulo, id_autor);


--
-- Name: livros livros_id_autor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros
    ADD CONSTRAINT livros_id_autor_fkey FOREIGN KEY (id_autor) REFERENCES public.autores(id_autor);


--
-- PostgreSQL database dump complete
--

\unrestrict aTXtIgYzPhqHQ1MJf78y9MWHCYYp0vcjdWy8qLgsH7ejvNf483a0HezCZJZEIca

