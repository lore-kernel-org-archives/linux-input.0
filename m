Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359301;
	b=UJWqCzAznzUnf898lHFqVExxfuFMNqgdTYrahmccPbNkMlVPNVRkNVeuhBiBlwdbpYVS
	 UaUmQF+GXpTX4sZN8PsQHDkVCTqimRlR95Upb6eFOsyb9VvlDg3F8HHSOl84y/VxY3AIk
	 mLh9zp1LNuweKH6qBDLoaO2Rmz8WBT6LsP2KJRBqkhk8rNQZdhd0J6yG13Ur7wQx82ZRy
	 /Ap9AtyzBWXOfDcNeZXyNI3zgXpov/G3ze3X5lR16gA1eUDe9hqwmT7IZXHdjS9g74PUu
	 npI8kr3d19sZ3Cql32OVwNvDKvwudOx/KS4+q/27YHRKlJHc1FgLC4/5KLXoINOJojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HmIAPQKF3CwQDka0zeuy/3+v7UpZ/fQnqShAUadhd6c=;
	b=IrmLyQX3bwl/C1acQS03yzhbARUmp6sAZMIHQjNI3ZRX+TaDYPXHUf6W713LA/ZLpxHI
	 vYuiuyrHoIzcuCKhbPrzdNsqEGhaq3JI4MqVY7FothkR2gL7CS/f0QDfL/UHYNvKPn/Aj
	 Ozq23Wv+zwk7p43lkIw0CmoRyCIZiR6IZXmobc+uz7yuHSkzzcOElyBvkno+sQKHWWZ1X
	 kyAwUKUacrjn7m69cQqaHZIBGPhOUSZpqpCTdofbU7cm6mdgiUGctrl6eVfu4dOMTs6ZZ
	 FyGApFH4QERM1q4MSZX0wk9GTSbsVkIbnBBLoo/Wz9GTO2WUk9Zjjm+L7q8tH37t7QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrOdFmOY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386E2606A31F;
	Tue, 15 Dec 2026 18:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrOdFmOY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02AD1F00936;
	Tue, 15 Dec 2026 18:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359300;
	bh=HmIAPQKF3CwQDka0zeuy/3+v7UpZ/fQnqShAUadhd6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YrOdFmOYtNplculLC+G0istnjKqgHKafob84rZFly2iSFE2FnDAiJCEU5EXypvKiU
	 0E5p3rXhBixyA/H1hTAwg2uJkutvfPiRu1uXPjl+xnWwZAAMMY3s5rFhHkYi4Cx6lh
	 q8xtU8PHVDhRepx8krzoK8L9/av251Ve9379AGoxl1af6N72UmQvjHMBM+3MzQWdG6
	 T3Q3g86T1iIxh/GDVXNA8fIuB1nsQdGj9+f4QeXx1IW5FwH1wNg4Z31RZJT/lcshRv
	 xrfOnMNvXU00SCTG5Rbvqa+WegNjDm2v/ENV4TxIFn5P/Clc1RHdh77wd6vj6s7pae
	 TIDF8KXdOseVg==
Message-ID: <sashiko-outbox-271237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/9] HID: hid-msi: Re-init on reset during resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215181251.742256-7-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <20261215181251.742256-7-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 18:28:20 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] HID: hid-msi: cfg_setup_fn() clears resync before publishing
  LED state
- [Medium] HID: hid-msi: LED brightness/multi_intensity and
  commit_store() bypass resync
- [Medium] HID: hid-msi: TOCTOU race on resync flag in mode and RGB
  sysfs stores
- [Low] HID: hid-msi: partial resync failure leaves rgb_enabled and LED
  state stale
- [Low] HID: hid-msi: drvdata->rgb_effect not re-synced on reset-resume
- [Low] HID: hid-msi: off-by-one retry limit against
  CLAW_RESYNC_MAX_ATTEMPTS
- [Low] HID: hid-msi: unused label update_kobjects in cfg_setup_fn()
- [Low] HID: hid-msi: claw_read_rgb_config() error cleanup races late
  profile ACK
--

commit 411a4ab768851392c22f411e0a94a8d929a2fbcd
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Re-init on reset during resume

