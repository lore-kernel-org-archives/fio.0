Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963936;
	b=xqegrDsl1Io9SeUHcT6AQDsC904Fe1gJiOqorOf4j9GJgL9MkKGxRDkDrQx4dn80PCVD
	 pBZur+Or0v89vg16lp0/J/MNn1dNHS+j7mnnvuh/HUNhKWH+YIdpqBmbzKZpRDhnD6lEq
	 XOFWGjAHXdk9uOzmf1NFxK4sei1F6mMeQ/gBU6YXL++p7oGXYRdTBMSVrQDD+CWTZhn+o
	 0XaYxzNyS5rpRcxf4aL4Twg+K9MhXeZql3dhkYDr/7zeQSticc7D541zhNjO5Y/+PIXHr
	 HKpWF7PwTlu9UQBz9/Ljfie5ydpMOQwelb/voC7UxhRpgY/uC96JqF222YdphxWxO0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963936;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XOCbMK1m0pXQ9KlO9r+yQyncsKFtbxLBJUrQbPiOUB8=;
	b=qBo7qnAZ2IkbdioEBTQCrxL36Prt/QKGAbjY2ePLPFCudBDrhBgsmC/SjpnOXLl4HN/Y
	 29peP7G2snU+JL13yYDd9+sm5PKIGpdtyKVVZ04/QX/lpxERPzBscEq7+blO6A4lf340q
	 dAK5P8RaRnYQNKEdPGy2+HSK3JwumbxQRbqxdeC/+r0k3jb8ljOYhb9tqQR8OF+tkv+t4
	 PPi/uojRhVhLCEO93Jo//mZ9Q5ju7V0cybU0rskdOnQ39QvBVGxsf3NavwMh1t3WfOqHm
	 FOeu4QHLAtVuq1ObQPGdUHGsG1UQmSuRwQV13JgVPyZhkBynzRJMFluLhy3tSklR7NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=pq3vMfoc;
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6417D606A33A
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6417D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=pq3vMfoc
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963936; x=1828499936;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Kp4CbNQwZTkgxaGu+1HOOK7+yoHOnG5gQoJVv+HEJKM=;
  b=pq3vMfocDJPF4mckLtY8zHy4LHqb2O9YXJGKH3QwP9b4M1+FZrFNjPWD
   JxJoc2ojUpp1znPMvCoTJ8hE+86esIjaoJDzyUh927/gCy6PbIDDVqv9F
   oq5uokAwMlb8Qt1ZUGWHgRoAUV0gzIhBMbMU9SeBZ2DxEneMUPSgSmXZF
   w7Nv+sQG2w9iZYxvwR+A4yYvzhLvXcR41eQ/kbuKXAmrnWYwk0wjtVQWl
   eCpEr8RoBHDrs0kdKOY7SHVIsRqLbVEV3bA86Ynat9Eb25m5oGrgWCK/R
   Wo+w5u1lMpw0Y/xi7WLxR07lD+8w9ATchju2u7NDmiDoYtPfvdFJlJ1DC
   w==;
X-CSE-ConnectionGUID: fFKJCoZeTcmp8vO8YbprbQ==
X-CSE-MsgGUID: x1nKW15KRxep0oQpu8l6kg==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038894"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:55 +0800
X-CSE-ConnectionGUID: 4gCczST8SVmHI54SRTFxiA==
X-CSE-MsgGUID: gAhcUpKOTdS2FREWbyVwwg==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:55 -0800
X-CSE-ConnectionGUID: kT4YgdSFRBKKOvEtW3k/eA==
X-CSE-MsgGUID: 0ycuBx2rR2qeZESeMid+Bg==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:54 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 6/9] blktrace: write the merged trace in version 2 for version 2 inputs
Date: Fri, 11 Dec 2026 13:38:42 +0900
Message-ID: <20261211043845.982773-7-shinichiro.kawasaki@wdc.com>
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

Currently, fio always writes the merged trace in version 1 format. When
an input is a version 2 trace, the information that only version 2 can
carry, such as the upper 32 bits of the action, is then lost in the
merged trace.

Write the merged trace in version 2 when any of the inputs that have
queue events is a version 2 trace. Copy the whole version 2 trace,
including the padding, so that fields added in the padding by later
versions of the format are kept. When all inputs are version 1 traces,
the merged trace is written in version 1 as before.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index 233b43ad..93663d82 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -831,10 +831,19 @@ read_skip:
 	return ret;
 }
 
-static int write_trace(FILE *fp, struct blk_io_trace2 *t2)
+static int write_trace(FILE *fp, struct blk_io_trace2 *t2, bool version2)
 {
 	struct blk_io_trace t;
 
+	if (version2) {
+		struct blk_io_trace2 t2v = *t2;
+
+		t2v.magic = BLK_IO_TRACE_MAGIC | BLK_IO_TRACE2_VERSION;
+		/* pdu is not used so just write out only the io trace */
+		t2v.pdu_len = 0;
+		return fwrite(&t2v, sizeof(t2v), 1, fp);
+	}
+
 	trace2_to_trace(t2, &t);
 	/* pdu is not used so just write out only the io trace */
 	t.pdu_len = 0;
@@ -848,6 +857,7 @@ int merge_blktrace_iologs(struct thread_data *td)
 	struct blktrace_cursor *bc;
 	FILE *merge_fp;
 	char *str, *ptr, *name, *merge_buf = NULL;
+	bool version2 = false;
 	int i, ret;
 
 	if (!td->o.read_iolog_file) {
@@ -926,6 +936,11 @@ int merge_blktrace_iologs(struct thread_data *td)
 	}
 	free(str);
 
+	/* write the merged trace in version 2 if any input is version 2 */
+	for (i = 0; i < nr_logs; i++)
+		if ((bcs[i].t.magic & 0xff) == BLK_IO_TRACE2_VERSION)
+			version2 = true;
+
 	/* merge files */
 	while (nr_logs) {
 		i = find_earliest_io(bcs, nr_logs);
@@ -937,7 +952,7 @@ int merge_blktrace_iologs(struct thread_data *td)
 			goto err_file;
 		}
 
-		ret = write_trace(merge_fp, &bc->t);
+		ret = write_trace(merge_fp, &bc->t, version2);
 		ret = read_trace(td, bc);
 		if (ret < 0)
 			goto err_file;
-- 
2.56.0

