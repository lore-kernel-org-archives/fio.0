Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796175944;
	b=wWM5Mab2l1sZ0+vCVkk3vyQB9D2rGxKKADRiQlHzrYDW/LFncR8dYgsFAhFo4HuAAvtj
	 gNfVihxcfqywbi8CBVQpzxr+QS0dhjNwnmGue/+G4xMe6dKxOZOskjMwc3CYuDhn21nZV
	 psOHbVbJs07WdOPSr9+LRyL5UkfQR1XkMeaOao9fdssxs9FkimlNxfgmMZDyOyrbHoSyE
	 VOCzJRZfquMm7rP+QWOifFotS5DU4Xd3NSkwrMin4UJJ4BNeRlhiCzF5+Ilj1n1W5GbOo
	 bVcdzQqU6piFkt+oDFgWC1c+mqK6jvyqtKBn6SEOn9jur71vHXJ8goRhP4TRQrBNCgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1c34n66vC0adH4/1GpB4+vwRG2VqB03OCI25NG8YS1s=;
	b=SP8DcKrkD2X7/8zkcz87Vm9eXSKScSOP89wJnlbLrGxwAg1p1c2/rVHYPz806k0C9t+r
	 iXZT2HEXj3li8XJA/eJ9prbg0oL9oBR4FXio6yBJ60vkqR2g8xrf9KwJQsf5bmPgeT/FL
	 D0osHCWdHiuDrDDjBVG9Dbv8XYRNYWoefb3Pk9sG1SQGDksA9HDi6tBw9mImy9xf7d0/j
	 gnuBMl1ZBcyAUMhKba/D2L4jgfi8X9+oNpFj5cAAULoGUHhTJ7Bg75nASJwDac7ce+Ipo
	 ko8BEYaWwgu1Run+eHAAQbEc3fZa02oDoKLbeZBRThgePo9g8/2Hdqr+TALL0oEtB3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4xZJYmz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8C6606A31A
	for <fio@vger.kernel.org>; Wed,  2 Dec 2026 01:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4xZJYmz
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3adfc004920so120196691fa.3
        for <fio@vger.kernel.org>; Tue, 01 Dec 2026 17:45:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175942; cv=none;
        d=google.com; s=arc-20260327;
        b=JL3wp2je3Z8+o8qQBDV1KtzWqPqSm0LTHMMii0ad9r/sbXcjXRq/4TVw2pxZbqJtuF
         ahk2FXuQwGSKEjaqKzzJBG94qcjLZ7a2lnisDuO8tS2LZiK3IxWxnFRQia7f7x+fQ3UQ
         1RcnzFsKP4fYDPlwkikmqcMBHhjRn9J1zFJjpCUaXAOvkPNUWBbmYTURs9zwFKpfYY26
         qG0s1aeDfcxYUyMZedLHsI+D0j1cxdsxNdduOSAlgjs2wf4yiknLRsIGq76apVnG9p/t
         Flwd1s+6YMYVcu+i3js/OBiDZN62Gea+Jepn/H7Poi3ylGQdiM89j6aO+15knwZtDQI6
         1kPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1c34n66vC0adH4/1GpB4+vwRG2VqB03OCI25NG8YS1s=;
        fh=gL87eSS4wBti6cZNwPiXv6/aOCcYnKaiDV7C9q1zHRY=;
        b=Zq+lUuIGrpHT2hqMKOSh0zlg2sqCTqgPaBparRozT9Nlo9aFVcsPbTisPL6zNe/9pu
         e+Iv5Fy8BtODcjtvgV2pBb4D6mEESVyX/EKI3tH7ooP9fMMjZ8hV2oP8+MWSA+M1t8Mm
         nmKnB4qO5mHdO7fRnHFwb505AZRdCZyY9ccnzGzmXgZBr+ynWjycndOoKLFx7f2ifoba
         U7Wxn2n3/gvKa+zkOnNMa7AwumXza1TkHf79MIe6btgJrJU1qQmsMohASJf//vnY2OCU
         DOMO4+r3yZugmNUel1AJM+frVKgps7YP9PGmRR/2Qfz/tfmnbMgktfISYV19LGpcmYnK
         3c0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175942; x=1796780742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1c34n66vC0adH4/1GpB4+vwRG2VqB03OCI25NG8YS1s=;
        b=w4xZJYmzuVy1DaIyp07y54Dq+lpRS+Y6KB7nxQYn3/FNbcMYKSifsN4jv1H7pr+5H6
         DlWnvL4jh/0yRzO8t85W3CK9SbXJlXwP4m2VV9W0o0suXVWiPeLY8bO8pcWDwcO3oFCW
         X3iObYraPK2Kn9A0IKc6sGgCbWY8/4Is2XVWuMWh4k7ZEp00B21aQcNcwmhcZ3Qghvvz
         74/GUVxISNNGzgnjNi/mV7vhT6zidW7ELk75IWf1z9/hGJKtwzK7H1BrNbuL570iVFGv
         HYlq8a53wsXl0bFdacUfJDGHyAVj51bUxOGJAl2WlSOxLNN2kvAyYoZG7psNPuh3TuXh
         97UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175942; x=1796780742;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1c34n66vC0adH4/1GpB4+vwRG2VqB03OCI25NG8YS1s=;
        b=UiUoRg9JlUb7mRglOHGEMrR9Z4BMitNN5pUOkkWC0k/5QAhDozetysgWyXyAvrgpog
         DWEtjMlZVqXQH8ixXDZDRxw/1g2+9Lv2kjB7qoQ1wbgxLaknzQAZ8hYAGhPzRndDjqIS
         ICh6l6mnmhV7kaRhQHlszRdWkUqMmyifYdBYWgbv7kFBsi/0EqBnZlSdP9nPUV0uWNMO
         Aq1HOSYkCC49El96ovtt/h/NTmSRqKP4k/PVf38GyU/2epR7pdoLaOhtybCMmI/v7UOI
         wdmjqq7oybBcQQGrpSd0lOYTn3wJy2Bj4ith4VmY3KQfsGwWpsRQmlVui7kNG+XRtA17
         566w==
