# AI Robot Planning — PDDL & Downward Refinement

**CSE 571 · Artificial Intelligence · Arizona State University · Fall 2025**

> STRIPS-based task planning using PDDL domain and problem files, solved with the Fast Downward planner. Implemented two robot worlds — BookWorld and CafeWorld — with typed predicates, action schemas, and automated plan generation via A* search with blind heuristic.

---

## Overview

This project implements **AI task planning** using PDDL (Planning Domain Definition Language) for two robot manipulation scenarios. The Fast Downward planner solves each problem by searching the state space and generating an optimal action sequence. This work connects classical AI planning directly to robotics — the same STRIPS framework used here underlies motion planning in autonomous systems.

---

## Repository Structure
```
.
├── domain_bookWorld.pddl       # BookWorld domain — robot, books, locations
├── problem_bookWorld.pddl      # BookWorld problem instance
├── domain_cafeWorld.pddl       # CafeWorld domain — robot, food, locations
├── problem_cafeWorld.pddl      # CafeWorld problem instance
├── plan_bookWorld.txt           # Fast Downward planner output — BookWorld
├── bookWorld_human.txt          # Human-readable plan — BookWorld
├── cafeWorld_human.txt          # Human-readable plan — CafeWorld
├── results.csv                  # Downward refinement results
├── results_bookWorld.csv        # BookWorld planning metrics
├── results_cafeWorld.csv        # CafeWorld planning metrics
└── README.md
```

---

## Domains

### BookWorld

A robot navigates between locations, picks up books into a basket, and delivers them.

**Types:** `robot`, `book`, `location`

**Predicates:**
- `(Robot_At ?r ?l)` — robot is at location
- `(Book_At ?b ?l)` — book is at location
- `(Empty_Basket ?r)` — robot's basket is empty
- `(In_Basket ?b)` — book is in the basket

**Actions:** `move`, `pick`, `place`

**Optimal plan (3 steps):**
```
pick   b1 r1 l1
move   r1 l1 l2
place  b1 r1 l2
```

### CafeWorld

A robot navigates a cafe, picks up food items, and delivers them to target locations.

**Types:** `robot`, `food`, `location`

**Predicates:**
- `(At_Robot ?r ?l)` — robot position
- `(At_Food ?f ?l)` — food position
- `(Holding_None ?r)` — robot has empty hands
- `(Holding ?r ?f)` — robot holds food item

**Actions:** `move`, `pick_food`, `place_food`

---

## Planner Results

Fast Downward with A* search and blind heuristic:

| Metric | BookWorld |
|---|---|
| Plan length | 3 steps |
| Plan cost | 3 |
| States expanded | 5 |
| States evaluated | 5 |
| Search time | 0.000393s |
| Total planner time | 0.24s |
| Peak memory | 9108 KB |

**Downward refinement actions verified:**
- `MoveF` — forward movement primitive
- `Pick` — object pickup
- `Place` — object placement

---

## Setup & Usage

### Requirements
```bash
# Fast Downward planner (included in course VM)
# Python 3, ROS Noetic (catkin workspace)
cd ~/catkin_ws/src/
git clone <repo_url> hw2
```

### Run the planner
```bash
# BookWorld
python3 -m translate domain_bookWorld.pddl problem_bookWorld.pddl
./downward --search 'astar(blind())'

# CafeWorld
python3 -m translate domain_cafeWorld.pddl problem_cafeWorld.pddl
./downward --search 'astar(blind())'
```

---

## Concepts Covered

- **STRIPS planning** — state-space search with typed predicates and action schemas
- **PDDL syntax** — domain and problem file structure, requirements, types, actions
- **Fast Downward** — state-of-the-art planner using A* with admissible heuristics
- **Downward refinement** — decomposing high-level PDDL actions into executable robot primitives
- **Plan validation** — verifying preconditions and effects across action sequences

---

## Connection to Robotics

PDDL task planning is the symbolic layer in modern robot autonomy stacks — it sits above motion planning (RRT, A*) and below natural language interfaces (LLMs). The same action schema concepts used here appear in ROS MoveIt task planning, behavior trees for autonomous robots, and LLM tool-calling frameworks.

---

## Course Info

- **Course:** CSE 571 — Artificial Intelligence
- **University:** Arizona State University, Tempe AZ
- **Semester:** Fall 2025
