Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520742;
	b=aMQJuUqEOptvnKD6sHl6Y+Rz/AjGvKLsxi45IoYf+zWWwl/+luDtu6tgeJ1zL5YyABTb
	 NvR6e21ljKgJXdlz/zhKAJrveu1lhMFgwiTHXu6vI1ststOfPOhYrEjKejwkn9kdeAHvO
	 22wRqD+OAOMrz1WyTz5YzD7eIkI7jfGpzmhavkm/xo4316FldambLkhc5sj9a/yY9gX4V
	 0AIp0+ySD+j8iuVyv3IldoW3KuMlP1FIuaUI5U0RsjCcE8khtl19dkdy0W7ZkclwKB0EW
	 hbPCl8o3PLr4aBGxTJ9VubzATt3ftMmBi7+LBoW8cm7uHj+hWkTo4F8ZslkDmE/qGEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k9streN1BtUqY/44nsWoHU0JxN8cgMW8pPSvK0e0BnY=;
	b=37ligKGphmMLmzo3I09vD43wVS1UaFerpjpTFjd7LTS1m3oehV2uNIb9PJcpltWFGh9U
	 fMCsemj/GESlItKhfow31YdecMnOn88POGLKRfosX6Iv62ttfSHfvG+zLgio9QwIO5/TN
	 a6PY8wQB7ncb2Jo4IhgBwftgVyc7dhC63tmj1f7Yxmb7/x7eZaV94HMwbJxFxJTz3lP19
	 puh0K7SP0hXlPCAYK02Du2FSIDwANGjoBwIdQCEkPlfxms04NFTli9jEfFUYQtBNlgdBx
	 kL6wclv5RX07GXczNei9A6G+dJ7f5PgVB8jf8B94Gc/azJQOoUjomAHofRp7r4tkhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKhfAaEt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C4A606A330;
	Tue, 29 Dec 2026 05:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKhfAaEt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9FD11F000D9;
	Tue, 29 Dec 2026 05:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520742;
	bh=k9streN1BtUqY/44nsWoHU0JxN8cgMW8pPSvK0e0BnY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JKhfAaEtgTKUa4S4ccU9m4l9uJzt/1LL6Jy1NeLtrBSIMove38iNSyim+LU06Ow36
	 /LkPNkJpq612SKg8F+FVz7hu0yWkyBPJzH79heknQgaQvtbK/qdUtRubLra+LpZ+Ws
	 XxsDAqcaUbEjsSjJNU/eHmgfiTFr8tQYIIUUE68mUsJiwNLSOvOT3CrsYwb6M4QYor
	 1yjMEU0OFjW/gT9FrKOiVlXFAetWTb+BiBEadT+1kmDuEvOZcA2l/g0KS1iGg7gFQr
	 Mhyw60RaKU0XgqAxVP5cPGYfOOGBz4B/cuCc8WoEdAnmmsSYP9hIVAcSHhvUFkbGJb
	 XiyGNmxQYUCUg==
Message-ID: <sashiko-outbox-291168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/9] HID: hid-msi: Defer RGB updates while the MCU is
 suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261229044056.600035-9-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
 <20261229044056.600035-9-derekjohn.clark@gmail.com>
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
Date: Tue, 29 Dec 2026 05:05:39 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] hid: hid-msi: reset_store() keeps rgb_dirty and replays
  discarded RGB
- [Medium] hid: hid-msi: reset_store() races claw_suspend() and clears
  suspended
- [Low] hid: hid-msi: rgb_retries not reset on give-up, reset_store(),
  or resync
- [Low] hid: hid-msi: claw_rgb_queue_fn() re-arms non-dirty work across
  resync
- [Low] HID: hid-msi: cfg_setup_fn() skips brightness snapshot on dirty
  RGB state
--

commit d654be7085f56c8a53ab92a3dc5d453acaf39349
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Defer RGB updates while the MCU is suspended

