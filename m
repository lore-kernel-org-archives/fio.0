Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485340;
	b=1N3YK6gLmzfUm3Zr8iXM6DhRCU9PPKm29lETl0C7jvX6EflXXaUVFUzwIt14DNv6Jj2d
	 IBA5jOE7m7XnrS72/TBDIRUHYIr4pkjZ6UCBcz3LYlwTdY1LHLxOijg+igabF4wNU2Fir
	 FQA82GPKhrWbNZs25vZlOQCMkct/fUXayu2alyoONK9w3/msuK0rFOjxcO04XY3nCzNFu
	 8qDoYDI5VoYagn4LrzOXq6ksew7ML3rn9FF3474P24LfZOGTim8ofaHRnY3XS9WPGBTw2
	 IBifKBZfGttnNQUDC3jfCTZnCWlU5q+XM8A/31U/joCyK0KuOtXDVRudNrbP7068A/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485340;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NWRJqH2KhofBgEZFiTYZ1ONEDkFtXPlqNwrX0h3okzQ=;
	b=Tutliwoe22DBD0QD29B/Z0ryVsTI2J1Ep4prhE0UvVMUvHV2xRjEvL0Xk2kbmMkVY0qF
	 Bk/H5LhYS1gNWMjAY/rp1NEAJ9IyeAnferXgA5RcjvILHSf7c+KAf5/sgx+NA5a/F1CHT
	 rfhtOO+alYDgzLULQdJjGGnsNx40dEjX39ezWJ+lqheqJG4nv/tIpNQSgRzgETT86LwMw
	 4qZ78ImCQpMlLSBM3/+Blb9/qFgc/JICsjSmGEh0VY3eDHr+dyXEzV03vVQikE/yFaoIj
	 7eeJvA46v2tNrU3F9LUsX7Z+EPdbCCfUhAbQ7EoigvYGKNPaevzsD3/Xn4hKTMiluDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=YnfhBKch;
	arc=none smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37042606A681
	for <fio@vger.kernel.org>; Thu, 17 Dec 2026 05:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37042606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=YnfhBKch
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797485340; x=1829021340;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wGV1M4QVCWeJ5fyxQDAyozI1Wo4A3aTzIzPP1TFuYgk=;
  b=YnfhBKch1FvQkOC/TMWKdO+C9yb6G5zm+UVTYfxYm2yPB5FWIh394gBb
   XZ66JEah6NRugVHbxccdHiGi49sCzgwc+GFBI8Mbv1CRlfY7MVlX0Kz4N
   IopbEEfkeuxDFsQ3IwpCF3pvpOG6aayuGQG9LtMfgqi3SYtVRjuX33F9Z
   Q28YJWQ1rEVfonvgcci42zhjAKe6uyIrsCkmX+JCt15Gdkn4ksyiRK3ci
   Ch22p/kgwS2Cca5D/6IvSQQj/WZ+Oxfu4hIxEP0JBAT6ZQ0UtkyxzQpkt
   25QmU7bFqHgP7y+hjvUsIHbqkllFRiCKHHGPL5H3rB/Iy47MSM5WSzexP
   Q==;
X-CSE-ConnectionGUID: VZtewvubSTS5Lbg59pSTKw==
X-CSE-MsgGUID: rX1wy/x7Sz2OBqCLpWiR9w==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162572463"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 17 Dec 2026 13:28:59 +0800
X-CSE-ConnectionGUID: x63kHTjRRY6ptYmgnAjjWg==
X-CSE-MsgGUID: FOhLD95GTv2KwtTjgNZxMw==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 21:29:00 -0800
X-CSE-ConnectionGUID: VXttCXDdR56DoUaT9vxijg==
X-CSE-MsgGUID: sZu64VM4QPmaCoLBWr5NcQ==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 16 Dec 2026 21:28:59 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 6/8] blktrace: fail on a partial trace at the end of an input file
Date: Thu, 17 Dec 2026 14:28:48 +0900
Message-ID: <20261217052850.2188586-7-shinichiro.kawasaki@wdc.com>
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

When a blktrace file passed to merge_blktrace_file ends with a partial
trace, fread() in read_trace() reads only a part of the trace, and
returns the number of bytes read. read_trace() checks the number of
bytes to see if the read was partial or not. However, this check was
placed after the end of file check, so it was never reached. Instead,
the end of file check returns the number of bytes read, and the merge
writes the partial trace to the merged trace. When fio replays the
merged trace, the partial, broken trace causes an unexpected I/O.

To avoid the broken trace, move the check of the number of bytes read
before the end of file check. This makes fio fail with an error message
for a partial trace. Also add an assert check to ensure that the number
of bytes read is the expected size and neither partial nor zero.

Fixes: 5ab088aa50ae ("blktrace.c: Use file stream interface instead of fifo")
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index 00008d16..29acc926 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -701,6 +701,9 @@ read_skip:
 	if (ferror(bc->f)) {
 		td_verror(td, errno, "read blktrace file");
 		return -1;
+	} else if (ret && ret < (int) sizeof(*t)) {
+		log_err("fio: iolog short read\n");
+		return -1;
 	} else if (feof(bc->f)) {
 		if (++bc->iter < bc->nr_iter) {
 			if (fseek(bc->f, 0, SEEK_SET) < 0) {
@@ -710,11 +713,10 @@ read_skip:
 			goto read_skip;
 		}
 		return ret;
-	} else if (ret < (int) sizeof(*t)) {
-		log_err("fio: iolog short read\n");
-		return -1;
 	}
 
+	assert(ret == sizeof(*t));
+
 	if (bc->swap)
 		byteswap_trace(t);
 
-- 
2.56.0

