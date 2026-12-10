Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863160;
	b=zNx/NVQvH1sfuCXr0DO/6uNPgcdUFLjSCYoX+kgvBKH2IX+8JfG92ANFgx2VoOEGOwrc
	 n6KZAKcrNrfDqI55rRBp9ErTjPN43bWpBamg0o7UiPSulFJxq/H4da0Q5Dz2m3ZGEfF/J
	 3O8xQqnOf3igSJAvCutBfdTEG5QvLXS4ytPVYRGywtezkexOsfjL/kW8e10MsgKaaiqZT
	 7z2vZv3vtK4ZHJHfRerp4mNLzO/RPErk5O4iomNEdILWmZmnsvabAZqJJwAEtJjkn1xQG
	 d0+MC6rJpUBBBVtD1VcHFRLNZYdgepOzCMFCvbrEuK2FDKkSksj9AkfvEAsU7/HVESQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h7TvAhkDO6DQD618qE5o5m704iMpVdhaUUgwD+wOc+o=;
	b=jm5KF1OTxqoNrgJUpdbNILMYtuRNAKAtSI6/TU80McO0JkUNveS9YqSIbxB6KG3mWOxp
	 /DGm8FCdjtz2hmRC1fgytJBAI2wPBm0wr1Ly7ZlNR6jvsb2j7a8dl9sVrqLAHrUybco1T
	 3bsV3A3RdUVtIykpvLyUREkNggilAT0ZNbVvYZhLPPVaxZXdkjgMY66xQzzK/2pKRT9eJ
	 TtLnF5tQM0ZC4wUHRx+BVY/O2xoQ98GyOAq8n9vTuatJR49ffkp5xeGlxHtjZxNrjuQOA
	 WlFUmDLxdG2aHZH5UZNvLzGwfJ0OoGQBeI2ihqtrg/LR3IgDTqgB2IpF/CzPDv1NR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdGK9lFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEAE606A31D;
	Thu, 10 Dec 2026 00:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdGK9lFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B2671F00936;
	Thu, 10 Dec 2026 00:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863160;
	bh=h7TvAhkDO6DQD618qE5o5m704iMpVdhaUUgwD+wOc+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZdGK9lFXbGQs7fOYRW0UFIWmTzoHs/D4Ho4LsvqcacZqE51ppPV2iiFd4XNyZkU3p
	 PWglq/zwZBcwBQO8cIn4EB2Nko+D0cckwC78/g6cnZP/dLkfkitdqTGnTmq2SKZhCK
	 ddqfQUax6efPO6BW7vsut255ArpWTnWheZ9lz824eTi4ijEDvCURbDmDJO6Bv19VoI
	 oPY2DxJuzeJG23iDkVgn9Mhjf1O/T9pzpRw7qPy8BqPAy+5JLDfDebUtFTClCLMP3X
	 3Gp8BxM8EdkIJiAww5JHZR60lVCXCW/uehY+cLc3OGPWrqvrTQ4p2q9wHGDeKY29jh
	 0XFItevWzMwQA==
Message-ID: <sashiko-outbox-259933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] HID: hid-msi: Re-init on reset during resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <9b467620b32272c95a6c06076ec10f8612994b79.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
 <9b467620b32272c95a6c06076ec10f8612994b79.1796595081.git.derekjohn.clark@gmail.com>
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
Date: Thu, 10 Dec 2026 00:39:19 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] HID: hid-msi: LED class state not refreshed on reset_resume
  resync
- [Medium] HID: hid-msi: claw_read_rgb_config() races RGB frame
  composition and writes
- [Medium] HID: hid-msi: cfg_setup_fn() clobbers post-resume rgb_enabled
  writes
- [Medium] HID: hid-msi: UAF in claw_remove() from rgb_queue re-arm race
- [Low] HID: hid-msi: spurious KOBJ_CHANGE uevents on failed resync
  retries
- [Low] HID: hid-msi: rgb_enabled resync restore gated on gamepad_ready
- [Low] HID: hid-msi: commit message misstates gamepad_mode_show()
  behavior
--

commit 2f88e850bcbc59e17b1e716b28401ddc3d49c874
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Re-init on reset during resume

