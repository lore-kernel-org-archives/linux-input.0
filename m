Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359506;
	b=qOdakq4mHclTIN7kPn5N6jdZPmudEdzqnXd5QhaPCJebLdHzbbRT4RcJKP0ZJ0YR09iM
	 uShhhJ4xD0vaJl/v5z+ADz8FPOSVNGMMMODmFldJKI2zOu8fYUX8WwoPAG4gGn4/H7hFh
	 FfS6ZrlOwBxOMch4pSHQBZ6fp/E9ZF4+Om1uejprYS9fAN4eTE9cn2Fiiy9VIeNGcZQG7
	 twnrWUvhSwLm7T5uRMDLivZQHpBm/ZJhGaRwktUdlt4FCnxUHHeLABWa5q+b4+xp7vwfc
	 KA2G6lzPVNHCoARpDAuYYG5lItDrw+4mDxHhWvW5k/MsVJOaKX20+A90dK03QZNgEgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IEomQyuz3fR5TjcOIAT3Gk6+QBS3b/BXZ9J4aWh4jLQ=;
	b=UITkujS2A7lAZJhELWKU0B0c61P3/NhnV+HZyb2i5q10ub/LhzRM3VWeNFMUsgTUi0ww
	 f9Rkar534Q0pVzs/S9nYHrHoQZDttDALUxpuW9/TEjBxsip36nbeXd5H4DUwInk/ZJwZJ
	 T+eug1MBXjBZLgYRNEPk92/O7jOcFPTL3urh04B492bU7TGCaygZzEnTemplrYOUKH35d
	 XBw0XnmhCzorsRHowbu+q4mZLj/IiGuGsKtaCdlcgKtV2jtHRk5sirsLjvobAT00vNebS
	 OzMZ740QMxI7NZmfnGJz8Se0u7o06NbBvEUoh0Gtcn6ojucQA9TWahn2f4Ro/XbxBpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvuoHr4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED39606A339;
	Tue, 15 Dec 2026 18:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvuoHr4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC42A1F00936;
	Tue, 15 Dec 2026 18:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359506;
	bh=IEomQyuz3fR5TjcOIAT3Gk6+QBS3b/BXZ9J4aWh4jLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lvuoHr4L419Q7adpZZreJ8Uf8xO9wnqR7lp3dDD3cfg3j0FukvVff6JdPGRUeRhxZ
	 h3yOluqe2SttTKkkEAVfhWVazj1UF9eYl3GQufk9gCPsk0g6DMXmTP8g7yj9/9oZdQ
	 DrbZAR2lJc1meYHzWcSDsi70D1kNMo6NOVf4o8b3dFv+yEJrz2C/EZkGrICkNmivdv
	 a9sDoYE/pdbDd4d/+ndFHFUjviNat35N/n2hSwm6ayH6/B9jPf/n8NwFlF5ZwfLQSp
	 hxf1VNSj6RDkM9/YFRoYZoJ1lPvh6T/VT2jZ6qZ4tKTBjkVqpHq0/L8FBhosXqN2x5
	 kQ70w2Y4WvsCQ==
Message-ID: <sashiko-outbox-271239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/9] HID: hid-msi: Defer RGB updates while the MCU is
 suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215181251.742256-9-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <20261215181251.742256-9-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 18:31:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: hid-msi: clearing resync early in cfg_setup_fn() desyncs
  RGB state
- [Medium] HID: hid-msi: rgb_dirty TOCTOU in cfg_setup_fn() clobbers LED
  intensity
- [Medium] HID: hid-msi: commit_store() wedges on -EAGAIN after
  rgb_retries exhausts
- [Low] HID: hid-msi: rgb_retries is never reset on resume or new RGB
  stores
--

commit ea2fe79cc7b95f08846d6821c4b214a62b16cdbe
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Defer RGB updates while the MCU is suspended

This commit adds retry handling to claw_rgb_queue_fn() for busy and failed
RGB writes, and snapshots LED class colors instead of publishing ROM values
after a resync when RGB state is dirty.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 33641c3a70e51..49e09f9b09b6e 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1597,9 +1598,33 @@ static void claw_rgb_queue_fn(struct work_struct *=
work)
>  	}
> =20
>  	ret =3D claw_apply_rgb_state(drvdata);
> -	if (ret)
> +	if (ret =3D=3D -EBUSY) {
> +		/* Suspend owns the drain, and re-arming here would survive
> +		 * its cancel. The dirty flag replays the state on resume.
> +		 * Any other busy source is transient, so try again.
> +		 */
> +		if (!READ_ONCE(drvdata->suspended))
> +			mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
> +					 msecs_to_jiffies(500));
> +		return;
> +	}
> +
> +	if (ret) {
>  		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
> =20
> +		/* Keep dirty. Retry a bounded number of times so a dead MCU
> +		 * does not spin; the next store or resume picks the state up.
> +		 */
> +		if (drvdata->rgb_retries < 3) {
> +			drvdata->rgb_retries++;
> +			mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
> +					 msecs_to_jiffies(500));
> +		}
> +		return;
> +	}

