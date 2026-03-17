import { createBrowserRouter } from "react-router";
import { Home } from "./pages/Home";
import { SkillUniverse } from "./pages/SkillUniverse";
import { AbilityRadar } from "./pages/AbilityRadar";
import { CareerMatch } from "./pages/CareerMatch";
import { AITutor } from "./pages/AITutor";

export const router = createBrowserRouter([
  {
    path: "/",
    Component: Home,
  },
  {
    path: "/skill-universe",
    Component: SkillUniverse,
  },
  {
    path: "/ability-radar",
    Component: AbilityRadar,
  },
  {
    path: "/career-match",
    Component: CareerMatch,
  },
  {
    path: "/ai-tutor",
    Component: AITutor,
  },
]);
