Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959649;
	b=pnQQPHXfLAeXfXQLTHQ9g0BRROO5FRWco0ZMEGG0S1TYV06YW0LoaWF/ft3XH8f7STLK
	 7B+VtckmZSYCOUNfg2zWoUULwmPR9+CT6NCD2e8DIXhSESsWqRYZ5vwIFNTX/pewYMkc6
	 6bfyzr69EaSAkvoytpHquxhbhouENXGqJgQXGa8QU/Rt8v/TrYf6lus8Duu5KMFkayujs
	 OfomUi0BE7PCbQ8SdpW4jiqW4qdjMuAoQsepS3qaBdKWRW8Pv7Kc60qPx9oGC9Sy8iTue
	 5sG0ejvx4KB04d3iNl1HbqfeWgoZz1ewh0ia3PwI26sbMZ+NZIJ//Mcj8VbThuPSAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SSLCFzepH5jA6yGbe/iHp8x9CWTcntLGGzEQ7HhJYkI=;
	b=GuDHxmK/Dx3f+xHohTZo3nVAq1s+bD+d1wRNTKqLSP+pLMw7YyXNeWjq/N1KMQKv/V1x
	 ZyJ8+9BJuvzNZ+GE6xprDQZpC9O7gooYTXUMri+8z1yKQseq3Va+ITAchyyFrqf3dBDcz
	 qZTaJZOoSaA0OLG8eXJkHf2gtLYD5Yb8Oac5drDfM+HUppwLRPOOLRqWOSThoyNvwpkY3
	 jp0E2rv6aBkvw5TnD3pvL9/rbzr/J+UJVYG2QfLqW+jrvD1c0xPRXkKaj5tTKjbpbU+mL
	 chuGIf0pA7ha3LU3QtXSkuRUIxLA2oX2xcrL4nmtYryUF+KIqG2AEqfO5mmnPzFW0jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2SVujvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56A7606A31A;
	Fri, 11 Dec 2026 03:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2SVujvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448701F0092B;
	Fri, 11 Dec 2026 03:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959648;
	bh=SSLCFzepH5jA6yGbe/iHp8x9CWTcntLGGzEQ7HhJYkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W2SVujvgjwDD0s6Hl+Sb0uQA0q/4JB1+4wqX1twXDoEyuGYuVfTLiqq6E9IxEQ7aI
	 S5KeknDwXUh44UbJg9y/4ySc0RgZfTjqZgADoQj9vyNOiXMJm9FwsUIepsuTw/K+oR
	 A73lsMMtxiMXHEPz2USZHcmuv6Cxdo43sQXxcA2JSFuBkuRMZLuR3zT+UYfmGSjGY9
	 u6JlGDkFuKQp8PmLLJMtGY/1b2fe9DI9XET5mQULMZIT0yXxd+CPi9N3ua+yTQ63UR
	 fRh+rbqgsUWC39MlbRx+fK2u6zKoByxz+6mjAXQDVdfj4nB7Wznlv1zmFADDfdbE4E
	 uyfqxgoRZqwvQ==
Message-ID: <sashiko-outbox-262509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/9] HID: hid-msi: Keep RGB state in driver memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211030844.1379480-5-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
 <20261211030844.1379480-5-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 03:27:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: hid-msi: early brightness writes dropped before
  rgb_registered is set
- [Medium] HID: hid-msi: post-registration LED seeding missing or racy
  in cfg_setup_fn()
- [Low] HID: hid-msi: commit message misstates frame_lock around
  subled_info reads
--

commit fb0b8ec0c2da1d5fc9f29c7c608f0cee2066f217
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Keep RGB state in driver memory

This patch stores RGB brightness and color in driver memory instead of
reading LED class fields from the worker, seeds the LED class before
registration, and disables the RGB work item before unregistering the
LED device.

