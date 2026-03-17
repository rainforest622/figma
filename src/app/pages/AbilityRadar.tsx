import { motion } from "motion/react";
import { MobileLayout } from "../components/MobileLayout";
import { GypsyCard } from "../components/GypsyCard";
import { Radar, RadarChart, PolarGrid, PolarAngleAxis, PolarRadiusAxis, ResponsiveContainer } from "recharts";
import { TrendingUp, TrendingDown, Award } from "lucide-react";

const radarData = [
  { id: "theory", subject: "理论\n基础", current: 85, target: 95, fullMark: 100 },
  { id: "practice", subject: "实操\n能力", current: 70, target: 90, fullMark: 100 },
  { id: "frontier", subject: "前沿\n技术", current: 55, target: 85, fullMark: 100 },
  { id: "literacy", subject: "通识\n素养", current: 75, target: 80, fullMark: 100 },
  { id: "application", subject: "综合\n应用", current: 65, target: 88, fullMark: 100 },
];

const dimensions = [
  { id: "theory", name: "理论基础", value: 85, trend: "up", change: "+5", icon: "📚" },
  { id: "practice", name: "实操能力", value: 70, trend: "up", change: "+8", icon: "💪" },
  { id: "frontier", name: "前沿技术", value: 55, trend: "down", change: "-2", icon: "🚀" },
  { id: "literacy", name: "通识素养", value: 75, trend: "up", change: "+3", icon: "🎨" },
  { id: "application", name: "综合应用", value: 65, trend: "up", change: "+6", icon: "⚡" },
];

