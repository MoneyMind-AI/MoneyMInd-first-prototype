import { createContext, useContext, useState } from "react";

export interface User {
  name: string;
  email: string;
  balance: number;
  level: number; // 0–100 финансовый счёт
  age?: number;
}

interface UserContextType {
  user: User | null;
  login: (email: string, password: string) => boolean;
  register: (data: {
    name: string;
    email: string;
    password: string;
    balance: number;
    age?: number;
  }) => void;
  logout: () => void;
  updateBalance: (balance: number) => void;
}

const UserContext = createContext<UserContextType | null>(null);
const STORAGE_KEY = "financeai_user";

/** "AI-магия": уровень зависит от баланса + имени, выглядит как анализ */
function calcLevel(name: string, balance: number): number {
  const nameSeed = name.split("").reduce((a, c) => a + c.charCodeAt(0), 0) % 18;
  const balanceFactor = Math.min(Math.floor(balance / 350), 52);
  return Math.min(balanceFactor + nameSeed + 26, 95);
}

export function UserProvider({ children }: { children: React.ReactNode }) {
  const [user, setUser] = useState<User | null>(() => {
    try {
      const s = localStorage.getItem(STORAGE_KEY);
      return s ? JSON.parse(s) : null;
    } catch {
      return null;
    }
  });

  const saveUser = (u: User | null) => {
    setUser(u);
    if (u) localStorage.setItem(STORAGE_KEY, JSON.stringify(u));
    else localStorage.removeItem(STORAGE_KEY);
  };

  const login = (email: string, password: string): boolean => {
    if (password.length < 4) return false;
    const stored = localStorage.getItem(STORAGE_KEY);
    if (stored) {
      const u: User = JSON.parse(stored);
      if (u.email.toLowerCase() === email.toLowerCase()) {
        setUser(u);
        return true;
      }
    }
    // Demo-режим: любые валидные данные
    const demoUser: User = {
      name: email.split("@")[0],
      email,
      balance: 12500,
      level: 62,
    };
    saveUser(demoUser);
    return true;
  };

  const register = (data: {
    name: string;
    email: string;
    password: string;
    balance: number;
    age?: number;
  }) => {
    const newUser: User = {
      name: data.name,
      email: data.email,
      balance: data.balance,
      level: calcLevel(data.name, data.balance),
      age: data.age,
    };
    saveUser(newUser);
  };

  const logout = () => saveUser(null);

  const updateBalance = (balance: number) => {
    if (user) saveUser({ ...user, balance });
  };

  return (
    <UserContext.Provider value={{ user, login, register, logout, updateBalance }}>
      {children}
    </UserContext.Provider>
  );
}

export function useUser() {
  const ctx = useContext(UserContext);
  if (!ctx) throw new Error("useUser must be inside UserProvider");
  return ctx;
}
