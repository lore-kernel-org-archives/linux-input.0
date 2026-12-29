Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520239;
	b=2hiK34aosmkTDvCgsJNL+VLwPbMV6qOv25iqWdFmuaa0SNw3ROTVIZHTOQ3HqfspXLRY
	 05c1sWQ5Qpt84nD6rCr+XJIQGA/jF1tPEAXTjuuOwJdKfCHIVXRxSk2x+pOfVXMX+rG7M
	 xFE2oWBcgNW++wrpXG7HHmwTYc3QL7ZgsGM6AtW4QRw/G9qfziYNeWyveXABEtG+8g2iI
	 e/ZEI/hPKpxkWY/iw+J/caU3/eJ/b3RLiBkY6K2TRsZNstboquRO/HPPFWGyJC6+TdpMz
	 lGtS/+QeDgIC3gsSytNWkKR7zujhxC10LUfpWdfK29egctEHFH7NZdHvbkOGwQyPyig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8AEWSObQrKEm/2N9a4Gq3fSVN2hybl2XrORoxJKFO/M=;
	b=VVjneo8glpZ1lz97TPZ7/fCARIzuFAANBAjK4AHOhh3fgvVdym2b4u+NdcCGUF82UOQm
	 lhmkvzFqQ/+oFSqoIlgk0JBGKVoRcqHU1f/vnQvCwLyXX+k37AleXFhuJbs7sP5jAvRNB
	 ZkbCvx6pmWoE5iUweSruA4uQtdMKSsfnFbG4RgSBW88iUHkXIKOwsnWktMENbICG8v8HQ
	 gKq+ooRrvgtVdrcbmggeN5+8263c9gq2ybWFEdFYK2+QaPEkEyxoXU0M/rCMqHnJ/ftQK
	 muD72m570yoZ05c/YOe5IZ72gOUFs4LIAuVaWyj6VpbKsYuQZ9LSrgfO4pnXVZbz8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z16ewGe2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D236606A31F;
	Tue, 29 Dec 2026 04:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z16ewGe2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECC611F000D9;
	Tue, 29 Dec 2026 04:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520239;
	bh=8AEWSObQrKEm/2N9a4Gq3fSVN2hybl2XrORoxJKFO/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z16ewGe2YgH2gf3MNp80RI2qnEhFzn/A3ouHTz7RQxH+8FWhERG1gNrKIUYJA9u2x
	 FEdH7CF4uCdiqU4nl5fVaG3e3hNrC+9j1/AjGbRbDjnGS1Gqw3/NToGu06C/c9rtdJ
	 HENDq8evEQC4l28ChO3xLwalshlj967PJLCtRcwZrqrX4Ncskz69p9N9s8XgfS31q9
	 AoHDfTpIIExG6Bu6MvfHzA2W29DXT7kTXBFKBRFPhywnUAQirK1ztcdU43KcHV2Y2y
	 scymr+CDa8y0OGLytlJCENadOoqGGlj6EtoP0b5T0O3pT/2DBJtFJ1YZ0w4UHPch5C
	 qXsim2T3Uetvw==
Message-ID: <sashiko-outbox-291159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/9] HID: hid-msi: Drain in-flight MCU traffic before
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261229044056.600035-8-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
 <20261229044056.600035-8-derekjohn.clark@gmail.com>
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
Date: Tue, 29 Dec 2026 04:57:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: hid-msi: reset_store() can re-arm cfg_resume after
  claw_suspend()
- [Medium] HID: hid-msi: claw_apply_rgb_state() mutates RGB state before
  resync check
- [Medium] HID: hid-msi: cfg_setup_fn() clears profile_pending without
  profile_mutex
- [Low] HID: hid-msi: profile sysfs stores omit resync re-check under
  rom_mutex
--

commit 69b7cfabef288b82786f3a26478944daad980468
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Drain in-flight MCU traffic before suspend

