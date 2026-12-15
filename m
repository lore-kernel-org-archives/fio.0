Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315640;
	b=SWLm2rSF34d6tx5wMGix9bry4/bikaTr9iDDqNcbdgWjV3r1vq9bLOBHkEDmK8HoYugg
	 1zUxFmrVYWXnS3BUBbds4jGZfS53qkAe7t9tgTTtEhz4VmGqgBJOZExQ1yoivJl99HBGe
	 QRynNDcU0pefMR5n2bwwzpxxk6POi9MEBan+e81JAKnpRzyDqvHhmRWrW5a0KJbW9/s3c
	 qcG+Ly5BIp9y4F6LmmrSn9+L89tYpBJWDN6YMnc69gqh81LBkcE9iSMQbSBbYnw1jTUNY
	 Ip8qtaVRCBGzaf/mGDvqDw/TuIf1ONaIfu64BvyHUMcy3QU55rsvaqdFoFHFJ0OZVvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315640;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qtkxS5K+qoWqUUyoDmwS9xF3jShHWYnao3W6bY5pEc0=;
	b=ahg6Dg/9p5xoGnD69bVscaDGcO7pTENArTsDEuGPzJr2z/TmIDWkUfYy7G0bamua+OGx
	 vRZ0EVKFcEBss6Q+umm06QQ20zY4PG4HH5gA92B7dpdcy2HfdL//gxOrswgLG5g1U/vo1
	 YLMoi+10qZ5BDRn68O0vQIh/o6w6ZRYumcMX+sqfgkRuMS92x9xLFXMHgm9xqWrNEG8KQ
	 ugptj+llBikWK5MgAFYflWoTI6WBax3cQVLNvwN+m8cLyxDzEG53Qlf7I8mrIQYuAAjcj
	 ICUyVINnbITLP+1061sOTCoYiNwL0v0E9CI6ITKTNHw7jw2VZ1Ryw5zV/MzNYKkADxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vh8bXcOS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B41606A31D
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vh8bXcOS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4205A1F00936;
	Tue, 15 Dec 2026 06:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315639;
	bh=qtkxS5K+qoWqUUyoDmwS9xF3jShHWYnao3W6bY5pEc0=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=Vh8bXcOSM4p3pVZrMnJuJvi0+BtTqMb6Q4WPO/ZKznWbxTvoKv/H0/MXhMVvFqW2s
	 dGHMdBFNuhz4SQVK7H4rUXt5SYQCCjeQ4cr9tdRzNhZ+GZtpRjvJmjXiWDsmawfmaG
	 PPbXgJ3ALmsE8XD1BLvdCIDLImy8ATAoDUV+M1JhjExxC+6D1fpmjTWj7u+tpJ9Kfd
	 KScxQIJYaHTLxeINStOP+Cb2aIqsgHCp4WUylTqQFlM9ACCpRRNyasmeuq4wqo12CB
	 klVyAWkq8AvYL938KXi1lLDq8Ul8agDvgtPZfSTFzh1o0Thx81LUuQCWvkJjLwUX9D
	 QIpvt9cwkxVjQ==
Message-ID: <def8cd87-50e9-4b11-b251-6a442699e23d@kernel.org>
Date: Tue, 15 Dec 2026 15:20:37 +0900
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
Subject: Re: [PATCH 4/8] blktrace: use unscaled trace length for
 merge_blktrace_iters
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261127064027.1909326-1-shinichiro.kawasaki@wdc.com>
 <20261127064027.1909326-5-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261127064027.1909326-5-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 15:40, Shin'ichiro Kawasaki wrote:
> When fio merges multiple blktrace files with the options
> merge_blktrace_iters and merge_blktrace_scalars, read_trace() offsets
> each record of a repeated trace by the length of the trace, and then
> applies the scale:
> 
>    t->time = (t->time + bc->iter * bc->length) * bc->scalar / 100;
> 
> The length is taken from bc->t at end of file, which holds the last
> record of the file. read_trace() does the scaling work only for the
> timestamps of the queue events it returns, and skips other events before
> scaling them.
> 
> If the blktrace file to be scaled and iterated ends with a completion
> event, as blkparse output usually does, the length is unscaled and
> correct. However, if the file ends with a queue event, its timestamp has
> already been scaled at the first iteration, and the scale is applied
> twice at the second iteration. The timestamps of the second and
> following iterations will have wrong values, and I/Os will be replayed
> at unexpected timings.
> 
> To not have the wrong timestamps, record the unscaled timestamp of each
> record during the first iteration before the record is skipped or
> scaled. For that purpose, check bc->iter which has zero value at the
> first iteration. Also, ignore notify records, which may carry absolute
> timestamps.
> 
> Fixes: 55bfd8c81c25 ("blktrace: add option to iterate over a trace multiple times")
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

Looks good.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
