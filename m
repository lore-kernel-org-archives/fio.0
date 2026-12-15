Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316944;
	b=OXr/0vXEppHVhN2E9Q2zde9/pCNEEPTDBvYZv6o6emNi8Bgb5O8prPMMwWulaCVIri1k
	 X+vhjo0UugWcWZxPWPP6eYk0BO0A50ksQbOvGNl4lmHx6BXmyrFmfzg8UNcU9RUDZSuhu
	 jOfbGi4ywKDXFdq3Ra6ajIoC2qSOWmhejMVmYgX0ccsEtOCnjLIDTO+JV8UwITzFufv5T
	 C/i47TJP4z4ux0FwbqhRq1VPnG3FkbrODiQDzk5qkLKrbM6hfjjVSle8jBR2vfMZBdE2q
	 uk0WCWrultcgVLML6iafIqyh2ShHrU24rTPEYiGuK2EA13GuK2cXYhVWYH+R1aPMIFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316944;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=A7NTNsU+TSUdOx6DXjAHj3z5s5vZUA7+WBoSajhKfLY=;
	b=CNBfHZZ+a9NVbMo/n/rN6Ch+w3P3c+BHlY+7OCq6C5af5r0miCVNSUpo85hyTzYrOt8k
	 /Pxax9J4HDZHS1iniJUzJOx2s/t8B0tRJktAF8AJbLw8s8rICQfVegYNFa+WBMhq1zkQ0
	 X4wuXzj5974F8hGmYxR3yLJ5Yl6B/nFxupLGZaQ6SJCCaKiva2jdaYTp5N9NgKnJfpNzU
	 KZkuhRbE8v7K2TFyws/TH7obwMWp/9zxN9DPwiyJvvkqt0RkN+UYGeyVR1qj1TmMqZfzF
	 oaGVo6nfpIETb5H8CNHWwsULhYEY2b3l3LX8eA4RRy/Ih4u3uFSKga6RF8WtzQJvYlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiaBPQhj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D10606A684
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiaBPQhj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE931F00936;
	Tue, 15 Dec 2026 06:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316943;
	bh=A7NTNsU+TSUdOx6DXjAHj3z5s5vZUA7+WBoSajhKfLY=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=hiaBPQhjYsTTEd3psiSle1nbdcPPCMjzyLfyeyacEnTbu+W4wgsGUkEGohJ0opjWl
	 bdDB7JR/GhfMXfw2WFNpdGZ08xgJUlMUWVw4dAlG1+D/8yxqvBf3CIpPYztSTYjfpD
	 INehaaAb7DeJl1SBaUdZ0KVP60WB7R0P7vU2jevZf2Hf8hPWPw505xIz2ySMovxcfj
	 8YIcksm67rmq413/3tNrDdQEMEh0YenBFf83TP7WUJSFTjzHOoVzdz0wty318MSJhE
	 /4L9NzcBf2EP6sVhpCxqXted/xt4ZO5WVEyN7pYRrRW7xt5l15c96iNhWl5CGHtPCi
	 SqI66rrNSed+Q==
Message-ID: <99a35499-ece6-4742-bef0-7d463e3f48c7@kernel.org>
Date: Tue, 15 Dec 2026 15:42:21 +0900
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
Subject: Re: [PATCH 5/9] blktrace: support version 2 traces
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261211043845.982773-1-shinichiro.kawasaki@wdc.com>
 <20261211043845.982773-6-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211043845.982773-6-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 13:38, Shin'ichiro Kawasaki wrote:
