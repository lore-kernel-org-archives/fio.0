Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598812;
	b=JoAeLQ77K8/zfvo8/iCpC63f5sisZP4rd51NguazJRIblCA3JGO9PkBYU4QIQVENGLW/
	 I5hMI0uaKanHDKFNg15U/hC1VbC9mzf6GEXkb5v/nTnlmyq9qM1rPuxZNQUNEBfc8NEeT
	 zfu6zs7xx7rT5dyz+fF/Za8jZSOnlAySJnmcfhS57xfu+B/vNmdfZ1pnwGPOoSVIobmKL
	 XwAmDlx2R+BQc5/Q5EX/CBEpb9bNoUIxgDZvp2/s0EryX20SrOFv5BJqvz2T6J6S79bRk
	 hCrEyTfYqVeuE0ayJr5d+FdY90MugOWfULc1+ZwJFgCt2dqO+TbKVViPzzoJbXhM12Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598812;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Subject:From:To:
	 User-Agent:Date:Message-Id;
	bh=5roCyxEpPWOH83o9Q42diN7D07d7fNtT/WAQxw4Q2Kc=;
	b=AiJV5zbKenYcc9xVnYq9q7u/ovoB7kVAVntdUtK03NFClRylR9rA+riCTT4x80GNq/iy
	 U0MhmdIYW2vchVze3ykGxENtfXsCajqAIXtw5MNY2j4wk5Zz353avPNJSb6vKBJuNBn3z
	 ObJsKciLBgR0k+PvMjlDAieKl6U/mYSXbg4hGNRkY3C37weh2ZaEWHn8WPDbRwS6AKFTW
	 m5Lfcqt4ghMkV4POGtzqSn0GQx1Rc4mN5zo3BN2+wZOOBIO5ljm7UJCOvwu4vIKcjFOVC
	 DIq5HJAyLPOOQG3W0LK0MemHK6KkGRvHIJjQeFVph7i6jwkmtNh2F1VJdl6YijsPYMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.dk;
	spf=fail smtp.mailfrom=kernel.dk;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Te+tNFCZ;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E40606A688
	for <fio@vger.kernel.org>; Fri, 18 Dec 2026 13:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E40606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Te+tNFCZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Message-Id:Date:To:From:Subject:Sender:
	Reply-To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=5roCyxEpPWOH83o9Q42diN7D07d7fNtT/WAQxw4Q2Kc=; b=Te+tNFCZr2CsXx7ffaOL15VbKt
	HifRjOZtGV8bsQadWRN5PkEyMqFu2OH8DBh8IjPC8HQSjLKkj+qjqhVJnQcFhdW6KW02gchkhOWJQ
	xaqY3Yq65wydN2Qdn9enOrlRqnWmriG/6WyS0n2qRvnFZ28nYf+/I3SOwhLy0K2UF5gtJXutsIVfT
	iUrJbqs7Zg2a1O/Fj1w3P7vkl6uU2SKY7a/4XSezsNEgsTr/2i+fGHNTd8nc/pit34SjYMA8kvDFP
	pyatb8Xu5NsIWuCfMyxFkCLJDH9MeB3++WfyuhDRuP7XCS5CjfcJPb+nI0i4SThbKIlM0iAxrLPs0
	FhdvTLLw==;
Received: from [96.43.243.2] (helo=kernel.dk)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXZ6-0000000F996-2Cbj
	for fio@vger.kernel.org;
	Fri, 18 Dec 2026 13:00:04 +0000
Received: by kernel.dk (Postfix, from userid 1000)
	id E89591BC017F; Fri, 18 Dec 2026 06:00:01 -0700 (MST)
Subject: Recent changes (master)
From: Jens Axboe <axboe@kernel.dk>
To: <fio@vger.kernel.org>
User-Agent: mail (GNU Mailutils 3.17)
Date: Fri, 18 Dec 2026 06:00:01 -0700
Message-Id: <20261218130001.E89591BC017F@kernel.dk>
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list

The following changes since commit 87fc370d43613733736f4ae544ee45653049d6d0:

  t/nvmept_write_mode: add offline verify tests (2026-12-09 19:17:53 -0500)

are available in the Git repository at:

  git://git.kernel.dk/fio.git master

for you to fetch changes up to 3a9f7bfcc3e0788a50b2cfe351ef22f781781e6b:

  Merge branch 'fix-option-callback-types' of https://github.com/mkruskal-google/fio (2026-12-17 12:34:36 -0500)

----------------------------------------------------------------
Mike Kruskal (1):
      options: fix option callback function pointer signatures

Vincent Fu (1):
      Merge branch 'fix-option-callback-types' of https://github.com/mkruskal-google/fio

 engines/io_uring.c |  2 +-
 options.c          | 35 ++++++++++++++++++++---------------
 2 files changed, 21 insertions(+), 16 deletions(-)

---

Diff of recent changes:

diff --git a/engines/io_uring.c b/engines/io_uring.c
index 78a0a8e4..beb7f585 100644
--- a/engines/io_uring.c
+++ b/engines/io_uring.c
@@ -396,7 +396,7 @@ static int str_write_mode_cb(void *data, const char *str)
 	return 0;
 }
 
