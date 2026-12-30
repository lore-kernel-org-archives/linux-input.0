Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662561;
	b=iYp9PceCVnhjmIzLWjb71M/C8xvrMnIlEdfSo3XTSvXOboSSPFJOex8Gqb8J7Ygh3uFL
	 Ed2sm0KJkhrG5+0E6BFNN1hK+3RMeqEEROhxbS8qGq/xR12LycXd0JKIjwpn+ofsf8U5h
	 /yrPqlLttIOwMSnum/x0tEX6kFV4dJV4HbwgiWgPim5sLH9IQBd+f5AAD1fAhaHru5+7r
	 Kdk0GF1lNFkt/9KFqOTpjKRwwjpenMUUZLJ/hwjwUlkDCbLVVz20PxG+6Wq7b239yTegX
	 uEtvsh474WyYMsglkIgzIIKordEsDtSzRFk13qB2RAdj9HL53p8EzjqQ8MgbB0lV2QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e1JDlMlSIAZXh3QO/jAsXIyuD8YZnxoCpIIWvFy88lQ=;
	b=VrNHFMH5D5RA4tYO/8+3vg30Riq68gJtPDkKD7xMAu4NAGudY0N0zpO5QBZVt5LacD3N
	 xOPmtpG7ZcHRH/PJZBYJFIAqubgJRqCO5BsCyGRT9n7gNtcdoTdKltk1/Pq0xvBBHjDw+
	 Nyt9wCzCc7iHuo5auotOlCoU/IgjpfzHlXOGKIuYyp5HYcxlI/WJOnsIc29zJgjIleKaW
	 i9ckKdWZ2YeznxmRgUslI9lsZReOrJcMxnvpRqaQgbByt0CZ3Hxn8+27gVmeQ298MXb7g
	 WYTHf3bNqc1fn6ag3Gcu88Zz01sTbrcO42nuUIPfy82VyHVFNNQqqX0FLjrH+Co95ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3Aicmkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65893606A31F;
	Wed, 30 Dec 2026 20:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3Aicmkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2FB41F000DA;
	Wed, 30 Dec 2026 20:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662561;
	bh=e1JDlMlSIAZXh3QO/jAsXIyuD8YZnxoCpIIWvFy88lQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I3Aicmkb0enLzCp2eemmU6KbD6nU3up1cJOWYUvqIof2Amwrws4ukUMPn7xmjkwbd
	 Fx5ryBfVXLGdkB8RZk91csSkjdoYg85nKNVN/HzyMeSdCcaESAjUjzLj4RtLKzPC/H
	 rK3Oud3XNKAqPr2eUVRwh6vKNw0jxQXbJmfYycFQaj5n4g+Id8zGAfa8zkVMUaK8vY
	 DTZlDa5i6fglmDjAdzaYzrSGHOLwW+w3ApC+8F9tlxUFyO+TZScq3Q/CtIliqgLf5K
	 zMQOk/5CL0tgv8x8dZGD3xm/75HwUjR111lAK2gjUw3imGS5Rftf31GPx6Vskow/qB
	 B+ZAXjnqIfDaQ==
Message-ID: <sashiko-outbox-293294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/2] input: misc: Add PixArt PAJ7620 gesture sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harpreet Saini" <sainiharpreet29@yahoo.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261230-paj7620-v8-2-49d10781b37f@yahoo.com>
References: <20261230-paj7620-v8-0-49d10781b37f@yahoo.com>
 <20261230-paj7620-v8-2-49d10781b37f@yahoo.com>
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
Date: Wed, 30 Dec 2026 20:29:20 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] input: paj7620_report_keys() scrambles directional gesture
  keymap mapping
- [Medium] input: paj7620: unbalanced IRQ and regulator disable after
  failed resume
- [Medium] input: paj7620: wake-up NACK aborts poll and skips sleep
  clear
- [Medium] input: paj7620: wrong suspend registers leave sensor active
  on power off
