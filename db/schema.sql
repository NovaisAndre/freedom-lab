\restrict t1DOKRj34hMn88tYaqDKeIR00kbFWh99gNffQD5py9fhWwPwDhuEmf1hK7TU1tr

-- Dumped from database version 16.10 (Debian 16.10-1.pgdg13+1)
-- Dumped by pg_dump version 16.11 (Ubuntu 16.11-0ubuntu0.24.04.1)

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

--
-- Name: increment_received_chunks(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.increment_received_chunks() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  UPDATE uploads
  SET received_chunks = received_chunks + 1,
      status = 'uploading'
  WHERE id = NEW.upload_id;

  RETURN NEW;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


--
-- Name: upload_chunks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.upload_chunks (
    upload_id uuid NOT NULL,
    chunk_index integer NOT NULL,
    size integer NOT NULL,
    checksum text,
    created_at timestamp with time zone DEFAULT now()
);


--
-- Name: uploads; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.uploads (
    id uuid NOT NULL,
    filename text NOT NULL,
    total_size bigint NOT NULL,
    chunk_size integer NOT NULL,
    total_chunks integer NOT NULL,
    received_chunks integer DEFAULT 0,
    status text NOT NULL,
    storage_node text NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    CONSTRAINT uploads_status_check CHECK ((status = ANY (ARRAY['initialized'::text, 'uploading'::text, 'completed'::text, 'failed'::text])))
);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: upload_chunks upload_chunks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.upload_chunks
    ADD CONSTRAINT upload_chunks_pkey PRIMARY KEY (upload_id, chunk_index);


--
-- Name: uploads uploads_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.uploads
    ADD CONSTRAINT uploads_pkey PRIMARY KEY (id);


--
-- Name: idx_upload_chunks_upload_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_upload_chunks_upload_id ON public.upload_chunks USING btree (upload_id);


--
-- Name: upload_chunks trg_increment_received_chunks; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_increment_received_chunks AFTER INSERT ON public.upload_chunks FOR EACH ROW EXECUTE FUNCTION public.increment_received_chunks();


--
-- Name: upload_chunks fk_upload_chunks_upload; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.upload_chunks
    ADD CONSTRAINT fk_upload_chunks_upload FOREIGN KEY (upload_id) REFERENCES public.uploads(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict t1DOKRj34hMn88tYaqDKeIR00kbFWh99gNffQD5py9fhWwPwDhuEmf1hK7TU1tr


--
-- Dbmate schema migrations
--

INSERT INTO public.schema_migrations (version) VALUES
    ('20260131133431'),
    ('20260131134137');
