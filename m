Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113553;
	b=sSUd+mq/g0FZGtmfNX7efmKtg/M6ysPrHmjvvMG3MeoEo3G27pA+TMLwJ7NSbjbwzdqE
	 mQEPL5dQSZGnV15WwazJwZqgxpr2WV/YF75qhmsnDdIaVmhqXBNln3mj1wVdtvwBJOcqM
	 cXK9FDwAad+9tcw5cA6ijMCSgzrw17Eu5MlE+wkg/cDCDxvRLjJXRQvrDPS3bwMVhcUle
	 Gs3syrig1Tsy1ZkzKZCU6rkUXVRoTmFnW6n7HsPlswpPck21WYDbFmyXLOWStY/wlL+cc
	 1SOko/SH0ZUlODOq+OurusQ39uQVbStm7G1hJ2Y8jI0Rv6Q3ens3C3PMJEMFuPLY1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wljrOAJguxx094sbDpXDhOLVAZmiHOvIAqs9sQkfUXE=;
	b=oSPH8gUOiQqb06EjxnhzMqzWEl4vjfVr8j5AA4vH54mwyhzg/yzEVTDuEj3EO46h9ODk
	 XDPgBf6+owM4JSa3PmIVc7JV+/KN/kS/o1M7rb7HJq5MxxMtfNL1minKGW4yX0j53kAsq
	 H3SutE/9mLrzAz8JPzuLnu9B/Zdj9lf5VkbPql3LW0K/je/dwyT6SfgfRfScjVv6vVDRX
	 4ni0Erub55VIyQHIXu4UaSaOMheCxm/QzEoHBjEPDLu2ZMlmXfncAs3bf2vtZ1daAS/e5
	 c1NzTVz2sWS4PQdnRxPkfXmTPH63Pr60NoDlBbdrfdNuVbCto/9ue3P08j50GINqoTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHlmJDpu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C051606A325;
	Sat, 12 Dec 2026 22:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHlmJDpu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36481F00936;
	Sat, 12 Dec 2026 22:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113553;
	bh=wljrOAJguxx094sbDpXDhOLVAZmiHOvIAqs9sQkfUXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MHlmJDpuh5YJixcwjWLbNAoxB6bQFoVWIpGsKm+w9XgaN2l5D83DnBS9h5YsFpJrp
	 LJ/iyuZJNy23leT494jm/I5YmrCZRZMi5ieirlPeRUfQ5M4m9795FiOE3i5g4NZg8q
	 izbRWkBmB/45UMj84ibdCytKs/kLaXo1+phiwVcztcde+fZj4S8hGADG4qlWJcc/In
	 Czo4j60NHgxhn0af5jvDRuydPRsRbOshbCw8cWvWTIRZfdHufl0Jg4MKnrW9Hf/Qk3
	 cN5sLP4Py/PTL7zrDkDfzZn1erQoe9fQHkbHEmXryWgo3fI15j29psdi8F+XKeBttE
	 TfW9Q/xbBFS0g==
Message-ID: <sashiko-outbox-266068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/16] HID: ft260: group sysfs attrs per HID
 interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-10-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-10-michael.zaidman@gmail.com>
Content-Type: text/plain; charset=utf-8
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
Date: Sat, 12 Dec 2026 22:12:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hid: ft260: sysfs ABI break on I2C interface in dual modes 0
  and 3
- [Medium] hid: ft260: i2c_enable sysfs attr exposed in UART-only mode 2
--

commit 85671d9896791c0d7d16260d1ea7dde666b90cdf
Author: Michael Zaidman <michael.zaidman@gmail.com>

HID: ft260: group sysfs attrs per HID interface

This commit splits the single sysfs attribute group into per-interface
groups based on the FT260 chip mode (I2C-only, dual mode 0/3, and
UART-only).

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 36b921b8deca2..4c6b374528607 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c

[ ... ]

> @@ -1579,6 +1578,28 @@ static const struct attribute_group ft260_attr_gro=
up =3D {
>  	}
>  };
> =20
> +static const struct attribute_group ft260_i2c_chip_mode_0_3_attr_group =
=3D {
> +	.attrs =3D (struct attribute *[]) {
> +		  &dev_attr_hid_over_i2c_en.attr,
> +		  &dev_attr_i2c_reset.attr,
> +		  &dev_attr_clock.attr,
> +		  NULL
> +	}
> +};

[Severity: High]
Does removing chip_mode, pwren_status, suspend_status, power_saving_en,
i2c_enable, uart_mode, and clock_ctl from the I2C HID interface break
userspace ABI in dual modes 0 and 3?

Since 6a82582d9fa4 ("HID: ft260: add usb hid to i2c host bridge driver"),
all ten sysfs attributes have been exposed on the I2C HID device in modes 0
(FT260_MODE_ALL) and 3 (FT260_MODE_BOTH).  Scripts or udev rules accessing
them through /sys/bus/i2c/devices/i2c-X/device/ will now fail with ENOENT.

At least the chip-global system-settings attributes (chip_mode,
pwren_status, suspend_status, power_saving_en, and clock_ctl) do not
depend on dev->gpio_en or UART state and work on either HID interface.

> +
> +static const struct attribute_group ft260_uart_chip_mode_0_2_3_attr_grou=
p =3D {
> +	.attrs =3D (struct attribute *[]) {
> +		  &dev_attr_chip_mode.attr,
> +		  &dev_attr_pwren_status.attr,
> +		  &dev_attr_suspend_status.attr,
> +		  &dev_attr_power_saving_en.attr,
> +		  &dev_attr_i2c_enable.attr,
> +		  &dev_attr_uart_mode.attr,
> +		  &dev_attr_clock_ctl.attr,
> +		  NULL
> +	}
> +};

[Severity: Medium]
Should i2c_enable be exposed in UART-only mode 2 (FT260_MODE_UART)?

In mode 2 there is no I2C interface, and ft260_gpio_init() enables GPIO0
and GPIO1 (FT260_GPIO_I2C_DEFAULT) in dev->gpio_en.  Writing non-zero to
i2c_enable calls ft260_gpio_en_update() -> ft260_gpio_en_clr(), locking
GPIO0 and GPIO1 out of gpiolib for a non-existent I2C controller.

Splitting mode 2 into its own attribute group without i2c_enable, matching
how uart_mode is omitted in mode 1, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D9