This patch adds resync deferral and retry handling to claw_rgb_queue_fn() so
RGB updates arriving while the MCU is suspended or re-initializing are retr=
ied
instead of dropped, and snapshots LED class colors in cfg_setup_fn() when R=
GB
state is dirty.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 7b5ee4c27508d..13c7c5386ee08 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1647,12 +1654,51 @@ static void claw_rgb_queue_fn(struct work_struct =
*work)
>  			return;
>  	}
> =20
> +	/* Pairs with smp_store_release from claw_resume and cfg_setup_fn */
> +	if (smp_load_acquire(&drvdata->resync)) {
> +		/* Re-arm until re-init finishes so a store during resync is not lost.
> +		 * Suspend owns the drain, and cfg_setup_fn re-arms the dirty store.
> +		 */
> +		if (!READ_ONCE(drvdata->suspended))
> +			queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
> +					   msecs_to_jiffies(500));
> +		return;
> +	}
> +
>  	ret =3D claw_apply_rgb_state(drvdata);
> -	if (ret =3D=3D -EBUSY)
> -		return; /* claw_resume_fn re-arms the queue on resume */
> -	if (ret)
> +	if (ret =3D=3D -EBUSY) {
> +		if (!READ_ONCE(drvdata->suspended))
> +			queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
> +					   msecs_to_jiffies(500));
> +		return;
> +	}

[Severity: Low]
Can this re-arm a non-dirty rgb_queue work item across a resync and overwri=
te
the MCU's restored ROM profile?

RGB sysfs stores such as effect_store() call mod_delayed_work() outside
frame_lock after claw_rgb_schedule_locked().  If a concurrent worker or
commit_store() flush applies the update and clears rgb_dirty before
mod_delayed_work() runs, rgb_queue stays armed with rgb_dirty false.

If reset_store() then triggers a resync, this path keeps re-arming rgb_queue
without checking rgb_dirty.  Once resync clears, claw_apply_rgb_state() runs
and overwrites the restored ROM profile using the stale pre-reset
drvdata->rgb_effect, which claw_profile_event() does not restore.

Checking smp_load_acquire(&drvdata->rgb_dirty) before re-arming and before
applying the state would avoid replaying stale updates.

> +		/* frame_lock: a store resetting the budget rules out give-up. */
> +		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +			if (drvdata->rgb_retries < 3) {
> +				drvdata->rgb_retries++;
> +				queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
> +						   msecs_to_jiffies(500));
> +				return;
> +			}
> +
> +			dev_warn(&drvdata->hdev->dev,
> +				 "Giving up on RGB update, device state is stale\n");
> +			/* Pairs with the loads in commit_store and cfg_setup_fn */
> +			smp_store_release(&drvdata->rgb_dirty, false);
> +		}

[Severity: Low]
Should drvdata->rgb_retries be reset to 0 on give-up, as well as in
reset_store() and the cfg_setup_fn() resync re-dirty path?

When the worker gives up here, rgb_retries stays at 3.  Unlike claw_resume(=
),
reset_store() does not reset rgb_retries before starting a resync, and
cfg_setup_fn() sets rgb_dirty directly when was_resync && !drvdata->rgb_ena=
bled
without clearing rgb_retries.

If the post-reset RGB write then hits a single transient error,
rgb_retries < 3 is immediately false and the worker gives up with zero
retries, leaving the MCU RGB enabled while the driver reports it disabled.

[ ... ]

> @@ -2114,11 +2162,16 @@ static void cfg_setup_fn(struct work_struct *work)
>  		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
>  		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
>  		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> -			claw_rgb_publish_locked(drvdata);
> -			/* The reload drops enabled state; push it */
> -			if (was_resync && !drvdata->rgb_enabled) {
> -				/* Pairs with the smp_load_acquire readers */
> -				smp_store_release(&drvdata->rgb_dirty, true);
> +			/* Pairs with smp_store_release from claw_rgb_schedule_locked */
> +			if (smp_load_acquire(&drvdata->rgb_dirty)) {
> +				claw_rgb_snapshot_color_locked(drvdata);
> +			} else {
> +				claw_rgb_publish_locked(drvdata);
> +				/* The reload drops enabled state; push it */
> +				if (was_resync && !drvdata->rgb_enabled) {
> +					/* Pairs with the smp_load_acquire readers */
> +					smp_store_release(&drvdata->rgb_dirty, true);
> +				}
>  			}
>  		}
>  	}