> Color has the same problem from the other side. claw_apply_monocolor()
> and claw_apply_breathe() read subled_info[] under frame_lock, while
> multi_intensity_store() writes those fields under led_cdev->led_access.

[Severity: Low]
Is this description accurate?  In the pre-patch code, both
claw_apply_monocolor() and claw_apply_breathe() read
subleds[0..2].intensity into the local zone initializer before taking
frame_lock, so those reads happened without holding any lock.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 53e79be29868f..812f9ac04632d 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1683,7 +1700,7 @@ static ssize_t speed_range_show(struct device *dev,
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
> @@ -1694,6 +1711,11 @@ static void claw_led_brightness_set(struct led_cla=
ssdev *led_cdev,
>  			return;
>  	}
> =20
> +	/* LED core blink teardown hands over an unclamped value */
> +	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
> +		drvdata->rgb_brightness =3D min_t(unsigned int, brightness,
> +						led_cdev->max_brightness);
> +
>  	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(5=
0));
>  }

[Severity: Medium]
Can an early brightness write be dropped and leave drvdata->rgb_brightness
out of sync with led_cdev->brightness?

In cfg_setup_fn(), led_classdev_multicolor_register() exposes the brightness
attribute and emits KOBJ_ADD before device_add_group() finishes and before
rgb_registered is set to true:

CPU0 (cfg_setup_fn)                 CPU1 (userspace)
led_classdev_multicolor_register()
                                    brightness_store()
                                      led_set_brightness_nosleep()
                                        led_cdev->brightness =3D val
                                        claw_led_brightness_set()
                                          !rgb_registered -> return
                                          <-- rgb_brightness stale
device_add_group(...)
rgb_registered =3D true

Because claw_write_rgb_state() now reads drvdata->rgb_brightness instead of
led_cdev->brightness, subsequent effect, enabled, or speed changes keep
sending the old MCU brightness while brightness_show() reports the new
value until another brightness write occurs.

[ ... ]

> @@ -1779,6 +1814,8 @@ static void cfg_setup_fn(struct work_struct *work)
>  		rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
> =20
>  	if (!rgb_registered && rgb_ready) {
> +		claw_rgb_seed_led_state(drvdata);
> +
>  		ret =3D led_classdev_multicolor_register(&drvdata->hdev->dev,
>  						       &drvdata->led_mc);
>  		if (ret) {

[Severity: Medium]
Does cfg_setup_fn() leave LED class state stale when it re-reads MCU state
after registration?

claw_profile_event() now updates only drvdata->rgb_brightness and
drvdata->rgb_color, while claw_rgb_seed_led_state() runs only when
!rgb_registered.  On a post-registration re-read, brightness and
multi_intensity keep stale values, and the next claw_rgb_snapshot_color()
overwrites drvdata->rgb_color with the stale subled_info[].

Later in this series, commit "HID: hid-msi: Re-init on reset during resume"
and commit "HID: hid-msi: Defer RGB updates while the MCU is suspended"
add a post-registration claw_rgb_seed_led_state() call at the end of
cfg_setup_fn(), but three issues remain there:

- cfg_setup_fn() clears resync and emits KOBJ_CHANGE before seeding, so
  userspace reacting to KOBJ_CHANGE reads stale values and concurrent
  sysfs stores can be overwritten.

- When a multi_intensity write is deferred across suspend (rgb_dirty is
  true before rgb_queue runs claw_rgb_snapshot_color()), reset-resume
  skips the MCU read but still calls claw_rgb_seed_led_state() without a
  !dirty check, overwriting subled_info[] with the old drvdata->rgb_color
  before rgb_queue flushes it.

- On a non-reset resume recovering a partial probe (!gp_registered &&
  rgb_registered) with !dirty, cfg_setup_fn() re-reads the MCU profile
  into drvdata but skips claw_rgb_seed_led_state() because was_resync is
  false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030844.1379=
480-1-derekjohn.clark@gmail.com?part=3D4
