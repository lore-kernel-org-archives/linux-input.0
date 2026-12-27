Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414893;
	b=b/roAqRjOvUXJkLOcj/I5buKqY19g138kFolthG4LWXtzFBcBVdTptyO1Dztcok6w9iO
	 288FEh4tgd7pGrAp2N6w7FyABYuGeTc9w7T35Dj43ISrbsACGDzYxy9C0ELNcw95J3Yde
	 KC0xxgpLK7DaXUMWWQRfAD33sVt2PGTXyYN8UhfNIzunn2aYCErSuqhtwHZyPzb/Th09L
	 YSdCImn+vA09iuoZHj4tUvfCg/5xaqhhxfOdHRhWp0Jsp4sHI9Pnd0GykPhleI0CJXclz
	 m7YbBqvDeUIrEe6XAWdK+anucEm7eEOeQHQJOpv6GLnruMBvktuQQCaEmnvVqCeqMDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f8Us15CX+kB/K+Fr+tR86JKEGaHfRncwP+lHxEPN4oI=;
	b=k4uq4Ohc06Z+HeWWme7uCXPrI5k4CPyg+uJCf3GXrIN3h5/zC2RaiOyfwdebwRrAaLwM
	 Xtn3EA4VowIyNnIZFcb+a9dWxAZkMuVA8ysuk9nXajM1k1tYLitsxE50qyzaux4L/nnGi
	 wY9tPdfF7fvb79iHz2RHQjniZDN3FKGwpz4hDlJ9tXeRHZkDnMywFBXh0lgqQvdS4vSQP
	 8Yxh5YoA7ATc+WDh1JKtxHKPdkP6daRuuTgTIZdiThnXOMxVOHSfZUAjC3ZqolXTWr3Dy
	 U2UsAimJyy/Yg3h/3iRejNP5qmiKHcAzl4eX7XDZbEzbw/jvt28Xc/9YISAjP2SIcng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRqu0TC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068C7606A31F;
	Sun, 27 Dec 2026 23:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRqu0TC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520331F000D9;
	Sun, 27 Dec 2026 23:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798414892;
	bh=f8Us15CX+kB/K+Fr+tR86JKEGaHfRncwP+lHxEPN4oI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IRqu0TC1zt6PL6C4WwepuTUUqZvQzi8hSeKyF+ISijSNXG8eMu7dfQAmSie1I25A4
	 7/CN22Gaor0jJIYGa3Jk37GvBbTwPhlI1WrC/DTKH3IVW992U4X78sCvCsTCAbyub3
	 FWjnQrVNw5FO3L1bZNYXDKkQy4ATGY4bVdrJSgNYJ+pNITESuqOeB4uPtSGFpBKkPH
	 1wOAyFLOOdzIDoXNetEnmL9BofcHuMzRkUpCHb9XkAzVE1e1swpVGMJvNBghD1k8IE
	 oC0+wXsw/w8VyWVyEQTKXLVye4WgckFBbV/zAIx30sJPG/OF1ZCkiFTgk4ZsRMZE/0
	 AVCs/Q4i0d7QA==
Message-ID: <sashiko-outbox-289883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] input: misc: Add PixArt PAJ7620 gesture sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harpreet Saini" <sainiharpreet29@yahoo.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227-paj7620-v6-2-52ecb46c36b4@yahoo.com>
References: <20261227-paj7620-v6-0-52ecb46c36b4@yahoo.com>
 <20261227-paj7620-v6-2-52ecb46c36b4@yahoo.com>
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
Date: Sun, 27 Dec 2026 23:41:31 +0000

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] input: paj7620: regulator power conflicts with Runtime PM and
  sleep
- [High] input: paj7620: unsynchronized IRQ races with close() and
  suspend
- [High] input: paj7620: probe() triggers runtime_suspend on unpowered
  chip
- [High] input: paj7620: IRQ enabled while unpowered and not disabled on
  close
- [High] input: paj7620: paj7620_init() skips Bank 0 select and sleep
  register clear
- [High] input: paj7620: unprotected PAJ7620_REG_BANK_SEL switching
  races across paths
