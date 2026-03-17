import { useState } from "react";
import { motion, AnimatePresence } from "motion/react";
import { MobileLayout } from "../components/MobileLayout";
import { GypsyCard } from "../components/GypsyCard";
import { Target, ChevronRight, Sparkles, AlertCircle } from "lucide-react";

interface JobMatch {
  id: string;
  title: string;
  emoji: string;
  match: number;
  skills: string[];
  salary: string;
  gap: string;
  companies: string[];
}

const jobMatches: JobMatch[] = [
  {
    id: "1",
    title: "后端开发工程师",
    emoji: "💻",
    match: 85,
    skills: ["数据库", "分布式系统", "操作系统"],
    salary: "15K-25K",
    gap: "需要加强：微服务架构、Redis",
    companies: ["字节跳动", "阿里巴巴", "腾讯"],
  },
  {
    id: "2",
    title: "算法工程师",
    emoji: "🤖",
    match: 78,
    skills: ["机器学习", "数据结构", "算法分析"],
    salary: "18K-30K",
    gap: "需要加强：深度学习框架、模型优化",
    companies: ["百度", "商汤科技", "旷视科技"],
  },
  {
    id: "3",
    title: "全栈工程师",
    emoji: "🎨",
    match: 72,
    skills: ["前端框架", "后端开发", "数据库"],
    salary: "12K-22K",
    gap: "需要加强：React/Vue、Node.js",
    companies: ["美团", "京东", "滴滴"],
  },
  {
    id: "4",
    title: "数据分析师",
    emoji: "📊",
    match: 68,
    skills: ["数据挖掘", "统计学", "可视化"],
    salary: "10K-18K",
    gap: "需要加强：Python数据分析、SQL优化",
    companies: ["网易", "携程", "拼多多"],
  },
];