[Severity: Medium]
Does reset_store() leave rgb_dirty set so cfg_setup_fn() replays uncommitted
RGB settings that the reset was meant to discard?

reset_store() sends CLAW_COMMAND_TYPE_RESET_DEVICE and sets drvdata->resync
to reload the MCU's flash profile, without clearing rgb_dirty or canceling
rgb_queue.  If an uncommitted RGB store is pending in the 50 ms debounce or
500 ms retry window, cfg_setup_fn() sees dirty =3D=3D true, skips
claw_read_rgb_config(), snapshots the pending LED values here instead of
publishing the ROM profile, and re-queues rgb_queue to write the discarded
settings back onto the reset MCU.

[Severity: Low]
Should this dirty branch also snapshot led_cdev.brightness into
drvdata->rgb_brightness?

claw_rgb_snapshot_color_locked() copies only the three subled intensities.
If rgb_registered is true while gp_registered or commit_registered is false,
a non-resync resume runs cfg_setup_fn() with resync false.  After a prior
brightness update gave up and cleared rgb_dirty, claw_read_rgb_config()
overwrites drvdata->rgb_brightness with the stale MCU value on frame 0.

If effect_store() then sets rgb_dirty before cfg_setup_fn() reaches this
block, the dirty branch skips publishing and only snapshots color, so the
next rgb_queue run writes the stale brightness back while sysfs brightness
still reports the newer value.

[ ... ]

> @@ -2379,6 +2432,9 @@ static int claw_resume(struct hid_device *hdev, boo=
l resync)
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> +	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
> +		drvdata->rgb_retries =3D 0;
> +
>  	if (resync) {
>  		/*
>  		 * rom_mutex pins the re-check in the commit store: a sync

[Severity: Medium]
Can reset_store() race with claw_suspend() and leave cfg_resume scheduled to
clear drvdata->suspended while the USB device is suspended?

CPU0 (reset_store)                CPU1 (claw_suspend)
claw_hw_output_report(...)
                                  cancel_delayed_work_sync(&cfg_resume)
lock(&rom_mutex)
  drvdata->resync =3D true
  schedule_delayed_work(&cfg_resume, 500ms)
unlock(&rom_mutex)
                                  lock(&rom_mutex)
                                  lock(&cfg_mutex)
                                  WRITE_ONCE(drvdata->suspended, true)
                                  unlock(&cfg_mutex)
                                  unlock(&rom_mutex)
                                  cancel_delayed_work_sync(&cfg_setup)
                                  cancel_delayed_work_sync(&rgb_queue)
--- 500 ms later while still suspended ---
cfg_resume_fn()
  WRITE_ONCE(drvdata->suspended, false)  <-- breaks suspend gate

usbhid enables runtime autosuspend (.supports_autosuspend =3D 1), so
claw_suspend() can run concurrently with sysfs writes to reset.  Because
reset_store() does not check READ_ONCE(drvdata->suspended) under rom_mutex
and claw_suspend() only cancels cfg_resume before setting drvdata->suspende=
d,
cfg_resume can fire after suspend completes, clear drvdata->suspended, and
schedule cfg_setup_fn() and RGB retry traffic against a suspended USB devic=
e.

Checking drvdata->suspended under rom_mutex in reset_store() and canceling
cfg_resume again after setting suspended in claw_suspend() would close the
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229044056.6000=
35-1-derekjohn.clark@gmail.com?part=3D8
