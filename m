Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316261;
	b=LfsDpGxbuEtPBdD64+pLrWxBOFsh/4X57ho7DuMgHEQuXrkvkD8rLFIvx0WhXL7oAb2p
	 16KShccIZOexBJPRN/Z6IQKK2PPG0Jjbgo1JN6ZwyRk7bNFQOLCOKhp+ddFpcyTMd/60i
	 A0vQ8MC2Fh2isfiKrCJ09ZhHYeE5j19XfnTIxbsQfTB34p/xwiZ5JELtXfZdf20XT96vJ
	 60x6gQoXMrJgGOFaBbPil2uyxGaWdQ9AkipK+g5555sIQgQWxhgZd1T9BzeqSq1oKmyeD
	 SqmcC6AyW6uJfNkq1X5zwFYovMlAFWON6zEzKKOeDXYJoSBJlwzb6Ex5oBKODWrdLXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316261;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bJvlsfWShbvpeykUTmTalctWBhrPeTw7+3/9mEmkSP8=;
	b=VoF6yuGDmSYFWRzGq/gE4ztuolgoc2kWAOiWSbjKsPCFyIXSe0SVqqYTihvm+sbDxbAO
	 uGsJS+3yAxeSnzFQbOXHN/wVBBaJNfjcu9ob0SGvxaE82bGS1yHCYGC5JbREJS3cMtulh
	 EZghnn9uU5L9O339FiF3o9nqQ+SsL8aKPQO3aIn50BoAPTmBB62MiIUO2FsGZwohOH0Ib
	 hypMCUuPVOpN3Bbbcd0q/FO98zGPtO8aDoZhi1PvbHEyhDT2KmKipT2dC2uXH1b8WT2tP
	 Ouq1qQTEPahHqzCzKXnG0QFfvKQVOQjBRskhChXPxzcAX/W3K2U+VXKeQ51ne4DAHNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJYm1P+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B297606A31D
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJYm1P+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059DB1F00936;
	Tue, 15 Dec 2026 06:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316260;
	bh=bJvlsfWShbvpeykUTmTalctWBhrPeTw7+3/9mEmkSP8=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=iJYm1P+p/n2AFXG2rUu2N1exai3tJp3iUCsMAYR7EYJfM0EIUvqmb0Hw7lPdBuU4u
	 Qq7COcHG1+nOCFpmiRhuhL3hC4VKMKS4ctBq68GColcaxlfYEwhOWqrAAW/lpCORcy
	 LQaAVOI2eMoZeRx1MiHrGwTCpDK9ncBYPLWXqLxUmbCbM/X2llNMaZ3YPWfIbe6cAD
	 cT+/fFK9q+nS8NvficrLEcgBRvUl/bG9nHqCS7gtndInelFn6wvrOWfUgE3DcGUkvR
	 9rNoyI9px8qsF149InKVaaAbR4kQaORuyGVWVeHR4iQvCuXQOm2wziogQUJW4dbI9i
	 Gk08cl8O7xTXQ==
Message-ID: <1b036c3d-eae6-445c-9548-f6a97b1b5f8a@kernel.org>
Date: Tue, 15 Dec 2026 15:30:58 +0900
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
Subject: Re: [PATCH 2/9] blktrace: read trace headers with a common helper
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261211043845.982773-1-shinichiro.kawasaki@wdc.com>
 <20261211043845.982773-3-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211043845.982773-3-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 13:38, Shin'ichiro Kawasaki wrote:
