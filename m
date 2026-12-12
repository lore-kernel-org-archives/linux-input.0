Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114339;
	b=NiDCG6teMVjf5SmgIy6k9TXriNxfxRWbfLhRWhSad0R6INMbPB2hudgApEazdUyECEKL
	 vect2BYlVLnqRy3MWi1jjeDmOc6WYMk8O2ZPzY1XCfunj7xS64LkwOGOAmQjHaNsPqa+V
	 cOb4+SD2+Fp9m1kPY4MTmWCdmcL+if6dyOfDOSYvnxoiBAhUAUa4BRwqrx1w+ght10xTu
	 +LvGvpSq2tcazGLcfjAQU8Uj1xSb2FiVTiO9xf3NBHz74X6SqDYUAeEC1JkAA3HVgr1BW
	 /pUy9md/wIF4pnLaeOc176adbfYFtU4bXZOmyXh7xec2oUR+mhELDGxmE25TCZ9RD6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9HSB52FPb0tPYg6OR2viF5YtOjiu3Q99DgGu68xXJU=;
	b=alOztW0GxCnyt0ck7erEVktxhABaNBq06B/se1FuqZEfW5q1VPLmOVGgbgaMmW5fkrSG
	 RM1172iSyk/4fy6AfNK3VyIOdkVyHuGzLyk+e2dvdP1M2ZxNepHRmtFdCMRYSEs6GPIou
	 ALTLvu6DPG0U421XFK1Sx3yDxSQT9pnj8VIDSMG27C5SLU9Zyr05X2w8lm0Bn1k/XCECT
	 v2zkt4u/42OC7XcHU7bLmJlI54Dl6IX6AQPeYSc+sShZDcVtUy1D/nI2ZHYw4CZ8TfiGS
	 ET66tBuNIW/ypyLPnhOZg5rFz5PwKpj7NcRz4WltVPkJhXbronDWbP9BCCcZlHQQMMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxMS7Jde;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BD3606A31A;
	Sat, 12 Dec 2026 22:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxMS7Jde
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933621F01562;
	Sat, 12 Dec 2026 22:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114338;
	bh=j9HSB52FPb0tPYg6OR2viF5YtOjiu3Q99DgGu68xXJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lxMS7JdeKhxVEfbgP+Z1bpmLbVNjDe/Guey4LICfxMop3J/5wr1WbGkpL4hD7GuTJ
	 n2WiFFXxxiZRFHk15qOX0oXHw+IAsAwflgMtaf8djNMDpvmZ6Jv1CCjO0J0wYCWVYy
	 8edn1wSvetTer47rJpUwDm4h7rDzLmEy+BdLGL4sREnPCjZhpUp6ZLuTnnF87xWtZt
	 I1a4MJyn0ApQ5YrggCOJGy9ZiftyDJHvxaSIZKXBBO+3BQ2SXpmBme6ErvUovCaYbJ
	 7PK4JbwacCjbogeXsMHXQO+V5cEF137WIIex11+5CuWzVd+/WvzxZd5TIa6mRWhr1W
	 Ha/YOYYTkggCQ==
Message-ID: <sashiko-outbox-266083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 15/16] HID: ft260: i2c: recover a bus held by a slave
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-16-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-16-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:25:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hid: ft260: unsynchronized unconditional I2C mode toggle
  during bus recovery
- [Medium] hid: ft260: ignored ft260_i2c_set_mode() errors in I2C
  recovery callbacks
- [Medium] hid: ft260: negative errno from ft260_i2c_get_scl() treated
  as SCL high
- [Low] hid: ft260: missing get_sda recovery callback prevents early
  exit and stuck-SDA check
--

commit 7a272f21655dde26ef8349bd90ede70774131d18
Author: Michael Zaidman <michael.zaidman@gmail.com>

HID: ft260: i2c: recover a bus held by a slave

This commit adds I2C bus recovery to hid-ft260 by disabling the I2C
controller during ft260_i2c_abort() when BUS_BUSY remains set after reset
and using i2c_generic_scl_recovery() to drive GPIO0 and GPIO1.  It also adds
chip->gpio_lock to serialize FT260_GPIO feature report updates across the
I2C and UART interfaces.

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 67b56e7c1273b..26571fa349fb1 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c

[ ... ]

> @@ -1389,6 +1477,56 @@ static int ft260_gpio_get(struct gpio_chip *gc, u3=
2 offset)

[ ... ]

> +static int ft260_i2c_get_scl(struct i2c_adapter *adap)
> +{
> +	struct ft260_device *dev =3D i2c_get_adapdata(adap);
> +	int ret =3D ft260_gpio_read_all(dev, FT260_GPIO_VALUE);
> +
> +	if (ret < 0)
> +		return ret;
> +
> +	return (ret >> FT260_GPIO_SCL_OFFSET) & 1;
> +}

[Severity: Medium]
Does returning a negative errno here keep i2c_generic_scl_recovery() running
instead of aborting?

