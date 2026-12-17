Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485338;
	b=iaJSRJCQI/nnyzX11o36foIye1mL+9hGf78qJLih0DKSImv+7Itnby2IOvTXcUJh3PLy
	 2wYH6uCS0hrySWVF7pSnWV7+6TBMwh52dCfcKn0kgIqPiIqnYjtdSsg+y1//zfyhU42hU
	 /Cd/TEN5PIBkGiG678ZYaJ5t5w/wHWzHPiWoTiFRcrogyaigeNjiu5FbTuLlt+mZJU1vO
	 kLxwcNs/AfcAEsfv/BJijlfSzmrYvjJXgkwaMHrF82vlA+KqS6N6QOVMKeT3gubxeM+2K
	 A8anLRED/HWwcwFfLstfPv2QSlxTyZXUgWyWf3nVmKMvQm9vZWdnQX2r3TUqPIrI5Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485338;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fKkJ6uZtGsbNnkUL7Oe1uDT6eaVvJsA95RSdHHkQHCk=;
	b=UaFTJfj7h6Z9IevZk8omL1AggnSZ6bK30z82I8LhVilykmc/dNoPuy2+AvOLGeZ/1CsS
	 d/aCLJ5n35RTCzOoD5i0EJSQMyb/AylXN2afCzCIcxX4NqMX590ciGCnsVP2DqevNF4d+
	 eXLrTADj/SP5CzU2y5yVmVheprkUOhRXtgRR6TSPpAv1M6dfwwkbz5ocT3uT9J1JuPqtR
	 IUN3WJbBRl3X+3l0J38dn4GboeCkovyDWFozrunUhci25NAJSfWfuE9K9+DzckOGVn1Cf
	 myEOACajKgQUN3xNAwKraFGjS2bh3igsrWj7e10/rL+18CPbfQs+k09dKmwC9TASvXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="Odo/Y4N2";
	arc=none smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA43606A69F
	for <fio@vger.kernel.org>; Thu, 17 Dec 2026 05:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA43606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Odo/Y4N2
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797485337; x=1829021337;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ga+rlxwopFuQkoZLKFggTOTvdKDB/ccfuPCm616M8wg=;
  b=Odo/Y4N2kXWCN/cnAIclV0SjugvaJnMHKKjPRiutCgRkkHw5LmInzI/W
   4MnsmBi3DreWRhtkhyM8AdCevhEeFXrNMDtEueAopkaTptoFrFMzRpmmr
   80P1oFEMKutV1ruMmixTZNFVUB0Qt4gdSbRmjf+qBcz8Q4ieD6HGmNoY5
   OV3BsQoiLQQU0fNyvA4v6RGstQgWmHsBkESflktQpmflOZ9L5wIo01m3m
   eCALFdA12x/LB826bwq24RYzR8N8scwzabkwmI1MdCp1zluBpqYdDME78
   9v4zZN/8giY4p2kOiOF+0H+IM4Nx5dOC5F55+hwMA+kUhfg20pFbBBjB4
   w==;
X-CSE-ConnectionGUID: BeU/UvPdQtCTllDP285UGQ==
X-CSE-MsgGUID: c7GN92XCQL2fELxk5lqnvg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162572458"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 17 Dec 2026 13:28:57 +0800
X-CSE-ConnectionGUID: cv7fDG/CQXOnv6ccVeih1g==
X-CSE-MsgGUID: jd4LoU5OQHmaAEurGNTXpw==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 21:28:57 -0800
X-CSE-ConnectionGUID: WzequG1QSbysyb71KLGnKQ==
X-CSE-MsgGUID: 9s5isjIqRmqTbZpJTWPQfA==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 16 Dec 2026 21:28:57 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 4/8] blktrace: use unscaled trace length for merge_blktrace_iters
Date: Thu, 17 Dec 2026 14:28:46 +0900
Message-ID: <20261217052850.2188586-5-shinichiro.kawasaki@wdc.com>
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

When fio merges multiple blktrace files with the options
merge_blktrace_iters and merge_blktrace_scalars, read_trace() offsets
each record of a repeated trace by the length of the trace, and then
applies the scale:

   t->time = (t->time + bc->iter * bc->length) * bc->scalar / 100;

The length is taken from bc->t at end of file, which holds the last
record of the file. read_trace() does the scaling work only for the
timestamps of the queue events it returns, and skips other events before
scaling them.

If the blktrace file to be scaled and iterated ends with a completion
event, as blkparse output usually does, the length is unscaled and
correct. However, if the file ends with a queue event, its timestamp has
already been scaled at the first iteration, and the scale is applied
twice at the second iteration. The timestamps of the second and
following iterations will have wrong values, and I/Os will be replayed
at unexpected timings.

To not have the wrong timestamps, record the unscaled timestamp of each
record during the first iteration before the record is skipped or
scaled. For that purpose, check bc->iter which has zero value at the
first iteration. Also, ignore notify records, which may carry absolute
timestamps.

Fixes: 55bfd8c81c25 ("blktrace: add option to iterate over a trace multiple times")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index 6339382f..c6e41c5e 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -702,8 +702,6 @@ read_skip:
 		td_verror(td, errno, "read blktrace file");
 		return -1;
 	} else if (feof(bc->f)) {
-		if (!bc->length)
-			bc->length = bc->t.time;
 		if (++bc->iter < bc->nr_iter) {
 			if (fseek(bc->f, 0, SEEK_SET) < 0) {
 				td_verror(td, errno, "blktrace rewind");
@@ -720,6 +718,9 @@ read_skip:
 	if (bc->swap)
 		byteswap_trace(t);
 
+	if (!bc->iter && !(t->action & BLK_TC_ACT(BLK_TC_NOTIFY)))
+		bc->length = t->time;
+
 	/* skip over actions that fio does not care about */
 	if ((t->action & 0xffff) != __BLK_TA_QUEUE ||
 	    t_get_ddir(t) == DDIR_INVAL) {
-- 
2.56.0

