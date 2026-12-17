Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485343;
	b=lJuc2jj2qlx9eb3rdK6MajhT6iGP9atb0L/Dr1BQ3aBLAz95uQKp2Xu0TJpu5IM3Da9w
	 PuxvPND6tcwgVS0nJBSa3UrfxkOUJjABz7smyrqgwi2KnR49CGShSDW3qwWywHjMCPN3O
	 SJvDOb6V2VfFQ+Tubjeoqxx3nBFkaO5sUvVWAIUaIjZ0IihN7ynK9s/rhmp92cWyoQTXz
	 mY5dMQwKAQA+sYJY3RvCUMonxhwLc2VFEXPSZtVV08pn5ErR9ZMfem/fsedtkhMHQn45f
	 qnxqj1uX4gLTOUvXUaa9Q/+7SwtGbxFD3znaJ8BUc5wokAi5YnTOOiD+5zPgBH8oguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485343;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MPAGt2NFnKgjQ/XzFukkQa6eyrMfd+RgVAoYbHxBlyU=;
	b=gYUWwxvPHkZ4R9Qhuzp8g6thfmDNcilQZut6ZZVlz2bVbo4ChBMuh1kDl0jCZerkL7w9
	 LEqfd9p3J7enI7GBDpH5AkjNCrPJucn8GrbvSsnvZhMH2KMZH+bhyl3gAgH0EONRCzSg7
	 S3DnOU2rzgIiBszQ5k2pmxNDfTQHtVNMKGxMaoZc+A6VDSwqDiux3hVj/t4hHVyIRKHoT
	 R2snMKa4mnJ0LiB+4lBMAZ8WbqdHObxIpTxvDvuIBgdX3BHpoDMuZW4dBMml/Jdb0SOXz
	 yd3LngDDvHdkbBRVllESJnEDHMi2MdfOBHjysPQXY+0K9TOOVEoFBBalju8O3Z7m64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=qZ9uMUqC;
	arc=none smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A6B606A6B7
	for <fio@vger.kernel.org>; Thu, 17 Dec 2026 05:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A6B606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=qZ9uMUqC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797485342; x=1829021342;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=gxn7Ft8SjH+euRt/vRO1qUxEKccj6daTH/Piel7yo2Q=;
  b=qZ9uMUqCUf36xe56fZDUlKYkjXeMhzYIqIKVhTLnKK9tX4aTjMGBQztx
   F/AouFAX6KF8ecYWT86VnhYn6lqnxtfyH9u9ylaqwp3pid1Y+JH5ERJz5
   YHus8f7eJ+ZGLhLbnVPXyazQGFhNUmQnurr2Ggt9JB5ubYlPlpC20iY8F
   dLnMHijiOnQsP/va0EHxrnQp0o0gljGCKzO75eTFcmnHwJrryCzru9Rdg
   NakXkdBWYM/73F5k/Dnp5RBy3BRE4W/4BuhTLdVyRNM8erIjmstfZ9BNY
   p6Vb7a6T2/sJymf9I5tDxaZZxVaA8Z/mCR1ltfHITliQok5JEbnTCCF8d
   g==;
X-CSE-ConnectionGUID: cnjwUjZNQNy7BJll+GJzig==
X-CSE-MsgGUID: zc08VOHWSF6pTAHWuLRfeQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162572467"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 17 Dec 2026 13:29:02 +0800
X-CSE-ConnectionGUID: OOhRtFsDQQ2jtBrj9rW3wA==
X-CSE-MsgGUID: aOBd9UroRBS3lTbcxropFQ==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 21:29:02 -0800
X-CSE-ConnectionGUID: dyoUN0YTS/+I05PqC3EN/w==
X-CSE-MsgGUID: P0F5HBTKQGOIdXzN5WIcbg==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 16 Dec 2026 21:29:02 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 8/8] t/blktrace_merge: add tests for the merge fixes
Date: Thu, 17 Dec 2026 14:28:50 +0900
Message-ID: <20261217052850.2188586-9-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217052850.2188586-1-shinichiro.kawasaki@wdc.com>
References: <20261217052850.2188586-1-shinichiro.kawasaki@wdc.com>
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

