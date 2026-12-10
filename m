Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862896;
	b=BrbrkZgClEp0QGEBDaFfGj+f1bc7qRRfTZsw+EKrZhT/6XkKnDk9G9BD2aXPQPOyXfXJ
	 D8XhLmlkkODpwk5IXsa4Q4datWA3uWEIAA+EcgDvq1PFKha6SSf9Jqpe0/UBU/e7cHhxw
	 xgxpCzqTLd54RJNkqNMspWKEGqQP5/tcMmXo8RoAxGW2/QXIqwrzXz4HSHlBBRffZ3rNu
	 b+bBJcoDEL0+RoETSBRHEChqOaFZlb9J9t19MfIp4gbzSc5iD3fSdRx7aB9Bo57IXM3Ci
	 smG3w/ZmoENgB9B3OZM53Pwp3XoNoo8ZsrvDQsEOdXWCluDWmPhsx6hXPdEVYW1l5AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jWYiqm1XjJ3xsIkSjsS0kKLubKfgp7AOoSDNNnMqxnU=;
	b=fbECQNUlnFWVkFLcZqXRTnXK+DhwsowtyGbgungQB47SPfO14pmW5Q78MksgNxqYBkKB
	 XOQZZFEos3lZR96O98o4RLlKRQe18QEl8taGhzd/q3MrH6Q5qkLbPev8J9JcS91Xtaj+Q
	 qW6zeHtgS8sFZWN2Fj7l+srtUjt/vQz+tJxInMbrWEF4vteOGliXemJ0fl5WWOKEA71Fb
	 jT+u858b/HMrovJAJtYqBmmWoFQxZGIqY3KKBlfMBfy0TIlNxdWcWU8B0Gyvc4VwkQI8O
	 IW3YjQ1fkdNOZ2yTzQqCWuUkR23re5k5Qq7wFXY5UUF25osNNS810yxUrWee2o5gv4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6Qfha1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7982606A329;
	Thu, 10 Dec 2026 00:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6Qfha1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24C261F0092B;
	Thu, 10 Dec 2026 00:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862896;
	bh=jWYiqm1XjJ3xsIkSjsS0kKLubKfgp7AOoSDNNnMqxnU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B6Qfha1mIOPuEVFw0AtSIeZ1DvMgXIIWi5o9ftOg4X9Dus1Oyg4d5aRqQsH+ih54v
	 dZZ3H4IeVVarWj8G/n4ymV405R5uegyuOuVHU51R8yKMlFwEgkvapuUwcxkNmIGFMA
	 fquc1wf7Ef2q/utdgmjGR/Sxh2sIsdgrU5GyKfWQz/DXxGuhZr0YedrwjXjL4f2NOI
	 xuNK1bO5UdESqqmHRVeE+6Gorsdv7VraoqRNHNsnOC65TbHWu/sau+1l2dbFoofP0z
	 RI17EPHr8WUymfItbw2TOrxZCPP4etVHBXTyIPpoZFTwKZXAm3HIbrn0FfRE2dvH+C
	 r8K+zSx18VyQQ==
Message-ID: <sashiko-outbox-259929@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] HID: hid-msi: Defer RGB updates while the MCU is
 suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <cdde45dd49be00dcbf7afcd52acdd77dbbfb541a.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
 <cdde45dd49be00dcbf7afcd52acdd77dbbfb541a.1796595081.git.derekjohn.clark@gmail.com>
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
Date: Thu, 10 Dec 2026 00:34:55 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] HID: hid-msi: late rgb_gen snapshot in claw_write_rgb_state()
  loses updates
- [Medium] HID: hid-msi: cfg_setup_fn() resets rgb_enabled to true when
  rgb_dirty is set
- [Medium] HID: hid-msi: TOCTOU race in cfg_setup_fn() overwrites
  concurrent RGB updates
- [Medium] HID: hid-msi: rgb_queue clears rgb_dirty before pending
  resync completes
- [Medium] HID: hid-msi: use-after-free in claw_remove() cancelling
  rgb_queue early