X-Gm-Message-State: APuU4Z94B+aQR61zE4ZVqJGN4LstD6mULRnxt6IgnUIglhILvS5HKaJE
	vqMvG1Db+dnRFl3R5OsvktEjP05KuyPGr/DerCA+q4fqGV4iMQnpF6Fq/mKEhy0ZKuSMpzOpMLH
	DG2bY0b3I5C41yBvC0SSfmHcdK1phDnI=
X-Gm-Gg: AZFdTZdUEyqYcdOnCPlnYlRtOCgPY9tfOpd2G2aWUjnbnh1ca3KnZyw2Wh5/U7Uc+8o
	bTaMXD09oH8D5/1nIosRpKBkDMU1OXVuItGT2XpEywJdknkEImLHqBlhvSya/ZeQ1P6Z33exq+f
	7gyTsUD4nEPUfsCH+Q0gb/rkUDi7J27wqL1FQgquOORrUPaq2qdM7QwK3CO4kplCohKHIL/gQFv
	wxjnzYskAJtXa/D4lZgKwhtR/5fZxq54MEIwh7ZrhK2V6ZpO6bqnM7JABujWyEaPcOLka9FHWJG
	BIMwxbQqLOyeHWg6Rekku80Tz5lgOU43bHmAWpesjSeLdhX/JRVs7lHQ05AXUdOVFBuIet0sBvb
	r1Q5PUkpgOHIO3Tg1cZuAXyfcI3dLg6uG69jgX2twvQ8FsYPnrS6C8Gn5PZ7P8ur3Sw==
X-Received: by 2002:a2e:bc02:0:b0:3ad:f36d:41ed with SMTP id
 38308e7fff4ca-3ae7fa19f9cmr131266451fa.19.1796175942013; Tue, 01 Dec 2026
 17:45:42 -0800 (PST)
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201233801.400379-1-dlemoal@kernel.org> <20261201233801.400379-3-dlemoal@kernel.org>
In-Reply-To: <20261201233801.400379-3-dlemoal@kernel.org>
From: Vincent Fu <vincentfu@gmail.com>
Date: Tue, 1 Dec 2026 20:45:29 -0500
X-Gm-Features: Aa3M54ofYJyuKI2jcLw0xCm7VWQh4AVcSy6k5OS0EuhpOeOI2lDMbC58LwWiSik
Message-ID: <CAOp=CX=dRkKQRQ9ZuH+4Hsg436ffK7kdQr5wCWssWoLuE49dVw@mail.gmail.com>
Subject: Re: [PATCH 2/2] iolog: fix iolog_items_to_fetch()
To: Damien Le Moal <dlemoal@kernel.org>
Cc: fio@vger.kernel.org, Jens Axboe <axboe@kernel.dk>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:38=E2=80=AFPM Damien Le Moal <dlemoal@kernel.org> =
wrote:
>
> When replaying an iolog with read_iolog_chunked=3Dtrue, if the iolog
> describes a workload ithat has very low IOPS intervals (IOPS < 1),

that

> iolog_items_to_fetch() may return 0 due to the IOPS calculation it does
> based on the last time the iolog file was read (td->io_log_highmark_time)=
.
> This causes read_iolog() to do nothing and the job to end, even if the
> iolog file is not yet fully replayed.
>
> Avoid this by returning the defualt 10 items (now defined as

default

> IOLOG_DEFAULT_ITEMS_TO_FETCH) when the calculation leads to a value that
> is 0 or less. When the iolog file is fully replayed, read_iolog() will
> still do nothing and the job end normally after replaying the entire

ends

> iolog file.
>
> Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
> ---
>  iolog.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
>
> diff --git a/iolog.c b/iolog.c
> index 54fb8283b766..824764bf34a6 100644
> --- a/iolog.c
> +++ b/iolog.c
> @@ -418,6 +418,8 @@ void write_iolog_close(struct thread_data *td)
>         td->iolog_buf =3D NULL;
>  }
>
> +#define IOLOG_DEFAULT_ITEMS_TO_FETCH   10
> +
>  int64_t iolog_items_to_fetch(struct thread_data *td)
>  {
>         struct timespec now;
> @@ -426,18 +428,18 @@ int64_t iolog_items_to_fetch(struct thread_data *td=
)
>         int64_t items_to_fetch;
>
>         if (!td->io_log_highmark)
> -               return 10;
> -
> +               return IOLOG_DEFAULT_ITEMS_TO_FETCH;
>
>         fio_gettime(&now, NULL);
>         elapsed =3D ntime_since(&td->io_log_highmark_time, &now);
>         if (elapsed) {
>                 for_1s =3D (td->io_log_highmark - td->io_log_current) * 1=
000000000 / elapsed;

Would you send a new patch 3/3 with the above changed to 1000000000ULL to a=
void
arithmetic overflow?

There is an outstanding PR on GitHub with a similar fix but it has been 3 w=
eeks
since I provided feedback and the author has not yet responded, so I'm happ=
y to
take this patch.

https://github.com/axboe/fio/pull/2178

Vincent
