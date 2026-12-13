Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126389;
	b=3KcgtDzW4Cmr9TAl2ZH3uX3+lK6XIbKAL2h/vNu4RBipCcWDEh0bLIqhODNpTQBA7bng
	 tvBcDMg0TtoY2l9MbejELvvPTue3xgYe0AajJGIi9qojcbYZV8hQ96LOXo7Hq/zKPQ+2/
	 0Anv2JdoepageayAcmyMkDKPZvp67f7EMdZeXCDMBcxIqtntCxQL+Gg2S0McSQjCbe20w
	 zFFQFC8SwH1zqBHkH8FGT5XVUQKAW1jPf2MM+sN+fMdpbL20YjWnqdwDCmWRvVB5di6/I
	 hQJcFEAsKW8zoWIiAtp/ggGZgW3yb62X8ogRT6IR0fdoOyQ8P1RlNEkPY+s7/yEqGaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126389;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HMHzPvhGreSyDV8cOLLpofyhN6QLeZ9dMcoUP+c1WjE=;
	b=V3FnJtAQzdu5KSv3ysGuOcFJ1SqoJ06GfnkjPmchKj4uIieMFZa8ETlAkIdbcnnC01Fu
	 9NqDwKdIp8rJnY04MMASm6zhL74EDIT/vBPRgv9TPDdfbUPzJVviv9pJ8O9lO+/lLdANQ
	 H83XUi319Oz0JIzPsz/PGV4G33mrNgkdfjq+Vpb9UxN5JSjDmeY6YyO0WDDMtlOfiFjM3
	 C32/xDaMoc1pWPowFyHYKU2fx8ycEY3mv/c8XxfWrQcDl3ZqY6dq80ShDp0b9I/6AzlV/
	 Euu4URBMfd9oMqIlB5HO8moi9WH9X57E1EVF1oGIGC6Jfv2IxlWCbWl+VftCNDWqRVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dia9eryX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A032606A31A
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 01:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dia9eryX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA44A1F00936;
	Sun, 13 Dec 2026 01:46:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797126389;
	bh=HMHzPvhGreSyDV8cOLLpofyhN6QLeZ9dMcoUP+c1WjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dia9eryXlmfbtq9XBzAUwQsqq20kEtrgBDCdKZWPmCzZ2T3IVFaztbUrWzdLqJQDI
	 ijKwHsBjPT6bQFiMRYgyfmpbuvbEIwzfhKqtOI8yw/OBOF3/YcoSSl+PdcVC6OZdIZ
	 9QyNC9SU6182jm/n5+Mg0Z+IVTQU5xhy+Fe3AauAZLmpq6UTbBjeef7Po7qYYRHs57
	 oX1BRyy7DCeOYJqDLDfKrjDqIVjB6w/vOrNHxoO5st/SzUkgjpVtGolHE7wsEnDK1X
	 0wR+qj2+KYVVDQPsKONYUGXTcL1dI7VCP4l9cmFa1xROT1Ek/lwDQCJ6OeRXpXO+pM
	 zuiLBvL/lszTQ==
Message-ID: <sashiko-outbox-266184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] HID: ayaneo: Add AYANEO 3 detachable controller
 driver MIME-Version: 1.0 Content-Type: text/plain; charset=UTF-8
 Content-Transfer-Encoding: 8bit
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0w61hcyBNYXJ0w61uZXo=?= <hello@matias.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213013135.42873-1-hello@matias.me>
References: <20261213013135.42873-1-hello@matias.me>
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
Date: Sun, 13 Dec 2026 01:46:28 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] HID: ayaneo: missing hid_hw_power() breaks commands after
  autosuspend
- [Medium] HID: ayaneo: interruptible mutex lock in
  ayaneo_reset_resume()
- [Medium] HID: ayaneo: ayaneo_led_set() stalls global leds_wq behind
  eject/reset
- [Low] HID: ayaneo: substring DMI_MATCH risks matching future models
- [Low] HID: ayaneo: spurious -ENODEV errors and traffic on LED
  unregister
- [Low] HID: ayaneo: direct access to private set_brightness_work and
  duplication
- [Low] HID: ayaneo: unmarked speculative writes race with READ_ONCE()
- [Low] HID: ayaneo: ayaneo_send() ignores short USB transfer counts
--

commit 7665fb32be1a56b1a385ca4804097c58dc6303b0
Author: Mat=C3=ADas Mart=C3=ADnez <hello@matias.me>

HID: ayaneo: Add AYANEO 3 detachable controller driver

This commit adds the hid-ayaneo driver for the AYANEO 3 detachable
controller, exposing module identification, software eject, configuration
reset, rumble intensity, and joystick-ring RGB LED control on its vendor
interface while starting other interfaces on the shared USB ID generically.

> diff --git a/drivers/hid/hid-ayaneo.c b/drivers/hid/hid-ayaneo.c
> new file mode 100644
> index 0000000000000..abb754a2a0534
> --- /dev/null
> +++ b/drivers/hid/hid-ayaneo.c

