Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724461;
	b=vVZzBd3Sro4RzqwY71BIPeMqq9VvLvqI2CfI7OOlp7EEv5UJVcx6/xLi9ydeYT2NEjBJ
	 6XBvEI/tS0z/8OgZD2/r+UHvIQFL7R3x97T+1TuvIcGODqkowIMjFnXsvykuIYtsVt4nr
	 dZWbhYeDN7K0Gn7RBGeY5CzcZHhI4ERM8HRXWR/0lCXBrKfk8/ga6QsYNljdsatXgS1Yg
	 dss/2KgyHK7nftaL7dL5u0t9IpOcrGVR7ZT7RYP/Gf+G44OeqRNnF63/WnUXYDzMq3u2q
	 NubxV6uOGSFKtkspztXh12LhYMeJuzwqZ61eArXkJI6dhi4KqEEgUmfeJzOfYcjS1wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Disposition-Notification-To:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=jMkPIRkRO3tgwiFvOYLJzjf0foJKdDcY3N32HWMSpYE=;
	b=l/3BA2MfYOT5nbmaWTtW2pceg/ESgT+koZ1lU0HY0wa7f+xF4qWYDEWdeHQXgChqX9qb
	 9873FVb+OsANMHerwelZ8FFkSL5I0SmAcAnmCanbpXPHpfJKqVu4X4ft6p66tOvCRXrS4
	 Ws+YR6kpiAdfXvC0Slhhp9MMtl51D/oNAQZiPFjNZCcNXG1ilbFdAtce1kW0c3Ot4a3uV
	 sdh0k78u3Q3LFVbjw2igbDJqYMnb4ERIKZY4UbXYm4bsTNrsr8uRhcBrjzWLy3j1k2HfQ
	 lhh0/lqVuQ1qPBQP3mv5j67CtDp455bM1+us/HKz2tD0GClMgKXPPckjd8Uw1hcM3FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EUcJpGo3;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46A3606A31D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 10:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EUcJpGo3
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c526b7c6d42so58886066b.3
        for <linux-input@vger.kernel.org>; Tue, 08 Dec 2026 02:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724459; x=1797329259; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :disposition-notification-to:references:in-reply-to:date:cc:to:from
         :subject:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jMkPIRkRO3tgwiFvOYLJzjf0foJKdDcY3N32HWMSpYE=;
        b=EUcJpGo3np5ggP7+/GBkpKF+k5qJvHxMlRgq/bo6s27gBHdgaH032Dmq3Y7az1+Yi8
         QJQFJ11Oxc1ySDt6E7AXDSfi0pPhBdNn/GjTYZGCZ1XTkENszrgj8kzr/dD8xt04qtr/
         kWyAGArRIfVy5QBuoQELdn+ooC8D6h2NC2W1pw7bhMANDRVAobnXxAwOLSM9MqJOjR+1
         eA1Gdjvf4QHXH0jmaV4gpQ8L6lBmiI9/ZsaqOiDnLKJeZltcHmuVXpVLEu/7ifl7/ONX
         7Rcl0EPw8QogkrpkyBrFycKAk9FEk4M8vv6e2Mb7sdpLbrlP1idJzr4MeWBXzXYbA3sl
         0nnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724459; x=1797329259;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :disposition-notification-to:references:in-reply-to:date:cc:to:from
         :subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jMkPIRkRO3tgwiFvOYLJzjf0foJKdDcY3N32HWMSpYE=;
        b=pd/vP5RgGfVNioQ2jQ1eloLOy8qoDUJs31LqtlJZiOR0B4K9CfIf4ZMM9oUkUWrgj0
         A9MRTPkMl5nxMr/QDH4gf6zGnYMYXysk66gd0rqLQe3JHHkYp5Kryn/5iiAJlmpKD/ue
         N2oHDm5QqVVimPcwsZ5MStKRdSKLbO+4WGOT5k6EI0j4tievqD++ulTKTHCjbHqQmp7z
         4E5VIygfdfUhRqGY9O/NeevzHmXrEqZX8gEZ1IP7k9GItnDCTNqYTwL/EzGXkaphdNMN
         93yuYFNL64JcTAmjutwsXsPsyqnhPIOcBb1e0CoS+4OeEwHIihP9Y1QNltC/BEQ0XW5z
         cLyg==
X-Forwarded-Encrypted: i=1; AL+hErFq34q+DGClucXoJ9d/Go4I+ssHn0Yxs1SlGJTVoS3WHPid67t46DufGL9TtCjex4vXXuhXfLV6P9RjTw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9e+VwWN1yjAl9nmsal4lU1CyyawD8ULNUVX8KB9jDAAsAkj6ij
	o5G0q2QvD+Z9f2UW+pnFJhPXEoRLPfq1LOXG7lTi0pWKTqsWcVNVS2Enj00V7A==
X-Gm-Gg: AZFdTZd3oBAzC0iu5xBAx0uYQWeceYA7L3IZdFzl4D7NU6L2zROkyXhUGlIdrCMCgIn
	a21n/jHaJMoWZt3fAFu4TOQlTRZSDQnUMuwViqtOppspST573X5TtIfdl8SMKjkGeCWCEOPe9ry
	Di42GD84lX1rcIDj9/OXs9bgi/7qRo5e6hbZFu7ebRAmy1/ZGdwFkE0UsW85HAERr8BWPA2WbUP
	mcvCbAz5TePKVGwwXR/8diXCywC9/KB4qeU+lHVyZWGFhyxULNoDPuMS15sGmUb+wgEcIptQ18F
	bgzI+1Jg09kuxDS/y7U+mOQhgoBlgV8fT87RnbrpNYhAihpxEKziQjSIOfPFondcjzA0tV6sPP3
	lF4s4LSTFfv/HcUI9MHxeCUdfpivAxfYGw/OjiUgLPLJGqyKYQT8ndoyacShjms736N2T2uz7Q7
	wzNCAb0z1t0siJZqja94XZ7YtbjhysyAmwwyKIdhZJS0tbOhgbXzO3BtNfRzRi0dmiPIlV5PMGb
	mkZn9trrVgJ8G3lmMm5A6S53oPiAfcd4VCcHzElBuG2u8fyPHU5w8+BSi/IzD6w+BSmSL8Mx0oJ
	6aw3LjEnrAUdnCkQglQGfgu6dWlI8QvAsXnCK4MutPgJpVDEae/jJWBitWgTXBqWFG79GnAhbwf
	D5CPGisAg6FIG+Q==
