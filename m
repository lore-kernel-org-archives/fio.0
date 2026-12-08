Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734816;
	b=NvAerS7Gn6g2tmoaPOUbUxaI9Yn0Egz1zHJslq3Th35N0My6TJ8aJleOY0ASSaRAhSey
	 +Vh9APlQPJQ7QrfGHb4gUATfqOWwoHSfrl0lF9ITlJ8G08drKoJUpXXcAThFeDKQTNNqW
	 LfS4ZlMIYIo6UZVUijqFgY9uqrw2BjdHMAUQROLPYVn5da0khwLFgRtVtEvoLi3EtHhh6
	 RezW+Eg8qHPX6FdJT4Ekc0M2axwzrTu2sD0UKQCwrkrYJik1YR0LSbFKf5RQnvs4RCZbQ
	 Tkp/i9n8HwA5ltgnnpD/4id8Edv99QdJ1YOaaGPnPayqUi1FwjtZ/GBMWRri7jeLJGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734816;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Subject:From:To:
	 User-Agent:Date:Message-Id;
	bh=H8n2VKeq6K0YnVpZPLMEhD1WKdq2XyNj1bZq/Tv8BUE=;
	b=VgudVoLQJT3pRN97R7Rd5NlNY9lCBF6n2CBRFFtPt7gqM8mwAlgFH/7wm8cK/KRwqY0q
	 Rah5Yg6O3A41uSbyY/CPxP2Hh9Z7xBezkRoPC+cUN5CMkvgxDerGC4FsAup6LFJYxj96B
	 YTDtshIxlsqzG8fbecJYmXhyGbce0YACgqwz8UYinI/dvJmfhyQqwvHVu/mLwtAd7k8s7
	 FDjDc8myH46cIY+NGWJDFY1H9vLVZLnWbxk2WXwowYTcpCmeoG0TtofwK4WDDRN20qtd5
	 nH0v46tSm1EOwFmeDgWFty/zFFghzias38h/ktOMRR+ZZb5O+/T+NWYaHUy0nEPjE7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.dk;
	spf=fail smtp.mailfrom=kernel.dk;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=OPCpw3iV;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7743606A31D
	for <fio@vger.kernel.org>; Tue,  8 Dec 2026 13:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7743606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=OPCpw3iV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Message-Id:Date:To:From:Subject:Sender
	:Reply-To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=H8n2VKeq6K0YnVpZPLMEhD1WKdq2XyNj1bZq/Tv8BUE=; b=OPCpw3iVR6X1bywKDiIYVcXsF1
	sYc+QvjPmwh2OCWt8k3LKHUXY9yh6Hq+io99kfOWrzDXa5t0U/mJht/8NvhPNsQSXbZ+2WD/qNNMA
	jtqx2HaqsiFtU46kcicdTv0+LzJN+1BMZQVRt47PNyQTSgKdlRk0+Xne0Qjv2sRQ4q/nrXMJylZjZ
	+pjjAGLguhY12CXh597lrFeh1uI/xFA6ra3RQ34XvCZBoOWnLyoLeUy/cocamIyWMObDnM23QOWn/
	ysDgamvPl/C9RNirx+QecnyMYD6JEbbYBoThqpkn/mVsOTHe8KFFtLva0QLaFi109NvKKMtF3Advk
	Xnjq0UHw==;
Received: from [96.43.243.2] (helo=kernel.dk)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaune-0000000HO1U-1I6Q
	for fio@vger.kernel.org;
	Tue, 08 Dec 2026 13:00:11 +0000
Received: by kernel.dk (Postfix, from userid 1000)
	id 255C91BC01D2; Tue,  8 Dec 2026 06:00:02 -0700 (MST)
Subject: Recent changes (master)
From: Jens Axboe <axboe@kernel.dk>
To: <fio@vger.kernel.org>
User-Agent: mail (GNU Mailutils 3.17)
Date: Tue,  8 Dec 2026 06:00:02 -0700
Message-Id: <20261208130002.255C91BC01D2@kernel.dk>
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list

The following changes since commit 14cb88074d190c5193ad062660ea31ce4aae57b0:

  Merge branch 'feat/musa_support' of https://github.com/superleo/fio (2026-12-02 13:31:12 -0500)

are available in the Git repository at:

  git://git.kernel.dk/fio.git master

for you to fetch changes up to 0d4c8f40d19f2cc761c0074e94b7515b01852984:

  ci: add a make style check for pull requests (2026-12-07 11:59:11 -0500)

----------------------------------------------------------------
Jens Axboe (1):
      Merge branch 'engines/xnvme-v0.8' of github.com:karlowich/fio

Karl Bonde Torp (2):
      engines/xnvme: update to the xNVMe v0.8 API
      engines/xnvme: fail the job on errors instead of asserting

Swarna Prabhu (1):
      fio: add 'make style' target to check patch style

Vincent Fu (2):
      Merge branch 'check_style_v2_wip' of https://github.com/swarnagh6/fio
      ci: add a make style check for pull requests

 .gitattributes           |   2 +
 .github/workflows/ci.yml |  13 +++++
 .gitlint                 |  18 ++++++
 HOWTO.rst                | 112 +++++++++++++++++--------------------
 Makefile                 |  13 ++++-
 README.rst               |  44 +++++++++++++++
 configure                |   2 +-
 engines/xnvme.c          |  68 +++++++++++------------
 fio.1                    | 114 ++++++++++++++------------------------
 tools/check_style.py     | 140 +++++++++++++++++++++++++++++++++++++++++++++++
 10 files changed, 351 insertions(+), 175 deletions(-)
 create mode 100644 .gitattributes
 create mode 100644 .gitlint
 create mode 100755 tools/check_style.py

