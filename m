Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963936;
	b=Wd5Hfsk+RRmVkMtszTNdxxfuElCaa6sg2NBbpjiA6FCcIZg8S82g3UsmTjuNv6BPUeFo
	 ePIXqVvzI4+cbnN7W9k7eUNbxM75C3mMhfs57snnsZnmsboCZYj4KqbztJbOV18Ai0vNd
	 GGQ4tafkDeQcRa+oeUNjTUvatLYHgP/LG4tEqh9/nNou3xMt82hCQsTqWrU8R+WWYqThT
	 7LTOdTzvxdH2tk3bUlmaorPAaWcZpN4s2nzS9eO+2vG7wBtRqgg+QByCTEYOAN95CfP6l
	 RVDntQ55SjdZBtCO/sjUlJ4G8132BGhq7kZCO/oxaZsqpRF5Qturd8CtyL605LllB+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963936;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k8eLcIXVdgGzso9NsCkJKiwFTBR1cblWiHQtkZjS+NA=;
	b=DI+clKW3SC7A7b8XVFDJP/zLL6voxODPYDFLci40ArK8sQKS3mBJSVL8pgTG3YL8OKWF
	 6CdyrRKYJsT5Ig+ixlg1fyvDukKFMNGPU3SZFXzVPnvhHjDlrI1kahTbpHhTUfiPIoyG+
	 kbrasep/Z2iWmhx6huAqlVJiXB1PK8NUVWD6ex+q3pyxioj8IH/27yLZFEw7MvLeA+pqP
	 iNqARNkzYeO0VFsTL5F8RTGZsSN0MUl5HP9ftMq9f0TWX8V2jIQwgwfKHhGFqApSJ0Drx
	 Q6qQ6dNk7KtY/HgNrasArxfRc/QCpGLaCH8HgSe7uLuaQe8EXoXDdET6jE4vXxsVgyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Hs8fw6jB;
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5842606A334
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5842606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Hs8fw6jB
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963935; x=1828499935;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=918fXEyc94jqAz2EJ0/Lu7F85e90RynOXWlNM1r7sec=;
  b=Hs8fw6jBv48fm7bA50RRRUj7ZcfgaLwPzdBc+zZTCHBuH+8T8pQjw/Ka
   2OR3XJ/uF1PI5nyPIYyCY/O5NK5XRY9X5mRw2xZEwOHPcfOyqvd8Ejo9f
   MIaWoeqIN0ea9XAvnJnqJDilDYrZnePU0o5UpIXAIgqo04TP8CO10Fbsk
   Oe0lBLbwDjQOyYh+vSZ97G0QP6l8sA7LQWJEmsisVExFf0BjBqWkosYdh
   Klr6JrkXMNKsCBKXBlH6iuzTqdTmNiHh4TPuib6/DTyQ7J+eUw+wnguJo
   VLK5b5F4aHTbIf+6bfPAdhXelkfEIfqZPvyaEjDS5zjZgT/k/jNffpLj5
   Q==;
X-CSE-ConnectionGUID: Seld0Zp3RHCnbKuv7n0jmA==
X-CSE-MsgGUID: c9eRM17jQKOUP7cXpHKG0w==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038891"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:52 +0800
X-CSE-ConnectionGUID: 55bAr04EQimsxRPSoM52mQ==
X-CSE-MsgGUID: eN7eSMkZSTuOWh3k0dSYYg==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:52 -0800
X-CSE-ConnectionGUID: XPM1BPdATjWw/bmM4ubC+Q==
X-CSE-MsgGUID: 826aLDWVStSBiokHs9Xp6w==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:52 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 4/9] blktrace: check the magic and version of merged traces
Date: Fri, 11 Dec 2026 13:38:40 +0900
Message-ID: <20261211043845.982773-5-shinichiro.kawasaki@wdc.com>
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

read_blktrace() checks the magic and the version of each trace, but
read_trace() for merge does not. To check them in read_trace() also,
move the checks from read_blktrace() to read_trace_header(). With this,
the merge fails with an error for an unsupported version.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index 92d28226..2e530f5e 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -418,9 +418,9 @@ static void trace2_to_trace(const struct blk_io_trace2 *t2,
 }
 
 /*
- * Read the header of the next trace. Return 1 when a trace was read, 0 at the
- * end of the file, and -1 on errors. A partial trace at the end of the file is
- * reported and ignored.
+ * Read the header of the next trace and check its magic and version. Return 1
+ * when a trace was read, 0 at the end of the file, and -1 on errors. A partial
+ * trace at the end of the file is reported and ignored.
  */
 static int read_trace_header(struct thread_data *td, FILE *f, int swap,
 			     struct blk_io_trace2 *t2)
@@ -441,6 +441,15 @@ static int read_trace_header(struct thread_data *td, FILE *f, int swap,
 	if (swap)
 		byteswap_trace(&t);
 
+	if ((t.magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
+		log_err("fio: bad magic in blktrace data: %x\n", t.magic);
+		return -1;
+	}
+	if ((t.magic & 0xff) != BLK_IO_TRACE_VERSION) {
+		log_err("fio: bad blktrace version %d\n", t.magic & 0xff);
+		return -1;
+	}
+
 	trace_to_trace2(&t, t2);
 	return 1;
 }
@@ -565,16 +574,6 @@ bool read_blktrace(struct thread_data* td)
 		else if (!ret)
 			break;
 
-		if ((t.magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
-			log_err("fio: bad magic in blktrace data: %x\n",
-								t.magic);
-			goto err;
-		}
-		if ((t.magic & 0xff) != BLK_IO_TRACE_VERSION) {
-			log_err("fio: bad blktrace version %d\n",
-								t.magic & 0xff);
-			goto err;
-		}
 		ret = discard_pdu(f, &t);
 		if (ret < 0) {
 			td_verror(td, -ret, "blktrace lseek");
-- 
2.56.0

