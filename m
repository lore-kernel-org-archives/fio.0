Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485335;
	b=TZebrhzvk+EvUwhfiyXQkHLCNx1xFeAjb37l4dlnmsKryMGh9xfZ876K35rcyRYol/4u
	 kR8vkSc6gs7pV9TlEWD2uiy3Ebvii/BRDxVID+NhB8Mci4tlw7tyfU7Yd0FEt1AYgsYMD
	 eA3DVpgaEzucG+hHpiVtcYzMEK5tLjjo7DFsb7b6wTCkD+YCzdbyqKooC3q7F0pBB5d7O
	 CeMtnrP8oc4/T/qSrdEnyLM+Jwa7qH5WUVmmp0L67Ukz5fI40PgDGM01Z45OwTECAVcWa
	 kyRtJvA3nHBcGuwYYQj3hsDwny0PkiLWTMiSubjayLVfcJXbR31w9cBSu/KT9aJ+y1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485335;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SIREj7YRQeqym6Qs3GcZSX/W/rsmJfsQ1se/23wzIh0=;
	b=WVJdOTk9l3aeEGNAXOyd4KGFFK6w9Jd1jzT6nw+BLJwOdhISrJX7DQufD6EVa9ZGlWNh
	 vYRr1BFVfc0MYNe/tU7ekSqP8YeDRaprg14YaEFjrDTLNEQjmPLWz3ckBDXBQ9uPLGD/Y
	 ZVGKeBEEGbNVx2LY4XFEuv0/2+N3WAcuY56xBN1JA+3P6boj9r1Cy39FI5u/ZLdrzSzmC
	 W3FGezNLTOwqEFO452eOBBwKxdpvy7DChE19O090tT/NF5T0sgI8aVCWKsiKroVERRzAf
	 dq4fD0kX4+pCFtvVL7QFPjiL8bmM5cz39jJ6vGhkXxYajVJvSx0H9niRgn/BWClMdWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=lvJPxPYc;
	arc=none smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D49D606A321
	for <fio@vger.kernel.org>; Thu, 17 Dec 2026 05:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D49D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=lvJPxPYc
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797485335; x=1829021335;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XedXZ71xbTtTeDUZIr1KcnsYV11QLYfkgJIk+g29gdY=;
  b=lvJPxPYcZSfcvBAW+zyw2BkrtW+zxBTrxTRR5V/bktr8Z1FwCIRXPi1y
   1Oq/BXYrPs4zIQ+gsVKQmC2lo3di0phPBA9A96SziflG/eytFMVOBNm4e
   7Kz29wTXdGTNuVtWo/4kLxEVKb1GF23rVIuQoK1ZZZrOL0poLeixKOSaW
   Pk7QatrecOuECzzHyrcfhDFBcMEUuAzdvGQaCV952anxR2/2VsmNO39/p
   wOFwjZZFBXbJ8HNTkD7Pcur6iXQRCzT3mFjEpD6WTWPrX24ogKmWFGXzU
   pzgPHEJQfoHTkExsn1QWhDrcSX84Y7pOGRFfCUulT9HqZTs8ESXdg3ttS
   g==;
X-CSE-ConnectionGUID: 8XUCRkojTS+gf9d2LXyJJQ==
X-CSE-MsgGUID: ily4pWGCTiSEInzYO6GhzQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162572447"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 17 Dec 2026 13:28:54 +0800
X-CSE-ConnectionGUID: WM1nfXtIRMan3OEYPjW9pg==
X-CSE-MsgGUID: k2eTYEEtQi2/+/jf3KehgQ==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 21:28:54 -0800
X-CSE-ConnectionGUID: RMNgeWxmRZCiDiFH1ew5hg==
X-CSE-MsgGUID: hUVFdKDDT2anjOOdfeAt/Q==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 16 Dec 2026 21:28:54 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 2/8] blktrace: fix merge_blktrace_iologs() return value check
Date: Thu, 17 Dec 2026 14:28:44 +0900
Message-ID: <20261217052850.2188586-3-shinichiro.kawasaki@wdc.com>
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

