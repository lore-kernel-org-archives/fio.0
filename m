Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796963686;
	b=SFmRiMQHg7Dbyv2vQiq+GT3xSTQ5g0+kDCn3u9CC4/AJQOZqLo0afirjpN1Ck+wDMK1h
	 k3SsV+JgfTUb3rEFgTB+fW0vNVduNsVwaToMZ9V8GUlOMO5StaQ68SeVe/LqKv35+vwUo
	 siq3ylzWzkkxAWvwo0o46qlZgQ2mFQngs5opJ6SruHjGzt2UmR8uPcPY5t2bSki1eP3Rv
	 KABB/evUtYFFJpeT7bcXAa6wwnE5T8xII3jtCHgzDi1/Pa+zWZ+UdjksuR6wW2Ls44EhN
	 FEAC1CZGCJnWsDukuE9iujbNa/gcEyIgKgBG9YCR2ODuWKjAWNCLid/FtAK8S6mRzsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963686;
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
	bh=Nt/dRVGE5UaALMCmJvaltt0QoaeLmJ5MzsZXSABBQbw=;
	b=ezZBa0Z7wjBOSIzJe67VO7aAEv/yMIs71fLGCGLP4Do3hWYPPSMtBF1s5uOL52h0rV3a
	 RovmDYwviTBK38PtVK/+Wg4x7l63DbUx3btIieo5O/JV9EfoM8SBRbgzxC4kR+4r6Sp+b
	 mdvVCKYxSPHSeXrIUzLjIoU7rld+vfFs0LCB+fuMzSKb6n24hTICpsRO41rEnVmyzbnsC
	 ypseq7bZSNc1Y8gBfvlvhT0KUH0pHGfvA5ccHkmgwWtepc5kp8IRp+nul5y4KdElj4jXb
	 dJWCOFH66FkiioF/Jb0OHEmUxd/YIb7+ZPBCSkRJQy+CEYCNiaM0+7Ksgi9KkXyqP5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=bHa1V0SN;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=jGGWwpAC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE2F606A31A
	for <fio@vger.kernel.org>; Fri, 11 Dec 2026 04:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=bHa1V0SN;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=jGGWwpAC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796963685; x=1828499685;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=h1KJbmB1lcAKmvxXf/2G/+KmbeatM1/ZevBGppw2xw8=;
  b=bHa1V0SNuJX57MlPHL4VvbbCQKz1hDCRqJXrY5eLjmgzG96apq4rahbQ
   +A9wUBXc+xoQBHI+y+UA98y9c5nbjCSoIEoJO48xWSQ8gLA40zjh8Tx6n
   Fm3FPSM83Pjzhslz+gaNRPAsa/5pnBWcb/WK2WYnkUvu6oYCE+j0UDjUX
   bukpGnRnPjrpHyHhtvO4ySWvPT2eXKfiYkvTyFQc3/BEJT4MojLk3zPJX
   yzJhIINioUVIeHwSRdSjiU3GhCfcMABc3f4NYVUQZ7Hspy9/yS4HPUvNk
   eLdhyNPeid3NbvOgRNMyfzuAaeAM6B89heulWoWUavb3WkXPwLMh1U0KR
   Q==;
X-CSE-ConnectionGUID: w4eXhcswQ1WLURAvwT8iMA==
X-CSE-MsgGUID: LkH/8bxzSc22LJy+JSVy0Q==
X-IronPort-AV: E=Sophos;i="6.29,91,1794844800"; 
   d="scan'208";a="158798525"
