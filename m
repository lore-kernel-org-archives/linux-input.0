Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572706;
	b=M0454f2FWpq2oS+hmHJJnPQZSgwINSF26j7WOeCrUERpS7ByrbPY7AaHAgxe05ePVL7w
	 OEyith6IXXHIGZdSJ73tOVZtT9jqbvb52Jf5Sj66PRhkORZcJOJmXCgibh+SlBNnPoFMW
	 7EgqJA2rJ4W7nHM8EJJ9cAIHWMVs/MUpDqw9+NnFh9+RXeNRfYMzGzuu1ZgQdrEHRQRmv
	 YWCOzNCRk7DKwstQNPnlngCBGLb5lDHNhxHs0WhvvQ43FUdvGO2EC0+Ce+WyloweogjrJ
	 hSWknSsohAuuqZR86uhuQADl491xE29/TOw9t7E7cZxVAgCslXppHjKznuimvpp5B3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572706;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=carm0xYgIwlAjD3Ld2nZ9ULpIwAX2uWS4zLWERmJV9E=;
	b=HKuAGZhKPbZLDpsHvBYlzQcjE4bVyrltRX6VZYI6v2m/tUc9Fvc+OfRdYOn+IZ8yzJ8/
	 tVGk10NV/A1w3TAIBqbx8QrbiGL34mS5LO3Tsvah7oy9vArE2WyoHkpLa596imfPuPV1M
	 O1MP/jB+VS4gT9QLHg5cdw46IBr/++1c7EvwnQo4jAxSrILpmttZ++mC8agP5D57AIqu6
	 gVLlcYtANRfVsw1sU90N6BFyJjTrTeikDbEgyLDFB/z1HOSZHomiiCAap2RXSfK7FdUQF
	 lTYTX8Ry7M/nlUFmWp92jrcyl6tIwH6vy1yo0mF+rM4/ccJD9R84K0nWcuxpadE7Vww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIPavG86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5AB606A32E;
	Fri, 18 Dec 2026 05:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIPavG86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 780A41F000D9;
	Fri, 18 Dec 2026 05:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572705;
	bh=carm0xYgIwlAjD3Ld2nZ9ULpIwAX2uWS4zLWERmJV9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eIPavG86v3icU6+bDQBgnbUmDcfokyrbtznPrSN5y4VyK1Uf/guSAUATN3yiVbR3l
	 TCToo0UOJNA5BavsmmQ5bkE4VWKUy/ek9xj0v32Tgvv88T8vadQnhZIdgYanS9YooA
	 KWvFu7OQhEzJtDqAvDQAFWywV0q7ssZUI1SfFM/hmeJrMgK+cLty3KvDTbc7JsqMKV
	 iBAFTDCos5gxlRqRdIMYFrDkFdea8TRHMgdvQmqM9bZULa2pk0z2of/nzTdCRFdkE9
	 iJcz424N13aRokLlNnZ/Ug8/TTs5WhusUak7lrF1pU0Bqv0jLWacf7+So5aHA9BYVI
	 QcWoNZufrUAIQ==
Message-ID: <sashiko-outbox-276782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/9] HID: hid-msi: Re-init on reset during resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218052854.3224704-6-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
 <20261218052854.3224704-6-derekjohn.clark@gmail.com>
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
Date: Fri, 18 Dec 2026 05:45:05 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: hid-msi: claw_led_brightness_set() bypasses resync and
  ROM re-read
- [Medium] HID: hid-msi: cfg_setup_fn() resets committed RGB effect on
  reset-resume
- [Low] HID: hid-msi: TOCTOU race on resync in commit_store() outside
  rom_mutex
- [Low] HID: hid-msi: partial RGB resync failure leaves LED class state
  stale
- [Low] HID: hid-msi: cfg_setup_fn() runs four resync attempts instead
  of three
--

commit a4848b14c783667ab1adeed4df98ed561bb0b1fb
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Re-init on reset during resume

