Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316830;
	b=FeWu6QocGJOAxYCv1w8PfKRqyPjHB3Co7cfGfM5X4dgufyy2aI0LpCpnAxwW6rmMa5C6
	 qi0mtGlutpyMzEYsbI78EIeTNy3g63Pc/anfsz9NTlMcu3BkskAXDOMHLxV2awBW8Shqc
	 3LN0ZcZsUQD/Yl0U58r7Dq8cur5oiHBeI/Ns2cjXlM218GIT2GiKd7ryQMDm3o1VNgjtv
	 aHUqqYG67iIPWW5bp21A4FTsf03sRsMlqrYWiSGGca8Cn9LFJO+k5xM49g1QOw1VFlKLW
	 Mk3dq5l7rmGSTsoCkSSiS4QSi7wvhK80EaWmpnDGfcDq9FzU026h+aE9OVhBRgkoK7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316830;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SjGDMTi5EkxmshUgiNP+QpXrkbE1Ii0V7bYt5ogPivw=;
	b=zSqb2t2UyHJaInz0iENp/OcnWFrvvOy5VGFGiWNzz22ICxgmgZTIMNpb+31h70Qu986I
	 eipZWl6f/+FhawPXry9fz/LeiLVQiaRl0RrWzJQE7gXCYQGtJXO6NAkOhOrDhJLoRJj2m
	 0EsnQKdtf3PfSEVwvBB1dtDUXbd3M5jH2z6udsAxFJLLOCRIQgH48eC17n0Ph50sUkNX8
	 RZkrMxGnx4JLPN3l8yZ+PF6hkvn92rBLmk2sDraW2LpCPxCMWqrEI+Xd+vrkco+QCoYPS
	 zae3TTzpqcpcehoOfpzMOcnZFM5MdhzotCtMdeGWsug7fAzjLwHwMjI9jzaGfe7IfBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOrYl1p3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0E9606A699
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOrYl1p3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1D8E1F00936;
	Tue, 15 Dec 2026 06:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316829;
	bh=SjGDMTi5EkxmshUgiNP+QpXrkbE1Ii0V7bYt5ogPivw=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=WOrYl1p3Mf4CjZN7AiF5evo532UG11pMlojBTAvgETXwYtp64gdB9/u9wbtdPypWR
	 noeM4AZBMSXHS42ykKWn1Dk125npcL/gXGBslb2GfynwKI3b3DeIdkS0dGcjDbg0z5
	 9b5NRdGqj7w4mGD+HVjzQ/3jC7Sr2E9J18v8+raZT1ILz+F0T23ldaj2WgEQKaCmn1
	 54Emmt8sPHIPatFY2/f75fAXKVjTO905BBwmxWLvCA8pS3E/rvN48boshk6UTwTzVR
	 ji1uQpP0sBZNKCkD7z9FKLeTFnsr/HWs/nkVjo0RImQEYo4RekcCo2MjeWnipGHFLp
	 QG0RnXjFVwsOQ==
Message-ID: <f6da2b44-1d6e-4e62-85dd-166844c7e69e@kernel.org>
Date: Tue, 15 Dec 2026 15:40:27 +0900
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
Subject: Re: [PATCH 4/9] blktrace: check the magic and version of merged
 traces
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261211043845.982773-1-shinichiro.kawasaki@wdc.com>
 <20261211043845.982773-5-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211043845.982773-5-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 13:38, Shin'ichiro Kawasaki wrote:
> read_blktrace() checks the magic and the version of each trace, but
> read_trace() for merge does not. To check them in read_trace() also,
> move the checks from read_blktrace() to read_trace_header(). With this,
> the merge fails with an error for an unsupported version.
> 
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> ---
>  blktrace.c | 25 ++++++++++++-------------
>  1 file changed, 12 insertions(+), 13 deletions(-)
> 
> diff --git a/blktrace.c b/blktrace.c
> index 92d28226..2e530f5e 100644
> --- a/blktrace.c
> +++ b/blktrace.c
> @@ -418,9 +418,9 @@ static void trace2_to_trace(const struct blk_io_trace2 *t2,
>  }
>  
>  /*
> - * Read the header of the next trace. Return 1 when a trace was read, 0 at the
> - * end of the file, and -1 on errors. A partial trace at the end of the file is
> - * reported and ignored.
> + * Read the header of the next trace and check its magic and version. Return 1
> + * when a trace was read, 0 at the end of the file, and -1 on errors. A partial
> + * trace at the end of the file is reported and ignored.
>   */
>  static int read_trace_header(struct thread_data *td, FILE *f, int swap,
>  			     struct blk_io_trace2 *t2)
> @@ -441,6 +441,15 @@ static int read_trace_header(struct thread_data *td, FILE *f, int swap,
>  	if (swap)
>  		byteswap_trace(&t);
>  
> +	if ((t.magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
> +		log_err("fio: bad magic in blktrace data: %x\n", t.magic);
> +		return -1;
> +	}
> +	if ((t.magic & 0xff) != BLK_IO_TRACE_VERSION) {
> +		log_err("fio: bad blktrace version %d\n", t.magic & 0xff);
> +		return -1;
> +	}

OK. I am starting to see where this is going. So I think this definitly should
be squashed with patch2 as otherwise patch 3 does not make much sense to me.

> +
>  	trace_to_trace2(&t, t2);
>  	return 1;
>  }
> @@ -565,16 +574,6 @@ bool read_blktrace(struct thread_data* td)
>  		else if (!ret)
>  			break;
>  
> -		if ((t.magic & 0xffffff00) != BLK_IO_TRACE_MAGIC) {
> -			log_err("fio: bad magic in blktrace data: %x\n",
> -								t.magic);
> -			goto err;
> -		}
> -		if ((t.magic & 0xff) != BLK_IO_TRACE_VERSION) {
> -			log_err("fio: bad blktrace version %d\n",
> -								t.magic & 0xff);
> -			goto err;
> -		}
>  		ret = discard_pdu(f, &t);
>  		if (ret < 0) {
>  			td_verror(td, -ret, "blktrace lseek");


-- 
Damien Le Moal
Western Digital Research
