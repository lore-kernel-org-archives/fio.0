Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302810;
	b=cnbJFJ6LpMAGLicFYsX75qAXlE8wjnqzy299QLwXXeAd9uUyHxHZ4R8M3TcRVM8pp9Nv
	 q7YqIJtwhlcspLQf4kydk/g6aboGpHLwYsRtm1T4wEv8EspKApp1VBKnKq7nAWU3elq2c
	 cFAz1p1JY1Lpl3jEU4yQSgX9FjaEEdP7NHR/u37zbA0gL+DIepLzPRrFyzyJQgxKMjEwC
	 BwMvwj0D/jc48f8/iqWyNvs8mx2V+QpW7tMm0dpziEYnT3yePMT71BGPrScxgaI2UJFL9
	 4bQWdH/g/KdsDauI5xMDyY/Hb33Dcqf7Rx5y3fw1/NLwkQYa5U6EaqSd77pB4PvRNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302810;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Subject:From:To:
	 User-Agent:Date:Message-Id;
	bh=tCRdSI2ppdEhVsATSaAG4wER60M8Jh13RYoim3S4TUI=;
	b=oGgWxHOU/nkjz/Ae1kf/T4xnV8oDVBtGf9RDm5tP4qsNeTRb1c1x30zPQUiq5rFXMR2Q
	 S2q8hiInSKkB0tRMufPnlsn0bZOhWfkIzWu0xhJ1ioqYAGOtTmyr+fMf4nyGFUL01yfZz
	 ldaWNq0G0uEasdlzmRf/Qv4hKbr1HtnaGfS9+J3xPkd0UgUm0a1stVGZZ+6FDTy81XgE1
	 oIlCZMq1ZLctUd+Y0kdHRrFzTHaikyZHDGaSjFboMCCeF86WsPmHxAyAzESR+w5YZOaVB
	 rTGB6oZr3FEBCUO5lV6tyIIAZqOYh51No4sNqXkzjfvTaRp5EPEkdfyYYiNDM2iHJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.dk;
	spf=fail smtp.mailfrom=kernel.dk;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=jy6RqMz1;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B210606A334
	for <fio@vger.kernel.org>; Thu,  3 Dec 2026 13:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B210606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=jy6RqMz1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Message-Id:Date:To:From:Subject:Sender:
	Reply-To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=tCRdSI2ppdEhVsATSaAG4wER60M8Jh13RYoim3S4TUI=; b=jy6RqMz137a1DYQJXNOqBuqko4
	Mks2pKBTv8/52ZJM5DitJ5URuLU34rU4SYRDpE4iv+GP1z1X9sOO1l24DO+Pti80chPzJTMy/2uSC
	LRh1jwp7jggEx5GUij76UZkg6I7w2P4iufmLs0F36Yfu7G5HTBEjHHDiIvQPkmkkRzQtmWEEZSyS8
	GUCE63Llg1mqLyaU0CWhj4fkinHQCFMm3jUvct+bQjbQg/uD8fOTTXSwTF5aGf54R8T/fmVhGX8Q1
	kkCbDk8rbmAdi6pvUK42brWYJ+smlB6Jp1Ve0KPFCqFlDv1xpQGyNpV3jp1pwNXsEy1TCMfys/sfb
	7JdUU/CQ==;
Received: from [96.43.243.2] (helo=kernel.dk)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6Pt-00000006JbW-1gyO
	for fio@vger.kernel.org;
	Thu, 03 Dec 2026 13:00:05 +0000
Received: by kernel.dk (Postfix, from userid 1000)
	id 9E99F1BC013C; Thu,  3 Dec 2026 06:00:01 -0700 (MST)
Subject: Recent changes (master)
From: Jens Axboe <axboe@kernel.dk>
To: <fio@vger.kernel.org>
User-Agent: mail (GNU Mailutils 3.17)
Date: Thu,  3 Dec 2026 06:00:01 -0700
Message-Id: <20261203130001.9E99F1BC013C@kernel.dk>
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list

The following changes since commit bbaaade1e3e0f6b624ae48429df67df3c9764070:

  Merge branch 'fix-memleak-filename' of https://github.com/mmkayPL/fio (2026-11-30 13:25:29 -0500)

are available in the Git repository at:

  git://git.kernel.dk/fio.git master

for you to fetch changes up to 14cb88074d190c5193ad062660ea31ce4aae57b0:

  Merge branch 'feat/musa_support' of https://github.com/superleo/fio (2026-12-02 13:31:12 -0500)

----------------------------------------------------------------
Damien Le Moal (3):
      iolog: refactor read_iolog()
      iolog: avoid potential overflows in iolog_items_to_fetch()
      iolog: fix iolog_items_to_fetch()

Vincent Fu (1):
      Merge branch 'feat/musa_support' of https://github.com/superleo/fio

xiao lei (4):
      gpuaccel: add an optional buf_register_size hook
      libmufile: add the ioengine, optgroup bit, and configure probe
      libmufile: document the engine and add job examples
      libmufile: add the smoke script and errno unit tests

 HOWTO.rst                           |  47 +++++-
 Makefile                            |   5 +
 README.rst                          |  32 ++++
 configure                           |  46 +++++
 engines/gpuaccel.c                  |   6 +-
 engines/gpuaccel.h                  |   6 +
 engines/libmufile.c                 | 323 ++++++++++++++++++++++++++++++++++++
 engines/libmufile_errno.h           |  34 ++++
 examples/libmufile-mufile.fio       |  45 +++++
 examples/libmufile-posix.fio        |  45 +++++
 fio.1                               |  47 +++++-
 iolog.c                             |  44 +++--
 optgroup.c                          |   4 +
 optgroup.h                          |   2 +
 t/libmufile-smoke.sh                |  74 +++++++++
 unittests/engines/libmufile_errno.c |  57 +++++++
 unittests/unittest.c                |   1 +
 unittests/unittest.h                |   1 +
 18 files changed, 787 insertions(+), 32 deletions(-)
 create mode 100644 engines/libmufile.c
 create mode 100644 engines/libmufile_errno.h
 create mode 100644 examples/libmufile-mufile.fio
 create mode 100644 examples/libmufile-posix.fio
 create mode 100755 t/libmufile-smoke.sh
 create mode 100644 unittests/engines/libmufile_errno.c

