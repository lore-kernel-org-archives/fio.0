Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797480102;
	b=AaRtqlONa19yfqXGqKPjSaDyxIN49e59wBfbA2Xsmlab6pmCoqTnha/fvUAUSX/ulUI1
	 tKCL3gkyHwFkrSNkH9fQixg6sSg0ARwAArHP+ue1ba2xkhdzO4c1T7qzh2GVqhpeRvm6n
	 pZvYvqDVxO8Ze14jAuAI1YnUWgZuAqJjivGzuQGMAqrX76lNSqS3aEWYR0QHwPncBLGMv
	 LbuutJShFYJ3pSnRJB5obkuEosin+oNrzr4X7CxSfaEUleHSG1nEAr5ROcT76lp3VhQWT
	 mIFCH7AKDw2i423D4pZF6zb51hzasg+Rx3g1YwpYK3dVihJ3qltvDVbsF8pGDOnro0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480102;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Ee2IerMr4nKKa5q9uMlIgiTSTeLcwE+yHUBXU5ecbJM=;
	b=c7G1Ek9r13YAoFNDXsOeoRs8LPruVrXXqNRWocTJD1tYU1spvKyLkQvvCktmjJW9BTW9
	 ZfNx8+nGunvgqmT5aEdTk6zmL1R6V1FZgC5IVe2aOw4QY36/28aGstpt+rTFI87Soayf8
	 +gJpcqhmfhk52WyYPIhaT6h8SbHejIkGke7RBF8NEGMdzQaPxPFKN4mQvcgEPjJS62oxV
	 ZFjYNq8tO+3nt885ahqCy/D1IZu1SuzrNZY/sbf+ogLgLH3VOHeUpLxLB6w+R0HWtbVrz
	 USS7d+WL/Ny42IRAkcHa1FdakKapPUV1KIs9vAahyHJXRius+giCV3N3kXEsHiZL0Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=JrTrePNT;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=OHy+aCHx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1E1606A31D
	for <fio@vger.kernel.org>; Thu, 17 Dec 2026 04:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=JrTrePNT;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=OHy+aCHx
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797480102; x=1829016102;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=nALdQ8NRQGPyBi5hemksG++TRO2+X/l1wIu5SmBwk0w=;
  b=JrTrePNTh8Jv5+h0DwYAi9BjqYNwaaw0FxFvlJJXSXIU7XdwtQlaPYgX
   HGc//tJOAhfwu3Xzf75/xXwa7SLHPiGg3HPm8KV15lnIOkW+uLlrSRwAF
   ZOMOTxMFXvXbViuF6l1PcMKoPWijIM3wZES9J5Kehudi+Zmh34r002uqa
   rwB/eWFnOyX6xHc+YrT4G9SMQ4e8L07IY3r0/Udjan+jJXTVvEAHKoGlu
   6UQ5eezfdfHjkyq9pO0wESmcAPdBArWGqGebDGXE+C9vTs9Oe+SWtKEAO
   +//fGmFu28R3XJHfEZaEltww1pD+orAGI6Ln2gc2bg6F/fHuZwdU19yc3
   w==;
