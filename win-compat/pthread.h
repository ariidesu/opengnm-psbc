/* Minimal pthread mutex for the Windows host build of psbc (psbc_compile.c only uses a static init mutex). */
#pragma once
#include <windows.h>
typedef SRWLOCK pthread_mutex_t;
#define PTHREAD_MUTEX_INITIALIZER SRWLOCK_INIT
static inline int pthread_mutex_lock(pthread_mutex_t *theMutex) { AcquireSRWLockExclusive(theMutex); return 0; }
static inline int pthread_mutex_unlock(pthread_mutex_t *theMutex) { ReleaseSRWLockExclusive(theMutex); return 0; }