> The latest blkparse writes version 2 traces, struct blk_io_trace2, by
> default. Currently, fio rejects such traces for replay and merge.
> 
> Support version 2 in read_trace_header(). Read the first part of the
> trace with the size of a version 1 trace, which has the magic at the
> same offset, and check the version. For a version 2 trace, read the
> rest of the trace, and byte swap it with the version 2 layout if
> needed. Both replay and merge then accept version 2 traces, and version
> 1 and version 2 traces can be merged together. The merged trace is
> still written in version 1.
> 
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> ---
>  blktrace.c | 85 ++++++++++++++++++++++++++++++++++++++++--------------
>  1 file changed, 63 insertions(+), 22 deletions(-)
> 
> diff --git a/blktrace.c b/blktrace.c
> index 2e530f5e..233b43ad 100644
> --- a/blktrace.c
> +++ b/blktrace.c
> @@ -378,6 +378,21 @@ static void byteswap_trace(struct blk_io_trace *t)
>  	t->pdu_len = fio_swap16(t->pdu_len);
>  }
>  
> +static void byteswap_trace2(struct blk_io_trace2 *t)
> +{
> +	t->magic = fio_swap32(t->magic);
> +	t->sequence = fio_swap32(t->sequence);
> +	t->time = fio_swap64(t->time);
> +	t->sector = fio_swap64(t->sector);
> +	t->bytes = fio_swap32(t->bytes);
> +	t->pid = fio_swap32(t->pid);
> +	t->action = fio_swap64(t->action);
> +	t->device = fio_swap32(t->device);
> +	t->cpu = fio_swap32(t->cpu);
> +	t->error = fio_swap16(t->error);
> +	t->pdu_len = fio_swap16(t->pdu_len);
> +}
> +
>  /*
>   * Convert a version 1 trace to the version 2 layout used internally.
>   */
> @@ -418,40 +433,66 @@ static void trace2_to_trace(const struct blk_io_trace2 *t2,
>  }
>  
>  /*
> - * Read the header of the next trace and check its magic and version. Return 1
> - * when a trace was read, 0 at the end of the file, and -1 on errors. A partial
> - * trace at the end of the file is reported and ignored.
> + * Read the header of the next trace and check its magic and version. Both
> + * version 1 and version 2 traces are supported, and returned in the version 2
> + * layout. Return 1 when a trace was read, 0 at the end of the file, and -1 on
> + * errors. A partial trace at the end of the file is reported and ignored.
>   */
>  static int read_trace_header(struct thread_data *td, FILE *f, int swap,
>  			     struct blk_io_trace2 *t2)
>  {
> -	struct blk_io_trace t;
> -	size_t ret;
> +	union {
> +		struct blk_io_trace t;
> +		struct blk_io_trace2 t2;
> +	} u;
> +	size_t len = sizeof(u.t), ret;
> +	__u32 magic;
>  
> -	ret = fread(&t, 1, sizeof(t), f);
> -	if (ferror(f)) {
> -		td_verror(td, errno, "read blktrace file");
> -		return -1;
> -	} else if (ret < sizeof(t)) {
> -		if (ret)
> -			log_err("fio: iolog short read\n");
> -		return 0;
> -	}
> +	/* the magic is at the same offset in both versions */
> +	ret = fread(&u, 1, len, f);
> +	if (ferror(f))
> +		goto err_read;
> +	else if (!ret)

No need for the else.

> +		return 0; /* end of file */
> +	else if (ret < len)

Same here.

> +		goto short_read;
>  
> -	if (swap)
> -		byteswap_trace(&t);
> -
> -	if ((t.magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
> -		log_err("fio: bad magic in blktrace data: %x\n", t.magic);
> +	magic = swap ? fio_swap32(u.t.magic) : u.t.magic;

Can you expand this into an if-else ? I think that is more readable than this
compact form.

> +	if ((magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
> +		log_err("fio: bad magic in blktrace data: %x\n", magic);
>  		return -1;
>  	}
> -	if ((t.magic & 0xff) != BLK_IO_TRACE_VERSION) {
> -		log_err("fio: bad blktrace version %d\n", t.magic & 0xff);
> +
> +	switch (magic & 0xff) {
> +	case BLK_IO_TRACE_VERSION:
> +		if (swap)
> +			byteswap_trace(&u.t);
> +		trace_to_trace2(&u.t, t2);
> +		break;
> +	case BLK_IO_TRACE2_VERSION:
> +		len = sizeof(u.t2) - sizeof(u.t);
> +		ret = fread((char *) &u + sizeof(u.t), 1, len, f);
> +		if (ferror(f))
> +			goto err_read;
> +		else if (ret < len)

No need for the else.

> +			goto short_read;
> +		if (swap)
> +			byteswap_trace2(&u.t2);
> +		*t2 = u.t2;
> +		break;
> +	default:
> +		log_err("fio: bad blktrace version %d\n", magic & 0xff);
>  		return -1;
>  	}
>  
> -	trace_to_trace2(&t, t2);
>  	return 1;
> +
> +err_read:
> +	td_verror(td, errno, "read blktrace file");
> +	return -1;
> +short_read:
> +	log_err("fio: iolog short read\n");
> +	return 0;
>  }
>  
>  static bool t_is_write(struct blk_io_trace2 *t)


-- 
Damien Le Moal
Western Digital Research