i2c_generic_scl_recovery() checks !bri->get_scl(adap), so any negative value
is treated as SCL high.  On a USB HID failure or stalled control pipe,
recovery does not break out of the 18-step loop and runs all remaining
control transfers (up to 49 sequential 5-second USB timeouts while holding
adap->bus_lock and dev->lock, and repeatedly taking chip->gpio_lock).

Because get_sda and get_bus_free are NULL, i2c_recover_bus() then returns 0
despite the errors.  Returning 0 when ret < 0 lets
i2c_generic_scl_recovery() abort immediately with -EBUSY.

> +
> +static void ft260_i2c_prepare_recovery(struct i2c_adapter *adap)
> +{
> +	struct ft260_device *dev =3D i2c_get_adapdata(adap);
> +
> +	ft260_i2c_set_mode(dev->hdev, 0);
> +}
> +
> +static void ft260_i2c_unprepare_recovery(struct i2c_adapter *adap)
> +{
> +	struct ft260_device *dev =3D i2c_get_adapdata(adap);
> +
> +	ft260_i2c_set_mode(dev->hdev, 1);
> +}

[Severity: Medium]
Can toggling FT260_SET_I2C_MODE here race with sysfs i2c_enable on the UART
interface or leave gpio_en out of sync with the hardware?

CPU0 (I2C interface)              CPU1 (UART interface)
ft260_i2c_abort()
  lock(&dev_i2c->lock)
  ft260_i2c_prepare_recovery()
    FT260_SET_I2C_MODE(0)
                                  i2c_enable_store(0)
                                    lock(&dev_uart->lock)
                                    FT260_SET_I2C_MODE(0)
                                    gpio_en |=3D GPIO0 | GPIO1
                                    unlock(&dev_uart->lock)
  ft260_i2c_unprepare_recovery()
    FT260_SET_I2C_MODE(1)         <-- hardware back in I2C mode

In chip modes 0 and 3, i2c_enable and the gpiochip live on the UART
interface under dev_uart->lock, while recovery runs on the I2C interface
under dev_i2c->lock.  chip->gpio_lock only wraps individual FT260_GPIO
report updates, not FT260_SET_I2C_MODE or the recovery window.

After the interleaving above, hardware is back in I2C mode while
dev_uart->gpio_en still exposes GPIO0 and GPIO1 as GPIOs.  A concurrent
write of 1 to i2c_enable during recovery also switches the pins back to I2C
mid-recovery, making the remaining SCL/SDA toggles ineffective.

Even without a race, if userspace disabled I2C via i2c_enable=3D0, dev->adap
stays registered and a later recovery unconditionally writes
FT260_SET_I2C_MODE(1) without checking the prior mode, clobbering the pin
configuration.

[Severity: Medium]
What happens if ft260_i2c_set_mode() fails in either recovery callback?

Both callbacks discard the return value and ft260_i2c_set_mode() does not
log errors.  If disabling I2C mode fails in ft260_i2c_prepare_recovery(),
i2c_generic_scl_recovery() still runs all 18 half-cycles of GPIO writes
against pins that remain muxed to I2C.

If re-enabling it fails in ft260_i2c_unprepare_recovery(), the I2C
controller is silently left disabled in hardware while i2c_recover_bus()
returns 0, breaking all later I2C transfers.  Wrapping
i2c_generic_scl_recovery() in a driver recover_bus callback would allow
aborting when disabling I2C fails and reporting an error if re-enabling it
fails.

[ ... ]

> @@ -2408,6 +2550,13 @@ static int ft260_i2c_probe(struct ft260_device *de=
v,
>  	dev->adap.class =3D I2C_CLASS_HWMON;
>  	dev->adap.algo =3D &ft260_i2c_algo;
>  	dev->adap.quirks =3D &ft260_i2c_quirks;
> +	dev->rinfo.recover_bus =3D i2c_generic_scl_recovery;
> +	dev->rinfo.set_scl =3D ft260_i2c_set_scl;
> +	dev->rinfo.get_scl =3D ft260_i2c_get_scl;
> +	dev->rinfo.set_sda =3D ft260_i2c_set_sda;
> +	dev->rinfo.prepare_recovery =3D ft260_i2c_prepare_recovery;
> +	dev->rinfo.unprepare_recovery =3D ft260_i2c_unprepare_recovery;
> +	dev->adap.bus_recovery_info =3D &dev->rinfo;

[Severity: Low]
Should dev->rinfo.get_sda also be wired up here?

GPIO1 (FT260_GPIO_SDA_OFFSET) is readable from the same FT260_GPIO report
as SCL via ft260_gpio_read_all().  With both get_sda and get_bus_free left
NULL, i2c_generic_bus_free() always returns -EOPNOTSUPP, so
i2c_generic_scl_recovery() never exits early when the slave releases SDA
and always runs all 9 clock cycles, then converts -EOPNOTSUPP to 0 even if
SDA stays stuck low.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D15
