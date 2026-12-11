Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.143.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963934;
	b=NsTKwD/0VGQZvzKQ8mb1PjqkSZ9aA0ThrZBzBzTF08UlNNvTqJwvbeMcx/Kl1DCLyJyL
	 fNixR4RA5khHjyI9JBox/kH1S1re0jmdpf39hb1fuVovx+nZjhjOZ9Q+tRqsaXrNMBul6
	 JtEPmaB3ZzDfdgSEjSp3WVaFdhsyphIvOwoi8B5YNQBMB1IoLTy8+fVYFe2ZgKCDpbD3H
	 FD29QotVFYXjUv85pTvNbJuWUnGTC9oG6cGjm1Ap/LgD+hl/EOH3A+fTqWloxYDGRasG8
	 cIubPBDztzXJ8t44YIEFehI70OQtB5csD6j+nQdI5EJBUGrZk3zUfUnxHcbZ10ubDsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963934;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mb/PpdE2FJUcaGzrJwTCWwaPi8uKmKGAl+MSsRG7NKw=;
	b=Tslwvypi74J6ld5Ow8BJslO6lXzuu9gOCAohk0aG9KShNLgpLPwH7UCHEpYFsRoLNXBy
	 FonyuIM89j9bObc3rE6WWhKNAqBWMQ3inZDa9y5fJvGeSBczpSBVwxYHxOG/6JK6+wbeP
	 zpEYcS2csKKgO00kxeR6LYTI59TZY4QsuqgqEa+1Ep10s+FNj6z7D7Da7Y2rLsy3wMF8x
	 CXIQEXNBuK7EJi0oIF9TcWeH8uZ+RU9LRAIdbA/9dTt5PSLBGaC9Cw7WCN7iIwocRMugo
	 XjQBBDAeYX8AZk2TcRds/jxmNKB+TRND+A1/aWoz6ipKO1/+wcopcMJ6v0+S59lgDKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=LEexMxE1;
	arc=none smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD2C606A31A
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=LEexMxE1
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963934; x=1828499934;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=b1gIcilGJzRPOaJ+Ahe3FXJSx3D76nW+4Nfo2cpbFek=;
  b=LEexMxE12dhm0ZkwbzTrSdw33ZNxuogg2JV19U4P/ZUjJAbLhcOqpZ7r
   okCOCpXeyGQgm+y5HUUDnwypptiiFte6KghLNrkHaOxWcveylGIlq97uE
   CRw9T0yr4qCBZjEyeuWGx7ewGZrZpm6/a4/Fq/DCweAEpR5B0ZQ9IZsCu
   hmINSdDM492SOpWsEliNbGNV+Dqrf+aamIFMFkoetVhHw0uj+Snr8VLaw
   +8ykDpdWFCbOH0JofgYIsSeeQ1/nL5X9AhIeWkwxgJ4na8nNEpejgtls6
   0YLhSPqiqvnGC9X6RPkIEa2JFMwCEjtczfBnUatpllDx0KzQmeHQB1T5z
   w==;
X-CSE-ConnectionGUID: S85MJyh4QmKtmI8cVEjK/Q==
X-CSE-MsgGUID: lPJ7KqwOQxyrQNvJZAdqxg==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="164038882"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 11 Dec 2026 12:38:47 +0800
X-CSE-ConnectionGUID: kvAJTyqsRvybrM7+JCKvHA==
X-CSE-MsgGUID: vRpOcu5wScSXhWNUDCVXKA==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 20:38:47 -0800
X-CSE-ConnectionGUID: OC0ZiQkNTMWYSVMTIBDK7Q==
X-CSE-MsgGUID: hEDkBbClTGWrVUiD5SF1rA==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 10 Dec 2026 20:38:46 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH 0/9] blktrace: support version 2 traces
Date: Fri, 11 Dec 2026 13:38:36 +0900
Message-ID: <20261211043845.982773-1-shinichiro.kawasaki@wdc.com>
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

Linux kernel and blktrace tools introduced version 2 trace format to
expand the trace capability about year ago. The latest blkparse outputs
the trace files in version 2 format. However, fio I/O replay feature
still accepts the old version 1 only.

This series adds the version 2 format support. The changes in the fio
code is divided into 6 patches for ease of review, taking step by step
approach. Following 2 patches extend the blktrace_merge test set to cover
the version 2 format. The last patch modifies the documentation to note
the version 2 format support.

This series requires another series as the base [*].

[*] https://lore.kernel.org/fio/20261127064027.1909326-1-shinichiro.kawasaki@wdc.com/

Shin'ichiro Kawasaki (9):
  blktrace_api.h: add struct blk_io_trace2
  blktrace: read trace headers with a common helper
  blktrace: use struct blk_io_trace2 internally
  blktrace: check the magic and version of merged traces
  blktrace: support version 2 traces
  blktrace: write the merged trace in version 2 for version 2 inputs
  t/blktrace_merge: test version 2 traces
  t/blktrace_merge: test replay of a merged version 2 trace
  doc: describe blktrace version 2 support

 HOWTO.rst           |   7 +-
 blktrace.c          | 226 ++++++++++++++++++++++++++++++++------------
 blktrace.h          |   2 +-
 blktrace_api.h      |  16 ++++
 fio.1               |   7 +-
 t/blktrace_merge.py | 169 ++++++++++++++++++++++++++++-----
 6 files changed, 339 insertions(+), 88 deletions(-)

-- 
2.56.0

