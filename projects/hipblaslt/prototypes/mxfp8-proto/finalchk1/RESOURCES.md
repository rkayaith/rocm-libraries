# Resource lifecycle

Only physical GPU 6 was used. The task containers carried label `round8/finalchk1`, used separate owned tmpfs directories, and mounted the shared immutable environment read-only. Both containers are stopped; see [stop-audit.json](results/stop-audit.json). Remote connection details and interactive resource history are retained outside this public artifact.
