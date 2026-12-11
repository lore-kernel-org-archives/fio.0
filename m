Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963935;
	b=bcTtguRP8eZD0KBhXFqYTB7p35cJG/tmfMZWEFyzVEJ3wFJ9gzYd6JnHFtk6g61SUEJF
	 Ecse5v/IGQinR5bhD1G5Bgtx3yq496pafnJc9CcY2DYFOL8253781jUajArlmzvxYubwA
	 Xkx5POuTUG5gb1ITolUFFnkgoV7WAGTaYUgRuU1IfDFmSK4P9uJ4cbQtiig15CyHz5uR3
	 A/lGAODWSIcVzESXh27pFsgXqNtwLj9TvylXhkMdLj2mC+Gk5hi0JhS9pP5E8uNX3DSNx
	 1TMlaxOQsqZnlb3N31+q2jE/QTzPkfyKF9JVCTZKHda0/9ZvvgUHH9qzrBcWRma11ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963935;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bjH/Iqd38VWwDxqg7mByTcExgKePajnbTAp/8sjGqTM=;
	b=A+HbcxUvG8Z1SbmlGsB5XicQ49N+q+nGVCLyLpuqqJ5/IH39j6Tjp+8b6f5RQHFKJSv/
	 N/qCv+0PFDww2PPh/zSb7St9Mif0euKw9vOoUBI6WhwWMsTt/uyt+HmytyvnsdGsgAY3C
	 uk0RnT7vVgFciH7JzxsHxQlHa7Lk0TmbNRI/Mwz9TORlq9CrW/OVzt3v9gplTdHT5OkmF
	 Hf7h2494SP3bgwAWYbqAuHPpvNbegNydBY3mLRb9CuYJCpBh3dDVghwLYiLNXPP5936Yi
	 vwKW34nW4M35ixfJmxmGeqC52p0rWawqC+vZpq3dkRf1UplZdR6TLd3Nagaz0tIUA9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=oE9LUPxT;
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED78D606A325
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED78D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=oE9LUPxT
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963935; x=1828499935;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=53Wqg2MZHta0Fs3Yu8dFrOjOxjmfKW4x5q43QObd2ho=;
  b=oE9LUPxTxtjLADf7pEDrITm4BAZabfLyR8NEGWedCNmh1aJWmPsMMBmr
   Qw6biaVhA/u97TK+DOqYGLtVFUv4lXcpr81uNmo6cNdEam2g+Z34+RyFE
   sz0sldJTCX7++74iI83f2zxJHMj2nEQJDvvQWo1kL2FU7e7uGGiWYeBJs
   ++V2vx+RroEA7Dws0I86KFmFJsMc23db2ovSRBcuQ1BwZe/Hlm+ho8NCT
   X+nErqth/N5R+yyaaI1nEq/rq2Xt/0ZbANYnGkCQUh9nF5UDTrLrjt3Rj
   uxdHlQrfJYWdu/a6M7uQ9zfRfpbrwllZVfqLVIn68oxLLkN8J/VqpFATK
   Q==;
X-CSE-ConnectionGUID: ROMBWrOKQeyXi5gH/Eqp0g==
X-CSE-MsgGUID: UYeFMXVbS0iqXWiJnR1eQA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038885"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:48 +0800
X-CSE-ConnectionGUID: 40DoCDbWSe+Ea6jKXD+Cpg==
X-CSE-MsgGUID: Gzx6v4yQQuulmaZJQlCSCg==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:48 -0800
X-CSE-ConnectionGUID: rON+ORgrSrKmzt7tiu+A8Q==
X-CSE-MsgGUID: 0MIn+z+zTRCiAdfZ+h34dw==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:48 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 1/9] blktrace_api.h: add struct blk_io_trace2
Date: Fri, 11 Dec 2026 13:38:37 +0900
Message-ID: <20261211043845.982773-2-shinichiro.kawasaki@wdc.com>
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

Linux added version 2 of the blktrace format, struct blk_io_trace2 with
BLK_IO_TRACE2_VERSION 0x08. It allows to have more trace capability such
as the action field extended to 64 bits. blkparse writes this version by
default with the -d option.

Add the definitions from the Linux uapi header, in preparation for
supporting version 2 traces. No functional change.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace_api.h | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/blktrace_api.h b/blktrace_api.h
index 32ce1d80..f2ff1a83 100644
--- a/blktrace_api.h
+++ b/blktrace_api.h
@@ -87,6 +87,7 @@ enum blktrace_notify {
 
 #define BLK_IO_TRACE_MAGIC	0x65617400
 #define BLK_IO_TRACE_VERSION	0x07
+#define BLK_IO_TRACE2_VERSION	0x08
 
 /*
  * The trace itself
@@ -105,6 +106,21 @@ struct blk_io_trace {
 	__u16 pdu_len;		/* length of data after this trace */
 };
 
+struct blk_io_trace2 {
+	__u32 magic;		/* MAGIC << 8 | BLK_IO_TRACE2_VERSION */
+	__u32 sequence;		/* event number */
+	__u64 time;		/* in nanoseconds */
+	__u64 sector;		/* disk offset */
+	__u32 bytes;		/* transfer length */
+	__u32 pid;		/* who did it */
+	__u64 action;		/* what happened */
+	__u32 device;		/* device number */
+	__u32 cpu;		/* on what cpu did it happen */
+	__u16 error;		/* completion error */
+	__u16 pdu_len;		/* length of data after this trace */
+	__u8 pad[12];
+};
+
 /*
  * The remap event
  */
-- 
2.56.0

