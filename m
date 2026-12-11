Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959616;
	b=dkRO67TwkUx2aiK0g8vjE1useF8P4deZi92uxcdjryRTbWu2hhSV46pNz9yMo0/nLeE+
	 6/p/M5X4cbp0rsZsNS+PuQ1octw4qPe8NWbYWLZ2XLzQ7m6mU5S06OrpOD9x2BJ9DxQCS
	 kz0wqCW9ThZxUYZfOlpv7uyuJsfwrRbJd/QevAjzO2QayW1nkfMfOtSsWO92P8ZtCcQ5o
	 mPz5qFLJkk0r3dztEm6xOVT9xgfE64GVljAuYwvUra/DwwJhcLLwJt5mplrYj/A3nRS0a
	 OJHC3MGSz5RtSjXV2l+QaaM3R8ALhha6jzbswif7BDGFztnCrimwu5FN27ODnJ+DXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sQDor8AdBMkuIW8vB7ePBMS2RMzjIOgY5sIR9RasJfw=;
	b=cTtVtka/CoCvkhD8eP7Kx8ky5OW6nUX8A02SN/snnBCkVPz4C1LzUiTk1lZddvUVu6ZC
	 7Si+y8nF1W4aSdHhYhPJG2o0PSvTrewnrSqyQcBADkuLt4bOT8OMbj7QYpqUs5XB9wm9a
	 LGjzPuPdLpvDT56Yq90WXKrYQLC2sbZ4oY8SIHjqp2jotzxzi1ELa06b/wQ3eGLB8KhP0
	 TXTWFviZoq0G77ynsKha+BH4+dNIPqk6KwEM5ZlwdaS5gZOHUCkZsuPavYftkCt5lXX4B
	 zTybZfTz55ZFEcQAFjXxEU9byfFH+b/zGZnUkPYNUOA2wy2+/BZ7FbgkT0c1t8XY2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbUYktn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8A2606A325;
	Fri, 11 Dec 2026 03:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbUYktn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64191F00A04;
	Fri, 11 Dec 2026 03:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959616;
	bh=sQDor8AdBMkuIW8vB7ePBMS2RMzjIOgY5sIR9RasJfw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KbUYktn6zlddxO5Vu1bXt9O8WxCV2R/aocjb2HmorBoYf+ru1YZLkoVa14gNmqDhd
	 tMT48qsA3E8sFui1FABehOl7EQdf1CHNyQu00/N88rog0wST4trgQ5mpeZcPvCUcka
	 mWxWMo0IQZl3mFTTW8ApSxZINR321/ONy74FOHR/fRq/fBihvlA/c0WpadGg1RyFI8
	 5WoUrym650GZ4dUd+RlBDs9d31X3s6iI0TL5BfMoZ3+hSmIt9BKY6TjOXhgvMycXj+
	 yn8bUT2VKE/igcPvtUlTCNHgauVHLGSnvJi5kmmkIB2vkZIcrVgv7wTHBUFTQ1MOSR
	 yfBMIhvtImpCg==
Message-ID: <sashiko-outbox-262506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] HID: hid-msi: Defer RGB updates while the MCU is
 suspended
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211030844.1379480-8-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
 <20261211030844.1379480-8-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 03:26:55 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] HID: hid-msi: cfg_setup_fn() clobbers dirty multi_intensity
  state on resync
- [Medium] HID: hid-msi: rgb_queue clears rgb_dirty during resync delay
  before setup
- [Medium] HID: hid-msi: claw_read_rgb_config() races RGB stores and
  frame composition
- [Medium] HID: hid-msi: failed RGB write wedges commit_store() on
  -EAGAIN
- [Low] HID: hid-msi: unmarked suspended writes race READ_ONCE() in
  cfg_setup_fn()
- [Low] HID: hid-msi: split frame_lock in RGB stores and
  claw_rgb_schedule()
--

commit 3cc5e3e4e08bb0b748f54b842d4b310ec2fbffec
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Defer RGB updates while the MCU is suspended

