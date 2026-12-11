Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951607;
	b=jBMgQUu2aIhyvtmcYVJd6AJOPpR9JegY/eCdPqbb4u6c4MM2/Btv0EWm123oWN9K31PB
	 3c6mhfHfBMAZlsMKCV7TFsErpx16UGmrN4bv42oSWQzXg++2SPoxa3vK5lCZMfykUZhId
	 RPyVU7F9uCMVIU4nTd6VxAPKoZUkawsfYaiIDKMOe4mqrSlhzlsny2+UYLJ0PQ1xbmU9K
	 GWfJXdH7bwX+2EFbteXnXwmADJN85i4nkabBgFX47gVW32wXqBUdvLev+DxFZBLrXOmNy
	 j9I++Kk19BzAbjYwL+vO0v3cIN1MUaEVxlSFMBuQut+mdcQ3veI6gO2AD3H5ZodHtjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sP4/qbP4/haAdZwNRE6Cdd5ZZdfR+3CqX4hzv8c2WGQ=;
	b=AbOImpzjebFGGU3DR2zGKmKyLumthA7xXTeQAKSodaD67pymokkyP61osGR7YuAQ7Uyk
	 8I0gGljxWvuAZfVHoAo9FbcKLWTz/iHn0ZSyGnoGTvU/rYD++bpfPGJxiPIkbsfPJj7EZ
	 bsUfnqkIJjkZRbjQ02tZLzysy2+TlinIy7UpfUw90xwRYB3zNbc6YDMM9P1U9NlDKuQsD
	 ezupufQxAr4vHkbs2d+dnS8xSIr8wAcHmND3vPVMZsocpGn/9eCu0o3265CeHGIzYyowh
	 GM4OnCeU7xu5Sy60mUgGwPjm0xiPuJ4fVxaZeMmT2c588wcl3Aw0v0qBTELji7ly9kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGf8FxeO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6061606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 01:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGf8FxeO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D60E1F0093B;
	Fri, 11 Dec 2026 01:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951607;
	bh=sP4/qbP4/haAdZwNRE6Cdd5ZZdfR+3CqX4hzv8c2WGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BGf8FxeO2FpYrO0ZdBKLl0lv1ODsBxsIEt7FwPduMqaNss/IJkGJV+bMm0ZP4R5on
	 QsEsOyoUKuFZwwaaHEu9O+KWhKkgb437IUHTz5dWSyIwu0m6VB+AYhlD2oceXCfE7q
	 0owiOaj8ijOQ3PWjPIuikyyR3a51/Hy+xFe/K6VHeITJ+FcJ1u8xU+p5Gb4zUzcNA2
	 9yRrRCm9ChJuvXsZRk447i/CyO514DVelhIU6vcqLG5WKs/XAgWcyPqZyb0+CfJrRm
	 syrf5la1OapHcI9m6QVEVHhZORi+HhkUa2frS608fZv6vJJ96vjz7IekRIkqItM7Bl
	 irF/2VhQXH4jw==
Message-ID: <sashiko-outbox-262289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] HID: hid-lenovo-go-s: Use brightness_set_blocking
 for the RGB LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211005908.1162868-6-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
 <20261211005908.1162868-6-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 01:13:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] HID: hid-lenovo-go-s: usbhid->urbout UAF race in
  hid_gos_cfg_remove()
- [Medium] HID: hid-lenovo-go-s: LED work not quiesced in
  hid_gos_cfg_suspend()
- [Medium] HID: hid-lenovo-go-s: unlocked RGB state race with
  brightness_set_blocking()
- [Medium] HID: hid-lenovo-go-s: led_set_brightness() skips update/clamp
  when queued
--

commit fec8fe7bd3d71ef0d1516620c90204d2f84992dd
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED

This commit switches the RGB LED callback from brightness_set to
brightness_set_blocking so brightness updates run in process context on
led_cdev->wq, and clears rgb_registered in hid_gos_cfg_remove() before
closing the HID transport.

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index 80b5db72fce68..6069007a6c6ae 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c

[ ... ]

> @@ -1268,11 +1268,11 @@ static void hid_gos_brightness_set(struct led_cla=
ssdev *led_cdev,
>  /* Pairs with smp_store_release from gos_cfg_setup */
>  	rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
>  	if (!rgb_registered)
> -		return;
> +		return 0;
> =20
>  	if (brightness > led_cdev->max_brightness) {
>  		dev_err(led_cdev->dev, "Invalid argument\n");
> -		return;
> +		return -EINVAL;
>  	}
> =20
>  	index =3D drvdata->rgb_profile + 2;

[Severity: Medium]
Can hid_gos_brightness_set_blocking() now race on subled_info[] and the
drvdata->rgb_* fields?

Previously brightness_set ran inline under led_cdev->led_access.  With
brightness_set_blocking, set_brightness_work runs asynchronously on
leds_wq without led_cdev->led_access or drvdata->cfg_mutex while reading
subled_info[0..2].intensity, drvdata->rgb_profile, drvdata->rgb_effect,
and drvdata->rgb_speed.

multi_intensity_store() drops led_cdev->led_access as soon as it queues
set_brightness_work, so a follow-up multi_intensity write can race with
those reads and send a torn color triple to the MCU.  Even a single
userspace thread writing brightness then rgb_effect or rgb_speed can
have its newer setting clobbered:

userspace                         leds_wq
brightness_store()
  queue set_brightness_work
  return to userspace
                                  hid_gos_brightness_set_blocking()
                                    snapshot old rgb_effect
rgb_effect_store()
  rgb_cfg_call() /* sets MCU */
  drvdata->rgb_effect =3D effect
                                    rgb_cfg_call()  <-- overwrites effect

Because hid_gos_brightness_set_blocking() snapshotted the old fields
before cfg_mutex was taken in mcu_property_out(), the delayed write
silently reverts the hardware state while cached drvdata keeps the new
value.

> @@ -1285,17 +1285,13 @@ static void hid_gos_brightness_set(struct led_cla=
ssdev *led_cdev,
> =20
>  	ret =3D rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
>  	switch (ret) {
> -	case 0:
> -		led_cdev->brightness =3D brightness;
> -		break;
>  	case -ENODEV: /* during switch to IAP -ENODEV is expected */
>  	case -ENOSYS: /* during rmmod -ENOSYS is expected */
>  		dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
>  			ret);
> -		break;
> +		return 0;
>  	default:
> -		dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n",
> -			ret);
> +		return ret;
>  	}
>  }

