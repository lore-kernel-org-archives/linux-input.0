Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746140;
	b=WsMwgHlNl4IE/LF136boTg2y/PHiB1CXp7tO9gsfdybP/KAbQ5w89CxSew//UdHgvvAL
	 zlb5mkIkZtYaNYpD8cHEZFuARnBvVduaDCCdo/73S5fkyl8GweimGUJ44vxExO0Z9Xywk
	 hqMmIDs56RdAEC4VOhxl28sQrS4DisMAaI7iiyFEkBjMbpnZjzoKseUzlawGGQrYssPIy
	 qeykxxLgIgJfumuLQqnxuXSMjT72BBCf/7OaOdfacYbzcLgjKT0hFqVjAvxe+3HUmvT0E
	 b5BwiJmFwf+fXsLyLDOJGla/ZumZm6gQMdDBstzW9o0pOXhUH3k5HTjFyXaYFuAsMqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ddErFOSZfiQpNv2+KV9UjgoI03uK4jPEPvnszrWi4CY=;
	b=fvf3Xj6A51LFw7ExJI3Jura4BRHN1RxNDkkecZEV4UT4O8UyiLoKIqAUGbtmrYoEd+kY
	 ARUCWGM4ZCcKQ88Ok9TDHMCQo691PrcBD1bN4uLx3zgDEPSQts2xNEXqr3i5gmD4+g7Ol
	 tuZNGDkldmBrCDFgMV8XLLdzv5HdMleYi1oob6IxZlvTQs0/QyXoUwc+0NQTByml05VkE
	 VbvhIGh1N0nBRTmoxutQ50yyKrEsYZuoiKh/FKrZuOT9Qp+4ks41bPfEqM63x0ucyo/C+
	 5CgxBV62I8grn3lS6z8amcZVXEpQ6nEWwZW205UplFxR4i9Vgo4ST3HjX4XTFi+S1Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToN1j27c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497B1606A31F
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 19:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToN1j27c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B002E1F000CA;
	Thu, 31 Dec 2026 19:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746139;
	bh=ddErFOSZfiQpNv2+KV9UjgoI03uK4jPEPvnszrWi4CY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ToN1j27c5spaFCG2os+x+gnonhll36L6AtwhRmrWGJ3QGWv+7rx5isQuSp/fRTWiy
	 wopUvoYkE5DwbcDTYWdjyNbw5dE2MJFyzuKAK6bQYnkI9eTXy/DQybXInj6Tekpy65
	 jlc4sO4EfTrQuDBW/D3tXQGUmyrJOYHc0lPV5GCB7eMmXuI+3HQPuiU2PWBZl3+sT7
	 9/LWIv9ug81+Rtzp9Vd21PI64Hk/agX2et8R5jMAzbrjSJIjwiK84i1YP4tJmG8e9+
	 f1n6/2EsxShgVrpwbyKG502y02Uy6sKrh1tO70lQzyEbc4Ki/gK+fy4DF5LeA4jnSP
	 bx4E7/8T6scyw==
Message-ID: <sashiko-outbox-294183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] Input: drv260x - time isolated rumble effects in
 DRV2604L RAM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261231192224.2858751-2-mauriziocasciano7@gmail.com>
References: <20261231192224.2858751-2-mauriziocasciano7@gmail.com>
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
Date: Thu, 31 Dec 2026 19:42:19 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] input: drv260x: inhibit lets drv260x_worker() race with close
  and wake chip
- [Medium] Input: drv260x: drv260x_resume() skips calibration restore
  when closed
- [Low] input: drv260x: monkey-patches ff-memless ops and reads private
  effect_owners
- [Low] input: drv260x: adds permanent opt-in ram_playback module_param
  for DRV2604L
- [Low] input: drv260x: drv260x_suspend() mixes goto error handling with
  guard()
- [Low] input: drv260x: drv2604l_load() and drv2604l_output() omit
  explicit return 0
- [Low] Input: drv260x: error-return style in drv2604l_load() and
  drv2604l_output()
--

commit aa400561a65d5d4861cabb068dea7469b3cea9f9
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

Input: drv260x - time isolated rumble effects in DRV2604L RAM

This commit adds an opt-in ram_playback mode that offloads isolated
short LRA rumble effects to DRV2604L waveform RAM instead of timing them
through the ff-memless RTP worker.  It also saves and restores the
calibrated LRA registers across suspend and resume.

