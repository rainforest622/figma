import { useState } from "react";
import { motion, AnimatePresence } from "motion/react";
import { MobileLayout } from "../components/MobileLayout";
import { GypsyCard } from "../components/GypsyCard";
import { Sparkles, Star, Lock, CheckCircle, ChevronDown } from "lucide-react";

interface SkillNode {
  id: string;
  name: string;
  emoji: string;
  status: "completed" | "available" | "locked";
  progress: number;
  description: string;
  children?: string[];
}

const skillNodes: SkillNode[] = [
  {
    id: "1",
    name: "程序设计基础",
    emoji: "💻",
    status: "completed",
    progress: 100,
    description: "C/Python基础语法",
    children: ["2", "3"],
  },
  {
    id: "2",
    name: "数据结构",
    emoji: "🌳",
    status: "completed",
    progress: 100,
    description: "链表、树、图等",
    children: ["4", "5"],
  },
  {
    id: "3",
    name: "计算机组成",
    emoji: "⚙️",
    status: "available",
    progress: 65,
    description: "硬件原理",
    children: ["6"],
  },
  {
    id: "4",
    name: "算法分析",
    emoji: "🧮",
    status: "available",
    progress: 45,
    description: "排序、搜索算法",
    children: ["7"],
  },
  {
    id: "5",
    name: "数据库系统",
    emoji: "🗄️",
    status: "available",
    progress: 30,
    description: "SQL与NoSQL",
    children: ["8"],
  },
  {
    id: "6",
    name: "操作系统",
    emoji: "🖥️",
    status: "locked",
    progress: 0,
    description: "进程、内存管理",
    children: ["9"],
  },
  {
    id: "7",
    name: "机器学习",
    emoji: "🤖",
    status: "locked",
    progress: 0,
    description: "AI算法基础",
  },
  {
    id: "8",
    name: "分布式系统",
    emoji: "🌐",
    status: "locked",
    progress: 0,
    description: "微服务架构",
  },
  {
    id: "9",
    name: "云计算",
    emoji: "☁️",
    status: "locked",
    progress: 0,
    description: "容器与K8s",
  },
];

