Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796515577;
	b=i0wxv9EXASl/Ngmt1fOtTYEEL6x2QK1rPYhc/0bmUIQneUf0RLNA28VhMck8y75uv6TU
	 g2OPF2cR7ZfjrQb9tm2FUdRWRVHrGBT+ByxAggU8EUaqwc77XOV7vpN8aktzelhYDRJht
	 Ldct8j6QKveXohcni0nVeSKLSsQ4r3F2dRKUtIwoxiMt/YfclaR0vnBkgSNtvyZy5Kqr6
	 aR8llDSOrTnL3a6elZQAO5CP6/DYo2TIhOa0TJy/Fjx+V2wmlLBx3xg002Yo0YX55mH8l
	 RretOUBeCsE9rdiJMnckNFyA9H0kaaHF5KGZmvhl4+OWX9/pS0p2/R7gyb1219IIhMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515577;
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
	bh=KNcOlYlHBbUHhI1BY8XrP3sdznUHMO08s9umhvfqcBA=;
	b=uohvJMW/P1yYctsP0unMGxJnxXvXfwjWKkghK8+ehTCyMTyP5D6hMQ6TbLtS1JZHYG3U
	 ujXuDT89buMTv+o0DO7CbUovTEPTUzKukxJ0UVT+krIWnFnsIui5JZCStrWkfsg1at7jx
	 CvjcbWbe55gbjnzfk2Kou9lbd2qyLy4J+LoJPvLwSJ2aJUC1tlmcWmSqcQxDL6ZSntnSv
	 rEGQOAmUC+rD14whTJAC/HrJUyvJLzokr0EZxV0aqj5Ns2eyKIRenENK35BWUjRH8QGgp
	 RxRIyAxKdy5N5FNF4hPVGA11wASr9S1FxwmAIluRbRAns5mOe9o0YpSsLlrZzgsvSkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ltlZr0Xm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.30
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011030.outbound.protection.outlook.com [52.103.14.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E76606A31F;
	Sun,  6 Dec 2026 00:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ltlZr0Xm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UjR1NyFO3+O8yIvA7s393TS9EO4/W6/sf2ZWY0quvg47GOx7uD+08nGlpFM9dpNa/NF8Sw9hdQaYVbVhvBj511MZ0pOOHIn930CjhzbWaU9KfWRvyaEEhVZS6+VoCqRpQ79r58mB8/3hBKBb4fHK4TuZe1uH46s77mn30yp0u3pCmXLfZwNNEwC1UebHvp+JyIVw1b3Fub7kgU2ifqP3v+HdKfCFHpzgBeskxDdMx6ilmGXxHgCq+jf5whcuxg4EYx24e/iSeWPv/9fI51s+BZSXhHqJ1DmvinBhFttt/q5vG4Gk4uS0FXWz161DV+MPOdvpU8tn6q/FfIBjPQA0CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KNcOlYlHBbUHhI1BY8XrP3sdznUHMO08s9umhvfqcBA=;
 b=oJmUyjdejtQpWtTKSlVH/ayx3IGKIKAOVFS1t+o1RJmeOCOdwpM8uDoPEFDlXjWQiUoGYEk3oE3JQTfJaDbcfyKYN5+hMP6xjZuNzGaFftziYIVNAFHe+n2tvbmoXEzT740IA4lExM4ryk7g/U9x3E4m8VRBoe2AQsb6hCv6qppgFQuuxH4kY8I7uNQktC01pnEuENid2dVNAKmzjXPMT0/PwddpZ7a/nb9u6GugU+kpy2puXM/8fAzsEWb6EKChRsOxegD8o55kr2GHOsF9j1s9nyf/Ti2uveQdfddPbyUX5IwzVetjEb9LAnnglU/lheBChtjgbFtZ4KUonAcKTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KNcOlYlHBbUHhI1BY8XrP3sdznUHMO08s9umhvfqcBA=;
 b=ltlZr0XmVrwKFHNZAXhgNlJ8YEfjXRUuOFltFWZaxDq9FSEfOhEpIXtuJAXXRF7ntXTCITlp/aRsLnAlSS60eAf4hWktbmhjqp8HG8/SCcIi0zWO8dy911mle2gTsIXRKO7SjGOJZ44BEVbYsSeDLBym0QLww+bUKc1lUfar8rQpcF3UWkIuI2nSKfNykxQx99uCW9rwq0lUITQ3BbqVgTSGazSZu2IO7D5y7zaIlv9Lnf3hIUAr5umksZMgnCd83Uf8qXr0Op6Il5DctU/1Wm5mmW+QDknoOMk7vdscRoQDYx5DTCbeGpSXuhDwPJvSNfBbgyhrQQfVYJCkengpVA==
Received: from MW2PR12MB2523.namprd12.prod.outlook.com (2603:10b6:907:11::22)
 by LY0PR12MB320750.namprd12.prod.outlook.com (2603:10b6:404:221::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 00:06:14 +0000
Received: from MW2PR12MB2523.namprd12.prod.outlook.com
 ([fe80::336b:c57a:e118:4352]) by MW2PR12MB2523.namprd12.prod.outlook.com
 ([fe80::336b:c57a:e118:4352%4]) with mapi id 15.21.0688.011; Sun, 6 Dec 2026
 00:06:14 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: linux@roeck-us.net
Cc: chernyakin.victor.j@outlook.com,
	dmitry.torokhov@gmail.com,
	linux-hwmon@vger.kernel.org,
	linux-input@vger.kernel.org,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sat,  5 Dec 2026 18:06:04 -0600
Message-ID:
 <MW2PR12MB252325836EAE9823C329DD61A5482@MW2PR12MB2523.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <fd216a85-cf51-4d70-b1d3-29b81ed5074c@roeck-us.net>
References: <fd216a85-cf51-4d70-b1d3-29b81ed5074c@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR13CA0038.namprd13.prod.outlook.com
 (2603:10b6:610:b2::13) To MW2PR12MB2523.namprd12.prod.outlook.com
 (2603:10b6:907:11::22)
X-Microsoft-Original-Message-ID:
 <20261206000604.569882-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: MW2PR12MB2523:EE_|LY0PR12MB320750:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a927028-ce74-4cf2-6df1-08df532cbd08
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|23021999003|24121999003|22091999003|24021099003|12121999013|19110799012|8060799015|260925184616899003|4140399003|25010399006|41001999006|5072599009|51005399006|40105399003|26121999007|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?echq9mtqYbKvoZSysna/KbEFycM9n2pxUfz8oQD1P1AYG4Foyu78twdWSUI/?=
 =?us-ascii?Q?fOWi/CYLJpHQOayHQW0SizvkI8b7s6Bju6tYUbegVXyravcUk5bUlW3u7LDb?=
 =?us-ascii?Q?KdstRZD3GJNvqdgA8tmXf8nQCpBmSRvMN7dAGt/rEVtSwAnPHJ+0I6cuzzPr?=
 =?us-ascii?Q?atHGPulbg9dNrFPesxIC/NTQzO7/HUhqP7YZRXBP9IvHfNMr4lNe2cWw6OgN?=
 =?us-ascii?Q?A7qoUZczm1KqKNWdbDfshZqg3ZU3X9qrMWm4C9JzJTBRhBjGANegO0FFvDKS?=
 =?us-ascii?Q?/R60/1bDUzfXO0fPj4S+LxwjzIXN1od5DVdwPSDXTMrJc9y3YndvoDFNnS/b?=
 =?us-ascii?Q?ci8zAZRAUhTU6nhY2zCJGwb9oo4Eqts9rre5+F6c5kA3/ZU0ISNmKP8zHpAb?=
 =?us-ascii?Q?0Tsi7G+8cGNspzHolxq7EfMv9bd1UhbSFe7qET67Zav0akNz/dfUlAtjtKQP?=
 =?us-ascii?Q?w1xX5oAvW9Y08J4wIJedrbdsMCbbSIBxQrqS0zheJaRsmeFK9MwEuGrEGw9M?=
 =?us-ascii?Q?Wj7P4E63aWmAKkPHMadMW5jPaUpzFFwkdWjfCqE3P0nZf2+miyxHCGPgI82g?=
 =?us-ascii?Q?C+KnqFtZ6G8gafsdWfLVr5UlV5PLuOXu+eZXOBwTvENm7hsOmUxOhOmPNgK2?=
 =?us-ascii?Q?u1u/kQAAV4mqwVr35ola888E0PHvP7xGhI+5Ti/+oeaNX2xQcUT9PBcdLH8R?=
 =?us-ascii?Q?ZmfWMKovH7/KaOovb7FnDYjqA4hsO3As02Kbos87KiIpwBnsNcsRaGNuQB+j?=
 =?us-ascii?Q?wR8vI1OsYrgehJNGxba+mU5HIbNcKGZPvSRGjrKpKYt15ekJ/pMtPfNiJRGQ?=
 =?us-ascii?Q?bmLoACUUXr6t9FLg8EAOkw3X4ueuxUTIuKOXpeIkV0GeC0x5VmaabqzeHfHn?=
 =?us-ascii?Q?awB5c30hMSF+pTXytU97r05q3BzDnIr3y8qN9FiWP2BEwltpitw00PIux9iK?=
 =?us-ascii?Q?IjlOzT3eYuDYK3DLClgX/DjjR+wHcSLroo3nIHRAMzmeBbMJgOz6WEhpgt0m?=
 =?us-ascii?Q?RCWXUatVogsX85FpHBhK748H8HKW+SOJPO7vgePW6wtDPXJERHFHHdIZK8gi?=
 =?us-ascii?Q?LTROvM92WF46dc0axDEDUU6F0yaLKei0485EW1Uy9RGlaWWG0v+XxT4H1ZXT?=
 =?us-ascii?Q?D2hxsDA9lr5G?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RM0kO+4G33zSA5g8gtWlfrpvW/An6ZU0fEDn/6kvOqgujqy6AggSvv4s6I52?=
 =?us-ascii?Q?7x6iTnSiIA4BBuNRhZNQB4kRvYcX4kapwJ0ZPF9ZdsNW8OP6/0te6KUVbyqO?=
 =?us-ascii?Q?YDcQhfFYJUewhZGYc0GAB+xGt73t2rieZ5IA9JjMy2gGC1D2R2etoXKrA90x?=
 =?us-ascii?Q?8EcelWpl4IIoJhBNvxaPYryBN7/+tNKyN76Cbep84owr9MJOJAg2QA35A2c5?=
 =?us-ascii?Q?JhTk4w+lJ3/SiXgy555JuIYHT4dao5LKXJWnEfpsvjM5E04rE6wFL6qp8kZS?=
 =?us-ascii?Q?hZ7y/OMWEj28mzdGf9tnD/3PRTK1LBTBVoOl7eJrF8GvLpMq+PoM8KPFck0t?=
 =?us-ascii?Q?f03Gl4ery1So6vn8u1pgB4afl2cr/Ab0p5aiMckBHU1IfRlozSudobyzAW+K?=
 =?us-ascii?Q?9SH/jzRd01ZJI6b0IWcmLcU4sxQKNjLeAgtUSIIolZivir9lh5e+uTdBaYKu?=
 =?us-ascii?Q?0+qiklD4dDEjldinCk2TH60aKp+/VMwDvJGghKwoBBAn0B/LonnlcLuJqCc9?=
 =?us-ascii?Q?wBJ2TaGvJZXvoQ96HfHNdCACU1ijshO4FSoX/dusu1FwoJZ1mM+snZDeoLm9?=
 =?us-ascii?Q?mhqpI+DUn0zncO4Pmsyg48KTxG34TDfAF6OvpLL6ck4Ne2tZWtWk9KyBnS+i?=
 =?us-ascii?Q?uvCCynpe0zo3Pqtc+dk3y4b94Tj/2doaeKKNlhTNfPuufQL/3gGmaIWOcvKG?=
 =?us-ascii?Q?PkErEBd/ASvsbFdR0xhe+u4FAUHg5xVVM3WPYYUlP4B6jejuuFBnAaHqjFV2?=
 =?us-ascii?Q?uLKtlWsBIBM8GjPNdqPcWOp+eqZz8l5QcRPFOCv0dZ7ZWqD/TbFQzjcadZZB?=
 =?us-ascii?Q?gsYNkNocgub9p+hUzoyBDbpjvzx07plZThquU0f6sQtrpmVX+OJFdIpRlrVt?=
 =?us-ascii?Q?4fb79GwmYqZ5AVOZz5F6dx6Fes+8JizhxCBFsiwY9V7zwlFt24qjPKCDhb9v?=
 =?us-ascii?Q?kAkv5CHqFkUpMqOzP/0hVS9ENto5/NkxbL/Mx5FJUW1QlTChq2VtbMqVPHDh?=
 =?us-ascii?Q?zbUnKROZhC7KP+4NUljM5/3X2RodBNa29L0xuHiPln72Tkvm2oFAq7WswWCQ?=
 =?us-ascii?Q?aE/HHWqmVR/xJBDHb4aEBZ2jWePjivlBPxHdXXaTxTUX8Jl3wqb8gng4a1vb?=
 =?us-ascii?Q?+G7M1jOqBU+gjyuqi6WYdZrw+MngrLoe7BA8XXJmuWLeqSYs0d0Omqkj6EGv?=
 =?us-ascii?Q?1LQcvKHt/bFkUZfYThVTFCU8I8OFeRvBGTPW/C89pUvObYR6ZAQxP2jvysuX?=
 =?us-ascii?Q?Alp0ONqn/sUMVyWhd+JrzRyxYdVYYfoU7zVHg31W0NB2wBHRWG8ypA3Kxo5Y?=
 =?us-ascii?Q?zn079DOG9w4yCEsXyRcE+gl8URWCwHuzRnFomr2a5NH+7U9HS+eihjLa7wqM?=
 =?us-ascii?Q?D15tluJQRDE/wFlN4IYEisjxAKfwi/tkapnjhyAWg+4T8QR4ZQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a927028-ce74-4cf2-6df1-08df532cbd08
X-MS-Exchange-CrossTenant-AuthSource: MW2PR12MB2523.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 00:06:14.4053
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB320750

> >>> +static int razer_pwm_send_report(struct razer_pwm_dev *d)
> >>> +{
> >>> +	unsigned long timeout;
> >>> +	int ret;
> >>> +
> >>> +	++d->current_sequence_number;
> >>> +	d->current_sequence_number %= 31; /* Synapse also wraps around after 31. */
> >>> +
> >>> +	d->report.sequence_number = d->current_sequence_number;
> >>
> >> [Severity: Low]
> >> Is there an off-by-one in the sequence number wrap-around?
> >>
> >> Using %= 31 wraps 31 to 0, so sequence number 31 is never emitted and the
> >> counter wraps after 30 instead of after 31 as the comment states.  When
> >> d->current_sequence_number wraps to 0 on every 31st transfer, an all-zero
> >> response would also pass both the checksum and sequence_number checks and
> >> return -EIO immediately instead of retrying.
> > 
> > I messed up the comment, the code does match Synapse though.
> > 
> 
> That seems unusual. It makes the sequence number space 0..30.
> It _might_ make sense if the sequence number space is 1..31 (with 0 being
> invalid), but that does not seem to be the case here.
> 
> Sashiko's concern is specifically the use of sequence number 0,
> with could result in accepting an all-zero response. Is it possible that
> the intent is to use 1..31 for sequence numbers ?

It *is* weird, but Synapse really does seem to use 0..30.
I've looked through my packet captures again to make sure I'm not
missing anything, and yes, the highest sequence number is 0x1E (30),
after which the next packet's sequence number is 0.

Re: accepting an all-zero packet: yes, I can see how that could
happen. But is an all-zero packet a particularly likely failure mode
that we need to guard against? We don't validate the reply packet
too rigorously anyway (e.g. we don't check that the .command or
.payload_length fields match what we sent). If you think this is indeed
worth guarding against though, I'm happy to add that, it's only a couple
extra lines.
