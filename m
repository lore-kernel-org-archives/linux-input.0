Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286127;
	b=WpKrQERJ+yzAmDVuT9JsOexRcmIVqSUobxkL38vX7DtFJ2kpmORPF9dDSKtnsH3Em6rx
	 DYaDfulc4PNVU/IrfWVjGnBXcrNBf5VpVQwlp+9qItgUzyguf/Fe9AXAhiCrl7KquG9tw
	 tZ8Mk0BlmhTJoTdpIyqun726rbsjDS9SYG7f4ebI0sWdDURzWfsWwh5AGuxo/J7rfAtSM
	 xihW3McXzM3rr6qG7qQ0ngb9QwT5OHT/+/T+gd95vx9K2yNjEebRJisO9ZyVqAf1Vgcx0
	 gmLwDNNeoYlT1XkRP2Q9nechPYCy8dTcVgphuy4mXmP/i+5ijeIzo+8FSDYFt0+vw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LMxTZ5KbmGy8Ze1VclFBuJysPqEri5DH5aD4xH1P9UU=;
	b=m+X47cTtU3xFjrriRtgH9ghQI4ueZfW4zXOhWHVnUDwhwc6HlGeAV4GhiA1CXVtSRW9M
	 k7zBhxWTBq7YMaaWWZ/+A0XufqconSHTcEv/mO8ZdYuugB61JdfGj89dL6zgdE2/t4t4X
	 XGJ17i8utr24Ue7kyvhGN9LWq9797N/M50UA+oLKnfpIjtasPQTPeTcKcmTZ+8zyHmFSa
	 6QKQ2Nqbzc5tgug3AHAkk7T4fhdZ/PB6MAhxO7nNY3MQgIa9GVlqrzY5SPTanx5zOvBg0
	 8vEHW5EWyYjoHA1XAa6Hzi+BlF5UQeuKKiMymQLoJJL4KXsfHsK3KKcNaD/CL2zRvag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQYswUkZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB696606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 22:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQYswUkZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CEF71F00936;
	Mon, 14 Dec 2026 22:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797286127;
	bh=LMxTZ5KbmGy8Ze1VclFBuJysPqEri5DH5aD4xH1P9UU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iQYswUkZ1wV47tdGK3HbEUH2LP6EqGuhZhCsRi46Ln2Z2fBLLhkzXd3L9bB+2ymzc
	 RtFx0Q6LmmQuWoqOHveUkhR0J0HB3mXRw/7AqDLKpgxv+l02lC1oxYKwdweueslBv4
	 m2neCgwpYEyFmd+9pfdMe4/rb/VvVa11xzrkaGIcddZCGm7mvmO5xla459K8fldqBs
	 yLUVc57GARMzI9+98s+YKRm5QJoZRGJLxIFs6FeumFceE4FIC4DqSgRdmeQvd1aZtl
	 2SgN4hXgdOScN2FkVU9WzLKsKdNih0cgiWl6AWNU92fVK3wV1aN0qu1S4bkTpfnDKX
	 ntfZ2O00sZP+g==
Message-ID: <sashiko-outbox-269523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] HID: asus: Add the keyboard backlight of the
 Zenbook A14
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandru Marc Serdeliuc" <serdeliuk@yahoo.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261214-b4-hid-asus-a14-v2-2-515a167c5295@yahoo.com>
References: <20261214-b4-hid-asus-a14-v2-0-515a167c5295@yahoo.com>
 <20261214-b4-hid-asus-a14-v2-2-515a167c5295@yahoo.com>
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
Date: Mon, 14 Dec 2026 22:08:46 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] HID: asus: asus_kbd_led_next() races with pending
  set_brightness_work
- [Medium] HID: asus: unflushed asus_work() races with LED and i2c-hid
  suspend
- [Medium] HID: asus: unbounded GFP_ATOMIC queueing in
  asus_kbd_led_cycle()
- [Medium] HID: asus: led_classdev_unregister() writes to powered-down
  i2c-hid
- [Low] HID: asus: stale cached brightness on led_set_brightness_sync()
  failure
