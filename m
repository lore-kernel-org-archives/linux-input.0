Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447944;
	b=1VD/VmIQIM9Ip7JFMhDjVNgq3tCDBOlno6gg8evtkMxlHT9M1anE2La9uVhXkAydOd4U
	 NEwLAi58JHL2UVkbd3cr4KZxiOBMx1AAQ/0ZumJrH5rD3Rfc099r0bg26t48qsMp2XDh2
	 nJdxfmKjB7R7STYb/PaBLF3JujAJp3KQAptmy04g9MOs2P1jed0D0BMcF0izFje0vlbDb
	 fyGtvJ2YVa/obrVNSR5taXt24addmm0Wq7WQxpm+mrli/qG887BwlEH7h2t7oOCd/XmBt
	 nR26ku74tsIBynwm3pMo/JAL6RkNbP5pGF7qSPz3rEgtULg1XzmTI1M6WArKxAgahJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FzzxzfoPOcYcOp4vor05/ZhJCTBDjw5fFLURpqqyOCo=;
	b=tqplfZGfhoTGGMil35rERWJQbflMDhc08GJGVeZ4qSpZX6clu/THRbpA/9C7QJ0BrvoP
	 ia/eVOxCEGW5WQYm90b3dy97rrUD/GpLcuYxMeyRnMg//vmrQj1UTtzTXKDDNzbqKOgSc
	 6tQFEPj4sqBd+j2FcDX3rVO4isti+tYxww/p81NW98aBGZ9hQMDJamN9H+1kqMBrSnoZr
	 tzDX08vqQXZiAvJwoD1iNnuW+3Qj2n7T50GeXRaOuMQtc7sammohUryjwfqV3Y9OFPUAy
	 mcNLC2r1CkWWiQHFkH+SgKWouL3L9kityR3nU29o1YHcooU3yINj1XD/Wh97wAPFcbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4weVaTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC07606A31D;
	Wed, 16 Dec 2026 19:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4weVaTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1158E1F00936;
	Wed, 16 Dec 2026 19:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447944;
	bh=FzzxzfoPOcYcOp4vor05/ZhJCTBDjw5fFLURpqqyOCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g4weVaTuSkSY+Vgwv/jnrpQ/hqAStz0pBiLtNkEYMecbg5LIJEw8dcvhqawGmbyUA
	 DpXE9UPyg80Zq9TUVHEqp005xqIKTSPGyjyykRfoDRRxpB8of6hC5NEY+XwMEenkh+
	 1oNi+CZ54iTH/4Xw8ZdMVvHqoEuc7tUtT3g920owzWtK91SeTFN47hU61PVT609qzP
	 GD69Xbr9AmqEr2haq3YceJa/9vgrHp3NyplCi4cGdayvNa2j5uFZ8wriuX7IF3dCqp
	 r2FMC+lY+ezQ1rJWjECl3jr6D73BwJYmOJ7i/grMCG5IPGd+hL28ggyVTDEqpEi2lE
	 YS4L7eRyyhmZg==
Message-ID: <sashiko-outbox-273699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] HID: hid-lenovo-go-s: Use
 brightness_set_blocking for the RGB LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216185036.4054918-6-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
 <20261216185036.4054918-6-derekjohn.clark@gmail.com>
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
Date: Wed, 16 Dec 2026 19:05:43 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] HID: hid-lenovo-go-s: rgb_cfg_lock misses color, profile, and
  event writers
- [Medium] HID: hid-lenovo-go-s: brightness_set_blocking() breaks LED
  suspend/resume
- [Medium] HID: hid-lenovo-go-s: suspended gate breaks USB runtime
  autosuspend
- [Medium] HID: hid-lenovo-go-s: cfg_setup() error rollback skips
  set_brightness flush
- [Medium] HID: hid-lenovo-go-s: async brightness write races on
  led_cdev->brightness
- [Low] HID: hid-lenovo-go-s: direct flush of private
  led_cdev.set_brightness_work
--

