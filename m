Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963937;
	b=22CBE+Ri1HmH95LKpP8piG+DJW6c+n3JFSxzWcpF88tNXoKoKlqL1SHa45ph39/Frne6
	 3ZeybtUKW1rS0rjNDnjjIyZ4SOvpUyhSYIA+NnvhF+uI2K4HoQRtO+ykwqOH3IzYKfOR+
	 M8uK7wUqUW4P8BFOC1DCgJuJrzSsU0vSj6Z5UiRmos7K25BmmE3YKCpH0wMBNXNz8ANfh
	 f/h0XFDxWu4/xkWZD9i9YFbQb4SHr7HUgiFnc1IzHcC4oi3c2v/mSsOvVHgZiSya4iF90
	 UL78bpm3L2a0uue/Ss6UNtx5xac2+Ka2kLCnJVPczipVGZtLQW0S4GzY2WQ0ROpefIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963937;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=INT5gvIviSVQUnah/6ih0dPVe5pkFHQX5dWNZtgQmw4=;
	b=NSyOfym2dwlrxFK5FqlrZ7ef2cuQ4qZXmDZOblEBT0KIz60pzyAuBqIywDOsDjpfRTYY
	 9Zaz1m01e0umh2QJKcVS3V+QPhUIYtun9MiB8ZetEkXePsGiuj4TPcdqL4YJX3+VEd7KR
	 w3SaXaer5wZsETqstLREzJPQ36CRRKo5DOrssyousAGdf+7KT33B6OHA3TGfMNNCwzyi/
	 owCbqcMzS1RfdGq54FcVJ0fwHfII+pF4DG3Oj4MTQUbsCWLHHdViBOkApyYyUcpiCZYVo
	 7xEQet1w6tH4N4zXjT2BqtXtGPRwj8sn6AZupxr1nWMUggS19t1d8dhD1olBE0lJwig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=RFi2Diof;
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99509606A331
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99509606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=RFi2Diof
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963936; x=1828499936;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yAXf2PGzbEfK9wnoeYlj+dndN7JJhTcYYdXA+msAGdM=;
  b=RFi2Diof9jT1JqGKriHEhTc2hO2xxSCO8u3R2E7Np8M2l3tTk0s+gUpw
   mKZHV9kiKupVWts5jjQp784RFed98+2z+nBSnNv2I4/UoOFtedNfAL9PB
   McouxaDzC9WR6ab4ZFtWMxVlbzf2cNWnb8GclroJAovDSxEMqUsvN6qic
   UDwVTdkLUdnjUhqOyV0SYFbeIF3cFdlWg5Gyo/i16EEGAeMOoEevN4oRc
   v5AomvLTHKmLYRyKhV8hT+tfX1ZoQSEqdghUUo6siIjonjMjw8GM1wYyP
   WUtN/dNpy7jVsRtU6rXAebzeNLu7OR5O/t3CDcrYvAoY8JFn+nZu9boCH
   A==;
X-CSE-ConnectionGUID: Dvi2h9TTQlGN88bnTGTHNQ==
X-CSE-MsgGUID: Y2sg1M8cSTujxx0EpaoZMA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038896"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:56 +0800
X-CSE-ConnectionGUID: L2O21H+2TruAxFommGIV3g==
X-CSE-MsgGUID: 0wBhPlexQ7OBX4jMhdv9Gw==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:56 -0800
X-CSE-ConnectionGUID: +XeC90ZpQlWSTBhSAlnK+Q==
X-CSE-MsgGUID: LEBUl/pITkeTxe+P7CiZFg==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:56 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 7/9] t/blktrace_merge: test version 2 traces
Date: Fri, 11 Dec 2026 13:38:43 +0900
Message-ID: <20261211043845.982773-8-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211043845.982773-1-shinichiro.kawasaki@wdc.com>
References: <20261211043845.982773-1-shinichiro.kawasaki@wdc.com>
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Extend the test script to write input traces in version 2 of the
blktrace format, struct blk_io_trace2, and to read merged traces in
both versions. Check that the merged trace is written in version 2 when
any of the inputs that have queue events is a version 2 trace, and in
version 1 otherwise.

Add tests that merge version 2 traces with pdu data and with completion
and notify events, mix version 1 and version 2 traces, and merge a
version 2 trace without queue events.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 t/blktrace_merge.py | 133 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 109 insertions(+), 24 deletions(-)

diff --git a/t/blktrace_merge.py b/t/blktrace_merge.py
index c285dbc7..a2b998c4 100755
--- a/t/blktrace_merge.py
+++ b/t/blktrace_merge.py
@@ -5,7 +5,8 @@
 # blktrace_merge.py
 #
 # Test merging of blktrace files with merge_blktrace_file,
