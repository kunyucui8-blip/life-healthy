-- Supabase Schema for Life Diary App

-- 1. Create articles table
CREATE TABLE IF NOT EXISTS public.articles (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title TEXT NOT NULL,
    category TEXT NOT NULL,
    read_time TEXT NOT NULL,
    excerpt TEXT,
    image_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Insert initial articles data
INSERT INTO public.articles (title, category, read_time, excerpt, image_url)
VALUES 
('为什么你的身体需要更多的"慢碳水"？', '科普知识', '8 分钟阅读', '在这篇详尽的文章中，我们探讨了升糖指数(GI)背后的科学。了解如何选择碳水化合物，以维持全天的稳定能量水平，避免餐后嗜睡。', 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?q=80&w=1000&auto=format&fit=crop'),
('晨跑 vs. 晚跑：哪个对你的生物钟更好？', '运动医学', '5 分钟阅读', '关于运动时间的长期争论终于有了科学定论。我们将根据最新的生物节律研究，为您匹配最适合的锻炼时段。', 'https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?q=80&w=1000&auto=format&fit=crop');

-- 2. Create fasting_plans table
CREATE TABLE IF NOT EXISTS public.fasting_plans (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    name TEXT NOT NULL,
    fasting_hours INTEGER NOT NULL,
    eating_hours INTEGER NOT NULL,
    description TEXT,
    tags TEXT[] NOT NULL DEFAULT '{}',
    color TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Insert initial fasting plans
INSERT INTO public.fasting_plans (name, fasting_hours, eating_hours, description, tags, color)
VALUES
('16:8 经典方案', 16, 8, '最受欢迎的方案。通常跳过早餐，在中午12点至晚上8点之间进食。能够有效改善胰岛素敏感性。', ARRAY['初学者友好', '代谢优化'], 'bg-secondary-container'),
('18:6 进阶方案', 18, 6, '更短的窗口期。能够更深入地诱发细胞自噬过程，适合已有断食经验的人群进行深度清理。', ARRAY['高效燃脂', '自噬启动'], 'bg-tertiary-container');

-- 3. Create weight_history table
CREATE TABLE IF NOT EXISTS public.weight_history (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    day TEXT NOT NULL,
    weight NUMERIC NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Insert initial weight data
INSERT INTO public.weight_history (day, weight)
VALUES
('周一', 65.3),
('周二', 65.1),
('周三', 65.2),
('周四', 64.8),
('周五', 64.9),
('周六', 64.7),
('今日', 64.5);