This patch adds a suspended flag under rom_mutex and cfg_mutex to block new
MCU commands during suspend, drains pending resume and setup work before
suspending, and switches reply timeouts from -EBUSY to -ETIMEDOUT.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index d83591a8b99a6..7b5ee4c27508d 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1013,6 +1019,9 @@ static int claw_mkey_store(struct device *dev, cons=
t char *buf, u8 mkey)
> =20
>  set_buttons:
>  	scoped_guard(mutex, &drvdata->rom_mutex) {
> +		if (READ_ONCE(drvdata->suspended))
> +			return -EBUSY;
> +
>  		ret =3D claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DA=
TA,
>  					    (u8 *)&report, sizeof(report), 25);
>  		if (ret)

[Severity: Low]
Should claw_mkey_store() also re-check drvdata->resync after taking
rom_mutex, the way commit_store() does?  Both reset_store() and
claw_resume() set resync under rom_mutex, while claw_mkey_store() only
checks it before argv_split() and before acquiring rom_mutex.  A concurrent
reset can slip in between and let CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA be
sent to a resetting MCU.  The same applies to rumble_intensity_left_store()
and rumble_intensity_right_store().

[ ... ]

> @@ -1389,7 +1404,10 @@ static int claw_write_rgb_state(struct claw_drvdat=
a *drvdata, u32 seq)
>  		report.brightness =3D drvdata->rgb_brightness;
>  	}
> =20
> -	guard(mutex)(&drvdata->rom_mutex);
> +	/* Pairs with smp_store_release from claw_resume */
> +	if (smp_load_acquire(&drvdata->resync))
> +		return -EBUSY;
> +
>  	/* Loop through (up to) 8 pages of RGB data */
>  	for (f =3D 0; f < drvdata->rgb_frame_count; f++) {
>  		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
> @@ -1583,6 +1601,10 @@ static int claw_apply_rgb_state(struct claw_drvdat=
a *drvdata)
>  	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
>  		seq =3D drvdata->rgb_seq;
> =20
> +	guard(mutex)(&drvdata->rom_mutex);
> +	if (READ_ONCE(drvdata->suspended))
> +		return -EBUSY;
> +
>  	claw_rgb_snapshot_color(drvdata);
> =20
>  	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {

[Severity: Medium]
Can claw_apply_rgb_state() clobber freshly resynced RGB state before
claw_write_rgb_state() checks drvdata->resync?

Every path into claw_write_rgb_state() goes through claw_apply_rgb_state(),
which calls claw_rgb_snapshot_color() and a claw_apply_*() helper before
reaching the resync check.  During a reset resync, claw_read_rgb_config()
drops rom_mutex while resync is still true and led_mc.subled_info still
holds the pre-reset color:

CPU0 (cfg_setup_fn)             CPU1 (claw_rgb_queue_fn)
claw_read_rgb_config()
  lock(&rom_mutex)
  ... read post-reset RGB ...
  unlock(&rom_mutex)
                                claw_apply_rgb_state()
                                  lock(&rom_mutex)
                                  claw_rgb_snapshot_color()  <-- stale color
                                  claw_apply_*()             <-- stale fram=
es
                                  claw_write_rgb_state()
                                    resync =3D=3D true -> -EBUSY
                                  unlock(&rom_mutex)
claw_rgb_publish_locked()

cfg_setup_fn() then publishes the clobbered drvdata->rgb_color and clears
resync, leaving sysfs and the MCU out of sync.  Checking drvdata->resync
next to drvdata->suspended in claw_apply_rgb_state() before
claw_rgb_snapshot_color() would avoid mutating RGB state during resync.

[ ... ]

> @@ -1962,8 +1989,14 @@ static void cfg_setup_fn(struct work_struct *work)
>  	/* Add sysfs attributes after we get the device state */
>  try_gamepad:
>  	if (rgb_ready || !drvdata->rgb_addr) {
> -		if (gamepad_ready)
> +		if (gamepad_ready) {
> +			if (was_resync) {
> +				/* Profile ACKs die with the MCU reset */
> +				scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
> +					drvdata->profile_pending =3D CLAW_NO_PENDING;
> +			}
>  			clear_resync =3D true;
> +		}
>  	}

[Severity: Medium]
Can clearing drvdata->profile_pending here without drvdata->profile_mutex
race with a concurrent profile sysfs read?

The profile show callbacks (claw_mkey_show(), rumble_intensity_left_show(),
and rumble_intensity_right_show()) check drvdata->resync before acquiring
profile_mutex, so a reader that passed that check before the reset can still
issue a READ_PROFILE once claw_read_rgb_config() releases profile_mutex:

CPU0 (cfg_setup_fn)             CPU1 (claw_mkey_show)
                                resync =3D=3D false
... reset sets resync ...
claw_read_rgb_config()
  unlock(&profile_mutex)
                                lock(&profile_mutex)
                                profile_pending =3D CLAW_M1_PENDING
                                claw_hw_output_report(READ_PROFILE)
                                  wait for reply ...
profile_pending =3D CLAW_NO_PENDING  <-- no profile_mutex
                                <IRQ> claw_profile_event() -> -EINVAL

Holding profile_mutex when clearing profile_pending (or re-checking resync
under profile_mutex in the readers) would prevent claw_profile_event() from
rejecting the reply with -EINVAL.  Separately, when cfg_setup_fn() gives up
after CLAW_RESYNC_MAX_RETRIES and sets clear_resync, it bypasses this block
and leaves any stale profile_pending uncleared.

[ ... ]

> @@ -2390,14 +2431,37 @@ static int msi_reset_resume(struct hid_device *hd=
ev)
>  static int claw_suspend(struct hid_device *hdev)
>  {
>  	struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	bool orphaned;
> =20
>  	if (!drvdata)
>  		return -ENODEV;
> =20
>  	cancel_delayed_work_sync(&drvdata->cfg_resume);
> +
> +	{
> +		guard(mutex)(&drvdata->rom_mutex);
> +		guard(mutex)(&drvdata->cfg_mutex);
> +		WRITE_ONCE(drvdata->suspended, true);
> +	}
> +
>  	cancel_delayed_work_sync(&drvdata->cfg_setup);
>  	cancel_delayed_work_sync(&drvdata->rgb_queue);

[Severity: Medium]
Can reset_store() re-arm cfg_resume after claw_suspend() has already
cancelled it and closed the suspended gate?

During USB runtime autosuspend, userspace is not frozen, so reset_store()
can run concurrently with claw_suspend().  reset_store() sends
CLAW_COMMAND_TYPE_RESET_DEVICE without holding rom_mutex, then acquires
rom_mutex without checking drvdata->suspended and unconditionally schedules
cfg_resume:

CPU0 (claw_suspend)             CPU1 (reset_store)
                                claw_hw_output_report(RESET_DEVICE)
cancel_delayed_work_sync(cfg_resume)
lock(&rom_mutex)
lock(&cfg_mutex)
drvdata->suspended =3D true
unlock(&cfg_mutex)
unlock(&rom_mutex)
...
return 0 (device suspended)
                                lock(&rom_mutex)
                                drvdata->resync =3D true
                                schedule_delayed_work(&drvdata->cfg_resume)
                                unlock(&rom_mutex)
                                ... 500ms later: cfg_resume_fn() ...
                                drvdata->suspended =3D false  <-- gate reop=
ened
                                schedule_delayed_work(&drvdata->cfg_setup)

When cfg_resume_fn() fires while the device is suspended, it clears
drvdata->suspended and schedules cfg_setup, defeating the suspend gate and
sending HID reports to a suspended device.  Checking drvdata->suspended
under rom_mutex in reset_store() before scheduling cfg_resume (or
cancelling cfg_resume again after setting suspended) would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229044056.6000=
35-1-derekjohn.clark@gmail.com?part=3D7
