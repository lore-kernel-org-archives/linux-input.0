Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520302;
	b=ketk9qlvSt97QnEwtGst/aUpOoxJ2uFGk/nHliy4ClnsHuuNIlig8FifIroWiG5HcGGs
	 VvTssguED2yDob42hic5hjI+vaNiyzN/STxQJmPNFt/PuTIg52Ndv8MXX+Zl2c1w6dWi0
	 cOD/GhoRgifDWnD74z95kx3m3oOdkzog+7ghmVJ0IZq0V6JIPMnlINX27jhf5WRLswV8B
	 oe6hiTQQrx1opmT0TPtrmAvyn/qUhdIKn5FZj5unjKSD1Nj1Bh4OMwE62aOI/aOZhZ7Um
	 FaJGU1Ie+y2xdfoDLY3zfD4YBV5irwjroKczwTW3Ar7DzRNhkBJlDOwDy3+RnVQ9UFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NKflE9mluCdWFYSJEJFnIlW8a13bQDlrTu77Bza2poE=;
	b=Uy2I5A+cYvUzLflGgVhMlDLLjdkBT516DlhTUhmZLEAf16cKeLStAbmHcbOO/uWrrVYH
	 X/KJmKcsataIDB9r9F8RbeElZMKd1egMfhwGMTpK2YwXfFtPZ9/xZEZbFl3KfD3enDwu5
	 VnX1NNNq2anlaD9Pj7VzDrO7akPjrCcsn68eamBCya/9mXm6pbg6iEPw+omXGstA+wHTm
	 K8KNm9hhwEFarGqT5zOcUlUDPiyV0DZP2LiEXt69V+KDpM8aWr4xosxlF/LKZx4lai9aK
	 tf04+k8kyt2SpKEFUDIeObSNQQqekfJmHVKxE2tPRHnonP5bXMhfW337NWIP/RB8iyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eal1hs1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F013E606A31F;
	Tue, 29 Dec 2026 04:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eal1hs1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F24A1F000D9;
	Tue, 29 Dec 2026 04:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520301;
	bh=NKflE9mluCdWFYSJEJFnIlW8a13bQDlrTu77Bza2poE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eal1hs1iy5rMdMum4GGNs/YKOi0P7dVtN50bAj5MrdZcKVMPDJ/7+rUz0gMqiIHKj
	 BX1UY/6WCqT/DVp1/+OrmoFIm+tThWD0xMilFlSE5hweZYPYxNMIVcFZdAbprtakuo
	 n9alH9EWqtx+6rVY3+hjB/unHL/lzyDt2sCqZQt5DFVpUWBBS6RLTG/YDJywV/clXe
	 Ssd1e7L1iw+fuN8mGMVkkA6ADcIguzKD6J7LXLeXUsMDoZ+k4+HuiqHs77ZzwKIb1i
	 fp/fM0MPaSmQc079vJNKduXNL9plZitAHsdbSz3g5h9N/kUHkXUVx74q6sJq0tUcY+
	 Y2duiAIPcvQ6Q==
Message-ID: <sashiko-outbox-291162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/9] HID: hid-msi: Re-init on reset during resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261229044056.600035-7-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
 <20261229044056.600035-7-derekjohn.clark@gmail.com>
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
Date: Tue, 29 Dec 2026 04:58:21 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] HID: hid-msi: reset_store() leaves rgb_queue armed and
  rgb_dirty set
- [Medium] HID: hid-msi: claw_led_brightness_set() bypasses resync and
  ROM re-read
- [Medium] HID: hid-msi: reset_store() sends RESET_DEVICE before
  rom_mutex and resync
- [Medium] HID: hid-msi: button and rumble sysfs handlers race resync
  outside locks
- [Medium] HID: hid-msi: reset_store() leaves pending cfg_setup armed
  during reset
- [Medium] HID: hid-msi: resync_seq data race and stale RGB publish in
  cfg_setup_fn()
- [Low] HID: hid-msi: cfg_setup_fn() emits spurious udev events when not
  resyncing
- [Low] HID: hid-msi: cfg_setup_fn() sets rgb_dirty without
  claw_rgb_schedule_locked()
- [Low] HID: hid-msi: cfg_setup_fn() charges resync_retries to a newer
  reset
--

commit 07b07e3c5254fd608fe5a122515b470b4d14a712
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Re-init on reset during resume

