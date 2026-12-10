Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907609;
	b=HaVLTxgbMzjxMslxZUMVAkCajziaN36tloWaiWg5tOfMTow+IehVtrU+Pv7X3/hf+7ek
	 864bLM2qpY5fPd6aZ8tFezTKU0A/RwvRpZZQ7mZp8dGifzCNhkdW77dnJCQ0Ah1EQCiNX
	 jmNm5ohFX5BEM3XUfZbRIKWFzwvkIjoH7jIxLVAJFQgUOr9oV7RY+2mw/xBY/I8w4G25X
	 YDwI3XPCtAlkyUP9Xz/z+IcEHOEVSjGDwPyX8a3BMxFYizEnnSTduBuhXsVdDLBhb1Io5
	 2+P00JAyJu1FjaJssQtUwWQg4gQkfrwznqDKg6zo+B6lIZtO3NUVwN7n8ks4ZZEMQ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907609;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Subject:From:To:
	 User-Agent:Date:Message-Id;
	bh=o/FhCXqmKh0B3AKIEnUpGEvZALOtNNJblWQFRBt7YRg=;
	b=zjcvHtCYtC3XksSzDPoaO9fN2LeqGUxBM2Bfo68oystxLkzjkipEyC4RNMDAq6OXJ4mS
	 vWPDJ34up+7l75CplVdrLPZlzfspaEQQibjbeq8saF/0/MX0M6eMqt3UOcCwFToZUI+O/
	 mWmfZSaXHpcjsR75WsSSK8X6dxGoFEIqCiySNa4xpJ4/f4bj+xDvEb0KwQ5bleY2Tuesw
	 UH4X1vU66PWMXwnzVYlkLeqDn8r+xvvqj2TDioplh95QaM80cPAr/3DzUd3JMRUINOzQl
	 e9P+qRNx5SCdoNQot9buTmAimDooIEgdNnckO2r2YifMHsJjZ6fzQtjJkQuAYLcIsSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.dk;
	spf=fail smtp.mailfrom=kernel.dk;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Ggsf1P3u;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF80606A325
	for <fio@vger.kernel.org>; Thu, 10 Dec 2026 13:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF80606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Ggsf1P3u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Message-Id:Date:To:From:Subject:Sender:
	Reply-To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=o/FhCXqmKh0B3AKIEnUpGEvZALOtNNJblWQFRBt7YRg=; b=Ggsf1P3uDkWxzAoSSQIV5dG9+H
	qe73UWjhwwFXMbq5x+HdznAQdgk18tn3m9rhQYv+5Zk/oUL1Sh4OjKmu7YQST4YoN8dgnvOFfx5n0
	SEHvU4+9zaBmjmcvEV2ggjEZ4c+fQ4z1VDSCRgUeQEJYbisCPfAGRxa/8azdkqWRKTyRb8uLNAHPc
	IS3PSrj5lrSBENLLHqQokDeZDnGczcKpABa9vyGi9PybcRmxVZIvIPPp5w6mNfNqkmQxqm2gbeFmp
	VDKOuDUT3xPjQtO4kb2cfv2feIvP0wvN4IhkM5dUsiaXB1f8L8y3OlDK+/eyTZMoMCSFNWVOPx0ps
	HXwOrszg==;
Received: from [96.43.243.2] (helo=kernel.dk)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdki-00000005Qkc-4AQz
	for fio@vger.kernel.org;
	Thu, 10 Dec 2026 13:00:05 +0000
Received: by kernel.dk (Postfix, from userid 1000)
	id 5FF5A1BC018E; Thu, 10 Dec 2026 06:00:01 -0700 (MST)
Subject: Recent changes (master)
From: Jens Axboe <axboe@kernel.dk>
To: <fio@vger.kernel.org>
User-Agent: mail (GNU Mailutils 3.17)
Date: Thu, 10 Dec 2026 06:00:01 -0700
Message-Id: <20261210130001.5FF5A1BC018E@kernel.dk>
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list

The following changes since commit c29f6ede5b4bd9055db91ce313bb3877ce7c5df4:

  Merge branch 'fix/getevents-error' of https://github.com/calebsander/fio (2026-12-08 10:40:08 -0500)