This commit implements .reset_resume for hid-msi to re-read the gamepad
mode and RGB profile from the MCU after a device reset, retrying on
failure and blocking mode writes while a resync is pending.

> A resume that resets the device goes to .reset_resume, which hid-msi
> does not currently implement. The driver keeps its pre-suspend view of
> the MCU, so gamepad_mode reports a mode the MCU is not in and the next
> write pushes the stale mkeys_function back to it.

[Severity: Low]
Is this description of gamepad_mode accurate?

gamepad_mode_show() queries the MCU live via
CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE on every read before returning
drvdata->gamepad_mode, and mkeys_function_show() does the same.  It is the
cached companion field combined during writes in claw_switch_mode() (and
the cached RGB attributes) that remain stale until a read or resync.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index ad558d14416df..ecfb179e05f4d 100644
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
>  	for (i =3D 0; i < CLAW_RGB_MAX_FRAMES; i++) {
>  		scoped_guard(spinlock_irqsave, &drvdata->profile_lock)

[Severity: Medium]
Can claw_read_rgb_config() still race with RGB frame composition and writes
despite holding rom_mutex?

The RGB write path populates drvdata->rgb_frames[] in claw_apply_*() and
snapshots drvdata->rgb_frame_count, rgb_speed, and rgb_brightness in
claw_write_rgb_state() before acquiring rom_mutex.  While
claw_write_rgb_state() blocks on rom_mutex, claw_profile_event() overwrites
drvdata->rgb_frames[] with the MCU's ROM frames:

CPU0 (claw_rgb_queue_fn)          CPU1 (cfg_setup_fn)
claw_apply_chroma()
  write drvdata->rgb_frames[]
claw_write_rgb_state()
  snapshot speed, brightness
                                  claw_read_rgb_config()
                                    lock(&drvdata->rom_mutex)
  lock(&drvdata->rom_mutex)  (blocks)
                                    READ_PROFILE -> claw_profile_event()
                                      overwrite drvdata->rgb_frames[]
                                    unlock(&drvdata->rom_mutex)
  send drvdata->rgb_frames[f]  <-- sends ROM frames with new metadata

The MCU then receives mixed ROM zone data with the user's new speed,
brightness, and frame count, and a concurrent commit_store() can persist
those mixed frames to flash.

Two related gaps in this path: concurrent speed_store() or
claw_led_brightness_set() updates can be clobbered by frame 0's
claw_profile_event() ACK, and an early error return from
claw_read_rgb_config() leaves drvdata->profile_pending set to
CLAW_RGB_PENDING so a late ACK can still overwrite drvdata->rgb_frames[]
after rom_mutex is released.

[ ... ]

> @@ -1786,6 +1795,21 @@ static void cfg_setup_fn(struct work_struct *work)
> =20
>  	/* Add sysfs attributes after we get the device state */
>  try_gamepad:
> +	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr)) {

[Severity: Low]
Does gating the rgb_enabled restore on gamepad_ready leave rgb_enabled
stale on a partial resync?

If CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE fails across all retries while
claw_read_rgb_config() succeeds, claw_profile_event() reloads the ROM
profile into drvdata->rgb_frames[], rgb_speed, rgb_brightness, and
rgb_color, but drvdata->rgb_enabled stays false when cfg_setup_fn() gives
up and clears resync.

> +		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq =
context */
> +		if (smp_load_acquire(&drvdata->resync)) {
> +			/* The MCU reloaded its ROM profile on reset. The enable flag is
> +			 * driver side only, so restore the default here.
> +			 */
> +			scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
> +				drvdata->rgb_enabled =3D true;

[Severity: Medium]
Can this unconditional reset of drvdata->rgb_enabled clobber a post-resume
write to the enabled attribute?

Unlike claw_switch_mode(), neither enabled_store() nor claw_rgb_queue_fn()
checks drvdata->resync.  If userspace writes enabled=3Dfalse during the
1000 ms window between msi_reset_resume() and cfg_setup_fn(),
claw_rgb_queue_fn() writes disabled all-zero frames to MCU RAM;
cfg_setup_fn() then reads those zero frames back and sets
drvdata->rgb_enabled =3D true, leaving enabled reporting true while the LEDs
are off.  Likewise, an enabled=3Dfalse write between claw_read_rgb_config()
and this assignment is overwritten back to true before rgb_queue runs.

> +			drvdata->resync_attempts =3D 0;
> +		}
> +
> +		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq =
context */
> +		smp_store_release(&drvdata->resync, false);
> +	}