X-Received: by 2002:a17:906:1292:b0:c55:738e:ef08 with SMTP id a640c23a62f3a-c55738ef7bbmr176947466b.0.1796724459088;
        Tue, 08 Dec 2026 02:07:39 -0800 (PST)
Received: from [192.168.1.239] (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3fbc2asm510266666b.46.2026.12.08.02.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:07:38 -0800 (PST)
Message-ID: <9a768f90a7f4bd9853115903c65b6a57de308afd.camel@gmail.com>
Subject: Re: [PATCH] HID: universal-pidff: Add PXN VD10 Direct Drive
 wheelbase
From: Tomasz =?UTF-8?Q?Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: Alessandro Turnaturi <alessandroturnaturi@libero.it>, 
	linux-input@vger.kernel.org
Cc: jikos@kernel.org, oleg@makarenk.ooo, bentiss@kernel.org
Date: Tue, 08 Dec 2026 11:07:35 +0100
In-Reply-To: <7570e2dc-65d8-47c4-8ef1-2e1fcce8dc29@libero.it>
References: <7570e2dc-65d8-47c4-8ef1-2e1fcce8dc29@libero.it>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 10:35 +0100, Alessandro Turnaturi wrote:
>  From f4ee2f49fa57b4776e25203f0ec11c1168d36f5b Mon Sep 17 00:00:00 2001
> From: Alessandro Turnaturi <alessandroturnaturi@libero.it>
> Date: Tue, 8 Dec 2026 10:34:19 +0100
> Subject: [PATCH] HID: universal-pidff: Add PXN VD10 Direct Drive wheelbas=
e
>=20
> Add device ID for the PXN VD10 Direct Drive wheelbase (VID 0x36e6, PID=
=20
> 0x4003) to hid-universal-pidff so it benefits from extended button range=
=20
> (>80 buttons for rims such as PXN GT ONE) and high-precision axis=20
> fuzz/flat defaults.
>=20
> Note: Interfaces 01 and 02 expose vendor-specific HID reports used in=20
> userspace for rim RGB LEDs and telemetry keep-alive.
>=20
> Tested-on: Linux 7.3.7-2-cachyos x86_64
> Signed-off-by: Alessandro Turnaturi <alessandroturnaturi@libero.it>
> ---
>  =C2=A0drivers/hid/hid-ids.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 3 +++
>  =C2=A0drivers/hid/hid-universal-pidff.c | 1 +
>  =C2=A02 files changed, 4 insertions(+)
>=20
> diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
> index f84166707..0f0d880ce 100644
> --- a/drivers/hid/hid-ids.h
> +++ b/drivers/hid/hid-ids.h
> @@ -1263,6 +1263,9 @@
>  =C2=A0#define USB_DEVICE_ID_PULSAR_1KHZ=C2=A0 =C2=A0 0xf508
>  =C2=A0#define USB_DEVICE_ID_PULSAR_4KHZ=C2=A0 =C2=A0 0xf509
>=20
> +#define USB_VENDOR_ID_PXN=C2=A0 =C2=A0 =C2=A0 =C2=A0 0x36e6
> +#define USB_DEVICE_ID_PXN_VD10=C2=A0 =C2=A0 =C2=A0 =C2=A0 0x4003
> +
>  =C2=A0#define I2C_VENDOR_ID_QTEC=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 0x6243
>=20
>  =C2=A0#define USB_VENDOR_ID_QUANTA=C2=A0 =C2=A0 =C2=A0 =C2=A0 0x0408
> diff --git a/drivers/hid/hid-universal-pidff.c=20
> b/drivers/hid/hid-universal-pidff.c
> index f1854cfe4..aaab706e1 100644
> --- a/drivers/hid/hid-universal-pidff.c
> +++ b/drivers/hid/hid-universal-pidff.c
> @@ -188,6 +188,7 @@ static const struct hid_device_id=20
> universal_pidff_devices[] =3D {
>  =C2=A0 =C2=A0 =C2=A0{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK,=20
> USB_DEVICE_ID_ASETEK_LA_PRIMA) },
>  =C2=A0 =C2=A0 =C2=A0{ HID_USB_DEVICE(USB_VENDOR_ID_ASETEK,=20
> USB_DEVICE_ID_ASETEK_TONY_KANAAN) },
>  =C2=A0 =C2=A0 =C2=A0{ HID_USB_DEVICE(USB_VENDOR_ID_TURTLE_BEACH,=20
> USB_DEVICE_ID_TB_VELOCITYONE_RACE)},
> +=C2=A0 =C2=A0 { HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_VD10=
) },
>  =C2=A0 =C2=A0 =C2=A0{}
>  =C2=A0};
>  =C2=A0MODULE_DEVICE_TABLE(hid, universal_pidff_devices);

Thanks! I'll add this to my bigger patch series along with V10 Pro/Ultra
