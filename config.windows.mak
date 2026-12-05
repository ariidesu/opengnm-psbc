# config.windows.mak (copy to config.mak) — host build of the psbc CLI on Windows (LLVM clang targeting MSVC; run from a shell with the
# Visual Studio INCLUDE/LIB environment). win-compat/ holds the few POSIX/MSVC pieces clang lacks there.

DESTDIR=/usr/local
BINDIR=/bin

# Path to opengnm headers (for GnmShaderFileHeader, GnmVsShader, etc.)
OPENGNM_INCLUDE?=../opengnm/include
VULKAN_HEADERS?=../Vulkan-Headers

SHARED_FLAGS=\
	-Iwin-compat \
	-include win-compat/psbc_win_compat.h \
	-Iinclude/ \
	-Ilibpsbc/ \
	-I$(OPENGNM_INCLUDE) \
	-I$(VULKAN_HEADERS)/include \
	-Isrc/ \
	-Isrc/amd \
	-Isrc/amd/common \
	-Isrc/amd/common/nir \
	-Isrc/amd/compiler \
	-Isrc/amd/vulkan \
	-Isrc/amd/vulkan/nir \
	-Isrc/vulkan/runtime \
	-Isrc/vulkan/runtime/bvh \
	-Isrc/vulkan/util \
	-Isrc/compiler \
	-Isrc/compiler/nir \
	-Isrc/compiler/spirv \
	-Isrc/gallium/include \
	-Isrc/mesa \
	-Isrc/mesa/main \
	-Isrc/util \
	-Icmd/psbc \
	-Iinclude/mesa \
	-DUTIL_ARCH_LITTLE_ENDIAN=1 \
	-DUTIL_ARCH_BIG_ENDIAN=0 \
	-DHAVE_STRUCT_TIMESPEC=1 \
	-D_CRT_SECURE_NO_WARNINGS \
	-D_USE_MATH_DEFINES \
	-DBLAKE3_NO_SSE2 -DBLAKE3_NO_SSE41 -DBLAKE3_NO_AVX2 -DBLAKE3_NO_AVX512 \
	-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH

# Mesa's Win32 C11 threads instead of the POSIX ones.
override C11_THREADS_SRCS := src/c11/impl/threads_win32.c src/c11/impl/time.c

CC=clang
CXX=clang++
LD=clang++
PYTHON=python
AR := llvm-ar
WARNINGS=-Wno-macro-redefined -Wno-typedef-redefinition -Wno-unused-function -Wno-unused-variable -Wno-deprecated-declarations
CFLAGS=-std=gnu11 -O2 $(SHARED_FLAGS) $(WARNINGS) -Dalloca=__builtin_alloca
CXXFLAGS=-std=c++17 -O2 $(SHARED_FLAGS) $(WARNINGS) -Dalloca=__builtin_alloca
LDFLAGS=-fuse-ld=link -lsynchronization -Wl,binmode.obj
