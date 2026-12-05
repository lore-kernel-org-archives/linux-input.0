Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796509617;
	b=guWbKLwf2eVRJDVtRHIJTf455eW3W7WPKKf4bxi0P/mZiUAys46TkDkMn/cu/HmkmxEA
	 Q0IO8QbUswmGmJW1q/Sbo0viCYxE0NuhG/EwJEurJ5EfOw0BKS3oecqgGE4DKto6GtTRt
	 LYmcoBZf5FOOpk8D1bTZXKJwrQ0L6ZxNAZVXwqqJje/XMfw0HooJ1VLchUjiZjgczbpWj
	 jJs7BuMdSZGeOv2/Yv1wf0LzrzV7cbVcD+2H4m0Iz/1W5oubKUpM4EiIO0YHdXwU7wKv9
	 8+zXA/ecX0jGCQxhpNoArTblPUJ7dLv+TpseHTnAqMAcaIydsspgXici++jWaKP4/zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509617;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2mLqLaleIbR5+PONjagMTMSnph3ol9+J9Pc5gU9t7Qk=;
	b=lPT+odBod5pmL+sjDd+x1PhgcnXRe19eJ/mWXi4DvFNuvx0LyJTL/49HIcixERhjfnXx
	 tW91H5Zfpr+TX/yVVCQFIQc739eYTj/ktjcKHvWnjcJaEAnuE0rM7Ve3EBw5SG6VmU2wc
	 4W38Fpw9nqsdnNBKgPctzIG/D4YWgarg8njPRC+CJ9x1EteJ6YQrw4a1DVixw1yd5xKp1
	 XuVi0rOps0T+MhVh0MxwL85E7Ch/kbmOx17MPeM3teujO0CRQ3Y2KbbUwZKJGZXIWIwX6
	 YiigmhtCZRi9fdd6kENwsUt5JpjsNX2PaU14jl6GrqQ0cLBEVBM7E/UgpmPB864nGvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=FzkbeDzr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.22
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010022.outbound.protection.outlook.com [52.103.2.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1DB606A31F;
	Sat,  5 Dec 2026 22:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=FzkbeDzr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CvDWJSJwiUwt36IKrK+6gUxVYh6nfaW9CS9fL75w9hcvzRWt+FJcmpvFXwfqpFKdAfRFUDVnuAzU2MAje9sVeKizB5MAKfFB6k5bBLUDlTkfiNBMsRWmsN/ZPbcnaI2UJu3BHh2z3ZTaDbQTZ9fFWhdfrTuW5olL3Bz2mm1sIBSrTYV6Miv4//y1gccOnCGctW6rkET9Brxm5KDEDCGXWH5UDql+gVkbkZa8JKWo6sD4RJHnLAhx4NOEsZ2/NPcd5uJkDKu8zRo0azk3vMJcOhWLPIRU9Ah20cUs45EIkku7h8HJfVyLWeMof99mkijXJB4gvVIFsWdagxmrlp0qBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2mLqLaleIbR5+PONjagMTMSnph3ol9+J9Pc5gU9t7Qk=;
 b=S9oVIkd2bR7oGjCFuR+r3m7n1JLsqci4iX9o4RTCQzol/e9/OMukv7loj5WlnCe03ugcx2z4N4v3C5Kny/63kEy3Q84jwdRN4dPeBNCaMQuaAYBgxxvIMD7cc2e1vF4O7FyVDkZTnPzGdrV9oRnQuoKizMA0yR9XfQaLo5xtxnTJlcpsZduoqOFwGavmcBB3DPK590id8p9SE1M02T6/V2kLEtbInodghzE5khCNl7C4YDmgtvK+4LRsj2KcHMl8t8v68LJm67qb9YJreZagxWcx/LXYV2Y75pvUiDIjYG796sjYurDPuEBMn8mAgM1JToT2mnamRQlOyy40RMeWeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2mLqLaleIbR5+PONjagMTMSnph3ol9+J9Pc5gU9t7Qk=;
 b=FzkbeDzr30vZGx8fFM7fOPjw+1yFT06vUq8R14FOGLHOPencxdSEsZ6eotsry2Fe9KxNOWthbfHuuQ4gtjlF/aGuA1ltutifTX4ZAdpI+c70SgbuE8OlDXKXefCN7ZWe1V4YQEmdlMOtmzCS1de8l42cUSRKjmXjqIx7jLe9tX3+7NWBcvv+Xj08wwx8QzUw8+KqoAsKbqB/Re0eMYrLG+7N6VBBMiF2eJXy2CnwuT4eMtji98EWDVqJ5lgKUzP8V5KUKxMb8SGTIUrae2HZi9GxxBq93IBGPnmghUTtUN6WB3x7SRPIM9YGhCpqjGajiG9yglhzZxoJaoZ65ynwvQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB9836.namprd12.prod.outlook.com (2603:10b6:208:5d0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 22:26:54 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 22:26:53 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: bentiss@kernel.org,
	chernyakin.victor.j@outlook.com,
	corbet@lwn.net,
	jikos@kernel.org,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sat,  5 Dec 2026 16:26:43 -0600
Message-ID:
 <SN1PR12MB2528BD9060331735F97F0C59A5492@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <574b68aa-14b0-4b52-bfc6-6a3e10244288@roeck-us.net>
References: <574b68aa-14b0-4b52-bfc6-6a3e10244288@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR04CA0097.namprd04.prod.outlook.com
 (2603:10b6:610:75::12) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261205222643.231726-1-chernyakin.victor.j@outlook.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|IA4PR12MB9836:EE_
X-MS-Office365-Filtering-Correlation-Id: 41f46959-8acc-47c0-b1f4-08df531edcfc
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24121999003|23021999003|5072599009|15080799012|41001999006|25010399006|8060799015|19110799012|4140399003|12121999013|24021099003|22091999003|260925184616899003|51005399006|440099028|3412199025|40105399003|26121999007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?ZbgrgORNSZAZtXZZ2C+wHbtL5o9T6O/3JU8WC/04uHwi/OBZgfjPzcqxvBmg?=
 =?us-ascii?Q?WRrO/IX5wMv5JQaEYVN4Kt7+DT+ZxmMlqreawz77EKYGK+PfAVJ9Uts6wxAy?=
 =?us-ascii?Q?9uVieDR7vuJf4c0XbB84Rxq0cJFLH7XpiC6KnG+SZyCx/a3lXD6eeHksTIRC?=
 =?us-ascii?Q?GuS1xpUw5l00aSMBq9RCLaR4JZ73XLY39zV/nINolTX5kowz85RSKthznTzp?=
 =?us-ascii?Q?NV9pG+03T9sVPk5zgZ7am/PVelJEY9bjSzuj83OgCUjz9zA14robVZ6/WLu0?=
 =?us-ascii?Q?tdZcQRWX2TITXMlNmumLSanTCFDCqwK7BGPIT8JEM/Ln66W3mykBna3YGvKt?=
 =?us-ascii?Q?pS7HhT/2Rm3Orqs9WPkfByvuDKbsRJn0n/CZe8B8o10YD0B8hAo3KfDbpnYe?=
 =?us-ascii?Q?Q1TEqQmNfIOZSYCSMlD3f5Cavx4kCwLsQT1plM8qqqGJCCrNi+YvJLqUp9Vk?=
 =?us-ascii?Q?NxLfoWpWKG7MsnRHHPp4ly4mG3lrruFiC4MrR11IqnCiPU+NaFnmtE71Ty2v?=
 =?us-ascii?Q?5zTXfb0nqV25iLwWP5J6+9me3Qrphg0HyIakgQ6apvsvawCsD9kdsz9Z0rIg?=
 =?us-ascii?Q?XqUKPEN0YOrJT2jGRHGhzAG/OfTXr2OsQgidijOvFD2wdNp+0cw8IU5cTDWE?=
 =?us-ascii?Q?mHkTCnFyyhs9GBgKXUJGxLUm7o14gCXjhaVjhxddAk06lU05fUfGMzK425ZT?=
 =?us-ascii?Q?Vbl3oS5bako3JfHPudjaCFIfv0viA0dkI43JABV2j3QXU3JLJ2YjJ+Uab67q?=
 =?us-ascii?Q?hijyje7bD+4p2by8f24tuDxZJn4illRNHCHy7q3xQGajvX0ghBgbR3zAhW0s?=
 =?us-ascii?Q?yScCYp8Re+cNOT5IWPvQA5X3KVUGX4ljVvZ70FahbPzI/+8NIV9Z/wzAKTNR?=
 =?us-ascii?Q?O3MTEdF6t0yYsK+SUV/uy77kv+t67uqi2qYPlxmhOxdhgKdO+NXAz+UkXF88?=
 =?us-ascii?Q?LZJzP62EUt5wPZhzWsZF3xNpIqv1M+HFILrK3tWkXcTShaYlNAz480s6/z85?=
 =?us-ascii?Q?gtxtACrfcpEiHpf4SaoStmyC0P4I2sfaEln2pvSsRiRgbrkZQFFkwsE4tsqj?=
 =?us-ascii?Q?yluG+E6AeTVhWlidkjVMHnyMrFLYfzua3z9q+G3NYTTb+gVHGWGSP4fcrMAf?=
 =?us-ascii?Q?B2S6Sdx815bt?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AmxrvwqtalPx7S8S3emf2wbcXj6tYpChnah4DAYeX+KtlYklRK0+WWP2eYnz?=
 =?us-ascii?Q?GFB5RG5hB0lkgTForYhjZF7opA8t9xkJW0tLhoDd8FSMziY1laCPZrFerbAl?=
 =?us-ascii?Q?wUOCd32TsjrQiA/iz63XEAgPQlpu+Y1bIPmsurtCeqiTt22FNylrPIqjDNFu?=
 =?us-ascii?Q?L/bPGKzcUOA2aGOQdiPduqK6TSq++D7OcWC43am1lXibWsYTWy2Y4mBbeiXt?=
 =?us-ascii?Q?t7ek6wkA+Ln9BzOMt5C2rfGbIVF7jkMvmPMtzL7vzkMPodNDBTB+EGC0xrzf?=
 =?us-ascii?Q?uu3iLDIidLCqc02rVVTiddrzPWq47ElJlzrq7S11YllFCZgQZf5umdOzsMCf?=
 =?us-ascii?Q?uDs1FaL7wTFLYQkNRxKBDTl72NPOlvZNY7zTmLQB0MugaU8MQtD6UL2Aj19Q?=
 =?us-ascii?Q?nt137jX+F1h+3jRa/x7YOFbp0KVm8mSU1D2jm+W12PXPZcmOzbIHZyalA6YN?=
 =?us-ascii?Q?RcoaEr0cVKyurfE+vV97aAxBcSYdeTgarBviuQ9NEPS42QKrtiVrepDu+zGg?=
 =?us-ascii?Q?g9AkyL7uzV61/RlvJhTFCkusdr8F99BR6cBM66MWG94cNHx8P0g9VaOYdjj7?=
 =?us-ascii?Q?euWdDPyYrUhxJbucXkmjXzxFTbEGfJNiMs0kkwk7VSqtwUaSV1IWUHydFrpd?=
 =?us-ascii?Q?ZYgP0KgSPtA11Ovm9FqLukS7OPuSLXrvdlr1BMV4/8rWIcX6Df7fCH1Ai3nC?=
 =?us-ascii?Q?XHzj6/z77xOu7fLUhfg5OKfSZj/ol1rk6E4Vl3G/+Guq/T6cMfMywBVtTdg9?=
 =?us-ascii?Q?SH67u/FFArPZJY+gmo0i1wFdYhtbQdZerHBNf0qcHblmoNuR8giLjysxl4gu?=
 =?us-ascii?Q?CjG6busnoc+FxvPkNwB5ZKEQN2rUkawhXzFhWurSP9SG2KTVIQ17Ag0vYGWu?=
 =?us-ascii?Q?cPWtXiFONtVcrLQRTvJvv0stUR/6ookjHAg9deDf5c/uml0wixXX6AnQxWDJ?=
 =?us-ascii?Q?Lv1ZgIwOv9I0xwy9p6XY4anfToKnDIxRvU7mc9OdXlZFnSWexyhgF+LQIFXu?=
 =?us-ascii?Q?n3HYOHQ6NPlEEyx+LIu4/xv7LEbOzqvf1NUSk/naIfYn03HDTtZ/eDi8OOIq?=
 =?us-ascii?Q?X5ARih+m8AVuFUvfhcDgPcC79Up6wLjivwGs/CznEeX7GZZLjMEUq2whbkf3?=
 =?us-ascii?Q?Vw0Bn7OAj0b8h1GpTl1XsUSU+u/wahI6nL3i1l0m+6xPzMjMjcrBU0nQpSC9?=
 =?us-ascii?Q?D+102PrjDLkbTtAWZZJ87KCapf+uaRTv+kAc93h2O89xL0mddigjhy5XlLb5?=
 =?us-ascii?Q?aJupFS0BSsULprJVeoRNjKyLM8l2L3J/28LE81f9EEgzVhsdQFdKYyNUBQwg?=
 =?us-ascii?Q?dWlcgIbZ7WqKCzYXwEOOljD07wsbLMT5p01dedc2kLRwq6zFd+0VvlLAPtmk?=
 =?us-ascii?Q?sWKxkj4F98zvlB1mldI13xYaszd54r99ZnwP71Ti/ulDuG7JaA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41f46959-8acc-47c0-b1f4-08df531edcfc
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 22:26:53.4675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9836

> > This is a USB fan controller (VID 0x1532, PID 0x0F3C) that supports
> > up to 8 connected fans. The driver exposes their RPM readings and allows
> > setting their PWM duty cycles.
> > 
> > The controller can report which of its ports actually have fans connected,
> > and whether those fans are 3-wire or 4-wire. The driver uses this
> > information to limit the exposed sysfs attributes to meaningful ones.
> > 
> > Although the controller supports hotplugging fans (it can generate an event
> > when this happens), I've chosen to not implement this in the driver,
> > because it seems like a big headache (manually tracking and dynamically
> > adding/removing all those sysfs files) for little gain (is anyone actually
> > hotplugging their fans?). Instead the driver just queries which fans are
> > present once at startup and goes with that.
> > 
> > Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> > ---
> > 
> > I've included two nonstandard sysfs files that expose the controller's
> > firmware version and serial number. I know the contributing guidelines
> > discourage nonstandard attributes, but this seems like a reasonable use,
> > for this kind of extra info? If not I can remove them.
> > 
> 
> Please use debugfs for such attributes.
> 
> > Tested by manually poking sysfs attributes, and in CoolerControl.
> 
> Not an actual review, but this is what checkpatch reports.
> 
> CHECK: Please use a blank line after function/struct/union/enum declarations
> #404: FILE: drivers/hwmon/razer_pwm_pc_fan_controller.c:103:
> +};
> +static_assert(sizeof(struct razer_pwm_report) == 90);
> 
> --> Add empty line

I think the visual coupling makes sense here, but I see existing drivers
doing it both ways. I guess I'll add the line just to silence the warning.

> WARNING: msleep < 20ms can sleep for up to 20ms; see function description of msleep().
> #451: FILE: drivers/hwmon/razer_pwm_pc_fan_controller.c:150:
> +		msleep(10); /* Synapse seems to use approximately this delay. */
> 
> --> Use fsleep().

Done
