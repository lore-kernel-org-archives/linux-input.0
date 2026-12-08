Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691552;
	b=GhO1emtgiU4+HsKU7v8fYiKNpDjTLOFE7aexl/uO57oEmXGuZAu1ZAhQ8U8FAAm49vH1
	 9iZdFaRput/ODgMZDVmXZSoK1HjgyO07tHZqZII5+hH00uTcdZAp2AvlLK5l2xX2StnqV
	 D5wZ9IAavRmMJ5e/Z0dRjkkgsq7+kRAvUfNuafjebPFILiRvWnvErkv6kxdMGIjci4MD3
	 SsDdwPeOVhavaCrUEfJZwgQH6zVQMLUbUYq7E6OHmnsUdA5SsrEtasD7tXW5XC65eUVwt
	 YubUMHUxFMk20N0/ISXbbtHWh+fs90xUxKlWVkjDcgqPKvXV4x6Cn5T3u2Tl8oehqtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=k60imQ6laTKst/30mLcFCuJhS21K1ZbBV5G4ShjqdJk=;
	b=c7h3wgp6+agzlskHujxDkmhf5NxHMKrzz1K6dU1B+UnTnYxu6HnKKaVLAUDeldyRq5X4
	 cFFQ+4c2eA6fVRC6VStIaX7yIWYvOZPFIm4X4IzhX6BC0bsqRDd5vrIY1pM3ox8v2JpaI
	 mKRRp8cRKcryxz9cKN4heagofRaGFxc/JEY0U8WTHTIwgMnfVEZMLjjgoi0LcKpZBKyx4
	 4s6gMeaUyQDu740hQXJUBuZ/vXQCq9vogR4B7dSbjAHe9aHZuxh0UKQyZ4sNpgBpbaBrN
	 COwi+Ca/ujdRLTCDdnSARq6Tm/TDpEWh8J7KPnfKn/jOd6Zqv/SkVtsWClhzR+YazjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHomQNH7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9202606A338;
	Tue,  8 Dec 2026 00:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHomQNH7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE411F00A04;
	Tue,  8 Dec 2026 00:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691552;
	bh=k60imQ6laTKst/30mLcFCuJhS21K1ZbBV5G4ShjqdJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IHomQNH7OjKrAiThjzWRFEvugm8bs6gPcHK2SdWTUjHIQtkrzI5xSIsxVug0aWRXo
	 qtooxeDNeV3XjoY4GZFYJwXoajeMthxV/rp5jc5L+ndQw9UgUD0yxpEZs2/leo5+xf
	 s2UFAOo1/3Q7tzciQDWH16h6FVxhu44FlxdG76uBzUGxyM5iAu4CvlOJ/d2iAXbdBJ
	 bjFM4EH8qphuSkjGcjBRjaBWsYIUIaUTwQ3Qh1sWKIazo9ASnjICqnbsEM7c7by0FW
	 lKZFUkXtKQ9eo/IjQpPOosUTye2LVLU6RCvlDV3FX4HMxKrj9i05QePajnpAPXCPfz
	 8pZ7YPhKR1sOg==
Message-ID: <sashiko-outbox-255505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/6] Input: aw86927 - stop playback over suspend,
 close and shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208003938.641444-7-xiaqinghuan@mail.ustc.edu.cn>
References: <20261208003938.641444-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261208003938.641444-7-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:59:11 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] Input: aw86927_shutdown() omits disable_irq(), leaving IRQ
  active at reset
- [Medium] input: aw86927_shutdown() does not serialize against
  aw86927_close()
- [Medium] input: aw86927_resume() skips chip and SRAM re-init on
  hibernation restore
- [Low] input: aw86927: non-standard multi-line comment style
--

commit 21860fda3365f8cc631abf43c6dddc410abc28b3
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

Input: aw86927 - stop playback over suspend, close and shutdown

This commit adds input open/close gating, system sleep PM callbacks, a
devres reset action, and an I2C shutdown callback to stop haptic playback
and assert reset on the AW86927.

> diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
> index bd5bd6313c1b8..679340bb757e0 100644
> --- a/drivers/input/misc/aw86927.c
> +++ b/drivers/input/misc/aw86927.c

[ ... ]

