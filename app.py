cat << 'EOF' > app.py
def greet(name: str) -> str:
    return f"Hello, {name}! CI/CD pipeline is active."

if __name__ == "__main__":
    print(greet("Manas"))
EOF