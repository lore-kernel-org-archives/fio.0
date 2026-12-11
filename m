Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963936;
	b=owqgJewcPe9M10sIQDdUCBLTY37JIBvOkgVlVvyEiSjGyouSUqCVRyeQEpjgHWsUNC//
	 noL66rsFq/EVSTq3tAcpm+OHTjyo4UmjWUuP4XQvgq9vruJBQ8yFtu1h3OqXCVpMzUXdP
	 iDRbPoPHRtMH4KWa6GPjo5uQrwwZb+eGO9I/7eyAx6fSd+aV1QKS9VDhaW+8Vz0d7tg6s
	 Dvi7GMPai9ressbFIgtnhp69szQSntJCF8U7nO17VYK/SJlEJTtSE/CGbzKBsoXx3NM7+
	 XZqVKwnN2c52G5a/rDz5xg9OhVHglR+svKS+JZvRtbCG6t6DGN1cLYlHsd0+dEJxVRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963936;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C5EeverdScIlAfrP2GlGWfJS57DJJ/caJgSJbm+LFl0=;
	b=TOdB24CGGl2UmCZix2nWjWcEQDSyDU5KkRzTUI29Rdo8Cywtdc1nnUySxrJ1Iwh9V4EH
	 Ge+E5XT3uzlrVz3ZRB+s1oo2qshptZySwweEF9tMW7Xzh2il/uQuB93R2ZtHKI5CZLSx8
	 v+jDCgw6FFPajMDCMhLL3GXriLW6Gdu6o8B0VJpSVaaG82Akl4IjaB+7RmfbZ+LIE5iXt
	 udgrSNfVA9cYdXhXKQIn4x+dJx6PyhLCflLGqW7ugpGxLQ8dvhM2OkDKoY9O6c/ZQqZJz
	 vvsk9Bc25K4nSwJ588ecrkcxfuTuJFjqP1yjWMRSNFSV1OvcGO66F7bvtVqJK4T5T/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=U+n3h904;
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868CD606A32E
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868CD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=U+n3h904
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963935; x=1828499935;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=azWrzQOhTXgWNmtiuLzYIDSisGvCYAbpic476TI5QDM=;
  b=U+n3h904BmnNeMkzd47DYt1d3xFFUf/yMXdm1f7hmaSEjWo7lbqV/qP3
   jzBqjTx3ruw1C4ljfhikMe9E6sgowIVKrT65CcbmF26zSPVG/95KfpozP
   6QuFWkukSmn7wB5mL8wu8tfo3EcIbNy/XHl/V3TnFqqlvfAQouAUaoY5i
   a+CrjQHoSq3neXQwprgkn+DmbHCcr0dW3+gF9tZUpBzbfZfYSKuOrUXbR
   RiCfOgwCb1iqx/2dFg9PM5GtDckLftusQxcgMxVwfbK90i1RDkthlAJk6
   uqDY1sf+fEv1Dp5uRlNgHB55PYXXUDOeKy3pDDk6mzsa9cxKqCgZpJi43
   A==;
X-CSE-ConnectionGUID: tAO9g6huQiakAcH1RNARuw==
X-CSE-MsgGUID: 3FIESB4uTyOdejY7EBxKRA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038888"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:51 +0800
X-CSE-ConnectionGUID: aXLhSzliR5yZ4FREWwpqsQ==
X-CSE-MsgGUID: YgDJ6sccRn2sMvwo8hGjIg==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:51 -0800
X-CSE-ConnectionGUID: YOLF6VqHSmqmQJZZsu9pCQ==
X-CSE-MsgGUID: Rd10ixQlSxWyvqZjACiY0g==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:50 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 3/9] blktrace: use struct blk_io_trace2 internally
Date: Fri, 11 Dec 2026 13:38:39 +0900
Message-ID: <20261211043845.982773-4-shinichiro.kawasaki@wdc.com>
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

Use the layout of version 2 traces, struct blk_io_trace2, for the
traces that fio handles in memory, as blkparse does. Version 1 traces
are converted to the version 2 layout when they are read, and the merged
trace is converted back to version 1 when it is written.