export function SkillUniverse() {
  const [selectedNode, setSelectedNode] = useState<SkillNode | null>(null);

  const getStatusIcon = (status: SkillNode["status"]) => {
    switch (status) {
      case "completed":
        return <CheckCircle className="w-5 h-5 text-green-400" />;
      case "available":
        return <Star className="w-5 h-5 text-yellow-300" />;
      case "locked":
        return <Lock className="w-5 h-5 text-gray-400" />;
    }
  };

  const getStatusColor = (status: SkillNode["status"]) => {
    switch (status) {
      case "completed":
        return "from-green-500 to-emerald-500";
      case "available":
        return "from-yellow-400 to-orange-400";
      case "locked":
        return "from-gray-600 to-gray-700";
    }
  };

  const getBorderColor = (status: SkillNode["status"]) => {
    switch (status) {
      case "completed":
        return "border-green-400";
      case "available":
        return "border-yellow-300";
      case "locked":
        return "border-gray-500";
    }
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
              rotate: 360,
              scale: [1, 1.2, 1],
            }}
            transition={{
              rotate: { duration: 3, repeat: Infinity, ease: "linear" },
              scale: { duration: 2, repeat: Infinity, ease: "easeInOut" },
            }}
            className="inline-block text-5xl mb-2"
          >
            ✨
          </motion.div>
          <h1 className="text-2xl font-black text-yellow-300 mb-1">技能宇宙</h1>
          <p className="text-pink-200 text-sm">点亮你的知识星空</p>
        </motion.div>

        {/* Progress Overview */}
        <GypsyCard>
          <div className="p-5">
            <div className="flex items-center justify-between mb-3">
              <div className="flex items-center gap-2">
                <Sparkles className="w-5 h-5 text-yellow-300" />
                <span className="text-white font-bold">总体进度</span>
              </div>
              <span className="text-yellow-300 font-black text-lg">42/60</span>
            </div>
            <div className="h-4 bg-purple-900/50 rounded-full overflow-hidden border border-yellow-300/30">
              <motion.div
                className="h-full bg-gradient-to-r from-yellow-400 via-orange-400 to-pink-400"
                initial={{ width: 0 }}
                animate={{ width: "70%" }}
                transition={{ duration: 1, delay: 0.3 }}
              />
            </div>
            <div className="flex justify-between mt-3 text-xs">
              <div className="flex items-center gap-1">
                <CheckCircle className="w-4 h-4 text-green-400" />
                <span className="text-pink-200">已完成: 2</span>
              </div>
              <div className="flex items-center gap-1">
                <Star className="w-4 h-4 text-yellow-300" />
                <span className="text-pink-200">进行中: 3</span>
              </div>
              <div className="flex items-center gap-1">
                <Lock className="w-4 h-4 text-gray-400" />
                <span className="text-pink-200">未解锁: 4</span>
              </div>
            </div>
          </div>
        </GypsyCard>

        {/* Skill Tree */}
        <div className="space-y-4">
          <h2 className="text-lg font-black text-yellow-300 px-2 flex items-center gap-2">
            <span>🌟</span> 知识路径
          </h2>

          {skillNodes.map((node, index) => (
            <motion.div
              key={node.id}
              initial={{ opacity: 0, x: -20 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: index * 0.1 }}
            >
              <GypsyCard delay={index * 0.05}>
                <motion.button
                  onClick={() => setSelectedNode(node)}
                  disabled={node.status === "locked"}
                  className="w-full text-left"
                  whileTap={{ scale: node.status !== "locked" ? 0.98 : 1 }}
                >
                  <div className={`p-4 ${node.status === "locked" ? "opacity-60" : ""}`}>
                    <div className="flex items-center gap-3 mb-3">
                      {/* Emoji Icon */}
                      <div className={`w-12 h-12 rounded-full bg-gradient-to-br ${getStatusColor(node.status)} flex items-center justify-center text-2xl border-2 ${getBorderColor(node.status)} shadow-lg`}>
                        {node.emoji}
                      </div>

                      {/* Info */}
                      <div className="flex-1">
                        <div className="flex items-center gap-2 mb-1">
                          <h3 className="text-white font-bold text-sm">{node.name}</h3>
                          {getStatusIcon(node.status)}
                        </div>
                        <p className="text-pink-200 text-xs">{node.description}</p>
                      </div>

                      {/* Arrow */}
                      {node.status !== "locked" && (
                        <ChevronDown className="w-5 h-5 text-yellow-300" />
                      )}
                    </div>

                    {/* Progress Bar */}
                    {node.status !== "locked" && (
                      <div className="space-y-1">
                        <div className="flex justify-between items-center">
                          <span className="text-xs text-pink-200">进度</span>
                          <span className="text-xs font-bold text-yellow-300">{node.progress}%</span>
                        </div>
                        <div className="h-2 bg-purple-900/50 rounded-full overflow-hidden">
                          <motion.div
                            className={`h-full bg-gradient-to-r ${getStatusColor(node.status)}`}
                            initial={{ width: 0 }}
                            animate={{ width: `${node.progress}%` }}
                            transition={{ duration: 0.8, delay: index * 0.1 + 0.3 }}
                          />
                        </div>
                      </div>
                    )}
                  </div>
                </motion.button>
              </GypsyCard>
            </motion.div>
          ))}
        </div>

        {/* Node Detail Modal */}
        <AnimatePresence>
          {selectedNode && (
            <motion.div
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              className="fixed inset-0 bg-black/60 backdrop-blur-sm z-50 flex items-end"
              onClick={() => setSelectedNode(null)}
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
                  <div className="p-6">
                    <div className="text-center mb-4">
                      <div className="text-6xl mb-3">{selectedNode.emoji}</div>
                      <h3 className="text-xl font-black text-yellow-300 mb-1">
                        {selectedNode.name}
                      </h3>
                      <p className="text-pink-200 text-sm">{selectedNode.description}</p>
                    </div>

                    <div className="space-y-3 mb-4">
                      <div className="bg-purple-700/40 rounded-xl p-3 border border-yellow-300/30">
                        <div className="text-white font-bold text-sm mb-1">📚 学习资源</div>
                        <ul className="text-pink-200 text-xs space-y-1">
                          <li>• 核心教材：《算法导论》第3章</li>
                          <li>• 视频课程：数据结构基础</li>
                          <li>• 练习题：LeetCode Top 100</li>
                        </ul>
                      </div>

                      <div className="bg-purple-700/40 rounded-xl p-3 border border-yellow-300/30">
                        <div className="text-white font-bold text-sm mb-1">🎯 解锁条件</div>
                        <div className="text-pink-200 text-xs">
                          {selectedNode.children && selectedNode.children.length > 0
                            ? "完成当前节点后解锁下一级节点"
                            : "这是终极技能节点"}
                        </div>
                      </div>
                    </div>

                    <motion.button
                      whileHover={{ scale: 1.05 }}
                      whileTap={{ scale: 0.95 }}
                      onClick={() => setSelectedNode(null)}
                      className="w-full py-3 bg-gradient-to-r from-yellow-400 to-orange-400 rounded-full text-purple-900 font-black shadow-lg"
                    >
                      开始学习 ✨
                    </motion.button>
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