-# merge_blktrace_scalars and merge_blktrace_iters.
+# merge_blktrace_scalars and merge_blktrace_iters, in version 1 and version 2
+# of the blktrace format.
 #
 # The blktrace input files are generated by this script. The merged trace
 # written by fio is decoded and compared with the result expected from the
@@ -18,6 +19,8 @@
 #  - timestamps are then scaled by merge_blktrace_scalars percent
 #  - records of all inputs are ordered by timestamp
 #  - pdu data is dropped
+#  - the merged trace is written in version 2 if any of the inputs that have
+#    merged records is a version 2 trace, and in version 1 otherwise
 #
 # USAGE
 # see python3 blktrace_merge.py --help
@@ -46,8 +49,14 @@ from fiotestcommon import SUCCESS_NONZERO, SUCCESS_STDERR
 
 BLK_IO_TRACE_MAGIC = 0x65617400
 BLK_IO_TRACE_VERSION = 0x07
-BLK_IO_TRACE_FMT = "IIQQIIIIIHH"
-BLK_IO_TRACE_SIZE = struct.calcsize("=" + BLK_IO_TRACE_FMT)
+BLK_IO_TRACE2_VERSION = 0x08
+# struct blk_io_trace and struct blk_io_trace2, without the magic
+BLK_IO_TRACE_FMT = "IQQIIIIIHH"
+BLK_IO_TRACE2_FMT = "IQQIIQIIHH12x"
+FORMATS = {
+    'v1': BLK_IO_TRACE_VERSION,
+    'v2': BLK_IO_TRACE2_VERSION,
+}
 
 BLK_TC_SHIFT = 16
 BLK_TC_READ = 1 << 0
@@ -103,32 +112,61 @@ TRACES = {
 }
 
 
-def write_trace_file(filename, records):
-    """Write records to a native endian binary blktrace file."""
+def pack_trace(r, version):
+    """Pack the native endian header of a trace record in the given version."""
+    magic = BLK_IO_TRACE_MAGIC | version
+    if version == BLK_IO_TRACE_VERSION:
+        return struct.pack("=I" + BLK_IO_TRACE_FMT, magic, *r)
+    return struct.pack("=I" + BLK_IO_TRACE2_FMT, magic, r.sequence,
+                       r.time, r.sector, r.bytes, r.pid, r.action, r.device,
+                       r.cpu, r.error, r.pdu_len)
+
+
+def unpack_trace(data, off, version):
+    """Unpack a native endian trace record header in the given version."""
+    if version == BLK_IO_TRACE_VERSION:
+        return Trace(*struct.unpack_from("=" + BLK_IO_TRACE_FMT, data, off + 4))
+    seq, time_ns, sector, nbytes, pid, action, dev, cpu, error, pdu_len = \
+        struct.unpack_from("=" + BLK_IO_TRACE2_FMT, data, off + 4)
+    return Trace(seq, time_ns, sector, nbytes, action, pid, dev, cpu, error, pdu_len)
+
+
+def write_trace_file(filename, records, fmt):
+    """Write records to a binary blktrace file in the given format."""
     with open(filename, "wb") as f:
         for r in records:
-            f.write(struct.pack("=" + BLK_IO_TRACE_FMT,
-                                BLK_IO_TRACE_MAGIC | BLK_IO_TRACE_VERSION, *r))
+            f.write(pack_trace(r, FORMATS[fmt]))
             f.write(b'\0' * r.pdu_len)
 
 
 def read_trace_file(filename):
-    """Read a native endian binary blktrace file without pdu data."""
+    """Read a native endian binary blktrace file without pdu data.
+
+    Return the blktrace version of the file and its records.
+    """
     with open(filename, "rb") as f:
         data = f.read()
 
-    if len(data) % BLK_IO_TRACE_SIZE:
-        raise ValueError(f"{filename}: size {len(data)} is not a multiple of "
-                         f"{BLK_IO_TRACE_SIZE}")
+    if not data:
+        raise ValueError(f"{filename}: empty file")
+    magic = struct.unpack_from("=I", data)[0]
+    version = magic & 0xff
+    if magic & 0xffffff00 != BLK_IO_TRACE_MAGIC or \
+            version not in (BLK_IO_TRACE_VERSION, BLK_IO_TRACE2_VERSION):
+        raise ValueError(f"{filename}: bad magic {magic:#x}")
+
+    size = struct.calcsize("=I" + (BLK_IO_TRACE_FMT if version == BLK_IO_TRACE_VERSION
+                                   else BLK_IO_TRACE2_FMT))
+    if len(data) % size:
+        raise ValueError(f"{filename}: size {len(data)} is not a multiple of {size}")
 
     records = []
