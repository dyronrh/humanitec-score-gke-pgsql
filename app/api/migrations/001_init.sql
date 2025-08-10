create table if not exists notes(id serial primary key, title text not null, created_at timestamptz default now());
