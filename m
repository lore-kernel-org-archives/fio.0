Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316716;
	b=bzexXxyoXnrKjPrqbpn7V/eBJDrbyHhujhL1bXNuoIM30c1W/4B634A2jt9vbIrEwZXa
	 8jBmo6m074IDUWsaxtuSGc4I0H83hWsdQY9/+Mf/U2cyJ4tBH0SDuJGIGXJuoA+xQ3FwU
	 +USyDaVq5J+z0af+4Ia4GqRIxY43/jGMU/nTdfwb2weYuKHMgNsGPpijxCHFamxymE9K1
	 5GUpZ5o+9NUh0aY7a1d1MElVtnLNfx6uiTeEW0DvMGCFDbrxIrnWf+ZofX8USuxgzPA/V
	 f2Jdvk5lsSx7eXNlysR9WSc5DFjWNdTI3pYPKu2Vu7B/d2smTSKcxUw+cqNuBtIjAwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316716;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=R9XCs3+vnnc5D1TRnjN0TlykxzmVk9s0jz7/Ir9jVz4=;
	b=1qiECY7RVf4Fc7XSVffBkpK70ETFojvTZwnVXjLYzY0cctum1j3eRqCE7SuFvJi9daQx
	 uzjN7Kc3ZbcWK/+qWWlxsZRCY8GpGXcT1Mpdi3zBKjajk46t+OvenHeLiC8rqhY1tHmvI
	 850SmVXEFMRHIAos9PKGWwEkLnd5wc28HnJHOEfXAJEbuB6yBbOkvnlQGrEYUAFfUrciN
	 1p406nleIu5deFGmSwQrYMqfratIlNUWR8HEjWImFSwGn6LIFivf2Rophbl7dJR6o03RA
	 oEHZOZXGSnks1u7DvtAd4A7BHRthM7cxWhp47Q8iA/QwpiuILs9thnfEAGGpFnxiqPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZNhnMVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8EA606A31D
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZNhnMVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FB851F00936;
	Tue, 15 Dec 2026 06:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316716;
	bh=R9XCs3+vnnc5D1TRnjN0TlykxzmVk9s0jz7/Ir9jVz4=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=ZZNhnMVc5UjeuoeOL8V0/MmC8Tn2rg4SFdH0ishgGlyB+Fm1kFIJ4SmcsB1D5bE4M
	 pmjX+FwJeaWRVq0HUSSRYvgoy2w9YCfsOZoBspOnF6TaP2TnD/tTfSdNCaVOLaQQ15
	 pz5vX9d7WYDjMoOH9zqeX1FToy7Mcjley6Rq+cW0iUoa0QVVYBjaTStL8C1ntMAgFe
	 oJ4+3XigD1YPAl+BwGwkDz+3Xq3vj3UxPiOntrO4v83skUBsL9cDz8LXlkl79tn9DA
	 AFvpnhtKwyST0tFtgrfKqO380Usu/MCdsZ0t0jEIV3zZGDBDeRixa+QjE2TVjcl/MT
	 U9tAxnUFVd7Mw==
Message-ID: <e0e58a10-64e9-4a8a-ace5-2a85b0099a8b@kernel.org>
Date: Tue, 15 Dec 2026 15:38:33 +0900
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
Subject: Re: [PATCH 3/9] blktrace: use struct blk_io_trace2 internally
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261211043845.982773-1-shinichiro.kawasaki@wdc.com>
 <20261211043845.982773-4-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211043845.982773-4-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 13:38, Shin'ichiro Kawasaki wrote:
> Use the layout of version 2 traces, struct blk_io_trace2, for the
> traces that fio handles in memory, as blkparse does. Version 1 traces
> are converted to the version 2 layout when they are read, and the merged
> trace is converted back to version 1 when it is written.

It should be converted back to version 1 *if* the file originally used version
1, no? If the provided traces had v2 format, you should keep that I think.

> 
> Print the 64-bit action with %llx in the debug and error messages. No
> functional change is intended.
> 
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>


