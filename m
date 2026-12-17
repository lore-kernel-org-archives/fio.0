Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485334;
	b=RlBZXfITIsixjKarVqCm6+i6y9h55sbOu7F/Xw98SunbJs1M5IFOw7x9wyH7Lw5gnxro
	 EBWsrowwZcWCHH5ZefET1D1yixXKKySyIEgYDYXfUDpxXWTcrgPJHq2xaMjdw1WEzwWQu
	 nLO84B0TAy6fxmRD64CvuOdGkBoPXe10a1El7wH2NHgYVpbtC6m/rpKPOWUAPyyYD4v7v
	 FFAkxQR9+3XNOjvJnj2S26HOf/do35Ci5/ezSy7vFo8SNKJon8unBsgNLoEROQI5X+7Bp
	 M7HeYGIfsJ7GanbDPmsRl+bHpannvy3GHUNvijlevA05iAbj3j3902nZYHefICzws0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485334;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iPY8KYkgbjl3NXeiEgZfnxhCn0Uai6MP4HuGWul1jEc=;
	b=QTmpjr//Nyh5TPoP+liPj9zpcpYskjl7DO2tWMgCroB/z8D+88Rqfl2oJ/y6V1YLmvfE
	 hTOxXkeCtgJ+gbU4kr71oFl/tDPuKPdtF0y2vP4i950Xk9vMe2NShCSQL9h+g556uw0Qk
	 dv+mvOtl2xx0B1vPjufTuG3CI8EBlUPrk7VrH1/b4fktpB6vxf5gr4de6ZVJupDFQfA5a
	 eO9YBCVD4NvQYAgvrYug7WuyHflBix4XuRz6+bctxSDq6A0eMsIuHIkPKJ37RSIfmR1SO
	 3G97EzuMqeloxMODrspfI/cInuyX9p/2oijcYW75ZhTUJfo8gElownc1TZwUZOYsXRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=VMs+GolO;
	arc=none smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C585C606A321
	for <fio@vger.kernel.org>; Thu, 17 Dec 2026 05:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C585C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=VMs+GolO
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797485333; x=1829021333;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2oK/xOD6SGMbvmrzD9zxoUzG9V3O6k3fQMyKvtHSBIs=;
  b=VMs+GolOjQ1Xsx2XuNZktElNIVooPcblsZRcpnXTR330rNl+Kp4ZULp4
   0aBhiylTmDHr3BzVDYpUI4XdcitDpnXwF6yNVxRqZLzr8AA0VG+rfDIxx
   eda1Z8IA/iOFjL0ztu6XIDt4Ahr8wItcQtduLn9mNRYHF7SmCriGd2nur
   YpNBfu9hkgCP533mmZ57nJMYPl9OSZZem1xorYrFXyL7imW2gGMQ4jsSf
   H+lko+KPy6Z+PS7DxYV0YG8i7QgCwzQMB23aA4hpz9tnvyy53+t7OioGo
   FTkfkICoS1/P4Gq1cAm/IQ4FQUOh4zlCw0Ne54vSLPRUCEK1WUyR3qgyf
   g==;
X-CSE-ConnectionGUID: nA0tmutaQ6aDahNd4Hj+SQ==
X-CSE-MsgGUID: 08ibw7LISCCMsQDxYmKoDw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162572446"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 17 Dec 2026 13:28:53 +0800
X-CSE-ConnectionGUID: M0ia6OTBS4iJEaszh0cYJA==
X-CSE-MsgGUID: c+sERGGXS/upGehnfpUiVg==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 21:28:53 -0800
X-CSE-ConnectionGUID: CQ+gf4c4TyGFT0sESQv/2A==
X-CSE-MsgGUID: GQzsscR7T2WFpn+3tyWxoA==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 16 Dec 2026 21:28:53 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 1/8] blktrace: initialize merge cursors
Date: Thu, 17 Dec 2026 14:28:43 +0900
Message-ID: <20261217052850.2188586-2-shinichiro.kawasaki@wdc.com>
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

merge_blktrace_iologs() allocates the blktrace_cursor array with
malloc() and only initializes the fields 'scalar' and 'nr_iter'. This
leaves other fields uninitialized. However, read_trace() uses the
uninitialized fields 'iter' and 'length' to calculate timestamps. This
adds garbage offsets to the timestamps of each input blktrace file, and
results in a merged trace with meaningless timestamps. To avoid such
invalid timestamps, allocate the array with calloc() so that zero is set
to all cursor fields.

Fixes: 55bfd8c81c25 ("blktrace: add option to iterate over a trace multiple times")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index 1f2a9bc0..59f25741 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -745,8 +745,8 @@ static int write_trace(FILE *fp, struct blk_io_trace *t)
 int merge_blktrace_iologs(struct thread_data *td)
 {
 	int nr_logs = get_max_str_idx(td->o.read_iolog_file);
-	struct blktrace_cursor *bcs = malloc(sizeof(struct blktrace_cursor) *
-					     nr_logs);
+	struct blktrace_cursor *bcs = calloc(nr_logs,
+					     sizeof(struct blktrace_cursor));
 	struct blktrace_cursor *bc;
 	FILE *merge_fp;
 	char *str, *ptr, *name, *merge_buf = NULL;
-- 
2.56.0

