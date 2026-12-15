Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359211;
	b=fsr7sRL1N5jnxM++byugB25WqW9/T0bd3kFj8t35mY8YyzbAz/rGV0/hWQf0CZs0ONgK
	 gFuJvkBe+dtSUTdT/5+Q6wlv1Mce640V8Tuiv9T2REYPuWRXRl/O8urUH9cRR6f4x0air
	 8XjCse1v748NIaNXQG4Ojpk0D6K8bJ522WPy6PoCNofZeVeAnDKcZTVk6XV6426dELxzm
	 3GrD+TP7Dzj3Ens9JWhoY8TEUz4+micRnwaw4t8uhppiAVoFgrc0Lyw9s8/cvCLPonl4B
	 7dl4GuclfczcZfRt/oyJhb1M+vej9s/g3zCSDiC+y+MP3uF3t+dIpABbCNiWU4GuekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/LwG5O6YZuXYnzqzvKDny6iS+XBp8IHsP1RKX460J3c=;
	b=sMGeY0chl9g0k1vIyS7XEtSs2UB+1Fx/W7lQqEQk02oYC/d8M5VGqPzdl6AHDVAY6BGZ
	 tDCP9PZE+5glRof1lXBk1Now88i4GqWCW+VeNXPvIgZptIIhrADHF6xY/eRMr3G9lE0E9
	 Wr7j8ySs/Z4+zxBIMfOf8HIJNKJ9p+SBTZ1pgmbxFMqwdlelrFuzu266xIgiF5M+xqpjY
	 mH+fy4ycMtRRq1MiofRsCuyb1vdLpJf3P8HsAF3wpAgAtu47uaLvOYGHhpuGgxrV8gl2g
	 rgCEa0NoB5bkNKsqAXB77YQXZ9z7661d8kKlaDReq3arK5vULFnoszacGYmcb1gCu1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUQgTP1c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF6E606A31F;
	Tue, 15 Dec 2026 18:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUQgTP1c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12FE01F00936;
	Tue, 15 Dec 2026 18:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359211;
	bh=/LwG5O6YZuXYnzqzvKDny6iS+XBp8IHsP1RKX460J3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZUQgTP1cPMs5zoCx43ydpX7aO/fnygiNCJR7TW6g/cW/Glmdl9wMIu0bnNSE8IlYb
	 d9PkCMxi0jMZkrRIkQoPanELBTKluB+cdPS+ViUZWqWw5Hp5eYUBAjrr2o/nYb8ghH
	 aBC5CrvbJP7Y1LRGCZPxGvwoT+a4u9U8QVLqYsZ6HaRG9WQmECN3dVvpb4s+kLbwYm
	 KIj82+FWBpR5HGRCuwnbrLrWuG5vocdJ5I0HyfUaOG1RdEMCmlZpbTdSHzEbqSgDXb
	 muQf43874Mg1ksS5Pfg+ay4d9bicV+4RKOolIiMB6iMBaf9wQWH6wtHC9pdGxRNMNA
	 EoGGCJ9fUsGSg==
Message-ID: <sashiko-outbox-271235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/9] HID: hid-msi: Keep RGB state in driver memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215181251.742256-4-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <20261215181251.742256-4-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 18:26:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: hid-msi: post-registration LED seeding missing or racy
  in cfg_setup_fn()
- [Low] HID: hid-msi: device_add_group() failure clobbers rgb_brightness
  to 0
- [Low] HID: hid-msi: commit message contradicts removal of brightness
  guard
--

commit 885c4f6f33221e3f318880749fdd952f40cb4ae3
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Keep RGB state in driver memory

This commit stores RGB brightness and color in driver memory under
frame_lock instead of reading LED core fields directly from the worker,
and drains and disables rgb_queue before unregistering the LED device in
claw_remove().

> Disable the work item while draining it:
> an LED core callback can pass the registration check just before
> teardown clears it, and a plain cancel would let that caller re-arm the
> timer after the drain, leaving a pending work item in freed memory.

[Severity: Low]
Is this description accurate?  This patch removes the rgb_registered check
from claw_led_brightness_set(), so the callback no longer checks
registration at all.  Disabling rgb_queue before
led_classdev_multicolor_unregister() is needed because
claw_led_brightness_set() queues rgb_queue unconditionally and
led_classdev_unregister() invokes it with LED_OFF.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index e9fe843398a37..6fc0dd0bea795 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1679,17 +1696,20 @@ static ssize_t speed_range_show(struct device *de=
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
> +	/* Queue whether or not the interface is registered. The worker
> +	 * drops its own write before registration, but a value set while
> +	 * unregistered must still reach the MCU once setup registers it.
> +	 */
>  	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(5=
0));
>  }

[Severity: Low]
Can removing the rgb_registered guard here clobber drvdata->rgb_brightness
to 0 on a setup rollback?

If device_add_group() fails in cfg_setup_fn(), the error path calls
led_classdev_multicolor_unregister().  Because LED_RETAIN_AT_SHUTDOWN is
not set on led_cdev, led_classdev_unregister() calls
led_set_brightness(led_cdev, LED_OFF) -> claw_led_brightness_set(led_cdev,
0), overwriting drvdata->rgb_brightness with 0 and arming rgb_queue.

[ ... ]

> @@ -1775,6 +1808,8 @@ static void cfg_setup_fn(struct work_struct *work)
>  		rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
> =20
>  	if (!rgb_registered && rgb_ready) {
> +		claw_rgb_seed_led_state(drvdata);
> +
>  		ret =3D led_classdev_multicolor_register(&drvdata->hdev->dev,
>  						       &drvdata->led_mc);
>  		if (ret) {

[Severity: Medium]
Can led_cdev.brightness and subled_info[] fall out of sync with driver
state when cfg_setup_fn() runs after RGB registration?

claw_profile_event() now updates only drvdata->rgb_brightness and
drvdata->rgb_color, while claw_rgb_seed_led_state() runs only when
!rgb_registered.  If initial probe fails gamepad registration while RGB
succeeds, cfg_resume_fn() reschedules cfg_setup_fn(), which re-reads the
MCU via claw_read_rgb_config() and updates driver state without updating
the LED class fields.

A later non-color RGB update in claw_apply_rgb_state() then calls
claw_rgb_snapshot_color(), overwriting drvdata->rgb_color with the stale
subled_info[] values.  Publishing the re-read state when rgb_registered is
already true (under led_cdev->led_access so it does not race with
userspace writes) would keep both sides in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215181251.7422=
56-1-derekjohn.clark@gmail.com?part=3D3
