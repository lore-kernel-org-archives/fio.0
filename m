Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316294;
	b=F3oO/CIyZN+i2lVSxV0IIQAdvaeQbAcfrqXoRSiOwKoMpeA2UTeCZ58Zt9QBLaeJz5sW
	 Ss8Gglnsj+Ca+C3D5BqOjdAb16NPbce9SsrIkLgMpL+0FuqAVZGFoCeMIokxBi8zr0UVk
	 Nijn2quEZ06dky6Mz+PCb1PCyIKZtSG5w6XczRgAYc4LiI8Jt9krdg4z3J7chG6C+W1z8
	 ha9eKDGlb4DSa4Mew/+eJOYmR7xN0nte1Q14bLIKTIhy2X7eXnJPLQbN9hyvV0Xt1kX4D
	 fnRCQScYxAVC7OMxBFVp3YlUXH8AIEuOzhTA89iS4HRCXJF4ucKtPLrE41I7YjTP4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316294;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=IqnLeO7yZKIVdJz9MWOkEyZjwtfaEeQSGbOn65Uqp1M=;
	b=lBriovdLctCNaMvJt7gVYxSFgK+VZR+ZwWC2ghofKdQ7rUGsRYzYf9slSGzOPiM5Ry3b
	 u7m2xkbjJnk2hK0JToRDTLRUcdBJU4Fg0RqZriDu+k0ROcezaOJktEVCT/8qdL8VPw6ET
	 xgRte4ej05Fx4eS+g5R3uMEv/3nsWwh1cubjyyphgcDViE8u35IVgIIPG1A/APlXEt5n4
	 ccrJuLwLfvsB4F/gIvkDUaaC/ZQG3Gf3DXe6CfsWWFSyq0wfcjnuz4d/Fp6dFph4Egr6s
	 Il5msCNy8IqtGZMrhD/8d3/r1pMdZHaYrO0eys9hXRoT4KNnNFbEO7nwTN8tblnlsAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QuaB/8sa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A24D606A31D
	for <fio@vger.kernel.org>; Tue, 15 Dec 2026 06:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuaB/8sa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1281F00936;
	Tue, 15 Dec 2026 06:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316293;
	bh=IqnLeO7yZKIVdJz9MWOkEyZjwtfaEeQSGbOn65Uqp1M=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=QuaB/8saRt+taRHs4+8tQg64uSnrWewG1+DMOZV52G+IwP0gPIwHOPNGmr3JR4VZ7
	 QpTxnsjxA3mavQbnrtgloMAeAZ9W0sQJKOB51tBH02PkhWkS+qoFCNdAGrVYeqJve4
	 iPvfuEwqK1pTAbyVJYyeVltAzWTDhglzDx4PcMfPIpT3gN1QLt7gznxq3yBvT3Bjrt
	 mkUw+noF3q0QcQYHKgFY3tvtHIQWat7O4Et+PGiNVv+cBMxr7myZiwleg/UwvObAy1
	 7ZHnxqaguchumcyvhPDUyt+KWlpHEpC958sDpvosURKtz4W3eI1g8BWqWAD3P1jGC3
	 tAHta93KamSbg==
Message-ID: <ea338ef4-0c74-44c8-a6d7-ceea7a337454@kernel.org>
Date: Tue, 15 Dec 2026 15:31:31 +0900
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
Subject: Re: [PATCH 1/9] blktrace_api.h: add struct blk_io_trace2
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, fio@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Vincent Fu <vincentfu@gmail.com>
References: <20261211043845.982773-1-shinichiro.kawasaki@wdc.com>
 <20261211043845.982773-2-shinichiro.kawasaki@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211043845.982773-2-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 13:38, Shin'ichiro Kawasaki wrote:
> Linux added version 2 of the blktrace format, struct blk_io_trace2 with
> BLK_IO_TRACE2_VERSION 0x08. It allows to have more trace capability such
> as the action field extended to 64 bits. blkparse writes this version by
> default with the -d option.
> 
> Add the definitions from the Linux uapi header, in preparation for
> supporting version 2 traces. No functional change.
> 
> Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
