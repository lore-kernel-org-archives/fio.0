Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130009;
	b=TIm92f3xcwk4EgtUm6jjeDR5XR2iJZuT72cI9lSil5t026005pFBcem6uSsSJFDr25me
	 Ahd3xkyFRX/EGAEyZck5cGxjP7gv2zJjRQFke/Dk1++Pgw0NL1s+jTEPwlcaQ4mNyMIUG
	 PS0cK0ugnhRJ6H8shVNLGrPdrhxvC6QmMnLPquo6xUMR72aY5dPsbx/z6i2B+6WzYAcvQ
	 0ebtrQmKv9FbZW7jMfcDE3kGc75obkmaifJ00dJGtFs63tE3aRNrL3G4485yisxLGqJGB
	 FpYDohN3VxjKYTTUiE9Xpn18B9RH73+qP60m0DklrnaCJ4b83vfvyjGm/Q2L8m2GgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130009;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Subject:From:To:
	 User-Agent:Date:Message-Id;
	bh=7Q+AIsSuwbKDwMmkoxkYpniQGPFJjIivNP7wCcGh778=;
	b=bJ18sHSJj9goNko5igRTo8BpG3reI+SXv1Ggwi3Xtj7sj3sBN48lKFssiey4KL7My5Gi
	 EtJgUtBYcsIjOg8u4jyJnicEsHSHNLLkU027wrFLCGAo2cZBHnoht3/Gsr4WGukDxVMVP
	 KwZdrw8UB6/nIuoD0NUJgZx2hf44+L9aoqH/A+pdS/69lJKZLqKz/g8E0ttYSIxsZZlhv
	 HCY86fhk2/0il7PKp7P9TJ1y+/wi+30ok7wdmcO5SbjbZuOYAho1MA2PtWP9wPRC/7k//
	 2BYxQO0p044yTELoMmsg0Yv/48GOJLhjXjFh7Rb7XyQtYpvhaWFLojWXUb0tCaFFiIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.dk;
	spf=fail smtp.mailfrom=kernel.dk;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=JkF7RJVl;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E51606A320
	for <fio@vger.kernel.org>; Tue,  1 Dec 2026 13:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E51606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=JkF7RJVl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Message-Id:Date:To:From:Subject:Sender:
	Reply-To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=7Q+AIsSuwbKDwMmkoxkYpniQGPFJjIivNP7wCcGh778=; b=JkF7RJVlfTofxIRaNpmZLpoAhM
	RaezpHs19asUMYh2MJXmrRErVaXOiM4tE62myW26Ry0uXdPCAyJ9OsCW1J0Haxu+3BFzeKPkYaVCP
	4WQ6n7g61u5pEeiHgTfa5gJkosyU5c34+J5l55YCnGpESWZ8U4058AXjBYJhg3jUhj9i8i2oHf7oi
	k06dkgueA1JP3RNt+N0N3epeZ1LshVXq3RDF1Huqasj/wi3UXAQ8QoPmI17Hyezbfdmmgw3EjMjAN
	wOEgdiGj0DX/WqpNiZ2mE84y8XjSyQvHAMb6oMZf7/t/7PeQySKr5zZZvNTDiv4JtoueNEjr3up75
	SyOCl2WA==;
Received: from [96.43.243.2] (helo=kernel.dk)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNSm-00000007VFD-2Ay7
	for fio@vger.kernel.org;
	Tue, 01 Dec 2026 13:00:04 +0000
Received: by kernel.dk (Postfix, from userid 1000)
	id 1D5EB1BC0159; Tue,  1 Dec 2026 06:00:02 -0700 (MST)
Subject: Recent changes (master)
From: Jens Axboe <axboe@kernel.dk>
To: <fio@vger.kernel.org>
User-Agent: mail (GNU Mailutils 3.17)
Date: Tue,  1 Dec 2026 06:00:02 -0700
Message-Id: <20261201130002.1D5EB1BC0159@kernel.dk>
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list

The following changes since commit 4b513f9591cc858c03bf9584f6aad3c3a40869e4:

  doc: synchronize zoneskip and io_size entries (2026-11-24 12:09:47 -0500)

are available in the Git repository at:

  git://git.kernel.dk/fio.git master

for you to fetch changes up to bbaaade1e3e0f6b624ae48429df67df3c9764070:

  Merge branch 'fix-memleak-filename' of https://github.com/mmkayPL/fio (2026-11-30 13:25:29 -0500)

----------------------------------------------------------------
Mateusz Kozlowski (1):
      filesetup: Fix memleak of filename during shutdown

Vincent Fu (1):
      Merge branch 'fix-memleak-filename' of https://github.com/mmkayPL/fio

 filesetup.c | 1 -
 1 file changed, 1 deletion(-)

---

Diff of recent changes:

diff --git a/filesetup.c b/filesetup.c
index 0f8c4d74..727d0853 100644
--- a/filesetup.c
+++ b/filesetup.c
@@ -1726,7 +1726,6 @@ void close_and_free_files(struct thread_data *td)
 		fio_file_free(f);
 	}
 
-	td->o.filename = NULL;
 	free(td->files);
 	free(td->file_locks);
 	td->files_index = 0;
