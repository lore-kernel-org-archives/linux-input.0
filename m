Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862896;
	b=MDnVa5/B2QnHE0KGz6bMYt7nJl0ieePohK1wrkGPBq4Nj/E3yWVDBzf+fUD9kyURbe2R
	 Y43vIubYTR7vQmfLoGq4vPqKEguc7K9SZZ1BM+QvhUYoASsGpEXC5Gqow1jMndxPpJQNG
	 FFfECnztrfGx+C8/r7O2kSkVpCIxqSe0se67cvIYf1Y6K+Kyp7i1CRg1Jxj4X0W6H2MA+
	 5KIz7Xw0PxxeH4dZd0rFSvU8VG2iQiz4l2ipgvSvs2rrNNJLG/GkKMy4QhZbBq3ccACSC
	 T0wovGlXpU75YJbA0MAHCbHRF8YagNst4dB1M7U0+mR1eTewi8P/qWZPMSWNRJkJmFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z4J/DR6z6G+HAbswri/daOgDEOoSQTfn9ZefmIU/n5g=;
	b=T7yiY05TKJpTAWPq06dIkTfJNYusTLiC1xB5hd35DlwSS4ItU+mUIzuAGJwlOvfD5f7c
	 4q4Xf1f7+3ac7frYpHqwM7R+LpBK13GMPVjf+rSlCmhT9amqSBFUulrS/NX8fYCM0n3N1
	 A+3cJo4UoxQ0jDQS/RWNt5Xcg/dCThXO3A3nKyTX2eqd763OsxwZB6ONQrEyhHzIMiiGE
	 RdrDPxvwaxKj487Bb1grXGkbF8VIscHZvv1s8JawZ/bYstD+6uYOnTjSl1PHN+Xn4vcxK
	 KzXiSEag+pH8QqY5nqC+l0+902yMDDInkwtA0f51Nj+Jd6ycuw8Uf9rT9XucywIEGBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAbrcQyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05035606A31A;
	Thu, 10 Dec 2026 00:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAbrcQyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD8F1F00936;
	Thu, 10 Dec 2026 00:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862895;
	bh=z4J/DR6z6G+HAbswri/daOgDEOoSQTfn9ZefmIU/n5g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iAbrcQyAt1+KyDqukwBrAiD9D1bgzvOB53rHPjF3BpINF+WHUrgy0KK2bfPrRRlRK
	 EO+g8QAjEJbkiibIx4PvvPhGc95HsCq/532iiloLhzZd8D1CVRDkIcjgaRvSaRq2qj
	 0rKX0jCZW2sZYhxuKqFoLIlLTjguMY+I8cJBE/M+aJbw/wbeEyKg5ufVTzk8pfiRQV
	 P85l+fZjOdl/uV23+n3cV7HGNXHhDdxfeT8CKNMPWLsG0NfM2BVGCf+HQ1PhgiG7Y3
	 s2d5foTJi8snuBdYQyN4r/TjWs6oKGlTeF6EIpsryxp5chOkQ+VVrubC95q0F9mRiD
	 L/lbKIZYRygHg==
Message-ID: <sashiko-outbox-259928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] HID: hid-msi: Keep RGB state in driver memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <12a868a547c05c9c946be0b37b10fbdb19ceeb85.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
 <12a868a547c05c9c946be0b37b10fbdb19ceeb85.1796595081.git.derekjohn.clark@gmail.com>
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
Date: Thu, 10 Dec 2026 00:34:55 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: hid-msi: UAF in claw_remove() from re-armed rgb_queue
- [Medium] HID: hid-msi: stale LED class state after post-registration
  MCU resync
- [Low] HID: hid-msi: missing Fixes trailer for RGB state
  synchronization fix
- [Low] hid: hid-msi: unclamped brightness stored in
  claw_led_brightness_set()
--

commit 352b37525ed0e0cfe0f91fd7cc6ba4637bf37b4c
Author: Derek J. Clark <derekjohn.clark@gmail.com>

> HID: hid-msi: Keep RGB state in driver memory
>
> The RGB brightness handler ignores the value it is given. The frame
> composer reads led_cdev->brightness 50 ms later in the work item. That
> field belongs to the LED core, and led-core writes it without a lock the
> driver holds: led_set_brightness_nosleep() updates it from a timer when
> software blink is running. The frame sent to the MCU can carry a blink
> value instead of the value that was requested.
>
> Color has the same problem from the other side. claw_apply_monocolor()
> and claw_apply_breathe() read subled_info[] under frame_lock, while
> multi_intensity_store() writes those fields under led_cdev->led_access.
>
> Keep a copy of both values in the driver. claw_led_brightness_set() now
> stores the brightness it receives. claw_rgb_snapshot_color() copies
> subled_info[] under led_access in the worker before a frame is composed.
> claw_profile_event() records what the MCU reported in driver state
> instead of writing core fields. claw_rgb_seed_led_state() publishes the
> config read at probe to the LED class before the LED device is
> registered, so brightness_show() and multi_intensity_show() still report
> the device state.
>
> claw_remove() stops the work item before the LED device is unregistered.
> The worker now reads LED class state, so a work item still running after
> the unregister would read a device that no longer exists and keep
> writing to the MCU.
>
> frame_lock may be taken under led_access, never the other way around.
>
> Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>

