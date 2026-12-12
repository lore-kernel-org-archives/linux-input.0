Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113894;
	b=OdOrNMR7E54Z3M0pfbRM5JNLEuyRlGpLtVgGT3eQ4DMFkqAuZ97365Tc2aySAav2C4re
	 7NfcDY+VDA4ZFPxXmfkZ3iCeHGS5MvbhTQ+By8hgn8aNgCESevuGLKTXdun1zIthopKgL
	 buf949nA5X3N7InZdseUwBSSEtySuzeiarD/a+PBNTfguNl3cMYPA/S8BR28FGPw6aR04
	 h2rirB8LY7uxgOL39qCQBmC80hu1dMUHMx+H3S4uyBPo2OnxvR+KccrrWRAiI4hV7eqZf
	 p5JDMdM5zPv8hWtymTbYGHudnqmayFJyoNXKXaRXpPZUV97MeofhBmJEIUktGnDhz9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113894;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KXDoAD13M8b36IO/aHkHfc8hxqStLC8raYEI1jyYwyc=;
	b=IDelu+joKaQ2BWEFuS0kvU1lWwzcTtSH4OvTCyeVTHDVsF/6Mt01Xrgh6zXlQgMgdMOd
	 BXfZ9+kt8Ub4tjxj1Bld6tj00vEvtpY+NDodDwlaPEQaAQVcC0iecDMRTivHRQoNMhq/v
	 hPo9Kb8uuiDSONgXvr1PW14N1mBzGDH4yQWwV+dwGFaIRDiOJuFbMfNt/B7/G0w5WK/We
	 FpOZ7+bYHOfsxJ24JbYVtHeT4a7IMe1f4Su0i4iaZMc3U87OReNkQ86TAaYR4r0z1jg42
	 XBGns6LM8mSaHILr4ENRD5anla7z+5V8YgS0U1voNpW3eSDWk3SDImp4zOBRzuP3dtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hxx6VHAf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4E2606A31A;
	Sat, 12 Dec 2026 22:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hxx6VHAf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7569A1F00936;
	Sat, 12 Dec 2026 22:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113894;
	bh=KXDoAD13M8b36IO/aHkHfc8hxqStLC8raYEI1jyYwyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hxx6VHAfhSIbT0y1LHcKWV6HQw2OvPsd+ZI9dMcVloUit0Z3iQC35Hnm4vyq5yDGf
	 mQuTBlbULrsnGHsBshswKuI3jGQokVFILG8OMVqRBFKp5Q0nh4h7adEcTTUiTIXLD2
	 1Ei8ulCNDpc2MGRVtTg5Q+kgWt4IrEgL7dQx9Kgl8kHMJeWeM2dDfqfur3JrDF2Gkj
	 OC00aqqiaSU0U9PJ1IS7eKQJZbxIBbxpnXpKKCzM6+STdxIZIEr73g28XqN2jX8jnk
	 FvOBBoqjznmZQ2a767qB5+7zFZ7AoHx5IH1CvmJRgL2qYDpwX/YQ8OC+JnYdG1l4v3
	 bMRkV/T/NT+aA==
Message-ID: <sashiko-outbox-266077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/16] HID: ft260: uart: add modem pins control via
 ioctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-9-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-9-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:18:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] HID: ft260: moving sysfs attrs to UART breaks I2C ABI, routing,
  and locking
- [Medium] HID: ft260: ft260_uart_tiocmset() bypasses gpiolib ownership
  and direction
- [Low] HID: ft260: commit message claim on ft260_get_interface_type()
  errno is wrong
- [Low] HID: ft260: ft260_gpio_output_cfg() duplicates
  ft260_gpio_direction_set()
--

commit d5e63c0aba714a9c83b260e6050e3cf142a4936a
Author: Michael Zaidman <michael.zaidman@gmail.com>

HID: ft260: uart: add modem pins control via ioctl

This commit adds TIOCMGET and TIOCMSET support to the FT260 UART driver so
userspace can read and drive the modem control lines when their pins are in
GPIO mode.  It also moves gpiochip and sysfs attribute setup to the UART
interface whenever the chip mode includes UART.

> Keep the errno from ft260_get_interface_type(), so that a failed
> status read does not let probe succeed after the teardown.

[Severity: Low]
Is this paragraph still accurate?  In the parent commit, ft260_probe()
already checked ret <=3D FT260_IFACE_NONE and jumped to err_hid_close, so t=
his
patch only moves the dev->iface_type =3D ret assignment without changing er=
rno
handling.

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 412efa4ca84b9..36b921b8deca2 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c

[ ... ]

> @@ -1073,8 +1085,27 @@ static void ft260_gpio_en_update(struct hid_device=
 *hdev, u8 req, u8 value)

[ ... ]

> +static void ft260_gpio_output_cfg(struct ft260_gpio_state *gpio,
> +				  u32 offset, int value)
> +{
> +	if (offset < FT260_GPIO_0_5_COUNT) {
> +		gpio->dirs |=3D BIT(offset);
> +		if (value)
> +			gpio->vals |=3D BIT(offset);
> +		else
> +			gpio->vals &=3D ~BIT(offset);
> +	} else {
> +		offset =3D offset - FT260_GPIO_0_5_COUNT;
> +		gpio->ex_dirs |=3D BIT(offset);
> +		if (value)
> +			gpio->ex_vals |=3D BIT(offset);
> +		else
> +			gpio->ex_vals &=3D ~BIT(offset);
> +	}
>  }