Print the 64-bit action with %llx in the debug and error messages. No
functional change is intended.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 102 ++++++++++++++++++++++++++++++++++++++---------------
 blktrace.h |   2 +-
 2 files changed, 75 insertions(+), 29 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index f85f6d98..92d28226 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -23,7 +23,7 @@ struct file_cache {
 /*
  * Just discard the pdu by seeking past it.
  */
-static int discard_pdu(FILE* f, struct blk_io_trace *t)
+static int discard_pdu(FILE* f, struct blk_io_trace2 *t)
 {
 	if (t->pdu_len == 0)
 		return 0;
@@ -141,7 +141,7 @@ static int trace_add_file(struct thread_data *td, __u32 device,
 	return cache->fileno;
 }
 
-static void t_bytes_align(struct thread_options *o, struct blk_io_trace *t)
+static void t_bytes_align(struct thread_options *o, struct blk_io_trace2 *t)
 {
 	if (!o->replay_align)
 		return;
@@ -179,28 +179,29 @@ static void store_ipo(struct thread_data *td, unsigned long long offset,
 	queue_io_piece(td, ipo);
 }
 
-static bool handle_trace_notify(struct blk_io_trace *t)
+static bool handle_trace_notify(struct blk_io_trace2 *t)
 {
 	switch (t->action) {
 	case BLK_TN_PROCESS:
-		dprint(FD_BLKTRACE, "got process notify: %x, %d\n",
-				t->action, t->pid);
+		dprint(FD_BLKTRACE, "got process notify: %llx, %d\n",
+		       (unsigned long long)t->action, t->pid);
 		break;
 	case BLK_TN_TIMESTAMP:
-		dprint(FD_BLKTRACE, "got timestamp notify: %x, %d\n",
-				t->action, t->pid);
+		dprint(FD_BLKTRACE, "got timestamp notify: %llx, %d\n",
+		       (unsigned long long) t->action, t->pid);
 		break;
 	case BLK_TN_MESSAGE:
 		break;
 	default:
-		dprint(FD_BLKTRACE, "unknown trace act %x\n", t->action);
+		dprint(FD_BLKTRACE, "unknown trace act %llx\n",
+		       (unsigned long long) t->action);
 		break;
 	}
 	return false;
 }
 
 static bool handle_trace_discard(struct thread_data *td,
-				 struct blk_io_trace *t,
+				 struct blk_io_trace2 *t,
 				 unsigned long long ttime,
 				 unsigned long *ios, unsigned long long *bs,
 				 struct file_cache *cache)
@@ -239,12 +240,13 @@ static bool handle_trace_discard(struct thread_data *td,
 	return true;
 }
 
-static void dump_trace(struct blk_io_trace *t)
+static void dump_trace(struct blk_io_trace2 *t)
 {
-	log_err("blktrace: ignoring zero byte trace: action=%x\n", t->action);
+	log_err("blktrace: ignoring zero byte trace: action=%llx\n",
+		(unsigned long long) t->action);
 }
 
-static bool handle_trace_fs(struct thread_data *td, struct blk_io_trace *t,
+static bool handle_trace_fs(struct thread_data *td, struct blk_io_trace2 *t,
 			    unsigned long long ttime, unsigned long *ios,
 			    unsigned long long *bs, struct file_cache *cache)
 {
@@ -278,7 +280,7 @@ static bool handle_trace_fs(struct thread_data *td, struct blk_io_trace *t,
 	return true;
 }
 
-static bool handle_trace_flush(struct thread_data *td, struct blk_io_trace *t,
+static bool handle_trace_flush(struct thread_data *td, struct blk_io_trace2 *t,
 			       unsigned long long ttime, unsigned long *ios,
 			       struct file_cache *cache)
 {
@@ -311,7 +313,7 @@ static bool handle_trace_flush(struct thread_data *td, struct blk_io_trace *t,
  * due to internal workings of the block layer. However, issue traces can capture
  * the actual I/O issued to the device.
  */
-static bool queue_trace(struct thread_data *td, struct blk_io_trace *t,
+static bool queue_trace(struct thread_data *td, struct blk_io_trace2 *t,
 			 unsigned long *ios, unsigned long long *bs,
 			 struct file_cache *cache)
 {
@@ -376,38 +378,79 @@ static void byteswap_trace(struct blk_io_trace *t)
 	t->pdu_len = fio_swap16(t->pdu_len);
 }
 
+/*
+ * Convert a version 1 trace to the version 2 layout used internally.
+ */
+static void trace_to_trace2(const struct blk_io_trace *t,
+			    struct blk_io_trace2 *t2)
+{
+	memset(t2, 0, sizeof(*t2));
+	t2->magic = t->magic;
+	t2->sequence = t->sequence;
+	t2->time = t->time;
+	t2->sector = t->sector;
+	t2->bytes = t->bytes;
+	t2->pid = t->pid;
+	t2->action = t->action;
+	t2->device = t->device;
+	t2->cpu = t->cpu;
+	t2->error = t->error;
+	t2->pdu_len = t->pdu_len;
+}
+
+/*
+ * Convert a trace in the internal version 2 layout back to version 1.
+ */
+static void trace2_to_trace(const struct blk_io_trace2 *t2,
+			    struct blk_io_trace *t)
+{
+	t->magic = BLK_IO_TRACE_MAGIC | BLK_IO_TRACE_VERSION;
+	t->sequence = t2->sequence;
+	t->time = t2->time;
+	t->sector = t2->sector;
+	t->bytes = t2->bytes;
+	t->action = t2->action;
+	t->pid = t2->pid;
+	t->device = t2->device;
+	t->cpu = t2->cpu;
+	t->error = t2->error;
+	t->pdu_len = t2->pdu_len;
+}
+
 /*
  * Read the header of the next trace. Return 1 when a trace was read, 0 at the
  * end of the file, and -1 on errors. A partial trace at the end of the file is
  * reported and ignored.
  */
 static int read_trace_header(struct thread_data *td, FILE *f, int swap,
-			     struct blk_io_trace *t)
+			     struct blk_io_trace2 *t2)
 {
+	struct blk_io_trace t;
 	size_t ret;
 
-	ret = fread(t, 1, sizeof(*t), f);
+	ret = fread(&t, 1, sizeof(t), f);
 	if (ferror(f)) {
 		td_verror(td, errno, "read blktrace file");
 		return -1;
-	} else if (ret < sizeof(*t)) {
+	} else if (ret < sizeof(t)) {
 		if (ret)
 			log_err("fio: iolog short read\n");
 		return 0;
 	}
 
 	if (swap)
-		byteswap_trace(t);
+		byteswap_trace(&t);
 
+	trace_to_trace2(&t, t2);
 	return 1;
 }
 
-static bool t_is_write(struct blk_io_trace *t)
+static bool t_is_write(struct blk_io_trace2 *t)
 {
 	return (t->action & BLK_TC_ACT(BLK_TC_WRITE | BLK_TC_DISCARD)) != 0;
 }
 
-static enum fio_ddir t_get_ddir(struct blk_io_trace *t)
+static enum fio_ddir t_get_ddir(struct blk_io_trace2 *t)
 {
 	if (t->action & BLK_TC_ACT(BLK_TC_READ))
 		return DDIR_READ;
@@ -419,7 +462,7 @@ static enum fio_ddir t_get_ddir(struct blk_io_trace *t)
 	return DDIR_INVAL;
 }
 
-static void depth_inc(struct blk_io_trace *t, int *depth)
+static void depth_inc(struct blk_io_trace2 *t, int *depth)
 {
 	enum fio_ddir ddir;
 
@@ -428,7 +471,7 @@ static void depth_inc(struct blk_io_trace *t, int *depth)
 		depth[ddir]++;
 }
 
-static void depth_dec(struct blk_io_trace *t, int *depth)
+static void depth_dec(struct blk_io_trace2 *t, int *depth)
 {
 	enum fio_ddir ddir;
 
@@ -437,7 +480,7 @@ static void depth_dec(struct blk_io_trace *t, int *depth)
 		depth[ddir]--;
 }
 
-static void depth_end(struct blk_io_trace *t, int *this_depth, int *depth)
+static void depth_end(struct blk_io_trace2 *t, int *this_depth, int *depth)
 {
 	enum fio_ddir ddir = DDIR_INVAL;
 
@@ -492,7 +535,7 @@ err:
 
 bool read_blktrace(struct thread_data* td)
 {
-	struct blk_io_trace t;
+	struct blk_io_trace2 t;
 	struct file_cache cache = {
 		.maj = ~0U,
 		.min = ~0U,
@@ -711,7 +754,7 @@ static void merge_finish_file(struct blktrace_cursor *bcs, int i, int *nr_logs)
 static int read_trace(struct thread_data *td, struct blktrace_cursor *bc)
 {
 	int ret = 0;
-	struct blk_io_trace *t = &bc->t;
+	struct blk_io_trace2 *t = &bc->t;
 
 read_skip:
 	/* read an io trace */
@@ -748,11 +791,14 @@ read_skip:
 	return ret;
 }
 
-static int write_trace(FILE *fp, struct blk_io_trace *t)
+static int write_trace(FILE *fp, struct blk_io_trace2 *t2)
 {
+	struct blk_io_trace t;
+
+	trace2_to_trace(t2, &t);
 	/* pdu is not used so just write out only the io trace */
-	t->pdu_len = 0;
-	return fwrite((void *)t, sizeof(*t), 1, fp);
+	t.pdu_len = 0;
+	return fwrite(&t, sizeof(t), 1, fp);
 }
 
 int merge_blktrace_iologs(struct thread_data *td)
diff --git a/blktrace.h b/blktrace.h
index aa797495..a3900eb6 100644
--- a/blktrace.h
+++ b/blktrace.h
@@ -12,7 +12,7 @@ struct blktrace_cursor {
 	struct fifo		*fifo;	// fifo queue for reading
 	FILE			*f;	// blktrace file
 	__u64			length; // length of trace
-	struct blk_io_trace	t;	// current io trace
+	struct blk_io_trace2	t;	// current io trace
 	int			swap;	// bitwise reverse required
 	int			scalar;	// scale percentage
 	int			iter;	// current iteration
-- 
2.56.0