This commit implements .reset_resume for hid-msi to re-read the gamepad
mode and RGB profile after a device reset, publishes the re-synced RGB
state to the LED class, and rejects mode and RGB sysfs stores with
-EAGAIN while a resync is pending.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 8426cc85983ea..0b67f94bc6a73 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -670,6 +674,10 @@ static int claw_switch_mode(struct hid_device *hdev,=
 enum claw_mode_field field,
>  	struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
>  	u8 data[2];
> =20
> +	/* Pairs with smp_store_release in cfg_setup_fn */
> +	if (smp_load_acquire(&drvdata->resync))
> +		return -EAGAIN;
> +
>  	guard(mutex)(&drvdata->cfg_mutex);
> =20
>  	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {

[Severity: Medium]
Can a runtime reset-resume set drvdata->resync between this check and
acquiring cfg_mutex and mode_lock?

usbhid enables .supports_autosuspend, so hid_reset_resume() ->
msi_reset_resume() -> claw_resume() can run while userspace sysfs writers
are unfrozen:

CPU0                              CPU1
claw_switch_mode()
  smp_load_acquire(&resync) =3D=3D 0
                                  claw_resume(..., true)
                                    smp_store_release(&resync, true)
  lock(&cfg_mutex)
  lock(&mode_lock)
  __claw_hw_output_report(...)    <-- sends stale cached paired field

effect_store(), enabled_store(), and speed_store() have the same TOCTOU
window before acquiring frame_lock, which can set rgb_dirty during a
resync and cause cfg_setup_fn() to skip claw_read_rgb_config().  Checking
drvdata->resync under the same lock that claw_resume() takes when setting
it would close this window.

[ ... ]

> @@ -1286,8 +1295,12 @@ static int claw_read_rgb_config(struct hid_device =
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
> =20
>  		read_addr +=3D CLAW_RGB_FRAME_OFFSET;
>  	}

[Severity: Low]
Does clearing drvdata->profile_pending under only profile_lock still race
with an in-flight claw_profile_event()?

claw_raw_event() holds cmd_lock across claw_profile_event(), which drops
profile_lock right after reading profile_pending and before writing
rgb_frames[]:

CPU0                              CPU1
__claw_hw_output_report()
  timeout, drops cmd_lock
                                  claw_raw_event()
                                    lock(&cmd_lock)
                                    claw_profile_event()
                                      lock(&profile_lock)
                                      profile =3D profile_pending
                                      unlock(&profile_lock)
claw_read_rgb_config()
  lock(&profile_lock)
  profile_pending =3D NO_PENDING
  unlock(&profile_lock)
  unlock(&profile_mutex)
  unlock(&rom_mutex)
                                      rgb_frames[f_idx] =3D ...  <-- late w=
rite
                                      profile_pending =3D NO_PENDING

Besides writing rgb_frames[] after rom_mutex is released, the late
profile_pending reset can clobber another reader's active profile_pending
under profile_mutex.  Taking cmd_lock before profile_lock on the error
path would drain any in-flight claw_profile_event().

[ ... ]

> @@ -1720,6 +1741,10 @@ static ssize_t speed_store(struct device *dev, str=
uct device_attribute *attr,
>  			return -ENODEV;
>  	}
> =20
> +	/* Pairs with smp_store_release in cfg_setup_fn */
> +	if (smp_load_acquire(&drvdata->resync))
> +		return -EAGAIN;
> +
>  	ret =3D kstrtouint(buf, 10, &val);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Do claw_led_brightness_set(), claw_rgb_queue_fn(), and commit_store()
bypass drvdata->resync?

While effect_store(), enabled_store(), and speed_store() reject writes
during a resync, brightness_store() and multi_intensity_store() call
claw_led_brightness_set(), which sets rgb_dirty and arms rgb_queue
without checking drvdata->resync.  That causes claw_rgb_queue_fn() to
send stale pre-suspend RGB state to the resetting MCU, and causes
cfg_setup_fn() to skip claw_read_rgb_config() and the rgb_enabled reset.

commit_store() also omits a drvdata->resync check, so it can issue
CLAW_COMMAND_TYPE_SYNC_TO_ROM while a resync is still pending and flash
stale state to MCU ROM.

[ ... ]

> @@ -1866,6 +1896,24 @@ static void cfg_setup_fn(struct work_struct *work)
> =20
>  	/* Add sysfs attributes after we get the device state */
>  try_gamepad:
> +	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr)) {
> +		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq =
context */
> +		if (smp_load_acquire(&drvdata->resync)) {
> +			/* The MCU reloaded its ROM profile on reset. The enable flag
> +			 * is driver side only, so restore the default here. A queued
> +			 * update holds a user value the MCU has not taken, keep it.
> +			 */
> +			if (!dirty) {
> +				scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
> +					drvdata->rgb_enabled =3D true;
> +			}

[Severity: Low]
Does drvdata->rgb_effect stay stale after a reset-resume?

Like rgb_enabled, rgb_effect is driver-side only and is not updated by
claw_profile_event() when re-reading the ROM profile.  If an uncommitted
effect change was made before suspend, effect_show() will continue
reporting it after reset, and the next RGB store will compose frames
using that stale effect in claw_apply_rgb_state().

> +			drvdata->resync_attempts =3D 0;
> +		}
> +
> +		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq =
context */
> +		smp_store_release(&drvdata->resync, false);
> +	}