commit 7e8783ecb3f1ef78972e266fb1e105a7333dd35d
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED

This commit switches the RGB LED callback to brightness_set_blocking,
enables LED_CORE_SUSPENDRESUME, adds rgb_cfg_lock around RGB profile
writes, gates MCU commands while suspended, and unregisters and flushes
the LED before closing the HID transport.

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index da9d89f863dfc..a197fdd45ada7 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c

[ ... ]

> @@ -1255,8 +1265,8 @@ static ssize_t rgb_profile_range_show(struct device=
 *dev,
>  	return sysfs_emit(buf, "1-3\n");
>  }
> =20
> -static void hid_gos_brightness_set(struct led_classdev *led_cdev,
> -				   enum led_brightness brightness)
> +static int hid_gos_brightness_set_blocking(struct led_classdev *led_cdev,
> +					   enum led_brightness brightness)

[ ... ]

> +	scoped_guard(mutex, &drvdata->rgb_cfg_lock) {
> +		index =3D drvdata->rgb_profile + 2;
> +		u8 rgb_profile[6] =3D { drvdata->rgb_effect,
> +				      led_mc->subled_info[0].intensity,
> +				      led_mc->subled_info[1].intensity,
> +				      led_mc->subled_info[2].intensity,
> +				      brightness,
> +				      drvdata->rgb_speed };
> +
> +		ret =3D rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6=
);

[Severity: Medium]
Can hid_gos_brightness_set_blocking() still read a half-updated RGB tuple
despite holding rgb_cfg_lock?

multi_intensity_store() in drivers/leds/led-class-multicolor.c updates
subled_info[0..2].intensity in a loop under led_cdev->led_access and never
takes rgb_cfg_lock.  Because led_set_brightness() now queues
set_brightness_work and returns immediately, a concurrent
multi_intensity_store() can modify subled_info[] mid-loop while this
worker (or rgb_effect_store() / rgb_speed_store()) composes rgb_profile[],
sending a torn color triple to the MCU.

rgb_profile_store() also updates drvdata->rgb_profile without
rgb_cfg_lock, and hid_gos_light_event() overwrites all RGB tuple fields
from USB URB completion without any lock shared with rgb_cfg_lock, which
can send a write to the wrong profile or compose stale tuple fields.

> +		switch (ret) {
> +		case -ENODEV: /* during switch to IAP -ENODEV is expected */
> +		case -ENOSYS: /* during rmmod -ENOSYS is expected */
> +			dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
> +				ret);
> +			return 0;
> +		default:
> +			if (!ret)
> +				led_cdev->brightness =3D brightness;
> +			return ret;
> +		}
>  	}
>  }

[Severity: Medium]
Can assigning led_cdev->brightness here clobber a newer brightness update?

led_set_brightness_nosleep() already updates led_cdev->brightness before
queueing set_brightness_work and releasing led_access.  Because this
callback runs asynchronously without led_access, a newer store can update
led_cdev->brightness while an older write is waiting on the MCU:

CPU0                              kworker (leds_wq)
brightness_store(50)
  led_set_brightness_nosleep(50)
    led_cdev->brightness =3D 50
    queue set_brightness_work
                                  set_brightness_delayed()
                                    hid_gos_brightness_set_blocking(50)
                                      rgb_cfg_call(...)
brightness_store(100)
  led_set_brightness_nosleep(100)
    led_cdev->brightness =3D 100
    queue set_brightness_work
                                      led_cdev->brightness =3D 50  <-- stale

brightness_show() then reports the stale value, and subsequent
rgb_effect_store(), rgb_speed_store(), or multi_intensity_store() calls
re-program that stale brightness to the MCU.

[ ... ]