X-CSE-ConnectionGUID: WQn75NJ6Q0m8FkuAvlE0LQ==
X-CSE-MsgGUID: mbW1/0Q+SQ+HPFwDKRT3KA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="159311845"
Received: from mail-southcentralusazon11013009.outbound.protection.outlook.com (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.9])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 17 Dec 2026 12:01:34 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mnKOwBq0Y5usSt3WcD955CBocrQ7RiyC6TSj8R4cT4Zp15DsUU9j/Z7Erka7HNc+kygdVbKRilRi9hMJLB8ncVRD89k+NfTkEJI/U5UmqGaePdBesXWHkbnrfzF/4baQrNd1XBLiMXB8k1Cp+ZUKineOv0hSL/rv0vcCdr1J8kRI40OGpLZRocvqn/qh09JQ0E3j96r1RynzRIgSGNBjwj+mpVO60Gh5m9noYD9jKhlEAiHGQnY2l9TGq3td6KhWE4KBHQdtyd4kAmLLlfUcSEhWbjU49VroQtZjT3x/lPMgnkx7qhtdqP0R8f5R1F/QAVWFRS+d9djHHTuJtT8F1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ee2IerMr4nKKa5q9uMlIgiTSTeLcwE+yHUBXU5ecbJM=;
 b=pWXzKwWGVl653MRvaeTogm8NWMt/TkzuOCXEvhW/lGO8ocxnIkKQIWooBCXpuakHapv/BJimn3+22CGbgdPUznHMUt6wju5pIZ7TF2G/z0gnHUp6kQAbaqlcRGEiw1ogOZr3NZB8h70cKqEyviUz8lULbTAuK7IRQR7EpVLD3DZpMVASArQriv+MGLERkDZzZ5zk/nBJxJF5nV+jpFMQgjFJ9dgEbmrFAoOgxJrdgn+HOyS41IE9Y4PKpSDRKal1fP0oKAVWHJdvfwKDMoFI4Kmz2C0/emXkQJKOfBtm5g6eNrsCgJNEgGm1/w/YibVb4kSgGMNAl7AOBUMzybCX+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ee2IerMr4nKKa5q9uMlIgiTSTeLcwE+yHUBXU5ecbJM=;
 b=OHy+aCHx2nOoz//3JtTNsQ2tEu0WsGxyiLTCAuKqDZZdGAsLenBPQIy5SwDIht/pfMWDIEWBCaiA5QMiQqVVJ4+4T7C+wFsVi5A9u2dDqaviYkUie5OzAMAPSFCiXGghwComikVpNRWvFQHyX3HhNeAy5Wm6ljiVm+R37I508IE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by CYYPR04MB9029.namprd04.prod.outlook.com
 (2603:10b6:930:bd::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 04:01:32 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Thu, 17 Dec 2026
 04:01:32 +0000
Date: Thu, 17 Dec 2026 13:01:26 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: fio@vger.kernel.org, Jens Axboe <axboe@kernel.dk>, 
	Vincent Fu <vincentfu@gmail.com>
Subject: Re: [PATCH 6/8] blktrace: ignore a partial trace at the end of a
 merged file
Message-ID: <ayNdczEw6d9QAabq@shinmob>
References: <20261127064027.1909326-1-shinichiro.kawasaki@wdc.com>
 <20261127064027.1909326-7-shinichiro.kawasaki@wdc.com>
 <8d92088e-730c-44a0-954c-c42edf63579a@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8d92088e-730c-44a0-954c-c42edf63579a@kernel.org>
X-ClientProxiedBy: TYCP286CA0213.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c5::19) To SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14)
X-Mailing-List: fio@vger.kernel.org
List-Id: <fio.vger.kernel.org>
List-Post: <mailto:fio@vger.kernel.org>
List-Help: <mailto:fio+help@vger.kernel.org>
List-Subscribe: <mailto:fio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:fio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:fio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|CYYPR04MB9029:EE_
X-MS-Office365-Filtering-Correlation-Id: 683a7a78-7f7c-4c2c-6218-08df5bf26fc8
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|18002099003|22082099003|10067099003|261021121427099003|261026121527099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Jj515wqkdNm21w5Zp8MfMUIq4YX+tkoKI3AQb7XlY8ZITg4h0PwwUlECUUJrMQvYjfCYLsOlU0FmcTFwNz/2j79chAFhCyE8x4MKP7T7siDgkP1QCRGuYzF5sOO17ajtS4HLxEf9TtmdpnaZRds2WrwgUNq3V2MNL2NDT1hg7YdJq/tonrs1mxhrQwiyjDllm4FvsUaQZBuXnzkldJAMw3lIHrtMbxXuR6noQxpY5m9Tesqv2o7GMbd4VL3aTSUVa8fY18S54ChMzxrZV+udJWFquS817olEilQeKM1XTu+mE6TbfJE6qtA7ZiC1TU/28XnDdoPWltcsXWP53kcsjJXlevVsK5ZqJIrpvkEhgO+iFQ63nuT2pIjadwdCzNdTairPwW6th4FyB23TzQ0RrTYHCTnXOiNRZhPRwYDl1aJ3LpQlp96CKRIBa+GCZhoEN2KOfjhw8kkpjDMcLk4WmMGtG0TDZ5QvwbtbifWXWuV8tmdwzCAKiQzMXleSXATOMiEzxjpPclbg5pwGRLtja74Dn26MbHl0Q0LS5XyZNbrHS9IzF0UKnd4J9u2B3NCUJeylaKPxfZ3WNbgogMb1/PnIx/4Q+HAS5m/DbaVk35aYWnRE7MbFFdEiHlYqD1IfMLY+IDyAmiYnkZx/1vvjLRfLGdq5AHv/J355VzNl/Xk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zQ3O70etsXcO15XjMY1RCHf0qbcJbNVx/K7vUZNQitNyYL4r+yRgwBT/cbyR?=
 =?us-ascii?Q?9JEAhmuwyfRQW9sWpXKp08pPkEdjJYV+2UX2bum1i/a2Uw4NjWwC4V1Wm4ZL?=
 =?us-ascii?Q?walMLoNI37M5sEnQFslQSkkb6SOeOXyd7LWR78imMeUUQHZlUEzF1yHuUvq3?=
 =?us-ascii?Q?0u5KrFJQTgga5VxfSV0bBcDnL0yMsRXHVwaaQmsbIS+6bVdf3DeWBO2ck95n?=
 =?us-ascii?Q?eNVkjtXhpzLyrfwuYbc7hPBO6nMMN+35TkCHl292tcrth9g87LXNnfgNDvTM?=
 =?us-ascii?Q?RaZ4DWTXVxmpRXajZ14dqX4jRLU4HeUm688G1s89TcixgUivSJ8+THPhyVpU?=
 =?us-ascii?Q?QXEqo1jTyp3Fi2i2/xqyiQHnWda5MVVydx5FbTEckdO3OEn4lWXhXIyRY/IX?=
 =?us-ascii?Q?u8Lfi5tnSTbBYhkdsabNZupVa0Fxch6WUx6lmIoCvckJY1EN1pRGwnWRaXHG?=
 =?us-ascii?Q?8J9YmU9lKqNhSIAvi07GGnkXfnSOez1JWWrCOKSVxqKj/OGlCcXc0o/HskN/?=
 =?us-ascii?Q?C9Iy+wTaRgJ30BKsUt2u/GvRyxOxJ7EJIAHAAvxYINxBI5QhY1DPaKAl6FmP?=
 =?us-ascii?Q?yVrvauSbW+T4h5z06spEHZnAmko1qSTQR87LV3psZjzXs8JQZeE6uGAX8kCU?=
 =?us-ascii?Q?mbaPZOdhj7IMHPhyksQb6ACp2/w9d7jHTQr0o1uZjU6xaCdxuz/RQYuDcM2H?=
 =?us-ascii?Q?hr7hER+dbgk6teBGlbjmLdsG6ABttSeszBOOSOuUhe1AcNVPC9IWE2ta7C6n?=
 =?us-ascii?Q?KvcLAUY+uXJ/7MYVLQu3z9zQh3YEyAf842NDQsuQM5fhYr48M7Z5AFt0T9iC?=
 =?us-ascii?Q?zJHoXyZCTLgg3zTao4W5aHf8rBlms1RIyLBXDrJLcr1mlo/zPXKKp9JxJ/PX?=
 =?us-ascii?Q?9w9cBJDxfIhnQoMNIvJDBLe7MlaghcQm3/RMO9GMhm5jc42SqJsvPICd0KZW?=
 =?us-ascii?Q?wotyE9E2bzpJx0d2PJRjb22GernUVPV/Rdw7YcGe6b0xxQdWkhTIiRrX9mFK?=
 =?us-ascii?Q?feH/MOCT9t15yYxIbl0Dig74wICSirwEktgfzYsOsqqNOT9x8C/MT1PobqQH?=
 =?us-ascii?Q?TxeO5MWsIjK/CnSSdOCOxi3UsIqWNcId3Y2P/xnobOTAxfpOiPu2E6R05IuQ?=
 =?us-ascii?Q?cfCYxKhvaB60rwvconae7DD2FAhgSOfg4/m4VpukSqgn0+5h9NjYNWJNQ4jj?=
 =?us-ascii?Q?1jskeAhk1gYql5ueziDEfKhCnBbiXiZOGwgjJhqEZNxMNQbWCJmXStNRDpcu?=
 =?us-ascii?Q?yM1MuUAcNdyAJfOmLxGFSWhgM0Q27vOGyQ71dlLkbJzc9LPVkuqWSS1PzEBS?=
 =?us-ascii?Q?lLLTOLFxrkjGY0d6qgKf6hpUyqpwwH7BJt6KeA70lQhcmh1vvHJQPTVw9AbN?=
 =?us-ascii?Q?llgdLtK5mLgms03Av/nidA2DrjJLRygemMQWPRY2mPi0dNrcVDc4Py7UeGbq?=
 =?us-ascii?Q?gcUdkN4jvbGtBPcFnc7pvwtBJfsKCydVNvniOjLEG05MiqGSCvN3uZcQgyYX?=
 =?us-ascii?Q?o4QxDmW9y094xhf8qVzG6er2VHVzOB/s2MKuY/Yptbie8MXvmhgrT5aFx0yl?=
 =?us-ascii?Q?EOeGWuvZRyP3LAUe1sj89CVuoOWDH5igsSgxtB7YblptJckN4sZJA+QcDdph?=
 =?us-ascii?Q?zVQo+hL3qStaVc/FYd/O6TSjB/hVKy6eiBGDfe3TwwF5HwwvcolIynkj7NzE?=
 =?us-ascii?Q?BImiL+CT1Q9fiBGNhYLvuF++0sf6zo7kwYl/rL0BnbvZQbzrOZeDZFc5oHhz?=
 =?us-ascii?Q?fgFIeEisDSbUbv7QmD+kYK7VcNEP1kA=3D?=