- [Low] HID: asus: asus_kbd_led_next() fails with -EBUSY during software
  blink
- [Low] HID: asus: dead devm allocation retained on asus_kbd_led_init()
  error
--

commit b0154240e5498c6a3be4db9a4171ab20512e6992
Author: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

HID: asus: Add the keyboard backlight of the Zenbook A14

This commit registers an LED class device in hid-asus for the Zenbook A14
keyboard backlight and cycles its brightness level in the driver worker when
Fn+F4 is pressed.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 6ee0f75cd531d..15d9d624c2862 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -463,6 +471,23 @@ static int asus_platform_profile_cycle(struct asus_d=
rvdata *drvdata)
>  	return 0;
>  }
> =20
> +static int asus_kbd_led_cycle(struct asus_drvdata *drvdata)
> +{
> +	struct asus_work_action *action;
> +
> +	action =3D kzalloc_obj(struct asus_work_action, GFP_ATOMIC);
> +	if (!action)
> +		return -ENOMEM;
> +
> +	action->type =3D KBD_LED_CYCLE;
> +	INIT_LIST_HEAD(&action->node);
> +
> +	guard(spinlock_irqsave)(&drvdata->worker->lock);
> +	asus_worker_schedule(drvdata->worker, action);
> +
> +	return 0;
> +}

[Severity: Medium]
Can repeated KEY_KBDILLUMTOGGLE reports grow drvdata->worker->actions witho=
ut
bound here?

asus_kbd_led_cycle() allocates a GFP_ATOMIC action on every event, whereas
asus_work() drains only one action per run while blocking on cdev->led_acce=
ss
and hid_hw_raw_request().  If a device repeats the key while held, this can
consume GFP_ATOMIC memory and build up a backlog of feature reports.
asus_platform_profile_cycle() just above avoids this by checking
worker->actions under worker->lock and skipping allocation when an action of
the same type is already queued.

[ ... ]

> +static void asus_kbd_led_next(struct asus_kbd_led *led)
> +{
> +	struct led_classdev *cdev =3D &led->cdev;
> +	unsigned int level;
> +
> +	guard(mutex)(&cdev->led_access);
> +
> +	level =3D (cdev->brightness + 1) % (cdev->max_brightness + 1);
> +	if (!led_set_brightness_sync(cdev, level))
> +		led_classdev_notify_brightness_hw_changed(cdev, level);
> +}

[Severity: Medium]
Can asus_kbd_led_next() race with a pending set_brightness_work item and
leave the hardware backlight out of sync with cdev->brightness?

brightness_store() queues set_brightness_work on leds_wq and releases
cdev->led_access before the work runs, and set_brightness_delayed() runs
without taking led_access:

CPU0 (sysfs / leds_wq)                CPU1 (system_wq)
brightness_store(0)
  lock(&cdev->led_access)
  led_set_brightness(..., 0)
    queue set_brightness_work
  unlock(&cdev->led_access)
                                      asus_kbd_led_next()
                                        lock(&cdev->led_access)
                                        led_set_brightness_sync(..., 1)
                                        notify_brightness_hw_changed(...)
                                        unlock(&cdev->led_access)
set_brightness_delayed()
  asus_kbd_led_set(..., 0)  <-- overwrites hw with stale level

Because led_set_brightness_sync() does not flush set_brightness_work, the
delayed write overwrites the hardware back to the older level while sysfs a=
nd
userspace see the new one.  Flushing cdev->set_brightness_work under
cdev->led_access before calling led_set_brightness_sync() would serialize
these updates.

[Severity: Low]
Does cdev->brightness stay at the failed target level if
led_set_brightness_sync() returns a transfer error?

led_set_brightness_sync() updates cdev->brightness before calling
asus_kbd_led_set() and does not restore it on error.  Since the backlight
level cannot be read back from the EC, sysfs then reports the failed level
while the hardware and brightness_hw_changed remain at the previous one, and
the next Fn+F4 press skips past it.

[Severity: Low]
Will Fn+F4 silently stop working if a blinking LED trigger is attached to
asus::kbd_backlight?

