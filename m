Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796043;
	b=Ay9PBgMFxtILMYrqAjnV8akQfhvR/NdObDRtFxPfAxuoCqsX/PrvdLAiSc0Ub1tDOKub
	 UNavDm28C8QGUZCJ2u1IMWbgQbMaFBzvUSHSQKKCuPZwGx7RF7ZFxzye5ABLQ3edAmneN
	 Hzv3+tR4eGFKPZn6nnsws2AoA8SQxulIisn3PBrY4sXAhqBGYF+Troop/MBNw51aEpqDR
	 G01Sy3Cn9xEfWYNGlZhAwg6e18KwkmSRhfvU7YM+iRNghrDK1T8cDlVEizItLU7MQ1+rf
	 2RHaSr8aqr+jKCXd1Oi0JG+NvSqCSXrJJ1LelwxOiKgFZ8dmLxccXbAt70675JGwa9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YF5rxR7pcxP1MqEdY9TuJ2DpBYj55o7fa8Z9KCB32R4=;
	b=gWelIy+5v5rL/QghazsfyxFAyeRocPrUddaRpFu/Y8AxYWpI0K0hQEtXT81af+V6ihgq
	 G0YRkEQy9vziJ7GsDLEcuQDFhLkwD6i/SWmHMBOEGSZBkGUi2YjQBqD8sAMjZBulvvwiN
	 EM2vqK2PiMosE1lpw2++vl+/E2W3en1jENnSaFfuIxBd0IyOCv1DbrbZsSvUfRFLlrQO/
	 9m5TCQK5xeyd0thFlK+AqHrfImx8b0SWNYrcJgZTz1YK7aG/KZ/VhMHTLfA80/4sjqUSn
	 4c8mbkEr2gD1oLFgQ3RMzN6StEASwoVh0z0EQjWv4xlamcTQKsNbSeFhyqRjme0kVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/lB+c8m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FA7606A31F;
	Fri,  1 Jan 2027 09:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/lB+c8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F34891F000CA;
	Fri,  1 Jan 2027 09:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798796043;
	bh=YF5rxR7pcxP1MqEdY9TuJ2DpBYj55o7fa8Z9KCB32R4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R/lB+c8mvvjsIzUcd1KAm8ifjuuc9oYmIF+hISnzLIhaytT/r18voxNb5Jz8uKIiw
	 QeAOkQRirw+QuO6DZTInm6KFy7zhRxgZvir0froAOeIJYPFZNUxDK6DPdXA5UiDJAI
	 D77a5pGJBWMPnDP6mDRDI20dfFFob+TiQ+rEu6HUN7TO5/K2LlcOaJ6iJ8NPAWDaJL
	 VCTtTGLyknXIGjtKva0cI7lz+PEzEuPz0hKbh1zBp+OG4RqqTlcToQdH289MQ9DpAR
	 wV39TWoEC7ZuaTco8VpzpJcRWN0aP+RqVtdSeuITGdeJMA8LzI3T86WQSSsV6ZiJHX
	 +a+2yO2klvqjA==
Message-ID: <sashiko-outbox-294635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] HID: hid-lenovo-go-s: Use
 brightness_set_blocking for the RGB LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101084032.2345285-6-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
 <20270101084032.2345285-6-derekjohn.clark@gmail.com>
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
Date: Fri, 01 Jan 2027 09:34:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: hid-lenovo-go-s: LED_CORE_SUSPENDRESUME sends
  uninitialized RGB profile
- [Medium] HID: hid-lenovo-go-s: incomplete rgb_cfg_lock in
  rgb_mode_store() and shows
- [Medium] HID: hid-lenovo-go-s: RGB tuple races with multi_intensity
  and raw_event
- [Medium] HID: hid-lenovo-go-s: stale led_cdev->brightness after rapid
  LED writes
- [Low] HID: hid-lenovo-go-s: flush_work() on private
  led_cdev.set_brightness_work
