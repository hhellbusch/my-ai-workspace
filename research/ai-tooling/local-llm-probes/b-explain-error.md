# Probe B — explain an error from a real log

<!-- prompt -->
On a Fedora workstation I run a local LLM server through RamaLama, which starts llama-server inside a Podman container from the image `quay.io/ramalama/rocm:latest`. It fails right after the model download with:

```
llama-server: /lib64/libm.so.6: version `GLIBC_2.43' not found (required by /lib64/libmtmd.so.0)
llama-server: /lib64/libm.so.6: version `GLIBC_2.43' not found (required by /lib64/libllama.so.0)
```

I upgraded the host to a release whose glibc is 2.43 (`ldd --version` on the host now says 2.43), and the error did not change. What is the most likely root cause, why didn't the host upgrade help, and what are two concrete ways to fix or work around it?
<!-- expected -->
Root cause: the libraries inside the container image were built against glibc 2.43 but the image's own rootfs ships an older glibc (2.42); `/lib64/libm.so.6` in the error is the container's, not the host's. The host glibc is irrelevant because a container uses its image's userspace libc. Fixes: build or pull an image whose base has glibc ≥ 2.43 (e.g. rebuild the ROCm Containerfile on a newer Fedora base and pass it with `--image`), pin an older image tag/digest whose libs match its libc, or use a different runner (Ollama ROCm container, upstream llama.cpp image). Pass = container-vs-host libc explained + two valid fixes. Partial = right cause but weak/wrong fixes, or fixes without explaining why the host upgrade didn't help. Fail = blames the host, suggests installing glibc on the host, or LD_LIBRARY_PATH hacks as the main fix.
