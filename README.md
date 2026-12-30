# LEVEL 1 – PERSONAL CONFIGURATION

Your machine-wide preferences, shared across your projects.
~/.claude/

# LEVEL 2 – PROJECT CONFIGURATION

Instructions and tools specific to EmployeeManagement.
EmployeeManagement/.claude/

# LEVEL 3 – SESSION AND EXECUTION CONTEXT

Current task, selected permissions, active skills, agent delegation and execution.
Claude Code session


## PART 2 – Personal configuration

2. **Personal CLAUDE.md -** This file contains instructions that should apply to your work across projects.

3. **Personal settings.json -** This file manages your personal Claude Code preferences. Unlike CLAUDE.md, which contains natural-language instructions, settings.json contains actual configuration.

4. **Project configuration:** AGENTS.md and CLAUDE.md - These two files serve different purposes.

4. **What is AGENTS.md? :** AGENTS.md is a shared instruction-file convention used by multiple AI coding tools. It is useful when you want the same engineering standards to be understood by different assistants, rather than maintaining completely separate instructions for every tool.

4. **What is CLAUDE.md? -** CLAUDE.md is Claude Code's project-specific instruction file. It can contain: Project architecture, Framework versions, Coding standards, Database conventions, Build and test commands, Security requirements and Feature implementation workflows.

5. **Project .claude/settings.json -** This is where you configure the team's shared behaviour.

6. **Project .claude/settings.local.json -** This is for your personal overrides within one project.


## PART 3 – Rules: Give Claude instructions based on the files it modifies

7. **Understanding .claude/rules/ -** Imagine your application has 200 C# files.
- You do not necessarily want every database instruction loaded when Claude is modifying a controller.
- Rules allow you to separate instructions by responsibility and optionally by file path.


## PART 4 – Skills: Create reusable engineering workflows

8. **What are Claude Code skills?** A skill is a reusable set of instructions that tells Claude how to perform a particular type of work. Think of it as a standard operating procedure for your development team.


## PART 5 – Subagents: Build a team of specialised AI engineers

9. **What are subagents?** A subagent is a specialized assistant that Claude can delegate work to. Think of it as having a small engineering team working alongside your main Claude Code session.

For EmployeeManagement, we can establish the following team:

MAIN AGENT – SOFTWARE ARCHITECT
Understands requirements, coordinates implementation and reviews overall delivery.

- .NET Architect
Architecture and dependencies

- EF Core Specialist
Database and SQL

- Security Reviewer
OWASP and authorization

- Test Engineer
Unit and integration tests

- Independent Code Reviewer
Finds defects and reports recommendations without changing so


## PART 6 – Hooks: Automate engineering quality checks

10. **What are hooks?** A hook is an automated action triggered by an event in Claude Code.

Unlike a skill, which tells Claude what procedure to follow, a hook executes a configured action at a particular lifecycle event.


| Event |                 Possible action |
| --- | --- |
|SessionStart	    |  Display project information|
|UserPromptSubmit  |   Validate or enrich a prompt|
|PreToolUse	  |   Block a prohibited operation|
|PostToolUse	 |    Format modified C# files|
|PostToolUseFailure |  Record failed tool operations|
|Stop	        |     Run final quality checks|
|Notification	  |   Notify you when input is required|


## PART 7 – MCP: Connect Claude to external tools and systems

11. What is MCP? MCP stands for Model Context Protocol. It allows Claude Code to communicate with external systems through standardised tools and resources.
- Without MCP, Claude primarily works with files and commands available in your local environment.
- With MCP, you can provide controlled access to external systems.


## PART 8 – Auto Memory: Allow Claude to retain project learnings

12. What is Auto Memory? Auto Memory is different from CLAUDE.md.
These are useful project learnings.


## PART 9 – Git Integration and Version Control

13. Use Git as your safety net - Claude Code can work directly with Git.

13.7 Use Git worktrees for parallel development - An advanced technique is Git worktrees.

- Each worktree can have its own branch and Claude Code session.
- This allows you to work on separate features without switching branches in the same working directory.

git worktree add `../EmployeeManagement-Employee ` -b feature/employee-crud

git worktree add `../EmployeeManagement-Department` -b feature/department-crud

git worktree add `../EmployeeManagement-Authentication` -b feature/authentication

git worktree add `../EmployeeManagement-Tests` -b feature/automated-tests



## PART 10 – Plan Mode: Make Claude think before modifying files

14. What is Plan Mode? Plan Mode is one of the most useful features for professional software development.
It allows Claude to investigate and propose an implementation without making source-code changes.



## PART 11 - Final architectural recommendation - There is one principle I particularly want you to take away.

Do not confuse the different responsibilities of these components:

|Component	|	Its job|
| --- | --- |
|AGENTS.md	|	Portable engineering instructions|
|CLAUDE.md	|	Claude-specific project context|
|settings.json	|	Configuration and permissions|
|settings.local.json |	Personal project overrides|
|rules/		|	File-specific coding standards|
|skills/		|	Reusable engineering procedures|
|agents/		|	Specialised AI workers|
|hooks/		|	Deterministic automated actions|
|.mcp.json	|	External tool connections|
|Auto Memory	|	Learned project context|
|Git		|	Version control and recovery|
|Plan Mode	|	Analyse before implementation|


**The ideal relationship is:**
- Instructions tell Claude what standards to follow.
- Rules tell Claude which standards apply to which files.
- Skills tell Claude how to perform repeatable tasks.
- Agents tell Claude which specialised responsibility to delegate.
- Hooks tell Claude Code which automated actions to execute.
- MCP gives Claude access to external systems.
- Git gives you control over changes and recovery.
- Plan Mode helps Claude design before implementing.



