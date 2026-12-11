Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963936;
	b=4uAMf0aCfgWYOk8IOXLxKORnj+aAe/BGJb/B3t9GrbTiaDFbW8Lubfwcm9NY5p/piajS
	 mDOkUHtwcjg9R/U+MG2HATX2m0FOOTKo+Q7FbwdCfOGGgbFVKrhmgYZArVLLHF0bw9PtI
	 nSBU9K56V4PtmbeCLOrmVAZDfFjaclbMam29gaBTKHTtt0OphJJOtyyRbOcrSJRHwH4Tg
	 1PEFeTsFb/ivWg5EFS9dAN7APcc8YKZyJWz69rEL5Kokqs8S50qgsk4M0cVFZ4WgDKTkY
	 FAfEvKE/3Hgkt/1RnwixFkD2SJXNTvcg/6gyaRGGbHPpTguQ/iY2I+cK/BM7qdQOQNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963936;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QRfD3um07vrVf/Vs2T1jzFPwyJgvVyRAhbkc+K2O5GU=;
	b=JZXMhWE81O/OSR97I+iXS+abBFzD17OtsJwvRN7L9g+7+YBoVIWCTBSEftUURYfJPrpT
	 bB+RzEvsDoP5T/jPdGywRjC8kj9ApnElf6kZ1ZF+exKEo0rUduyJxSJ3cmkvSXVQC5zxE
	 /UA7nP8XSTu+LoM2AyJXq1TkrlruQZxOBuiO+db0ujP7Svmqx9QzZGVE9aOA2iJgE5/1T
	 79xh2EkYu+tXfLY6RS0a8BowQOj0m4hh4W0up/rV0CuoVFRllebxaI6uPG4PObXV4XwYx
	 I6QfkUXhdwmHJl5w5/wFssj9RWWZUhhM+vtIMRgQp6wMkonmWRvLFZuoQBh1r6msoNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="rd2OEZ/q";
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255D9606A338
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255D9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=rd2OEZ/q
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963936; x=1828499936;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wy7siTvrA/NqkQ5hJkUJov0ln05eK21AIGIuTaqcRMg=;
  b=rd2OEZ/qtjAQX7FVH41XBjIqy15GLUK0E0J5ByrA4iUqaRUS3+eKM4YX
   6IT5Puc15VUyD36NIhh+iZUaaiS/mxctLzaOfogFdn3LEN45GQjrB9A7D
   fks5s8rTSnGIO57bpU/k+R1kgI9MMz+t+waT2X7irsvU2pXP7H3e4xdTj
   ko9fwh0YkXTb+swn3detNcTEBK6oZnodsrfrWHiTZiEEr2+BG/kly6DE7
   0aHHjh15jqZzaTGo/SpNLaBVGrZCO324VESH3AVzznPQacJ5F2iO35nzO
   f0dFL7zGT02SfIowTDw0Iudm2d9Z9rhJ6TJObTfOsR7YAEs15SdliAMLe
   w==;
X-CSE-ConnectionGUID: abM2OQT3R4ejY1shIGzqdw==
X-CSE-MsgGUID: 08d5bUPwTjWmjtxpIIhgTQ==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038893"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:53 +0800
X-CSE-ConnectionGUID: gdgzwfgHSpGJsEBOvnFTxg==
X-CSE-MsgGUID: vp7Q2XD3RMic8E1BuEtxpg==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:53 -0800
X-CSE-ConnectionGUID: 7AKocud9RkCUiOUq2vx+Yw==
X-CSE-MsgGUID: DoAeSlFJRbO6B702kGrq7w==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:53 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 5/9] blktrace: support version 2 traces
Date: Fri, 11 Dec 2026 13:38:41 +0900
Message-ID: <20261211043845.982773-6-shinichiro.kawasaki@wdc.com>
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

The latest blkparse writes version 2 traces, struct blk_io_trace2, by
default. Currently, fio rejects such traces for replay and merge.

