Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797310329;
	b=CF2bGxE6PlehGGo1fhgxKkxTOpe96TAwO3H0+cHUmoZp8XcuBsWR6/djLNJbG0fT4GO5
	 WY7T0R93so082CDDpKU0prF3xvyj+hU0/swZrlBT56uQ82+BOQlhjpIh9LCdU0shjpg1u
	 V2OL8BEEatR5aadd8Z8C7re7fXUP40CTg/KqQIayjKInFZwW9i96TSLkN/LEGOrPyhLHc
	 OZRSDH31F7iWQxEISFA82H8vYAwiq+iO4zl0hzvpLrm9qhmKt2YjItoKL5xHHF4Nac8ZQ
	 HbDU5vbvX1jIGl+DTZEhczhV2Ikk/6lUHXSngZDlmFk0Pif42AKC7R8+1bRMKqIgFdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310329;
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
	bh=Brgto/NEHHDcIixvtf+mmqkcXJfINUjtPio8qzona00=;
	b=B9EM8DnGHMKiTmTW3dAQiuxs8E5XUn1Q3caF6t74CTd6KrtPVwrMaVKQExua5Rw7GFuq
	 yDTXU0CUI6p/geO1wDq7NGiVVk1C9yFtyscAznFJCDUwdfb23SVxfPhM3uNFOioNOLngi
	 Gch+wwW2Qqvj1QBkBXFCfFxt0x4dV/Hqa/f1GkttOiNG4aqzLpdVWvGaBdtjT2ifYLrlt
	 5iFRq7t5cgk/HSU634KbFZaT66hjQwRyOIsha4ptf7iHDY1a+OtbGUUWBioKzoDairFHo
	 ojKOjDYbXpbeqVQil3zRoIWilEWR8qhzmK3BwkFlJZd0ryH0yrCvYT1jMb0xenBZEyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NtpAjQqP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.58
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012058.outbound.protection.outlook.com [52.103.2.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA396606A31D;
	Tue, 15 Dec 2026 04:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA396606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=NtpAjQqP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QbG8Dm2qcGb0L9NLX0PeeN5cbrfeJdRWCo/Ulv7qM2UBM9hoj8jXJ8kAlIp5m4T7H1ey+f71ay+YutqyeC+U/jhgIaykNgCDXMw5TyYwxhO/qygKIaxKxZwNPlXS5gBE5mg2YgdcRPRB8F14QkiyXHdjUcn2QojVmcXgvG0PplWV6XgbpRgQaccRHwYmgtyIOPW89kotwKjRO33bSq7Z5Q6tihkIw/ej7STShR5mpQfqz5LqGfjsr44gwHfbNZIf7L8+p8iPXMFdoXwSRW1WWHITuKwaocAPKY2Zjp3NG7k9CJ3+6PcXTzDd7uKVq0KBWi57u/JiBusmMmVw7T4FRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Brgto/NEHHDcIixvtf+mmqkcXJfINUjtPio8qzona00=;
 b=h8iVn21WY3X3rcKKJXyX6tVa9B9q1+EuXZ/D6Q+letzzgi5rgAOZKqUSRwwW8Yi+Ij+EGhRvwtmRoeFQU/+S06U13JMp4hu33syN07VZcPaCES3qYJInC6Au01Dd+xgVBbcv3D9bFsqOr307Ulq7BeL2yjVB8mpwlotB8+E4YVzNjQ7J53NyFsBwhink0D4ahcVypxzgVlP9d9mUfU9RQm+x1zxyl7XWRazN4CSUNLX7Y1d4P0RfbowqshTCiAZuCJZBNq+V3vXNBlWAVVYWwh6XcZbqGWm+1G01hte9iBje37R8SRIcdd4BRx8o6fM3te2uMLoKhw0AjLaLl88+rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Brgto/NEHHDcIixvtf+mmqkcXJfINUjtPio8qzona00=;
 b=NtpAjQqPXqJVbY5zcYFct3aYSzWgBB1eOgBvQ0zbQf9KZik33Me1ukfqdbV8a7T+PYV3Noaym8guTmAiuBJPV918XWMraRst1ajanI7Blh4MBtNz6IfhbpSbtSAH+DgNwuOVm6sTt5wHMj49+fym94W0k8UqgYcomEVl5oE7p+nh9rbrjrf/Qnv74PYZ8fU/CdOgcetPjNzybkH3/BOV4q6qQEDFiB9JAXaJJCq5Iuio8Mpg305eQ81MAZctw91qSzLzhKO12N0OgqOklDWYI40njxGEnKB4ESOkFlY76W+bkG7yDDapWEy3Zlt4cSTryUsJNgcdlmaP8UGCWePBhQ==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by DSAPR02MB414637.namprd02.prod.outlook.com (2603:10b6:8:518::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 04:52:07 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 04:52:06 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Lee Jones <lee@kernel.org>, Haiyang Zhang <haiyangz@microsoft.com>, Wei
 Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, Jiri Kosina
	<jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, Michael
 Bommarito <michael.bommarito@gmail.com>, "K. Y. Srinivasan"
	<kys@microsoft.com>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-input@vger.kernel.org"
	<linux-input@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v3 6/9] HID: hyperv: Validate VMBus packet and payload
 bounds on receive
Thread-Topic: [PATCH v3 6/9] HID: hyperv: Validate VMBus packet and payload
 bounds on receive
Thread-Index: AQKm4s1ouYDTiyO5Sx0bE93SCcNnzwMmv6NhtbGkBLA=
Date: Tue, 15 Dec 2026 04:52:06 +0000
Message-ID:
 <MN2PR02MB6863AE19060578FDD187F896D45F2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261213170910.3500930-1-lee@kernel.org>
 <20261213170910.3500930-7-lee@kernel.org>
In-Reply-To: <20261213170910.3500930-7-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|DSAPR02MB414637:EE_
x-ms-office365-filtering-correlation-id: 0c4127bb-2f5e-47bc-37b1-08df5a672b5b
x-microsoft-antispam:
 BCL:0;ARA:14566002|12121999013|15080799012|41001999006|37011999003|24021099003|25010399006|51005399006|19110799012|8060799015|8062599012|31061999003|13091999003|1141799003|4302099013|440099028|3412199025|102099032|1602099012|10035399007|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?z8ELN9vRAWg2KqXDiqiyy0Pvq65MRoGMxYGVCzj0sh2o0wIs6CNT0hgl5ax+?=
 =?us-ascii?Q?0EW+MV+dueWddmpchmZadUGD35A9MKxlSnFiNtc9Ig7bF9AcszNBgrbDkBBB?=
 =?us-ascii?Q?fQfVHYIXLHUEdkVZhb83vx5K4tzHtdmiCpqjMuRmESt2lNiwbJIePvrEJcj4?=
 =?us-ascii?Q?vX1lHOUGTCTSiuoDBum0CidhPyyxTZPG6XYbweujTjv/FNpg4EuPppkfHn1S?=
 =?us-ascii?Q?Wymb21m/9jqtNrX8dYk1s/WFdUEN3VfA/BJfclh/FV2w5MGbFZ7tOlwRQwFa?=
 =?us-ascii?Q?TsGVoH3hI5LaaoY2o/0Y9UdtesOlqeteVG4MvjqHzXmiBUMCrQcMYKZrYMCg?=
 =?us-ascii?Q?Bcyf4yTwryKXF7+U0/LkVGvlAfhzLXd8sMDBOnAMOIjAoPDNeS89tGwZBrUl?=
 =?us-ascii?Q?Ux1cHZD0cbBkIVoLGaAzp0tFpGbEq/eIoADATroc1QAkp+oZUAWGWQJVHAic?=
 =?us-ascii?Q?OXzbAysuTVdeE54xXc/DyCBC6YZsiH6vMsTSnmUiQOsxnTWBAQYluWkQe+CJ?=
 =?us-ascii?Q?dp0kxPSFV95hB1otyBdoP8tPiMwomETl3COMY0YnvjPZ+ffzAxe9boMt8bl/?=
 =?us-ascii?Q?kFrmIAcrs5nRQRyQ9vmwZVv7kB67cV8YYTl+FmH+qefB8BM0zOy6joJZWaAs?=
 =?us-ascii?Q?jfao9KTailpR1iDf7qZ2tx/BOy7j6NSoRhIgAADVt0TAKH0q/PVbgMV7Emyc?=
 =?us-ascii?Q?gET7hSvPLbwKYSgyivpFM0Ma67Wl4508GJ/G/OnsVNWif3PoNhUUnUdwzjYm?=
 =?us-ascii?Q?17PBszBs5wKHN1LSKN+NLFa0lrZFfcfIsXcd4vI12di6u8lfG4WXvREK2J1w?=
 =?us-ascii?Q?PtyJfsMdz0dfiLjJV+TeyXdPVkeWFkatZgcBMGtAcCt0Scbz/bBx4t/TmcUJ?=
 =?us-ascii?Q?Gf+TSnTS7Nh6Zr8n9KahM1ys+kxTvJgn6/o0brRO3xDiOLj6O8Fz8uNCZatS?=
 =?us-ascii?Q?78uqRtvlBwWtwaZLAs9C6mKkwgNGBn6/Ne7xGUmN59rC05FQ4vS9hIqy3DK9?=
 =?us-ascii?Q?vIPn7Gj0CXagAebaHfH1uyEVChuvKdis33b5IMr9FOjKpEJlwRaYGQV5TVo7?=
 =?us-ascii?Q?BJ/8EbEkuAcxrQMhlCTDc8Wy178OEW01FrCyALxzpf9TjiceyE0bIkP0aOIm?=
 =?us-ascii?Q?GRYH0GRAlmEh?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?aAH6U1x/Hh2V1i9hsWPuJvStbt4Wcu8hRd7WxiP0Jgif4vGGSyApxTyTfbUX?=
 =?us-ascii?Q?vUzXDKxK8d9Z6OFhHPrEb2K+OQjDosd1iVMsz2NM9H7/l4ozZx/tBzzB96lw?=
 =?us-ascii?Q?GKztgYzFaA80lhTxFT/y+0Rp5c4wAGKCYy44KTt9sIx4A6DOZfyvGbctNpxI?=
 =?us-ascii?Q?zlJaYYAnl8unra0X4wTdffYbGCmrEuGFgz5NYcufEHTnCDMSyi6/uqbfRfu+?=
 =?us-ascii?Q?1UNUdWnqVOk6MGE1KZrObN5s7AEtc30LGO7kEvT7r2yfG/O6k/qXaCBxfgF/?=
 =?us-ascii?Q?JqWYJ1iDBX8gpG0wJSNabkzw57TMyMlo0xgIABej7doBnEvkQ9iegGypaS/4?=
 =?us-ascii?Q?WscH6umKk37BWnR/uj2QecoeEyyHkfcH/04vm3UyxqqaJNHh9mVHChJ9pQCL?=
 =?us-ascii?Q?qGreXvawOCWPEXNljvcnJKJdfOPDsG5XKtB4PvG/jKmY8i4mVfgD0+2FeewS?=
 =?us-ascii?Q?wPY+YBv0FgMUHJNbhGbhHw/fa6SDmBvaTo6QKs6gWFDEunWUX61Av2MdoChG?=
 =?us-ascii?Q?rCyFy6N2x3mTq95+f3rUpA/IoSekusa5MHf5v8Y4gnKqWUh4AHJl9dF3Hu5X?=
 =?us-ascii?Q?0+esAGnWp687FCD6AxyJbrEzkczZWbmkteL5otr0gmSS5aNz84YTpwqleRCg?=
 =?us-ascii?Q?hDsL8dMtQLcWSC6MTA1ylStF5L8qDqqmGblqD3TQwgtPUd04ZbznLzV0Qfgo?=
 =?us-ascii?Q?tLffFirKMthKaZv9MrphYQf5HiVv2yldTvJ7kueJArdNHaMDEZ3E/yC7NK/g?=
 =?us-ascii?Q?L0LhZJid3S49oUJ7/yQefZIm2P4YlfVd2Q6izF2D/01doZ8MXtJTkQqMlddS?=
 =?us-ascii?Q?YiQpisz6qqvcd4+zbfl9T6MV/5FQBYvvcABNik8VV7cv4wV5VznlnvlSssqT?=
 =?us-ascii?Q?6YeUlVhcyBlQJqrNEqr0Mj6v0Gy7iqHXyUpzqysS1AtfMQKVOUcxshTP7XAJ?=
 =?us-ascii?Q?bQaOOBRBYL2yLbeO8G0NGhFGOEOYtzZBVghRerJGcroIt9J49Uv6yuqy+aB0?=
 =?us-ascii?Q?dkcVOdxLOtS0q1MtTzYfYylExZP/qzlYCb0BuPvTvCc2dslbU108b8hynaUj?=
 =?us-ascii?Q?hlJe+EdRNT9tuCCvaHgQEvc9SrXBr+qF7FPENRDMqcVAVSeXQtxhVpElT0h+?=
 =?us-ascii?Q?n9cYifZtC4z3tWHo4SXIbX5lDpHqgevTz0xdjvyfm5XntrxUDtJvuHfMIAC2?=
 =?us-ascii?Q?VCM0/RtL15kcYHi3EivYdACqp0unU6qOTfGJ0hWrNZYa6buliZeJ0OrKrx/c?=
 =?us-ascii?Q?pA/b2P3c9koQIDMtXuwKNCr+4FL8+EywGw+yoMz7Wn0rrBeHX+Et+Ugxdqp1?=
 =?us-ascii?Q?EU0zMSb9OYzz4MgvqaFqF2myA8YR29tLueQHOkXFmZrjvs1q4eSQs+gIR30u?=
 =?us-ascii?Q?Ka/yMbY=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c4127bb-2f5e-47bc-37b1-08df5a672b5b
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 04:52:06.4816
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSAPR02MB414637

From: Lee Jones <lee@kernel.org> Sent: Sunday, December 13, 2026 9:08 AM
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
> that input_report->header.size fits within pipe_msg->size, logging a
> rate-limited error if any bounds check fails.
>=20
> Fixes: b95f5bcb811e ("HID: Move the hid-hyperv driver out of staging")
> Fixes: 934b7778aa7b ("HID: hyperv: validate initial device info bounds")
> Closes: https://sashiko.dev/#/bug/linux-03d64dd2-820e-44e2-ba9e-b4a70f1e5=
5ec
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Thanks for adding the error logging.

Reviewed-by: Michael Kelley <mhklinux@outlook.com>

> ---
>=20
> v2 =3D> v3:
>  - Add pr_err_ratelimited() logging on all three bounds-check failure
>    paths per Michael Kelley
>  - Drop Hamza Mahfooz's v1 Reviewed-by following the code change
>=20
>  drivers/hid/hid-hyperv.c | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
>=20
> diff --git a/drivers/hid/hid-hyperv.c b/drivers/hid/hid-hyperv.c
> index cfc061dbdd24..2867c600de2f 100644
> --- a/drivers/hid/hid-hyperv.c
> +++ b/drivers/hid/hid-hyperv.c
> @@ -272,14 +272,27 @@ static void mousevsc_on_receive(struct hv_device *d=
evice,
>  	struct synthhid_msg_hdr *hid_msg_hdr;
>  	struct mousevsc_dev *input_dev =3D hv_get_drvdata(device);
>  	struct synthhid_input_report *input_report;
> +	u32 pkt_len =3D hv_pkt_datalen(packet);
>  	size_t len;
>=20
> +	if (pkt_len < sizeof(struct pipe_prt_msg) + sizeof(struct synthhid_msg_=
hdr)) {
> +		pr_err_ratelimited("HID packet too small: %u\n", pkt_len);
> +		return;
> +	}
> +
>  	pipe_msg =3D (struct pipe_prt_msg *)((unsigned long)packet +
>  						(packet->offset8 << 3));
>=20
>  	if (pipe_msg->type !=3D PIPE_MESSAGE_DATA)
>  		return;
>=20
> +	if (pipe_msg->size < sizeof(struct synthhid_msg_hdr) ||
> +	    pipe_msg->size > pkt_len - sizeof(struct pipe_prt_msg)) {
> +		pr_err_ratelimited("Invalid HID pipe message size: %u (pkt_len %u)\n",
> +				   pipe_msg->size, pkt_len);
> +		return;
> +	}
> +
>  	hid_msg_hdr =3D (struct synthhid_msg_hdr *)pipe_msg->data;
>=20
>  	switch (hid_msg_hdr->type) {
> @@ -317,6 +330,14 @@ static void mousevsc_on_receive(struct hv_device *de=
vice,
>  		if (!input_dev->init_complete)
>  			break;
>=20
> +		if (input_report->header.size >
> +		    pipe_msg->size - sizeof(*input_report)) {
> +			pr_err_ratelimited("Invalid HID input report size: %u (pipe size
> %u)\n",
> +					   input_report->header.size,
> +					   pipe_msg->size);
> +			break;
> +		}
> +
>  		len =3D min(input_report->header.size,
>  			  (u32)sizeof(input_dev->input_buf));
>  		memcpy(input_dev->input_buf, input_report->buffer, len);
> --
> 2.56.1.987.g2ec0ab4260-goog
>=20

