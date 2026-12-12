Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113754;
	b=h/5hLke4UF8ZPOQFdFKkFxL5wCQzWJF4EMhRwYHM3WzgKBPOZDXGJwYb2JebFTc36EpM
	 soCz2kiLCMposdu4Bl60t19W7+D1AtIKxDBvgn16HfZGx4LxyfQOnZeTzvqWuMi/71mp2
	 vxTS9rXSNABPG0SNCrNNlocJ3HZXYRSqT+0+GT0qbrldMEwaA/ow43yO70dLNlyYykqX0
	 LJwjh6PCWIe47aj+g3nI/dD/oXnDP+PgA+FFgwqxQc9QvFbZl6Gyy47u+N8dIHJ9acAae
	 dpq7hwDv6ceKFlxOJ7hU23VkNqackF+eMqa445EfeCIuuGJXu/Qx4mBVl+MzsOxjyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ui4beW9VfP3tplCqKj+nhMEyxMD5jHmzTVlHxAuemK0=;
	b=QQZ878hTipNrwQG+lOXWV9X8YrlOJ+nJP7P/BnsXuFZrOR0H+DSzPmCr/kzvskiCoTwE
	 /Q8dkNQc4zLazB5ZUJK/4DiS2/OeZl62w6rYYVmDUdNXxbIkfHGorv35/jMNp1NSUyppa
	 Lqnvt4cTfAzIJu0UsVH3FD6esLaUBlropGLT0RpvQFQE2I9b9aahN0Of1iSHW3GWVBeoC
	 4wDh0+LAwxInXwZX1aCPWQegeN/o0E5jKamNVH6arzroQoSNEEp0MFPy7NxdCMiJfddvb
	 DbSnfhCeCS5lvlu9XZO0z9+jjS9YmbdYOZIXDmFnLx4neGvA7oAv3wvlKClIum4ZPcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5hkShNa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE8B606A31A;
	Sat, 12 Dec 2026 22:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5hkShNa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495241F01562;
	Sat, 12 Dec 2026 22:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113753;
	bh=Ui4beW9VfP3tplCqKj+nhMEyxMD5jHmzTVlHxAuemK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d5hkShNa2takmrd/z3BbuyqyrmDzGhRo5TbM2rb1RMTYgdXvtIxOzReDbpCvLT2zf
	 P61STaeCWvT4WHayI2UXdbtwE3fOR6bfesQ6JCDHoZ1Z/nu/8m7yPFzCwqUZSyUISg
	 ZdH1+jntQpm3OPQ8uL/n07BIkA6hQIkpdxuv+A6n2GvYRP4yCxWay4Ai6VYXfouJT9
	 m0rTOdVSkw0dMekfor6v5djMAJqBHKHD4Lbsry6YfdX+4Z4tUdxNDBHQhrn5CNOJ/b
	 a19o3VXCPkRrbLfOhIytAmrs2B1e36HIZNHdpxs8wguwqZOTZfk+IFGWovYHcYn4cU
	 IGuJYXfXs2msA==
Message-ID: <sashiko-outbox-266072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/16] HID: ft260: add GPIO support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-4-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-4-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:15:52 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: ft260: ft260_gpio_init() ignores cfg->i2c_enable for
  GPIO0/1
- [Medium] hid: ft260: inconsistent non-GPIO pin checks and errnos in
  gpio_chip callbacks
- [Low] HID: ft260: mandatory GPIOLIB dependency breaks non-GPIOLIB
  configs
- [Low] hid: ft260: missing rep->report initialization in
  ft260_gpio_direction_set()
- [Low] hid: ft260: unmasked upper bits in ft260_gpio_get_all() corrupt
  GPIOA/GPIOB
--

commit 93f1707b6bc9bd624904c4ba0d921a3013655497
Author: Michael Zaidman <michael.zaidman@gmail.com>

HID: ft260: add GPIO support

This commit adds gpiochip support for the FT260 multifunctional pins,
tracking which pins are available as GPIOs based on the chip configuration
and UART flow control mode.

> diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
> index 670bce481c427..122a5b816d2c5 100644
> --- a/drivers/hid/Kconfig
> +++ b/drivers/hid/Kconfig
> @@ -386,12 +386,12 @@ config HID_EZKEY
>  	Support for Ezkey BTC 8193 keyboard.
> =20
>  config HID_FT260
> -	tristate "FTDI FT260 USB HID to I2C/UART host support"
> -	depends on USB_HID && HIDRAW && I2C && TTY
> +	tristate "FTDI FT260 USB HID to I2C/UART/GPIO host support"
> +	depends on USB_HID && HIDRAW && I2C && TTY && GPIOLIB

[Severity: Low]
Does making GPIOLIB a mandatory dependency break existing configurations th=
at
enable HID_FT260 without CONFIG_GPIOLIB?

