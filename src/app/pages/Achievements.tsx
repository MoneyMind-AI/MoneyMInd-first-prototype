import { motion } from "motion/react";
import { Shield, Flame, AlertTriangle, Star, Target, TrendingUp } from "lucide-react";

const LEVEL = 62;
const LEVEL_MAX = 100;

const achievements = [
  {
    id: "1",
    icon: <Shield size={24} />,
    title: "Контроль расходов",
    desc: "3 дня без лишних трат",
    status: "success",
    unlocked: true,
    xp: "+15 XP",
  },
  {
    id: "2",
    icon: <Flame size={24} />,
    title: "Экономист",
    desc: "Сэкономил 1 000 сом",
    status: "success",
    unlocked: true,
    xp: "+20 XP",
  },
  {
    id: "3",
    icon: <Star size={24} />,
    title: "Первый шаг",
    desc: "Добавил первую трату",
    status: "success",
    unlocked: true,
    xp: "+5 XP",
  },
  {
    id: "4",
    icon: <AlertTriangle size={24} />,
    title: "Риск",
    desc: "Траты слишком быстрые",
    status: "warning",
    unlocked: true,
    xp: "−10 XP",
  },
  {
    id: "5",
    icon: <Target size={24} />,
    title: "Снайпер бюджета",
    desc: "Держи бюджет 7 дней",
    status: "locked",
    unlocked: false,
    xp: "+30 XP",
    progress: 3,
    total: 7,
  },
  {
    id: "6",
    icon: <TrendingUp size={24} />,
    title: "Инвестор",
    desc: "Сэкономь 10 000 сом",
    status: "locked",
    unlocked: false,
    xp: "+50 XP",
    progress: 1000,
    total: 10000,
  },
];

const STATS = [
  { label: "Дней без переборов", value: "3", color: "#10b981" },
  { label: "Сэкономлено", value: "1 000 с", color: "#10b981" },
  { label: "Трат сегодня", value: "2", color: "#f59e0b" },
  { label: "Достижений", value: "3/6", color: "#7c3aed" },
];

const STATUS_CONFIG = {
  success: {
    bg: "rgba(16, 185, 129, 0.12)",
    border: "rgba(16, 185, 129, 0.35)",
    iconBg: "rgba(16, 185, 129, 0.2)",
    iconColor: "#10b981",
    labelColor: "#6ee7b7",
  },
  warning: {
    bg: "rgba(239, 68, 68, 0.1)",
    border: "rgba(239, 68, 68, 0.35)",
    iconBg: "rgba(239, 68, 68, 0.2)",
    iconColor: "#ef4444",
    labelColor: "#fca5a5",
  },
  locked: {
    bg: "rgba(255,255,255,0.03)",
    border: "rgba(255,255,255,0.07)",
    iconBg: "rgba(255,255,255,0.08)",
    iconColor: "#4b5563",
    labelColor: "#374151",
  },
};