---

Diff of recent changes:

diff --git a/HOWTO.rst b/HOWTO.rst
index 918cefc5..f2abd0a9 100644
--- a/HOWTO.rst
+++ b/HOWTO.rst
@@ -2384,6 +2384,22 @@ I/O engine
 
 			.. _ROCm hipFile API: https://rocm.docs.amd.com/projects/hip/en/latest/reference/hip_runtime_api/modules/file_apis.html
 
+		**libmufile**
+			Synchronous I/O for Moore Threads GPUs using the libmufile C API.
+			``musa_io=mufile`` requests the mtfs direct-storage path;
+			``musa_io=posix`` uses POSIX I/O and musaMemcpy as a control.
+			This engine allocates its own buffers. Do not set
+			:option:`iomem` or ``mem``. With ``musa_io=mufile``,
+			:option:`bs` times :option:`iodepth` of GPU memory is
+			registered with libmufile, and a registration larger
+			than 16 MiB fails.
+			See the ``Building with libmufile`` section in README.rst for
+			installation prerequisites and tests, and the
+			`Moore Threads developer portal`_ for vendor software and
+			documentation. This ioengine defines engine specific options.
+
+			.. _Moore Threads developer portal: https://developer.mthreads.com/
+
 		**dfs**
 			I/O engine supporting asynchronous read and write operations to the
 			DAOS File System (DFS) via libdfs.
@@ -3324,10 +3340,11 @@ with the caveat that when used on the command line, they must come after the
 	nbd+unix:///?socket=/tmp/socket
 	nbds://tlshost/exportname
 
-.. option:: gpu_dev_ids=str : [libcufile]
+.. option:: gpu_dev_ids=str : [libcufile,libhipfile,libmufile]
 
-	Specify the GPU IDs to use with CUDA. This is a colon-separated list of
-	int. GPUs are assigned to workers roundrobin. Default is 0.
+	Specify the GPU IDs to use. This is a colon-separated list of int.
+	GPUs are assigned to workers roundrobin. Default is 0.
+	libcufile, libhipfile, and libmufile share this option.
 
 .. option:: gpu_peer_access=str : [libcufile]
 
@@ -3358,11 +3375,6 @@ with the caveat that when used on the command line, they must come after the
 		GPU to RAM before a write and copied from RAM to GPU after a
 		read. :option:`verify` does not affect use of cudaMemcpy.
 
-.. option:: gpu_dev_ids=str : [libhipfile]
-
-	Specify the GPU IDs to use with ROCm. This is a colon-separated list of
-	int. GPUs are assigned to workers roundrobin. Default is 0.
-
 .. option:: rocm_io=str : [libhipfile]
 
 	Specify the type of I/O to use with ROCm. Default is **hipfile**.
@@ -3380,6 +3392,25 @@ with the caveat that when used on the command line, they must come after the
 		GPU to RAM before a write and copied from RAM to GPU after a
 		read. :option:`verify` does not affect use of hipMemcpy.
 
+.. option:: musa_io=str : [libmufile]
+
+	Specify the type of I/O to use with MUSA. Default is **mufile**.
+
+	**mufile**
+		Use libmufile and mtfs to transfer data between a supported filesystem
+		and GPU buffers. The direct path avoids host staging, but library
+		compatibility mode may use it.
+		If :option:`verify` is set, musaMemcpy copies verification data from
+		RAM to GPU before a write and from GPU to RAM after a read.
+		:option:`direct` must be 1. Use page-aligned file offsets and a
+		:option:`bs` that is a multiple of the page size. With compatibility
+		mode disabled, unaligned I/O fails with a libmufile error.
+	**posix**
+		Use POSIX I/O with a RAM buffer and musaMemcpy to model transfers
+		between RAM and GPU. A GPU-to-RAM copy is performed before writes;
+		a RAM-to-GPU copy is performed after reads. :option:`verify` does
+		not change these control-path copies.
+
 .. option:: nfs_url=str : [nfs]
 
 	URL in libnfs format, eg nfs://<server|ipv4|ipv6>/path[?arg=val[&arg=val]*]
diff --git a/Makefile b/Makefile
index 20db1a7d..5fa9960a 100644
--- a/Makefile
+++ b/Makefile
@@ -126,6 +126,10 @@ ifdef CONFIG_LIBHIPFILE
   SOURCE += engines/libhipfile.c
   SHARED_GPUACCEL_SOURCE = 1
 endif
+ifdef CONFIG_LIBMUFILE
+  SOURCE += engines/libmufile.c
+  SHARED_GPUACCEL_SOURCE = 1
+endif
 ifdef SHARED_GPUACCEL_SOURCE
   SOURCE += engines/gpuaccel.c
 endif
@@ -464,6 +468,7 @@ UT_OBJS += unittests/oslib/strlcat.o
 UT_OBJS += unittests/oslib/strndup.o
 UT_OBJS += unittests/oslib/strcasestr.o
 UT_OBJS += unittests/oslib/strsep.o
+UT_OBJS += unittests/engines/libmufile_errno.o
 ifeq ($(CONFIG_TARGET_OS), Linux)
 UT_OBJS += unittests/cgroup.o
 endif
diff --git a/README.rst b/README.rst
index e484efde..35cf039e 100644
--- a/README.rst
+++ b/README.rst
@@ -170,6 +170,38 @@ are detected on the system. For Ubuntu, these packages are libcurl4-openssl-dev
 and libssl-dev.
 
 