- [Medium] input: paj7620: SET_RUNTIME_PM_OPS breaks CONFIG_PM=3Dn build,
  missing pm_ptr()
- [Medium] input: paj7620: paj7620_irq_thread() ignores PM resume and
  bank-select errors
- [Medium] input: paj7620: paj7620_irq_thread() returns IRQ_HANDLED on
  I2C read failure
- [Medium] input: paj7620: input_register_device() called before PM and
  IRQ setup
- [Medium] input: paj7620: wrong value written to reg 0x73 in
  paj7620_runtime_resume()
- [Medium] input: paj7620: latched gesture IRQ status not cleared in
  paj7620_init()
- [Low] input: paj7620: pointer-sign mismatch passing int state to
  regmap_read()
- [Low] input: paj7620: missing client->irq validation in
  paj7620_probe()
- [Low] input: paj7620: malformed linux,keycodes errors silently ignored
- [Low] input: paj7620: subsystem style violations, dead macros,
  Makefile order
--

commit 866487fc1d8634a349548b4ee9f7041aa299311b
Author: Harpreet Saini <sainiharpreet29@yahoo.com>

input: misc: Add PixArt PAJ7620 gesture sensor driver

This commit adds an I2C input driver for the PixArt PAJ7620 gesture sensor
that maps 9 hand gestures to configurable key events and uses Runtime PM.

> diff --git a/drivers/input/misc/Makefile b/drivers/input/misc/Makefile
> index 46aadeaba67b4..fede411501054 100644
> --- a/drivers/input/misc/Makefile
> +++ b/drivers/input/misc/Makefile
> @@ -67,6 +67,7 @@ obj-$(CONFIG_INPUT_PF1550_ONKEY)	+=3D pf1550-onkey.o
>  obj-$(CONFIG_INPUT_PM8941_PWRKEY)	+=3D pm8941-pwrkey.o
>  obj-$(CONFIG_INPUT_PM8XXX_VIBRATOR)	+=3D pm8xxx-vibrator.o
>  obj-$(CONFIG_INPUT_PMIC8XXX_PWRKEY)	+=3D pmic8xxx-pwrkey.o
> +obj-$(CONFIG_INPUT_PAJ7620) 		+=3D paj7620.o
>  obj-$(CONFIG_INPUT_POWERMATE)		+=3D powermate.o
>  obj-$(CONFIG_INPUT_PWM_BEEPER)		+=3D pwm-beeper.o
>  obj-$(CONFIG_INPUT_PWM_VIBRA)		+=3D pwm-vibra.o

[Severity: Low]
This isn't a bug, but CONFIG_INPUT_PAJ7620 is out of alphabetical order (it
belongs before CONFIG_INPUT_PALMAS_PWRBUTTON) and has a stray space before
the tabs.

In paj7620.c, the PAJ_UP through PAJ_WAVE macros are unused dead code.
paj7620_runtime_resume() uses a C++ style comment instead of C-style
/* ... */, and paj7620_probe() directly returns devm_request_threaded_irq()
with extra tab indentation instead of checking error and explicitly
returning 0.

> diff --git a/drivers/input/misc/paj7620.c b/drivers/input/misc/paj7620.c
> new file mode 100644
> index 0000000000000..8738c174bcc19
> --- /dev/null
> +++ b/drivers/input/misc/paj7620.c

[ ... ]

> +static irqreturn_t paj7620_irq_thread(int irq, void *ptr)
> +{
> +	struct paj7620_data *data =3D ptr;
> +	unsigned int g1, g2;
> +	int error;
> +
> +	/* 2. RUNTIME PM: Force awake to read registers */
> +	pm_runtime_get_sync(&data->client->dev);
> +
> +	regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0);
> +	error =3D regmap_read(data->regmap, PAJ7620_REG_GES_RESULT1, &g1);
> +	error |=3D regmap_read(data->regmap, PAJ7620_REG_GES_RESULT2, &g2);

[Severity: High]
Can concurrent register bank switches race across paj7620_irq_thread(),
paj7620_input_open(), paj7620_input_close(), and the runtime PM callbacks?