export default function Achievements() {
  return (
    <div className="pb-28 px-4 pt-6 space-y-5">
      {/* Header */}
      <motion.div
        initial={{ opacity: 0, y: -20 }}
        animate={{ opacity: 1, y: 0 }}
      >
        <h1 style={{ color: "white", fontSize: "22px", fontWeight: 700 }}>
          Твои достижения 🏆
        </h1>
        <p style={{ color: "#6b7280", fontSize: "13px" }}>
          Зарабатывай XP и повышай уровень
        </p>
      </motion.div>

      {/* Level Card */}
      <motion.div
        initial={{ opacity: 0, scale: 0.95 }}
        animate={{ opacity: 1, scale: 1 }}
        transition={{ delay: 0.1 }}
        className="rounded-2xl p-5"
        style={{
          background: "linear-gradient(135deg, #1a0a3a 0%, #0d1540 100%)",
          border: "1px solid rgba(124, 58, 237, 0.4)",
          boxShadow: "0 8px 32px rgba(124, 58, 237, 0.2)",
        }}
      >
        <div className="flex items-center justify-between mb-3">
          <div>
            <p style={{ color: "#a78bfa", fontSize: "12px" }}>Финансовый уровень</p>
            <div className="flex items-baseline gap-1 mt-0.5">
              <span style={{ color: "white", fontSize: "32px", fontWeight: 800 }}>
                {LEVEL}
              </span>
              <span style={{ color: "#6b7280", fontSize: "16px" }}>/ {LEVEL_MAX}</span>
            </div>
          </div>
          <div
            className="w-16 h-16 rounded-2xl flex items-center justify-center"
            style={{
              background: "linear-gradient(135deg, #7c3aed, #3b82f6)",
              boxShadow: "0 4px 16px rgba(124,58,237,0.5)",
            }}
          >
            <span style={{ fontSize: "32px" }}>💎</span>
          </div>
        </div>
        <div
          className="h-3 rounded-full overflow-hidden"
          style={{ background: "rgba(255,255,255,0.08)" }}
        >
          <motion.div
            initial={{ width: 0 }}
            animate={{ width: `${LEVEL}%` }}
            transition={{ duration: 1.2, ease: "easeOut", delay: 0.3 }}
            className="h-full rounded-full relative"
            style={{
              background: "linear-gradient(90deg, #7c3aed, #3b82f6, #06b6d4)",
            }}
          >
            <div
              className="absolute right-0 top-0 h-full w-4 opacity-60"
              style={{
                background: "linear-gradient(90deg, transparent, white)",
                filter: "blur(2px)",
              }}
            />
          </motion.div>
        </div>
        <p style={{ color: "#6b7280", fontSize: "12px", marginTop: "6px" }}>
          ещё <span style={{ color: "#a78bfa" }}>{LEVEL_MAX - LEVEL} XP</span> до уровня{" "}
          <span style={{ color: "#a78bfa" }}>Diamond</span> 💎
        </p>
      </motion.div>

      {/* Stats Row */}
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.2 }}
        className="grid grid-cols-2 gap-2"
      >
        {STATS.map((s, i) => (
          <motion.div
            key={s.label}
            initial={{ opacity: 0, scale: 0.9 }}
            animate={{ opacity: 1, scale: 1 }}
            transition={{ delay: 0.2 + i * 0.07 }}
            className="rounded-xl p-3 text-center"
            style={{
              background: "rgba(18, 18, 40, 0.9)",
              border: "1px solid rgba(124, 58, 237, 0.15)",
            }}
          >
            <p style={{ color: s.color, fontSize: "20px", fontWeight: 800 }}>{s.value}</p>
            <p style={{ color: "#6b7280", fontSize: "10px", marginTop: "2px" }}>{s.label}</p>
          </motion.div>
        ))}
      </motion.div>

      {/* Achievements */}
      <div>
        <h3 style={{ color: "#9ca3af", fontSize: "13px", marginBottom: "10px" }}>
          ДОСТИЖЕНИЯ
        </h3>
        <div className="space-y-3">
          {achievements.map((ach, i) => {
            const cfg = STATUS_CONFIG[ach.status as keyof typeof STATUS_CONFIG];
            return (
              <motion.div
                key={ach.id}
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: 0.3 + i * 0.08 }}
                className="rounded-2xl p-4 flex items-center gap-4"
                style={{
                  background: cfg.bg,
                  border: `1px solid ${cfg.border}`,
                  opacity: ach.status === "locked" ? 0.6 : 1,
                }}
              >
                <div
                  className="w-12 h-12 rounded-xl flex items-center justify-center flex-shrink-0"
                  style={{
                    background: cfg.iconBg,
                    color: cfg.iconColor,
                  }}
                >
                  {ach.icon}
                </div>
                <div className="flex-1 min-w-0">
                  <div className="flex items-center gap-2">
                    <p
                      style={{
                        color: ach.status === "locked" ? "#4b5563" : "white",
                        fontWeight: 600,
                        fontSize: "14px",
                      }}
                    >
                      {ach.status === "locked" ? "🔒 " : ""}
                      {ach.title}
                    </p>
                    <span
                      className="px-2 py-0.5 rounded-full"
                      style={{
                        background: ach.status === "locked" ? "transparent" : "rgba(255,255,255,0.07)",
                        color: cfg.labelColor,
                        fontSize: "11px",
                        border: ach.status !== "locked" ? `1px solid ${cfg.border}` : "none",
                      }}
                    >
                      {ach.xp}
                    </span>
                  </div>
                  <p
                    style={{
                      color: ach.status === "locked" ? "#374151" : "#9ca3af",
                      fontSize: "12px",
                      marginTop: "2px",
                    }}
                  >
                    {ach.desc}
                  </p>
                  {ach.status === "locked" && ach.progress !== undefined && ach.total && (
                    <div className="mt-2">
                      <div
                        className="h-1.5 rounded-full overflow-hidden"
                        style={{ background: "rgba(255,255,255,0.08)" }}
                      >
                        <motion.div
                          initial={{ width: 0 }}
                          animate={{ width: `${(ach.progress / ach.total) * 100}%` }}
                          transition={{ duration: 0.8, delay: 0.4 + i * 0.08 }}
                          className="h-full rounded-full"
                          style={{ background: "#7c3aed" }}
                        />
                      </div>
                      <p style={{ color: "#4b5563", fontSize: "10px", marginTop: "3px" }}>
                        {typeof ach.progress === "number" && ach.progress >= 1000
                          ? `${ach.progress.toLocaleString()} / ${ach.total.toLocaleString()} сом`
                          : `${ach.progress} / ${ach.total} дней`}
                      </p>
                    </div>
                  )}
                </div>
                {ach.unlocked && ach.status === "success" && (
                  <div
                    className="w-7 h-7 rounded-full flex items-center justify-center flex-shrink-0"
                    style={{ background: "rgba(16, 185, 129, 0.2)" }}
                  >
                    <span style={{ fontSize: "14px" }}>✓</span>
                  </div>
                )}
              </motion.div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
