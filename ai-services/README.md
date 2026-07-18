# AI Services - Multi-Agent System

## Purpose
Autonomous AI agent orchestration system with RAG, memory, and MCP capabilities.

## Responsibilities
- Multi-agent task routing and orchestration
- RAG pipeline for document intelligence
- Long-term memory management
- Tool execution via MCP protocol
- LLM integration (OpenAI, Anthropic)
- Workflow automation with LangGraph

## Tech Stack
- **Orchestration**: LangGraph
- **LLM**: OpenAI GPT-4o, Anthropic Claude
- **Embeddings**: text-embedding-3-small
- **Vector Store**: Qdrant
- **MCP**: Model Context Protocol

## Architecture
```
ai-services/
├── agents/         # Specialized AI agents
├── rag/            # RAG pipeline components
├── memory/         # Long-term memory system
├── llm/            # LLM provider integration
├── prompts/        # Prompt templates
├── tools/          # Agent tools
├── workflows/      # LangGraph workflows
├── mcp/            # MCP client/server
└── authentication/ # Agent auth and permissions
```