[ ... ]

> +static int ayaneo_send(struct ayaneo *aya)
> +{
> +	int ret;
> +
> +	ret =3D hid_hw_output_report(aya->hdev, aya->xfer, AYA3_REPORT_SIZE);
> +	if (ret =3D=3D -ENOSYS)
> +		ret =3D hid_hw_raw_request(aya->hdev, aya->xfer[0], aya->xfer,
> +					 AYA3_REPORT_SIZE, HID_OUTPUT_REPORT,
> +					 HID_REQ_SET_REPORT);
> +	if (ret < 0)
> +		return ret;
> +	return 0;
> +}

[Severity: Low]
Should ayaneo_send() reject short transfers when ret < AYA3_REPORT_SIZE?

Both usbhid_output_report() and usbhid_set_raw_report() return the number of
bytes actually transferred (including the skipped report ID 0). Returning 0
on a short write leaves ayaneo_cmd() waiting 300 ms for a reply to a
truncated command instead of returning -EIO immediately.

[ ... ]

> +static int ayaneo_cmd(struct ayaneo *aya, struct aya3_resp *resp, int at=
tempts)
> +{
> +	int attempt, ret;
> +
> +	lockdep_assert_held(&aya->lock);
> +
> +	for (attempt =3D 0; attempt < attempts; attempt++) {
> +		scoped_guard(spinlock_irqsave, &aya->resp_lock) {
> +			reinit_completion(&aya->resp_done);
> +			aya->resp_expect =3D aya->xfer[4];
> +			aya->resp_pending =3D true;
> +		}
> +
> +		ret =3D ayaneo_send(aya);

[Severity: High]
Does ayaneo_cmd() need hid_hw_power() to keep the USB device awake across
command exchanges?

Although ayaneo_probe() keeps the interface open with hid_hw_open(),
usbhid_open() drops its runtime PM reference before returning, and neither
usbhid_output_report() nor usbhid_set_raw_report() acquires one. When USB
autosuspend is enabled and the controller idles, hid_suspend() stops
usbhid->urbin and usb_suspend_both() clears udev->can_submit, so later sysfs
and LED commands fail in usb_hcd_submit_urb() with -EHOSTUNREACH (or time
out if autosuspend fires mid-command).

Bracketing non-resume command transactions with hid_hw_power(hdev,
PM_HINT_FULLON) and PM_HINT_NORMAL avoids this, as other USB HID drivers do.

[ ... ]

> +	level =3D READ_ONCE(aya->vibration);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(ayaneo_rumble_levels); i++) {
> +		if (ayaneo_rumble_levels[i] =3D=3D level)
> +			return sysfs_emit(buf, "%s\n", ayaneo_rumble_names[i]);
> +	}
> +	return -EINVAL;
> +}
> +
> +static ssize_t rumble_intensity_store(struct device *dev,
> +				      struct device_attribute *attr,
> +				      const char *buf, size_t count)
> +{
> +	struct ayaneo *aya =3D dev_get_drvdata(dev);
> +	u8 previous;
> +	int ret;
> +
> +	ret =3D sysfs_match_string(ayaneo_rumble_names, buf);
> +	if (ret < 0)
> +		return ret;
> +
> +	ACQUIRE(mutex_intr, lock)(&aya->lock);
> +	if (ACQUIRE_ERR(mutex_intr, &lock))
> +		return -EINTR;
> +
> +	previous =3D aya->vibration;
> +	aya->vibration =3D ayaneo_rumble_levels[ret];
> +	ret =3D ayaneo_send_config(aya, 0);
> +	if (ret) {
> +		aya->vibration =3D previous;
> +		return ret;
> +	}
> +	return count;
> +}

[Severity: Low]
Do these plain writes to aya->vibration race with READ_ONCE() in
rumble_intensity_show(), and expose uncommitted state while
ayaneo_send_config() is in flight?

rumble_intensity_show() reads aya->vibration locklessly with READ_ONCE(), so
the plain stores here are a data race and let a concurrent reader observe a
new value that is later rolled back if ayaneo_send_config() fails. The same
applies to aya->effect in effect_store() and effect_show(). Passing the
candidate value to ayaneo_send_config() and committing it with WRITE_ONCE()
only on success would avoid both.

[ ... ]

> +static int ayaneo_led_set(struct led_classdev *cdev, enum led_brightness=
 value)
