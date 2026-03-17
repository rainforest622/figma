import { useState } from "react";
import { motion, AnimatePresence } from "motion/react";
import { MobileLayout } from "../components/MobileLayout";
import { GypsyCard } from "../components/GypsyCard";
import { Send, Sparkles, Lightbulb, BookOpen } from "lucide-react";

interface Message {
  id: string;
  type: "user" | "ai";
  content: string;
  timestamp: Date;
}

const initialMessages: Message[] = [
  {
    id: "1",
    type: "ai",
    content: "你好呀！我是你的AI导师小星✨ 有什么我可以帮助你的吗？",
    timestamp: new Date(),
  },
];

const quickQuestions = [
  "什么是二叉树？🌳",
  "如何学习算法？📚",
  "职业规划建议？🎯",
  "数据结构重点？💡",
];

export function AITutor() {
  const [messages, setMessages] = useState<Message[]>(initialMessages);
  const [inputValue, setInputValue] = useState("");
  const [isTyping, setIsTyping] = useState(false);

  const handleSendMessage = (content: string) => {
    if (!content.trim()) return;

    // Add user message
    const userMessage: Message = {
      id: Date.now().toString(),
      type: "user",
      content: content.trim(),
      timestamp: new Date(),
    };

    setMessages((prev) => [...prev, userMessage]);
    setInputValue("");
    setIsTyping(true);

    // Simulate AI response
    setTimeout(() => {
      const aiMessage: Message = {
        id: (Date.now() + 1).toString(),
        type: "ai",
        content: getAIResponse(content),
        timestamp: new Date(),
      };
      setMessages((prev) => [...prev, aiMessage]);
      setIsTyping(false);
    }, 1500);
  };

  const getAIResponse = (question: string): string => {
    if (question.includes("二叉树")) {
      return "二叉树是一种非常重要的数据结构！🌳 它的每个节点最多有两个子节点。让我用苏格拉底式的方法引导你：你觉得为什么二叉树要限制每个节点最多两个子节点呢？这样的限制有什么好处？";
    } else if (question.includes("算法")) {
      return "学习算法是一个循序渐进的过程！📚 建议你从基础排序算法开始，比如冒泡、选择、插入排序。你现在对哪种排序算法比较感兴趣呢？";
    } else if (question.includes("职业")) {
      return "职业规划需要结合你的兴趣和技能！🎯 根据你的技能树，我发现你在数据结构方面表现不错。你是想往算法方向发展，还是更倾向于工程实践呢？";
    } else if (question.includes("数据结构")) {
      return "数据结构的重点包括：数组、链表、栈、队列、树、图等。💡 每种结构都有其适用场景。你想先深入了解哪一个呢？我可以为你推荐相关的学习资源！";
    } else {
      return "这是个很好的问题！✨ 让我们一起思考：你觉得这个问题的核心是什么？有没有相关的知识可以联系起来？我会引导你自己找到答案！";
    }
  };

  return (
    <MobileLayout>
      <div className="flex flex-col h-screen">
        {/* Header */}
        <motion.div
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          className="p-6 pt-8 pb-4"
        >
          <div className="text-center">
            <motion.div
              animate={{
                rotate: [0, 15, -15, 0],
                scale: [1, 1.1, 1],
              }}
              transition={{
                duration: 2,
                repeat: Infinity,
                ease: "easeInOut",
              }}
              className="inline-block text-5xl mb-2"
            >
              🔮
            </motion.div>
            <h1 className="text-2xl font-black text-yellow-300 mb-1">AI导师</h1>
            <p className="text-pink-200 text-sm">苏格拉底式智慧对话</p>
          </div>
        </motion.div>

        {/* Messages Area */}
        <div className="flex-1 overflow-y-auto px-4 pb-4 space-y-4">
          <AnimatePresence>
            {messages.map((message, index) => (
              <motion.div
                key={message.id}
                initial={{ opacity: 0, y: 20, scale: 0.95 }}
                animate={{ opacity: 1, y: 0, scale: 1 }}
                exit={{ opacity: 0, scale: 0.95 }}
                transition={{ duration: 0.3, delay: index * 0.05 }}
                className={`flex ${message.type === "user" ? "justify-end" : "justify-start"}`}
              >
                {message.type === "ai" && (
                  <div className="w-10 h-10 rounded-full bg-gradient-to-br from-purple-500 to-pink-500 flex items-center justify-center text-2xl border-2 border-yellow-300 mr-2 flex-shrink-0">
                    ✨
                  </div>
                )}
                <div
                  className={`max-w-[75%] ${
                    message.type === "user"
                      ? "bg-gradient-to-br from-yellow-400 to-orange-400 text-purple-900"
                      : "bg-purple-800/90 text-white border-2 border-yellow-300/50"
                  } rounded-2xl p-4 shadow-lg`}
                >
                  <p className="text-sm leading-relaxed font-medium">{message.content}</p>
                  <div
                    className={`text-[10px] mt-2 ${
                      message.type === "user" ? "text-purple-700" : "text-pink-200"
                    }`}
                  >
                    {message.timestamp.toLocaleTimeString("zh-CN", {
                      hour: "2-digit",
                      minute: "2-digit",
                    })}
                  </div>
                </div>
                {message.type === "user" && (
                  <div className="w-10 h-10 rounded-full bg-gradient-to-br from-cyan-400 to-blue-500 flex items-center justify-center text-2xl border-2 border-yellow-300 ml-2 flex-shrink-0">
                    😊
                  </div>
                )}
              </motion.div>
            ))}
          </AnimatePresence>

          {/* Typing Indicator */}
          {isTyping && (
            <motion.div
              initial={{ opacity: 0, y: 10 }}
              animate={{ opacity: 1, y: 0 }}
              className="flex items-start"
            >
              <div className="w-10 h-10 rounded-full bg-gradient-to-br from-purple-500 to-pink-500 flex items-center justify-center text-2xl border-2 border-yellow-300 mr-2">
                ✨
              </div>
              <div className="bg-purple-800/90 border-2 border-yellow-300/50 rounded-2xl p-4 shadow-lg">
                <div className="flex gap-1">
                  {[0, 1, 2].map((i) => (
                    <motion.div
                      key={i}
                      className="w-2 h-2 bg-yellow-300 rounded-full"
                      animate={{
                        y: [0, -8, 0],
                      }}
                      transition={{
                        duration: 0.6,
                        repeat: Infinity,
                        delay: i * 0.2,
                      }}
                    />
                  ))}
                </div>
              </div>
            </motion.div>
          )}
        </div>

        {/* Quick Questions */}
        {messages.length <= 1 && (
          <motion.div
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            className="px-4 pb-4"
          >
            <GypsyCard>
              <div className="p-4">
                <div className="flex items-center gap-2 mb-3">
                  <Lightbulb className="w-4 h-4 text-yellow-300" />
                  <span className="text-white font-bold text-sm">快速提问</span>
                </div>
                <div className="grid grid-cols-2 gap-2">
                  {quickQuestions.map((question) => (
                    <motion.button
                      key={question}
                      whileHover={{ scale: 1.05 }}
                      whileTap={{ scale: 0.95 }}
                      onClick={() => handleSendMessage(question)}
                      className="bg-purple-700/40 hover:bg-purple-700/60 border border-yellow-300/30 rounded-lg p-2 text-xs text-white font-medium transition-colors"
                    >
                      {question}
                    </motion.button>
                  ))}
                </div>
              </div>
            </GypsyCard>
          </motion.div>
        )}

        {/* Input Area */}
        <div className="p-4 pb-28">
          <GypsyCard>
            <div className="p-3">
              <div className="flex items-end gap-2">
                <div className="flex-1">
                  <textarea
                    value={inputValue}
                    onChange={(e) => setInputValue(e.target.value)}
                    onKeyPress={(e) => {
                      if (e.key === "Enter" && !e.shiftKey) {
                        e.preventDefault();
                        handleSendMessage(inputValue);
                      }
                    }}
                    placeholder="输入你的问题..."
                    className="w-full bg-purple-900/50 text-white placeholder-pink-300 rounded-xl px-4 py-3 text-sm resize-none focus:outline-none focus:ring-2 focus:ring-yellow-300 border border-yellow-300/30"
                    rows={1}
                  />
                </div>
                <motion.button
                  whileHover={{ scale: 1.1 }}
                  whileTap={{ scale: 0.9 }}
                  onClick={() => handleSendMessage(inputValue)}
                  disabled={!inputValue.trim()}
                  className="w-12 h-12 rounded-full bg-gradient-to-br from-yellow-400 to-orange-400 flex items-center justify-center shadow-lg disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  <Send className="w-5 h-5 text-purple-900" />
                </motion.button>
              </div>
            </div>
          </GypsyCard>
        </div>
      </div>
    </MobileLayout>
  );
}
