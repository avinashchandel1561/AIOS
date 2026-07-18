# LLM Integration

## Purpose
Language model provider abstraction and management.

## Responsibilities
- Multi-provider LLM integration (OpenAI, Anthropic)
- Token management and cost tracking
- Retry logic and fallback providers
- Streaming response handling

## Future Modules
- `openai_provider.py` - OpenAI API integration
- `anthropic_provider.py` - Anthropic API integration
- `provider_factory.py` - Provider selection
- `token_counter.py` - Token usage tracking