This commit adds a reset_resume callback and extends the sysfs reset
attribute to re-read MCU state after a device reset.  While the re-read
is in progress, sysfs configuration handlers return -EAGAIN, and udev
change events are gated on new registrations or completed re-reads.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index c11aa09ee609c..d83591a8b99a6 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -859,6 +877,21 @@ static ssize_t reset_store(struct device *dev, struc=
t device_attribute *attr,
>  	if (ret)
>  		return ret;
> =20
> +	/* The reset discards uncommitted state, so re-read what the MCU kept */
> +	guard(mutex)(&drvdata->rom_mutex);

[Severity: Medium]
Can reset_store() send CLAW_COMMAND_TYPE_RESET_DEVICE into an active
commit or mode switch because it transmits the reset before acquiring
drvdata->rom_mutex and setting drvdata->resync?

CPU0                              CPU1
reset_store()                     commit_store()
                                    lock(&drvdata->rom_mutex)
                                    resync =3D=3D false
  claw_hw_output_report(RESET)
                                    claw_hw_output_report(SYNC_TO_ROM)
                                      <-- sent to resetting MCU
  lock(&drvdata->rom_mutex)
  drvdata->resync =3D true

The same window lets RESET_DEVICE split multi-frame RGB writes in
claw_write_rgb_state() or lets claw_switch_mode() send SWITCH_MODE and
return 0 before resync becomes true.  Taking rom_mutex and setting
resync before sending the reset command (clearing it if the send fails)
would serialize these paths.

> +	scoped_guard(spinlock_irqsave, &drvdata->mode_lock)
> +		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +			drvdata->resync_retries =3D 0;
> +			drvdata->resync_seq++;
> +			/* Pairs with smp_load_acquire from cfg_resume_fn,
> +			 * cfg_setup_fn and the stores
> +			 */
> +			smp_store_release(&drvdata->resync, true);
> +		}

[Severity: Medium]
Should reset_store() cancel drvdata->rgb_queue and clear
drvdata->rgb_dirty when starting a resync?

If an RGB update was queued within 50 ms before the reset, cfg_setup_fn()
sees rgb_dirty set, skips claw_read_rgb_config(), clears resync, and
re-queues rgb_queue to overwrite the flash-reloaded MCU state with
discarded pre-reset values.  claw_resume() with resync set has the same
gap because claw_suspend() cancels rgb_queue without clearing rgb_dirty.

In this commit claw_rgb_queue_fn() also writes directly into the
resetting MCU after 50 ms; later commits "HID: hid-msi: Drain in-flight
MCU traffic before suspend" and "HID: hid-msi: Defer RGB updates while
the MCU is suspended" gate rgb_queue on resync, but rgb_dirty remains
set and still skips claw_read_rgb_config().

> +
> +	/* MCU can take up to 500ms to be ready after reset */
> +	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
> +
>  	return count;
>  }

[Severity: Medium]
Can an already-pending drvdata->cfg_setup work item fire during the
500 ms post-reset settle window?

Unlike claw_resume(), reset_store() runs while the device is active and
neither cancels cfg_setup nor pushes back an already-pending cfg_resume
timer, since schedule_delayed_work() is a no-op when already queued.  If
cfg_setup_fn() runs immediately after RESET_DEVICE, it samples the new
resync_seq and either fails and burns a retry or reads pre-reset state
and clears resync so the flash profile is never re-read.

Cancelling cfg_setup and using mod_delayed_work() for cfg_resume would
enforce the 500 ms delay.

[ ... ]

> @@ -948,6 +989,10 @@ static int claw_mkey_store(struct device *dev, const=
 char *buf, u8 mkey)
>  			return -ENODEV;
>  	}
> =20
> +	/* Pairs with smp_store_release from claw_resume, reset_store and cfg_s=
etup_fn */
> +	if (smp_load_acquire(&drvdata->resync))
> +		return -EAGAIN;
> +
>  	raw_keys =3D argv_split(GFP_KERNEL, buf, &key_count);
>  	if (!raw_keys)
>  		return -ENOMEM;

[Severity: Medium]
Can claw_mkey_store() still issue CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA
during a resync because drvdata->resync is only checked before
argv_split() and not re-checked after acquiring drvdata->rom_mutex?

A concurrent reset_store() or claw_resume() can take rom_mutex and set
resync while claw_mkey_store() is parsing or waiting on rom_mutex,
unlike commit_store() which re-checks resync under rom_mutex.  The same
pattern appears in rumble_intensity_left_store() and
rumble_intensity_right_store(), and claw_mkey_show() and
rumble_intensity_{left,right}_show() similarly check resync only before
acquiring drvdata->profile_mutex.

[ ... ]

