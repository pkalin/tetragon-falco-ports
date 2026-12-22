"""What opening a file and starting a program cost. Runs inside a pod, needs only Python, takes about ten seconds:

  kubectl -n sectest-tetragon exec -i trigger -- python3 - < tools/bench.py

Run it three times without policies, with a batch loaded, and without again, in a pod without a CPU limit. Compare the medians, and take the difference between
the two runs without policies as the error. It uses one core and writes only below /tmp.
"""
import json
import os
import statistics
import subprocess
import tempfile
import time

ROUNDS = 15


def timed(count, action):
    """Microseconds per call, for each round."""
    out = []
    for _ in range(ROUNDS):
        start = time.perf_counter_ns()
        for _ in range(count):
            action()
        out.append((time.perf_counter_ns() - start) / count / 1000)
    return out


def main():
    library = os.path.dirname(os.__file__)
    folder = tempfile.mkdtemp()
    scratch = os.path.join(folder, "file")
    # No policy matches these files, so this is the cost of saying no, which every program on the node pays.
    cases = {
        "open_read_us": (20000, lambda: os.close(os.open(os.path.join(library, "os.py"), os.O_RDONLY))),
        "open_write_us": (20000, lambda: os.close(os.open(scratch, os.O_WRONLY | os.O_CREAT))),
        "stat_us": (20000, lambda: os.stat(os.path.join(library, "os.py"))),
        "exec_us": (40, lambda: subprocess.run(["/bin/true"], check=True)),
    }
    result = {"kernel": os.uname().release}
    for name, (count, action) in cases.items():
        action()
        rounds = timed(count, action)
        quarter = statistics.quantiles(rounds, n=4)
        result[name] = {"median": round(statistics.median(rounds), 2), "q1": round(quarter[0], 2), "q3": round(quarter[2], 2)}
    os.remove(scratch)
    os.rmdir(folder)
    print(json.dumps(result))


if __name__ == "__main__":
    main()
