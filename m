Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959654;
	b=VY5z07tQZ+Zo9ciiprMZqn9J8JPLKDotuRKXWDkurhImFPYsNE5UYaMUbIms7LZtJiOi
	 4FGK7mfgqF6seag6KlRcD99gCH2ebCquu0eus4YkUqR5jHGz72oX1RxMzzj09Rhy64jv1
	 GtGw0N0OYjFG8kp8MxSQ1SC98g4Uu7wCtW2qqi2Qw4GpIPNhqzglczQYF6ORQ8vEaQy96
	 ROIhJSfskGf9e5KyzLcAc5i/7+aKWJ8kOA5qn5pouuZotkgl+DhmuNXUnR56Iu8J8oOEi
	 yt+MFkvUWBUd6ssGvMu65CS0ez4nosnhsz9Q0MuAl6lZ++MrtKAeRgHZM6TA7rH2vyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zy6C53mt/iQqXVYLOcELPsyex+qunDyudsbSvMTWUrQ=;
	b=MJtmw10MmCAZfBvrnoQc0xK6AVksZXqMM4tzNpCIhZQr2+OGuLnt8KfE4GWUutxmHoiC
	 SHFSlA5kdOBh3/ev+7ol1OSGnw+TVCjhXytt9XkfUSt9p76DVSkKmWF8RaMS5x1vtU/Vh
	 Tw3WfZiqiKI9S1RPpbQe5DKZdw3HX/M/2aoxdxIwxv87hJ66M9sIP4cJFmX8RhnMhALxs
	 IWWBma9Bd6HVkYOFdKvHAv0Aj4RJZslr9y5OuJXcsa+1PP4m8Qob/mxpdeuvMDVz+6OID
	 dWo9gVPlkIez2b5nhdXeXSfnaDDPIKEo/moycfbtKo39Z+PxmMCuUXbMCW0jGSDXbbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UswHJG8U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E83606A325;
	Fri, 11 Dec 2026 03:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UswHJG8U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF79F1F0092B;
	Fri, 11 Dec 2026 03:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959654;
	bh=zy6C53mt/iQqXVYLOcELPsyex+qunDyudsbSvMTWUrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UswHJG8UyvMiSZmN6O4ZpDChiBtaQF/1vlVEgS9nWjJpY7+XfnIfK8SPAzLEGy0Wf
	 A4FegbofnYmJxgvSZv9ssGZEQCroLji38VkwfqyJkEAPwuwLss8HCr94zL6NFpG9Re
	 MPr//FxxTnLk/Y7pYzS4KIttxLt72hRyN80EAVmPRGyZyaoLSwGaPIRTLfpTDjsx0a
	 5lwv80R50/NZ+5gBW1zOiGaMBR7l/UtuB8WZWmCwjuKB/orUiqnmhWs4ZdHxYE1ed2
	 emOj42MHhWFuTRj8CKjffeMygbsoZV7j4WmR5ptLxKnXJYJi9T2kpoJalpYsi4evyL
	 wimoULUFmJkYA==
Message-ID: <sashiko-outbox-262511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/9] HID: hid-msi: Re-init on reset during resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211030844.1379480-6-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
 <20261211030844.1379480-6-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 03:27:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: hid-msi: cfg_setup_fn() seeds LED state after resync
  clear and uevent
- [Medium] HID: hid-msi: LED brightness writes bypass resync and race
  RGB config read
- [Low] HID: hid-msi: claw_read_rgb_config() timeout cleanup races late
  profile ACK
- [Low] HID: hid-msi: partial resync failure leaves rgb_enabled and LED
  state stale
--

commit 0a4a6680cf46f0eb3bcb0e89185069b1fd3d3de6
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Re-init on reset during resume

This commit registers a reset_resume callback to re-read the gamepad mode
and RGB profile after a device reset, blocking mode and RGB sysfs stores
with -EAGAIN while the resync is pending and publishing the refreshed RGB
state to the LED class.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 812f9ac04632d..bca285257aabf 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1254,7 +1262,8 @@ static int claw_read_rgb_config(struct hid_device *=
hdev)
>  	if (!drvdata->rgb_addr)
>  		return -ENODEV;
> =20
> -	/* Loop through all 8 pages of RGB data */
> +	/* rom_mutex keeps a concurrent commit from interleaving with these rea=
ds */
> +	guard(mutex)(&drvdata->rom_mutex);
>  	guard(mutex)(&drvdata->profile_mutex);

[Severity: Medium]
Can LED brightness or multi_intensity writes still bypass the resync gate
and race with claw_read_rgb_config()?

Neither claw_led_brightness_set() nor claw_rgb_queue_fn() checks
drvdata->resync.  A write to brightness or multi_intensity (or an active
LED trigger) during the 1000 ms delay before cfg_setup_fn() runs schedules
rgb_queue 50 ms later, pushing stale pre-suspend frames into MCU RAM before
claw_read_rgb_config() reads the reloaded ROM profile.

Taking rom_mutex inside claw_read_rgb_config() also does not prevent torn
frames when claw_rgb_queue_fn() runs concurrently, because claw_apply_*()
populates drvdata->rgb_frames[] and claw_write_rgb_state() snapshots
rgb_frame_count, rgb_speed, and rgb_brightness before acquiring rom_mutex:

CPU0                                 CPU1
claw_rgb_queue_fn()
  claw_apply_rgb_state()
    /* populates rgb_frames[] */
    claw_write_rgb_state()
      /* reads speed, brightness */
                                     claw_read_rgb_config()
                                       lock(&drvdata->rom_mutex)
      lock(&drvdata->rom_mutex)
        /* blocks */
                                       claw_profile_event()
                                         /* overwrites rgb_frames[] */
                                       unlock(&drvdata->rom_mutex)
      /* sends ROM rgb_frames[] with
         old speed and brightness */   <-- torn RGB state sent to MCU