This patch tracks pending RGB updates with a generation counter and dirty
flag so updates queued during suspend or resume are replayed instead of
dropped, and makes commit_store() return -EAGAIN while RGB state is dirty.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index f8ffb6e0067de..52550c42321b5 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1333,13 +1339,25 @@ static int claw_write_rgb_state(struct claw_drvda=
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

[Severity: Medium]
Can a transient frame-write error wedge commit_store() on -EAGAIN
indefinitely?

When claw_hw_output_report() fails with a non-suspend error such as
-ETIMEDOUT or -EIO, drvdata->rgb_dirty is set to true and
claw_rgb_queue_fn() logs the error without rescheduling
drvdata->rgb_queue.  With the work item idle, flush_delayed_work() in
commit_store() is a no-op and every retry returns -EAGAIN, blocking flash
commits until another RGB attribute is written or the device suspends and
resumes.

Retrying the write in commit_store() when rgb_dirty is still set, or
rescheduling a bounded retry in claw_rgb_queue_fn(), would let userspace
recover from a transient transfer failure.

[ ... ]

> @@ -1542,10 +1567,24 @@ static void claw_rgb_queue_fn(struct work_struct =
*work)

[ ... ]

> +static void claw_rgb_schedule(struct claw_drvdata *drvdata)
> +{
> +	/* One section, so no writer sees the new generation before the
> +	 * dirty store.
> +	 */
> +	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +		drvdata->rgb_gen++;
> +		/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
> +		smp_store_release(&drvdata->rgb_dirty, true);
> +	}
> +
> +	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(5=
0));
> +}
> +
>  static ssize_t effect_store(struct device *dev,
>  			    struct device_attribute *attr,
>  			    const char *buf, size_t count)
> @@ -1572,7 +1611,7 @@ static ssize_t effect_store(struct device *dev,
>  	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
>  		drvdata->rgb_effect =3D ret;
> =20
> -	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(5=
0));
> +	claw_rgb_schedule(drvdata);
> =20
>  	return count;
>  }

[Severity: Low]
Why is frame_lock dropped between updating the RGB field and bumping
rgb_gen and rgb_dirty in claw_rgb_schedule()?

All four callers (effect_store(), enabled_store(), speed_store(), and
claw_led_brightness_set()) release frame_lock and immediately re-acquire
it on the next line.  In the gap between the two lock sections, the new
value is visible to readers while rgb_dirty is still false:

CPU0                              CPU1
effect_store()
  lock(frame_lock)
  drvdata->rgb_effect =3D ret
  unlock(frame_lock)
                                  commit_store()
                                    flush_delayed_work(&rgb_queue)
                                    rgb_dirty =3D=3D false
                                    SYNC_TO_ROM  <-- commits stale RAM
  claw_rgb_schedule()
    lock(frame_lock)
    drvdata->rgb_gen++
    rgb_dirty =3D true
    unlock(frame_lock)

An in-flight claw_apply_rgb_state() can also sample the old rgb_gen with
the new field and trigger an extra write pass, and every caller pays a
redundant spin_lock_irqsave() round-trip.  Updating rgb_gen and rgb_dirty
inside the caller's frame_lock section before calling mod_delayed_work()
closes the window and avoids the extra lock cycle.

[ ... ]

> @@ -1825,6 +1864,13 @@ static void cfg_setup_fn(struct work_struct *work)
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

[Severity: Medium]
Can concurrent RGB updates race with claw_read_rgb_config() after this
unlocked rgb_dirty check?

claw_read_rgb_config() holds rom_mutex across eight READ_PROFILE
transfers, and each ACK runs claw_profile_event() to overwrite
drvdata->rgb_frames[] (and for frame 0, rgb_speed, rgb_brightness, and
rgb_color) without checking rgb_dirty or advancing rgb_gen.  Because
claw_apply_*() populates drvdata->rgb_frames[] before
claw_write_rgb_state() takes rom_mutex, a concurrent rgb_queue pass can
send a torn mix of new and ROM frames and mark state clean:

kworker (cfg_setup_fn)            kworker (claw_rgb_queue_fn)
dirty =3D=3D false
claw_read_rgb_config()
  lock(rom_mutex)
  READ_PROFILE frame 0..3
                                  claw_apply_rgb_state()
                                    gen =3D drvdata->rgb_gen
                                    fill drvdata->rgb_frames[]
                                    claw_write_rgb_state()
                                      lock(rom_mutex)  (blocks)
  <irq> claw_profile_event()
    overwrites rgb_frames[4..7]
  unlock(rom_mutex)
                                      writes torn rgb_frames[] to MCU
                                      rgb_gen =3D=3D gen -> rgb_dirty =3D f=
alse

Once rgb_dirty is cleared, commit_store() can flash those corrupted
frames to ROM.

In addition, a brightness or speed store arriving before frame 0's ACK is
overwritten by claw_profile_event(), and cfg_setup_fn() still uses its
stale local dirty =3D=3D false to reset drvdata->rgb_enabled to true.

[ ... ]