export function AbilityRadar() {
  return (
    <MobileLayout>
      <div className="p-6 space-y-6">
        {/* Header */}
        <motion.div
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          className="text-center pt-4"
        >
          <motion.div
            animate={{
              scale: [1, 1.1, 1],
            }}
            transition={{
              duration: 2,
              repeat: Infinity,
              ease: "easeInOut",
            }}
            className="inline-block text-5xl mb-2"
          >
            📊
          </motion.div>
          <h1 className="text-2xl font-black text-yellow-300 mb-1">能力雷达</h1>
          <p className="text-pink-200 text-sm">五维度全面评估</p>
        </motion.div>

        {/* Overall Score */}
        <GypsyCard>
          <div className="p-5 text-center">
            <div className="flex items-center justify-center gap-2 mb-2">
              <Award className="w-6 h-6 text-yellow-300" />
              <span className="text-white font-bold">综合评分</span>
            </div>
            <motion.div
              initial={{ scale: 0 }}
              animate={{ scale: 1 }}
              transition={{ type: "spring", delay: 0.2 }}
              className="text-6xl font-black bg-gradient-to-br from-yellow-300 via-orange-300 to-pink-300 bg-clip-text text-transparent mb-2"
            >
              70
            </motion.div>
            <div className="flex items-center justify-center gap-2 text-green-400 text-sm font-bold">
              <TrendingUp className="w-4 h-4" />
              <span>本周提升 +4.2%</span>
            </div>
          </div>
        </GypsyCard>

        {/* Radar Chart */}
        <GypsyCard delay={0.2}>
          <div className="p-5">
            <div className="flex items-center justify-between mb-4">
              <h2 className="text-lg font-black text-yellow-300 flex items-center gap-2">
                <span>🎯</span> 能力分布
              </h2>
            </div>

            <div className="bg-purple-900/30 rounded-xl p-4 border border-yellow-300/20">
              <ResponsiveContainer width="100%" height={280}>
                <RadarChart data={radarData}>
                  <PolarGrid stroke="#fbbf24" strokeOpacity={0.3} />
                  <PolarAngleAxis
                    dataKey="subject"
                    tick={{ fill: "#fde68a", fontSize: 11, fontWeight: "bold" }}
                  />
                  <PolarRadiusAxis
                    angle={90}
                    domain={[0, 100]}
                    tick={{ fill: "#fbbf24", fontSize: 9 }}
                  />
                  <Radar
                    name="当前水平"
                    dataKey="current"
                    stroke="#22d3ee"
                    fill="#22d3ee"
                    fillOpacity={0.5}
                    strokeWidth={3}
                  />
                  <Radar
                    name="目标水平"
                    dataKey="target"
                    stroke="#fbbf24"
                    fill="#fbbf24"
                    fillOpacity={0.2}
                    strokeWidth={2}
                    strokeDasharray="5 5"
                  />
                </RadarChart>
              </ResponsiveContainer>

              <div className="flex justify-center gap-6 mt-3 text-xs">
                <div className="flex items-center gap-2">
                  <div className="w-3 h-3 bg-cyan-400 rounded-full" />
                  <span className="text-pink-200">当前水平</span>
                </div>
                <div className="flex items-center gap-2">
                  <div className="w-3 h-3 bg-yellow-300 rounded-full" />
                  <span className="text-pink-200">目标水平</span>
                </div>
              </div>
            </div>
          </div>
        </GypsyCard>

        {/* Dimension Details */}
        <div className="space-y-3">
          <h2 className="text-lg font-black text-yellow-300 px-2 flex items-center gap-2">
            <span>💎</span> 维度详情
          </h2>

          {dimensions.map((dimension, index) => (
            <motion.div
              key={dimension.id}
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: index * 0.1 }}
            >
              <GypsyCard delay={0.3 + index * 0.05}>
                <div className="p-4">
                  <div className="flex items-center gap-3 mb-3">
                    <div className="w-12 h-12 rounded-full bg-gradient-to-br from-purple-500 to-pink-500 flex items-center justify-center text-2xl border-2 border-yellow-300">
                      {dimension.icon}
                    </div>
                    <div className="flex-1">
                      <div className="flex items-center justify-between mb-1">
                        <h3 className="text-white font-bold text-sm">{dimension.name}</h3>
                        <div className="flex items-center gap-1">
                          {dimension.trend === "up" ? (
                            <TrendingUp className="w-4 h-4 text-green-400" />
                          ) : (
                            <TrendingDown className="w-4 h-4 text-red-400" />
                          )}
                          <span
                            className={`text-xs font-bold ${
                              dimension.trend === "up" ? "text-green-400" : "text-red-400"
                            }`}
                          >
                            {dimension.change}
                          </span>
                        </div>
                      </div>
                      <div className="flex items-center gap-2">
                        <div className="flex-1 h-2 bg-purple-900/50 rounded-full overflow-hidden">
                          <motion.div
                            className="h-full bg-gradient-to-r from-cyan-400 to-blue-500"
                            initial={{ width: 0 }}
                            animate={{ width: `${dimension.value}%` }}
                            transition={{ duration: 1, delay: 0.3 + index * 0.1 }}
                          />
                        </div>
                        <span className="text-yellow-300 font-bold text-sm min-w-[3ch]">
                          {dimension.value}
                        </span>
                      </div>
                    </div>
                  </div>

                  {/* Tips */}
                  <div className="bg-purple-700/40 rounded-lg p-2 border border-yellow-300/20">
                    <p className="text-pink-200 text-xs">
                      💡 建议：
                      {dimension.value < 70
                        ? "加强这一维度的学习和练习"
                        : dimension.value < 85
                        ? "保持良好学习状态，继续提升"
                        : "已达到优秀水平，可以挑战更高难度"}
                    </p>
                  </div>
                </div>
              </GypsyCard>
            </motion.div>
          ))}
        </div>

        {/* Action Button */}
        <motion.button
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.8 }}
          whileHover={{ scale: 1.03 }}
          whileTap={{ scale: 0.97 }}
          className="w-full"
        >
          <GypsyCard>
            <div className="p-4 text-center bg-gradient-to-r from-yellow-400 to-orange-400">
              <span className="text-purple-900 font-black text-lg">
                🎯 制定提升计划
              </span>
            </div>
          </GypsyCard>
        </motion.button>
      </div>
    </MobileLayout>
  );
}