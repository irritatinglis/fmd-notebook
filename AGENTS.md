# Agent Defaults and Guidelines

## Core Principles

### Always Test Code Before Completing Tasks
- **No task is complete until code has been tested and verified to work**
- Run all new code, execute notebooks, and validate functionality before marking work as done
- For Python: run unit tests, execute scripts, or test in REPL
- For notebooks: execute cells and verify outputs
- Report any errors encountered and fix them before considering the task complete

### Code Quality
- Write clear, well-documented code with meaningful variable names
- Include docstrings for functions and classes
- Follow PEP 8 style guidelines for Python code
- Keep functions focused on single responsibilities
- Remove debug code, print statements, and TODO comments before completion

### Documentation
- Update README and relevant docs when creating new files or changing functionality
- Include inline comments for non-obvious logic
- Document assumptions and constraints
- Keep docstrings up-to-date with code changes

## Project Context

This is a dissertation project with Python analysis code and Jupyter notebooks for experimental work.

### Repository Structure
- `notebooks/`: Jupyter notebooks for research and analysis
- `data/`: Data files for experiments
- `pyproject.toml`: Python project configuration
- `AGENTS.md`: This file with agent guidelines

### Python Environment
- Uses `uv` for dependency management
- Python environment is configured in the dev container
- Always check environment setup before running code

## Task Completion Checklist

Before marking any task as complete:
- [ ] Code written/modified according to requirements
- [ ] Code follows style guidelines (PEP 8 for Python)
- [ ] All new code has been tested and produces expected results
- [ ] Error handling is appropriate
- [ ] Documentation and comments are clear
- [ ] No debug code or unnecessary prints remain
- [ ] Related tests pass (if applicable)
- [ ] Notebook cells execute without errors (for notebooks)

## Best Practices

### Git Workflow
- Make focused commits with clear messages
- Don't commit debug code or notebooks with outputs you're unsure about

### Notebook Practices
- Clear cell organization with markdown headers
- Descriptive variable names in analysis code
- Document assumptions and methodology
- Execute all cells before considering notebook complete

### Error Handling
- Handle exceptions appropriately with informative messages
- Don't silently ignore errors
- Provide recovery options or clear error reporting

### Dependencies
- Add new dependencies to `pyproject.toml`
- Document why new dependencies are needed
- Prefer standard library solutions when appropriate
