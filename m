Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821209;
	b=Cept3gRdI1u0RipdE1Cf7N1nWRIPRktKuawSeMYSo4oxn/c2bK4DRsuBEvpXUBVyFl/r
	 iD1hs01qUn6kd6OywIzCBwlFW2W5nXt4NudPrW9RrFPhbCNcoLz8YDzfWLRmVhtzZFpOR
	 bRaQhTBVqzhL+TyRVgiT18jAv+tQMwjf0yIj9w/WTsSQ1/IfZ6YIEuSsBUBA0MvDesTpe
	 ButAvn7b5LZVtrs9PlTvVglDc5fDBAzKD4gbBN7NDMYiftU2UZI/yLHMVgu3pMw1jvoQV
	 RCntFCFM36ZTWHZtF/uUHdUnV8x4/YspFcoWPZIBIvRcU5AmETbSg1n5FooNcEHOuFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821209;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Subject:From:To:
	 User-Agent:Date:Message-Id;
	bh=pa4cDReO5v9ZoloJ4Ac56JseDKm+W4vzd00uTuVtvSo=;
	b=cklsYgHjVrWIxc9U3UffHQGp5MCqx9K7fx1sRf6QDkBqV6WlbTQgS/JkcRS4fWdZ7x0X
	 xu+DD5QPVlJ7IwlgW1A/Y/YUi12Y0AfHATiVwzOrGGqMDbl+U4xn8hPBvAovj2gLjAwOF
	 AYWOF/awDaXUVbvhhCthnM/VsbCA4lLuu4XDnn8On5+8yQBlD4n6OPcbOd0Poowv1bzHt
	 i96O8EIlmq6H3xNPOJXK+f3jZkeV5O4ujBMlxZWhW0ml/V8MMSc5qAUUIGLg3fcLFpf7B
	 fajf2QBg3K4RzbAp3UgGaAp9pLdDBa5X9QzJNHHvjOvC/appxo+O8CyL3EyRVfOS0cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.dk;
	spf=fail smtp.mailfrom=kernel.dk;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=qnk4ySkU;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D588606A32D
	for <fio@vger.kernel.org>; Wed,  9 Dec 2026 13:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D588606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=qnk4ySkU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Message-Id:Date:To:From:Subject:Sender:
	Reply-To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=pa4cDReO5v9ZoloJ4Ac56JseDKm+W4vzd00uTuVtvSo=; b=qnk4ySkUSXlab+WuaQ9h3/dnzR
	OvGmJphTsX0OCcrM5JY3hb19yAgKb/c/QMke58cmGKPlv8PIudf3uL5NMomK788A79WyiiJynmIbX
	B2bM3uZAam2xHdPUEewpDZBnaLzTjVe0VjGI+ifsqFjZDoHpqSvDOreoVXPMVIAVyowIJ0JBfCtfQ
	01K4OT1wBo07BvCKvZoZfWrYO+9vEcotSq0xph7JwQOPly2JwNJvagC9BBrh/PC6OEx419fiGjZOs
	dNRzY/N3iD0zvE6LoWxwiBc0uBuBQLgNUyR9qtAh9XlFNJ9nwCzPZxEpS3yJ/3XCnM8Xt7Kzn9u9q
	3+1oos0Q==;
Received: from [96.43.243.2] (helo=kernel.dk)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHHA-00000006kGU-1cFm
	for fio@vger.kernel.org;
	Wed, 09 Dec 2026 13:00:04 +0000
Received: by kernel.dk (Postfix, from userid 1000)
	id 3005D1BC0142; Wed,  9 Dec 2026 06:00:02 -0700 (MST)
Subject: Recent changes (master)
From: Jens Axboe <axboe@kernel.dk>
To: <fio@vger.kernel.org>
User-Agent: mail (GNU Mailutils 3.17)
Date: Wed,  9 Dec 2026 06:00:02 -0700
Message-Id: <20261209130002.3005D1BC0142@kernel.dk>
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list

The following changes since commit 0d4c8f40d19f2cc761c0074e94b7515b01852984:

  ci: add a make style check for pull requests (2026-12-07 11:59:11 -0500)

are available in the Git repository at:

  git://git.kernel.dk/fio.git master

for you to fetch changes up to c29f6ede5b4bd9055db91ce313bb3877ce7c5df4:

  Merge branch 'fix/getevents-error' of https://github.com/calebsander/fio (2026-12-08 10:40:08 -0500)

----------------------------------------------------------------
Caleb Sander Mateos (1):
      ioengines: fix ->getevents() error logging

Vincent Fu (1):
      Merge branch 'fix/getevents-error' of https://github.com/calebsander/fio

 ioengines.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

---

Diff of recent changes:

diff --git a/ioengines.c b/ioengines.c
index b0b18d34..35a070ad 100644
--- a/ioengines.c
+++ b/ioengines.c
@@ -324,7 +324,7 @@ out:
 		td->io_u_in_flight -= r;
 		io_u_mark_complete(td, r);
 	} else
-		td_verror(td, r, "get_events");
+		td_verror(td, -r, "get_events");
 
 	dprint(FD_IO, "getevents: %d\n", r);
 	return r;