[Severity: Low]
This fixes unsynchronized LED core field accesses and an ignored
brightness parameter introduced when the RGB interface was added.  Should
this include:

  Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 4836d4e6490c1..ad558d14416df 100644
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
> @@ -1694,6 +1711,9 @@ static void claw_led_brightness_set(struct led_clas=
sdev *led_cdev,
>  			return;
>  	}
> =20
> +	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
> +		drvdata->rgb_brightness =3D brightness;
> +
>  	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(5=
0));
>  }

[Severity: Low]
Can brightness exceed max_brightness (0x64) here?

When software blinking is stopping (LED_BLINK_DISABLE is set, for example
when power_supply_update_status_leds() calls led_trigger_event() with
LED_OFF followed by LED_FULL), led_set_brightness() stores brightness in
led_cdev->delayed_set_value without clamping it, and
set_brightness_delayed() passes that unclamped value to
claw_led_brightness_set().  That sends out-of-range brightness values
(> 0x64) to the MCU, and unclamped sysfs writes >=3D 256 wrap modulo 256
when stored in u8 rgb_brightness.

Clamping with min_t(unsigned int, brightness, led_cdev->max_brightness)
would prevent both.

[ ... ]

> @@ -1779,6 +1812,8 @@ static void cfg_setup_fn(struct work_struct *work)
>  		rgb_registered =3D smp_load_acquire(&drvdata->rgb_registered);
> =20
>  	if (!rgb_registered && rgb_ready) {
> +		claw_rgb_seed_led_state(drvdata);
> +
>  		ret =3D led_classdev_multicolor_register(&drvdata->hdev->dev,
>  						       &drvdata->led_mc);
>  		if (ret) {

[Severity: Medium]
Does skipping claw_rgb_seed_led_state() when rgb_registered is already
true leave led_cdev.brightness and subled_info[] stale after a
post-registration MCU resync?

When cfg_setup_fn() runs again after the LED device is registered (for
example from cfg_resume_fn() when gp_registered is still false),
claw_profile_event() reloads the MCU values into drvdata->rgb_brightness
and drvdata->rgb_color without updating the LED class state.  Userspace
then reads stale brightness and multi_intensity values even after
KOBJ_CHANGE, and the next non-color RGB update calls
claw_rgb_snapshot_color(), overwriting drvdata->rgb_color with the stale
subled_info[] values and writing them back to the MCU.

[ ... ]

> @@ -1976,12 +2011,14 @@ static void claw_remove(struct hid_device *hdev)
>  	if (gp_registered)
>  		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
> =20
> -	if (rgb_registered) {
> +	if (rgb_registered)
>  		device_remove_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group=
);
> -		led_classdev_multicolor_unregister(&drvdata->led_mc);
> -	}
> +
>  	cancel_delayed_work_sync(&drvdata->rgb_queue);
> =20
> +	if (rgb_registered)
> +		led_classdev_multicolor_unregister(&drvdata->led_mc);
> +
>  	hid_hw_close(hdev);
>  }

[Severity: Medium]
Can claw_led_brightness_set() re-arm drvdata->rgb_queue after
cancel_delayed_work_sync() returns here, causing a use-after-free on
drvdata?

CPU0                                CPU1
claw_led_brightness_set()
  lock(registration_lock)
  rgb_registered =3D=3D true
  unlock(registration_lock)
                                    claw_remove()
                                      lock(registration_lock)
                                      rgb_registered =3D false
                                      unlock(registration_lock)
                                      device_remove_group(...)
                                      cancel_delayed_work_sync(&rgb_queue)
  mod_delayed_work(&rgb_queue, ...)
                                      led_classdev_multicolor_unregister(..=
.)
                                      hid_hw_close(hdev)
                                    devres_release_group() -> kfree(drvdata)
                                    [50 ms later: rgb_queue timer fires]
                                      <-- use-after-free on drvdata

device_remove_group() only drains the custom RGB sysfs attributes, not
LED core callers such as brightness_store(), triggers, or software blink.
Because claw_led_brightness_set() drops registration_lock before calling
mod_delayed_work(), an in-flight callback can arm rgb_queue after
cancel_delayed_work_sync() has returned, leaving an active timer in
devm-allocated drvdata when hid_device_remove() frees it.

Using disable_delayed_work_sync(&drvdata->rgb_queue) instead of
cancel_delayed_work_sync() would drain any running worker before
led_access is destroyed and prevent late mod_delayed_work() calls from
re-arming it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796595081.gi=
t.derekjohn.clark@gmail.com?part=3D4