> @@ -1725,6 +1805,10 @@ static ssize_t speed_store(struct device *dev, str=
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
Does claw_led_brightness_set() bypass the drvdata->resync check added to
the other RGB stores?

Both LED brightness and multi_intensity sysfs writes invoke
claw_led_brightness_set(), which sets drvdata->rgb_dirty under
frame_lock and arms rgb_queue without checking resync.  A write during
the resync window causes cfg_setup_fn() to see rgb_dirty set, skip
claw_read_rgb_config(), and push stale pre-reset RGB settings back onto
the reset MCU.

Later commits "HID: hid-msi: Drain in-flight MCU traffic before suspend"
and "HID: hid-msi: Defer RGB updates while the MCU is suspended" defer
direct mid-reset writes from rgb_queue, but claw_led_brightness_set()
still sets rgb_dirty during resync.

[ ... ]

> @@ -1947,9 +2050,58 @@ static void cfg_setup_fn(struct work_struct *work)
>  		}
>  	}
> =20
> -	if (gp_registered)
> +	/* Pairs with smp_store_release from cfg_resume_fn */
> +	/* A new reset bumps resync_seq, so start the re-read again instead of =
clearing */
> +	if ((smp_load_acquire(&drvdata->resync) && !clear_resync) ||
> +	    READ_ONCE(drvdata->resync_seq) !=3D resync_seen) {
> +		bool retry;
> +
> +		/* frame_lock pairs with the budget reset in claw_resume */
> +		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +			retry =3D drvdata->resync_retries <
> +				CLAW_RESYNC_MAX_RETRIES;
> +			if (retry)
> +				drvdata->resync_retries++;
> +		}
> +
> +		if (retry) {
> +			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
> +			return;
> +		}
> +
> +		dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
> +		clear_resync =3D true;
> +	}

[Severity: Low]
Does this charge drvdata->resync_retries against a newer reset
generation when entering the retry block because resync_seq changed?

When a new reset runs mid-pass, it zeroes resync_retries and bumps
resync_seq, but the older cfg_setup_fn() pass increments resync_retries
without checking drvdata->resync_seq =3D=3D resync_seen, costing the new
reset one of its three attempts before its first read.

> +
> +	/* Publish the driver's copy of the RGB state after a partial read fail=
ure */
> +	if ((was_resync || rgb_reread) && rgb_registered) {
> +		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
> +		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
> +		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +			claw_rgb_publish_locked(drvdata);
> +			/* The reload drops enabled state; push it */
> +			if (was_resync && !drvdata->rgb_enabled) {
> +				/* Pairs with the smp_load_acquire readers */
> +				smp_store_release(&drvdata->rgb_dirty, true);
> +			}

[Severity: Low]
Should this call claw_rgb_schedule_locked(drvdata) instead of setting
drvdata->rgb_dirty directly?

Skipping claw_rgb_schedule_locked() leaves drvdata->rgb_seq unchanged,
so a concurrent claw_write_rgb_state() whose sampled seq still matches
can clear rgb_dirty and drop the post-resync disable push.  In later
commit "HID: hid-msi: Defer RGB updates while the MCU is suspended",
this also skips resetting drvdata->rgb_retries to 0.

> +		}
> +	}

[Severity: Medium]
Is there a data race on drvdata->resync_seq and a TOCTOU window before
claw_rgb_publish_locked()?

cfg_setup_fn() reads drvdata->resync_seq locklessly with READ_ONCE(),
while reset_store() and claw_resume() increment it with a plain
drvdata->resync_seq++ under frame_lock, which is a KCSAN data race.

In addition, if a new reset starts between that READ_ONCE() check and
acquiring frame_lock for claw_rgb_publish_locked(), the publish block
does not re-check drvdata->resync_seq =3D=3D resync_seen:

CPU0                              CPU1
cfg_setup_fn()                    reset_store()
  READ_ONCE(resync_seq) =3D=3D seen
                                    lock(&frame_lock)
                                    resync_seq++; resync =3D true
                                    unlock(&frame_lock)
  lock(&frame_lock)
  claw_rgb_publish_locked()       <-- publishes pre-reset RGB
  rgb_dirty =3D true                <-- if !rgb_enabled
  unlock(&frame_lock)
  ...
  queue_delayed_work(rgb_queue)   <-- runs during new reset

When rgb_enabled is false, leaving rgb_dirty set also causes the next
resync pass to skip claw_read_rgb_config().  Checking resync_seq under
frame_lock in the publish block and using WRITE_ONCE() (or frame_lock)
for the resync_seq updates avoids both issues.

> +
> +	if (clear_resync) {
> +		/* A fresh resync stays for cfg_resume_fn */
> +		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +			if (drvdata->resync_seq =3D=3D resync_seen) {
> +				/* Pairs with smp_load_acquire in the callers */
> +				smp_store_release(&drvdata->resync, false);
> +				resync_done =3D true;
> +			}
> +		}
> +	}
> +
> +	/* Notify udev only when this pass registered an interface or finished =
a re-sync */
> +	if (gp_registered && (gp_new || resync_done))
>  		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
> -	if (rgb_registered)
> +	if (rgb_registered && (rgb_new || resync_done))
>  		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);

[Severity: Low]
Can resync_done become true and emit KOBJ_CHANGE uevents on a non-resync
pass?

At try_gamepad, clear_resync is set whenever the MCU reads succeed
without checking was_resync.  On a normal resume retry where one
attribute group was not yet registered, resync_seq still equals
resync_seen, so resync_done is set and kobject_uevent() fires for
interfaces that neither newly registered nor completed a resync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229044056.6000=
35-1-derekjohn.clark@gmail.com?part=3D6