Received: from mail-northcentralusazon11013034.outbound.protection.outlook.com (HELO CH4PR04CU002.outbound.protection.outlook.com) ([40.107.201.34])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 11 Dec 2026 12:34:44 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RP65xDjO2RPZipG6rhtL0QchdodNsiiCJuxMpeMgUFtsqLWuXiuLGiCxQmXkjX+SbgaQquOfrtmDp8HY7sxHMqI97cVBOIVSDkVpBBoa843Snl6sNScm4GoNMeuK8vCKFUs0c6OQFLLRDyLqmnzg8QPAhIvJDq3LUMiZhlJnxO6+am/Fh7s4IXew1Lvf6JbOWZse9k1QkHijshMfF83wF9eO5f/P3GGZPKjfczMKYY40AoopYKIk6egLIyyZW+m308DJZsMOw8ubyx88GDEY5aYQsLwBcawqo1Ib6P7nbPVrHwKhDHuguJNg38Ufb9u2gyz4RZLSuY9fc1Gwt+1F/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nt/dRVGE5UaALMCmJvaltt0QoaeLmJ5MzsZXSABBQbw=;
 b=nsROxGtEFAyoPI5X/u4ZTwuQXuo9U2ZOf3Km2m6gZXoe9rS4MmWyNg5y3KP8C3mDzizLNEFrPOoOm99hwhUc/wLEg90rygEWjAKP4ik4WUVFthjVpqc5VFdQim2GxV1hGfQgfbGWR4sjEKtLmxxozTrbUj51H6dY5hZoMCDIXmKKXJdBP/7cHwLQXP/l0faI489BzasbRqB7ktj1iVlfwvUYZeKMP4CP+FEAsBLOHyjg0i9JSyK2Gy+1o2bTfg/mHJMZuyvxW72EyRkAO7IVsSfZCmmkCOPOWopXGRnu2S5LpWdjPxgjt+7i+LRh2uIKzddTX6M4fO6yNCvYHCLgUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nt/dRVGE5UaALMCmJvaltt0QoaeLmJ5MzsZXSABBQbw=;
 b=jGGWwpACFhSlDDahyZ5M/IQZKMZEq7e6x8rXaDoFcPZrbbSaR5oJyJXiAVI9GTFOJQuUSki+qVq3svtoZDCdskPWT35/idtEFGoyyhYcU77IPxE7PFv9Wnan+5DEnYlNbh47PHIWik1rhx0aRW1Wns6kB3lJ0qU21H3Qj5P2wt8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 (2603:10b6:806:4dd::14) by PH8PR04MB994322.namprd04.prod.outlook.com
 (2603:10b6:510:70b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 04:34:43 +0000
Received: from SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85]) by SA1PR04MB10065.namprd04.prod.outlook.com
 ([fe80::9b98:bf8a:b0b1:ef85%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 04:34:42 +0000
Date: Fri, 11 Dec 2026 13:33:36 +0900
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: fio@vger.kernel.org, Jens Axboe <axboe@kernel.dk>, 
	Vincent Fu <vincentfu@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>
Subject: Re: [PATCH 0/8] blktrace: fix merge_blktrace_file bugs
Message-ID: <axt7KmVSNV16BsM-@shinmob>
References: <20261127064027.1909326-1-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127064027.1909326-1-shinichiro.kawasaki@wdc.com>
X-ClientProxiedBy: TYCP301CA0070.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7d::12) To SA1PR04MB10065.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR04MB10065:EE_|PH8PR04MB994322:EE_
X-MS-Office365-Filtering-Correlation-Id: 22503d42-b239-4c46-c5ef-08df5740137f
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|19092799006|10067099003|18002099003|22082099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	ByhIMwtfgm1Z5nHKG1XvkF0v2lA2K7++sMbzpfyPVWYfzihL6vDksZfA9FywCREKtlKNUq375Gg6OKI8tFFG8YURgL9654iCB9WwFiQQM9tAccfYSeCL7Mqr/s1Dzf5kpwM9pL8FkAH1viXvdSUI5sYSmuVLI3mCR4yZYYsxRscfsHlEGcLI0DajSIiYThO9T4aAsk3GCbW/v0wN/II9YYEP0lxe3EOoM0Krrdh8qJRT2yA/Sk+oAbLCrVgW4PRqMQpSMhiyrhiT0JQG8+HKyZws3RlOIYi3nXkpFPtQnJOFlkm9BYRRJU/qjgag98u5ivEjsJw0spQDkGJeSS6B+ZA2srUeH/s9BjStQXD6ROvXvVCGzZYHXFC+d+ws0nWU8enzF0GLdHQgC6EkxJZb/QeiciRzG+RfwukY+QIo+uHetTGrTj9JLoAWLrpv536x3DnlUb9dUZXU7uN1nkiSu1VYtzhtO0fQw7jHTj9IwkQI5a4CP4gAnsug/dTBJURDARzurldqhlzwvqIOALeZs60NU2y96mN32HYtr1qnPrfPZE8wUAWICQt4yCnPyCj8fHx2aYKfeucFzpjI5MX+Q2emfhI1/Bj6yc3qQ0IGOmGwBAQ2RtHp1xDrFaBwdT8nnkApR0VSXgLtQg8kcCg9MOgMAZzmCRp8YFxG/GRTqXI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR04MB10065.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(19092799006)(10067099003)(18002099003)(22082099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ImkQk0RN4wOqO498gxbSoSGC+wbCrcwtc2177hjXL8KBdri8uujrysokb4ll?=
 =?us-ascii?Q?yOloDHOXms3/NNwmbhmloEFmsUTLsZx2bGgNpH01XCsDzlaFrDosBRT6T4n/?=
 =?us-ascii?Q?/BauAsdCeoxEwKvjbOqNVutIWI6OPHZZICzP1pi2lyU3NL0XjnNDdjpqE+bJ?=
 =?us-ascii?Q?nnSFfCmdHd6qdzfPsLxGaD1JktUSQYfzRx1F1oYjkaiaDfl0HgZWFdi3Xi50?=
 =?us-ascii?Q?J+jy+lq4BeSzLkIiw0LRX3j3ghd8m8ZDJQ1s/SR/LIcSUXdDYHOy+co8WghE?=
 =?us-ascii?Q?tBrr/07Si0kR0Rmx+/z4zy67OxFnorJ4zCcG9UfJlHlCvv4nBFXKIzorrlnX?=
 =?us-ascii?Q?YRL+q4Z8pEV5jZ0PPWdPMFOwWqvG30qgB2kzPhWYj+AhpCEdO8UHMl+qu+k7?=
 =?us-ascii?Q?VBS+hMPX1mFhAsD2hzNYYyxeWSQXJG8LBoc8eqCydGBljOSxJG//uDrjrqfG?=
 =?us-ascii?Q?nmZq+/ag7n3vyGMYcx0SkXB6vqV3Wl7YsE1MIUZ9ipvy6P/LbbZCaSYtjP5W?=
 =?us-ascii?Q?TIzkdw2CITGqDB4sGTEJBV515A4yiwUB+x0vnuVG6i7RnAsFHxeYxPvVWoNV?=
 =?us-ascii?Q?526DFtaa6ekjKdzCnJPdWiN3L/RjIoxK5VzPhNsXuuEqJ/ShtMfLig60KbMV?=
 =?us-ascii?Q?MVLwIzbqrbC/q8IAPSiDumHhYwISCp1qdt+0shq09r9n/qs6wPSXqJ2EFGF6?=
 =?us-ascii?Q?rz6Ks0svNesfyiLvZDPLGp19a9I5nJYkCXQXK7YzRcZdgZkJCyGRZ6XN/eaT?=
 =?us-ascii?Q?j4w5iAt19w8FPNgMpFNmA1h/t4p9Qsq9DMgTMb63HnkpCjSr47rCqI39zyBl?=
 =?us-ascii?Q?KWuNSY2po2rz1685q2N/VzW1lK84R7VwLroxF90G9lV0HqNaHe0uiOTH4axn?=
 =?us-ascii?Q?B90958xG7hU524glQjMZP/TgLx9Vxv6J1eky6EhuXVjLfmGHEgBrU9J7B8fS?=
 =?us-ascii?Q?KAxODGjcaNiVFAfgM3AzcbP38flX/vnZBDjoYP9CS5Way41aLfvaaQKUbmbm?=
 =?us-ascii?Q?JKKJYzhpiZs2OXlUJEM024MolSyTlst6pCt7qYl65+knWndEL+SF3gXVT0UQ?=
 =?us-ascii?Q?CB4XfJ4JQy+gvxOPaWKlqhDd1svq8vSPdLQoJ2SA0c9uowxpt1dBzGPqne1Q?=
 =?us-ascii?Q?Qq1L+I1UHyXhZakUEXCEE2ynhA3A6KNSb0UhnjQlmisb0/na0wnSXIGulcRM?=
 =?us-ascii?Q?xoOYXk2SSRC9bwTlna8lSZYaQURZTW4M3AXaoe+EKgwk2vzV7THxvoGZuj3d?=
 =?us-ascii?Q?ti8eKlHutnY+118w0HQbQoTyxtAH2i43GAdeBCOBytiz2vpJhBViBxqvE6MO?=
 =?us-ascii?Q?7i7ejifr9mpU5a0f/GZyXcyT1itv/2rpoPVA3yy4SEDQ3hck6PCy1FFEBT57?=
 =?us-ascii?Q?1mGQWfqOViJbqHKFKSNH4k9QCy5fDd2YnGMB6RC/XYI35Y8E3MxE3k4tQi5t?=
 =?us-ascii?Q?Nnwq1tXgsPCkjeB6+lCJRk428dmO/eEflSmwxqDkyglxN7QLA47Me1s1I7zJ?=
 =?us-ascii?Q?5zrFPH9p1kJBywUSyNvuCqyVxuc5+bAIgogheeuyRC13pVoAA91IIH2s2baR?=
 =?us-ascii?Q?TdiJAGvAu7mPuqUZu9XvWPcYI6+/dysV8WbWULreM1tuUyZAIWNWtbsSW7hn?=
 =?us-ascii?Q?utLF/R8S7mJ/BCARm6rTrbGUnNPwFDS9KoJwE8+BABLt9Md+KVZU6KPdWpaw?=
 =?us-ascii?Q?Jmz7jd3aXru7KjnpYY4siHXKD6clN/8f3u1o3uf1NVTxS+UXq2yz3E4Sq02m?=
 =?us-ascii?Q?3bljqHguWtb8y0PqA4lp/8JCT5tNTM4=3D?=
X-Exchange-RoutingPolicyChecked:
	oT9OtjZp6F4trcBwGS88/YGuP3ftF1s4xF4MDN8tnkEHwRKrYQNHIw0KkiE2N0SUZfW39nfXPP9b8YZ7xFQFvaToY54W1TPDH6v63ELPZLkPGuzKFkPaU10AeXj0JJ/kZsb+Nzxef5bwnfYyTF4C62LHI+WxD4M4Et2YEGMgTL/Z5uXv81OfrQ7VpbCrQJWkAQsDKveBhY31hF1qv86OHnZ+Vs3iCVnmzpf2eFXHtEuBve2dxFN1ILCIDCXL9TaYEfBtYD8f/95Szq22dE37nHpiPAFfrA/TXJUAFbSiXYq0JFLo+b8XENYVRrI4bQPHb0nsgl45eZwlqYI6YYFg9Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	OVMTX1UgRS73SUKqzT4Qq1/Nik2jb1ErD1vNnoCjFrxz8ekWUFYtbPW0REf2lD/MPvkoYaBKmK9VwsRqV+Do7ivEhmLjO0QFDcENDUC1MtVaKDpnpRnxfjkhUYZ9GktnJFlgOh1eTBfYz/2MdLZ7GYAhpygUP98JH9vUGw87Jf+3fjRwLDkmwoZciLGhOIryUh0A+nuwkIgH2F4OQpnLpzQS0AHvt7/GYIFuy4wLKInZQSqn3cv+wpP8zmCbes5bx2wy6696z+CZDIz42yQToxKcqOGXBejGj5GH2FKbDo3hlwLut2Hoba9gqwK/rYdjwKVZslOPzD2MXo/cu4k7iinsZbsOIwilm8Qdpt2jUlu0/0qZFKPqV26WH2kZ1kT59dCDTyZF4p+8PnqRK+nV2qsLT21v4sKphaTQKhwsazVg0smaMj1UNGtMTls3F+RT7mHoXfx0jo5o2RPf0VsbfE+ZGUl5/b2PxDdDid23nmRH3w6DZrbu1O7R9ENkwkYEFwsiHfC00VTlZEyIhmAJP4E5cBMYTxzwRachjp4yg4+rDfWYiWTh5/uU010aqS7mGivRigTy5BwlbvH+KYE2zAbv3le244avRgIMbtTtSlMvN5GxsM63R9ZUG6AGNA+e
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22503d42-b239-4c46-c5ef-08df5740137f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR04MB10065.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 04:34:42.7872
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ghm10nXMdvXt9BHMKC039kRu3fKZFag6MrlezRatZpF1SlRx81mrkYiBK7fJAOCAeT0m5987zFWcLY3DMMwTH9xpJj83NFmb4OV68vcgNcY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR04MB994322

On Nov 27, 2026 / 15:40, Shin'ichiro Kawasaki wrote:
> When the read_iolog option is specified, fio can replay I/O workloads
> using blktrace files recorded on Linux. When the merge_blktrace_file
> option is also specified, fio merges multiple blktrace files into a
> single file used for the I/O replay. However, this merge feature has six
> bugs, and this series addresses them. Each of the first six patches
> fixes one of the bugs. The last two patches add a test script to confirm
> the fixes.
> 
> The bugs were found while I was looking into the fio code to support
> the new blktrace data structure 'blk_io_trace2'. This series is a
> preparation for the blk_io_trace2 support work.

Gentle ping for the series. FYI, I will post another series to support
blk_io_trace2 soon. The total number of patches will be rather large, but
I think they worth upstreaming. Comments will be appreciated.