merge_blktrace_iologs() returns 0 on success, but add_job() treats a
zero return value as failure. As a result, a successful blktrace merge
makes fio fail: with --merge-blktrace-only the merged file is written
but fio exits with status 1, and without it, the merged trace is never
replayed. Fix the wrong check. Also, return -1 from the stub
merge_blktrace_iologs() for platforms without blktrace support, which
should always return non-zero value to report failure.

While at it, fix the error paths that did not return non-zero value:

 - return -1 when fread() fails since fread() may return zero
 - return -ENOMEM when the cursor or the merge buffer allocation fails
 - return -errno when fopen() fails for the merged output file
 - return -EINVAL when the given file is not a blktrace

Fixes: b9921d1a56d9 ("blktrace: add support to interleave blktrace files")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 16 ++++++++++++++--
 blktrace.h |  2 +-
 init.c     |  2 +-
 3 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index 59f25741..1edebc8f 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -706,7 +706,7 @@ read_skip:
 	ret = fread(t, 1, sizeof(*t), bc->f);
 	if (ferror(bc->f)) {
 		td_verror(td, errno, "read blktrace file");
-		return ret;
+		return -1;
 	} else if (feof(bc->f)) {
 		if (!bc->length)
 			bc->length = bc->t.time;
@@ -752,6 +752,9 @@ int merge_blktrace_iologs(struct thread_data *td)
 	char *str, *ptr, *name, *merge_buf = NULL;
 	int i, ret;
 
+	if (!bcs)
+		return -ENOMEM;
+
 	ret = init_merge_param_list(td->o.merge_blktrace_scalars, bcs, nr_logs,
 				    100, offsetof(struct blktrace_cursor,
 						  scalar));
@@ -772,9 +775,17 @@ int merge_blktrace_iologs(struct thread_data *td)
 
 	/* setup output file */
 	merge_fp = fopen(td->o.merge_blktrace_file, "w");
+	if (!merge_fp) {
+		ret = -errno;
+		log_err("fio: could not open merge file: %s\n",
+			td->o.merge_blktrace_file);
+		goto err_param;
+	}
 	merge_buf = malloc(128 * 1024);
-	if (!merge_buf)
+	if (!merge_buf) {
+		ret = -ENOMEM;
 		goto err_out_file;
+	}
 	ret = setvbuf(merge_fp, merge_buf, _IOFBF, 128 * 1024);
 	if (ret)
 		goto err_out_file;
@@ -794,6 +805,7 @@ int merge_blktrace_iologs(struct thread_data *td)
 
 		if (!is_blktrace(name, &bcs[i].swap)) {
 			log_err("fio: file is not a blktrace: %s\n", name);
+			ret = -EINVAL;
 			free(str);
 			goto err_file;
 		}
diff --git a/blktrace.h b/blktrace.h
index c53b717b..aa797495 100644
--- a/blktrace.h
+++ b/blktrace.h
@@ -46,7 +46,7 @@ static inline bool read_blktrace(struct thread_data* td)
 
 static inline int merge_blktrace_iologs(struct thread_data *td)
 {
-	return false;
+	return -1;
 }
 
 #endif
diff --git a/init.c b/init.c
index 7f332417..3724fed4 100644
--- a/init.c
+++ b/init.c
@@ -1954,7 +1954,7 @@ static int add_job(struct thread_data *td, const char *jobname, int job_add_num,
 	if (td_steadystate_init(td))
 		goto err;
 
-	if (o->merge_blktrace_file && !merge_blktrace_iologs(td))
+	if (o->merge_blktrace_file && merge_blktrace_iologs(td))
 		goto err;
 
 	if (merge_blktrace_only) {
-- 
2.56.0

