/* Force-included in the Windows host build of psbc: MSVC's lower-case Interlocked helpers that Mesa's u_atomic.h
 * expects, which clang's intrin.h does not declare. */
#pragma once
#include <intrin.h>
static __forceinline long _interlockedadd(long volatile *theAddend, long theValue) { return _InterlockedExchangeAdd(theAddend, theValue) + theValue; }
static __forceinline __int64 _interlockedadd64(__int64 volatile *theAddend, __int64 theValue) { return _InterlockedExchangeAdd64(theAddend, theValue) + theValue; }
static __forceinline __int64 _interlockedexchangeadd64(__int64 volatile *theAddend, __int64 theValue) { return _InterlockedExchangeAdd64(theAddend, theValue); }
static __forceinline __int64 _interlockedexchange64(__int64 volatile *theTarget, __int64 theValue) { return _InterlockedExchange64(theTarget, theValue); }
static __forceinline __int64 _interlockedincrement64(__int64 volatile *theAddend) { return _InterlockedIncrement64(theAddend); }
static __forceinline __int64 _interlockeddecrement64(__int64 volatile *theAddend) { return _InterlockedDecrement64(theAddend); }