[Severity: Low]
Can a partial resync failure leave drvdata->rgb_enabled and the LED class
out of sync with the re-read RGB state?

Restoring drvdata->rgb_enabled =3D true is gated on gamepad_ready, while
claw_rgb_publish() runs whenever was_resync && rgb_ready &&
rgb_registered.  If READ_GAMEPAD_MODE fails on all retries while
claw_read_rgb_config() succeeds on the final attempt, the reloaded ROM
color and brightness are published but rgb_enabled remains stale, so the
next RGB store can turn the LEDs off.

Conversely, because claw_profile_event() updates drvdata RGB fields in
place as soon as frame 0 arrives, if an earlier retry or frame 0 updates
drvdata before a final attempt fails, claw_rgb_publish() is skipped and
led_cdev.brightness and subled_info[] retain pre-suspend values.

[ ... ]

> @@ -1937,6 +1985,27 @@ static void cfg_setup_fn(struct work_struct *work)
>  	}
> =20
>  update_kobjects:

[Severity: Low]
This label has no remaining goto targets after commit "HID: hid-msi: Add
a commit attribute for MCU settings" switched them to try_commit, which
triggers a -Wunused-label warning (and fails builds with CONFIG_WERROR).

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

[Severity: Low]
Does comparing resync_attempts before incrementing run four attempts
instead of CLAW_RESYNC_MAX_ATTEMPTS (3)?

resync_attempts starts at 0 in claw_resume(), so attempts 1 through 3
all see resync_attempts < 3 and reschedule, giving up only on attempt 4.

> +	/* Publish before the uevents so readers that react to the change
> +	 * event already see the re-synced state.
> +	 */
> +	if (was_resync && rgb_ready && rgb_registered) {
> +		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
> +		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
> +		claw_rgb_publish(drvdata);
> +	}

[Severity: Medium]
Can claw_rgb_publish() clobber a pending or concurrent multi_intensity
update with stale drvdata->rgb_color?

multi_intensity_store() writes directly to led_mc.subled_info[] and sets
rgb_dirty via claw_led_brightness_set(), leaving drvdata->rgb_color
unchanged until claw_rgb_queue_fn() runs claw_rgb_snapshot_color().  If
rgb_dirty was already set when cfg_setup_fn() ran (for example, a write
cancelled by claw_suspend()), cfg_setup_fn() skips claw_read_rgb_config()
with rgb_ready =3D true, and claw_rgb_publish() then overwrites
subled_info[] with the stale pre-update drvdata->rgb_color right before
arming rgb_queue.

In addition, drvdata->resync is cleared earlier at try_gamepad before
claw_rgb_publish() runs:

CPU0                              CPU1
cfg_setup_fn()
  smp_store_release(&resync, 0)
                                  multi_intensity_store()
                                    lock(&led_access)
                                    subled_info[] =3D new_color
                                    unlock(&led_access)
  lock(&led_access)
  claw_rgb_publish()              <-- overwrites new_color with ROM color
  unlock(&led_access)

Publishing already-registered LED state only when the ROM was re-read,
checking rgb_dirty under both led_access and frame_lock, and clearing
drvdata->resync afterward would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215181251.7422=
56-1-derekjohn.clark@gmail.com?part=3D6