---

Diff of recent changes:

diff --git a/.gitattributes b/.gitattributes
new file mode 100644
index 00000000..9576b855
--- /dev/null
+++ b/.gitattributes
@@ -0,0 +1,2 @@
+*.c whitespace=indent-with-non-tab,tabwidth=8
+*.h whitespace=indent-with-non-tab,tabwidth=8
diff --git a/.github/workflows/ci.yml b/.github/workflows/ci.yml
index ff024d6a..a6a4841b 100644
--- a/.github/workflows/ci.yml
+++ b/.github/workflows/ci.yml
@@ -170,3 +170,16 @@ jobs:
       run:  ${{matrix.shell}} ./ci/actions-smoke-test.sh
     - name: Full test
       run:  ${{matrix.shell}} ./ci/actions-full-test.sh
+
+  style:
+    if: github.event_name == 'pull_request'
+    runs-on: ubuntu-latest
+    steps:
+    - name: Checkout repo
+      uses: actions/checkout@v6
+      with:
+        fetch-depth: 0
+    - name: Install gitlint
+      run: pipx install 'gitlint-core[trusted-deps]==0.19.1'
+    - name: Style check
+      run: make style STYLE_FLAGS="--base ${{ github.event.pull_request.base.sha }}"
diff --git a/.gitlint b/.gitlint
new file mode 100644
index 00000000..ccfe8392
--- /dev/null
+++ b/.gitlint
@@ -0,0 +1,18 @@
+[general]
+contrib = contrib-body-requires-signed-off-by
+ignore = title-trailing-punctuation,title-must-not-contain-word,title-min-length,body-min-length
+ignore-revert-commits = false
+regex-style-search = true
+
+[title-max-length]
+line-length = 72
+
+[body-max-line-length]
+line-length = 74
+
+[ignore-body-lines]
+regex = https?://|^\s|^[>$#]|^Fixes: |^[\w./-]+:\d+:|^[\w./-]+:[ \t]+\d+[ \t]+in[ \t]+\w+\(\)|^\d+(?: {2,}|\t)
+
+[ignore-by-title]
+regex = ^(Revert|Reapply) "
+ignore = title-max-length
diff --git a/HOWTO.rst b/HOWTO.rst
index f2abd0a9..52f66fb6 100644
--- a/HOWTO.rst
+++ b/HOWTO.rst
@@ -2416,8 +2416,9 @@ I/O engine
 		**xnvme**
 			I/O engine using the xNVMe C API, for NVMe devices. The xnvme engine provides
 			flexibility to access GNU/Linux Kernel NVMe driver via libaio, IOCTLs, io_uring,
