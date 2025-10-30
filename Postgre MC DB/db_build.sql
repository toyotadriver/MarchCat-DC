--Bogos
--CREATE ROLE "Bogos" WITH
--	LOGIN
--	NOSUPERUSER
--	CREATEDB
--	NOCREATEROLE
--	INHERIT
--	NOREPLICATION
--	NOBYPASSRLS
--	CONNECTION LIMIT -1
--	PASSWORD '07502530';

--Marchcat DB
--CREATE DATABASE "MarchCat"
--    WITH
--    OWNER = "Bogos"
--    ENCODING = 'UTF8'
--    LOCALE_PROVIDER = 'libc'
--    CONNECTION LIMIT = -1
--    IS_TEMPLATE = False;
	
--UsersTable
CREATE TABLE public."TESTusers"
(
    id integer NOT NULL DEFAULT 0,
    username character varying(20) NOT NULL DEFAULT 'unnamed',
    password character varying(64) NOT NULL DEFAULT 'notspecified',
    dor timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT id PRIMARY KEY (id)
);

ALTER TABLE IF EXISTS public."TESTusers"
    OWNER to "Bogos";
	
--Pictures
CREATE TABLE public.pictures
(
    id integer NOT NULL DEFAULT 0,
    name character varying(30) NOT NULL DEFAULT 'noname',
    rnd_name character varying(20) NOT NULL DEFAULT 'error',
    ext character varying(5) NOT NULL DEFAULT 'error',
    dou timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT picid PRIMARY KEY (id)
	);

ALTER TABLE IF EXISTS public.pictures
    OWNER to "Bogos";
    
ALTER TABLE IF EXISTS public.pictures
    ADD COLUMN storage integer;
    
ALTER TABLE IF EXISTS public.pictures
    ALTER COLUMN id DROP DEFAULT;

ALTER TABLE IF EXISTS public.pictures
    ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 0 MINVALUE 0 );
	
--Storages
CREATE TABLE public.storages
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY,
    storage_name character varying(20),
    PRIMARY KEY (id)
);

ALTER TABLE IF EXISTS public.storages
    OWNER to "Bogos";
	
--LocalStorage
CREATE TABLE public.localstorage
(
    id integer,
    folder integer,
    PRIMARY KEY (id),
    CONSTRAINT id FOREIGN KEY (id)
        REFERENCES public.pictures (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
        NOT VALID
);

ALTER TABLE IF EXISTS public.localstorage
    OWNER to "Bogos";

--Links
CREATE TABLE public.links
(
    id integer,
    link character varying(20),
    PRIMARY KEY (link),
    CONSTRAINT id FOREIGN KEY (id)
        REFERENCES public.pictures (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
        NOT VALID
);

ALTER TABLE IF EXISTS public.links
    OWNER to "Bogos";
	
--AccountPictures
CREATE TABLE IF NOT EXISTS public.accountpictures
(
    user_id integer NOT NULL,
    picture_id integer NOT NULL,
    CONSTRAINT "pictureId" PRIMARY KEY (picture_id),
    CONSTRAINT "userId" FOREIGN KEY (user_id)
        REFERENCES public."TESTusers" (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.accountpictures
    OWNER to "Bogos";