+Building with libmufile
+~~~~~~~~~~~~~~~~~~~~~~~
+
+The optional ``libmufile`` engine requires Linux, MUSA runtime development
+headers and libraries, and libmufile >= 1.1.0. Runtime use requires a supported
+Moore Threads GPU and driver; direct mode also requires compatible mtfs and
+filesystem support. Obtain matching packages and installation instructions from the
+`Moore Threads developer portal <https://developer.mthreads.com/>`_.
+
+Configure requires pkg-config metadata supplying both libmufile and MUSA
+compiler/linker flags. For a nonstandard prefix, set ``PKG_CONFIG_PATH`` to the
+directory containing ``libmufile.pc``. Missing metadata, an unsupported library
+version or missing link dependencies cause an explicit enable request to fail::
+
+ $ ./configure --enable-libmufile
+ $ make
+ $ ./fio --enghelp=libmufile
+
+Configuration does not execute GPU calls. The engine is disabled unless
+explicitly enabled; ensure the runtime loader can find the installed libraries.
+See HOWTO.rst for engine options and buffer ownership restrictions.
+
+The manual hardware smoke test is ``t/libmufile-smoke.sh``. It skips unless
+the engine is built and both ``FIO_DIR`` and ``GPU_DEV_IDS`` are set. Use a
+writable directory on a supported filesystem::
+
+ $ FIO_DIR=/path/to/test-storage GPU_DEV_IDS=0 sh t/libmufile-smoke.sh
+
+Both paths run the same workload. The default size writes 16 GiB. Set
+``LIBMUFILE_SMOKE_SIZE`` to a smaller per-thread size when less space is free.
+
+
 Windows
 ~~~~~~~
 
diff --git a/configure b/configure
index fe3d8784..1c93813e 100755
--- a/configure
+++ b/configure
@@ -183,6 +183,7 @@ cuda="no"
 cuda13="no"
 libcufile="no"
 libhipfile="no"
+libmufile="no"
 disable_lex=""
 disable_pmem="no"
 disable_native="no"
@@ -258,6 +259,8 @@ for opt do
   ;;
   --enable-libhipfile) libhipfile="yes"
   ;;
+  --enable-libmufile) libmufile="yes"
+  ;;
   --disable-native) disable_native="yes"
   ;;
   --with-ime=*) ime_path="$optarg"
@@ -330,6 +333,7 @@ if test "$show_help" = "yes" ; then
   echo "--enable-cuda           Enable GPUDirect RDMA support"
   echo "--enable-libcufile      Enable GPUDirect Storage cuFile support"
   echo "--enable-libhipfile     Enable ROCm hipFile support"
+  echo "--enable-libmufile      Enable Moore Threads libmufile support"
   echo "--disable-native        Don't build for native host"
   echo "--with-ime=             Install path for DDN's Infinite Memory Engine"
   echo "--enable-libiscsi       Enable iscsi support"
@@ -3001,6 +3005,45 @@ EOF
 fi
 print_config "libhipfile" "$libhipfile"
 
+##########################################
+# libmufile probe
+if test "$libmufile" != "no" ; then
+  if ! pkg-config --exists libmufile > /dev/null 2>&1; then
+    feature_not_found "libmufile" "pkg-config metadata for libmufile >= 1.1.0"
+  fi
+  if ! check_min_lib_version libmufile 1.1.0; then
+    feature_not_found "libmufile" "libmufile >= 1.1.0"
+  fi
+  MUFILE_CFLAGS=$(pkg-config --cflags libmufile)
+  MUFILE_LIBS=$(pkg-config --libs libmufile)
+  cat > $TMPC << EOF
+#include <mufile/mufile_c.h>
+#include <musa_runtime.h>
+int main(void) {
+  unsigned int major = 0, minor = 0, patch = 0;
+  void *buf = NULL;
+  MUfileError_t status = { 0 };
+  muFileGetAbiVersion(&major, &minor, &patch);
+  muFileGetErrorStringC(status);
+  muFileRead(NULL, NULL, 0, 0, 0);
+  muFileWrite(NULL, NULL, 0, 0, 0);
+  musaMalloc(&buf, 0);
+  return 0;
+}
+EOF
+  if compile_prog "$MUFILE_CFLAGS" "$MUFILE_LIBS" "libmufile probe"; then
+    libmufile="yes"
+    CFLAGS="$MUFILE_CFLAGS $CFLAGS"
+    LIBS="$MUFILE_LIBS $LIBS"
+  else
+    if test "$libmufile" = "yes" ; then
+      feature_not_found "libmufile" "libmufile >= 1.1.0 and libmusart"
+    fi
+    libmufile="no"
+  fi
+fi
+print_config "libmufile" "$libmufile"
+
 ##########################################
 # cuda 13 probe
 if test "$cuda" != "no" || test "$libcufile" != "no"; then
@@ -3525,6 +3568,9 @@ fi
 if test "$libhipfile" = "yes" ; then
   output_sym "CONFIG_LIBHIPFILE"
 fi
+if test "$libmufile" = "yes" ; then
+  output_sym "CONFIG_LIBMUFILE"
+fi
 if test "$cuda13" = "yes" ; then
   output_sym "CONFIG_CUDA13"
 fi
diff --git a/engines/gpuaccel.c b/engines/gpuaccel.c
index 1b4a9dfb..c0b8e052 100644
--- a/engines/gpuaccel.c
+++ b/engines/gpuaccel.c
@@ -589,7 +589,11 @@ int fio_gpuaccel_iomem_alloc(struct thread_data *td, size_t total_mem)
 			goto exit_error;
 	}
 	if (o->io_mode == IO_DIRECT) {
-		rc = be->buf_register(o->gpu_mem_ptr, total_mem);
+		size_t register_size = total_mem;
+
+		if (be->buf_register_size)
+			register_size = be->buf_register_size(td, total_mem);
+		rc = be->buf_register(o->gpu_mem_ptr, register_size);
 		if (rc != 0)
 			goto exit_error;
 	}
