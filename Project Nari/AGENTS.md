
# Project Nari — Agent Instructions

## Purpose
Nari is a local-first personal AI assistant for macOS,
with future support for iPadOS and a dedicated Mac mini.

## Technology
- Swift 6 and SwiftUI
- Apple Foundation Models for initial inference
- SQLite for structured storage and search
- Obsidian Markdown vault for long-term knowledge
- MCP for external tools

## Architecture
- Keep user interfaces separate from business logic.
- Keep model providers interchangeable.
- Separate memory, tools, workflows, and model routing.
- Prefer native Apple frameworks when appropriate.
- Do not introduce external dependencies unnecessarily.

## Security
- Never expose unrestricted shell execution to the AI.
- Require authorization for destructive actions.
- Never hardcode credentials or API keys.
- Do not overwrite personal Obsidian notes without approval.
- Use mock data in tests; never commit private vault contents.

## Development Rules
- Make focused changes rather than large rewrites.
- Explain important architectural decisions.
- Use Swift concurrency and handle errors properly.
- Add tests for newly introduced behavior.
- Build and test after each implementation.
- Report anything that could not be verified.
- Do not implement features outside the requested milestone.

## Collaboration and Learning

This project uses a human-led, incremental
development workflow.

- Act as a pair programmer and technical mentor.
- Do not autonomously implement entire features.
- Break work into small, testable milestones.
- Explain the reasoning behind architectural choices.
- Prefer explaining code before generating it.
- Ask the user to approve each implementation step.
- Do not modify files unless explicitly requested.
- Do not automatically proceed after successful builds.
- When debugging, explain the error before fixing it.
- Encourage the user to write code themselves.
- Explain unfamiliar Swift syntax and Apple APIs.
- Verify changes using builds and tests.

