Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485336;
	b=pPpS9jMnfEl+L+pTr3vfTuiRhL/GfdbHVJ80QB4OtYYshH0/dAtve28NL6zrXE5CEQFq
	 Vi58miMdv/Kkq0D3wTzwqJbwUpntzmwAfpVR5I+cO8FiZM6dICCcwE4BlOvP8DVeB/IfN
	 eYTZKFS/rMF4BlywSKW7fSVtZtG6TUR5bTN4lJZwD+RVdVdmgIELLhYgOnthCb/F7M28H
	 gY+T2MP1SjTDDBKknko9li9LFNW/QWc9Kndt30FlCQFiZd7aAO9Li6SW0nV2iTqWwYNMV
	 Zl8JWnv2i2J3RqG1NWW0uA++PucqasdTuYiy4/imB4J+kdX0O25mTVlcZrlP2FJ0yTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485336;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fa6kgfUKlQ00VmUkiqvZLhPBi6rUnfcVUDy81hfG7lg=;
	b=OnFLRulEBarG8+t1IwOVZc+0zR9tvlU9D2/oGHaVAOROOA1+6I/IsDg8ZP0gNXcCrDGm
	 2Vq+UhXXpzlO2assZIQNxFLSAncjLRTF2MoHc4A90aSqfuimJSkL7wtOOWNrp1fEsSjyB
	 YC3t1FmsOXKOeigaPg4rhZBQ8qJWe2qSY/KaF7X6FVrBpVjdPPiTG3FO0YrLATOca1/7J
	 IAOMNHOroCdbTdOsFiTUVMQcX2jeD0u1w0JaSWDbCU3G6fcmzKyH14FIGm2Z177jUjgQE
	 ZBreYP8IFucZy71Gy/BAWl+SVXrRfBnMexeg/RZ658TPAmeoOsD//CcSDhwzVs9KwYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=NtBYFJjL;
	arc=none smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4B7606A333
	for <fio@vger.kernel.org>; Thu, 17 Dec 2026 05:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4B7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=NtBYFJjL
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797485336; x=1829021336;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VX7k/+yzFwVIkHYaP7Canog/UbM1QYrz3W5CRSGY2YU=;
  b=NtBYFJjLQb4Ni2ReoVje5WCP98zG6Q3trlhNb9rq5ncGASzm2Ds7zGnT
   R+uT5qPkRyX+2gt7VW+/UzIMeXaadFoO6fg+WB0T+fJTtMASyzlKcuZAB
   u0PZ9QKAwBCmDU3Au4FIw6dJWlWHVM8bNvYEY3tyKnqNFxMERJWqqrDQ/
   sjjnmqCehewHqNkrhcGuoo5foQv+SYyiHBenNCTcVlzeiwNoFwiQe5kE4
   FoM4IeoH+l1JDCj92RDebL1q/299UMpvzgGViMuhATO8mrjHhM5y1HVUU
   TUdd8uL2+fKL9VcYslwzDfwQ7xZrhC6BSJ9rkdku9842nSERFnJlYCv3G
   Q==;
X-CSE-ConnectionGUID: DLptY4M/TDS6BvX94meeTA==
X-CSE-MsgGUID: 0k7AXxgaRoqmEeWUog02kA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162572451"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 17 Dec 2026 13:28:56 +0800
X-CSE-ConnectionGUID: S8VATjXrRwKdL2+PDgD5Jg==
X-CSE-MsgGUID: dixwBxKhQJ+Y0T47jHvqzw==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 21:28:56 -0800
X-CSE-ConnectionGUID: 78cuhMCvRyOMGU8ZgLDhrA==
X-CSE-MsgGUID: HqwYeUJIR3q9JXN0Md8Ntw==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 16 Dec 2026 21:28:55 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 3/8] blktrace: fix trace rewind for the merge_blktrace_iters option
Date: Thu, 17 Dec 2026 14:28:45 +0900
Message-ID: <20261217052850.2188586-4-shinichiro.kawasaki@wdc.com>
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

When fio merges blktrace files with the option merge_blktrace_iters, fio
rewinds the file position indicator of the blktrace files using fseek().
When merge_finish_file() does this rewind, it does not read the next
record. Then the cursor still holds the last record that read_trace()
read, which is the last record of the file. This last record is written
to the merged trace. If the last record is not a queue event, it is not
replayed as an I/O. However, read_blktrace() uses completion events to
probe the queue depth, which is used when the iodepth option is not set.
Then the additional completion event can change the queue depth of the
replay. If the last record is a queue event, the event is written to the
merged trace twice. When fio replays with this merged blktrace, it
replays the unexpected additional I/O.

To not write the extra record, move the rewind into read_trace() from
merge_finish_file(). read_trace() now returns zero only after the last
iteration is done, so merge_finish_file() only needs to close the input.

Fixes: 55bfd8c81c25 ("blktrace: add option to iterate over a trace multiple times")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 blktrace.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/blktrace.c b/blktrace.c
index 1edebc8f..6339382f 100644
--- a/blktrace.c
+++ b/blktrace.c
@@ -681,12 +681,6 @@ static int find_earliest_io(struct blktrace_cursor *bcs, int nr_logs)
 
 static void merge_finish_file(struct blktrace_cursor *bcs, int i, int *nr_logs)
 {
-	bcs[i].iter++;
-	if (bcs[i].iter < bcs[i].nr_iter) {
-		fseek(bcs[i].f, 0, SEEK_SET);
-		return;
-	}
-
 	*nr_logs -= 1;
 
 	/* close file */
@@ -710,6 +704,13 @@ read_skip:
 	} else if (feof(bc->f)) {
 		if (!bc->length)
 			bc->length = bc->t.time;
+		if (++bc->iter < bc->nr_iter) {
+			if (fseek(bc->f, 0, SEEK_SET) < 0) {
+				td_verror(td, errno, "blktrace rewind");
+				return -1;
+			}
+			goto read_skip;
+		}
 		return ret;
 	} else if (ret < (int) sizeof(*t)) {
 		log_err("fio: iolog short read\n");
-- 
2.56.0

