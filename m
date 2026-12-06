Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600060;
	b=uA3jfeKjV2xZfsea4TRU9PAfZ1mV5ERU4IJxdLuzFp3TVHpqysKEOBVb7qZtJzejYRG2
	 SwBJtNiKzGDGXv8p2e3+cNT8AQbSeKhA6JZ38PtPm8Cr8hHwLPhI3qZKvFK36RBEKu6P8
	 AOnKy9+TR5UNTAziggUE0oMWM1Xy7N39SIkGAAf6vTm7/PtYOwWsomlQdBU3KXGbyeGCj
	 URUouBJiZOvD9m0q3m8rIEXUvZ4NxRXYaHdqWEvvye8znvnnruZNa70YzBm8Wl0hgF1qP
	 SV+pcF7AHCijudip+oPEEaezHCfswOEsbhtpZ5IIbPvh+cmcTGNRxkEXwGO/uiTXjwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VsxxmknIKDMH1krO5Zqargb27AfSOAER02bXq/dasWQ=;
	b=UnGrTV9obanyDEyafAQNDkXjIQf+tNw0WfjAAQuwDuITXMJDN0hlLi51aXbQ43aS2fhQ
	 oiH7VGbHZWubkZGNeG3HOV7g5baJozAbAZX3gnUv/PSMNzKPmbxmHQdKXwPJj90uj72ud
	 mGWdcPXJ9OWIwiedbLAEcDgumiMCVt6SJT1LhoXhI2EMRN82oRm4Wdnv+hq2bUMC3KKpA
	 IlpDhHZL+hphuM3QcDYLnbnJ2YPFmVFvMTnh+3jCik36iV4p1pnrNv1DNLWTbQ00tAAGk
	 5UdWnyqUzagO3YlApyNSxwGdbNQ3bvHw6Xl+VCuzhbQtJMFD76OQfEohAtQ72MSJqdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My6OJfG6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB1F606A31F;
	Sun,  6 Dec 2026 23:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My6OJfG6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE831F0093B;
	Sun,  6 Dec 2026 23:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796600059;
	bh=VsxxmknIKDMH1krO5Zqargb27AfSOAER02bXq/dasWQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=My6OJfG6PmTlLaVKIShU5/+PkhcfjKyXlDXE2N46pJgdduax2jCB0puX3VrcwU8Gx
	 cXgEn5/YeC/WEp9Z4E7l45Emg+AV8+pHx+jtdBAulwHxJL3thc8LVmeurDCpFOJ1qw
	 zYHWVh1oEUW/YbGCPplC/GEF2t+rB4617INDenawKrcRYppXyYHAiWM50+Gfvs1mWJ
	 8VuiFuuZ5lM7oJdZaAm3awycD0PfrjcWLolAA0P9IM0GamurcMrbyaEUi+YCZ8LBPz
	 3zLlQ9NdERzwhwLuNx9Fzvz9bXQVh6TnSY0y5CAxUXPRLB4UdYp+GRUgp8glqdVEfm
	 dmhIMcQhUeVpg==
Message-ID: <sashiko-outbox-253047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/10] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 / PM660 haptics driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
 <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:34:19 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] input: pmi8998_haptics_init() leaves pre-enabled hardware
  running
- [Medium] input: pmi8998_haptics_stop_locked() leaves hw_enabled set on
  disable error
- [Medium] Input: pmi8998_haptics_close() cancels works without
  disabling them
- [Medium] Input: qcom-pmi8998-haptics: clear SC fault latch before
  stopping playback
- [Low] input: pmi8998_haptics_update_rate() uses strict bounds
  rejecting valid rates
- [Low] input: pmi8998_haptics_auto_res_work() ignores perm_disable on
  fault
--

commit 778736676fc0fd14e75c5a38a45b0469ebbcf379
Author: David Heidelberg <david@ixit.cz>

Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver

This commit adds a force-feedback haptics driver for the Qualcomm PMI8998
and PM660 PMICs using input_ff_create_memless(), supporting LRA and ERM
actuators, auto-resonance tracking, active braking, and short-circuit fault
handling.

> diff --git a/drivers/input/misc/qcom-pmi8998-haptics.c b/drivers/input/mi=
sc/qcom-pmi8998-haptics.c
> new file mode 100644
> index 0000000000000..2fe8a45212baf
> --- /dev/null
> +++ b/drivers/input/misc/qcom-pmi8998-haptics.c