are available in the Git repository at:

  git://git.kernel.dk/fio.git master

for you to fetch changes up to 87fc370d43613733736f4ae544ee45653049d6d0:

  t/nvmept_write_mode: add offline verify tests (2026-12-09 19:17:53 -0500)

----------------------------------------------------------------
Claude (3):
      verify: log a debug message when checking a trimmed block
      t/nvmept_write_mode: check the verify path taken by single-opcode tests
      t/nvmept_write_mode: add offline verify tests

Haeun Kim (3):
      iolog: propagate IO_U_F_TRIMMED into the io_piece
      engines/io_uring: set write mode io_u flags on each write prep
      t/nvmept_write_mode: test verify with a single write opcode

Vincent Fu (1):
      Merge branch 'trim' of https://github.com/hanee-kim/fio

 .github/workflows/qemu.yml |   2 +-
 engines/io_uring.c         |  31 ++++--
 iolog.c                    |   4 +-
 t/nvmept_write_mode.py     | 252 +++++++++++++++++++++++++++++++++++++++------
 verify.c                   |   1 +
 5 files changed, 248 insertions(+), 42 deletions(-)

---

Diff of recent changes:

diff --git a/.github/workflows/qemu.yml b/.github/workflows/qemu.yml
index 0395cc12..bbf53612 100644
--- a/.github/workflows/qemu.yml
+++ b/.github/workflows/qemu.yml
@@ -18,7 +18,7 @@ jobs:
               -device nvme,id=nvme0,serial=deadbeef
               -drive id=nvm-0,file=nvme0.img,format=raw,if=none,discard=unmap,media=disk
               -device nvme-ns,id=nvm-0,drive=nvm-0,bus=nvme0,nsid=1
-            test_cmd: "python3 t/run-fio-tests.py --nvmebdev /dev/nvme0n1 --nvmecdev /dev/ng0n1 --run-only 1014 1015 1022 1025 -p '1022:--skip 30 31 32 33 34 40 50 51 53 70'"
+            test_cmd: "python3 t/run-fio-tests.py --nvmebdev /dev/nvme0n1 --nvmecdev /dev/ng0n1 --run-only 1014 1015 1022 1025 -p '1022:--skip 30 31 32 33 34 40 50 51 53 70 82 94 95'"
             extra_pkgs: "nvme-cli"
           - config: 512 16-bit Guard PI tests (long)
             device: >-
diff --git a/engines/io_uring.c b/engines/io_uring.c
index 4421fef3..78a0a8e4 100644
--- a/engines/io_uring.c
+++ b/engines/io_uring.c
@@ -1207,6 +1207,26 @@ static int fio_ioring_cmd_prep(struct thread_data *td, struct io_u *io_u)
 					o->nonvectored ? NULL : &ld->iovecs[io_u->index]);
 		}
 
+		/*
+		 * Single write opcode case. Set these per write prep, like
+		 * the split case above, rather than once at io_u init:
+		 * __get_io_u() clears IO_U_F_TRIMMED on every io_u reuse, so
+		 * a flag set at init time never survives to the write that
+		 * needs it, and flagging at init time also leaves
+		 * IO_U_F_ZEROED/IO_U_F_ERRORED set on io_us used for reads.
+		 */
+		if (io_u->ddir == DDIR_WRITE) {
+			io_u_clear(td, io_u, IO_U_F_TRIMMED | IO_U_F_ZEROED | IO_U_F_ERRORED);
+			if (ld->write_opcode == nvme_cmd_write_zeroes) {
+				if (o->deac)
+					io_u_set(td, io_u, IO_U_F_TRIMMED);
+				else
+					io_u_set(td, io_u, IO_U_F_ZEROED);
+			} else if (ld->write_opcode == nvme_cmd_write_uncor) {
+				io_u_set(td, io_u, IO_U_F_ERRORED);
+			}
+		}
+
 		return fio_nvme_uring_cmd_prep(cmd, io_u,
 				o->nonvectored ? NULL : &ld->iovecs[io_u->index],
 				dsm, read_opcode, ld->write_opcode,
@@ -2268,17 +2288,6 @@ static int fio_ioring_io_u_init(struct thread_data *td, struct io_u *io_u)
 		}
 	}
 