diff --git a/engines/gpuaccel.h b/engines/gpuaccel.h
index 0839d49c..51961f29 100644
--- a/engines/gpuaccel.h
+++ b/engines/gpuaccel.h
@@ -46,6 +46,12 @@ struct gpuaccel_backend {
 	int (*file_handle_register)(int fd, void **handle);
 	void (*file_handle_deregister)(void *handle);
 
+	/*
+	 * Optional. NULL registers the allocation size, including the tail
+	 * added by allocate_io_mem(). A backend sets this when that tail
+	 * must not be registered.
+	 */
+	size_t (*buf_register_size)(struct thread_data *td, size_t size);
 	int (*buf_register)(void *mem, size_t size);
 	void (*buf_deregister)(void *mem);
 
diff --git a/engines/libmufile.c b/engines/libmufile.c
new file mode 100644
index 00000000..8e51f1f3
--- /dev/null
+++ b/engines/libmufile.c
@@ -0,0 +1,323 @@
+/*
+ * License: GPLv2, see COPYING.
+ *
+ * libmufile engine
+ *
+ * Synchronous fio backend for Moore Threads libmufile. The queue, buffer
+ * lifetime, and GPU id rotation live in gpuaccel.c. This file only adapts
+ * the MUSA / muFile calls to struct gpuaccel_backend.
+ */
+
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <pthread.h>
+
+#include <mufile/mufile_c.h>
+#include <musa_runtime.h>
+
+#include "../fio.h"
+#include "../optgroup.h"
+#include "gpuaccel.h"
+#include "libmufile_errno.h"
+
+struct fio_libmufile_data {
+	MUFileDescr_t descr;
+	MUFileHandle_t fh;
+};
+
+static struct fio_option options[] = {
+	{
+		.name     = "gpu_dev_ids",
+		.lname    = "libmufile engine gpu dev ids",
+		.type     = FIO_OPT_STR_STORE,
+		.off1     = offsetof(struct gpuaccel_options, gpu_ids),
+		.help     = "GPU IDs, one per subjob, separated by " GPU_ID_SEP,
+		.category = FIO_OPT_C_ENGINE,
+		.group    = FIO_OPT_G_LIBMUFILE,
+	},
+	{
+		.name     = "musa_io",
+		.lname    = "libmufile io mode",
+		.type     = FIO_OPT_STR,
+		.off1     = offsetof(struct gpuaccel_options, io_mode),
+		.help     = "Type of I/O to use with MUSA",
+		.def      = "mufile",
+		.posval   = {
+			{ .ival = "mufile",
+			  .oval = IO_DIRECT,
+			  .help = "libmufile mtfs path" },
+			{ .ival = "posix",
+			  .oval = IO_POSIX,
+			  .help = "POSIX I/O" },
+		},
+		.category = FIO_OPT_C_ENGINE,
+		.group    = FIO_OPT_G_LIBMUFILE,
+	},
+	{
+		.name = NULL,
+	},
+};
+
+static int libmufile_check_runtime(musaError_t res, const char *fn)
+{
+	if (res != musaSuccess) {
+		log_err("musa runtime api call failed %s : err=%d:%s\n",
+			fn, (int)res, musaGetErrorName(res));
+		return -1;
+	}
+	return 0;
+}
+
+static const char *libmufile_status_string(MUfileError_t st)
+{
+	const char *str;
+
+	if (!libmufile_error_code_is_valid(st.err, MU_FILE_MAX_ERROR))
+		return "unknown";
+	str = muFileGetErrorStringC(st);
+	return str ? str : "unknown";
+}
+
+static int libmufile_driver_open(void)
+{
+	MUfileError_t status = muFileDriverOpen();
+
+	if (status.err != MU_FILE_SUCCESS) {
+		log_err("muFileDriverOpen: err=%d:%s\n", status.err,
+			libmufile_status_string(status));
+		return -1;
+	}
+	return 0;
+}
+
+static void libmufile_driver_close(void)
+{
+	muFileDriverClose();
+}
+
+static int libmufile_set_device(int gpu_id)
+{
+	return libmufile_check_runtime(musaSetDevice(gpu_id), "musaSetDevice");
+}
+
+/*
+ * Round allocation and registration lengths up to 256 KiB. This is fio's
+ * length policy. libmufile requires the base and the length to be multiples
+ * of the host page size, and it rejects a registration longer than 16 MiB.
+ */
+#define LIBMUFILE_BUF_ALIGN (256 * 1024)
+
+static size_t libmufile_align_size(size_t size)
+{
+	return (size + LIBMUFILE_BUF_ALIGN - 1) &
+	       ~(size_t)(LIBMUFILE_BUF_ALIGN - 1);
+}
+
+static int libmufile_malloc(void **mem, size_t size)
+{
+	size_t alloc_size = libmufile_align_size(size);
+
+	/*
+	 * alloc_size is the byte count. This path does not inspect the
+	 * pointer. libmufile requires host-page alignment of the base;
+	 * the 256 KiB round-up is fio's length policy.
+	 */
+	return libmufile_check_runtime(musaMalloc(mem, alloc_size),
+				       "musaMalloc");
+}
+
+static int libmufile_free(void *mem)
+{
+	return libmufile_check_runtime(musaFree(mem), "musaFree");
+}
+
+static int libmufile_memset(void *mem, int value, size_t size)
+{
+	return libmufile_check_runtime(musaMemset(mem, value, size), "musaMemset");
+}
+
+static int libmufile_memcpy(void *dst, const void *src, size_t size, int direction)
+{
+	enum musaMemcpyKind kind;
+
+	switch (direction) {
+	case MEMCPY_DIRECTION_H2D:
+		kind = musaMemcpyHostToDevice;
+		break;
+	case MEMCPY_DIRECTION_D2H:
+		kind = musaMemcpyDeviceToHost;
+		break;
+	default:
+		return -1;
+	}
+	return libmufile_check_runtime(musaMemcpy(dst, src, size, kind),
+				       "musaMemcpy");
+}
+
+static int libmufile_stream_sync(void)
+{
+	return libmufile_check_runtime(musaStreamSynchronize(NULL),
+				       "musaStreamSynchronize");
+}
+
+static int libmufile_file_handle_register(int fd, void **handle)
+{
+	struct fio_libmufile_data *fmd;
+	MUfileError_t status;
+
+	fmd = calloc(1, sizeof(*fmd));
+	if (!fmd)
+		return ENOMEM;
+
+	fmd->descr.handle.fd = fd;
+	fmd->descr.type = MU_FILE_HANDLE_TYPE_OPAQUE_FD;
+	status = muFileHandleRegister(&fmd->fh, &fmd->descr);
+	if (status.err != MU_FILE_SUCCESS) {
+		log_err("muFileHandleRegister: err=%d:%s\n", status.err,
+			libmufile_status_string(status));
+		free(fmd);
+		return EINVAL;
+	}
+
+	*handle = fmd;
+	return 0;
+}
+
+static void libmufile_file_handle_deregister(void *handle)
+{
+	struct fio_libmufile_data *fmd = handle;
+
+	muFileHandleDeregister(fmd->fh);
+	free(fmd);
+}
+
+static size_t libmufile_buf_register_size(struct thread_data *td, size_t size)
+{
+	/*
+	 * allocate_io_mem() adds a host-page tail when O_DIRECT or
+	 * mem_align is set, and that padded length arrives here as size.
+	 * libmufile rejects a length that is not a multiple of the host
+	 * page size or is above 16 MiB. On a 16 MiB span the tail exceeds
+	 * that limit, and rounding the padded length up to 256 KiB makes
+	 * the overshoot larger. The GPU buffer is indexed by io_u, so
+	 * register only the maximum read or write block times iodepth.
+	 * libmufile_buf_register() then applies fio's 256 KiB round-up.
+	 * A 16 MiB span therefore registers as 16 MiB, not 16 MiB plus
+	 * the host tail.
+	 */
+	(void)size;
+
+	return td_max_rw_bs(td) * (size_t)td->o.iodepth;
+}
+
+static int libmufile_buf_register(void *mem, size_t size)
+{
+	MUfileError_t status = muFileBufRegister(mem, libmufile_align_size(size),
+						 0);
+
+	if (status.err != MU_FILE_SUCCESS) {
+		log_err("muFileBufRegister: err=%d:%s\n", status.err,
+			libmufile_status_string(status));
+		return -1;
+	}
+	return 0;
+}
+
+static void libmufile_buf_deregister(void *mem)
+{
+	muFileBufDeregister(mem);
+}
+
+static ssize_t libmufile_read(void *handle, void *mem, size_t size,
+			      unsigned long long file_offset, size_t mem_offset)
+{
+	struct fio_libmufile_data *fmd = handle;
+
+	return libmufile_translate_return(
+		muFileRead(fmd->fh, mem, size, (off_t)file_offset, (off_t)mem_offset));
+}
+
+static ssize_t libmufile_write(void *handle, const void *mem, size_t size,
+			       unsigned long long file_offset, size_t mem_offset)
+{
+	struct fio_libmufile_data *fmd = handle;
+
+	return libmufile_translate_return(
+		muFileWrite(fmd->fh, (void *)mem, size, (off_t)file_offset, (off_t)mem_offset));
+}
+
+static const char *libmufile_op_error_string(int error_code)
+{
+	MUfileError_t status = { 0 };
+
+	status.err = libmufile_translate_error_code(error_code);
+	return libmufile_status_string(status);
+}
+
+static int running;
+static int initialized;
+static pthread_mutex_t running_lock = PTHREAD_MUTEX_INITIALIZER;
+
+static const struct gpuaccel_backend libmufile_backend = {
+	.name = "mufile",
+	.sync_after_posix_write_copy = 0,
+	.sync_after_verify_read_copy = 0,
+	.sync_after_memset = 0,
+	.running = &running,
+	.initialized = &initialized,
+	.running_lock = &running_lock,
+	.driver_open = libmufile_driver_open,
+	.driver_close = libmufile_driver_close,
+	.set_device = libmufile_set_device,
+	.malloc = libmufile_malloc,
+	.free = libmufile_free,
+	.memset = libmufile_memset,
+	.memcpy = libmufile_memcpy,
+	.stream_sync = libmufile_stream_sync,
+	.file_handle_register = libmufile_file_handle_register,
+	.file_handle_deregister = libmufile_file_handle_deregister,
+	.buf_register_size = libmufile_buf_register_size,
+	.buf_register = libmufile_buf_register,
+	.buf_deregister = libmufile_buf_deregister,
+	.read = libmufile_read,
+	.write = libmufile_write,
+	.op_error_string = libmufile_op_error_string,
+};
+
+static int fio_libmufile_init(struct thread_data *td)
+{
+	struct gpuaccel_options *o = td->eo;
+
+	compiletime_assert(MU_FILE_DRIVER_NOT_INITIALIZED == 1,
+			   "libmufile errno alias assumes error 1");
+	o->backend = &libmufile_backend;
+	return fio_gpuaccel_init(td);
+}
+
+FIO_STATIC struct ioengine_ops libmufile = {
+	.name               = "libmufile",
+	.version            = FIO_IOOPS_VERSION,
+	.init               = fio_libmufile_init,
+	.queue              = fio_gpuaccel_queue,
+	.get_file_size      = generic_get_file_size,
+	.open_file          = fio_gpuaccel_open_file,
+	.close_file         = fio_gpuaccel_close_file,
+	.iomem_alloc        = fio_gpuaccel_iomem_alloc,
+	.iomem_free         = fio_gpuaccel_iomem_free,
+	.cleanup            = fio_gpuaccel_cleanup,
+	.flags              = FIO_SYNCIO,
+	.options            = options,
+	.option_struct_size = sizeof(struct gpuaccel_options),
+};
+
+void fio_init fio_libmufile_register(void)
+{
+	register_ioengine(&libmufile);
+}
+
+void fio_exit fio_libmufile_unregister(void)
+{
+	unregister_ioengine(&libmufile);
+}
diff --git a/engines/libmufile_errno.h b/engines/libmufile_errno.h
new file mode 100644
index 00000000..1ba758cc
--- /dev/null
+++ b/engines/libmufile_errno.h
@@ -0,0 +1,34 @@
+#ifndef FIO_LIBMUFILE_ERRNO_H
+#define FIO_LIBMUFILE_ERRNO_H
+
+#include <sys/types.h>
+
+/*
+ * gpuaccel treats exactly -1 as errno. muFileRead/muFileWrite return
+ * -MUfileOpError, and MU_FILE_DRIVER_NOT_INITIALIZED is 1, so a raw
+ * -1 is a library error. Shift that one value out of the sentinel.
+ */
+#define LIBMUFILE_ERR_ALIAS 1000
+
+static inline int libmufile_error_code_is_valid(int error_code, int max_error)
+{
+	return error_code >= 0 && error_code < max_error;
+}
+
+static inline ssize_t libmufile_translate_return(ssize_t n)
+{
+	if (n >= 0)
+		return n;
+	if (n == -1)
+		return -(ssize_t)(1 + LIBMUFILE_ERR_ALIAS);
+	return n;
+}
+
+static inline int libmufile_translate_error_code(int error_code)
+{
+	if (error_code == 1 + LIBMUFILE_ERR_ALIAS)
+		return 1;
+	return error_code;
+}
+
+#endif
diff --git a/examples/libmufile-mufile.fio b/examples/libmufile-mufile.fio
new file mode 100644
index 00000000..4c79cc5f
--- /dev/null
+++ b/examples/libmufile-mufile.fio
@@ -0,0 +1,45 @@
+# Example libmufile job, using mufile I/O
+#
+# Required environment variables:
+#     GPU_DEV_IDS : refer to option 'gpu_dev_ids'
+#     FIO_DIR     : 'directory'. This job uses musa_io=mufile, so path(s) must
+#                   point to an mtfs-supported filesystem: NVMe, NFS over RDMA,
+#                   or Lustre
+#
+# 'direct' and 'size' differ from libmufile-posix.fio. Compare the paths with
+# t/libmufile-smoke.sh.
+[global]
+ioengine=libmufile
+directory=${FIO_DIR}
+gpu_dev_ids=${GPU_DEV_IDS}
+musa_io=mufile
+# 'direct' must be 1 when using musa_io=mufile
+direct=1
+# 'bs' must be a multiple of the page size
+bs=1m
+size=64m
+numjobs=16
+# musaMalloc fails when too many processes attach to one GPU, use threads
+thread
+# Do not leave verify-state files in the current directory.
+verify_state_save=0
+
+[read]
+rw=read
+
+[write]
+rw=write
+
+[randread]
+rw=randread
+
+[randwrite]
+rw=randwrite
+
+[verify]
+rw=write
+verify=md5
+
+[randverify]
+rw=randwrite
+verify=md5
diff --git a/examples/libmufile-posix.fio b/examples/libmufile-posix.fio
new file mode 100644
index 00000000..5608b67a
--- /dev/null
+++ b/examples/libmufile-posix.fio
@@ -0,0 +1,45 @@
+# Example libmufile job, using POSIX I/O
+#
+# Required environment variables:
+#     GPU_DEV_IDS : refer to option 'gpu_dev_ids'
+#     FIO_DIR     : 'directory'. musa_io=posix, so the path(s) may point to
+#                   any POSIX filesystem(s)
+#
+# musa_io=posix does not register the fd with mtfs. pread/pwrite use the
+# CPU buffer; musaMemcpy accounts for the bounce that a non-GDS app would pay.
+# 'direct' and 'size' differ from libmufile-mufile.fio. Compare the paths with
+# t/libmufile-smoke.sh.
+[global]
+ioengine=libmufile
+directory=${FIO_DIR}
+gpu_dev_ids=${GPU_DEV_IDS}
+musa_io=posix
+# 'direct' may be 1 or 0 when using musa_io=posix
+direct=0
+bs=1m
+size=1G
+numjobs=16
+# musaMalloc fails when too many processes attach to one GPU, use threads
+thread
+# Do not leave verify-state files in the current directory.
+verify_state_save=0
+
+[read]
+rw=read
+
+[write]
+rw=write
+
+[randread]
+rw=randread
+
+[randwrite]
+rw=randwrite
+
+[verify]
+rw=write
+verify=md5
+
+[randverify]
+rw=randwrite
+verify=md5
diff --git a/fio.1 b/fio.1
index 1f9ec1f9..12d4ce8e 100644
--- a/fio.1
+++ b/fio.1
@@ -2177,6 +2177,17 @@ not be \fBcudamalloc\fR. This ioengine defines engine specific options.
 (See \fIhttps://rocm.docs.amd.com\fR for information on ROCm hipFile
 and how to install the ROCm stack.)
 .TP
+.B libmufile
+Synchronous I/O for Moore Threads GPUs using the libmufile C API.
+\fBmusa_io=mufile\fR requests the mtfs direct-storage path;
+\fBmusa_io=posix\fR uses POSIX I/O and musaMemcpy as a control.
+This engine allocates its own buffers. Do not set \fBiomem\fR or \fBmem\fR.
+With \fBmusa_io=mufile\fR, \fBbs\fR times \fBiodepth\fR of GPU memory is
+registered with libmufile, and a registration larger than 16 MiB fails.
+See the Building with libmufile section in README.rst for installation
+prerequisites and tests, and \fIhttps://developer.mthreads.com/\fR for vendor
+software and documentation. This ioengine defines engine specific options.
+.TP
 .B dfs
 I/O engine supporting asynchronous read and write operations to the DAOS File
 System (DFS) via libdfs.
@@ -3044,9 +3055,10 @@ Example URIs:
 .RE
 .RE
 .TP
-.BI (libcufile)gpu_dev_ids\fR=\fPstr
-Specify the GPU IDs to use with CUDA. This is a colon-separated list of int.
+.BI (libcufile,libhipfile,libmufile)gpu_dev_ids\fR=\fPstr
+Specify the GPU IDs to use. This is a colon-separated list of int.
 GPUs are assigned to workers roundrobin. Default is 0.
+libcufile, libhipfile, and libmufile share this option.
 .TP
 .BI (libcufile)gpu_peer_access\fR=\fPstr
 Configure CUDA peer access in \fBcufile\fR mode. Default is \fBnone\fR. Set
@@ -3083,10 +3095,6 @@ the use of cudaMemcpy.
 .RE
 .RE
 .TP
-.BI (libhipfile)gpu_dev_ids\fR=\fPstr
-Specify the GPU IDs to use with ROCm. This is a colon-separated list of int.
-GPUs are assigned to workers roundrobin. Default is 0.
-.TP
 .BI (libhipfile)rocm_io\fR=\fPstr
 Specify the type of I/O to use with ROCm. This option
 takes the following values:
@@ -3111,6 +3119,33 @@ the use of hipMemcpy.
 .RE
 .RE
 .TP
+.BI (libmufile)musa_io\fR=\fPstr
+Specify the type of I/O to use with MUSA. This option
+takes the following values:
+.RS
+.RS
+.TP
+.B mufile (default)
+Use libmufile and mtfs. This option performs I/O directly
+between a supported filesystem and GPU buffers. The direct path avoids
+host staging, but library compatibility mode may use it. If \fBverify\fR is set,
+musaMemcpy is used to copy verification data between RAM and GPU(s).
+Verification data is copied from RAM to GPU before a write
+and from GPU to RAM after a read.
+\fBdirect\fR must be 1.
+Use page-aligned file offsets and a \fBbs\fR that is a multiple of the page
+size. With compatibility mode disabled, unaligned I/O fails with a
+libmufile error.
+.TP
+.BI posix
+Use POSIX to perform I/O with a RAM buffer, and use
+musaMemcpy to transfer data between RAM and the GPU(s).
+Data is copied from GPU to RAM before a write and copied
+from RAM to GPU after a read. \fBverify\fR does not affect
+the use of musaMemcpy.
+.RE
+.RE
+.TP
 .BI (dfs)pool
 Specify the label or UUID of the DAOS pool to connect to.
 .TP
diff --git a/iolog.c b/iolog.c
index 41a3102c..8026d5e8 100644
--- a/iolog.c
+++ b/iolog.c
@@ -418,26 +418,28 @@ void write_iolog_close(struct thread_data *td)
 	td->iolog_buf = NULL;
 }
 
