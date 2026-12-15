Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315789;
	b=HknxFxDRwNRu780HJLrPRl2jwOlWb73vkWxrDnlxsIBRO7FRlKo9GOZWiV76Wty5czX7
	 ZbNkdMTyU74h/wBBpjYJ+wGzfUDrLuy6zGyU7HseyRqWYWMCuUkZJzJcokkg6MObXn67A
	 sLA3sfwyINOaj5rebY/bkwJ5XVsv8V0ZK6KVnrwQSDTrfF3NcfLadTqy9ZVm2biovldpo
	 f989ppbun24W1hce6K5TsOI7luVi2sYzQeHImcRFXY2Xo5bjrqa/AAAFtBlCmxEdXqYtV
	 pbqGgexWNa4G5wlHK1/Jl6FHAuTTc7rC/MuRPL5g1wzySE5gcuOyy8IftrQDCKOYHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315789;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=G73XYFjktRnF0KlROoGLdWjZwwk+GJhwtELlD8KC8v8=;
	b=iuCpU66y2PskKN5lr/B9fKtWANF5Lg101k07oOog12OAXHICZGhe8SV1ibonSswWa78I
	 x8PtjJQne84HtyWcnikwYkNx8CoD5bLsEbO+oTFhaYwDUBmSV+vhJwPtYr3qb6apZLosL
	 cnzfQM6mE7cFGzUnd2/RlukE0VVoVwKkJPDqSuu0NKJzZJG7rbctQ1VJQ3pKo5acvQDCF
	 mpQ0mYFqJkIZRujQjvtJHoYw49vaAjM/QfuF1DGjmI0cVFArNWuMwyZx/5QmgZ+UKCe3T
	 Lqu1skdNUK15snTCupbexeEru4K5vlmwFN/szxHEFwOVNONA5gu248ShEIpIMUgjR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkWOTpBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4373606A32C
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkWOTpBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0AD41F01565;
	Tue, 15 Dec 2026 06:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315789;
	bh=G73XYFjktRnF0KlROoGLdWjZwwk+GJhwtELlD8KC8v8=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=kkWOTpBGXiUNRED59TM4rZzETdwh0mOtPreQIOCv/dFs4qU6MBhudzP2J7W6mxfA8
	 uUr02gvw0w+et2uNs1P0bNDox+JRxk3JvsTowMH6ujJ1cvhQWXA3ikdqw5krQPybTi
	 tzIAHAaLLzbJCCzcZni5i5b/PNaLDlBD+zueMwYS+JS0VS6Ni/J+f9fhsbwiAvtDfJ
	 +bSehFzqPsTwOjkLImuz/u8LG8T9aqaBrG8ASstbsr5uHqBiE4EN4T8Uix8MJGOGvU
	 mbTVy2NKpCLOIPA0yHD2e5zv0EtwbeXiP2aQMWAV0VSaPTwK29kPfBtkads8IVdPas
	 NF9e8WZ1YbG9A==
Message-ID: <6db1ee96-ec64-4064-b3b5-df91f93a6e61@kernel.org>
Date: Tue, 15 Dec 2026 15:23:07 +0900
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
Subject: Re: [PATCH 5/8] blktrace: fail merge_blktrace_file without read_iolog
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261127064027.1909326-1-shinichiro.kawasaki@wdc.com>
 <20261127064027.1909326-6-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261127064027.1909326-6-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 15:40, Shin'ichiro Kawasaki wrote:
> When the merge_blktrace_file option is set, fio reads the list of input
> blktrace files set to the read_iolog option. However, fio does not check

s/set to/set with

> that the read_iolog is also set. If the read_iolog is not set, fio just

s/that the read_iolog/if the read_iolog option

> crashes:
> 
>   $ fio --name=r --merge_blktrace_file=out.bin
>   Segmentation fault
> 
> To avoid the segmentation fault, fail with an error message if
> read_iolog is not set.
> 
> Fixes: b9921d1a56d9 ("blktrace: add support to interleave blktrace files")
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

Beside the above nits, looks good.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
