import { motion } from "motion/react";
import { MobileLayout } from "../components/MobileLayout";
import { GypsyCard } from "../components/GypsyCard";
import { Sparkles, Star, Crown, Zap } from "lucide-react";
import { useNavigate } from "react-router";

export function Home() {
  const navigate = useNavigate();

  const stats = [
    { icon: Star, value: "42", label: "已点亮节点", color: "text-yellow-300" },
    { icon: Zap, value: "78%", label: "总体进度", color: "text-cyan-300" },
    { icon: Crown, value: "5级", label: "当前等级", color: "text-pink-300" },
  ];

  const quickActions = [
    {
      title: "✨ 技能宇宙",
      subtitle: "探索你的知识星空",
      gradient: "from-purple-500 to-pink-500",
      path: "/skill-universe",
    },
    {
      title: "📊 能力雷达",
      subtitle: "查看五维能力图",
      gradient: "from-blue-500 to-cyan-500",
      path: "/ability-radar",
    },
    {
      title: "🎯 职业匹配",
      subtitle: "找到最佳职业路径",
      gradient: "from-orange-500 to-red-500",
      path: "/career-match",
    },
    {
      title: "🔮 AI导师",
      subtitle: "开启智慧对话",
      gradient: "from-green-500 to-emerald-500",
      path: "/ai-tutor",
    },
  ];

  return (
    <MobileLayout>
      <div className="p-6 space-y-6">
        {/* Header */}
        <motion.div
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          className="text-center pt-4 pb-2"
        >
          <motion.div
            animate={{
              rotate: [0, 10, -10, 10, 0],
            }}
            transition={{
              duration: 2,
              repeat: Infinity,
              repeatDelay: 3,
            }}
            className="inline-block text-6xl mb-2"
          >
            🌟
          </motion.div>
          <h1 className="text-3xl font-black text-yellow-300 mb-1 drop-shadow-lg" style={{ textShadow: "2px 2px 4px rgba(0,0,0,0.5)" }}>
            NexusMajor
          </h1>
          <p className="text-pink-200 text-sm font-medium">你的专业成长魔法书 ✨</p>
        </motion.div>

        {/* Stats Cards */}
        <div className="grid grid-cols-3 gap-3">
          {stats.map((stat, index) => (
            <GypsyCard key={stat.label} delay={index * 0.1}>
              <div className="p-4 text-center">
                <stat.icon className={`w-8 h-8 ${stat.color} mx-auto mb-2`} strokeWidth={2.5} />
                <div className="text-2xl font-black text-white mb-1">{stat.value}</div>
                <div className="text-[10px] text-pink-200 font-medium">{stat.label}</div>
              </div>
            </GypsyCard>
          ))}
        </div>

        {/* Today's Mission */}
        <GypsyCard delay={0.3}>
          <div className="p-5">
            <div className="flex items-center gap-2 mb-3">
              <Sparkles className="w-5 h-5 text-yellow-300" />
              <h2 className="text-lg font-black text-yellow-300">今日任务</h2>
            </div>
            <div className="space-y-3">
              <motion.div
                whileHover={{ x: 4 }}
                className="flex items-center gap-3 bg-purple-700/40 rounded-xl p-3 border border-yellow-300/30"
              >
                <div className="w-8 h-8 rounded-full bg-gradient-to-br from-yellow-400 to-orange-400 flex items-center justify-center flex-shrink-0">
                  <span className="text-purple-900 font-bold">1</span>
                </div>
                <div className="flex-1">
                  <div className="text-white font-bold text-sm">完成数据结构练习</div>
                  <div className="text-pink-200 text-xs">还需 30 分钟</div>
                </div>
                <div className="text-cyan-300 text-2xl">🎯</div>
              </motion.div>

              <motion.div
                whileHover={{ x: 4 }}
                className="flex items-center gap-3 bg-purple-700/40 rounded-xl p-3 border border-yellow-300/30"
              >
                <div className="w-8 h-8 rounded-full bg-gradient-to-br from-cyan-400 to-blue-400 flex items-center justify-center flex-shrink-0">
                  <span className="text-purple-900 font-bold">2</span>
                </div>
                <div className="flex-1">
                  <div className="text-white font-bold text-sm">与AI导师对话</div>
                  <div className="text-pink-200 text-xs">巩固算法知识</div>
                </div>
                <div className="text-pink-300 text-2xl">💬</div>
              </motion.div>
            </div>
          </div>
        </GypsyCard>

        {/* Quick Actions */}
        <div>
          <h2 className="text-xl font-black text-yellow-300 mb-3 px-2">快速入口</h2>
          <div className="grid grid-cols-2 gap-3">
            {quickActions.map((action, index) => (
              <motion.button
                key={action.title}
                initial={{ opacity: 0, scale: 0.9 }}
                animate={{ opacity: 1, scale: 1 }}
                transition={{ delay: 0.4 + index * 0.1 }}
                whileHover={{ scale: 1.05 }}
                whileTap={{ scale: 0.95 }}
                onClick={() => navigate(action.path)}
                className="relative group"
              >
                <GypsyCard>
                  <div className="p-4 text-center">
                    <div className="text-3xl mb-2">{action.title.split(" ")[0]}</div>
                    <div className="text-white font-bold text-sm mb-1">
                      {action.title.split(" ").slice(1).join(" ")}
                    </div>
                    <div className="text-pink-200 text-xs">{action.subtitle}</div>
                  </div>
                </GypsyCard>

                {/* Hover glow effect */}
                <div className={`absolute inset-0 bg-gradient-to-br ${action.gradient} opacity-0 group-hover:opacity-20 rounded-2xl transition-opacity duration-300 blur-xl`} />
              </motion.button>
            ))}
          </div>
        </div>

        {/* Motivational Quote */}
        <GypsyCard delay={0.8}>
          <div className="p-5 text-center">
            <div className="text-yellow-300 text-4xl mb-2">🔮</div>
            <p className="text-white font-bold text-sm mb-1">
              "每一次学习都是通往未来的魔法"
            </p>
            <p className="text-pink-200 text-xs">— 今日箴言</p>
          </div>
        </GypsyCard>
      </div>
    </MobileLayout>
  );
}
