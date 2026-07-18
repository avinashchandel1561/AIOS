# AI System Design

## Multi-Agent Architecture

AIOS uses a supervisor-based multi-agent system built on LangGraph for orchestrating specialized AI agents.

### Agent Hierarchy

```
                    ┌─────────────────┐
                    │   SUPERVISOR    │
                    │  (Router/Coord) │
                    └────────┬────────┘
                             │
        ┌────────────────────┼────────────────────┐
        │          │         │         │          │
   ┌────▼───┐ ┌───▼────┐ ┌──▼───┐ ┌──▼───┐ ┌───▼────┐
   │Document│ │  Todo  │ │Fitness│ │Coding│ │Learning│
   │ Agent  │ │ Agent  │ │Agent  │ │Agent │ │ Agent  │
   └────────┘ └────────┘ └───────┘ └──────┘ └────────┘
        │          │         │         │          │
   ┌────▼───┐ ┌───▼────┐ ┌──▼───┐ ┌──▼───┐ ┌───▼────┐
   │Planner │ │Research│ │Memory│ │      │ │        │
   │ Agent  │ │ Agent  │ │Agent │ │      │ │        │
   └────────┘ └────────┘ └──────┘ └──────┘ └────────┘
```

### Agent Communication

Agents communicate via a shared state graph:
- **Messages**: Conversation history
- **Tool Results**: Output from tool executions
- **Memory**: Retrieved context from long-term memory
- **Metadata**: Routing decisions and agent status

## RAG Pipeline

```
Document → Load → Chunk → Embed → Store (Qdrant)
                                        │
Query → Embed → Retrieve → Rerank → Generate → Response
```

### Components
1. **Loader** - Multi-format document parsing (PDF, DOCX, TXT, Web)
2. **Chunker** - Semantic chunking with overlap
3. **Embedder** - OpenAI text-embedding-3-small (1536 dims)
4. **Retriever** - Qdrant vector similarity search
5. **Reranker** - Cross-encoder reranking for precision
6. **Generator** - GPT-4o with cited sources

## Memory System

- **Short-term**: Session-based conversation buffer
- **Long-term**: Vector-stored user preferences and facts
- **Episodic**: Event-based memory retrieval
- **Working**: Active context for current task

## MCP Integration

AIOS exposes capabilities via Model Context Protocol:
- **Tools**: Document search, task creation, fitness logging
- **Resources**: User data, document content, conversation history
- **Prompts**: Pre-built prompt templates for common tasks

## Model Configuration

| Use Case | Model | Context |
|----------|-------|---------|
| Chat/Reasoning | GPT-4o | 128K |
| Embeddings | text-embedding-3-small | 8K |
| Fast Tasks | GPT-4o-mini | 128K |
| Code Generation | GPT-4o | 128K |