Neither the I2C nor the UART bridge requires gpiolib, so olddefconfig will
silently disable HID_FT260 on configs with CONFIG_GPIOLIB=3Dn.  Using imply
GPIOLIB with IS_REACHABLE(CONFIG_GPIOLIB) guards, as HID_MCP2221 does in
drivers/hid/Kconfig, would keep GPIO support optional.

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 6d11873cc11b6..0ee56a9605d92 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c

[ ... ]

> @@ -939,6 +1016,315 @@ static const struct i2c_algorithm ft260_i2c_algo =
=3D {

[ ... ]

> +static int ft260_gpio_set(struct gpio_chip *gc, u32 offset, int value)
> +{

[ ... ]

> +	if (!(dev->gpio_en & BIT(offset))) {
> +		hid_err(hdev, "%s: wrong pin function %d\n", __func__, offset);
> +		ret =3D -EINVAL;
> +		goto exit;
> +	}

[ ... ]

> +static int ft260_gpio_direction_set(struct gpio_chip *gc, u32 offset,
> +				    int value, int direction)
> +{

[ ... ]

> +	if (!(dev->gpio_en & BIT(offset))) {
> +		hid_err(hdev, "%s: wrong pin function %d\n", __func__, offset);
> +		ret =3D -EIO;
> +		goto exit;
> +	}

[Severity: Medium]
Should ft260_gpio_direction_set() return -EINVAL instead of -EIO when a pin
is not configured as a GPIO, to match ft260_gpio_set()?

Also, dev->gc.request is not set and neither ft260_gpio_get() nor
ft260_gpio_get_direction() checks dev->gpio_en, so a consumer requesting a
line with direction as-is (such as GPIOD_ASIS) can request and read
alternate-function pins like I2C or UART without error, only failing later =
if
direction or value is changed.

> +	ret =3D ft260_hid_feature_report_get(hdev, FT260_GPIO, (u8 *)&buf, size=
of(buf));
> +	if (unlikely(ret < 0)) {
> +		hid_err(hdev, "%s: cannot get GPIO: %d\n", __func__, ret);
> +		goto exit;
> +	}
> +
> +	rep =3D (struct ft260_gpio_write_request_report *)&buf;

[ ... ]

> +	ret =3D ft260_hid_feature_report_set(hdev, (u8 *)rep, sizeof(*rep));

[Severity: Low]
Should rep->report be explicitly set to FT260_GPIO before calling
ft260_hid_feature_report_set()?

This patch removes the buf[0] assignment from ft260_hid_feature_report_set(=
),
so buf[0] is passed directly as the outgoing HID report ID.  Unlike
ft260_gpio_set(), ft260_gpio_direction_set() reuses the GET_REPORT buffer
as-is; if a non-conforming or glitchy device returns a byte other than
FT260_GPIO in buf.report (for example 0x00, which causes
usbhid_set_raw_report() to skip byte 0 and send a truncated report, or
FT260_SYSTEM_SETTINGS), SET_REPORT will target the wrong report ID.

[ ... ]

> +static int ft260_gpio_get_all(struct gpio_chip *gc, int item)
> +{

[ ... ]

> +	if (item =3D=3D FT260_GPIO_VALUE)
> +		ret =3D (rep.gpio.ex_vals << FT260_GPIO_0_5_COUNT) | rep.gpio.vals;
> +	else
> +		ret =3D (rep.gpio.ex_dirs << FT260_GPIO_0_5_COUNT) | rep.gpio.dirs;

[Severity: Low]
Should rep.gpio.vals and rep.gpio.dirs be masked with
GENMASK(FT260_GPIO_0_5_COUNT - 1, 0) before ORing with ex_vals and ex_dirs?

Only bits 0-5 of vals and dirs belong to GPIO0-5, while bits 6-7 of the
combined integer belong to GPIOA and GPIOB.  If the device returns non-zero
reserved bits 6-7 in vals or dirs, they will corrupt the values and
directions reported for GPIOA and GPIOB.

[ ... ]

> +static int ft260_gpio_init(struct ft260_device *dev,
> +			   struct ft260_get_system_status_report *cfg)
> +{

[ ... ]

> +	if (!(mode & FT260_MODE_I2C))
> +		dev->gpio_en |=3D FT260_GPIO_I2C_DEFAULT;

[Severity: Medium]
Should ft260_gpio_init() check cfg->i2c_enable =3D=3D FT260_MFPIN_GPIO inst=
ead of
the static chip_mode strap bits when enabling GPIO0 and GPIO1?

Every other multi-function pin in ft260_gpio_init() checks its live status
field from cfg, and ft260_gpio_en_update() updates FT260_GPIO_I2C_DEFAULT
from i2c_enable at runtime.  If i2c_enable was changed via sysfs (or left
disabled in hardware) and the driver is unbound and rebound, dev->gpio_en
will disagree with the hardware state, either rejecting valid GPIO0/GPIO1
writes on an I2C-strapped chip or allowing GPIO writes on active I2C SCL/SDA
pins.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D3