-	if (ld->is_uring_cmd_eng && o->wmode_split_nr <= 1) {
-		if (ld->write_opcode == nvme_cmd_write_zeroes) {
-			if (o->deac)
-				io_u_set(td, io_u, IO_U_F_TRIMMED);
-			else
-				io_u_set(td, io_u, IO_U_F_ZEROED);
-		} else if (ld->write_opcode == nvme_cmd_write_uncor) {
-			io_u_set(td, io_u, IO_U_F_ERRORED);
-		}
-	}
-
 	return 0;
 }
 
diff --git a/iolog.c b/iolog.c
index 8026d5e8..62de7bd1 100644
--- a/iolog.c
+++ b/iolog.c
@@ -295,7 +295,9 @@ void log_io_piece(struct thread_data *td, struct io_u *io_u)
 
 	io_u->ipo = ipo;
 
-	if (io_u->flags & IO_U_F_ZEROED)
+	if (io_u->flags & IO_U_F_TRIMMED)
+		ipo->flags |= IP_F_TRIMMED;
+	else if (io_u->flags & IO_U_F_ZEROED)
 		ipo->flags |= IP_F_ZEROED;
 	else if (io_u->flags & IO_U_F_ERRORED)
 		ipo->flags |= IP_F_ERRORED;
diff --git a/t/nvmept_write_mode.py b/t/nvmept_write_mode.py
index dd8cc045..1e13a6cd 100755
--- a/t/nvmept_write_mode.py
+++ b/t/nvmept_write_mode.py
@@ -54,7 +54,9 @@ class WriteModeTest(FioJobCmdTest):
                     'iodepth', 'iodepth_batch', 'iodepth_batch_complete',
                     'size', 'rate', 'bs', 'bssplit', 'bsrange', 'randrepeat',
                     'buffer_pattern', 'verify_pattern', 'verify', 'offset',
-                    'filesize', 'write_mode', 'debug', ]:
+                    'filesize', 'write_mode', 'debug', 'deac', 'do_verify',
+                    'verify_only', 'verify_state_save', 'verify_state_load',
+                    'aux-path', ]:
             if opt in self.fio_opts:
                 option = f"--{opt}={self.fio_opts[opt]}"
                 fio_args.append(option)
@@ -99,12 +101,50 @@ class WriteModeSplit(WriteModeTest):
     """
     Make sure that the expected fraction of write, write uncorrectable, write
     zeroes, and verify commands are actually submitted.
+
+    count_write_opcodes() also handles jobs with a single write opcode (e.g.,
+    write_mode=zeroes) so that WriteModeVerify can check them too. The
+    fraction check only applies to write mode splits.
+
+    Jobs must be run with --debug=io.
     """
 
     def __init__(self, fio_path, success, testnum, artifact_root, fio_opts, basename=None):
         super().__init__(fio_path, success, testnum, artifact_root, fio_opts, basename)
         self.actual = None
 
+    def count_write_opcodes(self):
+        """
+        Count the writes issued with each opcode into self.actual.
+
+        Only write mode splits log the opcode chosen for each write. With a
+        single write opcode, every completed write used that opcode.
+        """
+
+        wm = self.fio_opts['write_mode']
+        single = ':' not in wm
+
+        self.actual = {'write': 0, 'uncor': 0, 'verify': 0, 'zeroes': 0}
+        with open(self.filenames['output'], 'r') as file:
+            for line in file:
+                if single:
+                    if "complete: io_u" in line and ",ddir=1," in line:
+                        self.actual[wm] += 1
+                elif "op selected" in line:
+                    op = int(line.split(" op selected ")[1])
+                    if op == nvme_cmd_write:
+                        self.actual['write'] += 1
+                    elif op == nvme_cmd_write_uncor:
+                        self.actual['uncor'] += 1
+                    elif op == nvme_cmd_write_zeroes:
+                        self.actual['zeroes'] += 1
+                    elif op == nvme_cmd_verify:
+                        self.actual['verify'] += 1
+                    else:
+                        raise ValueError(f"Unknown opcode {op}")
+
+        logging.debug(self.actual)
+
     def check_result(self):
 
         super().check_result()