- [Low] input: paj7620: missing sleep sequence in probe and power-on
  error path
- [Low] input: paj7620: unchecked regmap_read() clearing latched gesture
  flags
- [Low] input: paj7620: data race on keymap between IRQ and
  input_set_keycode()
--

commit d18e770c376777d333e6541e71efe7e629d54c57
Author: Harpreet Saini <sainiharpreet29@yahoo.com>

input: misc: Add PixArt PAJ7620 gesture sensor driver

This commit adds an I2C input driver for the PixArt PAJ7620 gesture
sensor, reporting 9 hand gestures as key events with power management
support.

> diff --git a/drivers/input/misc/paj7620.c b/drivers/input/misc/paj7620.c
> new file mode 100644
> index 0000000000000..d11e6c034b758
> --- /dev/null
> +++ b/drivers/input/misc/paj7620.c

[ ... ]

> +static const struct reg_sequence paj7620_suspend_regs[] =3D {
> +	{ PAJ7620_REG_BANK_SEL, 0x00 },
> +	{ PAJ7620_REG_SLEEP_BANK0, 0x01 },
> +	{ PAJ7620_REG_BANK_SEL, 0x01 },
> +	{ PAJ7620_REG_SLEEP_BANK1, 0x01 },
> +};

[Severity: Medium]
Do these register writes actually put the PAJ7620 into suspend mode?

In the PAJ7620 register map, Bank 0 0x65 and Bank 1 0x05 are not
suspend-enable registers.  Suspending the sensor requires clearing Bank 1
0x72 (enabled by init_register[]), masking gesture interrupts in Bank 0
0x41 and 0x42, and writing 0x01 to Bank 0 0x03.

On boards with always-on or shared regulators, the IR LED and gesture
engine will stay active and keep asserting the interrupt line while the
input device is closed or the system is suspended.

> +
> +static void paj7620_report_keys(struct paj7620_data *data, unsigned int =
gesture)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < PAJ_MAX_GESTURES; i++) {
> +		if (gesture & BIT(i)) {
> +			unsigned int key =3D data->keymap[i];
> +
> +			input_report_key(data->idev, key, 1);
> +			input_sync(data->idev);
> +			input_report_key(data->idev, key, 0);
> +			input_sync(data->idev);
> +		}
> +	}
> +}

[Severity: High]
Does indexing data->keymap[] directly by BIT(i) scramble the four
directional gestures?

In PAJ7620_REG_GES_RESULT1 (0x43), bits 0 through 3 represent Right, Left,
Up, and Down, whereas paj7620_default_keymap[] and the linux,keycodes DT
binding order indices 0 through 3 as Up, Down, Left, and Right.  As a
result, Right reports KEY_UP, Left reports KEY_DOWN, Up reports KEY_LEFT,
and Down reports KEY_RIGHT.

Mapping the hardware flag bits through an explicit lookup table would
align the reported events with the DT binding.

[Severity: Low]
Can reading data->keymap[i] here race with EVIOCSKEYCODE?

paj7620_probe() exposes data->keymap as data->idev->keycode, so userspace
can update entries concurrently under dev->event_lock:

CPU0 (ioctl)                      CPU1 (IRQ thread)
evdev_do_ioctl(EVIOCSKEYCODE)
  input_set_keycode()
    lock(&dev->event_lock)
    input_default_setkeycode()
      k[index] =3D ke->keycode;
                                  paj7620_irq_thread()
                                    paj7620_report_keys()
                                      key =3D data->keymap[i]; <-- data race

struct input_dev documents that keymap accesses after registration must
hold event_lock.  Taking data->idev->event_lock with
scoped_guard(spinlock_irqsave, ...) just to read key before calling
input_report_key() would close the data race without recursive locking.

[ ... ]