[Severity: Medium]
Does a reset_resume resync refresh drvdata->led_mc.led_cdev.brightness and
subled_info[0..2].intensity?

claw_profile_event() updates only the driver-private rgb_brightness and
rgb_color fields, and cfg_setup_fn() calls claw_rgb_seed_led_state() only
when !rgb_registered.  On reset_resume for an already-registered device,
rgb_registered is already true, so led_cdev.brightness and subled_info[]
keep their stale pre-suspend values.

Because led_cdev.brightness_get is NULL, brightness_show() and
multi_intensity_show() continue reporting stale values after KOBJ_CHANGE,
and the next RGB write pushes the stale color (via
claw_rgb_snapshot_color()) or stale brightness (via multi_intensity_store()
-> led_set_brightness()) back to the MCU.  Re-seeding the LED class state
when rgb_registered is true should take led_cdev->led_access before
drvdata->frame_lock to match claw_rgb_snapshot_color().

[ ... ]

> @@ -1840,18 +1864,37 @@ static void cfg_setup_fn(struct work_struct *work)
>  		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
>  	if (rgb_registered)
>  		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
> +
> +	/* Pairs with smp_store_release from cfg_resume_fn */
> +	if (smp_load_acquire(&drvdata->resync)) {
> +		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
> +			drvdata->resync_attempts++;
> +			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
> +		} else {
> +			dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
> +			/* Pairs with smp_load_acquire from cfg_resume_fn */
> +			smp_store_release(&drvdata->resync, false);
> +		}
> +	}
>  }

[Severity: Low]
Should KOBJ_CHANGE uevents be skipped on failed resync attempts and emitted
only after drvdata->resync is cleared?

On an already-probed device, gp_registered and rgb_registered are already
true, so failed resync attempts emit spurious KOBJ_CHANGE uevents while
drvdata->resync is still true.  Even in the give-up branch, KOBJ_CHANGE
fires before smp_store_release(&drvdata->resync, false), so a listener
woken by the uevent can still hit -EAGAIN on a gamepad_mode or
mkeys_function write.

[ ... ]

> @@ -2040,19 +2083,25 @@ static void msi_remove(struct hid_device *hdev)
>  	hid_hw_stop(hdev);
>  }

[Severity: Medium]
Can claw_remove() (called from msi_remove()) suffer a use-after-free on
drvdata if claw_led_brightness_set() re-arms rgb_queue during teardown?

In commit "HID: hid-msi: Keep RGB state in driver memory",
cancel_delayed_work_sync(&drvdata->rgb_queue) was moved ahead of
led_classdev_multicolor_unregister(&drvdata->led_mc).  Because
claw_led_brightness_set() drops registration_lock before calling
mod_delayed_work(), and LED class brightness/multi_intensity stores,
triggers, and software blink timers are only quiesced inside
led_classdev_multicolor_unregister(), an in-flight callback can re-arm
rgb_queue after cancel_delayed_work_sync() returns:

CPU0 (claw_led_brightness_set)    CPU1 (claw_remove)
lock(&drvdata->registration_lock)
check rgb_registered =3D=3D true
unlock(&drvdata->registration_lock)
(preempted)
                                  clear rgb_registered =3D false
                                  device_remove_group(..., claw_rgb)
                                  cancel_delayed_work_sync(&rgb_queue)
mod_delayed_work(..., &rgb_queue)
                                  led_classdev_multicolor_unregister()
                                  ...
                                  devres frees drvdata
claw_rgb_queue_fn()
  lock(&drvdata->registration_lock)  <-- use-after-free

Using disable_delayed_work_sync(&drvdata->rgb_queue) instead of
cancel_delayed_work_sync() would prevent late re-arming while still
preventing claw_rgb_queue_fn() from accessing a torn-down led_mc.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796595081.gi=
t.derekjohn.clark@gmail.com?part=3D5