[Severity: Medium]
Does commit_store() wedge permanently on -EAGAIN once rgb_retries reaches 3?

When the fourth consecutive write fails, rgb_queue is left idle while
rgb_dirty stays true.  flush_delayed_work(&drvdata->rgb_queue) in
commit_store() is then a no-op, so commit_store() keeps returning -EAGAIN
and blocks ROM commits even after the MCU recovers.

While the 500 ms retry timer is still armed, flush_delayed_work() also
cancels the delay and runs the worker immediately, so rapid userspace retri=
es
on -EAGAIN can exhaust all three retries without waiting for the backoff.

> +
> +	drvdata->rgb_retries =3D 0;

[Severity: Low]
Should rgb_retries also be reset on resume and on new RGB stores?

Right now rgb_retries is only cleared after a full write succeeds, not in
claw_resume() or claw_rgb_schedule_locked().  Once it hits 3, a later resume
or new sysfs store gets no retries, so a single transient write failure lea=
ves
rgb_dirty set with no worker armed.

The error branch above also increments rgb_retries even when
drvdata->suspended became true mid-transfer, unlike the -EBUSY branch and
cfg_setup_fn().

[ ... ]

> @@ -2037,9 +2062,18 @@ static void cfg_setup_fn(struct work_struct *work)
>  	 * event already see the re-synced state.
>  	 */
>  	if (was_resync && rgb_ready && rgb_registered) {
> -		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
> -		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
> -		claw_rgb_publish(drvdata);
> +		/* Re-read dirty after the sync: a queued update keeps the
> +		 * user's values in the driver and LED class, so snapshot
> +		 * those instead of publishing the stale copy the re-read
> +		 * brought back. snapshot takes led_access itself.
> +		 */
> +		if (smp_load_acquire(&drvdata->rgb_dirty)) {
> +			claw_rgb_snapshot_color(drvdata);

[Severity: Medium]
Can clearing drvdata->resync earlier in cfg_setup_fn() cause this branch to
overwrite the freshly read ROM color with stale pre-reset LED state?

When rgb_dirty is false at the start of a resync, claw_read_rgb_config()
loads the MCU ROM values into drvdata->rgb_color and drvdata->rgb_brightnes=
s,
while the LED class still holds the pre-reset values.  Clearing resync befo=
re
this block unblocks effect_store(), enabled_store(), and speed_store():

CPU0 (cfg_setup_fn)               CPU1 (effect_store)
claw_read_rgb_config()
  rgb_color, rgb_brightness =3D ROM
smp_store_release(&resync, false)
                                  claw_rgb_schedule_locked()
                                    rgb_dirty =3D true
if (smp_load_acquire(&rgb_dirty))
  claw_rgb_snapshot_color()       <-- overwrites ROM rgb_color

claw_rgb_snapshot_color() copies the stale pre-reset subled intensities over
drvdata->rgb_color and leaves led_cdev.brightness out of sync with
drvdata->rgb_brightness, sending a torn mix of stale color and ROM brightne=
ss
to the MCU.

Reconciling the LED class state before clearing drvdata->resync would close
this window.

> +		} else {
> +			/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
> +			guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
> +			claw_rgb_publish(drvdata);
> +		}

[Severity: Medium]
Is there a TOCTOU race between the rgb_dirty check and acquiring led_access
that can drop a concurrent multi_intensity update?

multi_intensity_store() writes the new intensities under led_access and then
calls claw_led_brightness_set(), which sets rgb_dirty without updating
drvdata->rgb_color:

CPU0 (cfg_setup_fn)               CPU1 (multi_intensity_store)
                                  lock(&led_access)
                                  subleds[].intensity =3D user color
if (smp_load_acquire(&rgb_dirty))
  /* sees false */
                                  claw_led_brightness_set()
                                    rgb_dirty =3D true
                                    mod_delayed_work(&rgb_queue, ...)
                                  unlock(&led_access)
lock(&led_access)
claw_rgb_publish()                <-- overwrites subleds[] with ROM color
unlock(&led_access)

When claw_rgb_queue_fn() later runs, claw_rgb_snapshot_color() reads back t=
he
overwritten ROM intensities and writes them to the MCU, silently losing the
user's color change.

Acquiring led_access first and checking rgb_dirty under led_access and
frame_lock before choosing between snapshot and publish would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215181251.7422=
56-1-derekjohn.clark@gmail.com?part=3D8