+#define IOLOG_DEFAULT_ITEMS_TO_FETCH	10
+
 int64_t iolog_items_to_fetch(struct thread_data *td)
 {
 	struct timespec now;
 	uint64_t elapsed;
-	uint64_t for_1s;
-	int64_t items_to_fetch;
+	int64_t items_rate, items_to_fetch, items_consumed;
 
 	if (!td->io_log_highmark)
-		return 10;
-
+		return IOLOG_DEFAULT_ITEMS_TO_FETCH;
 
 	fio_gettime(&now, NULL);
 	elapsed = ntime_since(&td->io_log_highmark_time, &now);
 	if (elapsed) {
-		for_1s = (td->io_log_highmark - td->io_log_current) * 1000000000 / elapsed;
-		items_to_fetch = for_1s - td->io_log_current;
-		if (items_to_fetch < 0)
-			items_to_fetch = 0;
-	} else
+		items_consumed = td->io_log_highmark - td->io_log_current;
+		items_rate = items_consumed * 1000000000LL / elapsed;
+		items_to_fetch = items_rate - td->io_log_current;
+		if (items_to_fetch <= 0)
+			items_to_fetch = IOLOG_DEFAULT_ITEMS_TO_FETCH;
+	} else {
 		items_to_fetch = 0;
+	}
 
 	td->io_log_highmark = td->io_log_current + items_to_fetch;
 	td->io_log_checkmark = (td->io_log_highmark + 1) / 2;
