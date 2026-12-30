CREATE OR REPLACE FUNCTION public.update_updated_at_column() RETURNS trigger LANGUAGE plpgsql SET search_path = public AS $$ BEGIN NEW.updated_at = now(); RETURN NEW; END; $$;

CREATE TABLE public.campaigns (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  artist text NOT NULL,
  target_date date NOT NULL,
  progress integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.campaigns TO authenticated;
GRANT ALL ON public.campaigns TO service_role;
ALTER TABLE public.campaigns ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Signed-in agency members can manage campaigns" ON public.campaigns FOR ALL TO authenticated USING (true) WITH CHECK (true);

CREATE TABLE public.roadmap_phases (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  lane text NOT NULL,
  label text NOT NULL,
  artist text NOT NULL,
  start_date date NOT NULL,
  end_date date NOT NULL,
  pct integer NOT NULL DEFAULT 0,
  is_milestone boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.roadmap_phases TO authenticated;
GRANT ALL ON public.roadmap_phases TO service_role;
ALTER TABLE public.roadmap_phases ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Signed-in agency members can manage roadmap" ON public.roadmap_phases FOR ALL TO authenticated USING (true) WITH CHECK (true);

CREATE TABLE public.tasks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  code text NOT NULL UNIQUE,
  title text NOT NULL,
  artist text NOT NULL,
  team text NOT NULL,
  owner text NOT NULL DEFAULT '',
  status text NOT NULL DEFAULT 'backlog',
  priority text NOT NULL DEFAULT 'medium',
  due_date date,
  sla text NOT NULL DEFAULT 'ontime',
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.tasks TO authenticated;
GRANT ALL ON public.tasks TO service_role;
ALTER TABLE public.tasks ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Signed-in agency members can manage tasks" ON public.tasks FOR ALL TO authenticated USING (true) WITH CHECK (true);

CREATE TABLE public.stakeholders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  brand text NOT NULL,
  contact text NOT NULL DEFAULT '',
  deal_value text NOT NULL DEFAULT '',
  artist text NOT NULL,
  next_action text NOT NULL DEFAULT '',
  stage text NOT NULL DEFAULT 'prospect',
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.stakeholders TO authenticated;
GRANT ALL ON public.stakeholders TO service_role;
ALTER TABLE public.stakeholders ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Signed-in agency members can manage stakeholders" ON public.stakeholders FOR ALL TO authenticated USING (true) WITH CHECK (true);

CREATE TRIGGER campaigns_updated_at BEFORE UPDATE ON public.campaigns FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
CREATE TRIGGER roadmap_phases_updated_at BEFORE UPDATE ON public.roadmap_phases FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
CREATE TRIGGER tasks_updated_at BEFORE UPDATE ON public.tasks FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();
CREATE TRIGGER stakeholders_updated_at BEFORE UPDATE ON public.stakeholders FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

INSERT INTO public.campaigns (title, artist, target_date, progress) VALUES
('EP ''Mùa Bay'' DSP release','ita','2026-10-24',72),('Press tour kickoff — Hanoi','ita','2026-11-03',40),('Year-end showcase','ita','2026-12-19',15),('Single ''Đêm Trắng'' release','themeo','2026-10-30',55),('Hanoi Indie Fest','themeo','2026-11-14',35),('Brand capsule drop','themeo','2026-12-05',10);

INSERT INTO public.roadmap_phases (lane,label,artist,start_date,end_date,pct,is_milestone) VALUES
('music','Track Mastering','ita','2026-09-04','2026-10-11',85,false),('music','Vocal Comp & Mix','themeo','2026-09-21','2026-10-26',45,false),('music','EP Launch','ita','2026-10-16','2026-11-10',20,false),('music','EP Release','ita','2026-10-24','2026-10-24',0,true),('music','Single Release','themeo','2026-10-30','2026-10-30',0,true),
('mkt','Teasers','ita','2026-09-16','2026-10-23',60,false),('mkt','Press Releases','ita','2026-10-21','2026-11-25',10,false),('mkt','DSP Pitching','themeo','2026-09-29','2026-10-16',70,false),('mkt','Press Tour','ita','2026-11-03','2026-11-03',0,true),
('style','Brand Outreach','ita','2026-09-01','2026-10-09',90,false),('style','Fittings','themeo','2026-09-26','2026-10-31',50,false),('style','Capsule Production','themeo','2026-11-05','2026-12-05',0,false),('style','Capsule Drop','themeo','2026-12-05','2026-12-05',0,true),
('live','Rehearsals','ita','2026-09-06','2026-09-26',100,false),('live','Fest Rehearsals','themeo','2026-10-26','2026-11-14',0,false),('live','Showcase Prep','ita','2026-11-25','2026-12-19',0,false),('live','Musicaland Showday','ita','2026-09-26','2026-09-26',0,true),('live','Indie Fest','themeo','2026-11-14','2026-11-14',0,true),('live','Showcase','ita','2026-12-19','2026-12-19',0,true);

INSERT INTO public.tasks (code,title,artist,team,owner,status,priority,due_date,sla) VALUES
('T-101','Final mastering — ''Gió Mùa'' single','ita','Production','Minh','progress','high','2026-10-08','risk'),('T-102','EP artwork final export (3000px)','ita','Marketing','Linh','review','high','2026-10-06','ontime'),('T-103','Press release draft — EP launch','ita','Marketing','Hà','backlog','medium','2026-10-15','ontime'),('T-104','Outfit fitting #2 with Local Brand X','ita','Styling','Trang','progress','medium','2026-10-03','overdue'),('T-105','Stage plot & rider to venue','ita','Logistics','Quân','done','high','2026-09-20','ontime'),('T-106','Sponsorship deck v3 for Highlands','ita','Partnerships','Duy','review','high','2026-10-04','overdue'),('T-107','TikTok teaser batch (5 clips)','ita','Marketing','Linh','progress','low','2026-10-12','ontime'),('T-201','Vocal comp — ''Đêm Trắng''','themeo','Production','Minh','backlog','medium','2026-10-20','ontime'),('T-202','DSP pitching — Spotify editorial','themeo','Marketing','Hà','progress','high','2026-10-07','risk'),('T-203','Shoe sponsor follow-up call','themeo','Partnerships','Duy','backlog','low','2026-10-18','ontime'),('T-204','Rehearsal room booking (Nov)','themeo','Logistics','Quân','done','medium','2026-09-30','ontime'),('T-205','Lookbook shoot moodboard','themeo','Styling','Trang','review','medium','2026-10-05','risk');

INSERT INTO public.stakeholders (brand,contact,deal_value,artist,next_action,stage) VALUES
('Highlands Coffee','Ngọc Anh — Brand Mgr','₫250M','ita','Send deck v3 · Oct 06','negotiation'),('Biti''s Hunter','Tuấn — Partnerships','₫180M','themeo','Follow-up call · Oct 18','outreach'),('Local Brand X','Mai — Founder','Outfits (in-kind)','ita','Fitting #2 · Oct 08','confirmed'),('Yamaha Music VN','Hoàng — Marketing','₫120M','ita','Recap report · Oct 10','post'),('Grab Vietnam','TBD','Est. ₫400M','themeo','Find decision maker','prospect'),('Shopee Music','Lan — Content Lead','₫90M','themeo','Contract redline · Oct 09','negotiation'),('Coolmate','Đức — Brand','₫60M + outfits','themeo','Pickup outfits · Oct 12','confirmed'),('Heineken VN','TBD','Est. ₫500M','ita','Warm intro via agency','prospect');