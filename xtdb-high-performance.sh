#!/bin/bash

# XTDB High-Performance Configuration Script
# Run this before starting XTDB for maximum indexing throughput

echo "Setting XTDB high-performance environment variables..."

# Transaction Ingester - Maximize indexing parallelism
export XTDB_TX_INGESTER__TX_INDEX_THREADS=16
export XTDB_TX_INGESTER__DOCS_FETCH_THREADS=4  
export XTDB_TX_INGESTER__DOCS_ENCODE_THREADS=4
export XTDB_TX_INGESTER__BATCH_PREFERRED_DOC_COUNT=4096
export XTDB_TX_INGESTER__STATS_BUFFER_DOC_COUNT=64
export XTDB_TX_INGESTER__STATS_BUFFER_FLUSH_MS=250

# Transaction Log - Increase submission parallelism
export XTDB_TX_LOG__TX_SUBMIT_THREADS=32

# RocksDB - Optimize for write-heavy workloads
export XTDB_INDEX_STORE__KV_STORE__MAX_BACKGROUND_JOBS=20
export XTDB_INDEX_STORE__KV_STORE__WRITE_BUFFER_SIZE=268435456    # 256MB
export XTDB_INDEX_STORE__KV_STORE__MAX_WRITE_BUFFER_NUMBER=12
export XTDB_INDEX_STORE__KV_STORE__BLOCK_CACHE__CACHE_SIZE=2147483648  # 2GB
export XTDB_INDEX_STORE__KV_STORE__ENABLE_FILTERS=true

echo "Configuration applied. Current settings:"
echo "TX_INDEX_THREADS: $XTDB_TX_INGESTER__TX_INDEX_THREADS"
echo "DOCS_FETCH_THREADS: $XTDB_TX_INGESTER__DOCS_FETCH_THREADS"  
echo "DOCS_ENCODE_THREADS: $XTDB_TX_INGESTER__DOCS_ENCODE_THREADS"
echo "TX_SUBMIT_THREADS: $XTDB_TX_LOG__TX_SUBMIT_THREADS"
echo "MAX_BACKGROUND_JOBS: $XTDB_INDEX_STORE__KV_STORE__MAX_BACKGROUND_JOBS"
echo "WRITE_BUFFER_SIZE: $XTDB_INDEX_STORE__KV_STORE__WRITE_BUFFER_SIZE bytes"
echo "BLOCK_CACHE_SIZE: $XTDB_INDEX_STORE__KV_STORE__BLOCK_CACHE__CACHE_SIZE bytes"

echo ""
echo "Now start your XTDB application. These settings are optimal for:"
echo "- High CPU core count (16+ cores)"
echo "- Abundant RAM (8GB+ available)"  
echo "- Fast SSD storage"
echo "- Write-heavy workloads with many documents" 