X-Exchange-RoutingPolicyChecked:
	o/cPGtupLd4zEOR5H6rk/seYwFeYq15rprfBQ7Q7HzdyQY2z9/jnZl5DYhp5zrQAjC9jnJ16K/4VELQ8jheP85/z4fS+uO4vGbmlvLxCmjVYenT8HGxvrKDd1QNmu6peXqRSZE0bGpr98qOmEfWed0myAEgUr/j+oHT6O9rEy5uuCSq/5Qamxpdy5eetTUX9B1SgCCzn8oWVbCJLPNjepEmzfiO7nSKaRFWV3q4jhDOIPZ7EB4+TuOZ5Z4C54ImWw1AMcI+eNoJcUQIgo8AdP6b6aJMHEy2JgKP9FxSbQKfZQ2pXAxOYedx40oBJhhiSwQwMYsRUA96gM+mMW/Srxg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	x2CjndaQV9EFxXT69J4ohIyLIusPo79nbWNJGg45/9XHmOvtNaqFufY4P2nheX7EgoxqX1JdOPRbHzwVCgiLTpAkJhaJh30VhL7Vze6nOfqIVfnHe0QiWG9XVs4XIEl7m6XIfBkphqzbP2pzbey15xqcqpP05jCoM2ez9QqpOWNx749aWviqODvkYth251o64E6GY2Ez8cflSGj5JfL43BoVRn3ceb8f6XLffRqoYy5MmS5k17Eohs/ZELoPgmRL6O6c7lPkOx2KeV0FWPYsKDVQYjPYYR+UHdvJ6EF3AgLHdg0T2Tu7FnfV373OCJnIweqH/4P0V3YSwPmgNTVAMgUx393mBkTY1st0ZoflS4agPfOnDufYhZ6LGTVWJVIybPCxiRyihNKHbk5rumckYpY+brBntOUpQXjbRy0UsPgoDpi/dELvqpLpIIdMJhlwEe2XEfXm5QlRzUDuhdf5e7pM9PzhHIC3Gyw6JPEYP9SuSdHd10NyhInHZS6SIB8Jnr/vHm2v1R5GNFLMJPKItpYfxxNa160LQazSaptvdWS33/JFUj7odR4gEsElG87O7XZQeF4tMYVhTdfxxmxb9wQMfVsKl5j8yCe5PL6CizPt4D69V6X+fWHuaiccD4Sm
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 683a7a78-7f7c-4c2c-6218-08df5bf26fc8
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:01:32.6767
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z6kjQX2cXtgxSE+hpESUq9gYObSk2q0tzE3d05sAB5jtiZvaGzCcPd39ETYDVPXyoa9mlNzqCO0Xw5uwk0k0V5B1vcx8moP8ieZCDmkIJio=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR04MB9029

