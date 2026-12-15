Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378626;
	b=JgdvSOgag0ftQvpDAxTcap54BKKbwVkscgZ/G8CR2DWbL4ZHc0YXyYjzLGu5cSWHxGeo
	 sTHmLdhfrJ0JbJwNPeBNG860WrVhBQTLmj/aOtRDaUWGFQ1tLtC1Nwl1VNsTnrE+PNIHf
	 edkcSlKt7DH7k8vH42uEB3VzuEO7+24nxKcpHhGilqHiW8HcXGd08siafRg+GWwq/tSRH
	 R2oFSRWNz0B2lYCGh/0sWTU/UnHa5OyR3TRogP83yD5ily3vWyjFK6FwiWxwbnOrEw4uh
	 Cn8XHsy/4wNuovoTWyUFxm4igGEsyCJ+UR2Mcl5btLauYS3jSI5bYRCtrz5Fv1h4wEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WElau33dKRpDYexM58r8UGUEMP95rPMUfgRhtdu0FeU=;
	b=SIe6BbBUL/PG6XZIf9mnayAnYfngdAQxdE4o8qF2D2dKS1odWGk1SVUCvuJ+oZE6ejaj
	 qAAk89q4YOgJI7G+y5hWY2agnVTTTo8FXnmMQ8XkIxyotRYIrVlOjysh883vffgDI5cSF
	 Ny5elAb9fv7IWQdgk1GkIJepa/LD2o41+pAr7aDAigaki5pE/uoDDvIYIXG4aWAnhMhuz
	 3TCTFC+ru5cu+svJQrfgvMKXCFLx8/RDvHS7Bs6mfi8v1Zu3oZtakQKOG4VMmR7IJBvzo
	 XDFb3UMXXHM4VmPxtlnR39tkpnELtzYBtqGleQPn0uXY9fn0Y+AT8jpjmccbOuEtmgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Khx2xv5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCB3606A31D;
	Tue, 15 Dec 2026 23:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Khx2xv5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E86D01F00936;
	Tue, 15 Dec 2026 23:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378626;
	bh=WElau33dKRpDYexM58r8UGUEMP95rPMUfgRhtdu0FeU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Khx2xv5u+ZC/H16OWG70YQtrUGB2DayKTevfrAItS/MTHrsG1ee3Gv7LttnQ2O4QX
	 Vem7j9CzN7qpGapUclHTCC6b9V6oFB96tv/IIldcrl++k9bzXNzK5wpcNWKtgFCPP6
	 7objg566HfJiRNbuNTuy9vNzF94U84epu1d7IJ5WS+zAtQ4zx7UPGPGs9tNxpiOhS0
	 FxxEX23xOt3gUeVDGsNgSJzy9+wxUUCpfvlj5UqC/azJ+mWL0UJltd9HiW1Fcz4NcS
	 V++QfKyHmwGV9U3rB2OrS8D6xCPMpyAMZ0Uh07jpP1aEt1uUxOWuoyQlETIoxjMZf0
	 j0ovDa9tKTppw==
Message-ID: <sashiko-outbox-271638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] HID: hid-lenovo-go-s: Use
 brightness_set_blocking for the RGB LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215233634.1433248-6-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
 <20261215233634.1433248-6-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 23:50:25 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] HID: hid-lenovo-go-s: deadlock on led_access in
  brightness_set_blocking()
- [Medium] HID: hid-lenovo-go-s: UAF on set_brightness_work during
  hid_gos_cfg_remove()
- [Medium] HID: hid-lenovo-go-s: hid_gos_cfg_suspend() bypasses LED
  suspend API
- [Medium] HID: hid-lenovo-go-s: TOCTOU race on suspended in
  mcu_property_out()
- [Medium] HID: hid-lenovo-go-s: unlocked RGB state races with
  brightness_set_blocking()
- [Low] HID: hid-lenovo-go-s: -EBUSY on suspend causes LED dev_err()
  spam
--

commit 13194ab7504ef4d6314272ecb619f3754676208f
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED

This patch switches the RGB LED callback from brightness_set to
brightness_set_blocking, guards profile updates with led_access, blocks
MCU writes while suspended, and unregisters the LED classdev before
closing HID on removal.

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index 3692d6d5d23b8..70b94649f7db3 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c

[ ... ]