-static int fio_ioring_sqpoll_cb(void *data, unsigned long long *val)
+static int fio_ioring_sqpoll_cb(void *data, long long *val)
 {
 	struct ioring_options *o = data;
 
diff --git a/options.c b/options.c
index e707203d..7d37dc5c 100644
--- a/options.c
+++ b/options.c
@@ -781,7 +781,7 @@ static int str_rwmix_write_cb(void *data, long long *val)
 	return 0;
 }
 
-static int str_exitall_cb(void)
+static int str_exitall_cb(void fio_unused *data, int fio_unused *il)
 {
 	exitall_on_terminate = true;
 	return 0;
@@ -813,9 +813,10 @@ int fio_cpus_split(os_cpu_mask_t *mask, unsigned int cpu_index)
 	return fio_cpu_count(mask);
 }
 
-static int str_cpumask_cb(void *data, unsigned long long *val)
+static int str_cpumask_cb(void *data, long long *val)
 {
 	struct thread_data *td = cb_data_to_td(data);
+	unsigned long long v = *val;
 	unsigned int i;
 	long max_cpu;
 	int ret;
@@ -833,7 +834,7 @@ static int str_cpumask_cb(void *data, unsigned long long *val)
 	max_cpu = cpus_configured();
 
 	for (i = 0; i < sizeof(int) * 8; i++) {
-		if ((1 << i) & *val) {
+		if ((1ULL << i) & v) {
 			if (i >= max_cpu) {
 				log_err("fio: CPU %d too large (max=%ld)\n", i,
 								max_cpu - 1);
@@ -954,7 +955,7 @@ static int str_log_cpus_allowed_cb(void *data, const char *input)
 #endif /* FIO_HAVE_CPU_AFFINITY */
 
 #ifdef CONFIG_LIBNUMA
-static int str_numa_cpunodes_cb(void *data, char *input)
+static int str_numa_cpunodes_cb(void *data, const char *input)
 {
 	struct thread_data *td = cb_data_to_td(data);
 	struct bitmask *verify_bitmask;
@@ -979,13 +980,14 @@ static int str_numa_cpunodes_cb(void *data, char *input)
 	return 0;
 }
 
-static int str_numa_mpol_cb(void *data, char *input)
+static int str_numa_mpol_cb(void *data, const char *input)
 {
 	struct thread_data *td = cb_data_to_td(data);
 	const char * const policy_types[] =
 		{ "default", "prefer", "bind", "interleave", "local", NULL };
 	int i;
-	char *nodelist;
+	const char *nodelist;
+	size_t mode_len;
 	struct bitmask *verify_bitmask;
 
 	if (parse_dryrun())
@@ -995,12 +997,15 @@ static int str_numa_mpol_cb(void *data, char *input)
 
 	nodelist = strchr(input, ':');
 	if (nodelist) {
-		/* NUL-terminate mode */
-		*nodelist++ = '\0';
+		mode_len = nodelist - input;
+		nodelist++;
+	} else {
+		mode_len = strlen(input);
 	}
 
 	for (i = 0; i <= MPOL_LOCAL; i++) {
-		if (!strcmp(input, policy_types[i])) {
+		if (strlen(policy_types[i]) == mode_len &&
+		    !strncmp(input, policy_types[i], mode_len)) {
 			td->o.numa_mem_mode = i;
 			break;
 		}
@@ -1016,8 +1021,8 @@ static int str_numa_mpol_cb(void *data, char *input)
 		 * Insist on a nodelist of one node only
 		 */
 		if (nodelist) {
-			char *rest = nodelist;
-			while (isdigit(*rest))
+			const char *rest = nodelist;
+			while (isdigit((unsigned char)*rest))
 				rest++;
 			if (*rest) {
 				log_err("fio: one node only for \'prefer\'\n");
@@ -1033,7 +1038,7 @@ static int str_numa_mpol_cb(void *data, char *input)
 		 * Default to online nodes with memory if no nodelist
 		 */
 		if (!nodelist)
-			nodelist = strdup("all");
+			nodelist = "all";
 		break;
 	case MPOL_LOCAL:
 	case MPOL_DEFAULT:
@@ -1774,7 +1779,7 @@ static int str_buffer_pattern_cb(void *data, const char *input)
 	return 0;
 }
 
-static int str_buffer_compress_cb(void *data, unsigned long long *il)
+static int str_buffer_compress_cb(void *data, long long *il)
 {
 	struct thread_data *td = cb_data_to_td(data);
 
@@ -1783,7 +1788,7 @@ static int str_buffer_compress_cb(void *data, unsigned long long *il)
 	return 0;
 }
 
-static int str_dedupe_cb(void *data, unsigned long long *il)
+static int str_dedupe_cb(void *data, long long *il)
 {
 	struct thread_data *td = cb_data_to_td(data);
 
@@ -1904,7 +1909,7 @@ static int str_size_cb(void *data, long long *__val)
 	return 0;
 }
 
-static int str_io_size_cb(void *data, unsigned long long *__val)
+static int str_io_size_cb(void *data, long long *__val)
 {
 	struct thread_data *td = cb_data_to_td(data);
 	unsigned long long v = *__val;