On Dec 15, 2026 / 15:28, Damien Le Moal wrote:
> On 11/27/26 15:40, Shin'ichiro Kawasaki wrote:
[...]
> > diff --git a/blktrace.c b/blktrace.c
> > index 00008d16..68c30b36 100644
> > --- a/blktrace.c
> > +++ b/blktrace.c
> > @@ -702,6 +702,8 @@ read_skip:
> >  		td_verror(td, errno, "read blktrace file");
> >  		return -1;
> >  	} else if (feof(bc->f)) {
> > +		if (ret)
> > +			log_err("fio: iolog short read\n");
> >  		if (++bc->iter < bc->nr_iter) {
> >  			if (fseek(bc->f, 0, SEEK_SET) < 0) {
> >  				td_verror(td, errno, "blktrace rewind");
> > @@ -709,7 +711,7 @@ read_skip:
> >  			}
> >  			goto read_skip;
> >  		}
> > -		return ret;
> > +		return 0;
> >  	} else if (ret < (int) sizeof(*t)) {
> >  		log_err("fio: iolog short read\n");
> >  		return -1;
> 
> Hmm... Shouldn't you move the above if up and have it be the first thing
> checked? The read is "ret = fread(t, 1, sizeof(*t), bc->f);" so we should always
> get a full record of sizeof(*t) bytes. If we do not, we should return an error
> as the blktrace file is corrupted. Your change only warns about the corruption
> and returns 0. That is a big change from the intended original check.

I agree that it is the better to error out than to print a warning when blktrace
file has a partial, broken record. I will move the "if (ret < (int) sizeof(*t))"
check before the fopf() check in the next version.
