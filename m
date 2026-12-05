Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796509132;
	b=d+j2Be6CdWFBWGpYhfJsE3a+UdDtqlGyM84Eu0yHn6RXVythjjJtCSYGtY0jRK22+4G+
	 V/YWfBvYosQ+sC5rXK42zcd0zD3CnV1hgCJYb1fy9KWDhAwUNNHYGiUjKee9Dzwt8+KKp
	 vT0BO72z/7xKVTY1kMVw+800VWfEiogbxvSWPqI7ukeOXzisS72ivSYPdbC4FYGaNLyqw
	 9Vc+rjI0mCTzlYhoo/HkG0Ix5FxNEz9jglhQv77+J2VAiOEg9z6cLeWHTtXe1OcAIGQC3
	 A2swRZ2GoW49QA0B5Q48X5C1D4exyx5+5+lAwk2uYtEmCT/J9S3iiFD06Uff6FXWRIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509132;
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
	bh=cPIgMIe8U1u1uepmmAzsegbQ0WW/CXl5JhFa8hHdfs4=;
	b=lbTkXTowQ9JrI6x0gxemSURar/s9rjnozCtvcqZEfF/7TOYsHkzQFpXgzd5m3i4Wj9Xw
	 Mpi8hi58PsF/9s0cwAMqZg+h0m9Iw3qouanbR8XYQMi25DP4uHMkTL7+3yExJuYef+IUn
	 RvT5bKicwbjLAsdEUjpLkbeh2ouhq3GG+ywQU1rWKJQxwqA56gnyxAz0tlVCxhjbjz/dY
	 S2P9qCHgebIUwPy0umUlpnxliCEOLJI3qUILeOhPxpLK7gtXpao0NvpwNZ2ePwz41taAj
	 xNLTv3BiRyKuzvq3o1bf2zeJOrExKN24tb1jib++PyEkxRTm3h5RmRl8lu3CgUfpbRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=EdidSflD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.32
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010032.outbound.protection.outlook.com [52.103.10.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F42606A31F;
	Sat,  5 Dec 2026 22:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=EdidSflD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tGxFO8SUrHh5HGOkCO8DLcdh2qGwtjTPnwVd09SippAeTddDvKrTypPwwVSKCvH+W8Hg2BgBgAxiVWWcCE0444kmYRGZ0R6g4yC+FgvsoiW0aLbUapx3FEciOL/aWOY36sUVT50DXplc1DxV8m9/wvTTMYqGtf1hdZ8XcAqIxnFTiSlVUvAu3tfzhzou3oNVDheUfoaeK3qfE+WP8UOHZP1ruJKWMtwVbW8oTP35yEXHdxRlj9pkbyvu6OJmsRR5mHAnBe1NuG7xC+8omirx0UZN1wC3D9JC+HRx5CHFdvhSYC7XJ4wgyvrYXfWXviQXeFb7iTKaREht5XHw6EwwGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cPIgMIe8U1u1uepmmAzsegbQ0WW/CXl5JhFa8hHdfs4=;
 b=iV5wr6Jyj66QLXZCA/7hdyKsxZsLyIMglu52Z5t4FAjmQdfzR4SghFHkK28KrM+I5bhF/UAUcO+MjyUPfQQ43cTtL3385WT3lU3aUYCy0D/wI9dJejrav0iLIp53dcetiyag1mcwJz1O6l/xOisIv/Hp7INFdbmiNcAS8686sPR8uNUpfuNC3g3h8ipZT+SpUUWD9ZjGh1Slx4APUUWVBTJOB1KYq/uNs+aL6kivIO1lXaDKmagAyZXeeHDxF0qac8xydG/OTtrW+T9bO1hYoEJNFomJKwkr/GpRhbLUh3nqgZrvRBB/XHOrPk8msZHfaKgw2oy4QiXQ7CMQRixihw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cPIgMIe8U1u1uepmmAzsegbQ0WW/CXl5JhFa8hHdfs4=;
 b=EdidSflDxIhkLp5JS8igANBz2+keEVzQi7pVOMB/L+B6tQFh2/do2BN+g2tJiOI0ew09y+tDHFwP84tAvqz2ScIgZTRfS7UGnyMz8iBvfnAfdZrVBjdns4zmIztJd4LDdCM62od/eRXFVtF/hXS5ChQ9tqCtoRDL1+cA09kJTs6jU706qz1kd3ROBpgoTBsy9+NMEf2N16kIJoYxYHJaWsHcoM8cWC1tqBsOMx9QhJtb0DMszHySUTPLJtGB9yAHutjyLhPHCem97wpdFCK3g8QSUT9PaEWkRrrKzXBECwriFMWwCq3JmmKgCv06lJG3uj5YC8upEeqPsBhYYAu04w==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by CH8PR12MB9815.namprd12.prod.outlook.com (2603:10b6:610:277::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 22:18:49 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 22:18:48 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: sashiko-bot@kernel.org
Cc: chernyakin.victor.j@outlook.com,
	dmitry.torokhov@gmail.com,
	linux-hwmon@vger.kernel.org,
	linux-input@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux@roeck-us.net
Subject: Re: [PATCH] hwmon: Add Razer PWM PC Fan Controller driver
Date: Sat,  5 Dec 2026 16:18:37 -0600
Message-ID:
 <SN1PR12MB252817634625A6E5A531FABDA5492@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-251860@kernel.org>
References: <sashiko-outbox-251860@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR03CA0011.namprd03.prod.outlook.com
 (2603:10b6:610:59::21) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261205221838.200243-1-chernyakin.victor.j@outlook.com>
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
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|CH8PR12MB9815:EE_
X-MS-Office365-Filtering-Correlation-Id: d04195c8-35ae-46e9-6e50-08df531dbbde
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|23021999003|22091999003|24121999003|12121999013|24021099003|19110799012|8060799015|25010399006|260925184616899003|4140399003|41001999006|5072599009|53005399003|26121999007|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?qF4/OujSOChrWTYWKKnk8iPZoLW0YNKfIcA0PIs3lFVp9SZ+rAJfghMz7lRa?=
 =?us-ascii?Q?ABwb2STi4+c1OLce1FAd8efb+p1vdtM0FM93xn1cm4eAhp7lVEGce5Q886f2?=
 =?us-ascii?Q?w8GvvJNJUo+F5TqSP2cOGlBENRk1G4Z7eTpBhnVnnwjc/GrGNrtzSALpSvn4?=
 =?us-ascii?Q?E+Qfrs+FzqYYcC6lY3MyDJDbmbnDz1les6CIXbZJh5rfzBjkEVpGw3auqyF+?=
 =?us-ascii?Q?WsGHQ+eNEXjPdic80af/eEKXgzgWzPOFcAsUCXV+xqG/DjUwKT3Dv6w4jHBV?=
 =?us-ascii?Q?PHswEFMVK5tIwCnEThu8Cke9ETCMnmL2XCs/nBxFXGabjQb659tKq4i40FYL?=
 =?us-ascii?Q?I34HelPmpeqlJQQ9/PZVPkrsUm5rLzj9EDlwxMTE3sXdhPKtU8hV3udE64qp?=
 =?us-ascii?Q?PITNwPA04vlWTanhXE98IdT351PPWk/Buej1vwb2WiKI9n2aXywF4T3r5TLk?=
 =?us-ascii?Q?QNEExjP1aUmkBAsxAkEJ6DaY6sWr1SnW8b4mfJlCoX0ZXs2z/L8lf2OOmrHl?=
 =?us-ascii?Q?NYCyZIhA5P3K6ftTpD7gm1rMIgEkMzX/6dygzV7qDGG/CU0dcXb9J5Wr7Wl0?=
 =?us-ascii?Q?XcXhOc9yKJuB+W05T8CpDsViG4u8Id6cjlndoPLSmt8xm43NWHs0cgjJzVGZ?=
 =?us-ascii?Q?YtBAoNkPkxfaj1CGDj2n/u1TSktg7r4p2szjzJHy3Tx/Cu5AtrC8t0V/+n/t?=
 =?us-ascii?Q?XR2UHje4z4h78HQbC0XpmW23AYZV9GLnvM1Itw/eKMvgS9RD2wnBmZCW7+Jm?=
 =?us-ascii?Q?5H3GcMGb5zCPNzEDpqpDnucmeka2AhNv93s6cunxvt6iYaZMt13wo2oltpJc?=
 =?us-ascii?Q?JvZBCtbqOJoZssnyPDa99Y0DBmAlP9dpB8la+lQzI1TAnO/WLaTzbFoXd0Fo?=
 =?us-ascii?Q?WpLFYlCdTYdddpsgKbs0OC3WEe2YOZFEpdwrqZRD91JgAoagUNfauSXh51JN?=
 =?us-ascii?Q?gSTQwlZfIIt1JWxlrrgXT5LD2ORiL6gUG0YL1kA2p19iSYAYWMwagiNy6e7O?=
 =?us-ascii?Q?qm5lc+P9CFC/gK91b28eqvP5eMEzkUDItpTWptDZB2uAJlSOmf1TqQ9n0C5P?=
 =?us-ascii?Q?UykxMi8slk8UdZoekkua8QrTtfLtz+TRbrryP6AcEShrAqqpY40XqUANtzKO?=
 =?us-ascii?Q?XpOLCIyv8ir5?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZJZVSUBWFLR4AILDKbmRqR3VU9WaXd0tzTrCyKhFgLC942QdgbcvtkzZbLRi?=
 =?us-ascii?Q?7Ra0csCdbJ6Pda6E/BflUT829Gv5t50XO/rQ061QvuDe8LGnOVRHWPt2kukx?=
 =?us-ascii?Q?PM2cefs+ZMKA90HUi+97iQZtdBX9AgcXOFLcgvfAbzw+TRCTl2x0O1wzXeLY?=
 =?us-ascii?Q?sPuTUIIHA59xX9RO/dFl0QnDe6Q04Q+9EHVmBbgMxGVKaRL/t5q1E//Z/2v5?=
 =?us-ascii?Q?gMVAzPS+bNprFc4Z5euAmoflHSyS7JHHdVxfZrfsqpBgDEvCWn1a7SLRTS2g?=
 =?us-ascii?Q?531pf6EFm5tELDWk9/Y3lpHqnOm2LHPUJSHbSrKNhY0VFKRbDmLwm3u7OT3i?=
 =?us-ascii?Q?4Hpd901Djgrq4ZIIHJn7NzXXH80okpGGLHmTfE9GXYVuNfLfE7AeenP/24+o?=
 =?us-ascii?Q?L+4AmfKUVddKCzeQR4FuSVqdviTYboITz4Lq2gvtZr/Z3m83gvfM2+AHWtaQ?=
 =?us-ascii?Q?1MW8z0oyOTUH71fzeHee9H44pm3p48gXbSHyU8KwmR/tXo+MaR+6cMNdRnB9?=
 =?us-ascii?Q?+Ud89eEmBI2DR0UCs3IHrI3PAhgQyz9wcm7uTBy6wuniZn1DdLB07cmF+AHq?=
 =?us-ascii?Q?UgAAL9AXn82VVAWwZX7hWLRbRavYWXhY9qghzTNXg5JNuVD/IbscrdiZ2rkO?=
 =?us-ascii?Q?Fjfy/OkF6+09YU7WO86uGsvLHqmj+salVbIwG9YW5yqlTPtVRgteSiIeQria?=
 =?us-ascii?Q?qrm7b2wLFMe+KbgLRB4YXMvd0PPar6Iubz2/Vlkr0xeFsZT8iFS35loAsOi7?=
 =?us-ascii?Q?gq/+jQ7Qji+sRRvdI9mSYcSZfdY3V76FT9OQD4u377irCzVO5euiWX1MNpx1?=
 =?us-ascii?Q?7mQuxJ09BO2nUc3XygJO+8JpQ0YF0ADevzAkZ0H7aiMZj7syjNLsQCxO24AD?=
 =?us-ascii?Q?i7vqyt37Jcmq+NHPlIDvC7GhO9dZcPr1ITUMtutAaMzIwgfeJPZnr6CVfbJ7?=
 =?us-ascii?Q?b9MrynasXKm99yeupeGMy0bYJBDGWNIBiRHTPWHmVgjiqn+SX/wqIVpgg3rK?=
 =?us-ascii?Q?qj7/HEqySUg+YrqLU21jOWYiyZOlS35f5yVKVKnU3IwvAlqSp1zaPGZD4zAe?=
 =?us-ascii?Q?YmGgM5zAQo1GP67qaLavjzj3cqjFYAVQf/VfGj9yXc3M8SpxsVkuTL/kGpVm?=
 =?us-ascii?Q?nLEz3kB6TRr5Y3QTPUzBSWo6PXpc0q8wvGTS1VswY3/Eo7pQZvGaeRLZ8vAc?=
 =?us-ascii?Q?70X7ycdriaPqcY+cBuX+ZnN2TONF8ZzXAIHRZ/YMMleXyqvsx2+Hid8Fvs9c?=
 =?us-ascii?Q?Oq/ZorjVOOh4aRv+WjYbHjBNRNP4P8OcbNWY7ngbf7bsaDVPhFA3BA6kRqYV?=
 =?us-ascii?Q?8DUVXZwOst9yhhNCXxfPsnGpK0idASC1YWLqKW+gjT9zjyozxoWIP5AccHbL?=
 =?us-ascii?Q?yMZLk0LXTSeNqo3no97gmUS3WhRxnHQRYRrNifLKAEHZBG9Tsw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d04195c8-35ae-46e9-6e50-08df531dbbde
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 22:18:48.8025
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9815

> > @@ -976,6 +976,7 @@ static const struct hid_device_id hid_ignore_list[] = {
> >  	{ HID_USB_DEVICE(USB_VENDOR_ID_PETZL, USB_DEVICE_ID_PETZL_HEADLAMP) },
> >  	{ HID_USB_DEVICE(USB_VENDOR_ID_PHILIPS, USB_DEVICE_ID_PHILIPS_IEEE802154_DONGLE) },
> >  	{ HID_USB_DEVICE(USB_VENDOR_ID_POWERCOM, USB_DEVICE_ID_POWERCOM_UPS) },
> > +	{ HID_USB_DEVICE(USB_VENDOR_ID_RAZER, 0x0F3C) },
> >  	{ HID_USB_DEVICE(USB_VENDOR_ID_SAI, USB_DEVICE_ID_CYPRESS_HIDCOM) },
> >  #if IS_ENABLED(CONFIG_MOUSE_SYNAPTICS_USB)
> >  	{ HID_USB_DEVICE(USB_VENDOR_ID_SYNAPTICS, USB_DEVICE_ID_SYNAPTICS_TP) },
> 
> [Severity: High]
> Does adding 0x1532:0x0F3C unconditionally to hid_ignore_list[] break
> existing userspace hidraw access?
> 
> When CONFIG_SENSORS_RAZER_PWM_PC_FAN_CONTROLLER is disabled, usbhid still
> rejects the device because hid_gets_squirk() applies HID_QUIRK_IGNORE to
> every entry in hid_ignore_list[], leaving userspace tools with no
> /dev/hidraw* node and no kernel driver bound.  In addition,
> hid_ignore_list[] blocks all HID interfaces on the device even though
> razer_pwm_table only binds interface 0x00.
> 
> Since razer_pwm_send_report() only sends standard HID Feature Report
> requests (HID_REQ_SET_REPORT and HID_REQ_GET_REPORT), could this driver be
> implemented as a struct hid_driver using hid_hw_raw_request() instead,
> avoiding hid_ignore_list[] altogether?

I was a bit confused on this point. In my (limited) understanding,
the point of HID is to standardize some common interfaces so that
generic drivers can understand them. But if the device is all
vendor-specific functionality, does going through the HID subsystem
actually get us anything? But I guess I'm going against the grain by not
using it? I see that other hwmon drivers generally do use it, so alright,
switched to it and removed the quirk.

> > +static int razer_pwm_send_report(struct razer_pwm_dev *d)
> > +{
> > +	unsigned long timeout;
> > +	int ret;
> > +
> > +	++d->current_sequence_number;
> > +	d->current_sequence_number %= 31; /* Synapse also wraps around after 31. */
> > +
> > +	d->report.sequence_number = d->current_sequence_number;
> 
> [Severity: Low]
> Is there an off-by-one in the sequence number wrap-around?
> 
> Using %= 31 wraps 31 to 0, so sequence number 31 is never emitted and the
> counter wraps after 30 instead of after 31 as the comment states.  When
> d->current_sequence_number wraps to 0 on every 31st transfer, an all-zero
> response would also pass both the checksum and sequence_number checks and
> return -EIO immediately instead of retrying.

I messed up the comment, the code does match Synapse though.

> > +static int razer_pwm_set_pwm(struct razer_pwm_dev *d, u8 channel, u8 val)
> > +{
> > +	int ret;
> > +
> > +	d->report = (struct razer_pwm_report) {
> > +		RAZER_PWM_CMD_SET_CHANNEL_MODE,
> > +		.set_channel_mode = {
> > +			.always_1 = 1,
> > +			.channel_plus_5 = channel + 5,
> > +			.mode = RAZER_PWM_CHANNEL_MODE_MANUAL,
> > +		},
> > +	};
> 
> [Severity: Medium]
> Can assigning a compound literal with a smaller union member leave the
> remaining bytes of d->report uninitialized?
> 
> On compilers without -fzero-init-padding-bits=all (such as GCC 8.1 through
> 14), bytes beyond the designated union member are unspecified.  For
> RAZER_PWM_CMD_SET_CHANNEL_MODE, payload_len is 4 while set_channel_mode
> only defines 3 bytes, so byte 3 of the command payload and the remaining
> tail bytes in the 80-byte union can contain stale response bytes or
> uninitialized stack data that get checksummed and sent over USB.  The same
> applies to the .set_duty_cycle and .get_rpm assignments in
> razer_pwm_set_pwm() and razer_pwm_hwmon_read().
> 
> Zeroing d->report with memset() before populating the request fields would
> avoid this across all supported compilers. 

I've chosen instead to add the appropriate number of padding bytes to the
definitions of the unions. That way the code isn't littered with memsets.

> > +	ret = razer_pwm_send_report(d);
> > +	if (ret)
> > +		return ret;
> > +
> > +	/*
> > +	 * The controller's firmware refuses to set any duty cycle lower
> > +	 * than 33% (it rounds up any lower values to 33%, expect of course for
> > +	 * the value 0, which disables the fan). Reflect that behaviour here.
> > +	 */
> > +	if (val != 0)
> > +		val = umax(val, 255 / 3);
> > +
> > +	d->report = (struct razer_pwm_report) {
> > +		RAZER_PWM_CMD_SET_DUTY_CYCLE,
> > +		.set_duty_cycle = {
> > +			.always_1 = 1,
> > +			.channel_plus_5 = channel + 5,
> > +			.percent = DIV_ROUND_CLOSEST(val * 100, 255),
> > +		},
> > +	};
> > +	ret = razer_pwm_send_report(d);
> > +	d->cached_pwm_might_be_stale[channel] = !!ret;
> > +	if (ret)
> > +		return ret;
> 
> [Severity: Medium]
> If the first razer_pwm_send_report() for RAZER_PWM_CMD_SET_CHANNEL_MODE
> fails, does this leave d->cached_pwm_might_be_stale[channel] as false?
> 
> During probe and resume, razer_pwm_resume() ignores errors from
> razer_pwm_set_pwm(), and d->cached_pwm_might_be_stale[] starts out false
> with d->cached_pwm[] pre-populated to 127.  If SET_CHANNEL_MODE fails,
> subsequent reads of pwm[1-8] return the unapplied cached value instead of
> -ENODATA.
> 
> Setting d->cached_pwm_might_be_stale[channel] = true before sending
> SET_CHANNEL_MODE (or on its error path) would keep the cache state
> consistent.

Good catch, applied suggested fix.

> Can firmware_version_show() and serial_number_show() race with hwmon
> callbacks on the shared d->report buffer and d->current_sequence_number?

Fixed by reading those values up front in probe(), so the *_show functions
don't talk to the device at all.

> > +	hwmon_dev = devm_hwmon_device_register_with_info(&intf->dev,
> > +							 "razer_pwm_pc_fan_controller",
> > +							 d,
> > +							 &razer_pwm_chip_info,
> > +							 razer_pwm_groups);
> > +	return PTR_ERR_OR_ZERO(hwmon_dev);
> > +}
> > +
> > +static void razer_pwm_disconnect(struct usb_interface *intf) {}
> 
> [Severity: Medium]
> Does using devm_hwmon_device_register_with_info() with an empty
> razer_pwm_disconnect() allow usb_control_msg() calls to run after
> disconnect() returns?
> 
> During unbind, __device_release_driver() runs usb_unbind_interface() and
> driver->disconnect() before device_unbind_cleanup() runs devres cleanup to
> unregister the hwmon device.  Because usb_disable_interface() does not
> disable ep0, active or newly entered sysfs callbacks can keep issuing
> usb_control_msg() transfers while usb_unbind_interface() resets interface
> state and autosuspends the device, violating the usb_control_msg()
> contract that disconnect() must wait for in-flight calls to complete.
> 
> Registering with hwmon_device_register_with_info() and calling
> hwmon_device_unregister() in razer_pwm_disconnect() would ensure sysfs
> callbacks drain before disconnect() returns.

Problem should be gone in the new HID-based driver.
 
> > +static struct usb_driver razer_pwm_driver = {
> > +	.name = "razer_pwm_pc_fan_controller",
> > +	.id_table = razer_pwm_table,
> > +	.probe = razer_pwm_probe,
> > +	.disconnect = razer_pwm_disconnect,
> > +	.suspend = razer_pwm_suspend,
> > +	.resume = razer_pwm_resume,
> > +};
> 
> [Severity: Medium]
> Should razer_pwm_driver also set .reset_resume = razer_pwm_resume?
> 
> When the USB port loses power during suspend or hibernation,
> usb_resume_interface() skips driver->resume() if driver->reset_resume is
> NULL and sets intf->needs_binding = 1 instead.  USB core then unbinds and
> re-probes the driver, recreating the hwmon device and resetting all 4-wire
> fans back to 50% (127) instead of restoring d->cached_pwm[].

That seems correct, added.