This patch adds a .reset_resume callback to hid-msi that sets a resync
flag and re-reads the gamepad and RGB state from the MCU, rejecting sysfs
stores with -EAGAIN until the re-read finishes or exhausts retries.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 0086108a80d9b..4e28e57858848 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -884,6 +892,10 @@ static ssize_t commit_store(struct device *dev, stru=
ct device_attribute *attr,
>  	if (!val)
>  		return -EINVAL;
> =20
> +	/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
> +	if (smp_load_acquire(&drvdata->resync))
> +		return -EAGAIN;
> +
>  	flush_delayed_work(&drvdata->rgb_queue);
> =20
>  	guard(mutex)(&drvdata->rom_mutex);

[Severity: Low]
Can commit_store() still send CLAW_COMMAND_TYPE_SYNC_TO_ROM during an
active resync?

drvdata->resync is checked before sleeping in flush_delayed_work() and
before taking rom_mutex, and claw_resume() sets drvdata->resync without
holding rom_mutex.  Because usbhid sets .supports_autosuspend =3D 1, runtime
suspend and hid_reset_resume() can interleave with commit_store():

CPU0                                CPU1
commit_store()
  smp_load_acquire(&drvdata->resync) -> false
  flush_delayed_work(&drvdata->rgb_queue)
                                    msi_reset_resume() -> claw_resume()
                                      smp_store_release(&drvdata->resync, t=
rue)
  guard(mutex)(&drvdata->rom_mutex)
  claw_hw_output_report(..., SYNC_TO_ROM, ...)  <-- flashes during resync

Re-checking drvdata->resync after acquiring rom_mutex would close this
window so commit_store() returns -EAGAIN instead of flashing post-reset
or partially re-synced MCU RAM to ROM.

[ ... ]

> @@ -1720,6 +1747,10 @@ static ssize_t speed_store(struct device *dev, str=
uct device_attribute *attr,
>  	speed =3D 20 - val;
> =20
>  	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
> +		if (smp_load_acquire(&drvdata->resync))
> +			return -EAGAIN;
> +
>  		drvdata->rgb_speed =3D speed;
>  		claw_rgb_schedule_locked(drvdata);
>  	}

[Severity: Medium]
Should claw_led_brightness_set() also gate on drvdata->resync?

brightness and multi_intensity sysfs writes (as well as LED triggers)
call claw_led_brightness_set(), which updates drvdata->rgb_brightness,
sets drvdata->rgb_dirty via claw_rgb_schedule_locked(), and arms
drvdata->rgb_queue without checking drvdata->resync.  In this patch,
claw_rgb_queue_fn() also omits a resync check and pushes stale pre-reset
RGB state to the waking MCU 50 ms later.

Even after later patches in this series (commit "HID: hid-msi: Drain
in-flight MCU traffic before suspend" and commit "HID: hid-msi: Defer RGB
updates while the MCU is suspended") gate the RGB write path on
drvdata->resync, leaving rgb_dirty set causes cfg_setup_fn() to skip
claw_read_rgb_config() and the rgb_enabled/rgb_effect reset.  Once resync
clears, rgb_queue then pushes stale pre-suspend RGB state onto the reset
MCU.

[ ... ]

> @@ -1854,6 +1890,21 @@ static void cfg_setup_fn(struct work_struct *work)
> =20
>  	/* Add sysfs attributes after we get the device state */
>  try_gamepad:
> +	if (rgb_ready || !drvdata->rgb_addr) {
> +		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq =
context */
> +		if (smp_load_acquire(&drvdata->resync)) {
> +			if (!dirty) {
> +				scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +					drvdata->rgb_enabled =3D true;
> +					drvdata->rgb_effect =3D CLAW_RGB_EFFECT_MONOCOLOR;
> +				}
> +			}
> +		}
> +
> +		if (gamepad_ready)
> +			clear_resync =3D true;
> +	}

[Severity: Medium]
Does setting drvdata->rgb_effect to CLAW_RGB_EFFECT_MONOCOLOR here discard
a non-monocolor effect committed to MCU flash?

When a user commits an animation such as breathe or rainbow via
commit_store(), the MCU reloads that animation from flash on reset-resume.
Overwriting drvdata->rgb_effect with CLAW_RGB_EFFECT_MONOCOLOR makes
effect_show() report monocolor and causes the next brightness or speed
update to run claw_apply_rgb_state() with CLAW_RGB_EFFECT_MONOCOLOR,
replacing the committed animation on the MCU with solid monocolor.

[ ... ]

> @@ -1926,6 +1977,27 @@ static void cfg_setup_fn(struct work_struct *work)
>  		}
>  	}
> =20
> +	/* Pairs with smp_store_release from cfg_resume_fn */
> +	if (smp_load_acquire(&drvdata->resync) && !clear_resync) {
> +		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
> +			drvdata->resync_attempts++;
> +			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
> +			return;
> +		}
> +		dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
> +		clear_resync =3D true;
> +	}

[Severity: Low]
Does this allow four resync attempts instead of CLAW_RESYNC_MAX_ATTEMPTS
(3)?

claw_resume() initializes drvdata->resync_attempts to 0, so checking
before incrementing schedules three retries after the initial failure.
Incrementing before comparing (or renaming the constant and field to
reflect retries) would match the limit name.

> +
> +	if (was_resync && rgb_ready && rgb_registered) {
> +		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
> +		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
> +		claw_rgb_publish(drvdata);
> +	}

[Severity: Low]
Can partial resync failures leave led_cdev.brightness and subled_info[]
out of sync with drvdata?

If CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE fails on an earlier attempt while
claw_read_rgb_config() succeeds, the retry returns before calling
claw_rgb_publish(); if claw_read_rgb_config() then fails on the final
attempt, rgb_ready is false and claw_rgb_publish() is skipped.  Likewise,
on the final attempt, claw_profile_event() updates drvdata->rgb_speed,
rgb_brightness, and rgb_color on frame 0, so a failure on frames 1..7
leaves rgb_ready false and skips claw_rgb_publish().

In both cases drvdata holds the post-reset MCU values while the LED class
state retains stale pre-reset values, which a subsequent RGB attribute
write will snapshot back onto the MCU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797555152.gi=
t.derekjohn.clark@gmail.com?part=3D6