> +	/* Select Bank 0 and clear sleep registers in case supplies stayed on */
> +	error =3D regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0x01);
> +	if (!error)
> +		regmap_write(data->regmap, PAJ7620_REG_SLEEP_BANK1, 0x00);
> +
> +	error =3D regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0x00);
> +	if (error)
> +		return error;
> +
> +	regmap_write(data->regmap, PAJ7620_REG_SLEEP_BANK0, 0x00);
> +
> +	error =3D regmap_read_poll_timeout(data->regmap, PAJ7620_REG_PART_ID_L,
> +					 id_l, id_l =3D=3D (PAJ7620_PART_ID & 0xff),
> +					 1000, 15000);

[Severity: Medium]
Will an I2C NACK during sensor wake-up abort polling immediately instead
of waiting for the 15 ms window?

regmap_read_poll_timeout() uses "__ret || (cond)" as its exit condition,
so any non-zero error from regmap_read() (such as a NACK while the sensor
wakes) exits on the first attempt without sleeping or retrying, causing
probe, open, or resume to fail.

In addition, if the first PAJ7620_REG_BANK_SEL write is NACKed, clearing
PAJ7620_REG_SLEEP_BANK1 is skipped and the next write fails immediately
with no wake-up delay.  The return values of both sleep-register writes
are also discarded, so I2C errors clearing them go unnoticed.

[ ... ]

> +	/* Clear any stale latched gesture flags so edge-triggered IRQs fire */
> +	regmap_read(data->regmap, PAJ7620_REG_GES_RESULT1, &dummy);
> +	regmap_read(data->regmap, PAJ7620_REG_GES_RESULT2, &dummy);
> +
> +	return 0;

[Severity: Low]
Should these regmap_read() return values be checked?

If either read fails, stale latched gesture flags remain uncleared while
paj7620_power_on() still returns 0 and the caller enables the IRQ, which
can prevent edge-triggered interrupts from firing on later gestures.

[ ... ]

> +static int paj7620_resume(struct device *dev)
> +{
> +	struct paj7620_data *data =3D dev_get_drvdata(dev);
> +	struct input_dev *idev =3D data->idev;
> +	int error;
> +
> +	guard(mutex)(&idev->mutex);
> +
> +	if (input_device_enabled(idev)) {
> +		error =3D paj7620_power_on(data);
> +		if (error)
> +			return error;
> +
> +		enable_irq(data->client->irq);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can a failed paj7620_resume() lead to unbalanced regulator and IRQ
disables?

paj7620_suspend() has already disabled the IRQ and regulators.  If
paj7620_power_on() fails here, device_resume() only logs the error and
leaves the input device bound and open with input_device_enabled(idev)
still true.

A later paj7620_input_close() or paj7620_suspend() then calls
disable_irq() and paj7620_power_off() a second time, triggering
unbalanced disable WARN splats in _regulator_disable(), writing I2C
registers to an unpowered sensor, and bumping the IRQ disable depth so
future opens leave the IRQ masked.  Tracking whether the sensor is
currently active in struct paj7620_data under idev->mutex would avoid the
double disable.

[ ... ]

> +	/* Power on briefly to verify the 16-bit part ID, then power down */
> +	error =3D regulator_bulk_enable(ARRAY_SIZE(data->supplies), data->suppl=
ies);
> +	if (error)
> +		return dev_err_probe(&client->dev, error, "Failed to enable regulators=
\n");
> +
> +	error =3D paj7620_wake_and_check_id(data);
> +	regulator_bulk_disable(ARRAY_SIZE(data->supplies), data->supplies);
> +	if (error)
> +		return dev_err_probe(&client->dev, error, "Failed to detect sensor\n");

[Severity: Low]
Does calling regulator_bulk_disable() directly here leave the sensor
awake after probe on boards with always-on or shared supplies?

paj7620_wake_and_check_id() has just woken the sensor, so calling
paj7620_power_off() on success would put it back to sleep before
disabling the regulators.  The err_disable_regulators path in
paj7620_power_on() has the same gap when a register-sequence write fails
after wake-up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-paj7620-v8=
-0-49d10781b37f@yahoo.com?part=3D2