@@ -112,8 +152,18 @@ class WriteModeSplit(WriteModeTest):
         if not self.passed:
             return
 
-        split = {'write': 0, 'uncor': 0, 'verify': 0, 'zeroes': 0}
+        self.count_write_opcodes()
+        if sum(self.actual.values()) == 0:
+            self.passed = False
+            self.failure_reason += \
+                    "No write/uncor/zeroes/verify commands detected"
+            return
+
         wm = self.fio_opts['write_mode']
+        if ':' not in wm:
+            return
+
+        split = {'write': 0, 'uncor': 0, 'verify': 0, 'zeroes': 0}
         for s in wm.split(':'):
             sp = s.split('/')
             split[sp[0]] = sp[1]
@@ -136,30 +186,7 @@ class WriteModeSplit(WriteModeTest):
 
         logging.debug(split)
 
-        self.actual = {'write': 0, 'uncor': 0, 'verify': 0, 'zeroes': 0}
-        with open(self.filenames['output'], 'r') as file:
-            for line in file:
-                if "op selected" in line:
-                    op = int(line.split(" op selected ")[1])
-                    if op == nvme_cmd_write:
-                        self.actual['write'] += 1
-                    elif op == nvme_cmd_write_uncor:
-                        self.actual['uncor'] += 1
-                    elif op == nvme_cmd_write_zeroes:
-                        self.actual['zeroes'] += 1
-                    elif op == nvme_cmd_verify:
-                        self.actual['verify'] += 1
-                    else:
-                        raise ValueError(f"Unknown opcode {op}")
-
-        logging.debug(self.actual)
         total = sum(self.actual.values())
-        if total == 0:
-            self.passed = False
-            self.failure_reason += \
-                    "No write/uncor/zeroes/verify commands detected"
-            return
-
         for key, value in self.actual.items():
             expected = int(split[key] / 100 * total)
             logging.debug("mode %s: expected %d, actual %d", key, expected, value)
@@ -183,6 +210,8 @@ class WriteModeVerify(WriteModeSplit):
     This only checks that the number of write zeroes commands matches the
     number of write zero verify debug messages and that the number of write
     uncorrectable commands matches the number of uncorrectable verify debug
+    messages. With deac=1, write zeroes commands are verified as trimmed
+    blocks instead, so they must match the trimmed block verify debug
     messages.
 
     No checking is done to make sure that the offsets where write zeroes
@@ -201,20 +230,27 @@ class WriteModeVerify(WriteModeSplit):
         if not self.passed:
             return
 
-        verify = {'uncor': 0, 'zeroes': 0}
+        verify = {'uncor': 0, 'zeroes': 0, 'trimmed': 0}
         with open(self.filenames['output'], 'r') as file:
             for line in file:
                 if "errored io_u" in line:
                     verify['uncor'] += 1
                 elif "verifying write zeroes" in line:
                     verify['zeroes'] += 1
+                elif "verifying trimmed block" in line:
+                    verify['trimmed'] += 1
 
         logging.debug("verify: %s", str(verify))
-        for cmd in ['zeroes', 'uncor']:
-            if verify[cmd] != self.actual[cmd]:
+        expected = {'uncor': self.actual['uncor'], 'zeroes': self.actual['zeroes'],
+                    'trimmed': 0}
+        if str(self.fio_opts.get('deac', 0)) == '1':
+            expected['trimmed'] = expected['zeroes']
+            expected['zeroes'] = 0
+        for cmd, count in expected.items():
+            if verify[cmd] != count:
                 self.passed = False
                 self.failure_reason += \
-                    f"{cmd}: writes {self.actual[cmd]} and verifies {verify[cmd]} do not match; "
+                    f"{cmd}: expected {count} verifies, found {verify[cmd]}; "
 
 
 TEST_SIZE = "16M"
@@ -508,6 +544,159 @@ TEST_LIST = [
             },
         "test_class": WriteModeVerify,
     },