> @@ -1638,13 +1646,15 @@ static int hid_gos_cfg_probe(struct hid_device *h=
dev,

[ ... ]

> -	drvdata->led_mc.led_cdev.brightness_set =3D hid_gos_brightness_set;
> +	drvdata->led_mc.led_cdev.brightness_set_blocking =3D hid_gos_brightness=
_set_blocking;
> +	drvdata->led_mc.led_cdev.flags |=3D LED_CORE_SUSPENDRESUME;

[Severity: Medium]
Does enabling LED_CORE_SUSPENDRESUME leave the RGB LEDs off after every
system resume?

On system suspend, led_classdev_suspend() calls
led_set_brightness_nopm(led_cdev, 0) specifically without modifying
led_cdev->brightness so led_classdev_resume() can restore it later.
Because hid_gos_brightness_set_blocking() overwrites
led_cdev->brightness =3D brightness on success, suspend clobbers
led_cdev->brightness to 0, and resume then programs 0 instead of the
pre-suspend brightness.  Dropping the led_cdev->brightness assignment in
the callback avoids both this and the race above.

[ ... ]

> @@ -1673,6 +1683,13 @@ static void hid_gos_cfg_remove(struct hid_device *=
hdev)
> =20
>  	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
>  	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
> +	/* Drain queued LED work while the transport is still open. */
> +	if (smp_load_acquire(&drvdata->rgb_registered)) {
> +		/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
> +		smp_store_release(&drvdata->rgb_registered, false);
> +		devm_led_classdev_multicolor_unregister(&hdev->dev, &drvdata->led_mc);
> +		flush_work(&drvdata->led_mc.led_cdev.set_brightness_work);

[Severity: Low]
Should this driver reach directly into the LED core's private
set_brightness_work field?

No other driver outside drivers/leds/ accesses set_brightness_work.  Since
the re-queue window exists in led_classdev_unregister() between
flush_work() and device_unregister(), fixing the flush order in
drivers/leds/led-class.c would cover all blocking LED drivers without
exposing LED core internals here.

> +	}
>  	hid_hw_close(hdev);
>  	hid_hw_stop(hdev);
>  	hid_set_drvdata(hdev, NULL);

[Severity: Medium]
Can cfg_setup() error rollback leave set_brightness_work queued past
drvdata free?

In cfg_setup(), devm_led_classdev_multicolor_register() exposes brightness
and multi_intensity in sysfs before devm_device_add_group() runs.  If
devm_device_add_group() fails, cfg_setup() calls
devm_led_classdev_multicolor_unregister() without flushing
set_brightness_work afterward and leaves rgb_registered false:

CPU0                              CPU1
cfg_setup()
  devm_device_add_group() fails
  led_classdev_unregister()
    flush_work(set_brightness_work)
                                  brightness_store()
                                    queue set_brightness_work
    device_unregister()
hid_gos_cfg_remove()
  rgb_registered is false (skips flush)
  devres frees drvdata
                                  set_brightness_delayed()
                                    deref drvdata  <-- use-after-free

If hid_gos_cfg_resume() instead re-schedules cfg_setup() before removal,
re-registering the LED also calls INIT_WORK() on the still-queued work
item.

[ ... ]

> @@ -1829,6 +1852,8 @@ static int hid_gos_cfg_suspend(struct hid_device *h=
dev)
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> +	scoped_guard(mutex, &drvdata->cfg_mutex)
> +		drvdata->suspended =3D true;
>  	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
> =20
>  	return 0;

[Severity: Medium]
Does setting drvdata->suspended unconditionally break USB runtime
autosuspend?

usbhid enables supports_autosuspend and calls hid_gos_suspend() ->
hid_gos_cfg_suspend() on PMSG_AUTO_SUSPEND without distinguishing it from
system sleep.  Because leds_class_dev_pm_ops uses SIMPLE_DEV_PM_OPS,
runtime autosuspend does not run led_classdev_suspend() or stop software
blinking, yet mcu_property_out() immediately rejects every call with
-EBUSY instead of waking the USB interface via hid_hw_power().

While runtime-autosuspended, all sysfs config accesses, LED brightness
updates, software blink ticks, and even led_classdev_suspend() on a
subsequent system sleep fail with -EBUSY, spamming the kernel log with
LED brightness errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185036.4054=
918-1-derekjohn.clark@gmail.com?part=3D5