- [Medium] HID: hid-msi: reset-resume resync leaves led_mc brightness
  and color stale
- [Low] HID: hid-msi: replay paths bump rgb_gen via claw_rgb_schedule()
--

commit b113f2ae486a429aa0cbe595a3bd2fe324c530b0
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Defer RGB updates while the MCU is suspended

This commit tracks pending RGB updates with a dirty flag and generation
counter so updates queued during suspend or resume are replayed instead of
being dropped, skips RGB read-back during setup when state is dirty, and
rejects ROM commits with -EAGAIN while RGB writes are pending.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 7490d8f4f192f..83b0d02f78444 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1301,6 +1307,7 @@ static int claw_write_rgb_state(struct claw_drvdata=
 *drvdata)
>  	struct claw_rgb_report report =3D { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0=
x00,
>  			drvdata->rgb_frame_count, 0x09, 0, 0 };
>  	u16 write_addr =3D drvdata->rgb_addr;
> +	u32 gen;
>  	int f, ret;
> =20
>  	if (!drvdata->rgb_addr)
> @@ -1312,6 +1319,7 @@ static int claw_write_rgb_state(struct claw_drvdata=
 *drvdata)
>  	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
>  		report.speed =3D drvdata->rgb_speed;
>  		report.brightness =3D drvdata->rgb_brightness;
> +		gen =3D drvdata->rgb_gen;
>  	}
> =20
>  	guard(mutex)(&drvdata->rom_mutex);
> @@ -1329,13 +1337,25 @@ static int claw_write_rgb_state(struct claw_drvda=
ta *drvdata)
>  		/* Serialize the rgb_report and write it to MCU */
>  		ret =3D claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_WRITE_P=
ROFILE_DATA,
>  					    (u8 *)&report, sizeof(report), 25);
> -		if (ret)
> +		if (ret) {
> +			/* Pairs with smp_load_acquire from cfg_resume_fn */
> +			smp_store_release(&drvdata->rgb_dirty, true);
>  			return ret;
> +		}
> =20
>  		/* Increment the write addr by the offset for the next frame */
>  		write_addr +=3D CLAW_RGB_FRAME_OFFSET;
>  	}
> =20
> +	/* An update queued during the loop needs another pass, and a suspend
> +	 * that cancels the work item replays a dirty flag on resume.
> +	 */
> +	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +		if (drvdata->rgb_gen =3D=3D gen)
> +			/* Pairs with smp_load_acquire from cfg_resume_fn */
> +			smp_store_release(&drvdata->rgb_dirty, false);
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Is rgb_gen sampled too late here?

claw_apply_rgb_state() snapshots rgb_color, rgb_enabled, and rgb_effect
and builds rgb_frames[] before calling claw_write_rgb_state().  A
concurrent store can advance rgb_gen in that window:

CPU0 (rgb_queue)                    CPU1 (effect_store)
claw_apply_rgb_state()
  snapshot color, enabled, effect
  claw_apply_*() -> build frames
                                    drvdata->rgb_effect =3D new
                                    claw_rgb_schedule()
                                      rgb_gen++  (N -> N+1)
                                      rgb_dirty =3D true
                                      mod_delayed_work(..., 50ms)
  claw_write_rgb_state()
    gen =3D drvdata->rgb_gen  (N+1)
    write stale frames to MCU
    drvdata->rgb_gen =3D=3D gen  (true)
    rgb_dirty =3D false  <-- clears dirty for N+1

If claw_suspend() then cancels rgb_queue during the 50 ms window,
cfg_resume_fn() sees rgb_dirty as false and never replays the new effect.
A concurrent commit_store() also sees rgb_dirty as false and flashes the
stale profile to ROM instead of returning -EAGAIN.

In addition, claw_rgb_schedule() sets rgb_dirty =3D true outside frame_lock
after releasing it from drvdata->rgb_gen++, so an interleaved
claw_write_rgb_state() can observe the new generation and clear rgb_dirty
before claw_rgb_schedule() flips it back to true.