> +{
> +	struct led_classdev_mc *mc =3D lcdev_to_mccdev(cdev);
> +	struct ayaneo *aya =3D container_of(mc, struct ayaneo, mcled);
> +	int ret, i;
> +
> +	ACQUIRE(mutex_intr, lock)(&aya->lock);
> +	ret =3D ACQUIRE_ERR(mutex_intr, &lock);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can ayaneo_led_set() stall the global leds_wq workqueue for several seconds
when an LED update runs concurrently with eject_store() or reset_store()?

The LED core runs brightness_set_blocking callbacks on a single global
ordered workqueue (leds_wq), where mutex_lock_interruptible() cannot be
interrupted by userspace signals. Because eject_store() holds aya->lock
across its poll loop and the 3000 ms minimum settle sleep (3 to ~15
seconds), and reset_store() holds it across msleep(500), any concurrent LED
brightness write or trigger blocks all unrelated LED updates and
led_classdev_unregister() calls system-wide until eject or reset finishes.

Releasing aya->lock across the eject/reset sleeps (with an in-progress flag
returning -EBUSY to concurrent callers) or using a driver-private workqueue
would keep leds_wq unblocked.

[ ... ]

> +static void ayaneo_unregister_led(struct ayaneo *aya)
> +{
> +	led_classdev_multicolor_unregister(&aya->mcled);
> +	flush_work(&aya->mcled.led_cdev.set_brightness_work);
> +}

[Severity: Low]
Should this driver avoid reaching directly into the private
led_classdev.set_brightness_work field?

No other driver outside drivers/leds/ accesses set_brightness_work directly;
if led_classdev_unregister() has a teardown race with a concurrent
brightness store, fixing it in the LED core would avoid coupling hid-ayaneo
to LED core internals. Separately, ayaneo_remove() duplicates these two
calls instead of calling ayaneo_unregister_led(aya).

[ ... ]

> +	cdev->color =3D LED_COLOR_ID_RGB;
> +	cdev->brightness =3D 0;
> +	cdev->max_brightness =3D U8_MAX;
> +	cdev->brightness_set_blocking =3D ayaneo_led_set;
> +
> +	/*
> +	 * Not devm: the LED must be unregistered before hid_hw_stop(), or a
> +	 * racing brightness write could reach a torn-down transport.
> +	 */
> +	ret =3D led_classdev_multicolor_register(&aya->hdev->dev, &aya->mcled);

[Severity: Low]
Can LED unregister on USB disconnect or controller power-off log two
spurious -ENODEV errors, and send an unintended config report on an
unconfigured unbind?

When the controller is powered off (as part of the documented eject
workflow) or unplugged, led_classdev_multicolor_unregister() triggers an
LED_OFF write through ayaneo_led_set() that fails with -ENODEV. Because
LED_HW_PLUGGABLE is not set on cdev->flags,
set_brightness_delayed_set_brightness() logs a dev_err(), and
ayaneo_led_set() also logs hid_err() unconditionally (which setting
LED_HW_PLUGGABLE alone would not suppress).

In addition, on driver unbind or probe rollback after ayaneo_register_led()
when !aya->configured, the unregister LED_OFF callback still sends a 65-byte
config report with default values, bypassing the driver's no-traffic policy.

[ ... ]

> +static const struct dmi_system_id ayaneo_dmi_table[] =3D {
> +	{
> +		.matches =3D {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "AYANEO"),
> +			DMI_MATCH(DMI_BOARD_NAME, "AYANEO 3"),
> +		},
> +	},
> +	{}
> +};

[Severity: Low]
Should DMI_BOARD_NAME use DMI_EXACT_MATCH() instead of substring
DMI_MATCH()?

Because AYANEO differentiates hardware revisions by suffix (such as AYANEO
2S or AIR 1S), a substring match can bind the AYANEO 3 vendor command
interface on future AYANEO 3 variants whose firmware may differ. The
companion ayaneo-ec platform driver uses DMI_EXACT_MATCH(DMI_BOARD_NAME,
"AYANEO 3") for the same board.

[ ... ]

> +static int ayaneo_reset_resume(struct hid_device *hdev)
> +{
> +	struct ayaneo *aya =3D hid_get_drvdata(hdev);
> +	int ret;
> +
> +	/* Transparent interfaces: mirror hid-generic's reset_resume */
> +	if (!aya) {
> +		if (hdev->claimed & HID_CLAIMED_INPUT)
> +			hidinput_reset_resume(hdev);
> +		return 0;
> +	}
> +
> +	ACQUIRE(mutex_intr, lock)(&aya->lock);
> +	ret =3D ACQUIRE_ERR(mutex_intr, &lock);
> +	if (ret)
> +		return ret;
> +
> +	if (aya->configured)
> +		return ayaneo_send_config(aya, 0);
> +	return 0;
> +}

[Severity: Medium]
Can ACQUIRE(mutex_intr) abort ayaneo_reset_resume() with -EINTR if a signal
is pending in the resuming task?

Because the vendor interface is connected with HID_CONNECT_HIDRAW, opening
/dev/hidraw* can trigger synchronous runtime reset_resume in userspace
process context via hidraw_open() -> hid_hw_power(PM_HINT_FULLON) ->
usb_resume_interface() -> hid_reset_resume(). If aya->lock is contended when
a signal arrives, returning -EINTR makes usb_resume_interface() fail
reset_resume and leaves the controller RGB and rumble settings unrestored.
Using uninterruptible guard(mutex)(&aya->lock) avoids aborting PM resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213013135.4287=
3-1-hello@matias.me?part=3D1
