Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177609;
	b=gQ32debcMCwhugTZnXCiW8tForeG5qeZmxQKqiy85kl5eovUOdU6zXGzMrOF226gbX9A
	 DyyNXNUQkBM+0gEW3VVxHjq0EMwwTp0aOayIPKIcrPHZn8CKQLg9KeBzoV/j6sW5CGJxi
	 Bkjf/CKgE3j5mW4+S0NWyKJtuYePQoRWP87rP6H6rNIL+3giHdJwwpJhvZwGi4vT6kEcX
	 ZzV9fa9Gey3GtOdGkTON+3q63cGnMeUDMInxrwdi2+x6l/54ISlCv7AGcvUdTp3q7lZk9
	 4i6sBpx3oY8kRGzYsQ1D7fbGWNYBNwHNgE2rNTDye4pVfxoRINccP1JvEikruew6sBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177609;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ULAr01g2ax2dkhTO8jnvuLU91w2hJ7TCT2UgjnFjsII=;
	b=EPOUM7LyCX4h/Tx2h4+BzGg9bDgc7XF9UrBrYfBYauPciSnx6k2eAHmcdlpOCyZkOJOF
	 eKoLnpVnmKfJIO3VjyjWsqgFWHGv/vxTzG1PjW2NxOH2K/jOOzxVuRnJ+A2INmyMTnGoc
	 4rfE1INsSvEDjZ7roltcOeJyf1rBZDHK+24ULhYCGwfgwPwbYObLhyvWhfouhg2wYpozY
	 s3bs4jGNGgPCuEv3j5XjWvTGHyICgpcvqs5y7kJ9DboFg0AaElPcikiiUNDDjs+zmzCJP
	 jYkK/qcY4+XdITp/4yuQ5tftRz3IHwWwvD//ZIFuurM5aAb1+J7bEtsmhzn27RlxOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S1/i3DwK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4851E606A31A
	for <fio@vger.kernel.org>; Wed,  2 Dec 2026 02:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1/i3DwK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD031F000C1;
	Wed,  2 Dec 2026 02:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796177608;
	bh=ULAr01g2ax2dkhTO8jnvuLU91w2hJ7TCT2UgjnFjsII=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=S1/i3DwKplNBxn6EMR0qIQ5QvO4NEfRIxXNExliOb9dpLipsP+RnNQ1Va9v+vxlZV
	 8IkcvhA3n1IAQ0uAyUod+kNZRfeIuwksqR4KyTxxyQgMp9H//MZW0lnJw3wbndnZeS
	 dtI+ZfUGCsRrBqtgIb1kmc6ae+YIHZg0K4HSCnLP6O5+FMJ/UlGOCnUJ7mvV9eJZMO
	 f7mfIbTWxhO+l40xLUCDhxip+Yy0qhBp3GvO7a31AaKuffhkoQW1CYhA15OiCjEXp9
	 H7Avr7ECp2JLrFHKiV3tGz8FltdZJ+KXlY23Hi+ayqbJ+5ec8ChnIGEGejZdNx2N6t
	 7povgDgeQTT8A==
From: Damien Le Moal <dlemoal@kernel.org>
To: fio@vger.kernel.org,
	Vincent Fu <vincentfu@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 2/3] iolog: avoid potential overflows in iolog_items_to_fetch()
Date: Wed,  2 Dec 2026 11:13:23 +0900
Message-ID: <20261202021324.419440-3-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202021324.419440-1-dlemoal@kernel.org>
References: <20261202021324.419440-1-dlemoal@kernel.org>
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

A thread data io_log_highmark and io_log_current are both unsigned int.
In iolog_items_to_fetch(), multiplying their difference by 1000000000
can thus potentially result in an int overflow. Avoid this using the
local signed 64-bits variable items_consumed for the difference of
io_log_highmark and io_log_current and multiply this by 1000000000LL.
The variable for_1s is also renamed items_rate and while at it, the
function code style is fixed too (extra blank line and missing curly
brackets).

Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 iolog.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/iolog.c b/iolog.c
index 54fb8283b766..288df27f7760 100644
--- a/iolog.c
+++ b/iolog.c
@@ -422,22 +422,22 @@ int64_t iolog_items_to_fetch(struct thread_data *td)
 {
 	struct timespec now;
 	uint64_t elapsed;
-	uint64_t for_1s;
-	int64_t items_to_fetch;
+	int64_t items_rate, items_to_fetch, items_consumed;
 
 	if (!td->io_log_highmark)
 		return 10;
 
-
 	fio_gettime(&now, NULL);
 	elapsed = ntime_since(&td->io_log_highmark_time, &now);
 	if (elapsed) {
-		for_1s = (td->io_log_highmark - td->io_log_current) * 1000000000 / elapsed;
-		items_to_fetch = for_1s - td->io_log_current;
+		items_consumed = td->io_log_highmark - td->io_log_current;
+		items_rate = items_consumed * 1000000000LL / elapsed;
+		items_to_fetch = items_rate - td->io_log_current;
 		if (items_to_fetch < 0)
 			items_to_fetch = 0;
-	} else
+	} else {
 		items_to_fetch = 0;
+	}
 
 	td->io_log_highmark = td->io_log_current + items_to_fetch;
 	td->io_log_checkmark = (td->io_log_highmark + 1) / 2;
-- 
2.56.1

