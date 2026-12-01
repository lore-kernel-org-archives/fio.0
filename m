Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168284;
	b=voueU6wj6uk9hgv+uW569ANJfJXz/0GcPrGqh9hZw185tJSeSrz0zuxrBgL0Wr+HGnzX
	 BlibYPQyAIm2F0f+FmKd2mtooJMYvPUNLAb1ZSVSgOmU8wDKptsKV1ATuicy3+EzOD/zy
	 J3Q6xLHn0Kj+ZhEUzIv5a/w5mMkSiPmQGCCTgVSE7gV1ORNpKoKlXKyMtJTJt+xwmGE6+
	 /Y6bAnwhPiDp5nuFnE5vbf8+5AtUxNhB6bjuC2jARQO8Mgz3vmqxcE/DoI0II/GtK3LOS
	 IK/DDa112J1nes9zgKdw2GQ2+iZc6aTCfLuBHNeDlMVn/8TTpMU2gacumQIQU6JPUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168284;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kCDMVm86dfJU0nOhXLwwTTbO2R4Y9FicPD7xgvcjnoU=;
	b=eJZF89ueKusbTL+Nmt06R4/B1gi4+ANrr2bX2L2o4Z5mmMJeM/NTdghGpHFQIVKhnUO9
	 AGpM2kZKumEzB1yzkdtO9gscrJvVRPbU2fvaXzcbGTBOlb0lboRsBBKjnVPHTfcAevhHH
	 TBX2GvzvAwX7n6rjuRd5YIP2CfVjiCM9X/QWNnzTtjUlA0Bhjv1oDfZhM4hH53aq0R1Yu
	 6577NSbFZC/NOWXXrMGAsN5BqoWoO45qRLjnW2lL/k4WB15d2YeW8pEbx4menyCIv1/ki
	 w6bQwm1xn8AGpLYaRYYdmq6Ll6FMu3HX1y7OB6OtvMceE+itY0Hx0lprWZasi6kFWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqcSKHse;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B49606A31A
	for <fio@vger.kernel.org>; Tue,  1 Dec 2026 23:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqcSKHse
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A5B41F00893;
	Tue,  1 Dec 2026 23:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796168284;
	bh=kCDMVm86dfJU0nOhXLwwTTbO2R4Y9FicPD7xgvcjnoU=;
	h=From:To:Subject:Date;
	b=FqcSKHseyMNpsu4O3IKcQfR99TIgq4OiSMueykYrr/noxVt6eqsKcWFUuAjufqA1a
	 0fsv1A8fPdPk8diCLVS8If1yUrECwdtpdv96BckArO27QNPg3Yd1O3zcaAJ4iJl9Ce
	 xtd+sHvfYdbjiSW4yC+ac8AuxERmN5PdOldf7kdDXxSiwF3Eq7Msud0EgPGIJzMPEF
	 jwuziC59xpRxveFk3W6ITCug1Gxqjr7AXQrEHVpa1Isz70PW/NZGqS8nRSo34plKVP
	 sgSavRr7rPBrtHvikco9KuPj0RRuCs9VjRdqANv22VZHRoAlQ9K990m+XLbC9ddd7Z
	 DbGGRT8Y0druA==
From: Damien Le Moal <dlemoal@kernel.org>
To: fio@vger.kernel.org,
	Vincent Fu <vincentfu@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/2] Cleanup and fix iolog replay
Date: Wed,  2 Dec 2026 08:37:59 +0900
Message-ID: <20261201233801.400379-1-dlemoal@kernel.org>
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

The first patch is a small cleanup of read_iolog(). The second patch fixes
an issue with replaying low-IOPS iologs leading to workloads prematurely
ending before an iolog file is fully replayed.

Damien Le Moal (2):
  iolog: refactor read_iolog()
  iolog: fix iolog_items_to_fetch()

 iolog.c | 36 +++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 13 deletions(-)

-- 
2.56.1

