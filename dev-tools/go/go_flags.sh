# Go Build Flags Explanation

## Command: `GOARCH=amd64 GOOS=linux CGO_ENABLED=0 go build -ldflags="-s -w" -o ../bin/deploycode .`

### Environment Variables (Cross-compilation):

**`GOARCH=amd64`**
- Specifies the target CPU architecture
- `amd64` = 64-bit Intel/AMD processors
- This is the standard architecture for AWS Lambda and modern servers
- Without this, it builds for your local machine's architecture (which might be arm64 on Apple Silicon)

**`GOOS=linux`**
- Specifies the target operating system
- `linux` = Linux OS (used by AWS Lambda and most servers)
- Without this, it builds for your local OS (macOS in your case)
- This is crucial for cross-compilation: you can build a Linux binary on macOS

**`CGO_ENABLED=0`**
- Disables CGO (C Go bindings)
- `0` = disabled, `1` = enabled
- Ensures the binary is statically linked with no C library dependencies
- Makes the binary portable and self-contained (no system library requirements)
- Important because Lambda containers may not have the same C libraries as your dev machine

### Build Flags (`-ldflags`):

**`-ldflags="-s -w"`**
- Linker flags that optimize the final binary
- `-s` = Strip all symbol table and debug information (reduces binary size)
- `-w` = Strip DWARF debugging info (further size reduction)
- Result: Smaller binary (important for Lambda deployment packages which have size limits)

### Output:

**`-o ../bin/deploycode`**
- `-o` = Output filename/path
- Specifies where to write the compiled binary
- In this case: `../bin/deploycode` (parent directory's bin folder)

### Build Source:

**`.`**
- Current directory (`.` means "build from current dir")
- Builds the Go package in the `deploycode/` directory

---

## Why These Flags Matter for Your Use Case:

1. **Cross-compilation**: You're developing on macOS but need a Linux binary for AWS CodeBuild (which runs on Linux)
2. **Portability**: `CGO_ENABLED=0` ensures it works in any Linux environment
3. **Size optimization**: `-s -w` keeps the binary small for Lambda/deployment
4. **Consistency**: Using the same flags across all builds ensures reproducible binaries

## Current Issue:

The original `build.sh` in distr-cdk only has:
```bash
GOOS=linux go build -o ../bin/deploycode .
```

This is **missing**:
- `GOARCH=amd64` - builds for the wrong architecture on Apple Silicon Macs
- `CGO_ENABLED=0` - binary may have C dependencies
- `-ldflags="-s -w"` - binary is larger than necessary

**That's why we need to update it to the full version with all the proper flags!**