+
+    #
+    # Make sure verify also handles write zeroes and write uncorrectable
+    # when only a single write opcode is in use
+    #
+    {
+        # write zeroes with deac=1 is reported as trimmed, not zeroed, so
+        # verify has to recognize that instead of expecting a normal
+        # write's verify header
+        "test_id": 80,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "zeroes",
+            "deac": 1,
+            "verify": "crc32c",
+            "debug": "io,verify",
+            },
+        "test_class": WriteModeVerify,
+    },
+    {
+        "test_id": 81,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "zeroes",
+            "verify": "crc32c",
+            "debug": "io,verify",
+            },
+        "test_class": WriteModeVerify,
+    },
+    {
+        "test_id": 82,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "uncor",
+            "verify": "crc32c",
+            "debug": "io,verify",
+            },
+        "test_class": WriteModeVerify,
+    },
+    #
+    # Offline verify: each pair writes the device and saves the verify state,
+    # then verifies it in a separate fio run with verify_only=1. The blocks
+    # the verify run expects come from replaying the writes in a dry run, so
+    # this checks that the replayed writes are marked the same way as the
+    # real ones. The second test of each pair depends on the first.
+    #
+    {
+        "test_id": 90,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "zeroes",
+            "deac": 1,
+            "verify": "crc32c",
+            "do_verify": 0,
+            "verify_state_save": 1,
+            },
+        "test_class": WriteModeTest,
+    },
+    {
+        "test_id": 91,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "zeroes",
+            "deac": 1,
+            "verify": "crc32c",
+            "verify_only": 1,
+            "verify_state_load": 1,
+            "debug": "io,verify",
+            },
+        "test_class": WriteModeVerify,
+    },
+    {
+        "test_id": 92,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "zeroes",
+            "verify": "crc32c",
+            "do_verify": 0,
+            "verify_state_save": 1,
+            },
+        "test_class": WriteModeTest,
+    },
+    {
+        "test_id": 93,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "zeroes",
+            "verify": "crc32c",
+            "verify_only": 1,
+            "verify_state_load": 1,
+            "debug": "io,verify",
+            },
+        "test_class": WriteModeVerify,
+    },
+    {
+        "test_id": 94,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "uncor",
+            "verify": "crc32c",
+            "do_verify": 0,
+            "verify_state_save": 1,
+            },
+        "test_class": WriteModeTest,
+    },
+    {
+        "test_id": 95,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "uncor",
+            "verify": "crc32c",
+            "verify_only": 1,
+            "verify_state_load": 1,
+            "debug": "io,verify",
+            },
+        "test_class": WriteModeVerify,
+    },
+    {
+        # The dry run in the verify run picks the same opcodes as the
+        # write run, since both seed the write mode split the same way
+        "test_id": 96,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "write/50:zeroes/50",
+            "verify": "crc32c",
+            "do_verify": 0,
+            "verify_state_save": 1,
+            },
+        "test_class": WriteModeTest,
+    },
+    {
+        "test_id": 97,
+        "fio_opts": {
+            "rw": 'write',
+            "filesize": TEST_SIZE,
+            "write_mode": "write/50:zeroes/50",
+            "verify": "crc32c",
+            "verify_only": 1,
+            "verify_state_load": 1,
+            "debug": "io,verify",
+            },
+        "test_class": WriteModeVerify,
+    },
 ]
 
 def parse_args():
@@ -551,6 +740,11 @@ def main():
 
     for test in TEST_LIST:
         test['fio_opts']['filename'] = args.dut
+        # Each test runs in its own directory, so keep the verify state of
+        # the offline verify tests where both runs of a pair can find it
+        if 'verify_state_save' in test['fio_opts'] or \
+                'verify_state_load' in test['fio_opts']:
+            test['fio_opts']['aux-path'] = os.path.abspath(artifact_root)
 
     test_env = {
         'fio_path': fio_path,
diff --git a/verify.c b/verify.c
index fadb3033..ed24bf78 100644
--- a/verify.c
+++ b/verify.c
@@ -921,6 +921,7 @@ static int verify_trimmed_io_u(struct thread_data *td, struct io_u *io_u)
 	if (!td->o.trim_zero)
 		return 0;
 
+	dprint(FD_VERIFY, "verifying trimmed block\n");
 	return verify_zero(td, io_u);
 }
 
