Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258836;
	b=K2lR6T2F4MVC7syqcaPfzRbBWPZNCrHmBmZDtU3bipU8U0ZQOCvBX4lvFnxsD8FD2sur
	 gGfaqDDwb8139npmR6fnrZCYRYjRbjdiZxFduaF4LjJE2sKNSl7OdEB0WWSbHvZPLvEut
	 7zxXnjknlrhwfSrw4ULNhRunx7lWRi2MYILejxaclhDYzKxWCRCLHBeGud2LM807L2uQD
	 8o9OnplXTtQt05fjeHT+zraRO3idUx7dFnGUAUUN4k8JpZTaqiEnehgFbKSAgM2iTygyO
	 JMsJRDN8byMrxrf9k8End4L4wab+7UQRbN4+qQ0kBeQ7y4npGSSl4fHn03Ip9q9BT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yZBbED9OR3QFR2fN77KyqCnQb1cd2QoyQHci8gYM49k=;
	b=5RBStMKkqi/hxSKYt0XXe87ndQA6ZFZVbQCdc2QrvBGHfmQF6kmzYjyKYPx9ENzEHiNF
	 /YDvygsqZPOc29N51JsSjSZBut+B+CBIS6RHziURnuGGNnv3K2WVU/iXSStB4KVM08vpy
	 9oJQ9yzaprU10yDOaEY5VkaUIffqn6YBMav3NcreD1cS16XTdNjuQPzDMhnJxw9m0vB5l
	 UuA67m1uR9Pc/yAfBEnp5GWB+fVFX+EMdD/IxRItuwPPi70nIELiSKQ1HP/3iBH6IG94Q
	 AgfRCP38MnP6hFWeF4FCYvKJJC1pIxnFgeoq6g73QGAqlUbvY2dkjUZOxTIEKwRt+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZCDlsf6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B91606A31D;
	Mon, 14 Dec 2026 14:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZCDlsf6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50D771F00936;
	Mon, 14 Dec 2026 14:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258835;
	bh=yZBbED9OR3QFR2fN77KyqCnQb1cd2QoyQHci8gYM49k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BZCDlsf6f45KXziScCDPLtEtW+qJ19gWW2p3YAiCB74TmZyZi8ZXw0ruMnKpCIwY8
	 nR6CjDkpROtONy32D6Kb9piEj3GN7FgOX47iDiDaJvgkluyFtmtw/c0dYTl/XpYjqc
	 tYyY+U/PA7ZpAuePjPwi4rApJ/nh8C0RdqFsUxK7ytEGumdzhaKIIT0rchqDAsCg+Z
	 Vm3BuNG+xm/ytBN44tzaa+uboPtHWldUjzuekKrbcaiGLwUUy9OvqZevr1dyFM4Rrz
	 L5xQK12ZUcRgoRhIx77ab5xLM3kIim+RFzkTzkMco9t+97TFCylNn/3p5si9+I8AZi
	 tNeCzGcBCAZYA==
Message-ID: <sashiko-outbox-268703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gergo Koteles" <soyer@irl.hu>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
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
Date: Mon, 14 Dec 2026 14:33:54 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] Input: aw86224: use-after-free of haptics in play_work on
  device unbind
- [Medium] Input: aw86224: REGCACHE_MAPLE omits volatile regs and elides
  RAM mode write
- [Medium] Input: aw86224: aw86224_resume() omits hardware and SRAM
  re-init on restore
- [Medium] Input: aw86224: race between aw86224_close() and play_work on
  haptics->running
- [Medium] Input: aw86224: aw86224_suspend() does not disable
  client->irq
- [Medium] Input: aw86224: aw86224_irq() returns IRQ_HANDLED on empty
  status and floods
- [Low] Input: aw86224: aw86224_suspend() ignores aw86224_stop() errors
- [Low] Input: aw86224: data race and TOCTOU on haptics->level in
  play_work
--

commit d2ca28451efe604589a767f1151445e0e97723ea
Author: Gergo Koteles <soyer@irl.hu>

Input: aw86224 - add driver for Awinic AW86224

