Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963938;
	b=i/PNjm6pH5+9KUQmTsgR0yxdfQa9kp6C/9NaMB69a34nFK+n9G1h/M7IdI1k8Mlt2/0S
	 iarG+99Zg5RZrTfsrZ67o9IAQDUpPdwb/PXaV9v3hPdtuSFTB6k5G5ZzsrVurq+PuuAxy
	 gIK/+v+DOltvBD3PrcV/0hdHkdKgE6mAJPzpuGpnZtCrNtyEMAtonijtnRAmrstQBxSlB
	 EXTjDWuXHsyxpvFGEMrR63Ki7kusWKNUuhdgvmDFUjhAzLoq6PKbV+2cZWhkdHXt3LyN/
	 K0rmBO1ZQG9+xJvSZIaDejwEd9J+r3b76ObWqPiEx3Y54LhkQzeD9On9sphWZSimwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963938;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gEHEfXcnce6V3sc6f9ZPPNqQ5uQOxBinU7IHPFK6s88=;
	b=1i9BJ7n5Z8wYtiQ5T+YuyWAL2lwkWl4sw95QpGWW73HQjXRYIAhLYFu9WBJxs5GgUH7S
	 ldpR8/9Odx+pqqujcV8ikSS/LhX88SMnV+SPFbSpZ+Cl0su0POPXABuZ+ij5XQx+yPsog
	 Sn+3UdeejmE2fJK88IqmJwV5h7Pa+BlcR9G+mwWuETN6Q3/lxFXBqZrtkCWNSVRRUtVJz
	 eUR9xaLbAF2wtYshBFxybNMuTR/wSURwceg3HDnpjqsVJeNMGx3cBnVY/M7a4GCRyrt8M
	 nygtFvWhv90MrMooz6jOI0GKz71qV4SFRVzvPHWgjZuUEk3k087jjkDP8Rx6+k6zxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PQiNsmPj;
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16102606A32D
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16102606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PQiNsmPj
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963938; x=1828499938;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VCMK2ohz2Jvn4E+IB1kyzmIfRrS1FRTTAzDcOF3UotQ=;
  b=PQiNsmPjqXe25zfiMaaLVSxH3ndF4mMznfNGRyVJHlgD49qb3ML97vDJ
   VCBxE0oTsKEdlbecMEygVMB/3W0qkmkj0JR0hITbUG/BxvdEhjGrqUWZO
   iSFHnbe3VD0+FQP6tR9SynFiZaZFEeZRpg48dCUEDbfZJLFCUVp5FKlOk
   iggS2z8mbc6nSFq1OyX0gKd4bUDIW/LvAQnujcdu+1ChkCb02SRAOGKgU
   fNeBmnRHC4xX4NUCLpIZYomwYDcq8/5PYtY7oTX30HMWo/NTyLcWZ9x23
   OhohNvpjW8xIqelYdf/2MvwZlf0yx1VH9D9uAq8qa0Coi2HRsvnBb+rei
   g==;
X-CSE-ConnectionGUID: tT5FP74FRBSKbSlPvTdHXw==
X-CSE-MsgGUID: 9BdoAqM2T7+l2CVrPjisOA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038901"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:57 +0800
X-CSE-ConnectionGUID: 24oxrLKDTRyRpbpmd3vN3Q==
X-CSE-MsgGUID: fPH9qLlAQuu4A2ItHqAHeg==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:57 -0800
X-CSE-ConnectionGUID: blzYjnraQ5mpy/XykpuLSw==
X-CSE-MsgGUID: ang559PtSi2uH9AOa4s11w==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:57 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 8/9] t/blktrace_merge: test replay of a merged version 2 trace
Date: Fri, 11 Dec 2026 13:38:44 +0900
Message-ID: <20261211043845.982773-9-shinichiro.kawasaki@wdc.com>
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

No test replays a blktrace file yet. Add the option 'replay' to replay
the merged trace with the null ioengine instead of only merging, and
check the number of reads and writes that fio issued. Add a test that
merges two version 2 traces and replays the merged trace, which checks
that replay reads version 2 traces.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 t/blktrace_merge.py | 38 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 36 insertions(+), 2 deletions(-)

diff --git a/t/blktrace_merge.py b/t/blktrace_merge.py
index a2b998c4..2207e73a 100755
--- a/t/blktrace_merge.py
+++ b/t/blktrace_merge.py
@@ -6,7 +6,7 @@
 #
 # Test merging of blktrace files with merge_blktrace_file,
 # merge_blktrace_scalars and merge_blktrace_iters, in version 1 and version 2
-# of the blktrace format.
+# of the blktrace format, and replay of the merged trace.
 #
 # The blktrace input files are generated by this script. The merged trace
 # written by fio is decoded and compared with the result expected from the
@@ -213,7 +213,16 @@ class BlktraceMergeTest(FioJobCmdTest):
         for opt in ['merge_blktrace_scalars', 'merge_blktrace_iters']:
             if opt in self.fio_opts:
                 fio_args.append(f"--{opt}={self.fio_opts[opt]}")
-        fio_args.append("--merge-blktrace-only")
+
+        if self.fio_opts.get('replay'):
+            fio_args += [
+                         "--ioengine=null",
+                         "--replay_redirect=/dev/null",
+                         "--replay_no_stall=1",
+                         "--output-format=json",
+                        ]
+        else:
+            fio_args.append("--merge-blktrace-only")
 
         super().setup(fio_args)
 
@@ -295,6 +304,21 @@ class BlktraceMergeTest(FioJobCmdTest):
         times = [r.time for r in merged]
         if times != sorted(times):
             self.fail(f"merged trace is not ordered by time: {times}")
+            return
+
+        if not self.fio_opts.get('replay'):
+            return
+
+        if not self.get_json():
+            self.fail("unable to decode JSON data")
+            return
+
+        job = self.json_data['jobs'][0]
+        for ddir, action in [('read', QUEUE_READ), ('write', QUEUE_WRITE)]:
+            ios = sum(1 for r in expected if r.action == action)
+            if job[ddir]['total_ios'] != ios or job[ddir]['io_bytes'] != ios * 4096:
+                self.fail(f"replayed {job[ddir]['total_ios']} {ddir}s "
+                          f"({job[ddir]['io_bytes']} bytes), expected {ios}")
 
 
 TEST_LIST = [
@@ -380,6 +404,16 @@ TEST_LIST = [
             },
         "test_class": BlktraceMergeTest,
     },
+    # Merge two version 2 traces and replay the merged trace.
+    {
+        "test_id": 9,
+        "fio_opts": {
+            "inputs": ['a', 'b'],
+            "formats": ['v2', 'v2'],
+            "replay": True,
+            },
+        "test_class": BlktraceMergeTest,
+    },
 ]
 
 
-- 
2.56.0