@@ -582,30 +584,38 @@ static bool read_iolog(struct thread_data *td)
 			continue;
 		}
 
-		if (rw == DDIR_READ)
+		switch (rw) {
+		case DDIR_READ:
 			reads++;
-		else if (rw == DDIR_WRITE) {
+			break;
+		case DDIR_WRITE:
 			/*
 			 * Don't add a write for ro mode
 			 */
 			if (read_only)
 				continue;
 			writes++;
-		} else if (rw == DDIR_TRIM) {
+			break;
+		case DDIR_TRIM:
 			/*
 			 * Don't add a trim for ro mode
 			 */
 			if (read_only)
 				continue;
 			trims++;
-		} else if (rw == DDIR_WAIT) {
+			break;
+		case DDIR_WAIT:
 			if (td->o.no_stall)
 				continue;
 			waits++;
-		} else if (rw == DDIR_INVAL) {
-		} else if (ddir_sync(rw)) {
-			syncs++;
-		} else {
+			break;
+		case DDIR_INVAL:
+			break;
+		default:
+			if (ddir_sync(rw)) {
+				syncs++;
+				break;
+			}
 			log_err("bad ddir: %d\n", rw);
 			continue;
 		}
diff --git a/optgroup.c b/optgroup.c
index fdcce075..a6e7a949 100644
--- a/optgroup.c
+++ b/optgroup.c
@@ -189,6 +189,10 @@ static const struct opt_group fio_opt_cat_groups[] = {
 		.name	= "libhipfile I/O engine", /* libhipfile */
 		.mask	= FIO_OPT_G_LIBHIPFILE,
 	},
+	{
+		.name	= "libmufile I/O engine", /* libmufile */
+		.mask	= FIO_OPT_G_LIBMUFILE,
+	},
 	{
 		.name	= NULL,
 	},
diff --git a/optgroup.h b/optgroup.h
index 72aeee97..6e6a34f5 100644
--- a/optgroup.h
+++ b/optgroup.h
@@ -74,6 +74,7 @@ enum opt_category_group {
 	__FIO_OPT_G_XNVME,
 	__FIO_OPT_G_LIBBLKIO,
 	__FIO_OPT_G_LIBHIPFILE,
+	__FIO_OPT_G_LIBMUFILE,
 
 	FIO_OPT_G_RATE		= (1ULL << __FIO_OPT_G_RATE),
 	FIO_OPT_G_ZONE		= (1ULL << __FIO_OPT_G_ZONE),
@@ -122,6 +123,7 @@ enum opt_category_group {
 	FIO_OPT_G_XNVME         = (1ULL << __FIO_OPT_G_XNVME),
 	FIO_OPT_G_LIBBLKIO	= (1ULL << __FIO_OPT_G_LIBBLKIO),
 	FIO_OPT_G_LIBHIPFILE	= (1ULL << __FIO_OPT_G_LIBHIPFILE),
+	FIO_OPT_G_LIBMUFILE	= (1ULL << __FIO_OPT_G_LIBMUFILE),
 };
 
 extern const struct opt_group *opt_group_from_mask(uint64_t *mask);
diff --git a/t/libmufile-smoke.sh b/t/libmufile-smoke.sh
new file mode 100755
index 00000000..cf65f871
--- /dev/null
+++ b/t/libmufile-smoke.sh
@@ -0,0 +1,74 @@
+#!/bin/sh
+#
+# Run the libmufile direct, POSIX, verify, and random workloads when hardware
+# prerequisites are available. This is intentionally a manual hardware test.
+#
+
+set -eu
+
+root=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
+fio="${FIO_BIN:-$root/fio}"
+
+if ! "$fio" --enghelp=libmufile >/dev/null 2>&1; then
+	echo "SKIP libmufile engine is not built"
+	exit 0
+fi
+if [ -z "${FIO_DIR:-}" ] || [ -z "${GPU_DEV_IDS:-}" ]; then
+	echo "SKIP set FIO_DIR and GPU_DEV_IDS to run on hardware"
+	exit 0
+fi
+
+FIO_DIR=$(mktemp -d "$FIO_DIR/fio-libmufile.XXXXXX")
+FIO_DIR=$(CDPATH= cd -- "$FIO_DIR" && pwd)
+export FIO_DIR
+trap 'rm -rf "$FIO_DIR"' EXIT
+trap 'exit 1' INT QUIT TERM
+
+# Generated here so examples/ can change on their own. numjobs is 16, so free
+# space must cover 16 times this per-thread size. filename_format omits
+# $jobname: read reuses write's files, and both paths share those names.
+size="${LIBMUFILE_SMOKE_SIZE:-1G}"
+
+make_job() {
+	cat >"$FIO_DIR/libmufile-$1.fio" <<EOF
+[global]
+ioengine=libmufile
+directory=$FIO_DIR
+gpu_dev_ids=$GPU_DEV_IDS
+musa_io=$1
+direct=1
+bs=1m
+size=$size
+numjobs=16
+thread
+filename_format=job.\$jobnum.\$filenum
+verify_state_save=0
+
+[write]
+rw=write
+
+[read]
+rw=read
+
+[verify]
+rw=write
+verify=md5
+
+[randverify]
+rw=randwrite
+size=16m
+verify=md5
+EOF
+}
+
+run_section() {
+	"$fio" --section="$1" "$FIO_DIR/libmufile-$2.fio"
+}
+
+for path in mufile posix; do
+	make_job "$path"
+	run_section write "$path"
+	run_section read "$path"
+	run_section verify "$path"
+done
+run_section randverify mufile
diff --git a/unittests/engines/libmufile_errno.c b/unittests/engines/libmufile_errno.c
new file mode 100644
index 00000000..46d4047b
--- /dev/null
+++ b/unittests/engines/libmufile_errno.c
@@ -0,0 +1,57 @@
+#include <limits.h>
+
+#include "../unittest.h"
+
+#include "../../engines/libmufile_errno.h"
+
+static void test_positive_and_zero_unchanged(void)
+{
+	CU_ASSERT_EQUAL(libmufile_translate_return(4096), 4096);
+	CU_ASSERT_EQUAL(libmufile_translate_return(0), 0);
+}
+
+static void test_errno_sentinel_is_shifted(void)
+{
+	ssize_t shifted = libmufile_translate_return(-1);
+
+	CU_ASSERT_EQUAL(shifted, -(ssize_t)(1 + LIBMUFILE_ERR_ALIAS));
+	CU_ASSERT_NOT_EQUAL(shifted, -1);
+	CU_ASSERT_EQUAL(libmufile_translate_error_code(-shifted), 1);
+}
+
+static void test_other_negative_unchanged(void)
+{
+	CU_ASSERT_EQUAL(libmufile_translate_return(-5), -5);
+	CU_ASSERT_EQUAL(libmufile_translate_return(-1001), -1001);
+}
+
+static void test_alias_restores_driver_not_initialized(void)
+{
+	CU_ASSERT_EQUAL(libmufile_translate_error_code(1 + LIBMUFILE_ERR_ALIAS), 1);
+	CU_ASSERT_EQUAL(libmufile_translate_error_code(5), 5);
+	CU_ASSERT_EQUAL(LIBMUFILE_ERR_ALIAS, 1000);
+}
+
+static void test_error_code_bounds(void)
+{
+	CU_ASSERT_TRUE(libmufile_error_code_is_valid(0, 34));
+	CU_ASSERT_TRUE(libmufile_error_code_is_valid(33, 34));
+	CU_ASSERT_FALSE(libmufile_error_code_is_valid(-1, 34));
+	CU_ASSERT_FALSE(libmufile_error_code_is_valid(34, 34));
+	CU_ASSERT_FALSE(libmufile_error_code_is_valid(35, 34));
+	CU_ASSERT_FALSE(libmufile_error_code_is_valid(INT_MAX, 34));
+}
+
+static struct fio_unittest_entry tests[] = {
+	{ "libmufile_errno/positive", test_positive_and_zero_unchanged },
+	{ "libmufile_errno/sentinel", test_errno_sentinel_is_shifted },
+	{ "libmufile_errno/other", test_other_negative_unchanged },
+	{ "libmufile_errno/restore", test_alias_restores_driver_not_initialized },
+	{ "libmufile_errno/bounds", test_error_code_bounds },
+	{ NULL, NULL },
+};
+
+CU_ErrorCode fio_unittest_libmufile_errno(void)
+{
+	return fio_unittest_add_suite("engines/libmufile_errno.h", NULL, NULL, tests);
+}
diff --git a/unittests/unittest.c b/unittests/unittest.c
index c4316322..dbe5a3b3 100644
--- a/unittests/unittest.c
+++ b/unittests/unittest.c
@@ -55,6 +55,7 @@ int main(void)
 	fio_unittest_register(fio_unittest_oslib_strndup);
 	fio_unittest_register(fio_unittest_oslib_strcasestr);
 	fio_unittest_register(fio_unittest_oslib_strsep);
+	fio_unittest_register(fio_unittest_libmufile_errno);
 #if defined(__linux__) || defined(__ANDROID__)
 	fio_unittest_register(fio_unittest_cgroup);
 #endif
diff --git a/unittests/unittest.h b/unittests/unittest.h
index 6f2ac776..26e9137e 100644
--- a/unittests/unittest.h
+++ b/unittests/unittest.h
@@ -22,6 +22,7 @@ CU_ErrorCode fio_unittest_oslib_strlcat(void);
 CU_ErrorCode fio_unittest_oslib_strndup(void);
 CU_ErrorCode fio_unittest_oslib_strcasestr(void);
 CU_ErrorCode fio_unittest_oslib_strsep(void);
+CU_ErrorCode fio_unittest_libmufile_errno(void);
 #if defined(__linux__) || defined(__ANDROID__)
 CU_ErrorCode fio_unittest_cgroup(void);
 #endif