> @@ -376,38 +378,79 @@ static void byteswap_trace(struct blk_io_trace *t)
>  	t->pdu_len = fio_swap16(t->pdu_len);
>  }
>  
> +/*
> + * Convert a version 1 trace to the version 2 layout used internally.
> + */
> +static void trace_to_trace2(const struct blk_io_trace *t,
> +			    struct blk_io_trace2 *t2)
> +{
> +	memset(t2, 0, sizeof(*t2));

This one is needed only for the trailing pad[12] field. So instead of zeroing
the entire struct, you could add memset(t2->pad, 0, sizeof(t2->pad)) after all
the assignments.

> +	t2->magic = t->magic;
> +	t2->sequence = t->sequence;
> +	t2->time = t->time;
> +	t2->sector = t->sector;
> +	t2->bytes = t->bytes;
> +	t2->pid = t->pid;
> +	t2->action = t->action;
> +	t2->device = t->device;
> +	t2->cpu = t->cpu;
> +	t2->error = t->error;
> +	t2->pdu_len = t->pdu_len;
> +}
> +
> +/*
> + * Convert a trace in the internal version 2 layout back to version 1.
> + */
> +static void trace2_to_trace(const struct blk_io_trace2 *t2,
> +			    struct blk_io_trace *t)
> +{
> +	t->magic = BLK_IO_TRACE_MAGIC | BLK_IO_TRACE_VERSION;
> +	t->sequence = t2->sequence;
> +	t->time = t2->time;
> +	t->sector = t2->sector;
> +	t->bytes = t2->bytes;
> +	t->action = t2->action;
> +	t->pid = t2->pid;
> +	t->device = t2->device;
> +	t->cpu = t2->cpu;
> +	t->error = t2->error;
> +	t->pdu_len = t2->pdu_len;
> +}
> +
>  /*
>   * Read the header of the next trace. Return 1 when a trace was read, 0 at the
>   * end of the file, and -1 on errors. A partial trace at the end of the file is
>   * reported and ignored.
>   */
>  static int read_trace_header(struct thread_data *td, FILE *f, int swap,
> -			     struct blk_io_trace *t)
> +			     struct blk_io_trace2 *t2)
>  {
> +	struct blk_io_trace t;

I am confused now... What if the input file uses blktrace v2 format?
On startup, shouldn't you detect the trace format version and read the files
accordingly? What am I missing here?

>  	size_t ret;
>  
> -	ret = fread(t, 1, sizeof(*t), f);
> +	ret = fread(&t, 1, sizeof(t), f);
>  	if (ferror(f)) {
>  		td_verror(td, errno, "read blktrace file");
>  		return -1;
> -	} else if (ret < sizeof(*t)) {
> +	} else if (ret < sizeof(t)) {
>  		if (ret)
>  			log_err("fio: iolog short read\n");
>  		return 0;
>  	}
>  
>  	if (swap)
> -		byteswap_trace(t);
> +		byteswap_trace(&t);
>  
> +	trace_to_trace2(&t, t2);
>  	return 1;
>  }

[...]

> -static int write_trace(FILE *fp, struct blk_io_trace *t)
> +static int write_trace(FILE *fp, struct blk_io_trace2 *t2)
>  {
> +	struct blk_io_trace t;
> +
> +	trace2_to_trace(t2, &t);

But if the input trace was format v2, why the conversion?

>  	/* pdu is not used so just write out only the io trace */
> -	t->pdu_len = 0;
> -	return fwrite((void *)t, sizeof(*t), 1, fp);
> +	t.pdu_len = 0;
> +	return fwrite(&t, sizeof(t), 1, fp);
>  }
>  
>  int merge_blktrace_iologs(struct thread_data *td)
> diff --git a/blktrace.h b/blktrace.h
> index aa797495..a3900eb6 100644
> --- a/blktrace.h
> +++ b/blktrace.h
> @@ -12,7 +12,7 @@ struct blktrace_cursor {
>  	struct fifo		*fifo;	// fifo queue for reading
>  	FILE			*f;	// blktrace file
>  	__u64			length; // length of trace
> -	struct blk_io_trace	t;	// current io trace
> +	struct blk_io_trace2	t;	// current io trace
>  	int			swap;	// bitwise reverse required
>  	int			scalar;	// scale percentage
>  	int			iter;	// current iteration


-- 
Damien Le Moal
Western Digital Research