-			the SPDK NVMe driver, or your own custom NVMe driver. The xnvme engine includes
-			engine specific options. (See https://xnvme.io).
+			the SPDK, libvfn or uPCIe user-space NVMe drivers, or your own custom NVMe
+			driver. Requires xNVMe v0.8.0 or later. The xnvme engine includes engine
+			specific options. (See https://xnvme.io).
 
 		**libblkio**
 			Use the libblkio library
@@ -3438,64 +3439,59 @@ with the caveat that when used on the command line, they must come after the
 
 	If set, stdout and stderr streams are redirected to files named from the job name. Default is true.
 
-.. option:: xnvme_async=str : [xnvme]
+.. option:: xnvme_be=str : [xnvme]
+
+	Select the xnvme backend configuration, which sets the async, sync,
+	admin and memory interfaces together. When not set, xnvme picks a
+	configuration matching the device. The configurations of Linux, named
+	after their async interface, by the filename they take:
 
-	Select the xnvme async command interface. This can take these values.
-
-	**emu**
-		This is default and use to emulate asynchronous I/O by using a
-		single thread to create a queue pair on top of a synchronous
-		I/O interface using the NVMe driver IOCTL.
-	**thrpool**
-		Emulate an asynchronous I/O interface with a pool of userspace
-		threads on top of a synchronous I/O interface using the NVMe
-		driver IOCTL. By default four threads are used.
-	**io_uring**
-		Linux native asynchronous I/O interface which supports both
-		direct and buffered I/O.
+	**io_uring**, **libaio**, **thrpool**, **emu**, **posix**
+		An NVMe namespace through its block device, such as
+		/dev/nvme0n1.
 	**io_uring_cmd**
-		Fast Linux native asynchronous I/O interface for NVMe pass
-		through commands. This only works with NVMe character device
-		(/dev/ngXnY).
-	**libaio**
-		Use Linux aio for Asynchronous I/O.
-	**posix**
-		Use the posix asynchronous I/O interface to perform one or
-		more I/O operations asynchronously.
-	**vfio**
-		Use the user-space VFIO-based backend, implemented using
-		libvfn instead of SPDK.
-	**nil**
-		Do not transfer any data; just pretend to. This is mainly used
-		for introspective performance evaluation.
+		An NVMe namespace through its character device, such as
+		/dev/ng0n1, with io_uring passthru.
+	**io_uring_bdev**, **libaio_bdev**, **thrpool_bdev**, **emu_bdev**
+		Any other block device, such as /dev/sda, through the block
+		layer.
+	**io_uring_file**, **libaio_file**, **thrpool_file**, **emu_file**
+		A regular file, named by its path.
+	**upcie**, **spdk**, **libvfn**
+		An NVMe controller through a user-space NVMe driver, named by its
+		PCI address with the colons escaped, such as 0000\\:01\\:00.0,
+		and the namespace by :option:`xnvme_dev_nsid`. **spdk** also
+		takes an NVMe over Fabrics target, such as 10.0.0.1\\:4420.
+		**libvfn** needs a libvfn newer than v5.1.0 when the kernel
+		provides VFIO device files (CONFIG_VFIO_DEVICE_CDEV).
+	**ramdisk_thrpool**, **ramdisk_emu**
+		A device in memory, named by its size, such as 1GB.
+
+	Instead of a configuration, :option:`xnvme_async`, :option:`xnvme_sync`
+	and :option:`xnvme_admin` can narrow the choice, alone or with a
+	platform name, such as **linux**. See
+	https://xnvme.io/background/backends/ for the configurations of
+	FreeBSD, macOS and Windows, and the interfaces of each.
 
-.. option:: xnvme_sync=str : [xnvme]
+.. option:: xnvme_async=str : [xnvme]
 
-	Select the xnvme synchronous command interface. This can take these values.
+	Select the xnvme async command interface. Rarely needed, see
+	:option:`xnvme_be`.
 
-	**nvme**
-		This is default and uses Linux NVMe Driver ioctl() for
-		synchronous I/O.
-	**psync**
-		This supports regular as well as vectored pread() and pwrite()
-		commands.
-	**block**
-		This is the same as psync except that it also supports zone
-		management commands using Linux block layer IOCTLs.
+.. option:: xnvme_sync=str : [xnvme]
 
-.. option:: xnvme_admin=str : [xnvme]
+	Select the xnvme synchronous command interface. Rarely needed, see
+	:option:`xnvme_be`.
 
-	Select the xnvme admin command interface. This can take these values.
+.. option:: xnvme_admin=str : [xnvme]
 
-	**nvme**
-		This is default and uses linux NVMe Driver ioctl() for admin
-		commands.
-	**block**
-		Use Linux Block Layer ioctl() and sysfs for admin commands.
+	Select the xnvme admin command interface. Rarely needed, see
+	:option:`xnvme_be`.
 
 .. option:: xnvme_dev_nsid=int : [xnvme]
 
-	xnvme namespace identifier for userspace NVMe driver, SPDK or vfio.
+	xnvme namespace identifier for userspace NVMe driver, SPDK, libvfn or
+	uPCIe.
 
 .. option:: xnvme_dev_subnqn=str : [xnvme]
 
@@ -3504,20 +3500,10 @@ with the caveat that when used on the command line, they must come after the
 
 .. option:: xnvme_mem=str : [xnvme]
 
-	Select the xnvme memory backend. This can take these values.
-
-	**posix**
-		This is the default posix memory backend for linux NVMe driver.
-	**hugepage**
-		Use hugepages, instead of existing posix memory backend. The
-		memory backend uses hugetlbfs. This require users to allocate
-		hugepages, mount hugetlbfs and set an environment variable for
-		XNVME_HUGETLB_PATH.
-	**spdk**
-		Uses SPDK's memory allocator.
-	**vfio**
-		Uses libvfn's memory allocator. This also specifies the use
-		of libvfn backend instead of SPDK.
+	Select the xnvme memory backend. :option:`xnvme_be` sets it;
+	**hugepage** uses reserved hugepages instead, where the configuration
+	allows it. See https://xnvme.io/background/backends/ for the other
+	values.
 
 .. option:: xnvme_iovec=int : [xnvme]
 
diff --git a/Makefile b/Makefile
index 5fa9960a..a270e4c9 100644
--- a/Makefile
+++ b/Makefile
@@ -4,6 +4,8 @@ endif
 
 VPATH := $(SRCDIR)
 
+PYTHON ?= python3
+
 all: fio
 
 config-host.mak: configure
@@ -15,7 +17,7 @@ config-host.mak: configure
 	  sed -n "/.*Configured with/s/[^:]*: //p" "$@" | sh;	\
 	fi
 
-ifneq ($(MAKECMDGOALS),clean)
+ifneq ($(filter-out clean style,$(if $(MAKECMDGOALS),$(MAKECMDGOALS),all)),)
 include config-host.mak
 endif
 
@@ -315,7 +317,9 @@ endif
 
 FIO-VERSION-FILE: FORCE
 	@$(SHELL) $(SRCDIR)/FIO-VERSION-GEN
+ifneq ($(filter-out style,$(if $(MAKECMDGOALS),$(MAKECMDGOALS),all)),)
 -include FIO-VERSION-FILE
+endif
 
 override CFLAGS := -DFIO_VERSION='"$(FIO_VERSION)"' $(FIO_CFLAGS) $(CFLAGS)
 
@@ -333,7 +337,9 @@ FIO_OBJS += lex.yy.o y.tab.o
 GFIO_OBJS += lex.yy.o y.tab.o
 endif
 
+ifneq ($(filter-out style,$(if $(MAKECMDGOALS),$(MAKECMDGOALS),all)),)
 -include $(OBJS:.o=.d) $(T_OBJS:.o=.d) $(UT_OBJS:.o=.d)
+endif
 
 T_SMALLOC_OBJS = t/stest.o
 T_SMALLOC_OBJS += gettime.o fio_sem.o pshared.o smalloc.o t/log.o t/debug.o \
@@ -680,6 +686,9 @@ doc: tools/plot/fio2gnuplot.1
 	@man -t tools/plot/fio2gnuplot.1 | ps2pdf - fio2gnuplot.pdf
 	@man -t tools/hist/fiologparser_hist.py.1 | ps2pdf - fiologparser_hist.pdf
 
+style:
+	@$(PYTHON) $(SRCDIR)/tools/check_style.py $(STYLE_FLAGS)
+
 test: fio
 	./fio --minimal --thread --exitall_on_error --runtime=1s --name=nulltest --ioengine=null --rw=randrw --iodepth=2 --norandommap --random_generator=tausworthe64 --size=16T --name=verifyfstest --filename=fiotestfile.tmp --unlink=1 --rw=write --verify=crc32c --verify_state_save=0 --size=16K
 
@@ -718,4 +727,4 @@ endif
 	$(INSTALL) -m 755 -d $(DESTDIR)$(sharedir)
 	$(INSTALL) -m 644 $(SRCDIR)/tools/plot/*gpm $(DESTDIR)$(sharedir)/
 
-.PHONY: test fulltest
+.PHONY: test fulltest style
diff --git a/README.rst b/README.rst
index 35cf039e..42ae50dd 100644
--- a/README.rst
+++ b/README.rst
@@ -44,6 +44,50 @@ reason, either one of these is safe to use as a backup:
 	https://github.com/axboe/fio.git
 
 
+Style checks
+------------
+
+Before sending a patch, check your changes for style issues.
+This does not build fio and needs only Python 3 and Git::
+
+	$ make style
+	$ make style STYLE_FLAGS="--staged"
+	$ make style STYLE_FLAGS="--base HEAD~3"
+
+By default, commits and uncommitted changes to tracked files are compared
+with the merge-base of ``HEAD`` and ``origin/master``. Use ``--staged`` to
+check only the index, or ``--base <commit>`` to compare with another commit.
+
+Only ``.c`` and ``.h`` files are checked for whitespace. ``make style`` runs
+``git diff --check`` to report whitespace errors and conflict markers on
+changed lines. ``.gitattributes`` requires tab indentation with a tab width
+of eight columns.
+
+When installed, ``gitlint`` also checks commit messages in ``<base>..HEAD``,
+and the ``--staged`` option affects only whitespace checks. The ``.gitlint``
+configuration limits titles to 72 characters, requires an empty second line,
+limits body lines to 74 characters and requires a ``Signed-off-by`` trailer.
+Titles starting with ``Revert "`` or ``Reapply "`` are exempt from the title
+length limit only.
+
+Body lines in commit messages are ignored if they contain HTTP or HTTPS URLs
+or start with whitespace, quote markers, shell prompts, ``Fixes:`` trailers
+or compiler locations. Coverity location headers are also ignored, as are
+numbered source lines whose number is followed by at least two spaces or a
+tab.
+
+Missing ``gitlint`` is reported as a skip. Use ``--no-gitlint`` to
+disable commit-message checks::
+
+	$ make style STYLE_FLAGS="--no-gitlint"
+
+The summary reports ``PASS`` or ``FAIL`` for whitespace checks and ``PASS`` or
+``FAIL`` or ``SKIP`` for gitlint.
+``python3 tools/check_style.py`` returns the exit status 0 = pass, 1 =
+whitespace or commit-message violations, 2 = tool or Git error.
+``make style`` returns 0 on success and 2 on any failure as GNU Make does
+for a failure.
+
 Mailing list
 ------------
 
diff --git a/configure b/configure
index 1c93813e..e16fa001 100755
--- a/configure
+++ b/configure
@@ -2829,7 +2829,7 @@ print_config "BSG uring command support" "$bsg_uring_cmd"
 ##########################################
 # Check if we have xnvme
 if test "$xnvme" != "no" ; then
-  if check_min_lib_version xnvme 0.7.4; then
+  if check_min_lib_version xnvme 0.8.0; then
     xnvme="yes"
     xnvme_cflags=$(pkg-config --cflags xnvme)
     xnvme_libs=$(pkg-config --libs xnvme)
diff --git a/engines/xnvme.c b/engines/xnvme.c
index 5f1af78d..3655462b 100644
--- a/engines/xnvme.c
+++ b/engines/xnvme.c
@@ -61,7 +61,7 @@ struct xnvme_fioe_data {
 	uint64_t nallocated;
 
 	struct iovec *iovec;
-	struct iovec *md_iovec;
+	uint8_t _pad[8];
 
 	struct xnvme_fioe_fwrap files[];
 };
@@ -132,7 +132,7 @@ static struct fio_option options[] = {
 		.lname = "xNVMe Backend",
 		.type = FIO_OPT_STR_STORE,
 		.off1 = offsetof(struct xnvme_fioe_options, xnvme_be),
-		.help = "Select xNVMe backend [spdk,linux,fbsd]",
+		.help = "Select xNVMe backend configuration, e.g. io_uring, spdk, libvfn, upcie",
 		.category = FIO_OPT_C_ENGINE,
 		.group = FIO_OPT_G_XNVME,
 	},
@@ -151,7 +151,7 @@ static struct fio_option options[] = {
 		.type = FIO_OPT_STR_STORE,
 		.off1 = offsetof(struct xnvme_fioe_options, xnvme_async),
 		.help = "Select xNVMe async. interface: "
-			"[emu,thrpool,io_uring,io_uring_cmd,libaio,posix,vfio,nil]",
+			"[emu,thrpool,io_uring,io_uring_cmd,libaio,posix,libvfn,upcie,nil]",
 		.category = FIO_OPT_C_ENGINE,
 		.group = FIO_OPT_G_XNVME,
 	},
@@ -287,7 +287,9 @@ static void cb_pool(struct xnvme_cmd_ctx *ctx, void *cb_arg)
 static struct xnvme_opts xnvme_opts_from_fioe(struct thread_data *td)
 {
 	struct xnvme_fioe_options *o = td->eo;
-	struct xnvme_opts opts = xnvme_opts_default();
+	struct xnvme_opts opts = { 0 };
+
+	xnvme_opts_set_defaults(&opts);
 
 	opts.nsid = o->xnvme_dev_nsid;
 	opts.subnqn = o->xnvme_dev_subnqn;
@@ -341,7 +343,6 @@ static void xnvme_fioe_cleanup(struct thread_data *td)
 
 	free(xd->iocq);
 	free(xd->iovec);
-	free(xd->md_iovec);
 	free(xd);
 	td->io_ops_data = NULL;
 }
@@ -520,17 +521,6 @@ static int xnvme_fioe_init(struct thread_data *td)
 		}
 	}
 
-	if (o->xnvme_iovec && o->md_per_io_size) {
-		xd->md_iovec = calloc(td->o.iodepth, sizeof(*xd->md_iovec));
-		if (!xd->md_iovec) {
-			free(xd->iocq);
-			free(xd->iovec);
-			free(xd);
-			log_err("ioeng->init(): !calloc(xd->md_iovec), err(%d)\n", errno);
-			return 1;
-		}
-	}
-
 	xd->prev = -1;
 	td->io_ops_data = xd;
 
@@ -538,7 +528,7 @@ static int xnvme_fioe_init(struct thread_data *td)
 	{
 		if (_dev_open(td, f)) {
 			/*
-			 * Note: We are not freeing xd, iocq, iovec and md_iovec.
+			 * Note: We are not freeing xd, iocq and iovec.
 			 * This will be done as part of cleanup routine.
 			 */
 			log_err("ioeng->init(): failed; _dev_open(%s)\n", f->file_name);
@@ -692,9 +682,8 @@ static int xnvme_fioe_getevents(struct thread_data *td, unsigned int min, unsign
 					break;
 
 				default:
-					log_err("ioeng->getevents(): unhandled IO error\n");
-					assert(false);
-					return 0;
+					log_err("ioeng->getevents(): xnvme_queue_poke(), err(%d)\n", err);
+					return err;
 				}
 			}
 			if (xd->completed >= min) {
@@ -748,6 +737,8 @@ static enum fio_q_status xnvme_fioe_queue(struct thread_data *td, struct io_u *i
 	}
 
 	ctx = xnvme_queue_get_cmd_ctx(fwrap->queue);
+	if (!ctx)
+		return FIO_Q_BUSY;
 	ctx->async.cb_arg = io_u;
 
 	ctx->cmd.common.nsid = nsid;
@@ -772,7 +763,6 @@ static enum fio_q_status xnvme_fioe_queue(struct thread_data *td, struct io_u *i
 		xnvme_queue_put_cmd_ctx(ctx->async.queue, ctx);
 
 		io_u->error = ENOSYS;
-		assert(false);
 		return FIO_Q_COMPLETED;
 	}
 
@@ -835,14 +825,12 @@ static enum fio_q_status xnvme_fioe_queue(struct thread_data *td, struct io_u *i
 		xd->iovec[io_u->index].iov_base = io_u->xfer_buf;
 		xd->iovec[io_u->index].iov_len = io_u->xfer_buflen;
 		if (fwrap->md_nbytes && fwrap->lba_pow2) {
-			xd->md_iovec[io_u->index].iov_base = fio_req->md_buf;
-			xd->md_iovec[io_u->index].iov_len = fwrap->md_nbytes * (nlb + 1);
-			err = xnvme_cmd_passv(ctx, &xd->iovec[io_u->index], 1, io_u->xfer_buflen,
-					      &xd->md_iovec[io_u->index], 1,
-					      fwrap->md_nbytes * (nlb + 1));
+			err = xnvme_cmd_pass_iov(ctx, &xd->iovec[io_u->index], 1,
+						 io_u->xfer_buflen, fio_req->md_buf,
+						 fwrap->md_nbytes * (nlb + 1));
 		} else {
-			err = xnvme_cmd_passv(ctx, &xd->iovec[io_u->index], 1, io_u->xfer_buflen,
-					      NULL, 0, 0);
+			err = xnvme_cmd_pass_iov(ctx, &xd->iovec[io_u->index], 1,
+						 io_u->xfer_buflen, NULL, 0);
 		}
 	} else {
 		if (fwrap->md_nbytes && fwrap->lba_pow2)
@@ -866,7 +854,6 @@ static enum fio_q_status xnvme_fioe_queue(struct thread_data *td, struct io_u *i
 		xnvme_queue_put_cmd_ctx(ctx->async.queue, ctx);
 
 		io_u->error = abs(err);
-		assert(false);
 		return FIO_Q_COMPLETED;
 	}
 }
@@ -1106,7 +1093,14 @@ static int xnvme_fioe_report_zones(struct thread_data *td, struct fio_file *f, u
 
 	/* Transform the zone-report */
 	for (uint32_t idx = 0; idx < rprt->nentries; ++idx) {
-		struct xnvme_spec_znd_descr *descr = XNVME_ZND_REPORT_DESCR(rprt, idx);
+		struct xnvme_spec_znd_descr *descr = NULL;
+
+		err = xnvme_znd_report_get_descr(rprt, idx, &descr, NULL);
+		if (err) {
+			log_err("ioeng->report_zones(%s): xnvme_znd_report_get_descr(), err(%d)\n",
+				f->file_name, err);
+			goto exit;
+		}
 
 		zbdz[idx].start = descr->zslba << ssw;
 		zbdz[idx].len = lbafe->zsze << ssw;
@@ -1217,7 +1211,9 @@ static int xnvme_fioe_reset_wp(struct thread_data *td, struct fio_file *f, uint6
 	dprint(FD_ZBD, "first: 0x%lx, last: 0x%lx\n", first, last);
 
 	for (uint64_t zslba = first; zslba < last; zslba += geo->nsect) {
-		struct xnvme_cmd_ctx ctx = xnvme_cmd_ctx_from_dev(dev);
+		struct xnvme_cmd_ctx ctx = { 0 };
+
+		xnvme_dev_get_cmd_ctx(dev, &ctx);
 
 		if (zslba >= (geo->nsect * geo->nzone)) {
 			log_err("ioeng->reset_wp(): out-of-bounds\n");
@@ -1229,7 +1225,8 @@ static int xnvme_fioe_reset_wp(struct thread_data *td, struct fio_file *f, uint6
 					  XNVME_SPEC_ZND_CMD_MGMT_SEND_RESET, 0x0, NULL);
 		if (err || xnvme_cmd_ctx_cpl_status(&ctx)) {
 			err = err ? err : -EIO;
-			log_err("ioeng->reset_wp(): err(%d), sc(%d)", err, ctx.cpl.status.sc);
+			log_err("ioeng->reset_wp(): err(%d), sc(%d)\n", err,
+				(int)xnvme_bits_get(ctx.cpl.status, XNVME_SPEC_CQE_STATUS_SC));
 			goto exit;
 		}
 	}
@@ -1252,7 +1249,7 @@ static int xnvme_fioe_fetch_ruhs(struct thread_data *td, struct fio_file *f,
 	struct xnvme_opts opts = xnvme_opts_from_fioe(td);
 	struct xnvme_dev *dev;
 	struct xnvme_spec_ruhs *ruhs;
-	struct xnvme_cmd_ctx ctx;
+	struct xnvme_cmd_ctx ctx = { 0 };
 	uint32_t ruhs_nbytes, nr_ruhs;
 	uint32_t nsid;
 	int err = 0, err_lock;
@@ -1285,14 +1282,15 @@ static int xnvme_fioe_fetch_ruhs(struct thread_data *td, struct fio_file *f,
 	}
 	memset(ruhs, 0, ruhs_nbytes);
 
-	ctx = xnvme_cmd_ctx_from_dev(dev);
+	xnvme_dev_get_cmd_ctx(dev, &ctx);
 	nsid = xnvme_dev_get_nsid(dev);
 
 	err = xnvme_nvm_mgmt_recv(&ctx, nsid, XNVME_SPEC_IO_MGMT_RECV_RUHS, 0, ruhs, ruhs_nbytes);
 
 	if (err || xnvme_cmd_ctx_cpl_status(&ctx)) {
 		err = err ? err : -EIO;
-		log_err("ioeng->fdp_ruhs(): err(%d), sc(%d)", err, ctx.cpl.status.sc);
+		log_err("ioeng->fdp_ruhs(): err(%d), sc(%d)\n", err,
+			(int)xnvme_bits_get(ctx.cpl.status, XNVME_SPEC_CQE_STATUS_SC));
 		goto free_buffer;
 	}
 
diff --git a/fio.1 b/fio.1
index 12d4ce8e..dc616b73 100644
--- a/fio.1
+++ b/fio.1
@@ -2204,8 +2204,9 @@ Execute 3rd party tools. Could be used to perform monitoring during jobs runtime
 .B xnvme
 I/O engine using the xNVMe C API, for NVMe devices. The xnvme engine provides
 flexibility to access GNU/Linux Kernel NVMe driver via libaio, IOCTLs, io_uring,
-the SPDK NVMe driver, or your own custom NVMe driver. The xnvme engine includes
-engine specific options. (See \fIhttps://xnvme.io/\fR).
+the SPDK, libvfn or uPCIe user-space NVMe drivers, or your own custom NVMe
+driver. Requires xNVMe v0.8.0 or later. The xnvme engine includes engine
+specific options. (See \fIhttps://xnvme.io/\fR).
 .TP
 .B libblkio
 Use the libblkio library (\fIhttps://gitlab.com/libblkio/libblkio\fR). The
@@ -3189,100 +3190,65 @@ Defines the time between the SIGTERM and SIGKILL signals. Default is 1 second.
 .BI (exec)std_redirect\fR=\fPbool
 If set, stdout and stderr streams are redirected to files named from the job name. Default is true.
 .TP
-.BI (xnvme)xnvme_async\fR=\fPstr
-Select the xnvme async command interface. This can take these values.
+.BI (xnvme)xnvme_be\fR=\fPstr
+Select the xnvme backend configuration, which sets the async, sync, admin and
+memory interfaces together. When not set, xnvme picks a configuration matching
+the device. The configurations of Linux, named after their async interface, by
+the filename they take:
 .RS
 .RS
 .TP
-.B emu
-This is default and use to emulate asynchronous I/O by using a single thread to
-create a queue pair on top of a synchronous I/O interface using the NVMe driver
-IOCTL.
-.TP
-.BI thrpool
-Emulate an asynchronous I/O interface with a pool of userspace threads on top
-of a synchronous I/O interface using the NVMe driver IOCTL. By default four
-threads are used.
+.B io_uring\fR, \fBlibaio\fR, \fBthrpool\fR, \fBemu\fR, \fBposix
+An NVMe namespace through its block device, such as /dev/nvme0n1.
 .TP
-.BI io_uring
-Linux native asynchronous I/O interface which supports both direct and buffered
-I/O.
+.B io_uring_cmd
+An NVMe namespace through its character device, such as /dev/ng0n1, with
+io_uring passthru.
 .TP
-.BI libaio
-Use Linux aio for Asynchronous I/O
+.B io_uring_bdev\fR, \fBlibaio_bdev\fR, \fBthrpool_bdev\fR, \fBemu_bdev
+Any other block device, such as /dev/sda, through the block layer.
 .TP
-.BI posix
-Use the posix asynchronous I/O interface to perform one or more I/O operations
-asynchronously.
+.B io_uring_file\fR, \fBlibaio_file\fR, \fBthrpool_file\fR, \fBemu_file
+A regular file, named by its path.
 .TP
-.BI vfio
-Use the user-space VFIO-based backend, implemented using libvfn instead of
-SPDK.
+.B upcie\fR, \fBspdk\fR, \fBlibvfn
+An NVMe controller through a user-space NVMe driver, named by its PCI address
+with the colons escaped, such as 0000\e:01\e:00.0, and the namespace by
+\fBxnvme_dev_nsid\fR. \fBspdk\fR also takes an NVMe over Fabrics target, such
+as 10.0.0.1\e:4420. \fBlibvfn\fR needs a libvfn newer than v5.1.0 when the
+kernel provides VFIO device files (CONFIG_VFIO_DEVICE_CDEV).
 .TP
-.BI nil
-Do not transfer any data; just pretend to. This is mainly used for
-introspective performance evaluation.
+.B ramdisk_thrpool\fR, \fBramdisk_emu
+A device in memory, named by its size, such as 1GB.
 .RE
 .RE
+.P
+Instead of a configuration, \fBxnvme_async\fR, \fBxnvme_sync\fR and
+\fBxnvme_admin\fR can narrow the choice, alone or with a platform name, such as
+\fBlinux\fR. See \fIhttps://xnvme.io/background/backends/\fR for the
+configurations of FreeBSD, macOS and Windows, and the interfaces of each.
 .TP
-.BI (xnvme)xnvme_sync\fR=\fPstr
-Select the xnvme synchronous command interface. This can take these values.
-.RS
-.RS
-.TP
-.B nvme
-This is default and uses Linux NVMe Driver ioctl() for synchronous I/O.
-.TP
-.BI psync
-This supports regular as well as vectored pread() and pwrite() commands.
+.BI (xnvme)xnvme_async\fR=\fPstr
+Select the xnvme async command interface. Rarely needed, see \fBxnvme_be\fR.
 .TP
-.BI block
-This is the same as psync except that it also supports zone management
-commands using Linux block layer IOCTLs.
-.RE
-.RE
+.BI (xnvme)xnvme_sync\fR=\fPstr
+Select the xnvme synchronous command interface. Rarely needed, see
+\fBxnvme_be\fR.
 .TP
 .BI (xnvme)xnvme_admin\fR=\fPstr
-Select the xnvme admin command interface. This can take these values.
-.RS
-.RS
-.TP
-.B nvme
-This is default and uses Linux NVMe Driver ioctl() for admin commands.
-.TP
-.BI block
-Use Linux Block Layer ioctl() and sysfs for admin commands.
-.RE
-.RE
+Select the xnvme admin command interface. Rarely needed, see \fBxnvme_be\fR.
 .TP
 .BI (xnvme)xnvme_dev_nsid\fR=\fPint
-xnvme namespace identifier for userspace NVMe driver SPDK or vfio.
+xnvme namespace identifier for userspace NVMe driver SPDK, libvfn or uPCIe.
 .TP
 .BI (xnvme)xnvme_dev_subnqn\fR=\fPstr
 Sets the subsystem NQN for fabrics. This is for xNVMe to utilize a fabrics
 target with multiple systems.
 .TP
 .BI (xnvme)xnvme_mem\fR=\fPstr
-Select the xnvme memory backend. This can take these values.
-.RS
-.RS
-.TP
-.B posix
-This is the default posix memory backend for linux NVMe driver.
-.TP
-.BI hugepage
-Use hugepages, instead of existing posix memory backend. The memory backend
-uses hugetlbfs. This require users to allocate hugepages, mount hugetlbfs and
-set an environment variable for XNVME_HUGETLB_PATH.
-.TP
-.BI spdk
-Uses SPDK's memory allocator.
-.TP
-.BI vfio
-Uses libvfn's memory allocator. This also specifies the use of libvfn backend
-instead of SPDK.
-.RE
-.RE
+Select the xnvme memory backend. \fBxnvme_be\fR sets it; \fBhugepage\fR uses
+reserved hugepages instead, where the configuration allows it. See
+\fIhttps://xnvme.io/background/backends/\fR for the other values.
 .TP
 .BI (xnvme)xnvme_iovec
 If this option is set, xnvme will use vectored read/write commands.
diff --git a/tools/check_style.py b/tools/check_style.py
new file mode 100755
index 00000000..d861c765
--- /dev/null
+++ b/tools/check_style.py
@@ -0,0 +1,140 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0-only
+"""Check whitespace with git diff --check and commit messages with gitlint."""
+
+import argparse
+import os
+from pathlib import Path
+import shutil
+import subprocess
+import sys
+
+SOURCE_PATHS = (':(top,glob)**/*.c', ':(top,glob)**/*.h')
+UPSTREAM_REFS = ('origin/master', 'master')
+
+
+def git(repo, *arguments):
+    return subprocess.check_output(['git', '-C', str(repo), *arguments],
+                                   stderr=subprocess.PIPE)
+
+
+def default_base(repo):
+    for ref in UPSTREAM_REFS:
+        try:
+            return git(repo, 'merge-base', 'HEAD', ref).decode().strip(), ref
+        except subprocess.CalledProcessError:
+            continue
+    raise RuntimeError('cannot find {}; use --base <commit>'.format(
+        ' or '.join(UPSTREAM_REFS)))
+
+
+def check_commits(repo, base):
+    """Run gitlint on base..HEAD; return 'PASS', 'FAIL' or 'SKIP'."""
+    binary = shutil.which('gitlint')
+    if binary is None:
+        print('SKIP: gitlint is not installed')
+        return 'SKIP'
+    commit_range = base + '..HEAD'
+    shown_range = base[:12] + '..HEAD'
+    if not git(repo, 'rev-list', '--max-count=1', commit_range).strip():
+        print('SKIP: gitlint (no commits in {})'.format(shown_range))
+        return 'SKIP'
+    result = subprocess.run(
+        [binary, '--target', str(repo), '--config', str(repo / '.gitlint'),
+         '--ignore-stdin', '--commits', commit_range],
+        cwd=repo, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
+    if result.stdout:
+        print(result.stdout.decode('utf-8', errors='replace'), end='')
+    if result.stderr:
+        print(result.stderr.decode('utf-8', errors='replace'),
+              end='', file=sys.stderr)
+    if result.returncode < 0 or result.returncode >= 253:
+        raise RuntimeError('gitlint failed (exit {})'.format(
+            result.returncode))
+    status = 'FAIL' if result.returncode else 'PASS'
+    print('{}: gitlint ({})'.format(status, shown_range))
+    return status
+
+
+def parse_args():
+    parser = argparse.ArgumentParser(description=__doc__)
+    parser.add_argument('--repo', type=Path,
+                        default=Path(__file__).resolve().parents[1],
+                        help='repository directory '
+                            '(default: fio source tree)')
+    parser.add_argument('--base',
+                        help='base commit (default: merge-base of HEAD and '
+                             'origin/master, or master)')
+    parser.add_argument('--staged', action='store_true',
+                        help='check index content only for whitespace, '
+                             'ignoring unstaged edits')
+    parser.add_argument('--no-gitlint', dest='gitlint', action='store_false',
+                        help='skip commit message checks (otherwise run '
+                             'gitlint when installed)')
+    return parser.parse_args()
+
+
+def check(args):
+    repo = Path(os.fsdecode(git(args.repo, 'rev-parse', '--show-toplevel'))
+                .rstrip('\n'))
+    if args.base:
+        label = args.base
+        base = git(repo, 'rev-parse', '--verify', '--end-of-options',
+                   args.base + '^{commit}').decode().strip()
+    else:
+        base, ref = default_base(repo)
+        label = 'merge-base with ' + ref
+    diff = ['diff', '--no-ext-diff', '--no-textconv', '--no-renames',
+            '--no-color']
+    if args.staged:
+        diff.append('--cached')
+    raw_names = git(repo, *diff, '--name-only', '-z', '--diff-filter=ACMT',
+                    base, '--', *SOURCE_PATHS)
+    names = [os.fsdecode(name) for name in raw_names.split(b'\0') if name]
+    print('FIO Style Checker ({}, base {} = {})'.format(
+        'staged changes' if args.staged else 'tracked changes', label,
+        base[:12]))
+    result = subprocess.run(['git', '-C', str(repo), *diff, '--check',
+                             base, '--', *SOURCE_PATHS],
+                            stdout=subprocess.PIPE, stderr=subprocess.PIPE)
+    if result.returncode not in (0, 2):
+        result.check_returncode()
+    if result.stdout:
+        print(result.stdout.decode('utf-8', errors='replace'), end='')
+    if result.stderr:
+        print(result.stderr.decode('utf-8', errors='replace'),
+              end='', file=sys.stderr)
+    diff_status = 'FAIL' if result.returncode else 'PASS'
+    print('{}: git diff --check'.format(diff_status))
+
+    if args.gitlint:
+        gitlint_status = check_commits(repo, base)
+    else:
+        print('SKIP: gitlint (disabled by --no-gitlint)')
+        gitlint_status = 'SKIP'
+
+    failed = 'FAIL' in (diff_status, gitlint_status)
+    print('{}: {} file(s), git diff --check: {}, gitlint: {}'.format(
+        'FAIL' if failed else 'PASS', len(names), diff_status,
+        gitlint_status))
+    if not names:
+        print('No changed C/header files found; use --base <commit> to '
+              'check a different range.')
+    print('Untracked files are excluded; git add new files to check them.')
+    return 1 if failed else 0
+
+
+def main():
+    args = parse_args()
+    try:
+        return check(args)
+    except subprocess.CalledProcessError as error:
+        message = error.stderr.decode('utf-8', errors='replace').strip()
+        print('ERROR: {}'.format(message), file=sys.stderr)
+    except (OSError, RuntimeError) as error:
+        print('ERROR: {}'.format(error), file=sys.stderr)
+    return 2
+
+
+if __name__ == '__main__':
+    sys.exit(main())
