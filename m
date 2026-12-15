Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315516;
	b=QnGtLoPeqsdt0jZgVW3B+y/6fyTKrZQwgER1uel7WtHlXHMRjEw0idsXNeOurawLN7OI
	 APlBQwwFB1mv78aTtN/dCDBqDGVnhUchHUhvRTU7KScnHmPI/YlDjlCD8x0dO3/XtJaC8
	 vbaSV+63YiHHZBHAWrpXp6Rb7e8mf1QOVumslSwv+aRRquM3BkTDlfjqmlqpqrymjsc4T
	 e6i1Z0QbdnWHzZWG9rf6PC2avbuZW44SF7x8MtVWf3xJeUdIwO/sOxzGfRPXQ1WIdgJ2w
	 Sj/4Naxf3BDzTPBiYZAPM7YjHyIpAK4/uBBJx891aApGTUrqjv9KLWihIkWn3od4mgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315516;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=W86mdopUZyZCJUm2TarSkKnNMHb+Hp2yC/uXycncQ9M=;
	b=J96TV/+RkZ9dF1walbrhv5IQ6XHl2PUGLG+pJH9k4yCJoBl9H27Mr790Xe2MgVT17zvx
	 zsiIE0ItKSe+s0pcEhZnq6QJ/Am5FKR07XoMg1pZ1GwBE0wfN00C3fkbQRhfpxF98fbr6
	 F3Ra+0KAhQJnwQdTujna0bXL1KQBvB7H3y1qUj7hizy71wv8gqcikCS8EhsX2irBt7bOS
	 YC6cdD7osUS9Z/u1+rc5alQMzLggt/7QaVyYFONijT7cLB5lfMrx5liZsdoRMninahZlC
	 zQIwbtsaJjFM17SEqQHvdR7ND7V3jadmdKYQ0xSzzZBbqjHV3bQ/v8J6YRelzYJp9PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zys5ksn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C64606A31F
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zys5ksn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1521F00936;
	Tue, 15 Dec 2026 06:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315515;
	bh=W86mdopUZyZCJUm2TarSkKnNMHb+Hp2yC/uXycncQ9M=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=Zys5ksn+zHxOJd4N70CtFWkWj88z/GDoHRWC8/4wiouTR1aOh441DdYpmGP/Qy0SR
	 hD4ZfSIOfKz8zBVEsmrXR0lYHgdMgx9YrOUarWSvyKD5Nuxn/BCsOYt7ido15xe9BQ
	 OXV855NhJ2uWjufDtEO2OJ5YSup6X4+wjds3gxVzUnfPlOnYRdSt8OAByo/n+IkM5x
	 W68wMuYwhPACRhTwzJgbz4x5+c0B79mKURXoZkfVFe+qGDO1TwJcm017QE/Wt0+syf
	 KE1GHQ9jeqW2idsHJCUsf9qUhWuJ73bhkYKFofCiME7EY0QU+pNm03CV8z3B62xfIN
	 LI3/R44lYaxGA==
Message-ID: <a852e62d-80a4-4944-8a4e-180ff22700b4@kernel.org>
Date: Tue, 15 Dec 2026 15:18:31 +0900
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
Subject: Re: [PATCH 3/8] blktrace: fix trace rewind for the
 merge_blktrace_iters option
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261127064027.1909326-1-shinichiro.kawasaki@wdc.com>
 <20261127064027.1909326-4-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261127064027.1909326-4-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 15:40, Shin'ichiro Kawasaki wrote:
> When fio merges blktrace files with the option merge_blktrace_iters, fio
> rewinds the file position indicator of the blktrace files using fseek().
> When merge_finish_file() does this rewind, it does not read the next
> record. Then the cursor still holds the last record that read_trace()
> read, which is the last record of the file. This last record is written
> to the merged trace. If the last record is not a queue event, it is not
> replayed as an I/O. However, read_blktrace() uses completion events to
> probe the queue depth, which is used when the iodepth option is not set.
> Then the additional completion event can change the queue depth of the
> replay. If the last record is a queue event, the event is written to the
> merged trace twice. When fio replays with this merged blktrace, it
> replays the unexpected additional I/O.
> 
> To not write the extra record, move the rewind into read_trace() from
> merge_finish_file(). read_trace() now returns zero only after the last
> iteration is done, so merge_finish_file() only needs to close the input.
> 
> Fixes: 55bfd8c81c25 ("blktrace: add option to iterate over a trace multiple times")
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

Looks good.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research