[ ... ]

> +	if (rate <=3D haptics->rate_min_limit ||
> +	    rate >=3D haptics->rate_max_limit) {
> +		dev_dbg(haptics->dev,
> +			"Measured drive period 0x%x out of range [0x%x, 0x%x], disabling auto=
 resonance\n",
> +			rate, haptics->rate_min_limit, haptics->rate_max_limit);
> +		pmi8998_haptics_disable_auto_res(haptics);
> +		return;
> +	}

[Severity: Low]
Should this bounds check use < and > instead of <=3D and >=3D?

pmi8998_haptics_init() computes rate_max_limit with truncating integer
division, so whenever play_rate * rate_var_pct_max < 100 (for example,
qcom,lra-period-us =3D 400 with 1% variation), rate_max_limit equals
play_rate.  With >=3D, even a measured period equal to the nominal
play_rate is rejected and disables auto-resonance.

Checking !rate || rate < haptics->rate_min_limit || rate >
haptics->rate_max_limit matches the closed interval in the debug message
while still rejecting a zero reading if rate_min_limit truncates to 0.

[ ... ]

> +static void pmi8998_haptics_auto_res_work(struct work_struct *work)
> +{
> +	struct pmi8998_haptics *haptics =3D container_of(to_delayed_work(work),
> +						       struct pmi8998_haptics,
> +						       auto_res_work);
> +	unsigned long delay =3D msecs_to_jiffies(HAP_AUTO_RES_POLL_MS);
> +
> +	guard(mutex)(&haptics->play_lock);
> +
> +	if (!haptics->hw_enabled || time_before(jiffies, haptics->auto_res_read=
y))
> +		return;
> +
> +	if (!haptics->auto_res_enabled) {
> +		if (pmi8998_haptics_set_auto_res(haptics, true))
> +			return;

[Severity: Low]
Can pmi8998_haptics_auto_res_work() re-enable auto-resonance after a
permanent short-circuit shutdown?

When sc_count reaches SC_MAX_COUNT, pmi8998_haptics_sc_irq_handler() sets
perm_disable =3D true and hw_enabled =3D true before calling
pmi8998_haptics_stop_locked().  If an auto_res_work instance is already
waiting on play_lock and the HAP_EN_CTL_REG write in stop_locked() fails,
hw_enabled stays true.

Because this check omits haptics->perm_disable, the waiting worker then
re-enables auto-resonance and on PMI8998 reschedules itself every 20 ms
indefinitely.  Returning early when haptics->perm_disable is set avoids
this.

[ ... ]

> +static int pmi8998_haptics_init(struct pmi8998_haptics *haptics)
> +{
> +	u16 play_rate;
> +	int err;
> +
> +	err =3D regmap_update_bits(haptics->regmap, haptics->base + HAP_CFG1_RE=
G,
> +				 HAP_ACT_TYPE_MASK, haptics->act_type);

[Severity: Medium]
Does pmi8998_haptics_init() leave the actuator running if the hardware
was already enabled before probe?

Because the PMIC haptics block drives the actuator autonomously, a
bootloader vibration pulse or a crash before kexec can leave HAP_PLAY_REG
and HAP_EN_CTL_REG enabled.  pmi8998_haptics_init() then reconfigures the
actuator mode, drive period, and full vmax_limit while the H-bridge is
still active.

Worse, haptics->hw_enabled starts as false, so
pmi8998_haptics_stop_locked() returns early without clearing the hardware
registers.  Close, suspend, shutdown, and zero-magnitude playback will not
silence the motor until userspace starts and stops a new effect.  Clearing
HAP_PLAY_REG and HAP_EN_CTL_REG at the start of init would synchronize
software and hardware state.

[ ... ]

> +	err =3D regmap_write(haptics->regmap, haptics->base + HAP_PLAY_REG, 0);

[ ... ]

> +	/*
> +	 * Disable the module even when stopping playback failed so the
> +	 * actuator is not left running.
> +	 */
> +	err =3D regmap_write(haptics->regmap, haptics->base + HAP_EN_CTL_REG, 0=
);
> +	if (err) {
> +		dev_err(haptics->dev, "Failed to disable module: %d\n", err);
> +		if (!final_err)
> +			final_err =3D err;
> +	} else {
> +		haptics->hw_enabled =3D false;
> +	}

[Severity: Medium]
Can a transient failure writing HAP_EN_CTL_REG leave playback stuck off?

At this point HAP_PLAY_REG has already been cleared to 0, stopping
playback in hardware, but haptics->hw_enabled stays true if disabling
HAP_EN_CTL_REG fails.

On the next non-zero request, pmi8998_haptics_work() sees
haptics->hw_enabled as true and only updates HAP_VMAX_CFG_REG instead of
calling pmi8998_haptics_start_locked(), so HAP_PLAY_BIT is never set and
the actuator stays silent until a later stop succeeds.  Tracking active
playback separately from module enable avoids conflating the two states.

[ ... ]

> +	err =3D regmap_write(haptics->regmap, haptics->base + HAP_SC_CLR_REG,
> +			   SC_CLR_BIT);
> +	if (err)
> +		dev_err(haptics->dev, "Failed to clear short-circuit flag: %d\n",
> +			err);
> +
> +	if (haptics->sc_count >=3D SC_MAX_COUNT) {
> +		dev_crit(haptics->dev,
> +			 "Short circuit persists, disabling haptics\n");
> +		haptics->perm_disable =3D true;
> +		haptics->auto_res_enabled =3D false;
> +		haptics->hw_enabled =3D true;
> +		err =3D pmi8998_haptics_stop_locked(haptics);
> +		if (err)
> +			dev_err(haptics->dev, "Failed to disable haptics: %d\n",
> +				err);
> +	}

[Severity: Medium]
Does writing HAP_SC_CLR_REG before pmi8998_haptics_stop_locked() re-enable
drive into a persistent short circuit?

Clearing SC_CLR_BIT releases the hardware short-circuit latch while
HAP_EN_CTL_REG and HAP_PLAY_REG are still set.  When sc_count reaches
SC_MAX_COUNT, this allows the H-bridge to drive into the short across the
dev_crit() call and the subsequent SPMI writes, or indefinitely if
stop_locked() fails because perm_disable then suppresses further IRQ
handling.

Since the SPMI interrupt is acknowledged independently of HAP_SC_CLR_REG,
stopping playback and disabling the module before clearing SC_CLR_BIT on a
persistent fault avoids re-energizing the shorted output.

[ ... ]

> +static void pmi8998_haptics_stop(struct pmi8998_haptics *haptics)
> +{
> +	cancel_work_sync(&haptics->work);
> +	cancel_delayed_work_sync(&haptics->auto_res_work);
> +
> +	guard(mutex)(&haptics->play_lock);
> +	pmi8998_haptics_stop_locked(haptics);
> +}
> +
> +static void pmi8998_haptics_close(struct input_dev *dev)
> +{
> +	struct pmi8998_haptics *haptics =3D input_get_drvdata(dev);
> +
> +	pmi8998_haptics_stop(haptics);
> +}

[Severity: Medium]
Can playback restart while the input device is inhibited?

When userspace inhibits an open input device via sysfs,
input_inhibit_device() calls dev->close() without flushing FF effects or
stopping the ff-memless timer.  Because pmi8998_haptics_stop() only
cancels the works without disabling them, an active effect with a replay
delay, envelope, or repeat count can reschedule haptics->work:

CPU0                              CPU1
input_inhibit_device()
  pmi8998_haptics_close()
    pmi8998_haptics_stop()
      cancel_work_sync(&work)
      pmi8998_haptics_stop_locked()
                                  <softirq>
                                  ml_effect_timer()
                                    ml_play_effects()
                                      pmi8998_haptics_play_effect()
                                        schedule_work(&work)
                                  pmi8998_haptics_work()
                                    pmi8998_haptics_start_locked()
                                      <-- playback restarts while inhibited

This turns the actuator and 20 ms auto-resonance polling back on while the
device is inhibited.  Disabling both works during probe and in
pmi8998_haptics_close(), and re-enabling them in an input_dev->open()
callback, matches the suspend/resume handling and prevents playback while
closed or inhibited.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-pmi89=
98-haptics-v9-0-96f5d7ab4ee9@ixit.cz?part=3D3
