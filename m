Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359072;
	b=B1bR8il/qUT/MEtt17K+pt5SdlqoP4ASEL9SS1QJ4rEbYbV0jxFOHurBYfaXrrzITU1/
	 mxGTY7qNQIfwELjZ7SFBtKMx3yvFFDf19trHNMPPy1MyrtMG0UrEZt67LWMjf/cabTrOq
	 JuttGN/ESTIv9belW7bdCnDfbU+cwzFyNsOX8OYr++3JoW2efDmDSyc59F5anfYuR+lqp
	 lLUAqZ7qbtz0GKaFMdZlqgoPiTopMqt4rMgKi74i4zHziXtzDRIMCh6LMd/TiPu4ssUAh
	 kzJvbuj1zeYcTZvDBEkxXYcr6tspCjOv2Dp7HXv5zpj+EsZqMMODmI0mP6PXQiZPD+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=goyEIoR8EEx6QjO6TnFiOURuB1L+itlY6M9diLwjiUE=;
	b=oXX5Iwlv/PFumzG+mLrIAiqojMaKPb/mYadzhKcSF2to/KcWa7zqwYo3ADeq17mn2Fd9
	 SIvuuEOZGD9fwPThn0KY9BO63UikqBIMsT74j0JcsKDjvuufuQGEkhFzWk2l4b5GbsKN7
	 RECApj6oExx5efKmQbN4LRpE24jEevPKAGDz+MpeVXfWxZE8bHmmVou3EhoNfUAjPbT/9
	 IlbttyinbD20Uz8oJ5CJuhqakE7NlTInalQZ5qMKErsMRScbieRnJO0lNkpidso+jWk8F
	 AE95bMPLeW6RVQcay7hEzv6Qo5kMOwFtbzd5BK1HioB7nQhFpjAWdamfbrI0gVALytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHQuCFsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA24606A31D;
	Tue, 15 Dec 2026 18:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHQuCFsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909F21F00936;
	Tue, 15 Dec 2026 18:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359071;
	bh=goyEIoR8EEx6QjO6TnFiOURuB1L+itlY6M9diLwjiUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XHQuCFslxrjBFkN4ynB0xCdfIq3U4NqAXtkOchCbgY1B9rzg4FCBdOBJAGK7tJ0JJ
	 sdt8xbbpURR0qn4mrYJ+eKMo5jl0/y/lYq+sAG/8vMqOrxUY2Sd52B/bQI9QZ5CfhF
	 3vMi1rG1AF9YDtXX78t6UkL1uFtbokmTMtQvZiLX6Ek1FVQC7tMQRldkWTYAf5Mb3+
	 COYAN6Q0dddnpDM8pX8omOgDR8SQDMSS1LSgwaeG6k6wfphQKesEVmDtqQuidLq/pZ
	 93VB2XCfGH/ZTaQLJdaS//wu71IAnhPyv9ZH6EEuiDPqyPAqwOouvVIrbcOSc18Hwr
	 E6eUfWWIDe2vQ==
Message-ID: <sashiko-outbox-271228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/9] HID: hid-msi: Track queued RGB state with a
 dirty flag and generation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215181251.742256-5-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <20261215181251.742256-5-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 18:24:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: hid-msi: cfg_setup_fn() rollback dirties rgb_brightness
  to 0
--

commit 1d39e6ebf005970d914be587bf469182224fe777
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Track queued RGB state with a dirty flag and generation

This commit tracks pending RGB state with a dirty flag and generation
counter so updates arriving while a write is in flight or while the work
item is cancelled are not lost, and replays pending state on setup and
resume.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 6fc0dd0bea795..f81dba86e9bae 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1701,15 +1755,17 @@ static void claw_led_brightness_set(struct led_cl=
assdev *led_cdev,
>  	struct led_classdev_mc *led_mc =3D container_of(led_cdev, struct led_cl=
assdev_mc, led_cdev);
>  	struct claw_drvdata *drvdata =3D container_of(led_mc, struct claw_drvda=
ta, led_mc);
> =20
> -	/* LED core blink teardown hands over an unclamped value */
> -	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
> -		drvdata->rgb_brightness =3D min_t(unsigned int, brightness,
> -						led_cdev->max_brightness);
> -
> -	/* Queue whether or not the interface is registered. The worker
> +	/* LED core blink teardown hands over an unclamped value.
> +	 * Queue whether or not the interface is registered. The worker
>  	 * drops its own write before registration, but a value set while
>  	 * unregistered must still reach the MCU once setup registers it.
>  	 */
> +	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
> +		drvdata->rgb_brightness =3D min_t(unsigned int, brightness,
> +						led_cdev->max_brightness);
> +		claw_rgb_schedule_locked(drvdata);
> +	}
> +
>  	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(5=
0));
>  }

[ ... ]

> @@ -1772,6 +1829,13 @@ static void cfg_setup_fn(struct work_struct *work)
>  	gamepad_ready =3D true;
> =20
>  prep_rgb:
> +	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
> +	dirty =3D smp_load_acquire(&drvdata->rgb_dirty);
> +	if (dirty) {
> +		rgb_ready =3D true;
> +		goto try_gamepad;
> +	}
> +
>  	ret =3D claw_read_rgb_config(drvdata->hdev);
>  	if (ret) {
>  		dev_err(&drvdata->hdev->dev,
> @@ -1836,19 +1900,38 @@ static void cfg_setup_fn(struct work_struct *work)
>  		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
>  	if (rgb_registered)
>  		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
> +
> +	/* Arming through claw_rgb_schedule_locked here would bump the
> +	 * generation and force a second pass.
> +	 */
> +	if (rgb_ready && smp_load_acquire(&drvdata->rgb_dirty))
> +		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
> +				 msecs_to_jiffies(50));
>  }

[Severity: Medium]
Can an RGB registration rollback in cfg_setup_fn() dirty
drvdata->rgb_brightness to 0 and turn off the device LEDs on a later
retry?

If device_add_group() fails after led_classdev_multicolor_register(),
cfg_setup_fn() calls led_classdev_multicolor_unregister().  Because
LED_RETAIN_AT_SHUTDOWN is not set, led_classdev_unregister() sets
LED_UNREGISTERING and synchronously invokes claw_led_brightness_set(..., 0).

claw_led_brightness_set() does not check LED_UNREGISTERING, so it sets
drvdata->rgb_brightness to 0 and marks drvdata->rgb_dirty true.  When
cfg_resume_fn() later retries cfg_setup_fn(), prep_rgb skips
claw_read_rgb_config() and queues a write of brightness 0 to the MCU.

In addition, the check at update_kobjects tests rgb_ready instead of
rgb_registered, needlessly re-arming rgb_queue right after registration
rolled back.

Ignoring calls in claw_led_brightness_set() when LED_UNREGISTERING is set
and checking rgb_registered instead of rgb_ready at update_kobjects would
avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215181251.7422=
56-1-derekjohn.clark@gmail.com?part=3D4