Checking drvdata->resync in claw_rgb_queue_fn() and holding rom_mutex
across frame composition and transmission would close both windows.

>  	for (i =3D 0; i < CLAW_RGB_MAX_FRAMES; i++) {
>  		scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
> @@ -1262,8 +1271,12 @@ static int claw_read_rgb_config(struct hid_device =
*hdev)
>  		data[1] =3D (read_addr >> 8) & 0xff;
>  		data[2] =3D read_addr & 0x00ff;
>  		ret =3D claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_READ_PROFILE, da=
ta, len, 25);
> -		if (ret)
> +		if (ret) {
> +			/* A late ACK for a timed out read must not land in rgb_frames[] */
> +			scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
> +				drvdata->profile_pending =3D CLAW_NO_PENDING;
>  			return ret;
> +		}

[Severity: Low]
Can a late CLAW_COMMAND_TYPE_READ_PROFILE_ACK still write into
drvdata->rgb_frames[] after this timeout cleanup releases rom_mutex?

claw_raw_event() holds drvdata->cmd_lock across claw_profile_event(), which
reads drvdata->profile_pending under profile_lock and immediately drops
profile_lock before copying into rgb_frames[] and later resetting
profile_pending:

CPU0                                 CPU1
__claw_hw_output_report()
  /* times out, drops cmd_lock */
                                     claw_raw_event()
                                       lock(&drvdata->cmd_lock)
                                       claw_profile_event()
                                         /* reads CLAW_RGB_PENDING,
                                            drops profile_lock */
claw_read_rgb_config()
  lock(&drvdata->profile_lock)
  profile_pending =3D CLAW_NO_PENDING
  unlock(&drvdata->profile_lock)
  /* drops profile_mutex, rom_mutex */
                                         rgb_frames[f_idx] =3D ...
                                           <-- write after rom_mutex
                                         profile_pending =3D CLAW_NO_PENDING
                                           <-- clobbers next reader

Acquiring cmd_lock before profile_lock (matching claw_raw_event()'s lock
order) when clearing profile_pending would wait for any in-flight
claw_profile_event() to finish before releasing profile_mutex and
rom_mutex.

[ ... ]

> @@ -1788,6 +1817,21 @@ static void cfg_setup_fn(struct work_struct *work)
> =20
>  	/* Add sysfs attributes after we get the device state */
>  try_gamepad:
> +	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr)) {
> +		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq =
context */
> +		if (smp_load_acquire(&drvdata->resync)) {
> +			/* The MCU reloaded its ROM profile on reset. The enable flag is
> +			 * driver side only, so restore the default here.
> +			 */
> +			scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
> +				drvdata->rgb_enabled =3D true;
> +			drvdata->resync_attempts =3D 0;
> +		}
> +
> +		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq =
context */
> +		smp_store_release(&drvdata->resync, false);
> +	}

[Severity: Low]
Should restoring drvdata->rgb_enabled be gated on gamepad_ready?

If CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE fails across all retries while
claw_read_rgb_config() succeeds, cfg_setup_fn() skips this block, gives up
on resync, and still calls claw_rgb_seed_led_state() to publish the
reloaded ROM brightness and color.  drvdata->rgb_enabled then stays at its
stale pre-suspend value (such as false), so the next RGB store turns the
LEDs off.

Conversely, because claw_profile_event() updates drvdata->rgb_brightness
and drvdata->rgb_color as soon as frame 0 arrives, a partial read that
succeeds on frame 0 (or an earlier retry) before failing on the final
attempt leaves drvdata updated while skipping claw_rgb_seed_led_state(),
leaving led_cdev.brightness and multi_intensity stale.

[ ... ]

> @@ -1838,22 +1882,47 @@ static void cfg_setup_fn(struct work_struct *work)
>  	}
> =20
>  update_kobjects:
> +	/* Pairs with smp_store_release from cfg_resume_fn */
> +	if (smp_load_acquire(&drvdata->resync)) {
> +		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
> +			drvdata->resync_attempts++;
> +			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
> +			return;
> +		}
> +		dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
> +		/* Pairs with smp_load_acquire from cfg_resume_fn */
> +		smp_store_release(&drvdata->resync, false);
> +	}
> +
>  	if (gp_registered)
>  		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
>  	if (rgb_registered)
>  		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
> +
> +	if (was_resync && rgb_ready && rgb_registered) {
> +		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
> +		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
> +		claw_rgb_seed_led_state(drvdata);
> +	}

[Severity: Medium]
Can calling claw_rgb_seed_led_state() after clearing drvdata->resync and
emitting KOBJ_CHANGE expose stale LED values and clobber userspace writes?

When resync succeeds, smp_store_release(&drvdata->resync, false) unblocks
RGB sysfs stores and kobject_uevent() notifies userspace while
led_cdev.brightness and subled_info[].intensity still hold pre-suspend
values:

kworker (cfg_setup_fn)               userspace
smp_store_release(&resync, false)
kobject_uevent(..., KOBJ_CHANGE)
                                     /* reads brightness -> stale value */
                                     /* writes new brightness/color */
lock(&led_cdev.led_access)
claw_rgb_seed_led_state()            <-- overwrites new brightness/color
unlock(&led_cdev.led_access)

In addition, if rgb_registered was false on entry and the LED device was
just registered above, claw_rgb_seed_led_state() runs a second time here
while the device is already live.  Seeding an already-registered LED device
before clearing drvdata->resync and emitting KOBJ_CHANGE avoids both
problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030844.1379=
480-1-derekjohn.clark@gmail.com?part=3D5