> diff --git a/drivers/input/misc/drv260x.c b/drivers/input/misc/drv260x.c
> index 49dc84245e955..175dd79004126 100644
> --- a/drivers/input/misc/drv260x.c
> +++ b/drivers/input/misc/drv260x.c
> @@ -56,6 +56,16 @@
>  #define DRV260X_VBAT_MON		0x21
>  #define DRV260X_LRA_RES_PERIOD	0x22
>  #define DRV260X_MAX_REG			0x23
> +#define DRV2604L_RAM_HI		0xfd
> +#define DRV2604L_RAM_LO		0xfe
> +#define DRV2604L_RAM_DATA	0xff
> +#define DRV2604L_INTERVAL_1MS	BIT(4)
> +#define DRV2604L_DEVICE_ID	6
> +#define DRV2604L_DIAG_FAILED	BIT(3)
> +
> +static bool ram_playback;
> +module_param(ram_playback, bool, 0444);
> +MODULE_PARM_DESC(ram_playback, "Use DRV2604L waveform RAM for isolated L=
RA rumble");

[Severity: Low]
Is a permanent global module parameter needed here?  drv260x_probe()
already verifies all DRV2604L hardware prerequisites per device, so gating
this behind a default-off module_param adds permanent user-facing ABI
while leaving the timing fix disabled by default.

[ ... ]

> @@ -215,6 +245,102 @@ static int drv260x_calculate_voltage(unsigned int v=
oltage)
>  	return (voltage * 255 / 5600);
>  }
> =20
> +/*
> + * Waveform 1 starts at RAM address 4. Its two data bytes specify a
> + * six-bit amplitude and a duration in units of one millisecond.
> + */
> +static int drv2604l_load(struct drv260x_data *h, u16 pulse)
> +{

[ ... ]

> +	error =3D i2c_smbus_write_i2c_block_data(h->client, DRV2604L_RAM_DATA,
> +					       sizeof(image), image);
> +	if (!error)
> +		h->loaded =3D pulse;
> +
> +	return error;
> +}

[Severity: Low]
In input drivers, functions using an error variable are expected to check
if (error) return error; and end with an explicit return 0; on the
success path.

> +static int drv2604l_output(struct drv260x_data *h, u16 command)
> +{

[ ... ]

> +	if (h->loaded) {
> +		error =3D regmap_write(h->regmap, DRV260X_GO, 0);
> +		if (error || !command)
> +			return error;
> +	}
> +
> +	if (!duration) {
> +		h->loaded =3D 0;
> +		error =3D regmap_write(h->regmap, DRV260X_RT_PB_IN, command >> 8);
> +		if (error)
> +			return error;
> +
> +		return regmap_write(h->regmap, DRV260X_MODE, DRV260X_RT_PLAYBACK);
> +	}

[ ... ]

> +	return regmap_write(h->regmap, DRV260X_GO, DRV260X_GO_BIT);
> +}

[Severity: Low]
Similarly, in a multi-failure-point function like drv2604l_output(), the
input subsystem convention is to assign the final regmap_write() calls to
error, check if (error) return error;, and return 0 explicitly on success
(including the !command path).

[ ... ]

> @@ -263,7 +459,17 @@ static void drv260x_close(struct input_dev *input)
>  	struct drv260x_data *haptics =3D input_get_drvdata(input);
>  	int error;
> =20
> +	if (haptics->ram) {
> +		guard(spinlock_irq)(&input->event_lock);
> +
> +		WRITE_ONCE(haptics->command, 0);
> +	}
> +
> +	if (haptics->suspended)
> +		return;
> +
>  	cancel_work_sync(&haptics->work);
> +	haptics->loaded =3D 0;
> =20
>  	error =3D regmap_write(haptics->regmap, DRV260X_MODE, DRV260X_STANDBY);
>  	if (error)

[Severity: Medium]
Can inhibiting an open input device let drv260x_worker() race with
drv260x_close() and wake the chip back out of standby?

input_inhibit_device() calls drv260x_close() while dev->users > 0 without
flushing force-feedback effects or cancelling ff-memless's ml->timer.
Because drv260x_close() clears haptics->command and only calls
cancel_work_sync(), an expiring pulse can immediately re-queue the work:

