Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177607;
	b=DCtlOX9pBs/ZSZbGzS6Ix+Hk6TxH4S3xew7RwcQIBp4wS6JJMBUxi4l6CzgVH4K2VC6B
	 YhX6zBilOsTmgbbCQtfF9UaD3z47Hrju4ZBjtGYHNJ2QO3kK9U76gVXcd5RGVVa1ThKBu
	 XGi16o5bQfNusY9ftgBKubATFVR/yMR80+CSjUfcsVqPNL2ggLA65DTzVTxneogSVgekp
	 cc6HLOGnChT0t+0l+7OwW0dcJ89+f1CSdUh3FloIat+hSfgQo5oVAvG77JXnzPT1LZFKW
	 qzPvTlPyo1mSn4JMUm8ta0Kra0zUWvAI44fgTWMW4rSD0dJMkIMbxWqdYr5Cqu6AN2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177607;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D3d8iBv3zPkNg7HlAm91c0friWsUO0NHZNCeKXI8w8Q=;
	b=5Naua0Z6f6d70V+1VJQ9NYG78xz3Ugy6hgh4tdGuh9dOIEF/tLLUkoJYBeY8a5FUcMxa
	 BTqkF3TQBkiWqZXDc7XkBI4//Xb+Pak8adM/vlEBbgD5h0MUZaKcrEpPlI64j0Ulkinpu
	 5VuDq5cYbHB6eGzFJ1dlHo8OhopkyMFHgVWVvlpWAGKj6b3W4HxkvvGTnDIMge3r9DIvO
	 2RdlzyX0Tr7bCyLfs9gMNA1WWZsjRCKou9z+mwQrZwJh7NuHm8HsSAERvrKsDE01rhMwS
	 9mQASb8aii9PdifGQ55mzNNCD9WDh4LCzmWqIkYHFgqb+CCFYt4KT1bBnf7Rz4Mt34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VP8HAf7N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC0A606A31A
	for <fio@vger.kernel.org>; Wed,  2 Dec 2026 02:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VP8HAf7N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3B5D1F000C1;
	Wed,  2 Dec 2026 02:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796177607;
	bh=D3d8iBv3zPkNg7HlAm91c0friWsUO0NHZNCeKXI8w8Q=;
	h=From:To:Subject:Date;
	b=VP8HAf7NUyhIEvW1bbqHSUBHN4WaMqeYVJ/VZ5Zo3/wm/4sJgTnFJZGfncTHK+1xc
	 kuuNiTI9Vw19ZrlMYMNgN/IM0ic87zYjmcKw0NBbXETzZCR7AehqDy/LRxX/bHNgW2
	 WAeGkSf118TczMmyrrOZ0k1HcJ96t+UWIxLHqBcgtw4Q273xI4QNv0VNeQm84Gn+3a
	 drRgVTT6OCcjyh/YLE3kaGpClPDqdwDhrM1YQH08GEz/Cc1m0XX5l2dLAnMeGiOk7S
	 NmrPehY1CcjeRj33uIESHeLl+Xbcn1k0AKESp07w/eq+EajlsuPanZ7IoIhjTV51G2
	 5CPlyyNLvg0LQ==
From: Damien Le Moal <dlemoal@kernel.org>
To: fio@vger.kernel.org,
	Vincent Fu <vincentfu@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/3] Cleanup and fix iolog replay
Date: Wed,  2 Dec 2026 11:13:21 +0900
Message-ID: <20261202021324.419440-1-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Jens, Vincent,

The first patch is a small cleanup of read_iolog().  The second patch
avoids potential int overflow while calculating the number of iolog items
to read.  The final patch fixes an issue with replaying low-IOPS iologs
leading to workloads prematurely ending before an iolog file is fully
replayed.

Changes from v1:
 - Added patch 2
 - Corrected typos in patch 3 commit message

Damien Le Moal (3):
  iolog: refactor read_iolog()
  iolog: avoid potential overflows in iolog_items_to_fetch()
  iolog: fix iolog_items_to_fetch()

 iolog.c | 44 +++++++++++++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 17 deletions(-)

-- 
2.56.1

