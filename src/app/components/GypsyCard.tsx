import { ReactNode } from "react";
import { motion } from "motion/react";

interface GypsyCardProps {
  children: ReactNode;
  className?: string;
  delay?: number;
}

export function GypsyCard({ children, className = "", delay = 0 }: GypsyCardProps) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 20, rotate: -2 }}
      animate={{ opacity: 1, y: 0, rotate: 0 }}
      transition={{ duration: 0.6, delay }}
      whileHover={{ scale: 1.02, rotate: 1 }}
      className={`relative ${className}`}
    >
      {/* Decorative corners */}
      <div className="absolute -top-2 -left-2 w-6 h-6 border-t-4 border-l-4 border-yellow-300 rounded-tl-lg" />
      <div className="absolute -top-2 -right-2 w-6 h-6 border-t-4 border-r-4 border-yellow-300 rounded-tr-lg" />
      <div className="absolute -bottom-2 -left-2 w-6 h-6 border-b-4 border-l-4 border-yellow-300 rounded-bl-lg" />
      <div className="absolute -bottom-2 -right-2 w-6 h-6 border-b-4 border-r-4 border-yellow-300 rounded-br-lg" />

      {/* Card content */}
      <div className="relative bg-gradient-to-br from-purple-800/90 to-pink-800/90 backdrop-blur-sm rounded-2xl border-2 border-yellow-300/50 shadow-xl shadow-purple-900/50">
        {/* Inner glow */}
        <div className="absolute inset-0 bg-gradient-to-br from-yellow-300/10 to-transparent rounded-2xl pointer-events-none" />
        
        {/* Content */}
        <div className="relative z-10">
          {children}
        </div>
      </div>
    </motion.div>
  );
}
