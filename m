Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963935;
	b=eNkOLFANvHIHXQOpS/OAscHcobpAM8yLxeaxcbi56fVyEg7NdN+35p1tiSHFbBs0ujzT
	 QHiXc+dbKw+gW6JTNwsgMlgfFuj1hp8N7GQOWP/ZeAJhhOMdLQX9YCMMEnJobRtk8QHLR
	 2GAbjRgpjla2yMuWGCINDxhbs6oBBnuixFAbjhKiXwhPO5xhOXZNZBFs1YW2XTbLoaeDn
	 +quE07QoWJQp8fOAcJHoIrY2bbuURhZUNj6s+yMCk4JMlf+Ht9CYvz0heBIut1ACxxFiH
	 0SAOWTpuAbwoEbufF4CclDuFVBs5RvHmdRm9gtksiFsfSg5/BYBrjQWpNau5CKYfcEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963935;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RDPJtpgUtd3EWCGBEsKB8lcsbVhU7lnoNWVtK396hzA=;
	b=LW7uMt5F3cBQbKNk3BW9SrQ+CZxgqd+o+PKdPeqwZ6VII2nzSg/djadXfKNk5h45VnqA
	 dLiZTrOjMOVqi8xpl5B4++GKLD7bCAU0nmcT0k+8z2qNGQbaWMyrNlMXh8nPj4tZ0ud7W
	 n8ic7En/8d02tqGyvss7Aun5DU2j+wHZl8xMylZEte2SdZWYgb668/KnUCBbZYQeJSbET
	 EQS14bFVEhyey3yGv5viPzYy7eV6SIpSu5OupqIoXAc6hpjLCs/cwPimtAlh7jjrydage
	 1QfeMeVHvgduf8lZas9KSklmwkG63sS4ZODNMng7yGgUVh4X67TOZpzUmzONFaZEQyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Dad5uAis;
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3DF606A32D
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Dad5uAis
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963935; x=1828499935;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CXlV6KbB6f4iIZXVkZKJin0/I1M2PxVrrNYWyh+N4vs=;
  b=Dad5uAis/fq911R85i/2id9FaQ3uspXnJR6WiS4F84JxoBBpXBbr7nNT
   Wh+E1gE+RUL+49njExWQprd5vE6feG2mwoEEIJWf5uWoldlbI+lahPxWp
   wlvbMOBQTqpg8nEGwHYXe3zQHnFLxNxcH3QfPuArOchvxjHAhaqWG/gsr
   C7I+e7w+F7CbffWilr1+4FIcLCRM/cwSYKX1ftY+2Eit1YWxUS5rHpSiB
   mUj5S/6nOijwJHhnWBCbpeu1C5thJYnGmNI18s5HXnCl615C1mkZDPi6i
   aO37GJ9Uh1pFUkxRksjQOTfa4pTV/cCvaZaZp0xl6juEl+kgRH2sc/qSA
   Q==;
X-CSE-ConnectionGUID: kqTk5dhORoCDZgBk+CgnYQ==
X-CSE-MsgGUID: lr4h9yYgTjSy2LPFx0m6VA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038887"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:49 +0800
X-CSE-ConnectionGUID: ta3wOZZnTSWkOZsRaJl+Fg==
X-CSE-MsgGUID: lMe5IlR+TV+iz9mkczlm2Q==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:49 -0800
X-CSE-ConnectionGUID: yaK/ysqNSBqf4dQDEL9NOA==
X-CSE-MsgGUID: QoQWIQjmQHeHb/c7R0+yyA==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:49 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 2/9] blktrace: read trace headers with a common helper
Date: Fri, 11 Dec 2026 13:38:38 +0900
Message-ID: <20261211043845.982773-3-shinichiro.kawasaki@wdc.com>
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

read_blktrace() for replay and read_trace() for merge both do the same
operation: read the header of the next trace with fread(), check for
errors and the end of the file, and byte swap the header if needed.
Factor out this to a new helper read_trace_header(), so that the format
of the trace header is handled in one place. This prepares for
supporting version 2 traces.

In read_blktrace(), the check for a short read was never reached,
because the end of file check was done first. With the helper, replay
now reports a partial trace at the end of a file as merge does.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 55 +++++++++++++++++++++++++++++++-----------------------
 1 file changed, 32 insertions(+), 23 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index 68c30b36..f85f6d98 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -376,6 +376,32 @@ static void byteswap_trace(struct blk_io_trace *t)
 	t->pdu_len = fio_swap16(t->pdu_len);
 }
 
+/*
+ * Read the header of the next trace. Return 1 when a trace was read, 0 at the
+ * end of the file, and -1 on errors. A partial trace at the end of the file is
+ * reported and ignored.
+ */
+static int read_trace_header(struct thread_data *td, FILE *f, int swap,
+			     struct blk_io_trace *t)
+{
+	size_t ret;
+
+	ret = fread(t, 1, sizeof(*t), f);
+	if (ferror(f)) {
+		td_verror(td, errno, "read blktrace file");
+		return -1;
+	} else if (ret < sizeof(*t)) {
+		if (ret)
+			log_err("fio: iolog short read\n");
+		return 0;
+	}
+
+	if (swap)
+		byteswap_trace(t);
+
+	return 1;
+}
+
 static bool t_is_write(struct blk_io_trace *t)
 {
 	return (t->action & BLK_TC_ACT(BLK_TC_WRITE | BLK_TC_DISCARD)) != 0;
@@ -489,20 +515,12 @@ bool read_blktrace(struct thread_data* td)
 
 	skipped_writes = 0;
 	do {
-		int ret = fread(&t, 1, sizeof(t), f);
+		int ret = read_trace_header(td, f, td->io_log_blktrace_swap, &t);
 
-		if (ferror(f)) {
-			td_verror(td, errno, "read blktrace file");
+		if (ret < 0)
 			goto err;
-		} else if (feof(f)) {
+		else if (!ret)
 			break;
-		} else if (ret < (int) sizeof(t)) {
-			log_err("fio: iolog short read\n");
-			break;
-		}
-
-		if (td->io_log_blktrace_swap)
-			byteswap_trace(&t);
 
 		if ((t.magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
 			log_err("fio: bad magic in blktrace data: %x\n",
@@ -697,13 +715,10 @@ static int read_trace(struct thread_data *td, struct blktrace_cursor *bc)
 
 read_skip:
 	/* read an io trace */
-	ret = fread(t, 1, sizeof(*t), bc->f);
-	if (ferror(bc->f)) {
-		td_verror(td, errno, "read blktrace file");
+	ret = read_trace_header(td, bc->f, bc->swap, t);
+	if (ret < 0) {
 		return -1;
-	} else if (feof(bc->f)) {
-		if (ret)
-			log_err("fio: iolog short read\n");
+	} else if (!ret) {
 		if (++bc->iter < bc->nr_iter) {
 			if (fseek(bc->f, 0, SEEK_SET) < 0) {
 				td_verror(td, errno, "blktrace rewind");
@@ -712,14 +727,8 @@ read_skip:
 			goto read_skip;
 		}
 		return 0;
-	} else if (ret < (int) sizeof(*t)) {
-		log_err("fio: iolog short read\n");
-		return -1;
 	}
 
-	if (bc->swap)
-		byteswap_trace(t);
-
 	if (!bc->iter && !(t->action & BLK_TC_ACT(BLK_TC_NOTIFY)))
 		bc->length = t->time;
 
-- 
2.56.0