--

commit 3fa20e0f0269199aa9051f2dde554d354c486032
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED

This patch switches the RGB LED callback from brightness_set to
brightness_set_blocking, enables LED_CORE_SUSPENDRESUME, gates MCU
writes during suspend under cfg_mutex, adds rgb_cfg_lock around RGB
profile accesses, and unregisters the LED class device before closing
the HID transport.

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index da9d89f863dfc..f8a3da883b2a3 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c
[ ... ]
> @@ -1167,7 +1182,8 @@ static ssize_t rgb_mode_show(struct device *dev, st=
ruct device_attribute *attr,
>  	if (!rgb_registered)
>  		return -ENODEV;
> =20
> -	ret =3D rgb_cfg_call(drvdata->hdev, GET_RGB_CFG, LIGHT_MODE_SEL, NULL, =
0);
> +	scoped_guard(mutex, &drvdata->rgb_cfg_lock)
> +		ret =3D rgb_cfg_call(drvdata->hdev, GET_RGB_CFG, LIGHT_MODE_SEL, NULL,=
 0);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Should rgb_cfg_lock stay held until drvdata->rgb_mode is validated and
emitted, and also be acquired in rgb_mode_store()?

rgb_mode_store() is the only RGB store that does not take rgb_cfg_lock
around rgb_cfg_call() and its update to drvdata->rgb_mode, so it can
race with rgb_mode_show().

The same early unlock happens in rgb_profile_show(), rgb_effect_show(),
and rgb_speed_show() (via rgb_attr_show()), leaving the range check and
sysfs_emit() outside rgb_cfg_lock where a concurrent store or GET reply
can change the field in between.

[ ... ]

> @@ -1255,8 +1275,8 @@ static ssize_t rgb_profile_range_show(struct device=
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
> @@ -1267,34 +1287,30 @@ static void hid_gos_brightness_set(struct led_cla=
ssdev *led_cdev,
>  /* Pairs with smp_store_release from gos_cfg_setup */
>  	rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
>  	if (!rgb_registered)
> -		return;
> +		return 0;
> =20
> -	if (brightness > led_cdev->max_brightness) {
> -		dev_err(led_cdev->dev, "Invalid argument\n");
> -		return;
> -	}
> +	brightness =3D min_t(enum led_brightness, brightness,
> +			   led_cdev->max_brightness);
> +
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
Can switching to brightness_set_blocking race with multi_intensity_store()
and hid_gos_light_event() and drop color updates or leave
led_cdev->brightness stale?

multi_intensity_store() updates subled_info[0..2].intensity under
led_cdev->led_access, queues set_brightness_work, and drops led_access,
while hid_gos_brightness_set_blocking() runs later under only
rgb_cfg_lock.  An rgb_effect_show() or rgb_speed_show() running before
the worker executes overwrites the pending color with the old MCU state:

CPU0                              kworker
multi_intensity_store()
  subled_info[].intensity =3D new
  led_set_brightness()
    queue_work(set_brightness_work)
rgb_effect_show()
  rgb_attr_show() -> GET_RGB_CFG
  <irq> hid_gos_light_event()
    subled_info[].intensity =3D old
                                  hid_gos_brightness_set_blocking()
                                    rgb_profile[] =3D old  <-- new color lo=
st

Two back-to-back multi_intensity_store() calls can also tear
subled_info[0..2].intensity mid-compose, and the same interleaving after
brightness_store() or led_classdev_resume() overwrites
led_cdev->brightness with the old value (such as 0 after suspend),
causing later effect or speed stores to revert hardware brightness.

In addition, if GET_RGB_CFG times out in mcu_property_out(),
orphan_ack_pending is only drained after the next store has already
composed rgb_profile[] under rgb_cfg_lock, letting a late
hid_gos_light_event() overwrite tuple fields mid-composition.  Staging
the raw reply in raw_event and unpacking it in mcu_property_out() (or
guarding the tuple copy with a spinlock_t) would close that window.

[ ... ]

> -	switch (ret) {
> -	case 0:
> -		led_cdev->brightness =3D brightness;
> -		break;

[Severity: Medium]
Does removing the led_cdev->brightness update leave it stuck at an older
value after rapid brightness writes?

With brightness_set_blocking, if a second non-zero brightness write
arrives while LED_SET_BRIGHTNESS is still pending in
led_cdev->work_flags, led_set_brightness() updates delayed_set_value and
returns early without updating led_cdev->brightness:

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

Because hid_gos_brightness_set_blocking() no longer updates
led_cdev->brightness (and there is no brightness_get callback), the
hardware moves to the new brightness while led_cdev->brightness stays
stale, so later rgb_effect_store(), rgb_speed_store(), or
led_classdev_resume() calls revert hardware brightness.  Tracking the
last non-suspended brightness in drvdata (or updating
led_cdev->brightness when LED_SUSPENDED is not set) would keep them in
sync.

[ ... ]

> @@ -1638,13 +1656,15 @@ static int hid_gos_cfg_probe(struct hid_device *h=
dev,
>  	drvdata->hdev =3D hdev;
> =20
>  	mutex_init(&drvdata->cfg_mutex);
> +	mutex_init(&drvdata->rgb_cfg_lock);
>  	init_completion(&drvdata->send_cmd_complete);
> =20
>  	/* Device is hardwired and name is guaranteed to be unique */
>  	drvdata->led_mc.led_cdev.name =3D "go_s:rgb:joystick_rings";
>  	drvdata->led_mc.led_cdev.max_brightness =3D 0x64;
>  	drvdata->led_mc.led_cdev.color =3D LED_COLOR_ID_RGB;
> -	drvdata->led_mc.led_cdev.brightness_set =3D hid_gos_brightness_set;
> +	drvdata->led_mc.led_cdev.brightness_set_blocking =3D hid_gos_brightness=
_set_blocking;
> +	drvdata->led_mc.led_cdev.flags |=3D LED_CORE_SUSPENDRESUME;

[Severity: Medium]
Can setting LED_CORE_SUSPENDRESUME send a malformed 6-byte SET_RGB_CFG
command to LIGHT_PROFILE_SEL on suspend and resume?

cfg_setup() never queries LIGHT_PROFILE_SEL or the active profile from
the MCU, so drvdata->rgb_profile remains 0 until userspace touches the
profile attribute.  When led_classdev_suspend() or led_classdev_resume()
invokes hid_gos_brightness_set_blocking(), drvdata->rgb_profile + 2
evaluates to LIGHT_PROFILE_SEL (0x02) instead of USR_LIGHT_PROFILE_1..3,
which rgb_cfg_call() accepts and sends with a 6-byte tuple whose first
byte is drvdata->rgb_effect (0).

Even after drvdata->rgb_profile is populated, suspend/resume writes the
unqueried driver defaults (effect 0, speed 0, hardcoded RGB and
brightness 0x50) back to the MCU, overwriting the device's configured
lighting.  Querying the active profile and its tuple during setup (and
rejecting profiles outside 1..3) would avoid both.

[ ... ]

> @@ -1673,6 +1693,13 @@ static void hid_gos_cfg_remove(struct hid_device *=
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
> +	}

[Severity: Low]
Should this driver avoid flushing the private LED core field
led_cdev.set_brightness_work directly (here and in cfg_setup())?

set_brightness_work is internal to drivers/leds/, and flushing it here
works around led_classdev_unregister() flushing before
device_unregister() rather than fixing the teardown ordering in the LED
core.  Clearing drvdata->rgb_registered before unregistering also
suppresses the LED core's LED_OFF call on unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101084032.2345=
285-1-derekjohn.clark@gmail.com?part=3D5