[Severity: Low]
Could ft260_gpio_direction_set() reuse ft260_gpio_output_cfg() for its
FT260_GPIO_DIR_OUTPUT branch instead of duplicating the same dirs/vals and
ex_dirs/ex_vals bit logic?

[ ... ]

> +static int ft260_uart_tiocmset(struct tty_struct *tty,
> +			       unsigned int set, unsigned int clear)
> +{

[ ... ]

> +	if (set & TIOCM_RTS)
> +		ft260_gpio_output_cfg(&rep.gpio, FT260_GPIO_UART_RTS, 0);
> +	if (set & TIOCM_DTR)
> +		ft260_gpio_output_cfg(&rep.gpio, FT260_GPIO_UART_DTR, 0);
> +	if (clear & TIOCM_RTS)
> +		ft260_gpio_output_cfg(&rep.gpio, FT260_GPIO_UART_RTS, 1);
> +	if (clear & TIOCM_DTR)
> +		ft260_gpio_output_cfg(&rep.gpio, FT260_GPIO_UART_DTR, 1);
> +
> +	ft260_dbg("dirs %#02x vals %#02x ex_dirs %#02x ex_vals %#02x\n",
> +		  rep.gpio.dirs, rep.gpio.vals,
> +		  rep.gpio.ex_dirs, rep.gpio.ex_vals);
> +
> +	ret =3D ft260_hid_feature_report_set(hdev, (u8 *)&rep, sizeof(rep));

[Severity: Medium]
Can ft260_uart_tiocmset() hijack GPIOB (RTS) and GPIOF (DTR) from an active
gpiolib consumer?

ft260_gpio_init() exposes all 14 pins through dev->gc without reserving
offsets 7 and 11, and ft260_uart_tiocmset() writes ex_dirs and ex_vals via
raw FT260_GPIO reports without consulting gpiolib.  If a GPIO consumer owns
one of those lines as an input, a TIOCMSET ioctl silently switches the pin
to output (risking electrical contention) and leaves gpiolib's cached
GPIOD_FLAG_IS_OUT flag out of sync with the hardware.

Acquiring the modem lines through gpiolib (for example with
gpiochip_request_own_desc()) would prevent conflicting ownership.

[ ... ]

> @@ -2139,14 +2284,16 @@ static int ft260_i2c_probe(struct ft260_device *d=
ev,
>  		return ret;
>  	}
> =20
> -	ret =3D ft260_gpio_init(dev, cfg);
> -	if (ret)
> -		goto err_i2c_free;
> +	if (cfg->chip_mode =3D=3D FT260_MODE_I2C) {
> +		ret =3D ft260_gpio_init(dev, cfg);
> +		if (ret)
> +			goto err_i2c_free;
> =20
> -	ret =3D sysfs_create_group(&hdev->dev.kobj, &ft260_attr_group);
> -	if (ret < 0) {
> -		hid_err(hdev, "failed to create sysfs attrs\n");
> -		goto err_gpio_remove;
> +		ret =3D sysfs_create_group(&hdev->dev.kobj, &ft260_attr_group);
> +		if (ret < 0) {
> +			hid_err(hdev, "failed to create sysfs attrs\n");
> +			goto err_gpio_remove;
> +		}
>  	}
> =20
>  	return 0;
> @@ -2196,7 +2343,8 @@ static int ft260_uart_probe(struct ft260_device *de=
v,
> =20
>  	cfg->uart_mode =3D FT260_UART_CFG_FLOW_CTRL_NONE;
> =20
> -	if (dev->iface_id =3D=3D 0) {
> +	if (dev->chip_mode & FT260_MODE_UART ||
> +	    dev->chip_mode =3D=3D FT260_MODE_ALL) {
>  		ret =3D ft260_gpio_init(dev, cfg);
>  		if (ret)
>  			goto err_hid_report;

[Severity: High]
Does moving ft260_attr_group from USB interface 0 (I2C) to interface 1
(UART) in FT260_MODE_ALL and FT260_MODE_BOTH break the existing sysfs ABI
and I2C locking?

All ten sysfs attributes have lived on interface 0 since commit 6a82582d9fa4
("HID: ft260: add usb hid to i2c host bridge driver"), so removing them from
interface 0 breaks existing userspace scripts and udev rules in dual-mode
configurations.  In this patch, reading the clock attribute also sends
FT260_I2C_STATUS (0xC0) to interface 1 via usbhid_get_raw_report() instead
of interface 0.

Because interface 0 and interface 1 allocate separate struct ft260_device
instances, FT260_ATTR_STORE now locks the UART device's dev->lock while
ft260_i2c_xfer() and ft260_smbus_xfer() lock the I2C device's dev->lock,
allowing concurrent sysfs writes (i2c_enable, clock_ctl, i2c_reset) to race
with active I2C and SMBus transfers.

Later commit "HID: ft260: group sysfs attrs per HID interface" moves
hid_over_i2c_en, i2c_reset, and clock back to interface 0, but leaves the
other seven attributes relocated to interface 1 and leaves i2c_enable and
clock_ctl unsynchronized with the I2C device's dev->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D8