Sampling rgb_gen under frame_lock at the start of claw_apply_rgb_state()
(passing it into claw_write_rgb_state()) and setting rgb_dirty =3D true
under frame_lock alongside rgb_gen++ in claw_rgb_schedule() would close
both windows.

[ ... ]

> @@ -1741,7 +1772,7 @@ static void claw_led_brightness_set(struct led_clas=
sdev *led_cdev,
>  	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
>  		drvdata->rgb_brightness =3D brightness;
> =20
> -	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(5=
0));
> +	claw_rgb_schedule(drvdata);
>  }

[Severity: Medium]
Can claw_led_brightness_set() re-arm drvdata->rgb_queue after
claw_remove() cancels it, causing a use-after-free?

Commit "HID: hid-msi: Keep RGB state in driver memory" moved
cancel_delayed_work_sync(&drvdata->rgb_queue) ahead of
led_classdev_multicolor_unregister(&drvdata->led_mc) in claw_remove().
Because claw_led_brightness_set() drops registration_lock before calling
claw_rgb_schedule(), an in-flight LED callback can re-arm rgb_queue before
devres frees drvdata:

CPU0 (claw_remove)                  CPU1 (claw_led_brightness_set)
                                    check rgb_registered (true)
                                    unlock registration_lock
rgb_registered =3D false
device_remove_group(...)
cancel_delayed_work_sync(rgb_queue)
                                    claw_rgb_schedule()
                                      mod_delayed_work(rgb_queue, 50ms)
led_classdev_multicolor_unregister()
... devm frees drvdata ...
                                    rgb_queue timer fires <-- use-after-free

Using disable_delayed_work_sync(&drvdata->rgb_queue) in claw_remove()
prevents late claw_rgb_schedule() calls from re-arming the timer while
still stopping rgb_queue before led_classdev_multicolor_unregister().

[ ... ]

> @@ -1803,6 +1835,13 @@ static void cfg_setup_fn(struct work_struct *work)
>  	gamepad_ready =3D true;
> =20
>  prep_rgb:
> +	/* Pairs with smp_store_release from claw_rgb_schedule */
> +	dirty =3D smp_load_acquire(&drvdata->rgb_dirty);
> +	if (dirty) {
> +		rgb_ready =3D true;
> +		goto try_gamepad;
> +	}
> +
>  	ret =3D claw_read_rgb_config(drvdata->hdev);
>  	if (ret) {
>  		dev_err(&drvdata->hdev->dev,

[Severity: Medium]
When cfg_setup_fn() skips claw_read_rgb_config() because rgb_dirty is
true, does try_gamepad still overwrite drvdata->rgb_enabled back to true?

drivers/hid/hid-msi.c:cfg_setup_fn() {
    ...
try_gamepad:
	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr)) {
		if (smp_load_acquire(&drvdata->resync)) {
			scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
				drvdata->rgb_enabled =3D true;
			drvdata->resync_attempts =3D 0;
		}
    ...
}

If userspace disables RGB via enabled_store() while suspended and the
device wakes through msi_reset_resume(), cfg_setup_fn() skips the MCU
read-back, sets drvdata->rgb_enabled =3D true anyway, and then replays that
state via claw_rgb_schedule(), turning the LEDs back on.  Restoring
drvdata->rgb_enabled =3D true only when !dirty would preserve a pending
disable.

[Severity: Medium]
Can an RGB sysfs store racing with claw_read_rgb_config() have its new
values overwritten by stale MCU ROM data?

On reset-resume of an already-registered device, cfg_resume_fn() clears
drvdata->suspended before cfg_setup_fn() runs, so RGB sysfs stores are
active while claw_read_rgb_config() reads 8 frames from the MCU:

CPU0 (cfg_setup_fn)                 CPU1 (speed_store)
dirty =3D rgb_dirty  (false)
claw_read_rgb_config()
  lock rom_mutex, profile_mutex
  send READ_PROFILE (frame 0)
                                    drvdata->rgb_speed =3D new
                                    claw_rgb_schedule()
                                      rgb_dirty =3D true
  claw_profile_event()
    drvdata->rgb_speed =3D old  <-- overwrites new speed
rgb_dirty is true -> replay old

The same window also affects rgb_frames[]: if rgb_queue runs while
claw_read_rgb_config() holds rom_mutex, claw_apply_*() populates
rgb_frames[] before claw_write_rgb_state() blocks on rom_mutex, allowing
claw_profile_event() to overwrite frames in rgb_frames[] that
claw_write_rgb_state() then writes to the MCU and marks clean.

[ ... ]

> @@ -1883,6 +1922,13 @@ static void cfg_setup_fn(struct work_struct *work)
>  	if (rgb_registered)
>  		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);