Add test items that confirm the recent fixes of the merge_blktrace_file
feature. Extend the expected merge result by the merge_blktrace_scalars
and the merge_blktrace_iters options: each input is repeated the given
number of times, each iteration is offset by the unscaled time of the
last record of the input that is not a notify record, and the timestamps
are then scaled. Add the option 'partial' to append the given number of
bytes of a trace record to the first input. This allows testing the
partial trace short read fix. Also add the option 'error' to check that
fio fails with the given error message.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 t/blktrace_merge.py | 108 ++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 103 insertions(+), 5 deletions(-)

diff --git a/t/blktrace_merge.py b/t/blktrace_merge.py
index 61767803..9ee85553 100755
--- a/t/blktrace_merge.py
+++ b/t/blktrace_merge.py
@@ -4,13 +4,18 @@
 """
 # blktrace_merge.py
 #
-# Test merging of blktrace files with merge_blktrace_file.
+# Test merging of blktrace files with merge_blktrace_file,
+# merge_blktrace_scalars and merge_blktrace_iters.
 #
 # The blktrace input files are generated by this script. The merged trace
 # written by fio is decoded and compared with the result expected from the
 # merge rules:
 #
 #  - only queue events for reads, writes and discards are merged
+#  - each input is repeated merge_blktrace_iters times, and each iteration
+#    is offset by the unscaled time of the last record of the input that is
+#    not a notify record
+#  - timestamps are then scaled by merge_blktrace_scalars percent
 #  - records of all inputs are ordered by timestamp
 #  - pdu data is dropped
 #
@@ -31,10 +36,12 @@ import os
 import sys
 import time
 import struct
+import locale
 import argparse
 from collections import namedtuple
 from pathlib import Path
 from fiotestlib import FioJobCmdTest, run_fio_tests
+from fiotestcommon import SUCCESS_NONZERO
 
 
 BLK_IO_TRACE_MAGIC = 0x65617400
@@ -47,13 +54,17 @@ BLK_TC_READ = 1 << 0
 BLK_TC_WRITE = 1 << 1
 BLK_TC_QUEUE = 1 << 4
 BLK_TC_COMPLETE = 1 << 7
+BLK_TC_NOTIFY = 1 << 10
 BLK_TC_DISCARD = 1 << 13
 __BLK_TA_QUEUE = 1
 __BLK_TA_COMPLETE = 8
+__BLK_TN_TIMESTAMP = 1
 
 QUEUE_READ = __BLK_TA_QUEUE | ((BLK_TC_QUEUE | BLK_TC_READ) << BLK_TC_SHIFT)
 QUEUE_WRITE = __BLK_TA_QUEUE | ((BLK_TC_QUEUE | BLK_TC_WRITE) << BLK_TC_SHIFT)
 COMPLETE_READ = __BLK_TA_COMPLETE | ((BLK_TC_COMPLETE | BLK_TC_READ) << BLK_TC_SHIFT)
+COMPLETE_WRITE = __BLK_TA_COMPLETE | ((BLK_TC_COMPLETE | BLK_TC_WRITE) << BLK_TC_SHIFT)
+NOTIFY_TIMESTAMP = __BLK_TN_TIMESTAMP | (BLK_TC_NOTIFY << BLK_TC_SHIFT)
 
 DEVICE = 8 << 20
 
@@ -78,6 +89,17 @@ TRACES = {
         trace(1, 2900, 100008, QUEUE_WRITE),
         trace(2, 4700, 100016, QUEUE_READ),
     ],
+    'blkparse': [
+        trace(0, 2843953433229520, 0, NOTIFY_TIMESTAMP, pdu_len=8),
+        trace(1, 1000, 0, QUEUE_READ),
+        trace(2, 1500, 0, COMPLETE_READ),
+        trace(3, 2000, 8, QUEUE_WRITE),
+        trace(4, 2600, 8, COMPLETE_WRITE),
+        trace(0, 2843953433239520, 0, NOTIFY_TIMESTAMP, pdu_len=8),
+    ],
+    'idle': [
+        trace(0, 2843953433229520, 0, NOTIFY_TIMESTAMP, pdu_len=8),
+    ],
 }
 
 
@@ -115,6 +137,11 @@ def is_merged(r):
     return (r.action & 0xffff) == __BLK_TA_QUEUE and r.action & ddir_mask
 
 
+def is_notify(r):
+    """Return True if this trace record is a notify record."""
+    return r.action & (BLK_TC_NOTIFY << BLK_TC_SHIFT)
+
+
 class BlktraceMergeTest(FioJobCmdTest):
     """Merge blktrace files and check the merged trace."""
 
@@ -130,24 +157,45 @@ class BlktraceMergeTest(FioJobCmdTest):
         for name in self.fio_opts['inputs']:
             filename = os.path.abspath(f"{stub}.{name}.bin")
             write_trace_file(filename, TRACES[name])
+            if not inputs and 'partial' in self.fio_opts:
+                with open(filename, "ab") as f:
+                    f.write(struct.pack("=" + BLK_IO_TRACE_FMT,
+                                        BLK_IO_TRACE_MAGIC | BLK_IO_TRACE_VERSION,
+                                        *TRACES[name][0])[:self.fio_opts['partial']])
             inputs.append(filename)
 
         self.merge_file = os.path.abspath(f"{stub}.merged.bin")
 
         fio_args = [
                     "--name=merge",
-                    "--merge-blktrace-only",
-                    f"--read_iolog={':'.join(inputs)}",
                     f"--merge_blktrace_file={self.merge_file}",
                     f"--output={self.filenames['output']}",
                    ]
+        if inputs:
+            fio_args.append(f"--read_iolog={':'.join(inputs)}")
+        for opt in ['merge_blktrace_scalars', 'merge_blktrace_iters']:
+            if opt in self.fio_opts:
+                fio_args.append(f"--{opt}={self.fio_opts[opt]}")
+        fio_args.append("--merge-blktrace-only")
 
         super().setup(fio_args)
 
     def expected_records(self):
         """Return the records expected in the merged trace."""
-        merged = [r._replace(pdu_len=0) for name in self.fio_opts['inputs']
-                  for r in TRACES[name] if is_merged(r)]
+        names = self.fio_opts['inputs']
+        scalars = self.fio_opts.get('merge_blktrace_scalars', ':'.join(['100'] * len(names)))
+        iters = self.fio_opts.get('merge_blktrace_iters', ':'.join(['1'] * len(names)))
+
+        merged = []
+        for name, scalar, nr_iter in zip(names, scalars.split(':'), iters.split(':')):
+            records = [r for r in TRACES[name] if is_merged(r)]
+            if not records:
+                continue
+            length = [r.time for r in TRACES[name] if not is_notify(r)][-1]
+            for i in range(int(nr_iter)):
+                merged += [r._replace(time=(r.time + i * length) * int(scalar) // 100,
+                                      pdu_len=0) for r in records]
+
         return sorted(merged, key=lambda r: r.time)
 
     def fail(self, reason):
@@ -160,6 +208,13 @@ class BlktraceMergeTest(FioJobCmdTest):
         if not self.passed:
             return
 
+        if 'error' in self.fio_opts:
+            with open(self.filenames['stderr'], "r",
+                      encoding=locale.getpreferredencoding()) as f:
+                if self.fio_opts['error'] not in f.read():
+                    self.fail(f"expected error '{self.fio_opts['error']}' not found")
+            return
+
         expected = self.expected_records()
         try:
             merged = read_trace_file(self.merge_file)
@@ -191,6 +246,49 @@ TEST_LIST = [
             },
         "test_class": BlktraceMergeTest,
     },
+    # Scale and repeat a trace that ends with a queue event and a trace that
+    # ends with completion and notify events like blkparse output.
+    {
+        "test_id": 2,
+        "fio_opts": {
+            "inputs": ['a', 'blkparse'],
+            "merge_blktrace_scalars": "50:50",
+            "merge_blktrace_iters": "2:2",
+            },
+        "test_class": BlktraceMergeTest,
+    },
+    # Repeat a trace with only a notify record, like the trace of an idle
+    # device, before another trace.
+    {
+        "test_id": 3,
+        "fio_opts": {
+            "inputs": ['idle', 'a'],
+            "merge_blktrace_iters": "2:1",
+            },
+        "test_class": BlktraceMergeTest,
+    },
+    # Run merge_blktrace_file without read_iolog.
+    {
+        "test_id": 4,
+        "fio_opts": {
+            "inputs": [],
+            "error": "merge_blktrace_file requires read_iolog",
+            },
+        "test_class": BlktraceMergeTest,
+        "success": SUCCESS_NONZERO,
+    },
+    # Merge a trace that ends with a partial trace record, which makes fio
+    # fail.
+    {
+        "test_id": 5,
+        "fio_opts": {
+            "inputs": ['a', 'b'],
+            "partial": 20,
+            "error": "fio: iolog short read",
+            },
+        "test_class": BlktraceMergeTest,
+        "success": SUCCESS_NONZERO,
+    },
 ]
 
 
-- 
2.56.0

