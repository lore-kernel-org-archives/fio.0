Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317009;
	b=qrgsbR5IuMLDvJImaIGsjO9jOWOpqMAoNHlY4eksRqLR3clVjGwy5Z/cbomyaJMjG3yu
	 5v3FMa29Mv1zc8Qi2e/KVWwCVPN9ETp3r7+TanNh1AES9fcGI8DV1P3R1uD2lYZ0ZjPqD
	 vMgVYnvXxwdAigppGQ2/ImUJ1yg6nWSmt0WhIkAY5yLFjDM3p8Dl5ESAqa2aM+wfIC5UY
	 o3iqvzSCCWseg7YnO6Q1X/rJe2lgjY3f4WoZfXkeIU+p9vUkaC5DVYcADB1H4vyYhurl+
	 KnDL/HY7kpvnqHbahDMbt88HjAynkUd0RvBjAAx7fO/KWu0PX/KaFTM2Fyk1wveBWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317009;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PPDh1Pb1sDRgudZbXyyrhho9ASoltd0SK+YhkKxNTqY=;
	b=DGXE8EOnz32xEO/GedHhzZYsTt1UC/OkF9NH5MePRrvUz2cvSW9MEREMs3swNDFAVNzK
	 R2XI8A8rkxdfKZ+uwKIrG+kA8xUtogUGx7dxT5AgUxlqMfm/hq3tnUacg2KBC3yrN6RS7
	 81YMk1+uFg8vHlCGNQj4TIzUOwYNwYPPhD1QbYF5F1N0Vc4ucIrqF1lu+3cu9mldQ4n+o
	 7CmIQYxKWUClnPkZ+DueMShUQLLTVx14P3J3XHo/Ylui5d280fBUKEEpKvdo24ilBA5hQ
	 yOk7pLTPCCibPP3K/13/iCKQEqNB+PzEXje6BudR0t3VtNLMXxsw6tCSiMxuHXYJ16w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnGGSCcs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A34606A339
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnGGSCcs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E011F00936;
	Tue, 15 Dec 2026 06:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317008;
	bh=PPDh1Pb1sDRgudZbXyyrhho9ASoltd0SK+YhkKxNTqY=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=hnGGSCcsmw52ErkwKinRbNTBYuph5gnANaN+Y5y8/zS2bNhs/vQYi5WlzPLl43UgQ
	 yTF+vnZr+1yLA3WU1dI1IJKMBMApUDzoZKaIF2E8AD+4hbcx+4cdsYxvy8vciVLUEe
	 qEsw6FwnjAh55/YrPzPzSrDDd1ec3AjrewGYO01q0yMnIRsppDZDITIgMtiPtt8bq5
	 USUmVQdVFn1UUKHO6vIk+VafNRR1wpcM5ZfFC4/szwOu7w4PU61lynqOuLyVXD/Bjo
	 Gp7+XvIj4vE3L3Mxr0iRVfRZikAkCkwPa3yUKq+vCciyFWmQyTj7JTqwnLFvrzAGj/
	 j/OHmOMNqXTWw==
Message-ID: <f15ed626-1672-49d4-8148-9084bbe4a4ea@kernel.org>
Date: Tue, 15 Dec 2026 15:43:26 +0900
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
Subject: Re: [PATCH 6/9] blktrace: write the merged trace in version 2 for
 version 2 inputs
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261211043845.982773-1-shinichiro.kawasaki@wdc.com>
 <20261211043845.982773-7-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211043845.982773-7-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 13:38, Shin'ichiro Kawasaki wrote:
> Currently, fio always writes the merged trace in version 1 format. When
> an input is a version 2 trace, the information that only version 2 can
> carry, such as the upper 32 bits of the action, is then lost in the
> merged trace.
> 
> Write the merged trace in version 2 when any of the inputs that have
> queue events is a version 2 trace. Copy the whole version 2 trace,
> including the padding, so that fields added in the padding by later
> versions of the format are kept. When all inputs are version 1 traces,
> the merged trace is written in version 1 as before.
> 
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> ---
>  blktrace.c | 19 +++++++++++++++++--
>  1 file changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/blktrace.c b/blktrace.c
> index 233b43ad..93663d82 100644
> --- a/blktrace.c
> +++ b/blktrace.c
> @@ -831,10 +831,19 @@ read_skip:
>  	return ret;
>  }
>  
> -static int write_trace(FILE *fp, struct blk_io_trace2 *t2)
> +static int write_trace(FILE *fp, struct blk_io_trace2 *t2, bool version2)
>  {
>  	struct blk_io_trace t;
>  
> +	if (version2) {
> +		struct blk_io_trace2 t2v = *t2;
> +
> +		t2v.magic = BLK_IO_TRACE_MAGIC | BLK_IO_TRACE2_VERSION;
> +		/* pdu is not used so just write out only the io trace */
> +		t2v.pdu_len = 0;
> +		return fwrite(&t2v, sizeof(t2v), 1, fp);
> +	}
> +
>  	trace2_to_trace(t2, &t);
>  	/* pdu is not used so just write out only the io trace */
>  	t.pdu_len = 0;
> @@ -848,6 +857,7 @@ int merge_blktrace_iologs(struct thread_data *td)
>  	struct blktrace_cursor *bc;
>  	FILE *merge_fp;
>  	char *str, *ptr, *name, *merge_buf = NULL;
> +	bool version2 = false;
>  	int i, ret;
>  
>  	if (!td->o.read_iolog_file) {
> @@ -926,6 +936,11 @@ int merge_blktrace_iologs(struct thread_data *td)
>  	}
>  	free(str);
>  
> +	/* write the merged trace in version 2 if any input is version 2 */
> +	for (i = 0; i < nr_logs; i++)
> +		if ((bcs[i].t.magic & 0xff) == BLK_IO_TRACE2_VERSION)
> +			version2 = true;

I think we should check that all logs have the same version.

> +
>  	/* merge files */
>  	while (nr_logs) {
>  		i = find_earliest_io(bcs, nr_logs);
> @@ -937,7 +952,7 @@ int merge_blktrace_iologs(struct thread_data *td)
>  			goto err_file;
>  		}
>  
> -		ret = write_trace(merge_fp, &bc->t);
> +		ret = write_trace(merge_fp, &bc->t, version2);
>  		ret = read_trace(td, bc);
>  		if (ret < 0)
>  			goto err_file;


-- 
Damien Le Moal
Western Digital Research