[Severity: Medium]
On a reset-resume resync when rgb_registered is already true and
rgb_dirty is false, do led_mc brightness and subled_info intensities stay
stale?

claw_rgb_seed_led_state() is only called under if (!rgb_registered &&
rgb_ready).  After claw_read_rgb_config() reloads the MCU ROM profile into
drvdata->rgb_brightness and drvdata->rgb_color, userspace reads of
brightness and multi_intensity still report the pre-reset values, and the
next speed or effect update calls claw_rgb_snapshot_color(), which copies
the stale subled_info intensities back into drvdata->rgb_color and pushes
them to the MCU.

> +	if (rgb_ready) {
> +		/* Pairs with smp_store_release from claw_rgb_schedule */
> +		dirty =3D smp_load_acquire(&drvdata->rgb_dirty);
> +		if (dirty)
> +			claw_rgb_schedule(drvdata);
> +	}
> +
>  	/* Pairs with smp_store_release from cfg_resume_fn */
>  	if (smp_load_acquire(&drvdata->resync)) {
>  		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {

[Severity: Medium]
Should cfg_setup_fn() hold off scheduling rgb_queue while drvdata->resync
is still true?

If READ_GAMEPAD_MODE fails on the first resync attempt while rgb_dirty is
true (for example, a pending enabled=3Dfalse update), cfg_setup_fn() calls
claw_rgb_schedule() for 50 ms out while rescheduling itself for 1000 ms
later.  rgb_queue writes the all-zero disabled frames and clears
rgb_dirty, so the cfg_setup_fn() retry sees dirty as false, reads those
black frames back into drvdata->rgb_color, and resets drvdata->rgb_enabled
to true.

An RGB store arriving during the 500 ms gap between cfg_resume_fn()
clearing drvdata->suspended and cfg_setup_fn() running triggers the same
read-back and rgb_enabled overwrite.

[ ... ]

> @@ -1918,6 +1967,8 @@ static void cfg_resume_fn(struct work_struct *work)
> =20
>  	if (resync || !gp_registered || !rgb_registered)
>  		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
> +	else if (rgb_dirty)
> +		claw_rgb_schedule(drvdata);
>  }

[Severity: Low]
Should replay paths in cfg_resume_fn() and cfg_setup_fn() queue rgb_queue
without calling claw_rgb_schedule()?

Because claw_rgb_schedule() unconditionally increments rgb_gen and forces
rgb_dirty =3D true, a replay running concurrently with an active write can
defeat the generation check:

CPU0 (cfg_resume_fn)                CPU1 (rgb_queue)
drvdata->suspended =3D false
unlock rom_mutex
rgb_dirty =3D true
                                    claw_write_rgb_state()
                                      gen =3D drvdata->rgb_gen  (N)
                                      write frames to MCU
claw_rgb_schedule()
  rgb_gen++  (N -> N+1)
  rgb_dirty =3D true
  mod_delayed_work(rgb_queue, 50ms)
                                      drvdata->rgb_gen =3D=3D gen  (false)
                                      rgb_dirty stays true  <-- spurious

This schedules a duplicate multi-frame USB write and can cause a
concurrent commit_store() to fail with -EAGAIN even though the MCU already
has the latest RGB state.  Replay paths only need to queue rgb_queue
without bumping rgb_gen or overwriting rgb_dirty.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796595081.gi=
t.derekjohn.clark@gmail.com?part=3D7