This commit adds an I2C input force-feedback driver for the Awinic AW86224
LRA haptic controller using RAM playback mode.

> diff --git a/drivers/input/misc/aw86224.c b/drivers/input/misc/aw86224.c
> new file mode 100644
> index 0000000000000..a98775ab1899f
> --- /dev/null
> +++ b/drivers/input/misc/aw86224.c

[ ... ]

> +static const struct regmap_range aw86224_volatile_registers[] =3D {
> +	regmap_reg_range(AW86224_SYSINT_REG, AW86224_SYSINT_REG),
> +	regmap_reg_range(AW86224_GLBRD5_REG, AW86224_GLBRD5_REG),
> +	regmap_reg_range(AW86224_RAMDATA_REG, AW86224_RAMDATA_REG),
> +};
> +
> +static const struct regmap_access_table aw86224_volatile_table =3D {
> +	.yes_ranges =3D aw86224_volatile_registers,
> +	.n_yes_ranges =3D ARRAY_SIZE(aw86224_volatile_registers),
> +};
> +
> +static const struct reg_default aw86224_regmap_defs[] =3D {
> +	{ AW86224_PLAYCFG2_REG,		0x80 },
> +	{ AW86224_PLAYCFG3_REG,		0x04 },
> +	{ AW86224_PLAYCFG4_REG,		0x00 },
> +	{ AW86224_WAVCFG9_REG,		0x00 },
> +	{ AW86224_RAMADDRH_REG,		0x00 },
> +	{ AW86224_RAMADDRL_REG,		0x00 },
> +	{ AW86224_SYSCTRL1_REG,		0x04 },
> +	{ AW86224_SYSCTRL2_REG,		0x28 },
> +	{ AW86224_SYSCTRL7_REG,		0x14 },
> +};
> +
> +static const struct regmap_config aw86224_regmap_config =3D {
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.max_register =3D 0x80,
> +	.cache_type =3D REGCACHE_MAPLE,
> +	.reg_defaults =3D aw86224_regmap_defs,
> +	.num_reg_defaults =3D ARRAY_SIZE(aw86224_regmap_defs),
> +	.volatile_table =3D &aw86224_volatile_table,
> +};

[Severity: Medium]
Does pre-populating AW86224_PLAYCFG3_REG with 0x04 in aw86224_regmap_defs
cause aw86224_play_mode(AW86224_RAM_MODE) to skip writing PLAYCFG3 in
hardware?

Because bits 1:0 of 0x04 are already AW86224_PLAYCFG3_PLAY_MODE_RAM (0),
regmap_update_bits() reads 0x04 from REGCACHE_MAPLE, computes tmp =3D=3D or=
ig,
and elides the I2C write completely without ever reading or updating the
chip register.

In addition, self-clearing reset/trigger registers (AW86224_RSTCFG_REG and
AW86224_PLAYCFG4_REG) and auto-incrementing SRAM pointer registers
(AW86224_RAMADDRH_REG and AW86224_RAMADDRL_REG) are missing from
aw86224_volatile_registers, so REGCACHE_MAPLE retains stale values such as
AW86224_RSTCFG_SOFTRST (0xaa) and stale GO/STOP or SRAM address values.

Finally, because _regmap_write() updates the cache before the bus transfer,
a transient I2C write error in aw86224_play_mode(AW86224_STANDBY_MODE)
leaves AW86224_SYSCTRL2_STANDBY set in cache, causing later non-forced
regmap_set_bits() calls to skip asserting standby in hardware.

[ ... ]

> +static int aw86224_haptics_play(struct input_dev *dev, void *data, struc=
t ff_effect *effect)
> +{
> +	struct aw86224_data *haptics =3D input_get_drvdata(dev);
> +	int level;
> +
> +	level =3D effect->u.rumble.strong_magnitude;
> +	if (!level)
> +		level =3D effect->u.rumble.weak_magnitude;
> +
> +	haptics->level =3D level;
> +
> +	schedule_work(&haptics->play_work);
> +
> +	return 0;
> +}
> +
> +static int aw86224_update_gain(struct aw86224_data *haptics)
> +{
> +	return regmap_write(haptics->regmap,
> +			    AW86224_PLAYCFG2_REG,
> +			    haptics->level * AW86224_PLAYCFG2_GAIN_MAX / USHRT_MAX);
> +}

