Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572590;
	b=NYzQ30/+FirpQ3eTo4zGq2bjc9BYFUt71imcB2+gZg3ZN+NeaeOLUIpkzg1o/JRhMpD8
	 joV8su6nsjH3y1Fbmq2cdiSePhfhYe+fPtYhJ4J+P0qL84BMwBaHZnHCyO5pLYSpGXvJP
	 LGAuCDco/MbPwu8xFqtljYRtg5UmvlfZ3SxxoDfaP08qs03wXYLkd6SJzRDYn2wJKUm4N
	 sibnepFvJoLN6do5ziYRsU24rB8BJ8H7uA9oSyGQ7cER3ibj0dP27yf9CoA0DT3sAP5C2
	 1UjOc7KlQUGdTMCqSkJyyrY8wO9e3ATRdN/xFaVYAsJJSU8JKAJ45AXLe//872PZ6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wVcFLNLwVT5DrskjWG4kg6hmN/FXsX636TpUrizvvtA=;
	b=bcD1HzHDSjU2fSnZ++xdfd/tqfhIf2TEK/xtQoblMfjuRXk7hziVpWnfnVZ0Yz3yHy4M
	 XnatusOPsReTjVuImp+UOWU4g2gUyW5PaAYUejlPMBPluxyDAsOmJRQCMfxnof84NYXrl
	 0Dth5MSqRihv2vgDhC0AwAuStX9vYoWctRY4MMY9JkwgaxNngfewwESkAcGOVQbOCpKpz
	 jnE6bvIbu4TE0G59mFWFSgF4HkaO1JQzhnugFzBNI3sDbLH2yNeJHXGNMCwod3LoVxBGC
	 lxakPDbFRpd/nuhb5AVCF4GPQJQepRcDrnkLqV0reaIR9N5S0e2qQeaRVu/Y0FFLfBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jw/7PIIM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E1E606A333;
	Fri, 18 Dec 2026 05:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jw/7PIIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B4A1F000D9;
	Fri, 18 Dec 2026 05:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572589;
	bh=wVcFLNLwVT5DrskjWG4kg6hmN/FXsX636TpUrizvvtA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jw/7PIIM3vkWRFNEPUtQr2z2xnjOYnoT6S7qBQmimjnIJihXsY6Sil2Kns972EB2X
	 Trhe6rcBb/qtOf4egpETfrCHWvdKVnUzphra4W0LMLq4CE7oWzuSGgxZgbV4+z9mJa
	 kX/lX3Vnog/eQ8nZLUseTKtKYT08fBxIUwAu5+wPgtnEjMjHVzJF28LATUmbvnCxHQ
	 NhRxQudG62B9w7fxoW9JtdU2guyQ80rTXuLXBt4O40xcUUjZoBoo75O7mDiMUpIpbc
	 a/t3Ov3gprX5Lvkw8EuPuPlBNBYQO6Eo1KrZALDtkmhwF/Q3AirYEv74WKeVpp/W55
	 AvemZMlcj/yMw==
Message-ID: <sashiko-outbox-276778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/9] HID: hid-msi: Keep RGB state in driver memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218052854.3224704-3-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
 <20261218052854.3224704-3-derekjohn.clark@gmail.com>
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
Date: Fri, 18 Dec 2026 05:43:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: hid-msi: cfg_setup_fn() overwrites RGB state without
  republishing
- [Low] HID: hid-msi: failed RGB attr rollback clobbers brightness or
  leaves LED dead
--

commit 36b5d3043d2ffb7345b26befb548334223e710e1
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Keep RGB state in driver memory

This patch keeps driver-side copies of RGB brightness and color under
frame_lock, snapshots subled intensities under led_access before composing
frames, publishes initial MCU state before LED registration, and disables
rgb_queue before unregistering the LED device in claw_remove().

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index af44e066b8df0..50c33ae6fe2cc 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1679,16 +1696,15 @@ static ssize_t speed_range_show(struct device *de=
v,
>  static DEVICE_ATTR_RO(speed_range);
> =20
>  static void claw_led_brightness_set(struct led_classdev *led_cdev,
> -				    enum led_brightness _brightness)
> +				    enum led_brightness brightness)
>  {
>  	struct led_classdev_mc *led_mc =3D container_of(led_cdev, struct led_cl=
assdev_mc, led_cdev);
>  	struct claw_drvdata *drvdata =3D container_of(led_mc, struct claw_drvda=
ta, led_mc);
> =20
> -	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
> -		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq =
context */
> -		if (!smp_load_acquire(&drvdata->rgb_registered))
> -			return;
> -	}
> +	/* LED core blink teardown hands over an unclamped value */
> +	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
> +		drvdata->rgb_brightness =3D min_t(unsigned int, brightness,
> +						led_cdev->max_brightness);
> =20
>  	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(5=
0));
>  }

[Severity: Low]
Can removing the rgb_registered check here clobber drvdata->rgb_brightness
and queue an unintended RGB write if cfg_setup_fn() rolls back?

If device_add_group() fails in cfg_setup_fn(), the unwind calls
led_classdev_multicolor_unregister(), which invokes
led_set_brightness(led_cdev, LED_OFF) because LED_RETAIN_AT_SHUTDOWN is
not set.  That runs claw_led_brightness_set() with brightness 0,
overwriting drvdata->rgb_brightness and arming rgb_queue.

In commit "HID: hid-msi: Track queued RGB state with a dirty flag and
sequence counter", claw_led_brightness_set() guards against this by
returning early when LED_UNREGISTERING is set.  However, neither
led_classdev_unregister(), led_classdev_register_ext(), nor cfg_setup_fn()
ever clears LED_UNREGISTERING, so if a later cfg_setup_fn() retry succeeds,
LED_UNREGISTERING stays set and claw_led_brightness_set() silently drops
all future brightness and color updates.  Clearing LED_UNREGISTERING before
re-registering avoids leaving the LED dead.

[ ... ]

> @@ -1775,6 +1804,8 @@ static void cfg_setup_fn(struct work_struct *work)
>  		rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
> =20
>  	if (!rgb_registered && rgb_ready) {
> +		claw_rgb_publish(drvdata);
> +
>  		ret =3D led_classdev_multicolor_register(&drvdata->hdev->dev,
>  						       &drvdata->led_mc);
>  		if (ret) {

[Severity: Low]
Can drvdata->rgb_brightness and led_cdev.brightness diverge when
cfg_setup_fn() re-runs after RGB is already registered?

If gamepad registration fails on probe while RGB registration succeeds,
cfg_resume_fn() reschedules cfg_setup_fn() on resume.  cfg_setup_fn()
unconditionally calls claw_read_rgb_config(), whose claw_profile_event()
now overwrites drvdata->rgb_brightness and drvdata->rgb_color without
updating led_mc.  Because rgb_registered is already true,
claw_rgb_publish() is skipped, leaving brightness_show() reporting the old
value while subsequent effect, enabled, or speed changes send the MCU-read
drvdata->rgb_brightness.  Skipping claw_read_rgb_config() when RGB is
already registered (or republishing under led_access) keeps both copies in
sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797555152.gi=
t.derekjohn.clark@gmail.com?part=3D3
