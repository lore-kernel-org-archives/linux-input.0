Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.103.11.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796568399;
	b=szVilBWFEbmIb5UjJ8IonBr0rnD/rAYEKPLGBXKjb+L3QA4lLGSANkP8G+Dn+l+lwzAJ
	 VYnpjkHSeDsVqfGrKWGgRhtxYfO/mKfrFCpqSGZZ6uJb49V203Pr/6HqkXRJ4EelkvUaz
	 Gz0CVjZP9pvnKJGOg27PhxpWMr0o5gKlIDwUK9hCCuQtihTuxnToHmsXiYjF+sUT/gJBq
	 VhADgpIpwtqwKzYlfaXxyX79p0eU0hNVB11P4wY7L7t/iIIEPm+rTO5a8rzNfICGD5lOr
	 WFLzCBxOrLvKavT6o++ywYu2vvX6tLko2HSV+5sflYD3bHTUmx3H/Me0Wglt7OOt/ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568399;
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
	bh=i7tavq6S0ipbmwkTZMnFvA/MlSn6MRwcE/8E+K0HkY0=;
	b=4H65pE1oV944pa4ytqulmBimKXJa4QN9dmp29K8upBJIHC5Y8v3/6HmIRuE6/eCgcJHV
	 CBqncjw3R/WxfD04vWLFvJbvIHKoAqXDM1lpsOR5BMlsJnblGQHWqRhRKIrzTFPtU0nO5
	 mfVdorXsIUtrZg+MsUj+lzwX8M4InXVQuhBZzap4UGkHmkEiM7Uz+8SEktaREfzq4fZKY
	 HaGE9+NXZD+pNDHRJ8AXMWfWkDWFceQmMuYHUjLQ9wSLhbmNJszcYUksvcGxeiPyDfYlI
	 mRigr+LLlK7/sbQ5bcB2NEY2E/7l5VmjD4l34xClHVeGvDAacKGJnzzLYOebG3qw+/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=V0Nik6yK;
	arc=fail smtp.remote-ip=52.103.11.23
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012023.outbound.protection.outlook.com [52.103.11.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F037B606A322;
	Sun,  6 Dec 2026 14:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F037B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=V0Nik6yK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZGX9z9tXttmK0pL/gCm7snFvV9GGtxeqSuM6d1NhrrAijDfUsCLsdB+pgFro9dLE5zojalCYSLmNc5xsCLI8hyrDelVjD5ajW7JycgXdIDxy8dTLAdEArf0nG1m+e+g4i9RT4AIuG2SEznhpukh0cFDynRfREw1ZauWpM851Mvy45NpV9u65qua7YoYjH4HHS7jOrdbbp8NW0a83dIvqGsOg4IOSPOz8vk936VaVPyuQfgYc6mBErMngc7DNg2ueoeMZm7s7cp3x4xEW2yGH7QzKVAp2hitkusW80u5A/qPutH+xmwH6kHNyPn82qo5hTyxxny+CewseCVT1X5J5pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i7tavq6S0ipbmwkTZMnFvA/MlSn6MRwcE/8E+K0HkY0=;
 b=V/zNmoQBx8TF5NIXeQbPuS2sbv34iynOEBQ3/koDetKsZ6UvdTj9yHWO4pxrnqTn7ipKHOuzNrAqrDP3ioMeNJUrNNQ02XRQR9E5boVVGVoqs6TdwkqFlte9U41Y0tD0M4/A2GtaigQZnlDdPrTrUV5sysOYW/Q5M1HrDbwiUN8pQilxxbzRC+qoIJ/WlotP6D5+Us3Xhw6jztwnYF4C5QuAcLq7KKvb9KHzL1//fUzt8dLx4M4MDN5eiEEvmyyeG2llDlYhcqFibQ7nR1Bn6QEuLjkI0bSbsC1Y5Rv+OqbQ844Z9lHyZ3cUnvIjdn6fqpd0b+XKEZRQ7vbIKPZg0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i7tavq6S0ipbmwkTZMnFvA/MlSn6MRwcE/8E+K0HkY0=;
 b=V0Nik6yKP05N78jnADBaaIGoDE0Vr8ctCrfXAKT1xydML13NcefZsmex2fXnVbsUjN4qHla0+e0/nkP0r1nknHEf4K0EZtlnFLe9yVgNXHgigMCCqPpWPp/VxIZSb04aBrMfWA+b6WwgPFOnmQgh6YxRSKTrjC/72R0HMTdI+sbtOWNiO9ybRpdQIgEIFWfkcpVeUTwrJQ8NGYN8gD4WGOFB/SLkEjQXJxt+bajeOglHoOg7TCNQtNWMGdr6oZvLSrGhOuxM38WUd1Y0bjhFWW9d6jGmwMyCJU2TTTI/3ikDXdrv6ljKZOjcxY/4uiWz1pn0frBNdzitpK8xZRu31Q==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA1PR12MB9465.namprd12.prod.outlook.com (2603:10b6:208:593::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 14:46:35 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 14:46:35 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: chernyakin.victor.j@outlook.com,
	dmitry.torokhov@gmail.com,
	linux-hwmon@vger.kernel.org,
	linux-input@vger.kernel.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sun,  6 Dec 2026 08:46:25 -0600
Message-ID:
 <SN1PR12MB25285F20EAB355A45871DD4DA5482@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <127ffc49-8561-4ec5-849d-aacf330f6318@roeck-us.net>
References: <127ffc49-8561-4ec5-849d-aacf330f6318@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0P220CA0015.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:ef::35) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261206144625.77764-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|IA1PR12MB9465:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ce70bae-4f99-4d5d-5805-08df53a7b86a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|260925184616899003|25010399006|4140399003|24021099003|19110799012|8060799015|5072599009|23021999003|41001999006|22091999003|24121999003|15080799012|12121999013|40105399003|26121999007|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?hCeCjEFwzbpZUlehgDkbDrdni5X9uvzol9mB3NIPtZYPJrK3AkiBlCdOruqW?=
 =?us-ascii?Q?sHArxx3Z10BFE7xVzXPYRMLrAWjVQYZIyTmYqNXYNlio3/fY5S14GyxY3Nrh?=
 =?us-ascii?Q?aI4AdTtHlL5QvDzxTVWm0MixNUHxrt1S+AzyGjZO3unCdD8+Wop13gJFt/XH?=
 =?us-ascii?Q?uJ/OJQRbZsgO4iN0nRMm1AERGoGcjxy4EtjlAUJshEoRHofb9ecgtfLkA1m8?=
 =?us-ascii?Q?Cdr0afze19oykIWszplyyUGLQ0B4xMSR6hsIwpXNFjS+lCs8iloBNS+6vjUp?=
 =?us-ascii?Q?aHq2LT8fS/qG2RBdAdG9L0kcWpFALm1l0sctyIA5dFQS6TzMA2HozRuG/V4S?=
 =?us-ascii?Q?1MzHlpk356Ocz1hdVxrSb86PpebVXPLkUl+T5cLT7uoG5xeaQA+HMTqOJ4De?=
 =?us-ascii?Q?xqvrotm38ZdWbUjyy4sPQjeRMdKw7074biqDsGg8XFDbugPaB2P9kyD5Yrkv?=
 =?us-ascii?Q?Yy7tRfUvULaQd0f34N4ZZW/uGucY1+9DVKS6+tAkN1QpVUdSwWdChmeFVgMt?=
 =?us-ascii?Q?Ht/EEBZZMnkZ3VYqDN1KP9fF/YcEauYmnlUUCYa4iwIewg+Tfpg8K9A9V75v?=
 =?us-ascii?Q?ffKxKYsx9uuPV0LPtG4Fd8M7nIQQwMRbIXfWcqEm5pC3iy+x2p/IelhMoR0d?=
 =?us-ascii?Q?fXweX2pX3qeRGSpL/MqpmRIx1KKa4RgUFlPZ26W59ib4+LoHo1DGSNcfgkca?=
 =?us-ascii?Q?pxYenpwcPxEpTKcM3GoaU1f6CjKqL/WmGbJ5G7+5IEe7Txsc47Fk+9suAL1X?=
 =?us-ascii?Q?602s3cSwbyYoKupSHRvSPSQ6pN4LX7S9yOLT7lOxHhz/87KuYKFzJsRGIXcf?=
 =?us-ascii?Q?M5dbDyB91mGWpGco7CMqcpKqWEFAz/Fqns1QMWHIsY0mEgSgL/gXGGeIntXI?=
 =?us-ascii?Q?fuTXCrOri18nRraSQATy4ECi2vLSDtrSM6ihJdweuhFk8nQxmoULihKE0iPu?=
 =?us-ascii?Q?1XlceJCngyMDFg2yiRmrESWtqgjc2hlIrK3xkXrOYlkE20uXx5Phfrfvzq+A?=
 =?us-ascii?Q?soNBgfTxFfZZKDzlIYfqY/xE1+tiUFNTEhFqH8Dw0k6hlbEWv0jsJkfbjpjc?=
 =?us-ascii?Q?X5Te8RChe1v0w6wmU64r1ZTYbXzBmdnii8J07wfUSJdf2ms3fhJVNRFyN6mt?=
 =?us-ascii?Q?gtd+zD17ba3L?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UPjF+tsVVogM+fRYr26BXBnhh3rqmZrLjM7cb5Tm0iCtoE/1OfI8mdhnc3Ln?=
 =?us-ascii?Q?bE7bz7eZalMSfB1D13mQmwEOudX6a3mQjgEgn+mKDrA6JzTjjKQYoipP88MU?=
 =?us-ascii?Q?N8ewmxzt+SAkUK0rq3Lb3XWRUFejwW/p3wu232SX35yPMpct8N2HpZdjHEV0?=
 =?us-ascii?Q?h3uUWIDocVGY9niUFveS41eKcLPtDAYcwAyVKkh1Za5y51J5VJKB+NyRnvaW?=
 =?us-ascii?Q?xDZnzHaUQ5R8fcpguGrEYcniR6mtARc9GJfrm9qU7wICEYnApekoZzFt5JzH?=
 =?us-ascii?Q?bIRduoCfrbK5dHqqs/3BbFebG4tQyRGPcgDfG/ujAohdHfrz/XlKt+qpSI0F?=
 =?us-ascii?Q?snoeoXh5RnTWC7geTUGymcxPsTvIwoBxQI4BNVX+If+4vcaoQmMqjfmLLkzP?=
 =?us-ascii?Q?a9GxfZD/cTvEFsppgR4Qt1evwdVqR64t3mn7zefTcScLnhmTEwkg6h7wVYjM?=
 =?us-ascii?Q?cWDOzD5Z5v2fH1AD8VTBxqBYpdoNuWcpvbrsgGApEXXZIKApb+RYq1d78Qjp?=
 =?us-ascii?Q?M0qIrP3oIX1MXQBSxE6SbOsypCmxPq/pfmDAxIZHGETMQ28hPNscbCiWdEl6?=
 =?us-ascii?Q?AklmUlpp/o3kuKzweF5YYEn1uNUawOvBJ+WzK1ljWzJF1fRVMXv4j6lGBmno?=
 =?us-ascii?Q?M1ZFsA9sfWsW40UH8xsieZuafyf6fsV1p9PhBWd6SWn0LgWyQD9GeA82zo3b?=
 =?us-ascii?Q?CUyAwROgNm5gNutDeS0FpFZDpP6uAyN1UMHDXOAZK8OKn3bTkCzI5q5vxg8o?=
 =?us-ascii?Q?UNYsyy2WZNSAa2vr+yhEIXu86a64/LPl9eWDXlQzxlCQ9Hi9knhInTWNblen?=
 =?us-ascii?Q?f9dqnDK1tUTaf7ewOJA2IjJmrlwyDVIxrRGJuVDsQs3o++vKu/KdZ/cjTHcc?=
 =?us-ascii?Q?02adIJgHXTmrgKaj0piJMzO71S7MIMQWqrJ1fqHtinSv5HBDkClA2YibxDTk?=
 =?us-ascii?Q?v8ZkySntoVvtaB55yAGw/h9GEWYcGdsFPr5TvtTmQeyBgoSekaMIPN2WognO?=
 =?us-ascii?Q?LDbnnGOJw9i+SGq+tkXvvKyG/zzMjhTqyxSrv5JzzxeR9IOY9ZQBBGHL/ZF4?=
 =?us-ascii?Q?B2ygUnOZ9znfYRwuie06s4xm5kKz+PZkOh/2Eb6srR2d82rDLmylmyeMdOaw?=
 =?us-ascii?Q?Ib5Tq6FCLkBQnpRCZeMo9bWFUWDkrNWqMXRfhFE/jHdBuqx6MF75rFKLInm9?=
 =?us-ascii?Q?6ik8pNETwKX1TtToY/joj1+9Z7+GP4cscDzjRxNKhE8kDzYstkVTGmk8g0n/?=
 =?us-ascii?Q?LCkx9h4EMnAR2e4CfPCJkHMFLjiRaONwDY/wHczQZjQUdAR4iYMoTv85qcTS?=
 =?us-ascii?Q?rWTgMiVgpQDoTSCVc8XEVGpsHzAwukOXzvN+nH0cHE+Eki3jn/kBueAJ6pS5?=
 =?us-ascii?Q?m1PHXpK1HzUXD88GALUkRb22RSFGs9B/mUVmqNzLekJ8pikS7Q=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ce70bae-4f99-4d5d-5805-08df53a7b86a
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 14:46:35.6134
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9465

> >>>>> +static int razer_pwm_send_report(struct razer_pwm_dev *d)
> >>>>> +{
> >>>>> +	unsigned long timeout;
> >>>>> +	int ret;
> >>>>> +
> >>>>> +	++d->current_sequence_number;
> >>>>> +	d->current_sequence_number %= 31; /* Synapse also wraps around after 31. */
> >>>>> +
> >>>>> +	d->report.sequence_number = d->current_sequence_number;
> >>>>
> >>>> [Severity: Low]
> >>>> Is there an off-by-one in the sequence number wrap-around?
> >>>>
> >>>> Using %= 31 wraps 31 to 0, so sequence number 31 is never emitted and the
> >>>> counter wraps after 30 instead of after 31 as the comment states.  When
> >>>> d->current_sequence_number wraps to 0 on every 31st transfer, an all-zero
> >>>> response would also pass both the checksum and sequence_number checks and
> >>>> return -EIO immediately instead of retrying.
> >>>
> >>> I messed up the comment, the code does match Synapse though.
> >>>
> >>
> >> That seems unusual. It makes the sequence number space 0..30.
> >> It _might_ make sense if the sequence number space is 1..31 (with 0 being
> >> invalid), but that does not seem to be the case here.
> >>
> >> Sashiko's concern is specifically the use of sequence number 0,
> >> with could result in accepting an all-zero response. Is it possible that
> >> the intent is to use 1..31 for sequence numbers ?
> > 
> > It *is* weird, but Synapse really does seem to use 0..30.
> > I've looked through my packet captures again to make sure I'm not
> > missing anything, and yes, the highest sequence number is 0x1E (30),
> > after which the next packet's sequence number is 0.
> > 
> > Re: accepting an all-zero packet: yes, I can see how that could
> > happen. But is an all-zero packet a particularly likely failure mode
> > that we need to guard against? We don't validate the reply packet
> > too rigorously anyway (e.g. we don't check that the .command or
> > .payload_length fields match what we sent). If you think this is indeed
> > worth guarding against though, I'm happy to add that, it's only a couple
> > extra lines.
> 
> Did you try to use 1..31 and/or 0..31 for sequence numbers instead ?
> 
> My personal preference would be to either use 1..31 or to use 0..31
> and have an extra check to ensure that packets with 0 sequence number
> are correct. I am not convinced that the Synapse code is correct.

I tried using 0..31 just now and it works, the firmware doesn't seem picky.
I could imagine that the reason Synapse uses 0..30 is because, somewhere in
its source code, someone wrote "i %= 0x1F" when they really
meant "i &= 0x1F", but since both work, no one noticed.

Also, sorry, I think I got confused about the all-zero packet. It's not
that the current code would *accept* an all-zero packet; it would
recognize that it's invalid, because 0x00 isn't a valid RAZER_PWM_STATUS_*.
The question is about how it responds: currently, it fails with -EIO, but
Sashiko is suggesting trying to read another packet instead. I think
the current -EIO response is good as is. If we get an all-zero packet,
something is really wrong, and bailing out immediately seems correct.

So, given that, I'll switch to 0..31 for v2, but with no extra check.
Does that seem correct to you?
