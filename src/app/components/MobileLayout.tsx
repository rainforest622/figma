import { ReactNode } from "react";
import { motion } from "motion/react";
import { Home, Sparkles, Target, MessageCircle, TrendingUp } from "lucide-react";
import { useNavigate, useLocation } from "react-router";

interface MobileLayoutProps {
  children: ReactNode;
}

export function MobileLayout({ children }: MobileLayoutProps) {
  const navigate = useNavigate();
  const location = useLocation();

  const navItems = [
    { icon: Home, label: "主页", path: "/" },
    { icon: Sparkles, label: "技能树", path: "/skill-universe" },
    { icon: TrendingUp, label: "能力", path: "/ability-radar" },
    { icon: Target, label: "职业", path: "/career-match" },
    { icon: MessageCircle, label: "导师", path: "/ai-tutor" },
  ];

  return (
    <div className="relative min-h-screen bg-gradient-to-br from-purple-900 via-pink-800 to-orange-700 overflow-hidden">
      {/* Decorative background elements */}
      <div className="absolute inset-0 overflow-hidden pointer-events-none">
        <motion.div
          className="absolute top-10 right-10 text-yellow-300 opacity-40"
          animate={{
            rotate: 360,
            scale: [1, 1.2, 1],
          }}
          transition={{
            rotate: { duration: 20, repeat: Infinity, ease: "linear" },
            scale: { duration: 3, repeat: Infinity, ease: "easeInOut" },
          }}
        >
          <svg width="60" height="60" viewBox="0 0 24 24" fill="currentColor">
            <path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z" />
          </svg>
        </motion.div>

        <motion.div
          className="absolute top-40 left-5 text-cyan-300 opacity-30"
          animate={{
            y: [0, -20, 0],
            rotate: [0, 10, 0],
          }}
          transition={{
            duration: 4,
            repeat: Infinity,
            ease: "easeInOut",
          }}
        >
          <svg width="40" height="40" viewBox="0 0 24 24" fill="currentColor">
            <circle cx="12" cy="12" r="5" />
            <path d="M12 1v6m0 6v6m11-11h-6m-6 0H1" stroke="currentColor" strokeWidth="2" fill="none" />
          </svg>
        </motion.div>

        <motion.div
          className="absolute bottom-32 right-8 text-pink-300 opacity-40"
          animate={{
            scale: [1, 1.3, 1],
            rotate: [0, 180, 360],
          }}
          transition={{
            duration: 8,
            repeat: Infinity,
            ease: "easeInOut",
          }}
        >
          <svg width="50" height="50" viewBox="0 0 24 24" fill="currentColor">
            <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z" />
          </svg>
        </motion.div>

        {/* Sparkles */}
        {[...Array(8)].map((_, i) => (
          <motion.div
            key={i}
            className="absolute text-yellow-200 opacity-60"
            style={{
              left: `${Math.random() * 100}%`,
              top: `${Math.random() * 100}%`,
            }}
            animate={{
              scale: [0, 1, 0],
              opacity: [0, 1, 0],
            }}
            transition={{
              duration: 2 + Math.random() * 2,
              repeat: Infinity,
              delay: Math.random() * 2,
            }}
          >
            ✨
          </motion.div>
        ))}
      </div>

      {/* Main content */}
      <div className="relative z-10 pb-24 max-w-md mx-auto min-h-screen">
        {children}
      </div>

      {/* Bottom Navigation */}
      <motion.div
        initial={{ y: 100 }}
        animate={{ y: 0 }}
        className="fixed bottom-0 left-0 right-0 z-50 flex justify-center"
      >
        <div className="w-full max-w-md mx-4 mb-4 bg-gradient-to-r from-purple-600 via-pink-500 to-orange-500 rounded-full shadow-2xl shadow-purple-500/50 border-4 border-yellow-300/30 p-1">
          <div className="bg-purple-900/90 backdrop-blur-lg rounded-full px-2 py-3">
            <div className="flex items-center justify-around">
              {navItems.map((item) => {
                const isActive = location.pathname === item.path;
                return (
                  <motion.button
                    key={item.path}
                    onClick={() => navigate(item.path)}
                    className="relative flex flex-col items-center gap-1 px-3 py-2"
                    whileTap={{ scale: 0.9 }}
                  >
                    {isActive && (
                      <motion.div
                        layoutId="activeTab"
                        className="absolute inset-0 bg-gradient-to-br from-yellow-400 to-orange-400 rounded-2xl"
                        transition={{ type: "spring", bounce: 0.3, duration: 0.6 }}
                      />
                    )}
                    <div className="relative z-10">
                      <item.icon
                        className={`w-6 h-6 transition-colors ${
                          isActive ? "text-purple-900" : "text-yellow-200"
                        }`}
                        strokeWidth={2.5}
                      />
                    </div>
                    <span
                      className={`relative z-10 text-[10px] font-bold transition-colors ${
                        isActive ? "text-purple-900" : "text-yellow-200"
                      }`}
                    >
                      {item.label}
                    </span>
                  </motion.button>
                );
              })}
            </div>
          </div>
        </div>
      </motion.div>
    </div>
  );
}