paj7620_reg_config defines no regmap_range_cfg paging and struct paj7620_da=
ta
has no mutex spanning bank selection and the subsequent register accesses, =
so
each regmap call acquires and releases regmap's internal lock independently:

CPU0                              CPU1
paj7620_irq_thread()
  regmap_write(..., BANK_SEL, 0)
                                  paj7620_input_close()
                                    regmap_multi_reg_write(..., suspend_reg=
s)
                                      /* switches to Bank 1 */
  regmap_read(..., GES_RESULT1)   <-- reads Bank 1 reg 0x43 (0x30)

This emits spurious key events from Bank 1 register 0x43 and leaves the Bank
0 gesture interrupt unacknowledged; similarly, a concurrent bank switch
during paj7620_runtime_suspend() can redirect PAJ7620_REG_AUTO_STANDBY writ=
es
into Bank 0.  Configuring regmap_range_cfg paging for PAJ7620_REG_BANK_SEL =
or
serializing banked sequences with a driver mutex would prevent this.

> +	if (!error && (g1 || g2))
> +		paj7620_report_keys(data, (g2 << 8) | g1);
> +
> +	pm_runtime_mark_last_busy(&data->client->dev);
> +	pm_runtime_put_autosuspend(&data->client->dev);

[Severity: Medium]
Does paj7620_irq_thread() ignore failures from both pm_runtime_get_sync() a=
nd
regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0)?

If runtime resume fails or dev->power.runtime_error is latched, the handler
still issues I2C transfers against an unresumed sensor.  If the Bank 0 write
fails while the sensor is on Bank 1, the subsequent read of 0x43 returns the
Bank 1 value 0x30 programmed by init_gesture_array[], reporting bogus
KEY_ENTER and KEY_BACK events.

Also, pm_runtime_mark_last_busy() here is redundant because
pm_runtime_put_autosuspend() already calls it.

> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Should paj7620_irq_thread() return IRQ_NONE when error is non-zero?

On a level-triggered interrupt line, returning IRQ_HANDLED after I2C read
failures prevents the spurious-IRQ detector in note_interrupt() from
throttling a stuck interrupt.

