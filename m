Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315396;
	b=DfOy/TLXy+K5XtUYUHzxcG6DI86V3uY/bJTDIJuj4IhfN+rj/S5SFbPWyyt0YYg4VSBr
	 b3wGihTLDne7aKxtoy/b9jd3o5RCgwDaXwdQfci2BVab/9CGpO0UtCV7YMoSE/uQnk1ok
	 gI2hFc0lT94WP+7SDaSjCYFEZoKLPkH9wj+FNVA1KmwDi+PwsOe4+YqslOJ5L28rma3gb
	 CLi5PAReA4DejCvpJT7yoBapLRYbytjJAZB9qm/tofD/DpENNgB7hAjsJFB/zKvqLHN+E
	 gX0HD5tm3X63abbriGxNYl6NUKOWtPg+VhXROCfV/8G8Dx+kdez5gcWrz4sWmJHwa4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315396;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=lhRc2NUO8qCU0RzK935rcmKwvrakT8XEV2wHEjhOYek=;
	b=bOrquAPVFYCuPQFLpd+qRZ834AakujYGwxRJ8fLk+MHnPtekfzynRzuRBuQ3cgUP2BF9
	 vgFu3oU5L7uw7S+vF5wMmNxALqn/7hFmTgzIeSAODos7tPfosv5dK8Iftuu0u0AoAQT6v
	 7we43fcZetA77tBpI4xEzc9A8jhh2SK9s1bfFPr+cOQITbbHUdy6iL1IWhtbU4VYWN0nh
	 loba+qpp12WuFG0rIIUapYl4+NTk9xGq80SQ3LxOCZ9wbaFkzV84XvORv3wgddJ8wVoAU
	 x58fypsf6W7zHLVrYNm/MXsauABjMshGGaJzD98arxLaVbwNfagl5CeeyiB/UnnN10w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuhmD3mU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB1A606A31D
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuhmD3mU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3161F00936;
	Tue, 15 Dec 2026 06:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315395;
	bh=lhRc2NUO8qCU0RzK935rcmKwvrakT8XEV2wHEjhOYek=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=UuhmD3mUbUVGZ0NkyjTQcmAvXUk1qjIFtqDPDYnn8CcWog/1dyGdqgnAch0D5Phii
	 lWxBgDmwMnojuktPgnRDnEhDspR3xr0RabZPpPkt3AwJizef5R3stkBAy+LkSWR0Lh
	 +Di29INbojWYr6PH5j7+OZ68D6Ezo16qYlqgIvC2h8FPV417KWSks3U5cSptAgoDx9
	 DRO51QMDMVORif0D3GviN+Q9b4nlhZa1uiGOldbr/W1LM6Q40UPscMzHxgfbAlDn2K
	 MizBCHhVcaOwuNrIBS9V9cNy3f4i2s2qGVexninM2oAdEJNqCHjoopymsWS1pEtl7b
	 qKA5DzCtR/+jA==
Message-ID: <301539fc-c646-4576-ab11-2de2a348c04f@kernel.org>
Date: Tue, 15 Dec 2026 15:16:33 +0900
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
Subject: Re: [PATCH 2/8] blktrace: fix merge_blktrace_iologs() return value
 check
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261127064027.1909326-1-shinichiro.kawasaki@wdc.com>
 <20261127064027.1909326-3-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261127064027.1909326-3-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 15:40, Shin'ichiro Kawasaki wrote:
> merge_blktrace_iologs() returns 0 on success, but add_job() treats a
> zero return value as failure. As a result, a successful blktrace merge
> makes fio fail: with --merge-blktrace-only the merged file is written
> but fio exits with status 1, and without it, the merged trace is never
> replayed. Fix the wrong check. Also, return -1 from the stub
> merge_blktrace_iologs() for platforms without blktrace support, which
> should always return non-zero value to report failure.
> 
> While at it, fix the error paths that did not return non-zero value:
> 
>  - return -1 when fread() fails since fread() may return zero
>  - return -ENOMEM when the cursor or the merge buffer allocation fails
>  - return -errno when fopen() fails for the merged output file
>  - return -EINVAL when the given file is not a blktrace
> 
> Fixes: b9921d1a56d9 ("blktrace: add support to interleave blktrace files")
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

Looks good.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research