export function CareerMatch() {
  const [selectedJob, setSelectedJob] = useState<JobMatch | null>(null);

  const getMatchColor = (match: number) => {
    if (match >= 80) return "from-green-400 to-emerald-500";
    if (match >= 70) return "from-yellow-400 to-orange-400";
    return "from-orange-400 to-red-400";
  };

  const getMatchLabel = (match: number) => {
    if (match >= 80) return "非常匹配";
    if (match >= 70) return "较为匹配";
    return "需要提升";
  };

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
              rotate: [0, 10, -10, 0],
              scale: [1, 1.1, 1],
            }}
            transition={{
              duration: 2,
              repeat: Infinity,
              ease: "easeInOut",
            }}
            className="inline-block text-5xl mb-2"
          >
            🎯
          </motion.div>
          <h1 className="text-2xl font-black text-yellow-300 mb-1">职业匹配</h1>
          <p className="text-pink-200 text-sm">找到最适合你的职业路径</p>
        </motion.div>

        {/* Match Overview */}
        <GypsyCard>
          <div className="p-5">
            <div className="flex items-center gap-2 mb-3">
              <Sparkles className="w-5 h-5 text-yellow-300" />
              <h2 className="text-white font-bold">匹配概览</h2>
            </div>
            <div className="grid grid-cols-3 gap-3">
              <div className="text-center bg-purple-700/40 rounded-lg p-3 border border-yellow-300/20">
                <div className="text-2xl font-black text-green-400 mb-1">2</div>
                <div className="text-xs text-pink-200">高匹配</div>
              </div>
              <div className="text-center bg-purple-700/40 rounded-lg p-3 border border-yellow-300/20">
                <div className="text-2xl font-black text-yellow-400 mb-1">1</div>
                <div className="text-xs text-pink-200">中匹配</div>
              </div>
              <div className="text-center bg-purple-700/40 rounded-lg p-3 border border-yellow-300/20">
                <div className="text-2xl font-black text-orange-400 mb-1">1</div>
                <div className="text-xs text-pink-200">待提升</div>
              </div>
            </div>
          </div>
        </GypsyCard>

        {/* Job Matches List */}
        <div className="space-y-4">
          <h2 className="text-lg font-black text-yellow-300 px-2 flex items-center gap-2">
            <span>✨</span> 推荐岗位
          </h2>

          {jobMatches.map((job, index) => (
            <motion.div
              key={job.id}
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: index * 0.1 }}
            >
              <GypsyCard delay={index * 0.05}>
                <motion.button
                  onClick={() => setSelectedJob(job)}
                  className="w-full text-left"
                  whileTap={{ scale: 0.98 }}
                >
                  <div className="p-4">
                    <div className="flex items-start gap-3 mb-3">
                      {/* Emoji Icon */}
                      <div className={`w-14 h-14 rounded-full bg-gradient-to-br ${getMatchColor(job.match)} flex items-center justify-center text-3xl border-2 border-yellow-300 shadow-lg flex-shrink-0`}>
                        {job.emoji}
                      </div>

                      {/* Info */}
                      <div className="flex-1">
                        <div className="flex items-start justify-between mb-1">
                          <h3 className="text-white font-bold text-base">{job.title}</h3>
                          <ChevronRight className="w-5 h-5 text-yellow-300 flex-shrink-0" />
                        </div>
                        <div className="flex items-center gap-2 mb-2">
                          <span className="text-pink-200 text-xs">{job.salary}</span>
                          <span className="text-pink-300 text-xs">·</span>
                          <span className={`text-xs font-bold ${
                            job.match >= 80 ? "text-green-400" : 
                            job.match >= 70 ? "text-yellow-400" : "text-orange-400"
                          }`}>
                            {getMatchLabel(job.match)}
                          </span>
                        </div>
                        <div className="flex flex-wrap gap-1 mb-2">
                          {job.skills.slice(0, 3).map((skill) => (
                            <span
                              key={skill}
                              className="text-[10px] px-2 py-0.5 bg-cyan-400/20 text-cyan-300 rounded-full border border-cyan-400/30"
                            >
                              {skill}
                            </span>
                          ))}
                        </div>
                      </div>
                    </div>

                    {/* Match Progress */}
                    <div className="space-y-1">
                      <div className="flex justify-between items-center">
                        <span className="text-xs text-pink-200">匹配度</span>
                        <span className="text-sm font-black text-yellow-300">{job.match}%</span>
                      </div>
                      <div className="h-2 bg-purple-900/50 rounded-full overflow-hidden">
                        <motion.div
                          className={`h-full bg-gradient-to-r ${getMatchColor(job.match)}`}
                          initial={{ width: 0 }}
                          animate={{ width: `${job.match}%` }}
                          transition={{ duration: 1, delay: 0.3 + index * 0.1 }}
                        />
                      </div>
                    </div>
                  </div>
                </motion.button>
              </GypsyCard>
            </motion.div>
          ))}
        </div>

        {/* Job Detail Modal */}
        <AnimatePresence>
          {selectedJob && (
            <motion.div
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              className="fixed inset-0 bg-black/60 backdrop-blur-sm z-50 flex items-end p-4"
              onClick={() => setSelectedJob(null)}
            >
              <motion.div
                initial={{ y: "100%" }}
                animate={{ y: 0 }}
                exit={{ y: "100%" }}
                transition={{ type: "spring", damping: 25 }}
                onClick={(e) => e.stopPropagation()}
                className="w-full max-w-md mx-auto"
              >
                <GypsyCard>
                  <div className="p-6 max-h-[80vh] overflow-y-auto">
                    {/* Header */}
                    <div className="text-center mb-5">
                      <div className="text-6xl mb-3">{selectedJob.emoji}</div>
                      <h3 className="text-xl font-black text-yellow-300 mb-2">
                        {selectedJob.title}
                      </h3>
                      <div className="inline-flex items-center gap-2 px-3 py-1 bg-purple-700/40 rounded-full border border-yellow-300/30">
                        <Target className="w-4 h-4 text-yellow-300" />
                        <span className="text-white font-bold text-sm">
                          匹配度 {selectedJob.match}%
                        </span>
                      </div>
                    </div>

                    {/* Salary */}
                    <div className="bg-gradient-to-r from-yellow-400 to-orange-400 rounded-xl p-4 mb-4">
                      <div className="text-purple-900 text-center">
                        <div className="text-xs font-bold mb-1">💰 薪资范围</div>
                        <div className="text-2xl font-black">{selectedJob.salary}</div>
                      </div>
                    </div>

                    {/* Skills */}
                    <div className="bg-purple-700/40 rounded-xl p-4 border border-yellow-300/30 mb-3">
                      <div className="text-white font-bold text-sm mb-2">🎯 技能要求</div>
                      <div className="flex flex-wrap gap-2">
                        {selectedJob.skills.map((skill) => (
                          <span
                            key={skill}
                            className="px-3 py-1 bg-cyan-400/20 text-cyan-300 rounded-full border border-cyan-400/40 text-xs font-medium"
                          >
                            {skill}
                          </span>
                        ))}
                      </div>
                    </div>

                    {/* Gap Analysis */}
                    <div className="bg-purple-700/40 rounded-xl p-4 border border-orange-400/30 mb-3">
                      <div className="flex items-start gap-2">
                        <AlertCircle className="w-5 h-5 text-orange-400 flex-shrink-0 mt-0.5" />
                        <div>
                          <div className="text-white font-bold text-sm mb-1">⚠️ 能力缺口</div>
                          <div className="text-pink-200 text-xs">{selectedJob.gap}</div>
                        </div>
                      </div>
                    </div>

                    {/* Companies */}
                    <div className="bg-purple-700/40 rounded-xl p-4 border border-yellow-300/30 mb-4">
                      <div className="text-white font-bold text-sm mb-2">🏢 招聘企业</div>
                      <div className="flex flex-wrap gap-2">
                        {selectedJob.companies.map((company) => (
                          <span
                            key={company}
                            className="px-3 py-1 bg-pink-400/20 text-pink-200 rounded-full border border-pink-400/40 text-xs"
                          >
                            {company}
                          </span>
                        ))}
                      </div>
                    </div>

                    {/* Actions */}
                    <div className="space-y-2">
                      <motion.button
                        whileHover={{ scale: 1.03 }}
                        whileTap={{ scale: 0.97 }}
                        className="w-full py-3 bg-gradient-to-r from-yellow-400 to-orange-400 rounded-full text-purple-900 font-black shadow-lg"
                      >
                        🎯 制定学习路径
                      </motion.button>
                      <motion.button
                        whileHover={{ scale: 1.03 }}
                        whileTap={{ scale: 0.97 }}
                        onClick={() => setSelectedJob(null)}
                        className="w-full py-3 bg-purple-700/60 border-2 border-yellow-300/30 rounded-full text-yellow-300 font-bold"
                      >
                        关闭
                      </motion.button>
                    </div>
                  </div>
                </GypsyCard>
              </motion.div>
            </motion.div>
          )}
        </AnimatePresence>
      </div>
    </MobileLayout>
  );
}