[ ... ]

> +static void aw86224_close(struct input_dev *input)
> +{
> +	struct aw86224_data *haptics =3D input_get_drvdata(input);
> +	struct device *dev =3D &haptics->client->dev;
> +	int err;
> +
> +	cancel_work_sync(&haptics->play_work);
> +
> +	err =3D aw86224_stop(haptics);
> +	if (err)
> +		dev_err(dev, "Failed to close the Driver: %d\n", err);
> +}

[Severity: Medium]
Can aw86224_close() race with aw86224_haptics_play_work() on
haptics->running and the play/stop register sequences?

input_inhibit_device() calls dev->close() while dev->users is still
non-zero and without stopping ml->timer, and ml_effect_timer() invokes
aw86224_haptics_play() under dev->event_lock rather than dev->mutex:

CPU0                              CPU1 (<softirq> / kworker)
input_inhibit_device()
  aw86224_close()
    cancel_work_sync(&play_work)
                                  ml_effect_timer()
                                    aw86224_haptics_play()
                                      schedule_work(&play_work)
    aw86224_stop()
      regmap_write(..., STOP)     aw86224_haptics_play_work()
      aw86224_wait_enter_standby()  aw86224_play_sine()
                                      regmap_write(..., GO)
      haptics->running =3D false        haptics->running =3D true  <-- race

Because regmap->mutex only serializes individual transfers, the two
multi-register sequences interleave, which can make
aw86224_wait_enter_standby() time out or leave the actuator vibrating
after aw86224_close() returns.

> +static void aw86224_haptics_play_work(struct work_struct *work)
> +{
> +	struct aw86224_data *haptics =3D
> +		container_of(work, struct aw86224_data, play_work);
> +	struct device *dev =3D &haptics->client->dev;
> +	int err;
> +
> +	if (haptics->level)
> +		if (!haptics->running)
> +			err =3D aw86224_play_sine(haptics);
> +		else
> +			err =3D aw86224_update_gain(haptics);
> +	else
> +		err =3D aw86224_stop(haptics);
> +
> +	if (err)
> +		dev_err(dev, "Failed to execute work command: %d\n", err);
> +}

[Severity: Low]
Is there a data race and TOCTOU on haptics->level between
aw86224_haptics_play() and aw86224_haptics_play_work()?

aw86224_haptics_play() writes haptics->level under input_dev->event_lock,
while aw86224_haptics_play_work() and aw86224_update_gain() perform plain
unlocked reads.  If a concurrent stop sets haptics->level to 0 during the
sleeping I2C transfers in aw86224_play_sine(), aw86224_update_gain() writes
zero gain and aw86224_play_sine() still triggers AW86224_PLAYCFG4_GO.

Snapshotting haptics->level once into a local u16 at the start of
aw86224_haptics_play_work() (using READ_ONCE()/WRITE_ONCE() or under
input_dev->event_lock) and passing it to aw86224_play_sine() and
aw86224_update_gain() avoids both issues.

[ ... ]