CPU0 (sysfs inhibit)              CPU1 (<softirq> / kworker)
input_inhibit_device()
  drv260x_close()
    haptics->command =3D 0
    cancel_work_sync(&work)
                                  ml_effect_timer()
                                    drv260x_haptics_play()
                                      drv260x_queue(h, 0)
    haptics->loaded =3D 0           drv260x_worker()
    regmap_write(..., STANDBY)      gpiod_set_value(enable_gpio, 1)
    gpiod_set_value(..., 0)         drv2604l_output()  <-- races on loaded
                                      regmap_write(..., RT_PLAYBACK)

This creates an unprotected data race on haptics->loaded and leaves the
chip out of standby with enable_gpio high while inhibited.  A later
drv260x_suspend() then sees input_device_enabled() =3D=3D false and skips
disabling the work, entering standby, and turning off the regulator.

[ ... ]

> @@ -557,6 +764,30 @@ static int drv260x_probe(struct i2c_client *client)
>  		return error;
>  	}

[ ... ]

> +	if (haptics->ram) {
> +		struct ff_device *ff =3D haptics->input_dev->ff;
> +
> +		haptics->upload =3D ff->upload;
> +		ff->upload =3D drv2604l_upload;
> +		haptics->playback =3D ff->playback;
> +		haptics->set_gain =3D ff->set_gain;
> +		ff->playback =3D drv2604l_play;
> +		ff->set_gain =3D drv2604l_set_gain;
> +	}

[Severity: Low]
Should drv260x avoid overriding the ff_device callbacks installed by
input_ff_create_memless()?

Wrapping ff->upload, ff->playback, and ff->set_gain couples the driver to
ff-memless's synchronous dispatch and reaches into ff-core's private
ff->effect_owners[] table in drv2604l_play().  Exposing this via an
ff-memless API or using input_ff_create() directly would be cleaner.

[ ... ]

> @@ -573,29 +804,48 @@ static int drv260x_suspend(struct device *dev)
> =20
>  	guard(mutex)(&haptics->input_dev->mutex);
> =20
> -	if (input_device_enabled(haptics->input_dev)) {
> +	if (input_device_enabled(haptics->input_dev) && !haptics->suspended) {
> +		if (haptics->ram)
> +			disable_work_sync(&haptics->work);
> +
>  		error =3D regmap_update_bits(haptics->regmap,
>  					   DRV260X_MODE,
>  					   DRV260X_STANDBY_MASK,
>  					   DRV260X_STANDBY);
>  		if (error) {
>  			dev_err(dev, "Failed to set standby mode\n");
> -			return error;
> +			goto restart;
>  		}

[ ... ]

> +restart:
> +	if (haptics->ram) {
> +		/* Standby may have failed with an old RTP level still active. */
> +		guard(spinlock_irq)(&haptics->input_dev->event_lock);
> +
> +		enable_work(&haptics->work);
> +		drv260x_queue(haptics, 0);
> +	}
> +	return error;
>  }

[Severity: Low]
This isn't a bug, but drv260x_suspend() mixes goto-based error handling
with scope-based guard() helpers.  Extracting the restart recovery block
into a small helper would keep the function uniformly scope-based.

>  static int drv260x_resume(struct device *dev)
>  {
> @@ -605,13 +855,25 @@ static int drv260x_resume(struct device *dev)
> =20
>  	guard(mutex)(&haptics->input_dev->mutex);
> =20
> -	if (input_device_enabled(haptics->input_dev)) {
> +	if (haptics->suspended || input_device_enabled(haptics->input_dev)) {
>  		error =3D regulator_enable(haptics->regulator);
>  		if (error) {
>  			dev_err(dev, "Failed to enable regulator\n");
>  			return error;
>  		}
> =20
> +		if (haptics->ram) {
> +			haptics->suspended =3D false;
> +			haptics->restore =3D true;

[Severity: Medium]
Can drv260x_resume() skip setting haptics->restore when the input device
was closed during hibernation or power-loss suspend?

drv260x_pm_ops uses DEFINE_SIMPLE_DEV_PM_OPS(), so hibernation poweroff
and restore invoke drv260x_suspend() and drv260x_resume().  When the
device is closed, drv260x_suspend() leaves haptics->suspended false, and
drv260x_resume() skips the entire branch including haptics->restore =3D tru=
e.

After power loss resets the DRV2604L registers to power-on ERM defaults,
later playback sees h->restore =3D=3D false in drv2604l_output() and drives
the LRA with uncalibrated defaults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231192224.2858=
751-2-mauriziocasciano7@gmail.com?part=3D1