>  static void aw86927_close(struct input_dev *input)
>  {
>  	struct aw86927_data *haptics =3D input_get_drvdata(input);
>  	struct device *dev =3D &haptics->client->dev;
>  	int err;
> =20
> +	/* Stop accepting effects before draining the work: the memless effect
> +	 * timer runs from a softirq and would requeue play_work after a bare
> +	 * level clear.  input core holds input_dev->mutex in close().
> +	 */

[Severity: Low]
This isn't a bug, but the new multi-line comments in aw86927_close(),
aw86927_reset(), and aw86927_probe() put text on the opening /* line.
The rest of this driver and drivers/input/ put /* on its own line.

[ ... ]

> @@ -894,6 +942,50 @@ static int aw86927_probe(struct i2c_client *client)
>  	return 0;
>  }
> =20
> +static void aw86927_shutdown(struct i2c_client *client)
> +{
> +	struct aw86927_data *haptics =3D i2c_get_clientdata(client);
> +
> +	aw86927_reset(haptics);
> +}

[Severity: Medium]
Should aw86927_shutdown() disable client->irq before calling
aw86927_reset()?

In i2c_device_shutdown(), the I2C core only calls disable_irq(client->irq)
when driver->shutdown is NULL.  Adding .shutdown suppresses that fallback,
and unlike unbind, devres does not run on shutdown to free the threaded IRQ
before aw86927_reset() asserts reset_gpio.

Because aw86927_probe() leaves fault interrupts unmasked, an in-flight or
newly triggered aw86927_irq() can issue I2C reads to AW86927_SYSINT_REG
while the chip is in reset or after the parent I2C controller shuts down.

Calling disable_irq(client->irq) (when client->irq > 0) in
aw86927_shutdown() before aw86927_reset() avoids this without affecting
the devres unbind path.

[Severity: Medium]
Can aw86927_shutdown() race with a concurrent or later aw86927_close()?

device_shutdown() runs without freezing userspace and without unregistering
input devices, so a process holding the event device open can still enter
aw86927_close().  Unlike aw86927_suspend(), aw86927_shutdown() does not
acquire haptics->input_dev->mutex or mark the device shut down:

CPU0 (reboot/shutdown)             CPU1 (userspace close)
device_shutdown()
  device_lock(&client->dev)
  aw86927_shutdown()
    aw86927_reset()
      gpiod_set_value_cansleep(1)
                                   evdev_release()
                                     input_close_device()
                                       mutex_lock(&input_dev->mutex)
                                       aw86927_close()
  geni_i2c_shutdown()
    i2c_mark_adapter_suspended()
                                         aw86927_stop()
                                           regmap_write()
                                             <-- dev_WARN() / -ESHUTDOWN

Because aw86927_close() unconditionally runs aw86927_stop(), it can either
have reset asserted mid-transaction or hit __i2c_check_suspended() after
the parent adapter shuts down and trigger a "Transfer while suspended"
warning.

Taking haptics->input_dev->mutex in aw86927_shutdown(), marking the device
suspended or shut down before aw86927_reset(), and skipping aw86927_stop()
in aw86927_close() when that flag is set closes both races.

[ ... ]

> +static int aw86927_resume(struct device *dev)
> +{
> +	struct aw86927_data *haptics =3D dev_get_drvdata(dev);
> +
> +	guard(mutex)(&haptics->input_dev->mutex);
> +	guard(spinlock_irq)(&haptics->input_dev->event_lock);
> +	haptics->suspended =3D false;
> +
> +	return 0;
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(aw86927_pm_ops, aw86927_suspend, aw86927=
_resume);

[Severity: Medium]
Does DEFINE_SIMPLE_DEV_PM_OPS() leave the chip uninitialized after
hibernation restore?

DEFINE_SIMPLE_DEV_PM_OPS() wires .restore to aw86927_resume(), which only
clears haptics->suspended.  Across hibernation power-off, the chip loses
power, register settings, and its volatile SRAM waveform.

If the restore kernel does not re-probe the driver (for example when built
as a module outside initramfs), subsequent playback in aw86927_play_sine()
either fails I2C transfers with reset still asserted or drives the actuator
with default registers and wiped SRAM.

Providing a separate .restore callback that re-runs the hardware reset,
register setup, and SRAM upload would handle hibernation properly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208003938.6414=
44-1-xiaqinghuan@mail.ustc.edu.cn?part=3D6
