// Copyright (C) 2020 The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC

// Run a command for tools/perf-bench, and print its exit code (negative for a
// signal), whether it timed out, and its wall time, CPU time and peak memory.
//
// Linux counts the memory that a process had before exec as part of its peak,
// so a command started by Python would never seem to need less than Python.

#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/resource.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

static double now(void) {
  struct timespec t;
  clock_gettime(CLOCK_MONOTONIC, &t);
  return t.tv_sec + t.tv_nsec / 1e9;
}

static double seconds(struct timeval t) { return t.tv_sec + t.tv_usec / 1e6; }

int main(int argc, char **argv) {
  if (argc < 5) {
    fprintf(stderr, "usage: %s seconds bytes output command...\n", argv[0]);
    return 2;
  }
  const double timeout = atof(argv[1]);
  const rlim_t bytes = strtoull(argv[2], NULL, 10);

  // Blocked, so that it stays pending for sigtimedwait.
  sigset_t child, before;
  sigemptyset(&child);
  sigaddset(&child, SIGCHLD);
  sigprocmask(SIG_BLOCK, &child, &before);

  const double start = now();
  const pid_t pid = fork();
  if (pid < 0) {
    perror("fork");
    return 2;
  }
  if (pid == 0) {
    const struct rlimit data = {bytes, bytes}, core = {0, 0};
    const int in = open("/dev/null", O_RDONLY);
    const int out = open(argv[3], O_WRONLY | O_CREAT | O_TRUNC, 0666);
    setsid();
    sigprocmask(SIG_SETMASK, &before, NULL);
    if (in < 0 || out < 0 || setrlimit(RLIMIT_DATA, &data) ||
        setrlimit(RLIMIT_CORE, &core) || dup2(in, 0) < 0 || dup2(out, 1) < 0 ||
        dup2(out, 2) < 0)
      _exit(127);
    execvp(argv[4], argv + 4);
    perror(argv[4]);
    _exit(127);
  }

  int status, expired = 0;
  struct rusage usage;
  pid_t done;
  while ((done = wait4(pid, &status, WNOHANG, &usage)) == 0) {
    const double left = start + timeout - now();
    if (left <= 0) {
      expired = 1;
      kill(-pid, SIGKILL);
      kill(pid, SIGKILL);
      done = wait4(pid, &status, 0, &usage);
      break;
    }
    const struct timespec rest = {(time_t)left,
                                  (long)((left - (time_t)left) * 1e9)};
    sigtimedwait(&child, NULL, &rest);
  }
  const double wall = now() - start;
  if (done < 0) {
    perror("wait4");
    return 2;
  }
  printf("%d %d %.6f %.6f %ld\n",
         WIFSIGNALED(status) ? -WTERMSIG(status) : WEXITSTATUS(status), expired,
         wall, seconds(usage.ru_utime) + seconds(usage.ru_stime),
         usage.ru_maxrss);
  return 0;
}