Support version 2 in read_trace_header(). Read the first part of the
trace with the size of a version 1 trace, which has the magic at the
same offset, and check the version. For a version 2 trace, read the
rest of the trace, and byte swap it with the version 2 layout if
needed. Both replay and merge then accept version 2 traces, and version
1 and version 2 traces can be merged together. The merged trace is
still written in version 1.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 85 ++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 63 insertions(+), 22 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index 2e530f5e..233b43ad 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -378,6 +378,21 @@ static void byteswap_trace(struct blk_io_trace *t)
 	t->pdu_len = fio_swap16(t->pdu_len);
 }
 
+static void byteswap_trace2(struct blk_io_trace2 *t)
+{
+	t->magic = fio_swap32(t->magic);
+	t->sequence = fio_swap32(t->sequence);
+	t->time = fio_swap64(t->time);
+	t->sector = fio_swap64(t->sector);
+	t->bytes = fio_swap32(t->bytes);
+	t->pid = fio_swap32(t->pid);
+	t->action = fio_swap64(t->action);
+	t->device = fio_swap32(t->device);
+	t->cpu = fio_swap32(t->cpu);
+	t->error = fio_swap16(t->error);
+	t->pdu_len = fio_swap16(t->pdu_len);
+}
+
 /*
  * Convert a version 1 trace to the version 2 layout used internally.
  */
@@ -418,40 +433,66 @@ static void trace2_to_trace(const struct blk_io_trace2 *t2,
 }
 
 /*
- * Read the header of the next trace and check its magic and version. Return 1
- * when a trace was read, 0 at the end of the file, and -1 on errors. A partial
- * trace at the end of the file is reported and ignored.
+ * Read the header of the next trace and check its magic and version. Both
+ * version 1 and version 2 traces are supported, and returned in the version 2
+ * layout. Return 1 when a trace was read, 0 at the end of the file, and -1 on
+ * errors. A partial trace at the end of the file is reported and ignored.
  */
 static int read_trace_header(struct thread_data *td, FILE *f, int swap,
 			     struct blk_io_trace2 *t2)
 {
-	struct blk_io_trace t;
-	size_t ret;
+	union {
+		struct blk_io_trace t;
+		struct blk_io_trace2 t2;
+	} u;
+	size_t len = sizeof(u.t), ret;
+	__u32 magic;
 
-	ret = fread(&t, 1, sizeof(t), f);
-	if (ferror(f)) {
-		td_verror(td, errno, "read blktrace file");
-		return -1;
-	} else if (ret < sizeof(t)) {
-		if (ret)
-			log_err("fio: iolog short read\n");
-		return 0;
-	}
+	/* the magic is at the same offset in both versions */
+	ret = fread(&u, 1, len, f);
+	if (ferror(f))
+		goto err_read;
+	else if (!ret)
+		return 0; /* end of file */
+	else if (ret < len)
+		goto short_read;
 
-	if (swap)
-		byteswap_trace(&t);
-
-	if ((t.magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
-		log_err("fio: bad magic in blktrace data: %x\n", t.magic);
+	magic = swap ? fio_swap32(u.t.magic) : u.t.magic;
+	if ((magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
+		log_err("fio: bad magic in blktrace data: %x\n", magic);
 		return -1;
 	}
-	if ((t.magic & 0xff) != BLK_IO_TRACE_VERSION) {
-		log_err("fio: bad blktrace version %d\n", t.magic & 0xff);
+
+	switch (magic & 0xff) {
+	case BLK_IO_TRACE_VERSION:
+		if (swap)
+			byteswap_trace(&u.t);
+		trace_to_trace2(&u.t, t2);
+		break;
+	case BLK_IO_TRACE2_VERSION:
+		len = sizeof(u.t2) - sizeof(u.t);
+		ret = fread((char *) &u + sizeof(u.t), 1, len, f);
+		if (ferror(f))
+			goto err_read;
+		else if (ret < len)
+			goto short_read;
+		if (swap)
+			byteswap_trace2(&u.t2);
+		*t2 = u.t2;
+		break;
+	default:
+		log_err("fio: bad blktrace version %d\n", magic & 0xff);
 		return -1;
 	}
 
-	trace_to_trace2(&t, t2);
 	return 1;
+
+err_read:
+	td_verror(td, errno, "read blktrace file");
+	return -1;
+short_read:
+	log_err("fio: iolog short read\n");
+	return 0;
 }
 
 static bool t_is_write(struct blk_io_trace2 *t)
-- 
2.56.0

