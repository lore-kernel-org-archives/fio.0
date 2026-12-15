Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316088;
	b=RoFynYN2G5Z+zD4uUv9Ovh2nGcqhcBBKiMFLqC6p0cCjFeyKMyYoOsHnJNBBxdkmYkJj
	 9qBJGKKHImSudEM4xqH+mh/55x9KZsXkfsngMJodvNjweIa7E/FHg4CbvYe0jEmnWMv6e
	 XB9v0LZvqb17nf0B9tFyK5RWnves1wKZsia++P5Gqx3LrsWoYMFiH1YULNNEzzZouCi+1
	 LvNRPJseVdlNfHyaIqiqZhNM3L1mc0rty/ouS5s3J1OUrhLDKIJnVaSRrd5hXnIbLi0+y
	 Jh6lNVL2Hz8ip1kU5yF6fbNmPEJC9537hcjI6wdefrnV4rqZND+8WLfTZqdqwx2XLBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316088;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=riBz4Hlnb+vR8FD3aPHcw0qxbwAQQwHmBlbNXI4yGsU=;
	b=Hz6c/mzIAPfgEUwc6u8LhiFcwsUtfOoeIXcLCIwILMYMINK0Qm0l1PsmeDmHP1nS1/0+
	 bfogGUt7oH9LT0+UlKlsDkO/qLNfkJm2og+GuzeBB11nA/r+mjUZ5WiTxkJWnLRfFNdCr
	 Zwu2+XmRqU21Uf2XyrrMiW0sm+P5HqWYEXyNz7rbDKqBV1ppgQ7UbmkRsPgVgnMuDb/5I
	 eiASaXyI3NGLBLrSJ4ry4X8A7xjZY3d4ZE3RJvGUvtVWEqVpB2W0yBQ9QdbuE0LAoVk7E
	 2njhA7N5SMp2RhUXsA3LfJ99wmWwzzwmw84suRhcPae31836ZkT7K6qzsA+mbKBEQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qw/gsmU9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA94B606A31D
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw/gsmU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D12031F00936;
	Tue, 15 Dec 2026 06:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316088;
	bh=riBz4Hlnb+vR8FD3aPHcw0qxbwAQQwHmBlbNXI4yGsU=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=Qw/gsmU91XLelrpwBv7mt2FaPPTnNinMTDKH+pk+ZpniKzJCYtYH4AqWt+UKHmFUS
	 eqqS8VsR9vQMopETJ5jC58kaYoliKvwlHCaqLoJW561pLHbMo4LT0g1iCCjeJO4hpr
	 A7fh/KCOXmK84V/unUt6GQwQ/91tdWU3guaEiHHi3uuKL19qs35tQQaea5n5gtH2h6
	 k/TnqKxEtP96x2Ufprh6L19em3ec5hc+hEmPvVWgDo3Jylxr97eFKGv//9ocxaUBM6
	 /0YIGesvvzG6gGz/D3mIYJ1hLfntjTqy/yGwL9engrjYab3mkxRn0aobPm3Pv6JTQt
	 CkXF//Iz0xx6w==
Message-ID: <8d92088e-730c-44a0-954c-c42edf63579a@kernel.org>
Date: Tue, 15 Dec 2026 15:28:06 +0900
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
Subject: Re: [PATCH 6/8] blktrace: ignore a partial trace at the end of a
 merged file
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261127064027.1909326-1-shinichiro.kawasaki@wdc.com>
 <20261127064027.1909326-7-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261127064027.1909326-7-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 15:40, Shin'ichiro Kawasaki wrote:
> When a blktrace file passed to merge_blktrace_file ends with a partial
> trace, fread() in read_trace() reads only a part of the trace, and
> returns the number of bytes read. read_trace() checks the number of
> bytes to see if the read was partial or not. However, this check was
> placed after the end of file check, so it was never reached. Instead,
> the end of file check returns the number of bytes read, and the merge
> writes the partial trace to the merged trace. When fio replays the
> merged trace, the partial, broken trace causes an unexpected I/O.
> 
> To avoid the broken trace, return zero at the end of file also after a
> short read. Also print an error message to report the short read.
> 
> Fixes: 5ab088aa50ae ("blktrace.c: Use file stream interface instead of fifo")
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> ---
>  blktrace.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/blktrace.c b/blktrace.c
> index 00008d16..68c30b36 100644
> --- a/blktrace.c
> +++ b/blktrace.c
> @@ -702,6 +702,8 @@ read_skip:
>  		td_verror(td, errno, "read blktrace file");
>  		return -1;
>  	} else if (feof(bc->f)) {
> +		if (ret)
> +			log_err("fio: iolog short read\n");
>  		if (++bc->iter < bc->nr_iter) {
>  			if (fseek(bc->f, 0, SEEK_SET) < 0) {
>  				td_verror(td, errno, "blktrace rewind");
> @@ -709,7 +711,7 @@ read_skip:
>  			}
>  			goto read_skip;
>  		}
> -		return ret;
> +		return 0;
>  	} else if (ret < (int) sizeof(*t)) {
>  		log_err("fio: iolog short read\n");
>  		return -1;

Hmm... Shouldn't you move the above if up and have it be the first thing
checked? The read is "ret = fread(t, 1, sizeof(*t), bc->f);" so we should always
get a full record of sizeof(*t) bytes. If we do not, we should return an error
as the blktrace file is corrupted. Your change only warns about the corruption
and returns 0. That is a big change from the intended original check.



-- 
Damien Le Moal
Western Digital Research
