Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485333;
	b=qdgk+qI4ElyIwv5/m7oI8J1he9uBZrXf1c++a6gdbycasPpSUqLe3CiazlcF+VqqLkqz
	 XOFo4+Wr1LNGcG2ThPWyFix9pvWHyUiHpzAmBPmgEdiCagcO9blmi4kktmO4KwWCfsihZ
	 X9D6tb00K0e1tUv50cABk3NK4rdxeW8JkzWI8DbIQQjd4zOTixxnziiXIJQwANUqII4jL
	 tOFN71qyxVh3FHtYXnQrcVdEaVPZTcOv010ycHAfxs6dcF1B7/4SljYL/+GkWTU9IYu4G
	 1kWvZdUIYk3mTc39nkkb6miDF3H7rVzH39fKCpIop9LolpuEhjE7+QUMNZLqq1Y1Iyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485333;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6amJmypL4PdZFi9AOrbnz7xCKSy5eZBV4eaCBxrkeuQ=;
	b=aIorIEkCoTlnwn9KXtz5Qi9L8NeMttmeHCmSgkXNNHJGNsZYspJ+gBxNokEipr3tYj4m
	 2/a8+iZiYQIPE8rRHI9m8AScvXWUitUQ8/D+9vXvDWiO5HynSju+4r3uJc+3OZjdIH/Hu
	 acDD/4kEHaWvPEjdwLvQIXP1rhWAKIQtxtGNDtyPzeEPy+t1Z0/KYdltXp11ru87WzCW9
	 oAhTR3DkOqYNkuZmQMe8ol5xpFG6CZSmKl17lxvszzHHLmeY7udFLEg7YiuCza7+Mw590
	 AP1Y1q0ihPeQwwK70l/CUDPr8+q1x1TtdimHWtit7nMvdQDx6vv/UmNXTA6n3/uB/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ZTDmWjAB;
	arc=none smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDD6606A31D
	for <fio@vger.kernel.org>; Thu, 17 Dec 2026 05:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BDD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ZTDmWjAB
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797485332; x=1829021332;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=jzPIHT8x6Kabj3UNCC4yjGnKHRG+LPi9IK+PlJmgMHM=;
  b=ZTDmWjABpBP4zDzOSGG3710bxA1L1R6SEr2vKX39uLGT+wpn0fWviSxg
   DnAeoKuf7P1QTYNfdx+0nJYzapnkPfrS5cBqsdFNAptxCBj5mI5QUcjc6
   WTQmyC/uB1R6SCGl0FbjeAWB0B3WxuCEsanJW/7Ke8wQ/Pu6BkUWh/fJi
   eGeh+TnCCKmkTgZ1Nq91ZxNHxsHvoJ204L7/yIGaBcwjPFWkXhtMpwSdI
   bUzEPqeDqeL9z0W07o8EgvcI2rwdL3fSK2TAd3zc8CV7hfic5Uya2rYIn
   ecSLEzzqdByypJz0xdFXZJ5aMmYm3gITeIGOsR+nkt8QJ+dYOjslPcroF
   A==;
X-CSE-ConnectionGUID: 7uazTVCLTf+CGaeDl0fzTg==
X-CSE-MsgGUID: kPQj6LaRTAu9/nkTql9P6Q==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162572445"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 17 Dec 2026 13:28:52 +0800
X-CSE-ConnectionGUID: WaTeWIJ3QtuQ0Pdz8icn6w==
X-CSE-MsgGUID: JXBirKEyQr+wJz75Zj5VNg==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 21:28:52 -0800
X-CSE-ConnectionGUID: XrjLKinCQ6WO4S0IHcTDbA==
X-CSE-MsgGUID: F5nhYjixSEScvkxDLCyjCA==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 16 Dec 2026 21:28:52 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 0/8] blktrace: fix merge_blktrace_file bugs
Date: Thu, 17 Dec 2026 14:28:42 +0900
Message-ID: <20261217052850.2188586-1-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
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

When the read_iolog option is specified, fio can replay I/O workloads
using blktrace files recorded on Linux. When the merge_blktrace_file
option is also specified, fio merges multiple blktrace files into a
single file used for the I/O replay. However, this merge feature has six
bugs, and this series addresses them. Each of the first six patches
fixes one of the bugs. The last two patches add a test script to confirm
the fixes.

The bugs were found while I was looking into the fio code to support
the new blktrace data structure 'blk_io_trace2'. This series is a
preparation for the blk_io_trace2 support work.

Changes from v1:
* 5th patch: improved commit message per review comments
* 6th patch: error out if an input blktrace file has a partial record
* 8th patch: modified test case 5 condition to match the 6th patch change
* Applied Reviewed-by tags
* Link to v1: https://lore.kernel.org/fio/20261127064027.1909326-1-shinichiro.kawasaki@wdc.com/

Shin'ichiro Kawasaki (8):
  blktrace: initialize merge cursors
  blktrace: fix merge_blktrace_iologs() return value check
  blktrace: fix trace rewind for the merge_blktrace_iters option
  blktrace: use unscaled trace length for merge_blktrace_iters
  blktrace: fail merge_blktrace_file without read_iolog
  blktrace: fail on a partial trace at the end of an input file
  t/blktrace_merge: add a test for merging blktrace files
  t/blktrace_merge: add tests for the merge fixes

 blktrace.c          |  54 ++++---
 blktrace.h          |   2 +-
 init.c              |   2 +-
 t/blktrace_merge.py | 334 ++++++++++++++++++++++++++++++++++++++++++++
 t/run-fio-tests.py  |   8 ++
 5 files changed, 382 insertions(+), 18 deletions(-)
 create mode 100755 t/blktrace_merge.py

-- 
2.56.0

