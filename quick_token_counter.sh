#!/bin/bash

# Quick Token Counter für Ollama mit tiktoken
# Verwendung: ./quick_token_counter.sh "Your prompt here"

PROMPT="${1:-def binary_search(arr, target):}"
MODEL="${2:-kimi-dev}"

echo "🚀 Quick Token Benchmark"
echo "Model: $MODEL"
echo "Prompt: $PROMPT"
echo ""

# Python One-Liner für Token-Zählung + Ollama
python3 -c "
import time
import tiktoken
import subprocess
import sys

# Token-Encoding (GPT-2 als Approximation für Qwen2)
encoding = tiktoken.get_encoding('gpt2')
prompt = '''$PROMPT'''
input_tokens = len(encoding.encode(prompt))

print(f'📝 Input tokens: {input_tokens}')

# Ollama mit Zeitmessung
start_time = time.time()
result = subprocess.run(['ollama', 'run', '$MODEL', prompt], 
                       capture_output=True, text=True)
end_time = time.time()

if result.returncode == 0:
    output = result.stdout.strip()
    output_tokens = len(encoding.encode(output))
    total_time = end_time - start_time
    tokens_per_second = output_tokens / total_time
    
    print(f'📤 Output tokens: {output_tokens}')
    print(f'⏱️  Total time: {total_time:.2f}s')
    print(f'🚀 Tokens/second: {tokens_per_second:.2f}')
    print(f'📊 Input/Output ratio: {output_tokens/input_tokens:.1f}x')
    print()
    print('📋 Output preview:')
    print(output[:200] + ('...' if len(output) > 200 else ''))
else:
    print(f'❌ Error: {result.stderr}')
"