led_set_brightness_sync() returns -EBUSY whenever blink_delay_on or
blink_delay_off is non-zero, and asus_kbd_led_next() neither stops software
blinking nor handles that error.

[ ... ]

> +static int asus_kbd_led_init(struct hid_device *hdev, struct asus_drvdat=
a *drvdata)
> +{
> +	struct asus_kbd_led *led;
> +	int ret;
> +
> +	led =3D devm_kzalloc_obj(&hdev->dev, *led);
> +	if (!led)
> +		return -ENOMEM;
> +
> +	led->hdev =3D hdev;
> +	led->cdev.name =3D "asus::kbd_backlight";
> +	led->cdev.brightness =3D ASUS_EV_MAX_BRIGHTNESS;
> +	led->cdev.max_brightness =3D ASUS_EV_MAX_BRIGHTNESS;
> +	led->cdev.brightness_set_blocking =3D asus_kbd_led_set;
> +	led->cdev.flags =3D LED_CORE_SUSPENDRESUME | LED_BRIGHT_HW_CHANGED;
> +
> +	ret =3D asus_kbd_led_enable(hdev);
> +	if (ret)
> +		return ret;
> +
> +	/* The level cannot be read back, start with a known one */
> +	ret =3D asus_kbd_led_set(&led->cdev, led->cdev.brightness);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D led_classdev_register(&hdev->dev, &led->cdev);
> +	if (ret)
> +		return ret;
> +
> +	drvdata->kbd_led =3D led;
> +
> +	return 0;
> +}

[Severity: Low]
Should the error paths in asus_kbd_led_init() free led with devm_kfree()?

asus_probe() treats a failure from asus_kbd_led_init() as non-fatal and sti=
ll
returns 0, so the unused struct asus_kbd_led stays on the device's devres
list until the driver is unbound.

[Severity: Medium]
Can an in-flight KBD_LED_CYCLE work item race with LED and i2c-hid suspend?

led_classdev_suspend() sets LED_SUSPENDED without holding led_access and
flushes only set_brightness_work, not drvdata->worker->work.  Because
asus_driver has no .suspend callback to flush drvdata->worker, i2c-hid can
put the controller to sleep and power it down while asus_work() is still
running:

CPU0 (system_wq)                      CPU1 (suspend)
asus_kbd_led_next()
  led_set_brightness_sync()
    checks LED_SUSPENDED (false)
                                      led_classdev_suspend()
                                        flags |=3D LED_SUSPENDED
                                        led_set_brightness_nopm(..., 0)
                                        flush_work(&set_brightness_work)
                                      i2c_hid_core_suspend()
                                        i2c_hid_set_power(SLEEP)
                                        i2c_hid_core_power_down()
    asus_kbd_led_set()
      hid_hw_raw_request()  <-- writes to powered-down device

If Fn+F4 is pressed as suspend starts, asus_kbd_led_set() can turn the
backlight back on after LED suspend or send an I2C SET_REPORT to a sleeping
or powered-down controller.

[ ... ]

> @@ -1777,6 +1898,8 @@ static void asus_remove(struct hid_device *hdev)
>  		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
> =20
>  	asus_worker_stop(drvdata->worker);
> +	if (drvdata->kbd_led)
> +		led_classdev_unregister(&drvdata->kbd_led->cdev);
>  	hid_hw_stop(hdev);
>  }

[Severity: Medium]
Does led_classdev_unregister() here send a HID SET_REPORT after i2c-hid has
already powered down the controller?

In i2c_hid_core_remove(), i2c_hid_core_suspend(ihid, true) puts the device
into I2C_HID_PWR_SLEEP, disables its IRQ, and powers it down before
hid_destroy_device() calls asus_remove().  Since neither
LED_RETAIN_AT_SHUTDOWN nor LED_SUSPENDED is set on kbd_led->cdev,
led_classdev_unregister() synchronously sets brightness to LED_OFF via
hid_hw_raw_request() against the powered-down I2C-HID device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-hid-asu=
s-a14-v2-0-515a167c5295@yahoo.com?part=3D2
