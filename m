Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485339;
	b=1EQC3sevsUvjv70iMtAD0aAc5A7KXPgHV5dvkehsFeWHMrQEqG8V6phihaxRkvPR5WBo
	 +kbF2ZdKbIBNtpHiud3EJjZHg74futvaZNMNAjtrDm2xb2YCb1fzARianBgEGQklf0CW3
	 ++Lmvm6ZmwoYUc/eyv2sQrSduPymnUIRs08fDdm1yT3BxDSEr3TAvmNSknC7yqylDsZcL
	 DIXRTB71IltCbJd7yG/taK43La+zOTWQlJPhIoH24AZs7lj7fLLU3LC/0cujdBY7OdVpV
	 37Bx9IcgrhHyDjiqkBgoHl6p0NiDGAwUNKTMTsAhm6C1X1zBaXAWpGlhdb5c5cRvuaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485339;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2/xPfcyUpG7gL5wmHfzegowyKtQqs29p2jW2gCIuhB8=;
	b=tXbwTgjcGdIX1pa6tOIRqF98vwKBeJqTSwt9vZL3pUGT54LFkZAN7B3Jkdt3ACve+s6J
	 4TBV7RNLyRflkSf036Q8qKi/vdjNkGijYDphSvKGVQbdVfUTn78cjyU4O9o+NPE5ltleP
	 bCVnQ3d6mbEe/Zq/PVrchRO2cyD/ImYvfZCsRd3ttwREQ7JHoQEVDd+/p4Py+4qLj8Amg
	 imoOlHTCb+JlQz0l+oxyWtpomrlTfuXeeHsfxWaBTba3WVArlJ+yY+kKC0pEWsLi56+BB
	 zJ7y/rxeag/UAlPzWJ6MgWmq01TTJUXbblqXbUnRoZy6pHweXm/r4CmkHp92wmtgMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=SwvGOb8S;
	arc=none smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEAF606A6AA
	for <fio@vger.kernel.org>; Thu, 17 Dec 2026 05:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDEAF606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=SwvGOb8S
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797485338; x=1829021338;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=c85RmdrYjocZG6U0Qkjg7oM+dEhr71qnq7EUtGc4m1k=;
  b=SwvGOb8SWH8jPq6RnmJhhoKUyRJYnFREd+ky05FVvIkGJHEWT+C1hLUh
   T8lSetE4nhY6kLk+VyJ8EJcrTskPOPUw/c/3V2Yb86LTKU6XW4HgkK3dT
   Md02sG7ixIsrcFQKtoSVu/QbWp+LrA7kkSc8tJdtuxUWROa1+eke2C+0S
   K0FiRe/0I3AQkmN3JAyfalyzaM/BRTR9Vvkk3qX3xlyRQUrGuV0pUZKgU
   UCXd8nYAIyoq1jfXamqmha0GwYuhcMuTkkTNSw2pbvhPGeUJXUqja9VoS
   xGHyi0g9ibpKNYj7HnUNRNMXhAbiJqLllgV4vxkhoQxLWAGbuDfA5Y4QB
   w==;
X-CSE-ConnectionGUID: gvXM2nEkToWTq19kpfhrHw==
X-CSE-MsgGUID: 8YgpVJHPQ5icwjtZlaIRig==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162572461"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 17 Dec 2026 13:28:58 +0800
X-CSE-ConnectionGUID: 1V7QTiolRxeaSkCsMnOzUw==
X-CSE-MsgGUID: iNQzqmcVQ9GL+JfdFrRyaQ==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 21:28:58 -0800
X-CSE-ConnectionGUID: Z9ERbWLlSaKuX9xejFMCfA==
X-CSE-MsgGUID: QdXa5KXzTkajfA52l/Hvvw==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 16 Dec 2026 21:28:58 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 5/8] blktrace: fail merge_blktrace_file without read_iolog
Date: Thu, 17 Dec 2026 14:28:47 +0900
Message-ID: <20261217052850.2188586-6-shinichiro.kawasaki@wdc.com>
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

When the merge_blktrace_file option is set, fio reads the list of input
blktrace files set with the read_iolog option. However, fio does not
check if the read_iolog option is also set. If the read_iolog is not
set, fio just crashes:

  $ fio --name=r --merge_blktrace_file=out.bin
  Segmentation fault

To avoid the segmentation fault, fail with an error message if
read_iolog is not set.

Fixes: b9921d1a56d9 ("blktrace: add support to interleave blktrace files")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index c6e41c5e..00008d16 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -746,14 +746,20 @@ static int write_trace(FILE *fp, struct blk_io_trace *t)
 
 int merge_blktrace_iologs(struct thread_data *td)
 {
-	int nr_logs = get_max_str_idx(td->o.read_iolog_file);
-	struct blktrace_cursor *bcs = calloc(nr_logs,
-					     sizeof(struct blktrace_cursor));
+	int nr_logs;
+	struct blktrace_cursor *bcs;
 	struct blktrace_cursor *bc;
 	FILE *merge_fp;
 	char *str, *ptr, *name, *merge_buf = NULL;
 	int i, ret;
 
+	if (!td->o.read_iolog_file) {
+		log_err("fio: merge_blktrace_file requires read_iolog\n");
+		return -EINVAL;
+	}
+
+	nr_logs = get_max_str_idx(td->o.read_iolog_file);
+	bcs = calloc(nr_logs, sizeof(struct blktrace_cursor));
 	if (!bcs)
 		return -ENOMEM;
 
-- 
2.56.0

