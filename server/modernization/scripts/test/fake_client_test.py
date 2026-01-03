#!/usr/bin/env python3
"""
Fake DarkEden Client Test Script
This script attempts to connect to the game server to test if it's accepting connections
"""

import socket
import sys
import time
import struct

def test_login_server(host='127.0.0.1', port=9999):
    """Test connection to login server"""
    print(f"\n=== Testing Login Server ({host}:{port}) ===")
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(5)
        result = sock.connect_ex((host, port))
        sock.close()
        
        if result == 0:
            print(f"✓ Login Server is ACCEPTING connections on {host}:{port}")
            return True
        else:
            print(f"✗ Login Server connection REFUSED on {host}:{port}")
            return False
    except socket.timeout:
        print(f"✗ Login Server connection TIMEOUT on {host}:{port}")
        return False
    except Exception as e:
        print(f"✗ Login Server connection ERROR: {e}")
        return False

def test_game_server(host='127.0.0.1', port=9998):
    """Test connection to game server"""
    print(f"\n=== Testing Game Server ({host}:{port}) ===")
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(5)
        result = sock.connect_ex((host, port))
        sock.close()
        
        if result == 0:
            print(f"✓ Game Server is ACCEPTING connections on {host}:{port}")
            return True
        else:
            print(f"✗ Game Server connection REFUSED on {host}:{port}")
            return False
    except socket.timeout:
        print(f"✗ Game Server connection TIMEOUT on {host}:{port}")
        return False
    except Exception as e:
        print(f"✗ Game Server connection ERROR: {e}")
        return False

def test_shared_server(host='127.0.0.1', port=9977):
    """Test connection to shared server"""
    print(f"\n=== Testing Shared Server ({host}:{port}) ===")
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(5)
        result = sock.connect_ex((host, port))
        sock.close()
        
        if result == 0:
            print(f"✓ Shared Server is ACCEPTING connections on {host}:{port}")
            return True
        else:
            print(f"✗ Shared Server connection REFUSED on {host}:{port}")
            return False
    except socket.timeout:
        print(f"✗ Shared Server connection TIMEOUT on {host}:{port}")
        return False
    except Exception as e:
        print(f"✗ Shared Server connection ERROR: {e}")
        return False

def send_dummy_packet(host, port):
    """Attempt to send a dummy packet and see server response"""
    print(f"\n=== Testing Packet Handling ({host}:{port}) ===")
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(5)
        sock.connect((host, port))
        
        # Send a small dummy packet (just to see if server accepts it)
        dummy_data = b'\x00\x01\x02\x03'
        sock.send(dummy_data)
        
        # Try to receive response (server might close connection or send error)
        try:
            response = sock.recv(1024)
            print(f"  Server responded with {len(response)} bytes")
            if len(response) > 0:
                print(f"  Response (hex): {response.hex()[:64]}...")
        except socket.timeout:
            print("  Server did not respond (timeout)")
        except:
            print("  Server closed connection (expected for invalid packet)")
        
        sock.close()
        print(f"✓ Server handled the connection (even if it rejected invalid packet)")
        return True
    except ConnectionRefusedError:
        print(f"✗ Connection REFUSED")
        return False
    except socket.timeout:
        print(f"✗ Connection TIMEOUT")
        return False
    except Exception as e:
        print(f"✗ Error: {e}")
        return False

def main():
    print("=" * 60)
    print("DarkEden Server Connection Test")
    print("=" * 60)
    
    # Get host from command line or use default
    host = sys.argv[1] if len(sys.argv) > 1 else '127.0.0.1'
    
    results = {
        'login': test_login_server(host, 9999),
        'game': test_game_server(host, 9998),
        'shared': test_shared_server(host, 9977),
    }
    
    # Try to send dummy packets to servers that accept connections
    if results['login']:
        send_dummy_packet(host, 9999)
    if results['game']:
        send_dummy_packet(host, 9998)
    if results['shared']:
        send_dummy_packet(host, 9977)
    
    print("\n" + "=" * 60)
    print("Summary:")
    print("=" * 60)
    for server, result in results.items():
        status = "✓ ACCEPTING" if result else "✗ REFUSED/ERROR"
        print(f"  {server.upper():8s} Server: {status}")
    
    all_good = all(results.values())
    print("=" * 60)
    if all_good:
        print("✓ All servers are accepting connections!")
        return 0
    else:
        print("✗ Some servers are not accepting connections")
        return 1

if __name__ == '__main__':
    sys.exit(main())