> @@ -1923,6 +1972,13 @@ static void cfg_setup_fn(struct work_struct *work)
>  	if (rgb_registered)
>  		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
> =20
> +	/* Arming through claw_rgb_schedule here would bump the
> +	 * generation and force a second pass.
> +	 */
> +	if (rgb_ready && smp_load_acquire(&drvdata->rgb_dirty))
> +		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
> +				 msecs_to_jiffies(50));
> +
>  	if (was_resync && rgb_ready && rgb_registered) {
>  		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
>  		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);

[Severity: Medium]
Will claw_rgb_seed_led_state() clobber pending multi_intensity updates on
resync?

multi_intensity_store() stores new colors only in subled_info[] and calls
claw_led_brightness_set() -> claw_rgb_schedule(), leaving
drvdata->rgb_color stale until claw_rgb_snapshot_color() runs.

If claw_suspend() cancels rgb_queue before the 50 ms timer fires,
cfg_setup_fn() skips claw_read_rgb_config(), re-arms rgb_queue, and then
calls claw_rgb_seed_led_state() unconditionally, overwriting subled_info[]
with the stale drvdata->rgb_color.  When rgb_queue fires 50 ms later, it
snapshots and writes that old color to the MCU and clears rgb_dirty.

A concurrent multi_intensity or brightness store arriving during
cfg_setup_fn() is likewise overwritten unless rgb_dirty is re-checked under
led_access and frame_lock before seeding.  Separately, kobject_uevent() is
emitted before claw_rgb_seed_led_state() refreshes the LED state.

[ ... ]

> @@ -1934,7 +1990,7 @@ static void cfg_resume_fn(struct work_struct *work)
>  {
>  	struct delayed_work *dwork =3D container_of(work, struct delayed_work, =
work);
>  	struct claw_drvdata *drvdata =3D container_of(dwork, struct claw_drvdat=
a, cfg_resume);
> -	bool gp_registered, rgb_registered, resync;
> +	bool gp_registered, rgb_registered, resync, rgb_dirty;
> =20
>  	scoped_guard(mutex, &drvdata->rom_mutex)
>  		scoped_guard(mutex, &drvdata->cfg_mutex)
>  			drvdata->suspended =3D false;

[Severity: Low]
Should writes to drvdata->suspended use WRITE_ONCE() to pair with
READ_ONCE(drvdata->suspended) in cfg_setup_fn()?

claw_suspend() sets drvdata->suspended =3D true with a plain write before
cancel_delayed_work_sync(&drvdata->cfg_setup), racing with the lockless
READ_ONCE(drvdata->suspended) in cfg_setup_fn() under KCSAN.  Using
WRITE_ONCE() in both claw_suspend() and cfg_resume_fn() avoids the data
race.

[ ... ]

> @@ -1952,6 +2011,9 @@ static void cfg_resume_fn(struct work_struct *work)
> =20
>  	if (resync || !gp_registered || !rgb_registered)
>  		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
> +	else if (rgb_dirty)
> +		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
> +				 msecs_to_jiffies(50));
>  }

[Severity: Medium]
Can rgb_queue run during the 500 ms resync delay and clear rgb_dirty
before cfg_setup_fn() executes?

cfg_resume_fn() clears drvdata->suspended 500 ms before cfg_setup_fn()
runs, while drvdata->resync is still true.  claw_led_brightness_set()
does not check resync, and neither claw_rgb_queue_fn() nor
claw_write_rgb_state() defers while resync is set:

kworker (resume / setup)          CPU1 / kworker (rgb_queue)
cfg_resume_fn()
  drvdata->suspended =3D false
  schedule cfg_setup (+500 ms)
                                  claw_led_brightness_set()
                                    claw_rgb_schedule() (+50 ms)
                                  claw_rgb_queue_fn()
                                    claw_write_rgb_state()
                                      writes frames to MCU
                                      rgb_dirty =3D false  <-- clears dirty
cfg_setup_fn()
  dirty =3D=3D false
  claw_read_rgb_config()
  drvdata->rgb_enabled =3D true

If RGB was disabled before suspend, the early write sends an all-zero
frame to frame 0, so cfg_setup_fn() reads (0, 0, 0) back into
drvdata->rgb_color and subled_info[] while resetting rgb_enabled to true.
Deferring claw_rgb_queue_fn() (or claw_write_rgb_state()) while
drvdata->resync is set keeps rgb_dirty intact until cfg_setup_fn() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030844.1379=
480-1-derekjohn.clark@gmail.com?part=3D7