> @@ -472,6 +473,12 @@ static int mcu_property_out(struct hid_device *hdev,=
 u8 command, u8 index,
>  	if (header_size + len > GO_S_PACKET_SIZE)
>  		return -EINVAL;
> =20
> +	/* The transport is closed while suspended and writes are not replayed.
> +	 * Pairs with smp_store_release from hid_gos_cfg_suspend
> +	 */
> +	if (smp_load_acquire(&drvdata->suspended))
> +		return -EBUSY;
> +
>  	guard(mutex)(&drvdata->cfg_mutex);

[Severity: Medium]
Can a sysfs caller slip past this suspended check and send a USB output
report after hid_gos_cfg_suspend() returns?

mcu_property_out() reads drvdata->suspended before taking cfg_mutex, and
hid_gos_cfg_suspend() sets drvdata->suspended without taking cfg_mutex
either.  Because suspend only drains gos_cfg_setup and
set_brightness_work, a direct sysfs caller can still be in flight:

CPU0                              CPU1
rgb_effect_show()
  mcu_property_out()
    load(drvdata->suspended) =3D=3D 0
                                  hid_gos_cfg_suspend()
                                    store(drvdata->suspended, true)
                                    cancel/flush works
                                  hid_cease_io(usbhid)
    lock(&drvdata->cfg_mutex)
    hid_hw_output_report()
      usb_interrupt_msg()  <-- I/O on suspended interface

usbhid_output_report() does not check HID_SUSPENDED, so this submits a
URB to a suspended interface after urbin is stopped, causing transfer
errors or timeouts that arm orphan_ack_pending.  Checking and updating
drvdata->suspended under cfg_mutex would close the window and drain
in-flight sysfs calls before suspend returns.

[ ... ]

> @@ -1256,8 +1270,8 @@ static ssize_t rgb_profile_range_show(struct device=
 *dev,
>  	return sysfs_emit(buf, "1-3\n");
>  }
> =20
> -static void hid_gos_brightness_set(struct led_classdev *led_cdev,
> -				   enum led_brightness brightness)
> +static int hid_gos_brightness_set_blocking(struct led_classdev *led_cdev,
> +					   enum led_brightness brightness)
>  {
>  	struct led_classdev_mc *led_mc =3D lcdev_to_mccdev(led_cdev);
>  	struct gos_cfg_drvdata *drvdata =3D container_of(led_mc, struct gos_cfg=
_drvdata, led_mc);
> @@ -1268,34 +1282,34 @@ static void hid_gos_brightness_set(struct led_cla=
ssdev *led_cdev,
>  /* Pairs with smp_store_release from gos_cfg_setup */
>  	rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
>  	if (!rgb_registered)
> -		return;
> -
> -	if (brightness > led_cdev->max_brightness) {
> -		dev_err(led_cdev->dev, "Invalid argument\n");
> -		return;
> -	}
> +		return 0;
> =20
> -	index =3D drvdata->rgb_profile + 2;
> -	u8 rgb_profile[6] =3D { drvdata->rgb_effect,
> -			      led_mc->subled_info[0].intensity,
> -			      led_mc->subled_info[1].intensity,
> -			      led_mc->subled_info[2].intensity,
> -			      brightness,
> -			      drvdata->rgb_speed };
> -
> -	ret =3D rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
> -	switch (ret) {
> -	case 0:
> -		led_cdev->brightness =3D brightness;
> -		break;
> -	case -ENODEV: /* during switch to IAP -ENODEV is expected */
> -	case -ENOSYS: /* during rmmod -ENOSYS is expected */
> -		dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
> -			ret);
> -		break;
> -	default:
> -		dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n",
> -			ret);
> +	/* The early-return path of led_set_brightness queues an unclamped valu=
e. */
> +	brightness =3D min_t(enum led_brightness, brightness,
> +			   led_cdev->max_brightness);
> +
> +	/* Compose and write as one step against multi_intensity stores. */
> +	scoped_guard(mutex, &led_cdev->led_access) {

[Severity: High]
Does taking led_cdev->led_access inside hid_gos_brightness_set_blocking()
cause an ABBA deadlock with the LED core?

Because brightness_set_blocking runs asynchronously from
set_brightness_work on leds_wq, acquiring led_access here inverts the
LED core's lock order whenever trigger_write() or brightness_store()
flushes or cancels set_brightness_work while holding led_access:

CPU0                              kworker (leds_wq)
----                              -----------------
lock(&led_cdev->led_access)
                                  set_brightness_delayed()
                                    hid_gos_brightness_set_blocking()
flush_work(&set_brightness_work)
                                      lock(&led_cdev->led_access)

 *** DEADLOCK ***

CPU0: trigger_write() -> led_trigger_set() -> __led_trigger_set()
kworker: set_brightness_delayed() -> hid_gos_brightness_set_blocking()

Switching from one active trigger to another queues LED_OFF and
immediately calls flush_work() under led_access, deterministically
wedging both the caller and the ordered leds_wq workqueue system-wide.

> +		index =3D drvdata->rgb_profile + 2;
> +		u8 rgb_profile[6] =3D { drvdata->rgb_effect,
> +				      led_mc->subled_info[0].intensity,
> +				      led_mc->subled_info[1].intensity,
> +				      led_mc->subled_info[2].intensity,
> +				      brightness,
> +				      drvdata->rgb_speed };

[Severity: Medium]
Does composing rgb_profile here still race with rgb_profile_store() and
hid_gos_light_event()?

Now that brightness_store() and multi_intensity_store() return
immediately after queuing set_brightness_work, a sequential userspace
write followed by a profile change or attribute read runs concurrently
with hid_gos_brightness_set_blocking() on leds_wq:

CPU0                              kworker (leds_wq)
rgb_effect_show()
  rgb_cfg_call(GET_RGB_CFG, ...)
                                  hid_gos_brightness_set_blocking()
                                    read drvdata->rgb_effect
  <irq> hid_gos_light_event()
    overwrite all 6 RGB fields
                                    read subled_info[] / rgb_speed
                                    rgb_cfg_call(SET_RGB_CFG, ...)  <-- torn

Similarly, rgb_profile_store() updates drvdata->rgb_profile without
synchronization against the profile writers.  Either race can send a
torn 6-byte tuple or wrong profile slot index to the MCU and leave the
driver's cached state out of sync with the device.

> +		ret =3D rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6=
);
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

[Severity: Low]
Will returning -EBUSY from mcu_property_out() while suspended cause the
LED core to log errors for intentionally dropped writes?

hid_gos_cfg_suspend() sets drvdata->suspended before flushing
set_brightness_work, so any drained write returns -EBUSY here and
triggers dev_err() in set_brightness_delayed_set_brightness().  -EBUSY
also collides with the MCU reply timeout return in mcu_property_out(),
so the two cases cannot be told apart here.

[ ... ]

> @@ -1673,6 +1687,12 @@ static void hid_gos_cfg_remove(struct hid_device *=
hdev)
> =20
>  	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
>  	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
> +	/* Drain queued LED work while the transport is still open. */
> +	if (smp_load_acquire(&drvdata->rgb_registered)) {
> +		/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
> +		smp_store_release(&drvdata->rgb_registered, false);
> +		devm_led_classdev_multicolor_unregister(&hdev->dev, &drvdata->led_mc);
> +	}
>  	hid_hw_close(hdev);
>  	hid_hw_stop(hdev);
>  	hid_set_drvdata(hdev, NULL);

[Severity: Medium]
Can a concurrent sysfs write re-queue set_brightness_work during
devm_led_classdev_multicolor_unregister() and cause a use-after-free on
drvdata?

In led_classdev_unregister(), flush_work(&led_cdev->set_brightness_work)
runs before device_unregister(led_cdev->dev), and multi_intensity_store()
does not check LED_UNREGISTERING:

CPU0                              CPU1
hid_gos_cfg_remove()
  led_classdev_unregister()
    flush_work(set_brightness_work)
                                  multi_intensity_store()
                                    led_set_brightness()
                                      queue_work(set_brightness_work)
    device_unregister()
hid_device_remove()
  devres_release_group()  /* frees drvdata */
                                  set_brightness_delayed()
                                    test_and_clear_bit(work_flags)
                                      <-- use-after-free

Because brightness_set_blocking now queues work asynchronously,
multi_intensity_store() returns immediately and devres frees drvdata
before leds_wq executes set_brightness_delayed().

[ ... ]

> @@ -1830,7 +1856,17 @@ static int hid_gos_cfg_suspend(struct hid_device *=
hdev)
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> +	/* Drop queued LED writes before the USB core ceases I/O. There is no
> +	 * replay protocol, so a write lost here stays out of the MCU until
> +	 * userspace writes it again.
> +	 */
> +	smp_store_release(&drvdata->suspended, true);
>  	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
> +	/* Not initialized until the LED is registered. Pairs with
> +	 * smp_store_release in cfg_setup.
> +	 */
> +	if (smp_load_acquire(&drvdata->rgb_registered))
> +		flush_work(&drvdata->led_mc.led_cdev.set_brightness_work);
> =20
>  	return 0;
>  }

[Severity: Medium]
Should hid_gos_cfg_suspend() use led_classdev_suspend() (or set
LED_CORE_SUSPENDRESUME) instead of flushing the private
set_brightness_work field directly?

Because LED_SUSPENDED is never set on led_cdev->flags, active software
blinking via led_timer_function() or an attached LED trigger keeps
re-queuing set_brightness_work after flush_work() returns, defeating the
drain and causing repeated -EBUSY wakeups throughout suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215233634.1433=
248-1-derekjohn.clark@gmail.com?part=3D5
