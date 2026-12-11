Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016581;
	b=QYqNRQOkqRVi5R7UvWQ7zDTsJ/wUq0JmhdngOjj2wMytEuTZGS5wMCBDyo0N/VgXvU9/
	 uUsGB9RZqLFt7xWTasjPN5ceJQNan4Jj2WDemxlj74gZoZs1tQzHlgauLoLpwlmgibtzz
	 8nGWmH9Vz2hOdozjUEqj+Jn792JscPcyBVdie9Gg2nf5h4Fy/ZU4rZHqbmlEH5tceAnt9
	 borG8TL4BIGumiTHRJZf7vF8QIur/NlhfSW1sUHwFReT8eEzWCWOexo4MfKpdRccmMHfK
	 Huv+Dsu1ml3NYrUvtnUfqlEKNUOmm2ODpMU+E/wrmvSgWkeQ89Nq/vQTwF1OHOIOiTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016581;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=YvCC+Kn6nQu9yTHzxJqaoT7/uvBxxykvQL3uToXq7aY=;
	b=Ct/Untq3Asveu8cTYgDjcbM7Zt7grWPaHYXdIDvuDAOfSJEe01kk7dMtXHj8vF6kWoJz
	 Z1i0K7Yf0B6TZun4CnT5OGLKqEq5MYr2fZuIht+CBv6fFO6coEbcfHsrAyNLGjOo4X3ZP
	 ExiYeoqbjOvBRihiFs/s5uMjLbp64iVM/cichSszipUqUyy4VW2g5xC9ZV6cDPEq5MSku
	 j1cMiHidc6/VHd3r6/TfYp5gvA+nx6rljiB0eYRp9SlkS0NwxEbC1uXakv+qcKVnCbxXB
	 Wd2VDP9m8R6+gQa58G/cCx5beGAyKQLUgRop5P0upfVtoG4cGqlK2gXM/XbSZY13qlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Cnvl+5tC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.69
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011069.outbound.protection.outlook.com [52.103.23.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA422606A31A;
	Fri, 11 Dec 2026 19:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA422606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Cnvl+5tC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yvtBi63gXj3fflQTQiZ/KSjNV0bYiFbz4PASXiam1sN3oof50d24guuj4JFS3P7+7r+RtsSTHgLAju4bEfbj0t2Zw1OL7LFLIGVghdYGHtM1cDQHtBzyWiBEvLHdWkjozI0WE/6RVgiLKtzHhLv6zh0dAQCE70MJv82VR04404UNiQQyBLlPv/YsLs0sIAwEM49k1yUOoJC0Cie0WL0bZvx59CkeNKbdmSGTFdkUPwEiClYfyQgo0xdhr5gRoPLlYrOjTDlsKIfYbls443LFfV/DsApdxU3PHmy2O82C4Kv6hZL6POxycKX/2ovF6OF8ZjaQDgnRuk6C7K6CY+P9CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YvCC+Kn6nQu9yTHzxJqaoT7/uvBxxykvQL3uToXq7aY=;
 b=KH53jtJ9cSq8c3orrbvejAq2bWs9xPjJPUQSBT3BJvhKpjL3299y+Tr1ME0ia7dl2Bq/Ggm1lOwuqj6c04PhikVaW0j9jlMx/0Dg/VKcyqWKNC/mz8s+VhdIN+21usn8Yo0ibTbredy5unUiXIqoTFviRJcl++n8zFtE08Mk91Y49qN212IhAw/RHeME/DTehWlw9XgKj7Nc2pHpnk5caBlJuT0W19YNoN4PozVgaqWGjIy/wMFFdszdknRlkD4DN0XguI8AU8XtGxJZio5zW+71Uew/k97f81f1gmYY1sueEnRH2zpt1S9iPXJNXD4RDHKUVVvtDpmIDWbGaTrMfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YvCC+Kn6nQu9yTHzxJqaoT7/uvBxxykvQL3uToXq7aY=;
 b=Cnvl+5tC/y/Q8AF27aHAgojwC3sPl/c9qIscK5FJdbmtNkbKNvUaIJPlvGCOWi2BszH3Fn46jod2/fE28w/rUzxKH/icNmPAHPKIkMSIXrDVqEUTCFY6Ks306WfAoeukLEj3f7uEOmuJgdWmSgqQJoQNXUwpO8Ltzt4a+fp6BvUqgNGtc2FsExbHNPUf6e2TzNEf7s5dFtEA50QToWQx205ZrJJ2HjxNWO3ydgMxymhf77sjyXK0SNJ0b9a6PjFqa6mQ+BviR8cj1ugLnAndSkzsdUi+ccDg7vKwiEYkGM2r7uxk5hUA292q4274b1z1WYEcEhKuy9DRmkxTgJwYlg==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by SA1PR02MB8638.namprd02.prod.outlook.com (2603:10b6:806:1fd::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 19:16:18 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 19:16:18 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Lee Jones <lee@kernel.org>, Haiyang Zhang <haiyangz@microsoft.com>, Wei
 Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, Jiri Kosina
	<jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, Michael
 Bommarito <michael.bommarito@gmail.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-input@vger.kernel.org"
	<linux-input@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Hamza Mahfooz
	<hamzamahfooz@linux.microsoft.com>
Subject: RE: [RESEND v2 06/10] HID: hyperv: Validate VMBus packet and payload
 bounds on receive
Thread-Topic: [RESEND v2 06/10] HID: hyperv: Validate VMBus packet and payload
 bounds on receive
Thread-Index: AQHdiOOToCh+PBPb1UmvKuzC0Jhx9bdYKkYg
Date: Fri, 11 Dec 2026 19:16:18 +0000
Message-ID:
 <MN2PR02MB68639EE7E90F65F2C73AC093D4532@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261210201714.3623433-1-lee@kernel.org>
 <20261210201714.3623433-7-lee@kernel.org>
In-Reply-To: <20261210201714.3623433-7-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|SA1PR02MB8638:EE_
x-ms-office365-filtering-correlation-id: 9331bc55-1e13-45ad-7553-08df57bb3bdf
x-microsoft-antispam:
 BCL:0;ARA:14566002|13091999003|15080799012|24021099003|4140399003|25010399006|41001999006|8060799015|19110799012|8062599012|31061999003|37011999003|1602099012|40105399003|52005399003|10035399007|102099032|440099028|3412199025|4302099013;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?lEcpJWKklp2JTl0c2KHDPWJf5CdDTjoboDkc2bMiTTwAMEcdwOHZ7BQ67eTz?=
 =?us-ascii?Q?yVkZmijbqr6lP0gSSawfHFqV0gE9MO2DsdPDVGzOdO7XbRfSG9Sjt5N1jRVu?=
 =?us-ascii?Q?RcB5idscMEg50nmbVHqTHva5ff4WMP5UEUbrydroWEUsGi1yHoOE8hA/qpUO?=
 =?us-ascii?Q?B3cCvTnl1XRrWdHx2ZWmOvAkz5PZYTzFtxw4CUctn7oEr4vngaOzOeYDmPvw?=
 =?us-ascii?Q?UqhBiXngWpureFcdC5xA2NXLCrqh0tZp1JTqvlOTH7AQip1HYj11y4fZhVOS?=
 =?us-ascii?Q?l9kwjKd6GmSv99jMFzyGgPMMYhXw/Hb1MxyJjJyaPWeGZtuhJwchNxg6nNKP?=
 =?us-ascii?Q?d/5JMcy4v1OZA1/5JrRV0fj+kVMl6AqrAI/ojfkN82pUF7P5oH1wdhlb7lfo?=
 =?us-ascii?Q?mizNXlk55LK6b3XHIYjaD4E4DaROk6WOfxrzCmqoHncIb8wz3JLQqnN0cPur?=
 =?us-ascii?Q?f1CwxM6mAiMURLr/cUI2YGTXrVc/N9mu3fUZHS11NJsUVqgYshpi9p123iNZ?=
 =?us-ascii?Q?aSOgAq61dnajcPl/yvd/1jo+di8eCH1F89EaeuIUkPNKZdAlGPBDtXXXo1Vr?=
 =?us-ascii?Q?4lzmOKYPPLMUKazQ6oFdOfcxhZkpJCvQwU0cdf1gQOC8PdAFAaQRBKrVYTIp?=
 =?us-ascii?Q?waPzEfcW8TTR9LcVm97t+aSuc5VUkUzEB1zbzLFFpCcvb+l/5IrLAkRHpKmM?=
 =?us-ascii?Q?99/kjKHt2d/ev56dIK1d8SAABHFz77TIBFg9o5H+HXDQF4Fc23bVHv2moaHM?=
 =?us-ascii?Q?okP4MG3vcoLEYjx871vC2wQXZVDemBCds5Hpy4V97LDMvVNAbeXRSVolZbd9?=
 =?us-ascii?Q?w7OzYAsa7/bafYamIIcmA4u/gPlYQ1ruv9/ckDqcrZEPfbknvLxuKRlzjmpI?=
 =?us-ascii?Q?oRq3aPc4RCYwXa1cMtGMW4FCtTVaL1HGaSf2pR7tmWLKAbdP+EZlAhbE/ZMW?=
 =?us-ascii?Q?itr4hEvk7QsXQpwICSV1jvyywpxaZb1i4GZ77azQNKzPLzpV139XS2+Y1FwJ?=
 =?us-ascii?Q?fPfphMQECM031RFjK3Tc11+KhI5WG8ba7TJ4ctfZnQOJ/5AdutQ/OJHlefb5?=
 =?us-ascii?Q?zFNRVomt?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?/p1Yo8NGKJa4718rIr2SSFl32Ma41awRQjhMTLbcvqLxZCsIORgda3PlOcR6?=
 =?us-ascii?Q?BBzYYum/cNrLWyZ3Wy8Q75KEBQxsXsjJAlQ+E38RS2d2Mb0CVsBpSxMOuo2R?=
 =?us-ascii?Q?hWUZufUkeCexLocABfJpR4L5TaNxKBaBzmhc52CU9qSa54X+zNaGUOlO6XZr?=
 =?us-ascii?Q?yGi4CDTYYD5TFbTN3sX+r8zb6qynGPl/9i7mDRoDnxwh4M8iGPcdtXpATsxp?=
 =?us-ascii?Q?6TOHQ41WtLB0bmygVnk6H5S9jh35JFKokwW3fdbg3YQ8nuI5toP4MW5Xncnd?=
 =?us-ascii?Q?KzaKqsKPeqb2UGC8Ed8xAY+u+3qQjkbdEkwHLjX6V2OO3eKNSCpvn6ioOEHb?=
 =?us-ascii?Q?3kviwFPt+HS0aCGauFe5vybC4nhMOxsTBeC8qEfmMZYKrJYDHiinh0CqEZZQ?=
 =?us-ascii?Q?CYP+MvQqvzS3sztVc79D+u581O8F5/y+xbxiJk3JqeQ5L25UFfKzp311w86T?=
 =?us-ascii?Q?UC4gMylIpNlgi2yYV+MgeQ43clfVDmdAfNTzYIGywaXtseEwkJsaPrmnDZjG?=
 =?us-ascii?Q?fjhq7lOp7JZppi9QPwxU9a2E1QxIu7oOKXFljH2u1AoA604/+yEB1ByQdzYv?=
 =?us-ascii?Q?ympnBcjoNz3FTJxAANBnG18vOpvhS9SjBzLcC//aPwPiacPpX696TsEuiG2D?=
 =?us-ascii?Q?dIQCX3DM1tWVWRn94Bdphcz9qiZ5dFjkHtTyRqds19l2aaGF6VQ2fnSdRNSI?=
 =?us-ascii?Q?0EavWiI63pK2NluGP9Bpq0ZXaX+srwY6d3ZAQCW8dySpK6OmxZV2OZIpQbaE?=
 =?us-ascii?Q?CFqH/+xkxwSxEx9cX10knNU5n+QYmwWktOiLpkRCTxsi5EOQUuIna8+faLDK?=
 =?us-ascii?Q?jJ2vB/v15TY4CqdUntQVVEowqy7+ltKYog94UNzYEjLD2/kWU1aUcb8JYbgw?=
 =?us-ascii?Q?jnJbR/+j4Y2DdgZSisguf58kstjAq1kLIi38Fa+ZyE+l1LMaR9AiNRNeSsOK?=
 =?us-ascii?Q?0wp2cDz5Cts66/cBy98NLe7W+4Q8Mfqfc8Z31kZqoUpW0+EX4+YK9dSPKUQt?=
 =?us-ascii?Q?V8ah+zNyoaKILbf6LDVKfo8iHc8vVKxrfFHctkD7u/Atfrse5ylDQqEBEDxL?=
 =?us-ascii?Q?s4qBp3BOybYlD08KbV4oXpJGVGUD4i5J98YJuTMMAo2wb8S38OcTwA7Dv/ok?=
 =?us-ascii?Q?BjxQ1bAZpLHe/oqbrs0ISsE6L9OjpCg5hiyUrNZyxPYG2dLV2a77smkzWMCq?=
 =?us-ascii?Q?HlDBbGJrJRZ8e3qalRSWj78eLVGkwmL1PVjKUxEy8T4ljcL6GoQLh9V2oauj?=
 =?us-ascii?Q?ubFWbplzdphGgQULUokHvqPkq56lFOz33IWte+ayi0lQRqgKZdxwVT6qKkSr?=
 =?us-ascii?Q?SswEc8tuzM+74VswclzLWdGaLFn+AOc/rrNtBJRN0bpRJoiCpGCQFA536O9w?=
 =?us-ascii?Q?lP4Jl24=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR02MB6863.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9331bc55-1e13-45ad-7553-08df57bb3bdf
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 19:16:18.4753
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR02MB8638

From: Lee Jones <lee@kernel.org> Sent: Thursday, December 10, 2026 12:16 PM
>=20
> mousevsc_on_receive() dereferences pipe_msg and hid_msg_hdr without
> verifying hv_pkt_datalen(packet), passes the untrusted pipe_msg->size
> to mousevsc_on_receive_device_info() without checking that the VMBus
> packet actually contains pipe_msg->size bytes, and copies up to
> sizeof(input_dev->input_buf) (16 KiB) from input_report->buffer in
> SYNTH_HID_INPUT_REPORT without checking input_report->header.size
> against the received packet buffer.
>=20
> Validate that hv_pkt_datalen(packet) covers the pipe and SynthHID
> headers, that pipe_msg->size fits within the received VMBus packet, and
> that input_report->header.size fits within pipe_msg->size.
>=20
> Fixes: b95f5bcb811e ("HID: Move the hid-hyperv driver out of staging")
> Fixes: 934b7778aa7b ("HID: hyperv: validate initial device info bounds")
> Closes: https://sashiko.dev/#/bug/linux-03d64dd2-820e-44e2-ba9e-b4a70f1e5=
5ec
> Cc: stable@vger.kernel.org
> Reviewed-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
> Signed-off-by: Lee Jones <lee@kernel.org>

A couple of comments. First, this is a step in an ad hoc and piecemeal
approach to making the hid-hyperv.c driver robust in the face of a
buggy or malicious Hyper-V host. See [1] for a similar step in the
hid-hyperv.c driver from a few months ago. See also [2] and [3] for
my comments on doing improvements like this, and the implications
of the underlying threat model and on whether such improvements
should be backported to stable kernels. [1] was indeed accepted and
backported, but I'm unsure if that was a conscious decision by the
Hyper-V maintainers, or just the default process kicking in.

Second, I'm concerned about dropping input packets that fail the
validations, without any indication that a problem has occurred.
Compare with timesync_onchannelcallback() which has been
comprehensively analyzed and hardened against bad input from
Hyper-V because it is used in a CoCo VM where the threat model is
different (see [3]). In timesync_onchannelcallback(), and if a validation
fails, it outputs a rate limited message to indicate that the Hyper-V
host is providing bad data. That gives the Microsoft folks the
opportunity to know something is wrong and start figuring it out.
Silently dropping the input packet becomes a mysterious failure
with no way to take action to resolve it.

Since you indicated that you had not tested these changes, I applied
them to a linux-next kernel from about a month ago, and also added
some temp debug messages if a validation failed. I ran the kernel
in a local VM on my laptop. Mouse input is being generated, and I saw
no problems. That's good as a basic smoke test.

Net, I think the additional validations work correctly. But I'd like
to see rate limited error messages for failures, like in the timesync
code. And maybe someone from Microsoft can weigh in on
what the policy should be for improvements like this that aren't
really warranted by the threat model.

Tested-by: Michael Kelley <mhklinux@outlook.com>

[1] https://lore.kernel.org/linux-hyperv/20260710022854.3739558-1-michael.b=
ommarito@gmail.com/
[2] https://lore.kernel.org/linux-hyperv/SN6PR02MB4157EEE7437300BE9443AF84D=
4FC2@SN6PR02MB4157.namprd02.prod.outlook.com/
[3] https://lore.kernel.org/linux-hyperv/SN6PR02MB4157D595B990A321BFA85B40D=
4002@SN6PR02MB4157.namprd02.prod.outlook.com/

> ---
>  drivers/hid/hid-hyperv.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>=20
> diff --git a/drivers/hid/hid-hyperv.c b/drivers/hid/hid-hyperv.c
> index cfc061dbdd24..1de03e38f363 100644
> --- a/drivers/hid/hid-hyperv.c
> +++ b/drivers/hid/hid-hyperv.c
> @@ -272,14 +272,22 @@ static void mousevsc_on_receive(struct hv_device *d=
evice,
>  	struct synthhid_msg_hdr *hid_msg_hdr;
>  	struct mousevsc_dev *input_dev =3D hv_get_drvdata(device);
>  	struct synthhid_input_report *input_report;
> +	u32 pkt_len =3D hv_pkt_datalen(packet);
>  	size_t len;
>=20
> +	if (pkt_len < sizeof(struct pipe_prt_msg) + sizeof(struct synthhid_msg_=
hdr))
> +		return;
> +
>  	pipe_msg =3D (struct pipe_prt_msg *)((unsigned long)packet +
>  						(packet->offset8 << 3));
>=20
>  	if (pipe_msg->type !=3D PIPE_MESSAGE_DATA)
>  		return;
>=20
> +	if (pipe_msg->size < sizeof(struct synthhid_msg_hdr) ||
> +	    pipe_msg->size > pkt_len - sizeof(struct pipe_prt_msg))
> +		return;
> +
>  	hid_msg_hdr =3D (struct synthhid_msg_hdr *)pipe_msg->data;
>=20
>  	switch (hid_msg_hdr->type) {
> @@ -317,6 +325,10 @@ static void mousevsc_on_receive(struct hv_device *de=
vice,
>  		if (!input_dev->init_complete)
>  			break;
>=20
> +		if (input_report->header.size >
> +		    pipe_msg->size - sizeof(*input_report))
> +			break;
> +
>  		len =3D min(input_report->header.size,
>  			  (u32)sizeof(input_dev->input_buf));
>  		memcpy(input_dev->input_buf, input_report->buffer, len);
> --
> 2.56.1.987.g2ec0ab4260-goog
>=20

