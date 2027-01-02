# vgpu

Experimental standalone V compiler for Apple Silicon with Metal, inspired by
[gpucc](https://github.com/kklemon/gpucc). Scanning, parsing, type checks, code generation
and the writing of the arm64 Mach-O object all run on the GPU. It compiles the whole `cmd/v`,
so the result is a working `v`, and it can rebuild itself.

```sh
./vnew self -b gpu -o /tmp/v_gpu
/tmp/v_gpu -o /tmp/v cmd/v
/tmp/v run examples/hello_world.v
```

Build the driver with Clang for the Objective-C Metal bridge. Run these commands from the
repository root on an arm64 Mac with the command line tools installed.

```sh
./vnew -cc clang -o /tmp/vgpu cmd/tools/vgpu
/tmp/vgpu -o /tmp/hello.o examples/hello_world.v
/tmp/vgpu -o /tmp/hello examples/hello_world.v
/tmp/hello
./vnew -cc clang cmd/tools/vgpu/main_test.v
```

The input can be a single script, a file with `fn main()`, or a directory containing one
`main` module. The bootstrap tool uses V's filename filters for directory inputs. An output name
ending in `.o` requests the raw arm64 Mach-O object. Other names request a linked executable.

For the optional compiler that translates V device functions to Metal, see the
[V kernel experiment](vkernels/README.md). Its supported V subset differs from this one.

## GPU self-builds

From the repository root on an arm64 Mac, run

```sh
./vnew self -b gpu -o /tmp/v_gpu x2
/tmp/v_gpu self -o /tmp/v_gpu_next
/tmp/v_gpu_next -o /tmp/hello examples/hello_world.v
/tmp/hello
```

The first command uses the regular V compiler to bootstrap the host tool and Clang to build
the native support object for Metal, file I/O and linking. Metal compiles
`standalone/driver.c.v` and its diagnostics module to an arm64 Mach-O object.
The linker combines these two objects, embedding a copy of the native support object
and the device sources for reuse. When `xcrun` can find both `metal` and `metallib`, the
bootstrap also precompiles and embeds the Metal library. The standalone compiler loads
that library directly. If it is absent or incompatible with the device, Metal compiles
the embedded source. A self-build reuses the library only for identical kernel sources.
After editing kernels, repeat the initial bootstrap to create a new precompiled library.
Both drivers reuse the Metal command queue, compute pipelines and shared buffers across
import passes. Each buffer grows independently as files arrive. The standalone driver writes
the object directly from shared storage, excluding linker spans and spare capacity.
The `x2` option runs the newly linked compiler for the second build.

Each subsequent `self` uses the V driver and Metal kernels from the working tree.
The system linker links the fresh GPU-generated driver object with the embedded native
support and packages the same kernels for compiling programs outside the repository.
A failed compilation or link leaves the previous standalone executable intact.
These generations need the SDK and linker but can run without the bootstrap V compiler.
Repeat the initial bootstrap after changes to `metal.m` or `standalone/runtime.m`.

With no `-o`, both self commands write `v_gpu` in the repository root and leave `v` alone.
Use `/tmp/v_gpu self -o /tmp/driver.o` to inspect the GPU-generated driver without linking.
Both directory readers skip JS, TS, WASM and architecture-specific assembly variants
(`.amd64.v`, `.arm64.v`, `.rv64.v`). They still accept `_arm64.v` platform files.
Both readers group ordinary V files before `.c.v` files. When `name.v` and `name.c.v`
define the same non-generic free function, Metal uses the portable definition in `name.v`.
Functions unique to `name.c.v` remain available. Duplicate definitions within one file
or across unrelated files are errors. The standalone reader handles platform defaults.
It selects macOS, Darwin and Unix sources over matching `_default`
files and skips tests, `_d_` files, other operating systems and common incompatible architectures.
It assumes no optional build defines. Use explicit files for other build selectors.

## Language support

The compiler covers the V that `cmd/v` and its imports use: generics, closures, interfaces,
sum types with smart casts, options and results, maps, channels, `select`, `spawn`, `defer`,
`$if`, operator methods, labels, and constants and globals with any initializer. Numbers
convert, overflow and print as in standard V. Checks of types are partial: use standard V to
find errors, and this compiler for programs that standard V accepts.

- Structs have the offsets and sizes of C. Nested structs and fixed arrays are inline, and
  arrays contain their elements, so `&a[i]`, `a.data` and `sizeof(T)` work with C functions
  and pointer arithmetic. Strings, arrays, maps, options, sums and enums take eight bytes in
  a field or an element, unlike in standard V.
- Arrays share elements between slices and append within their capacity, as in standard V.
  Slices that safe code stores are cloned. Maps have a hash index and keep the insertion order.
- Strings keep their length and can hold zero bytes.
- `println`, interpolation and `str()` produce the texts of standard V for every type.
  Format specifiers such as `${x:08.3f}` and `${name:-(width)}` work.
- The compiler loads the modules in `cmd/tools/vgpu/builtin` instead of `vlib/builtin`. They
  hold the methods of strings, arrays, maps and channels, and formatting, in V. All other
  modules come from `vlib`.
- `$if` knows every target, compiler and build flag of V. `@BACKEND` is `metal`.
- C functions can be called through their V declarations, and C can call function values.
  The compiler never opens C headers. Macros of Darwin and the small C helpers that `cmd/v`
  needs are built in. Other macros, and functions that a header defines, are not available.
- `C.atomic_*` and the functions of `sync.stdatomic` become arm64 instructions.

These parts of V are missing or different:

- There is no garbage collector. The compiler frees values that it can prove unused. Others
  stay until the program ends.
- A panic prints its message and exits with 1, without a stack trace.
- `$if threads` is not supported at the top level of a file.
- An assignment to a map, or `clear()`, in the body of a loop over this map is not supported.
- Some targets whose indices V evaluates twice, such as `list[f()].table[k] += 1`, are rejected.
- Copies of nested arrays by `clone()`, `reverse()`, `sorted()` and `repeat()` are at most
  eight levels deep.

The limits are 32 MiB of padded input, 65536 declarations and 510 variables in a function.
The text section must fit the signed arm64 branch range of 128 MiB. Device compilation errors
stop the build. There is no fallback to the standard compiler.

## Execution

The V driver reads files and passes the bytes and offsets to Metal. The Objective-C bridge
submits the ordered dispatches in one command buffer. It caches the queue and pipelines
per calling thread. The bootstrap tool retains buffers up to 16 MiB each.
Each import round and the final result require one host wait.

1. One worker per file tokenizes its byte range, selects active declarations and identifies
   types and integer aliases in temporary code storage. Embedded files have no tokens.
2. The index pass reserves type identities in file order and indexes signatures and body
   spans. Independent startup types resolve in parallel before ordered constant resolution.
   Explicit generic calls reserve one body worker per declaration and concrete type.
   The device uses the object buffer for its name table and returns up to 64 distinct missing
   import paths as source spans per round. The host appends the files and resubmits.
3. One worker per function parses statements, resolves locals and calls, and emits arm64
   instructions. Each embedded file gets a worker to emit its literal and address.
   The expression parser uses an explicit operator stack.
4. The GPU follows calls and function addresses from the main module and startup code.
   It drops unused imported bodies, external symbols and generic instances before reporting
   body errors. File and signature errors still apply to all imports.
   Workers compute text and relocation offsets for contiguous ranges. One worker combines
   their counts in order. Workers apply their range offsets before a single writer orders
   startup calls and writes Mach-O metadata.
5. One worker per function resolves calls and callback addresses and writes instructions
   and relocations directly into the object. The host receives the final object or a diagnostic.

The host writes the object and invokes Apple's `ld` with libSystem when linking is requested.
No host compiler processes the input program. The device algorithms in `frontend.h`,
`arm64.h` and `macho.h` use a shared pointer and buffer layout. Metal address spaces and
entry points live in the two `.metal` files. A future CUDA implementation needs its own
dispatch bridge, address space definitions and kernels calling the same device routines.
The target architecture and object format are independent of the compute API.