> +static int paj7620_init(struct paj7620_data *data)
> +{
> +	int state =3D 0, error, i;
> +
> +	/* 1. Wake-up sequence: Read register 0x00 until it returns 0x20 */
> +	for (i =3D 0; i < 10; i++) {
> +		error =3D regmap_read(data->regmap, 0x00, &state);
> +		if (error >=3D 0 && state =3D=3D 0x20)
> +			break;
> +		usleep_range(1000, 2000);
> +	}

[Severity: Low]
Should state be declared as unsigned int instead of int?  regmap_read()
expects unsigned int *val, and dev_err() formats state with 0x%02x.

[Severity: High]
Can paj7620_init() fail with -ENODEV or leave the sensor in sleep mode when
reopening on shared or always-on supplies?

Both paj7620_input_close() (via paj7620_suspend_regs[]) and
paj7620_runtime_suspend() leave PAJ7620_REG_BANK_SEL set to Bank 1.  Without
selecting Bank 0 before polling register 0x00, the wake-up loop reads Bank 1
register 0x00 instead of the Bank 0 part ID and fails with -ENODEV.  In
addition, paj7620_suspend_regs[] sets PAJ7620_REG_SLEEP_BANK0 and
PAJ7620_REG_SLEEP_BANK1 to 0x01, and neither init_register[] nor
init_gesture_array[] clears them back to 0x00.

[ ... ]

> +	error =3D regmap_multi_reg_write(data->regmap, init_gesture_array,
> +				       ARRAY_SIZE(init_gesture_array));
> +	if (error < 0) {
> +		dev_err(&data->client->dev, "Multi-reg write failed (%d)\n", error);
> +		return error;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can an already-latched gesture interrupt wedge edge-triggered IRQ delivery
after paj7620_init()?

init_gesture_array[] unmasks gesture interrupts ({ 0x41, 0xFF }, { 0x42,
0x01 }), but paj7620_init() never reads PAJ7620_REG_GES_RESULT1 and
PAJ7620_REG_GES_RESULT2 to clear stale status.  With IRQ_TYPE_EDGE_FALLING,
an INT line already asserted low on reopen will not generate a new falling
edge.

> +static int paj7620_input_open(struct input_dev *idev)
> +{
> +	int error;
> +	struct paj7620_data *data =3D input_get_drvdata(idev);
> +
> +	error =3D regulator_bulk_enable(ARRAY_SIZE(data->supplies), data->suppl=
ies);
> +	if (error)
> +		return error;
> +
> +	error =3D paj7620_init(data);
> +	if (error) {
> +		regulator_bulk_disable(ARRAY_SIZE(data->supplies), data->supplies);
> +		return error;
> +	}
> +
> +	return 0;
> +}
> +
> +static void paj7620_input_close(struct input_dev *idev)
> +{
> +	struct paj7620_data *data =3D input_get_drvdata(idev);
> +
> +	regmap_multi_reg_write(data->regmap, paj7620_suspend_regs,
> +			       ARRAY_SIZE(paj7620_suspend_regs));
> +
> +	regulator_bulk_disable(ARRAY_SIZE(data->supplies), data->supplies);
> +}

[Severity: High]
Does managing regulator power solely in paj7620_input_open() and
paj7620_input_close() conflict with Runtime PM, system sleep, and unbind?

paj7620_runtime_suspend(), paj7620_runtime_resume(),
pm_runtime_force_suspend(), and __device_release_driver() all issue I2C
writes assuming the chip is powered regardless of open/close state.  Closing
the device within 2000 ms of a gesture IRQ leaves the autosuspend timer
armed, which then fires after regulator_bulk_disable() and latches
dev->power.runtime_error.

Likewise, system suspend while closed invokes paj7620_runtime_suspend() on
an unpowered chip and aborts suspend, whereas system suspend while open
leaves vdd, vbus, and vled powered.  paj7620_input_open() and
paj7620_input_close() also do not synchronize with PM callbacks or update
Runtime PM state, so close can write paj7620_suspend_regs while the chip is
runtime-suspended.

[Severity: High]
Can paj7620_irq_thread() race with paj7620_input_close() and system suspend?

paj7620_input_close() disables the regulators without calling disable_irq()
to stop and synchronize the threaded handler, so an in-flight handler or a
falling edge caused by cutting power can run after power-off:

CPU0                              CPU1
paj7620_input_close()
  regmap_multi_reg_write(...)
  regulator_bulk_disable(...)
                                  paj7620_irq_thread()
                                    pm_runtime_get_sync(...)
                                    regmap_write(...)  <-- unpowered I2C
                                    pm_runtime_put_autosuspend(...)

During system suspend, dpm_suspend() runs pm_runtime_force_suspend() before
dpm_suspend_noirq() calls suspend_device_irqs(), so paj7620_irq_thread() can
also run concurrently with or after pm_runtime_force_suspend(), ignore the
-EACCES from pm_runtime_get_sync(), and issue I2C transfers against a
suspended sensor or adapter.

[ ... ]

> +static int paj7620_runtime_resume(struct device *dev)
> +{
> +	int error;
> +	struct paj7620_data *data =3D dev_get_drvdata(dev);
> +
> +	error =3D regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0x01);
> +	if (error)
> +		return error;
> +
> +	error =3D regmap_write(data->regmap, PAJ7620_REG_AUTO_STANDBY, 0x00);

[Severity: Medium]
Does writing 0x00 to PAJ7620_REG_AUTO_STANDBY clobber the value initialized
in init_register[]?

init_register[] programs Bank 1 register 0x73 to 0x35 and
paj7620_runtime_suspend() overwrites it with 0x30, so writing 0x00 on resume
permanently diverges from the active configuration after the first runtime
suspend/resume cycle instead of restoring 0x35 (or updating only the standby
bits).

[ ... ]

> +static const struct dev_pm_ops paj7620_pm_ops =3D {
> +	SET_RUNTIME_PM_OPS(paj7620_runtime_suspend, paj7620_runtime_resume, NUL=
L)
> +	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resu=
me)
> +};

[Severity: Medium]
Does SET_RUNTIME_PM_OPS() break CONFIG_PM=3Dn builds with -Wunused-function?

When CONFIG_PM is disabled, SET_RUNTIME_PM_OPS() expands to nothing, leaving
paj7620_runtime_suspend() and paj7620_runtime_resume() unreferenced.
paj7620_driver also assigns .pm =3D &paj7620_pm_ops unconditionally instead=
 of
using pm_ptr(&paj7620_pm_ops).  Using DEFINE_RUNTIME_DEV_PM_OPS() (or
RUNTIME_PM_OPS()/SYSTEM_SLEEP_PM_OPS() with pm_sleep_ptr()) together with
pm_ptr(&paj7620_pm_ops) fixes the build and allows dead-code elimination.

[ ... ]

> +	error =3D device_property_read_u32_array(&client->dev, "linux,keycodes",
> +					       data->keymap, ARRAY_SIZE(data->keymap));
> +
> +	if (error) {

[Severity: Low]
Does this silently fall back to the default keymap when linux,keycodes is
present but malformed?

device_property_read_u32_array() returns -EINVAL when the property is
absent, but -ENODATA or -EOVERFLOW when it is empty or has the wrong length.
Only -EINVAL should fall back to defaults, while other errors should fail
probe.

[ ... ]

> +	error =3D input_register_device(data->idev);
> +	if (error)
> +		return error;

[Severity: Medium]
Can calling input_register_device() before Runtime PM and IRQ setup cause
probe races and inverted devres teardown?

Userspace can open the device before Runtime PM and the IRQ handler are
configured.  In addition, because devres unwinds in LIFO order, registering
devm_add_action_or_reset(paj7620_disable_pm) after input_register_device()
disables Runtime PM before devm_input_device_unregister() invokes
paj7620_input_close() on unbind or IRQ-request failure.  Calling
input_register_device() last in probe avoids both issues.

> +	pm_runtime_set_active(&client->dev);
> +	pm_runtime_enable(&client->dev);
> +	pm_runtime_set_autosuspend_delay(&client->dev, 2000);
> +	pm_runtime_use_autosuspend(&client->dev);

[Severity: High]
Does this sequence invoke paj7620_runtime_suspend() on the unpowered chip
during probe?

Because pm_runtime_enable() runs before pm_runtime_set_autosuspend_delay()
with usage_count at 0 and use_autosuspend still false,
pm_runtime_set_autosuspend_delay() -> update_autosuspend() synchronously
calls rpm_idle() -> rpm_suspend() inside paj7620_probe() while regulators
are still disabled.  Even if reordered before pm_runtime_enable(),
__driver_probe_device() calls pm_request_idle() right after probe.  The
resulting I2C error permanently latches dev->power.runtime_error, causing
every later rpm_resume() to fail with -EINVAL.

[ ... ]

> +	return devm_request_threaded_irq(&client->dev, client->irq,
> +									 NULL, paj7620_irq_thread,
> +									 IRQF_ONESHOT, "paj7620",
> +									 data);
> +}

[Severity: High]
Should devm_request_threaded_irq() pass IRQF_NO_AUTOEN here?

The vdd, vbus, and vled regulators are not enabled until
paj7620_input_open(), so auto-enabling the IRQ in probe allows a floating or
asserted interrupt line to trigger paj7620_irq_thread() and
paj7620_runtime_resume() against an unpowered sensor.  Requesting the IRQ
with IRQF_NO_AUTOEN and pairing enable_irq() in paj7620_input_open() with
disable_irq() in paj7620_input_close() keeps it masked while unpowered.

[Severity: Low]
Should paj7620_probe() validate client->irq before requesting it?

When no interrupt is configured, i2c_device_probe() sets client->irq to 0.
request_threaded_irq() does not generically reject IRQ 0 if a descriptor
exists for it (for example on x86), and on platforms where it is unmapped
probe only fails after registering the input device and enabling Runtime PM.
Checking client->irq <=3D 0 early and returning -EINVAL avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-paj7620-v6=
-0-52ecb46c36b4@yahoo.com?part=3D2
