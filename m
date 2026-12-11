Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963940;
	b=zxKxK8EmHojMPc6BuDc86Kn3lhmDs67vurog7jU/jMXLs6SC0PoowqJdi8ge7bbwSrnj
	 oKDtxyPSOw6VQ9fBBw3TXqi2xb+SQdCzYDh8dS1wMO8x6AyFGowVQtulodPWfFbqc/o6G
	 a6llaIC38feXCTlsDefTo3GO+6bcTRQYL/5KAVi/HntgGkkY7suNaRPrDdIBG2XM+d/3r
	 kE3DhJh4ih/WIIbEN6F4xHQBeG1jDnb9/FihfOpNXeLjT7/yy3rdf/DKml9g0RHSQLKXn
	 KH8WuXftKtNmK4PYb0scuIadWDH/i+vENbfPsVW67WF+leJxyS1Nnpigj3nOqfBfsQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963940;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NEsBtdPxmpQrDu/7TeZvE5jxrpRPNL74CUoEDkOIRjM=;
	b=nBqi46HIN+eTzWjtbFwu0dYKkieOerpBlgcbBInF75uL5rQ1P+fr4Qv35t447bnzC/yW
	 k43DNbWnmmVrtLNcNGRLu51+9e7OCRbz6Fl61O1/vtOKf3wB1/pVGraqy/hluc9+EGYSD
	 UGHAfsDxHHf/KpJx59kdl7n/URqPoaekzjNtTJpHnP3D8K7CKjdFHszoEtDt5HXyymtOz
	 Djbmdy3b5/7xmC0osqhJMmgZJan8v6RHmcmtUyAEYViYMe9KGDb7AzP4gRli9EaUuh//W
	 Nk9zKKy+tzOT0AOg/7nXg0g/qymdn9JawaVrxdauHqCaBhIn+gZsCP9allNrxQEKq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=f7uVGKhq;
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D2D606A325
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D2D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=f7uVGKhq
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963940; x=1828499940;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dTdgqZOnzIAvY0Hf3p4ME8r1ZBFpxQ0gdyxQIw58ipY=;
  b=f7uVGKhqA+1/vmMS8k5kfkSlRVIaWwHLCoFv4EgJFUzf2xeyADW1r5U5
   Y0QLpxZPNWCDJH+K48ezTsDXtjsxic3NO/a+0BA65BR+ZUJzB3bZ/09M4
   3z/O3nrfH+GcLx2xX8DZ58iACP1I+ezAZ3fJutJASv7i3p92/TtI4jjin
   hb6u6XeMts8dLthJq063aTzrGCkSWPa4D4EaSTcG4fL1UB108hcEqYBtt
   k3CBC6/A5F1Q/JrYs7p9BDtvSYk7AvnGPMZJFqASezcFi9y5m4vB8JaxK
   xRUakDgHfji+oyBPr7Sbt/N4jCUNkBqVhez4J0fUs6aaByzqKxwGQMKw+
   w==;
X-CSE-ConnectionGUID: v3lPdj4GSry8D8bymQGOzQ==
X-CSE-MsgGUID: h9eFsLQwRi64LJtr56S7NA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038906"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:59 +0800
X-CSE-ConnectionGUID: qFUPU3b2R3eg5AYUOG2C8g==
X-CSE-MsgGUID: 7jBiqvioQwuTcxFquCfJtQ==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:59 -0800
X-CSE-ConnectionGUID: g8U9zBsnRwOSjEqZC1RJkA==
X-CSE-MsgGUID: iDF1B2pAQQGDIPsSH3JN0A==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:58 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 9/9] doc: describe blktrace version 2 support
Date: Fri, 11 Dec 2026 13:38:45 +0900
Message-ID: <20261211043845.982773-10-shinichiro.kawasaki@wdc.com>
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

Mention that read_iolog accepts version 1 and version 2 blktrace files.
Also mention that which version is used for the output by the
merge_blktrace_file feature.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 HOWTO.rst | 7 +++++--
 fio.1     | 7 +++++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/HOWTO.rst b/HOWTO.rst
index 6adea4d7..a136079f 100644
--- a/HOWTO.rst
+++ b/HOWTO.rst
@@ -3817,7 +3817,8 @@ I/O replay
 	to replay a workload captured by :command:`blktrace`. See
 	:manpage:`blktrace(8)` for how to capture such logging data. For blktrace
 	replay, the file needs to be turned into a blkparse binary data file first
-	(``blkparse <device> -o /dev/null -d file_for_fio.bin``).
+	(``blkparse <device> -o /dev/null -d file_for_fio.bin``). Both version 1
+	and version 2 of the blktrace format are supported.
 	You can specify a number of files by separating the names with a ':'
 	character. See the :option:`filename` option for information on how to
 	escape ':' characters within the file names. These files will
@@ -3839,7 +3840,9 @@ I/O replay
 	blktrace. The resulting file is then passed on as the :option:`read_iolog`
 	parameter. The intention here is to make the order of events consistent.
 	This limits the influence of the scheduler compared to replaying multiple
-	blktraces via concurrent jobs.
+	blktraces via concurrent jobs. The merged blktrace is written in version 2
+	of the blktrace format if any of the merged logs is a version 2 blktrace.
+	Otherwise, it is written in version 1.
 
 .. option:: merge_blktrace_scalars=float_list
 
diff --git a/fio.1 b/fio.1
index 6123b8d3..125b02f0 100644
--- a/fio.1
+++ b/fio.1
@@ -3546,7 +3546,8 @@ later. The iolog given may also be a blktrace binary file, which allows fio
 to replay a workload captured by blktrace. See
 \fBblktrace\fR\|(8) for how to capture such logging data. For blktrace
 replay, the file needs to be turned into a blkparse binary data file first
-(`blkparse <device> \-o /dev/null \-d file_for_fio.bin').
+(`blkparse <device> \-o /dev/null \-d file_for_fio.bin'). Both version 1 and
+version 2 of the blktrace format are supported.
 You can specify a number of files by separating the names with a ':' character.
 See the \fBfilename\fR option for information on how to escape ':'
 characters within the file names. These files will be sequentially assigned to
@@ -3565,7 +3566,9 @@ the logs go through a merge phase which aggregates them into a single blktrace.
 The resulting file is then passed on as the \fBread_iolog\fR parameter. The
 intention here is to make the order of events consistent. This limits the
 influence of the scheduler compared to replaying multiple blktraces via
-concurrent jobs.
+concurrent jobs. The merged blktrace is written in version 2 of the blktrace
+format if any of the merged logs is a version 2 blktrace. Otherwise, it is
+written in version 1.
 .TP
 .BI merge_blktrace_scalars \fR=\fPfloat_list
 This is a percentage based option that is index paired with the list of files
-- 
2.56.0

