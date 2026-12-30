import { supabase } from "@/integrations/supabase/client";
import type { Tables, TablesInsert, TablesUpdate } from "@/integrations/supabase/types";

export type CampaignRow = Tables<"campaigns">;
export type PhaseRow = Tables<"roadmap_phases">;
export type TaskRow = Tables<"tasks">;
export type StakeholderRow = Tables<"stakeholders">;

function fail(error: { message: string } | null): void {
  if (error) throw new Error(error.message);
}

export const opsData = {
  campaigns: {
    async list(): Promise<CampaignRow[]> {
      const { data, error } = await supabase.from("campaigns").select("*").order("target_date");
      fail(error);
      return data;
    },
    async create(values: TablesInsert<"campaigns">): Promise<CampaignRow> {
      const { data, error } = await supabase.from("campaigns").insert(values).select("*").single();
      fail(error);
      return data;
    },
    async update(id: string, values: TablesUpdate<"campaigns">): Promise<CampaignRow> {
      const { data, error } = await supabase.from("campaigns").update(values).eq("id", id).select("*").single();
      fail(error);
      return data;
    },
    async remove(id: string): Promise<void> {
      const { error } = await supabase.from("campaigns").delete().eq("id", id);
      fail(error);
    },
  },
  phases: {
    async list(): Promise<PhaseRow[]> {
      const { data, error } = await supabase.from("roadmap_phases").select("*").order("start_date");
      fail(error);
      return data;
    },
    async create(values: TablesInsert<"roadmap_phases">): Promise<PhaseRow> {
      const { data, error } = await supabase.from("roadmap_phases").insert(values).select("*").single();
      fail(error);
      return data;
    },
    async update(id: string, values: TablesUpdate<"roadmap_phases">): Promise<PhaseRow> {
      const { data, error } = await supabase.from("roadmap_phases").update(values).eq("id", id).select("*").single();
      fail(error);
      return data;
    },
    async remove(id: string): Promise<void> {
      const { error } = await supabase.from("roadmap_phases").delete().eq("id", id);
      fail(error);
    },
  },
  tasks: {
    async list(): Promise<TaskRow[]> {
      const { data, error } = await supabase.from("tasks").select("*").order("due_date");
      fail(error);
      return data;
    },
    async create(values: TablesInsert<"tasks">): Promise<TaskRow> {
      const { data, error } = await supabase.from("tasks").insert(values).select("*").single();
      fail(error);
      return data;
    },
    async update(id: string, values: TablesUpdate<"tasks">): Promise<TaskRow> {
      const { data, error } = await supabase.from("tasks").update(values).eq("id", id).select("*").single();
      fail(error);
      return data;
    },
    async remove(id: string): Promise<void> {
      const { error } = await supabase.from("tasks").delete().eq("id", id);
      fail(error);
    },
  },
  stakeholders: {
    async list(): Promise<StakeholderRow[]> {
      const { data, error } = await supabase.from("stakeholders").select("*").order("brand");
      fail(error);
      return data;
    },
    async create(values: TablesInsert<"stakeholders">): Promise<StakeholderRow> {
      const { data, error } = await supabase.from("stakeholders").insert(values).select("*").single();
      fail(error);
      return data;
    },
    async update(id: string, values: TablesUpdate<"stakeholders">): Promise<StakeholderRow> {
      const { data, error } = await supabase.from("stakeholders").update(values).eq("id", id).select("*").single();
      fail(error);
      return data;
    },
    async remove(id: string): Promise<void> {
      const { error } = await supabase.from("stakeholders").delete().eq("id", id);
      fail(error);
    },
  },
};