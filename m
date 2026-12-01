Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168285;
	b=Bc5Qk/7QwIxAvZaJ3gHfVeDl0RtfvP+/OIpi5XHKoMeINPJ2+sLVjsHzpUwtaHMLUtC1
	 hPrJlw+CKksPRfB6QZHHF7MHmKta5Yr4NUU76nx2+cIjVmLLlhhCI72u2h0Q42EC8aUyo
	 CRZaJntC2qx1moqfwjxwuWS+QWWf04SxpONHvUZJrGkGmK1vmnMpp9DXW402H+sayY5uK
	 PJNkAQ9EaCYHBAjMkPspTcr01G7EoM07VqoUeQXkwIy7EBp6Xi4KRrzLgGz79UzITX8lE
	 4vyKGp/7YWvD7dnQmZLRnw7mP/t4xh/Tk2N+ePYCbzYIhSghrCf+LuopGpYhOuYHtCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168285;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Um7HKEeBdPhpH9pzBFP0pSXuFKZPLY7mkAtDfBGQY3g=;
	b=Hd9pqe4GGul3NKOUdsGpwfq7+ErP+HJr/zorS8azg0Tn9+7w4h2DiVHhYSVMrD8xtHeS
	 +Ovz0m8JGmsJkWG6PaRweSJ0hk759ygOarep3sgYW9awoQaMAbTl1LIRzlSkt7USfwwTc
	 284sM2mkuBFlEtSIDNYLvJWV/VgdkLZmJVy+N+FkiRCUSJLAXCU3/P79Lj/NjfBhVDqiI
	 lawrNU02aFqxq3jdPUbj0XSUYTkuefa5A2X/03baYE67RN0Xd6gowBy5gfKkyZAaonZbk
	 kZynqnFRnnePOA6JcnRIExDbSESoUAxc1qBrl9traXu7oMaekjIzWlCWSnZeammXT2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gthyl6v6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FA5606A325
	for <fio@vger.kernel.org>; Tue,  1 Dec 2026 23:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gthyl6v6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 532AD1F00897;
	Tue,  1 Dec 2026 23:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796168284;
	bh=Um7HKEeBdPhpH9pzBFP0pSXuFKZPLY7mkAtDfBGQY3g=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Gthyl6v6LbPfd1e3LmGf9XFFBQo42Y3zOyMnhWzrvVrH3noD8cxtt4IkynVbsviSY
	 W/fHS4uZTtauarahTXFeo6ZCAcIMn5WPxQn42AJxOieQZDr/hZeXFwPloc6Rm/arQ9
	 KV4d7f/1orFggE9FAi6vOylfZqYeiHna3nYBsYtsaUz1TaZFj9Oaa6fQ0YyAtfu6el
	 JI4WWutSenJNOXsssjVqHfHLZukVGwe+6+NxYc+dNR1JUZOWxunXwiyIkF+v8azhLE
	 lyUQa+FP2cI047wmUf/Pg23TywXL1OnP9d8bL8G25qgdv615ZMuZQxldXC5bWuW9TP
	 1YJXuhdrFhRWw==
From: Damien Le Moal <dlemoal@kernel.org>
To: fio@vger.kernel.org,
	Vincent Fu <vincentfu@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 1/2] iolog: refactor read_iolog()
Date: Wed,  2 Dec 2026 08:38:00 +0900
Message-ID: <20261201233801.400379-2-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201233801.400379-1-dlemoal@kernel.org>
References: <20261201233801.400379-1-dlemoal@kernel.org>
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