> read_blktrace() for replay and read_trace() for merge both do the same
> operation: read the header of the next trace with fread(), check for
> errors and the end of the file, and byte swap the header if needed.
> Factor out this to a new helper read_trace_header(), so that the format
> of the trace header is handled in one place. This prepares for
> supporting version 2 traces.
> 
> In read_blktrace(), the check for a short read was never reached,
> because the end of file check was done first. With the helper, replay
> now reports a partial trace at the end of a file as merge does.
> 
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> ---
>  blktrace.c | 55 +++++++++++++++++++++++++++++++-----------------------
>  1 file changed, 32 insertions(+), 23 deletions(-)
> 
> diff --git a/blktrace.c b/blktrace.c
> index 68c30b36..f85f6d98 100644
> --- a/blktrace.c
> +++ b/blktrace.c
> @@ -376,6 +376,32 @@ static void byteswap_trace(struct blk_io_trace *t)
>  	t->pdu_len = fio_swap16(t->pdu_len);
>  }
>  
> +/*
> + * Read the header of the next trace. Return 1 when a trace was read, 0 at the
> + * end of the file, and -1 on errors. A partial trace at the end of the file is
> + * reported and ignored.
> + */
> +static int read_trace_header(struct thread_data *td, FILE *f, int swap,
> +			     struct blk_io_trace *t)
> +{
> +	size_t ret;
> +
> +	ret = fread(t, 1, sizeof(*t), f);
> +	if (ferror(f)) {
> +		td_verror(td, errno, "read blktrace file");
> +		return -1;
> +	} else if (ret < sizeof(*t)) {

No need for the else.

> +		if (ret)
> +			log_err("fio: iolog short read\n");
> +		return 0;

This should return an error as the file is corrupted, and you need to handle EOF
(ret == 0) separately.

> +	}
> +
> +	if (swap)
> +		byteswap_trace(t);
> +
> +	return 1;
> +}
> +
>  static bool t_is_write(struct blk_io_trace *t)
>  {
>  	return (t->action & BLK_TC_ACT(BLK_TC_WRITE | BLK_TC_DISCARD)) != 0;
> @@ -489,20 +515,12 @@ bool read_blktrace(struct thread_data* td)
>  
>  	skipped_writes = 0;
>  	do {
> -		int ret = fread(&t, 1, sizeof(t), f);
> +		int ret = read_trace_header(td, f, td->io_log_blktrace_swap, &t);
>  
> -		if (ferror(f)) {
> -			td_verror(td, errno, "read blktrace file");
> +		if (ret < 0)
>  			goto err;
> -		} else if (feof(f)) {
> +		else if (!ret)
>  			break;
> -		} else if (ret < (int) sizeof(t)) {
> -			log_err("fio: iolog short read\n");
> -			break;
> -		}
> -
> -		if (td->io_log_blktrace_swap)
> -			byteswap_trace(&t);
>  
>  		if ((t.magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
>  			log_err("fio: bad magic in blktrace data: %x\n",
> @@ -697,13 +715,10 @@ static int read_trace(struct thread_data *td, struct blktrace_cursor *bc)
>  
>  read_skip:
>  	/* read an io trace */
> -	ret = fread(t, 1, sizeof(*t), bc->f);
> -	if (ferror(bc->f)) {
> -		td_verror(td, errno, "read blktrace file");
> +	ret = read_trace_header(td, bc->f, bc->swap, t);
> +	if (ret < 0) {
>  		return -1;
> -	} else if (feof(bc->f)) {
> -		if (ret)
> -			log_err("fio: iolog short read\n");
> +	} else if (!ret) {
>  		if (++bc->iter < bc->nr_iter) {
>  			if (fseek(bc->f, 0, SEEK_SET) < 0) {
>  				td_verror(td, errno, "blktrace rewind");
> @@ -712,14 +727,8 @@ read_skip:
>  			goto read_skip;
>  		}
>  		return 0;
> -	} else if (ret < (int) sizeof(*t)) {
> -		log_err("fio: iolog short read\n");
> -		return -1;
>  	}
>  
> -	if (bc->swap)
> -		byteswap_trace(t);
> -
>  	if (!bc->iter && !(t->action & BLK_TC_ACT(BLK_TC_NOTIFY)))
>  		bc->length = t->time;
>  


-- 
Damien Le Moal
Western Digital Research
