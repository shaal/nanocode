# Implementation Plan

Last updated: [Run planning mode to generate]
Status: NOT_STARTED

## Overview

This file tracks the implementation progress. Run `./loop.sh plan` to analyze specs and generate tasks.

## How It Works

1. **Planning Mode** (`./loop.sh plan`):
   - Reads all specs from `specs/` directory
   - Analyzes existing code in `src/`
   - Generates/updates this task list

2. **Build Mode** (`./loop.sh build`):
   - Picks the first uncompleted task
   - Implements it fully
   - Validates and commits
   - Marks task complete
   - Exits (loop restarts for next task)

## Completed Tasks

*Tasks completed by Ralph will appear here*

## Current Sprint

*Priority tasks will appear here after running planning mode*

## Backlog

*Lower priority tasks will appear here*

---

## Getting Started

1. Add your specifications to the `specs/` directory
2. Run `./loop.sh plan` to generate tasks
3. Run `./loop.sh build` to start building
4. Watch Ralph work!

Example:
```bash
# First, plan the work
./loop.sh plan

# Then, let Ralph build (runs in a loop)
./loop.sh build

# Or limit iterations
RALPH_MAX_LOOPS=5 ./loop.sh build
```
