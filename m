Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177608;
	b=Bommj8q1vP1vcVh6KjLOb0dAptKnG18XQ4dkRwg4TgIuHjzeURgabIIc7u9k6/BAmUm+
	 XCYuTZPjLeogkQzaGszzlTLrLNfrr/W5VHBEirr1xGqWH52wrcsgiV0Fd3lDokrfUQO1W
	 YG+LrcSQ2Kqe7cMJ7ww4xieoLxomeflHZ2LfvpTypSz5M8hwJTPCA2ihsUaFRAqZ8CwKA
	 Yy1Mu3WHp9sx1tFJV99tETi2q3pmF7tOVSnOhG2c3RfOYEM/skIW1/lWg7WuAPaeK6vtj
	 SAisLs2IRT7L3INxxXHe9jsMx7mrhufwGVXm207KjH1Z8gZWMcSiEahJWzVBkhdsISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177608;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Um7HKEeBdPhpH9pzBFP0pSXuFKZPLY7mkAtDfBGQY3g=;
	b=dPaQrrvIzQNckoTEtZp0wbvsYxxMKP2tIvdvQLorcy2BmFjq2MNRp6aeHUZljfHSrlrQ
	 wagAiI0PjGNoUXdy7+nVNKHkTYK+MeNKRxFLANoaQfa+S8VUcKmYWH4Q/QBA5PHvOCTJP
	 hyAmBIjuDV1Fnpar6DCDyQqbTsYWNSeDKl9M5ZH4gh8X8GKpdkOLnhFI7mHqHhyPSMBjV
	 qsAKoyNT1U3OAIpw+30qctvZyKMcmN7I/V/16rTwys2hpMKvgVj8uXkvfPg6x4joEu688
	 foKAxsxByFhdoxwXS3fnP6rXxJENd6N0Fh/1LBcMWtKMgo4hdibUWtaxCmtTLzlghbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlSOdWh4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915A4606A31A
	for <fio@vger.kernel.org>; Wed,  2 Dec 2026 02:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlSOdWh4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10121F00893;
	Wed,  2 Dec 2026 02:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796177608;
	bh=Um7HKEeBdPhpH9pzBFP0pSXuFKZPLY7mkAtDfBGQY3g=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GlSOdWh400XS7wJoYMcFdD/KJPYPLGRTblzu0YwJc+Stj8l21KIVSg4VpzH6FKks6
	 U35cn5pUSozfFVzSPZZAsawNJ4pfTc4huuG/5q6Ow8F+pC978Btupkw8+wsJMmeLEw
	 u3ygwAvLVVYaXjoZSaV9OZ5WxUuyZvz3XCsNNxQ9LY44Wo3DT5a3i2VJBmY+8PmeeT
	 hp1nsjW+fIRmnVMe/r3v4SOFvCnlpNk0xJPjdyqxM88OQY3WqrBWJvVsJ/Lkm7R/2q
	 lJl3v8X3FX4hzEf8vGYanno6psTfjg6ebCtiJU7fUxekqqMWNzc5ynavpYEZwgTvZo
	 2lVuNzu3/odrg==
From: Damien Le Moal <dlemoal@kernel.org>
To: fio@vger.kernel.org,
	Vincent Fu <vincentfu@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 1/3] iolog: refactor read_iolog()
Date: Wed,  2 Dec 2026 11:13:22 +0900
Message-ID: <20261202021324.419440-2-dlemoal@kernel.org>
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

In read_iolog(), use a switch-case for handling an iolog item rw type.
This is cleaner and more efficient than a series of if-else-if.
No functional change.

Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 iolog.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/iolog.c b/iolog.c
index 41a3102c6c5c..54fb8283b766 100644
--- a/iolog.c
+++ b/iolog.c
@@ -582,30 +582,38 @@ static bool read_iolog(struct thread_data *td)
 			continue;
 		}
 
-		if (rw == DDIR_READ)
+		switch (rw) {
+		case DDIR_READ:
 			reads++;
-		else if (rw == DDIR_WRITE) {
+			break;
+		case DDIR_WRITE:
 			/*
 			 * Don't add a write for ro mode
 			 */
 			if (read_only)
 				continue;
 			writes++;
-		} else if (rw == DDIR_TRIM) {
+			break;
+		case DDIR_TRIM:
 			/*
 			 * Don't add a trim for ro mode
 			 */
 			if (read_only)
 				continue;
 			trims++;
-		} else if (rw == DDIR_WAIT) {
+			break;
+		case DDIR_WAIT:
 			if (td->o.no_stall)
 				continue;
 			waits++;
-		} else if (rw == DDIR_INVAL) {
-		} else if (ddir_sync(rw)) {
-			syncs++;
-		} else {
+			break;
+		case DDIR_INVAL:
+			break;
+		default:
+			if (ddir_sync(rw)) {
+				syncs++;
+				break;
+			}
 			log_err("bad ddir: %d\n", rw);
 			continue;
 		}
-- 
2.56.1

