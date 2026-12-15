Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315281;
	b=AYtgIj+frKs7m35wJeJRNtIlnyF/rKTZvtvXZBr8Zz0GopmQIyv0jSCIt5mN3YJpiWO9
	 5n3EVMk1miE7vI9n61koeuoR5i2YTvCyBwlWAE52POQ1mDydKW0BuuGMODjG4Cx7aPQvd
	 LRCiwnZtS6VSTttwt/CYjC7sk4Fx0qpNT20hkWp8DT9PWKBRaMRC8F2FsxtQIBcGQ2374
	 0LuMWevwPqti2SnSNBdh21hO4hVc3g7Hk58dXBXfrsnQTAZUFjopZyUJSzgGaoTRcxpSs
	 t1tdD7aBYA0qzpbwPyfMvaaEwHGb18H2t03veVfd4W9dV/uJaACoKYSS+w0GhI6Db4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315281;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Up9WD5CI+aESLM+CuQha2+pVDIswPjmKtxIUGCwNPzI=;
	b=DrqX3kSWtNtJWOGIsbpYsMzS+zymtm36TOLIVK2dWUFaBdCS2bgPYfbPV2fLNrbxWRlc
	 kH2kEVL6dMwiLO9Ficl/YzGkdt/GfeqlM1fHuWMWIa525f1+zcgHwYjhf5xnrn5yI3tKx
	 ML6K4J3durbR16txZydqDDA+xl6/msAnYjoTtVMAQQjK6adMiCnq9NrKuH02H4SdSBzsj
	 fMriD8VXwXzAce/fP7JBHLuON1smy/KRIa0ljKIfmWkDcS05XnEilAaYp//bB6UJPiRH4
	 pyAvBHVlxrQbT33TXZoEl0mAU6zLpePwp+cnWz12/z47y/vE1YS6WWNXvwMU7bN6kjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJwqKD5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1E2606A31D
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJwqKD5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0017E1F01564;
	Tue, 15 Dec 2026 06:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315280;
	bh=Up9WD5CI+aESLM+CuQha2+pVDIswPjmKtxIUGCwNPzI=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=eJwqKD5Fe1UhSufXPLZDxi4idzodkBnt0K/2UU8eStEY2f7ibjh8JUyCPKLRPf26S
	 TkSAXw9ArPrZFjUBh3YGOUZJro1D7Q8yPg8RhiBY1UlAxnQ4467KoRwnYQLagz2woG
	 RFBIWQw5VxC6r86PuyeZszdaaF5pVBZjhEyX+9UQcpRLUGkZDwec+RHkCO225tVjRZ
	 ZjOBaPfdhIJaWyIm+gG08zRp5rmtelPlEG1fzzcYPztgBHwSLnrzYjY9klbqxHxizI
	 Wav4F3B71UsnoR1V/MDi9lofadDNbtQOKOYR8FPZQhMkBj3yzLxtzx1iURsWr1xxfl
	 TzaZlsAUbKeOA==
Message-ID: <e5cb3dae-5e83-49fe-87be-27757cb23cc0@kernel.org>
Date: Tue, 15 Dec 2026 15:14:38 +0900
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] blktrace: initialize merge cursors
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261127064027.1909326-1-shinichiro.kawasaki@wdc.com>
 <20261127064027.1909326-2-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261127064027.1909326-2-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 15:40, Shin'ichiro Kawasaki wrote:
> merge_blktrace_iologs() allocates the blktrace_cursor array with
> malloc() and only initializes the fields 'scalar' and 'nr_iter'. This
> leaves other fields uninitialized. However, read_trace() uses the
> uninitialized fields 'iter' and 'length' to calculate timestamps. This
> adds garbage offsets to the timestamps of each input blktrace file, and
> results in a merged trace with meaningless timestamps. To avoid such
> invalid timestamps, allocate the array with calloc() so that zero is set
> to all cursor fields.
> 
> Fixes: 55bfd8c81c25 ("blktrace: add option to iterate over a trace multiple times")
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

Looks good.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
