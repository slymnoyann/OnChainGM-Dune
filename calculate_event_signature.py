#!/usr/bin/env python3
"""
Calculate the event signature hash for OnChainGMEvent
Event: OnChainGMEvent(address indexed sender, address indexed referrer, uint256 indexed tokenId)
"""

try:
    from eth_utils import keccak, to_hex
    event_signature = "OnChainGMEvent(address,address,uint256)"
    event_hash = keccak(text=event_signature)
    print(f"Event Signature: {event_signature}")
    print(f"Event Hash (topic0): {to_hex(event_hash)}")
except ImportError:
    print("eth_utils not installed. Install with: pip install eth-utils")
    print("Or use online tool: https://emn178.github.io/online-tools/keccak_256.html")
    print("Event Signature: OnChainGMEvent(address,address,uint256)")