[Severity: Medium]
Does removing the led_cdev->brightness assignment leave
led_cdev->brightness stale on back-to-back writes?

When a brightness write arrives while LED_SET_BRIGHTNESS is still set
from a queued write, led_set_brightness() takes an early return without
clamping brightness or updating led_cdev->brightness:

drivers/leds/led-core.c:led_set_brightness() {
    ...
	if (test_bit(LED_SET_BRIGHTNESS, &led_cdev->work_flags) ||
	    test_bit(LED_BLINK_DISABLE, &led_cdev->work_flags)) {
		led_cdev->delayed_set_value =3D brightness;
		set_bit(LED_SET_BRIGHTNESS, &led_cdev->work_flags);
		queue_work(led_cdev->wq, &led_cdev->set_brightness_work);
		return;
	}
    ...
}

For consecutive writes (such as 50 followed by 80 while the first MCU
transfer is in flight), the MCU receives 80 while led_cdev->brightness
stays 50.  brightness_show() then reports 50, and the next write to
rgb_effect, rgb_speed, or multi_intensity reads led_cdev->brightness and
silently reverts the MCU back to 50.

A rapid write above max_brightness also reaches
hid_gos_brightness_set_blocking() unclamped and fails with -EINVAL
instead of being clamped to 100.

[ ... ]

> @@ -1641,7 +1637,7 @@ static int hid_gos_cfg_probe(struct hid_device *hde=
v,
>  	drvdata->led_mc.led_cdev.brightness =3D 0x50;
>  	drvdata->led_mc.led_cdev.max_brightness =3D 0x64;
>  	drvdata->led_mc.led_cdev.color =3D LED_COLOR_ID_RGB;
> -	drvdata->led_mc.led_cdev.brightness_set =3D hid_gos_brightness_set;
> +	drvdata->led_mc.led_cdev.brightness_set_blocking =3D hid_gos_brightness=
_set_blocking;

[Severity: Medium]
Should the LED work be quiesced on suspend now that brightness writes
and software blink ticks run asynchronously on leds_wq?

leds_wq is not WQ_FREEZABLE, hid_gos_cfg_probe() does not set
LED_CORE_SUSPENDRESUME, and hid_gos_cfg_suspend() only cancels
drvdata->gos_cfg_setup.  Right after hid_gos_cfg_suspend(), usbhid's
hid_suspend() calls hid_cease_io() and kills usbhid->urbin.

Any queued brightness update or active software blink tick then runs
hid_gos_brightness_set_blocking() against a suspended interface, hitting
USB transfer failures or 5 ms MCU timeouts (-EBUSY) and logging errors.
Setting LED_CORE_SUSPENDRESUME (or suspending the LED classdev in
hid_gos_cfg_suspend()) would flush set_brightness_work before USB I/O
stops.

[ ... ]

> @@ -1670,6 +1666,8 @@ static void hid_gos_cfg_remove(struct hid_device *h=
dev)
> =20
>  	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
>  	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
> +	/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
> +	smp_store_release(&drvdata->rgb_registered, false);
>  	hid_hw_close(hdev);
>  	hid_hw_stop(hdev);
>  	hid_set_drvdata(hdev, NULL);

[Severity: High]
Can hid_gos_cfg_remove() free usbhid->urbout while an in-flight
hid_gos_brightness_set_blocking() worker is still using it?

Clearing rgb_registered does not wait for a leds_wq worker that already
passed smp_load_acquire(&drvdata->rgb_registered).  Because led_mc is
devm-registered, hid_device_remove() only runs devres_release_group()
(which calls led_classdev_unregister() and flushes set_brightness_work)
after hid_gos_cfg_remove() has already torn down the HID transport:

hid_gos_cfg_remove()              leds_wq
                                  hid_gos_brightness_set_blocking()
                                    smp_load_acquire(rgb_registered)
                                      /* sees true */
smp_store_release(rgb_registered,
                  false)
hid_hw_close(hdev)
hid_hw_stop(hdev)
  usbhid_stop()
    usb_free_urb(usbhid->urbout)
    usbhid->urbout =3D NULL
                                    rgb_cfg_call()
                                      ...
                                      usbhid_output_report()
                                        usbhid->urbout->pipe
                                          <-- use-after-free

usbhid_output_report() reads usbhid->urbout->pipe without holding
usbhid->mutex, so this races into a use-after-free or NULL pointer
dereference.  Even if urbout->pipe is read before usb_free_urb(),
hid_hw_close() has already stopped usbhid->urbin, stalling the global
ordered leds_wq for up to 5 seconds.

Unregistering the multicolor LED (for example via
devm_led_classdev_multicolor_unregister()) before hid_hw_close() and
hid_hw_stop() would flush set_brightness_work and remove the RGB sysfs
attributes while the transport is still live.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211005908.1162=
868-1-derekjohn.clark@gmail.com?part=3D5