> +static irqreturn_t aw86224_irq(int irq, void *data)
> +{
> +	struct aw86224_data *haptics =3D data;
> +	struct device *dev =3D &haptics->client->dev;
> +	unsigned int reg_val;
> +	int err;
> +
> +	err =3D regmap_read(haptics->regmap, AW86224_SYSINT_REG, &reg_val);
> +	if (err) {
> +		dev_err(dev, "Failed to read SYSINT register: %d\n", err);
> +		return IRQ_NONE;
> +	}
> +
> +	if (reg_val & AW86224_SYSINT_UVLI)
> +		dev_err(dev, "Received an Under Voltage Lock Out interrupt\n");
> +	if (reg_val & AW86224_SYSINT_OCDI)
> +		dev_err(dev, "Received an Over Current interrupt\n");
> +	if (reg_val & AW86224_SYSINT_OTI)
> +		dev_err(dev, "Received an Over Temperature interrupt\n");
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Should aw86224_irq() return IRQ_NONE when no interrupt status bits are set
in reg_val?

Returning IRQ_HANDLED unconditionally advances desc->threads_handled in
note_interrupt(), defeating the spurious-IRQ detector if the interrupt line
gets stuck.  In addition, using dev_err_ratelimited() instead of dev_err()
here avoids flooding dmesg and stalling consoles during repeated faults or
I2C errors.

[ ... ]

> +	INIT_WORK(&haptics->play_work, aw86224_haptics_play_work);

[Severity: High]
Can unbinding the device cause a use-after-free of haptics and
haptics->regmap in aw86224_haptics_play_work()?

If userspace has an active FF effect on an inhibited input device when the
driver is unbound, evdev_cleanup() schedules play_work via
input_flush_device() and then skips aw86224_close() because dev->inhibited
is true:

CPU0                                CPU1 (kworker)
devm_input_device_unregister()
  __input_unregister_device()
    evdev_cleanup()
      input_flush_device()
        aw86224_haptics_play()
          schedule_work(&play_work)
      input_close_device()
        /* skips aw86224_close() */
devm_regmap_release()
devm_kfree(haptics)
                                    aw86224_haptics_play_work()
                                      haptics->regmap  <-- use-after-free

Initializing play_work with devm_work_autocancel() before
input_register_device() cancels it in devres LIFO order right after
__input_unregister_device() shuts down ml->timer and before regmap and
haptics are freed.

[ ... ]

> +static int aw86224_suspend(struct device *dev)
> +{
> +	struct aw86224_data *haptics =3D dev_get_drvdata(dev);
> +
> +	if (haptics->suspend)
> +		return 0;
> +
> +	disable_work_sync(&haptics->play_work);
> +	aw86224_stop(haptics);

[Severity: Low]
Should aw86224_suspend() check the return value of aw86224_stop()?

If stopping playback fails during suspend, the error is silently dropped
(and a fallback aw86224_play_mode() failure is not logged), haptics->running
stays true, and the actuator can keep vibrating into suspend.  If
aw86224_suspend() propagates the error, it will also need to call
enable_work(&haptics->play_work) on the error path.

Separately, haptics->suspend appears redundant because
DEFINE_SIMPLE_DEV_PM_OPS pairs suspend and resume and nothing else checks
it.

> +	haptics->suspend =3D true;
> +
> +	return 0;
> +}

[Severity: Medium]
Should aw86224_suspend() disable client->irq (and aw86224_resume()
re-enable it)?

Child .suspend() callbacks run before the parent I2C adapter's .suspend(),
whereas suspend_device_irqs() runs later in dpm_suspend_noirq().  On
adapters that call i2c_mark_adapter_suspended() in .suspend(), an interrupt
arriving in that window runs aw86224_irq() -> regmap_read() and triggers
dev_WARN("Transfer while suspended") and -ESHUTDOWN in
__i2c_check_suspended().

> +static int aw86224_resume(struct device *dev)
> +{
> +	struct aw86224_data *haptics =3D dev_get_drvdata(dev);
> +
> +	if (!haptics->suspend)
> +		return 0;
> +
> +	haptics->suspend =3D false;
> +	enable_work(&haptics->play_work);
> +
> +	return 0;
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(aw86224_pm_ops,
> +				aw86224_suspend,
> +				aw86224_resume);

[Severity: Medium]
Does aw86224_resume() need to re-initialize the chip registers, reload the
SRAM waveform, and resync the regmap cache on restore?

DEFINE_SIMPLE_DEV_PM_OPS wires .restore to aw86224_resume().  After
hibernation or any power-gated suspend, volatile chip SRAM loses the
uploaded waveform and hardware registers reset to power-on defaults (losing
AW86224_SYSINTM_REG and AW86224_SYSCTRL7_GAIN_BYPASS), while REGCACHE_MAPLE
retains pre-suspend values so later regmap_update_bits() calls such as
AW86224_WAVCFG9_REG are skipped and playback reads uninitialized SRAM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797256849.gi=
t.soyer@irl.hu?part=3D2