-    for off in range(0, len(data), BLK_IO_TRACE_SIZE):
-        magic, *fields = struct.unpack_from("=" + BLK_IO_TRACE_FMT, data, off)
-        if magic != BLK_IO_TRACE_MAGIC | BLK_IO_TRACE_VERSION:
-            raise ValueError(f"{filename}: bad magic {magic:#x} at offset {off}")
-        records.append(Trace(*fields))
+    for off in range(0, len(data), size):
+        if struct.unpack_from("=I", data, off)[0] != magic:
+            raise ValueError(f"{filename}: bad magic at offset {off}")
+        records.append(unpack_trace(data, off, version))
 
-    return records
+    return version, records
 
 
 def is_merged(r):
@@ -154,14 +192,13 @@ class BlktraceMergeTest(FioJobCmdTest):
         stub = os.path.join(self.paths['test_dir'], f"{self.basename}{self.testnum:03d}")
 
         inputs = []
-        for name in self.fio_opts['inputs']:
-            filename = os.path.abspath(f"{stub}.{name}.bin")
-            write_trace_file(filename, TRACES[name])
+        for name, fmt in zip(self.fio_opts['inputs'], self.formats()):
+            filename = os.path.abspath(f"{stub}.{name}.{fmt}.bin")
+            write_trace_file(filename, TRACES[name], fmt)
             if not inputs and 'partial' in self.fio_opts:
                 with open(filename, "ab") as f:
-                    f.write(struct.pack("=" + BLK_IO_TRACE_FMT,
-                                        BLK_IO_TRACE_MAGIC | BLK_IO_TRACE_VERSION,
-                                        *TRACES[name][0])[:self.fio_opts['partial']])
+                    f.write(pack_trace(TRACES[name][0],
+                                       FORMATS[fmt])[:self.fio_opts['partial']])
             inputs.append(filename)
 
         self.merge_file = os.path.abspath(f"{stub}.merged.bin")
@@ -180,6 +217,18 @@ class BlktraceMergeTest(FioJobCmdTest):
 
         super().setup(fio_args)
 
+    def formats(self):
+        """Return the blktrace format of each input."""
+        return self.fio_opts.get('formats', ['v1'] * len(self.fio_opts['inputs']))
+
+    def expected_version(self):
+        """Return the blktrace version expected for the merged trace."""
+        for name, fmt in zip(self.fio_opts['inputs'], self.formats()):
+            if FORMATS[fmt] == BLK_IO_TRACE2_VERSION and \
+                    any(is_merged(r) for r in TRACES[name]):
+                return BLK_IO_TRACE2_VERSION
+        return BLK_IO_TRACE_VERSION
+
     def expected_records(self):
         """Return the records expected in the merged trace."""
         names = self.fio_opts['inputs']
@@ -224,11 +273,16 @@ class BlktraceMergeTest(FioJobCmdTest):
 
         expected = self.expected_records()
         try:
-            merged = read_trace_file(self.merge_file)
+            version, merged = read_trace_file(self.merge_file)
         except (OSError, ValueError) as e:
             self.fail(f"cannot read merged trace: {e}")
             return
 
+        if version != self.expected_version():
+            self.fail(f"merged trace has version {version}, expected "
+                      f"{self.expected_version()}")
+            return
+
         if sorted(merged) != sorted(expected):
             self.fail(f"merged trace has {len(merged)} records, expected "
                       f"{len(expected)}, or records differ")
@@ -295,6 +349,37 @@ TEST_LIST = [
         "test_class": BlktraceMergeTest,
         "success": SUCCESS_STDERR,
     },
+    # Scale and repeat two version 2 traces, one with pdu data and one that
+    # ends with completion and notify events like blkparse output.
+    {
+        "test_id": 6,
+        "fio_opts": {
+            "inputs": ['a', 'blkparse'],
+            "formats": ['v2', 'v2'],
+            "merge_blktrace_scalars": "50:50",
+            "merge_blktrace_iters": "2:2",
+            },
+        "test_class": BlktraceMergeTest,
+    },
+    # Merge a version 2 trace and a version 1 trace.
+    {
+        "test_id": 7,
+        "fio_opts": {
+            "inputs": ['a', 'b'],
+            "formats": ['v1', 'v2'],
+            },
+        "test_class": BlktraceMergeTest,
+    },
+    # Merge a version 2 trace without queue events and a version 1 trace.
+    # The merged trace is a version 1 trace.
+    {
+        "test_id": 8,
+        "fio_opts": {
+            "inputs": ['idle', 'a'],
+            "formats": ['v2', 'v1'],
+            },
+        "test_class": BlktraceMergeTest,
+    },
 ]
 
 
-- 
2.56.0

