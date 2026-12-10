Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926912;
	b=Bxeh6mfAAkLgmmDgqiGmkXh3B2zTo5dlCLn6HQ6Ex6UI/CBozOzpOFWC9FChO46O1Bnb
	 vlZxby292RpbS13DKcc3k59+E7acOpxFJR+dv4XSZs9j9alfQifN3hh8lkxXF14Tj1lqK
	 NiXObH8PX0UPB2wCBqBQB0G418njVitj+L32Rka5TAn45J+AcNPj/w36xolT5+dVdhKcn
	 BQ28NnyUGRHXoPgSyglbCVHKPNHE7VJEy6UmxrfusLxkyG1c99myxjMjVXRoES8LeUZvF
	 m59WZ3NCSeiLIj16dBs1RSSoNqeZGhhG0EGSynh6wW1y4uwsjRFdNJnaqJDudDHuorA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HRuTZ1kMmoWyevNmFEc/HASGp8R6YLHfHXBGyRdeW54=;
	b=B2niaHUPAbBYru9ZGtJ17I1wULFSBIG8s5XjrbheQ/DZ+9xKovfuEaVo0pBY99SRbSvt
	 D3SM3EMZuH1bhrpRBH+ufXoLcJFwkdmOvG1nDoKRqPjeehufQvqNOcn2+ybkWhDyXOMyz
	 0Te3w6Nyderw2zLwAHzQnsHe+LCEowAjHW4WR6I/tQ6VfNCzU4YO92+OeZpy0CgetTwXG
	 QGnnYCgbw/f88p0pkJzaR5Senyw1e1+q4B/wO6KVG4VgQuzNZ07yvqnQMdhO0M6fOgOTJ
	 Zc01XcHvH9/rd9amB2JjNL1VUiJaOWLh3/6jYyaHXynlzcQc37T+y+9XOyGxsIxxaLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=curVB9Fr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF75606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=curVB9Fr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824041F00936;
	Thu, 10 Dec 2026 18:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926912;
	bh=HRuTZ1kMmoWyevNmFEc/HASGp8R6YLHfHXBGyRdeW54=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=curVB9FrS0cwya3n+WeZ+SZfo1WSjWPoFMe5I0u7AnM9WVVzqN+P9Zp7rC0+9pnVQ
	 F5VPniWj/6MAJJBi9fFZ38oLP8kOuZGO4YMbIWqs/DZcc70GlLX4wN0p8obrDxpbrY
	 0ra1A9MUZ8r+F2igsne+sf44YpPpxyhUMFrKkyPofDizDmVwnAcIxmnbRY15Lz8w09
	 9a5emwrliby68vmtYYi2B6qmxSETY8S+YHNQw5BlfXxBOLmFMWprESS2Tq8xN6FId0
	 Y5W9R5Wkmd2LVBuh1uDI1ix6SpDLDw5tylaijcaZT/rl2kdG6gnkPt2IO969wqxRot
	 2WtKgA1H55AFg==
Message-ID: <sashiko-outbox-261834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 03/19] HID: asus: add support for ROG Ally handhelds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-4-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-4-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:21:52 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] HID: asus: runtime PM self-deadlock in
  hid_asus_ally_reset_resume()
- [Medium] HID: asus: returning -1 in asus_raw_event() suppresses hidraw
  delivery
- [Medium] HID: asus: unignored report 0x0B in asus_input_mapping()
  duplicates gamepad
- [Medium] HID: asus: split report 0x5A handling in ally_vendor_keys()
  causes stuck keys
- [Medium] HID: asus: wrong report type and interface for FF off in
  hid_asus_ally_init()
- [Medium] HID: asus: missing resume_work scheduling in
  asus_reset_resume()
- [Medium] HID: asus: unsynchronized report race in
  ally_gamepad_send_receive_packet()
- [Low] HID: asus: truncated report 0x0B in ally_x_raw_event() reaches
  generic parser
- [Low] HID: asus: wrong return value doc in
  ally_gamepad_send_receive_packet()
--

commit 6d61fd2c441bd4c357014a45cf717d3d7754b206
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for ROG Ally handhelds

This commit adds core ROG Ally and ROG Ally X support to hid-asus,
including MCU readiness checks, per-interface state, Ally X gamepad
input reporting, vendor key handling, and Ctrl+Alt+Del sequence
translation.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 0f337cd9688b4..dc48d55043647 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -358,12 +410,741 @@ static const struct asus_touchpad_info medion_e123=
9t_tp =3D {

[ ... ]

> +static bool ally_vendor_keys(struct input_dev *input, const u8 *data, in=
t size)
> +{
> +	bool is_vendor;
> +
> +	if (size < 2 || data[0] !=3D FEATURE_KBD_REPORT_ID)
> +		return false;
> +
> +	is_vendor =3D data[1] =3D=3D 0x38 || data[1] =3D=3D 0xA6 ||
> +		    data[1] =3D=3D 0xA7 || data[1] =3D=3D 0xA8 ||
> +		    data[1] =3D=3D 0x93;
> +
> +	/* Neither a vendor press nor a release: leave it to the other handlers=
. */
> +	if (!is_vendor && data[1] !=3D 0)
> +		return false;
> +
> +	if (input) {
> +		/*
> +		 * Either AC short press on a ROG Ally or AC short
> +		 * release on a ROG Ally X.
> +		 */
> +		input_report_key(input, KEY_PROG1,
> +				 data[1] =3D=3D 0x38 || data[1] =3D=3D 0x93);
> +
> +		/* CC short press & release */
> +		input_report_key(input, KEY_F16, data[1] =3D=3D 0xA6);
> +
> +		/* AC long press */
> +		input_report_key(input, KEY_F17, data[1] =3D=3D 0xA7);
> +
> +		/* AC long release */
> +		input_report_key(input, KEY_F18, data[1] =3D=3D 0xA8);
> +
> +		input_sync(input);
> +	}
> +
> +	/*
> +	 * Only the vendor codes are consumed. They are reported on this
> +	 * interface's evdev above, so hid-core never sees them pressed. Note
> +	 * that 0xA8 ("AC long release") is itself a usage the firmware sends,
> +	 * not the report that clears one. Everything else, including the 0x00
> +	 * report that clears a held usage, must still reach hid-core: it can
> +	 * only release the usages it saw pressed if it sees the report that
> +	 * clears them.
> +	 */
> +	return is_vendor;
> +}

[Severity: Medium]
Can splitting report 0x5A between ally_vendor_keys() and hid-core leave
keys stuck pressed on the shared input_dev?

asus_input_mapping() maps these usages alongside other 0x5A usages such
as 0xA5 (KEY_F15) on the same input_dev with EV_REP enabled.  If a 0x5A
report transitions directly from 0xA6 to 0xA5 without an intervening 0x00
report, ally_vendor_keys() returns false without releasing KEY_F16, and
hid-core never saw 0xA6 pressed so it will not release it either.

The reverse transition (0xA5 directly to 0xA6) suppresses the report from
hid-core, leaving KEY_F15 stuck pressed.  Also, when input is NULL,
ally_vendor_keys() skips reporting the keys but still returns true,
dropping the report completely.

[ ... ]

> +/**
> + * ally_gamepad_send_receive_packet() - Send a packet and receive the re=
sponse
> + * @hdev: HID device
> + * @buf: buffer containing the packet data to send and receive response =
in
> + * @len: length of buffer
> + *
> + * Return: 0 on success, negative errno on failure.
> + */
> +static int ally_gamepad_send_receive_packet(struct hid_device *hdev,
> +					    u8 *buf, size_t len)
> +{
> +	int ret;
> +
> +	ret =3D ally_dev_set_report(hdev, buf, len);
> +	if (ret >=3D 0) {
> +		memset(buf, 0, len);
> +		ret =3D ally_dev_get_report(hdev, buf, len);
> +	}
> +
> +	return ret;
> +}

[Severity: Low]
Does the Return: comment match what ally_gamepad_send_receive_packet()
actually returns?

ally_dev_get_report() calls hid_hw_raw_request(), which returns the
positive number of bytes transferred on success rather than 0.  Future
callers checking if (ret) instead of if (ret < 0) would treat success as
an error.

[ ... ]

> +static bool ally_x_raw_event(struct input_dev *input, u8 *data, int size)
> +{

[ ... ]

> +	if (data[0] !=3D HID_ALLY_X_INPUT_REPORT)
> +		return false;
> +
> +	/*
> +	 * hid-core only guarantees size >=3D 1 and does not zero-pad short
> +	 * reports before ->raw_event, so a truncated transfer would leave the
> +	 * payload below pointing at stale DMA buffer contents.
> +	 */
> +	if (size < 1 + sizeof(*in_report))
> +		return false;

[Severity: Low]
Should a truncated HID_ALLY_X_INPUT_REPORT return true here instead of
false?

Returning false lets asus_raw_event() forward the short 0x0B report to
hid_report_raw_event(), where the generic parser zero-pads it and emits
spurious zeroed input events rather than discarding it.

[ ... ]

> +static int hid_asus_ally_init(struct hid_device *hdev)
> +{
> +	int ret;
> +
> +	/* Failure at this point is non-critical. The packet goes to this inter=
face. */
> +	ret =3D ally_gamepad_send_packet(hdev, ally_force_feedback_off,
> +				       sizeof(ally_force_feedback_off));
> +	if (ret < 0)
> +		hid_err(hdev, "Ally failed to init force-feedback off: %d\n", ret);
> +
> +	return 0;
> +}

[Severity: Medium]
Is ally_force_feedback_off being sent to the right interface and with the
right report type here?

hid_asus_ally_init() runs on HID_ALLY_INTF_CFG_IN (endpoint 0x83) and
sends ally_force_feedback_off (report ID 0x0D) through
asus_kbd_set_report() as a HID_FEATURE_REPORT.  Report 0x0D is an output
report belonging to the Ally X gamepad interface (endpoint 0x87), so
asus_report_len(hdev, 0x0D) on endpoint 0x83 fails with -EINVAL, leaving
force feedback active and logging a spurious error on every probe and
reset-resume.

[ ... ]

> @@ -675,6 +1458,25 @@ static int asus_raw_event(struct hid_device *hdev,
>  	if (drvdata->quirks & QUIRK_MEDION_E1239T)
>  		return asus_e1239t_event(drvdata, data, size);
> =20
> +	if (drvdata->quirks & QUIRK_ROG_ALLY_XPAD) {
> +		/*
> +		 * Return -1 to suppress further processing by the generic HID
> +		 * input parser for reports we fully handle. The interface is
> +		 * published with rcu_assign_pointer() only after its fields
> +		 * are set, and is kept alive by the RCU read-side lock even
> +		 * if it races with the teardown in asus_remove(). Letting
> +		 * report 0x0B reach the default parser creates a generic
> +		 * gamepad and Steam Input overlaps.
> +		 */

[Severity: Medium]
Does suppressing report 0x0B in asus_raw_event() actually prevent a
duplicate generic gamepad evdev from being created?

hid_hw_start(hdev, HID_CONNECT_DEFAULT) runs before hid_asus_ally_probe(),
and asus_input_mapping() does not return -1 for field->report->id =3D=3D
HID_ALLY_X_INPUT_REPORT.  hidinput_connect() therefore maps report 0x0B
onto a generic gamepad input_dev before ally_x_setup_input() registers
the dedicated ASUS ROG Ally X Gamepad node, leaving both evdev nodes
exposed to userspace.

> +		rcu_read_lock();
> +		intf =3D rcu_dereference(drvdata->ally); /* fields are published */
> +		stop_parsing =3D hid_asus_ally_raw_event(hdev, intf, data, size);
> +		rcu_read_unlock();
> +
> +		if (stop_parsing)
> +			return -1;
> +	}

[Severity: Medium]
Does returning -1 from asus_raw_event() break /dev/hidraw* delivery for
report 0x0B and the 0x5A vendor key codes?

In drivers/hid/hid-core.c:__hid_input_report(), any negative return from
raw_event() jumps past hid_report_raw_event():

drivers/hid/hid-core.c:__hid_input_report() {
	...
	if (hdrv && hdrv->raw_event && hid_match_report(hid, report)) {
		ret =3D hdrv->raw_event(hid, report, data, size);
		if (ret < 0)
			goto unlock;
	}

	ret =3D hid_report_raw_event(hid, type, data, bufsize, size, interrupt);
	...
}

Skipping hid_report_raw_event() also skips hidraw_report_event(), which
regresses userspace hidraw consumers such as Steam Input and Handheld
Daemon that previously received these reports.  Connecting custom-parsed
interfaces with HID_CONNECT_HIDRAW (or ignoring the usages in
asus_input_mapping()) and returning 0 from raw_event() avoids dropping
hidraw reports.

[ ... ]

> @@ -1668,6 +2485,22 @@ static int __maybe_unused asus_reset_resume(struct=
 hid_device *hdev)
>  	if (drvdata->tp)
>  		return asus_start_multitouch(hdev);
> =20
> +	if (drvdata->quirks & QUIRK_ROG_ALLY_XPAD) {
> +		/*
> +		 * hid_asus_ally_reset_resume() only NULL-tests the interface,
> +		 * it never dereferences it: rcu_access_pointer() suffices and
> +		 * does not need an RCU read-side section, which would be
> +		 * illegal here anyway as the reset resume sleeps in the raw
> +		 * request it sends to the device.
> +		 */
> +		ret =3D hid_asus_ally_reset_resume(hdev,
> +						 rcu_access_pointer(drvdata->ally));
> +		if (ret) {
> +			hid_err(hdev, "Failed to resume ROG Ally HID extensions: %d\n", ret);
> +			return ret;
> +		}
> +	}

[Severity: High]
Can hid_asus_ally_reset_resume() self-deadlock in runtime PM when the
USB device is resuming from RPM_SUSPENDED?

hid_asus_ally_init() sends its report via asus_kbd_set_report(), which
calls hid_hw_power(hdev, PM_HINT_FULLON) -> usb_autopm_get_interface().
When a reset-resume runs while the parent udev->dev is in RPM_RESUMING,
the nested pm_runtime_resume_and_get(&intf->dev) waits for udev->dev to
finish resuming:

rpm_resume(&udev->dev, 0)         /* sets runtime_status =3D RPM_RESUMING */
  usb_runtime_resume()
    usb_resume_both()
      usb_resume_interface(..., reset_resume=3D1)
        hid_reset_resume()
          asus_reset_resume()
            hid_asus_ally_reset_resume()
              hid_asus_ally_init()
                asus_kbd_set_report()
                  hid_hw_power(hdev, PM_HINT_FULLON)
                    usb_autopm_get_interface()
                      pm_runtime_resume_and_get(&intf->dev)
                        rpm_resume(&udev->dev, 0)  <-- sleeps forever

This hangs the resuming thread permanently in TASK_UNINTERRUPTIBLE.
Sending the reset-resume request without calling hid_hw_power() avoids
re-entering rpm_resume().

>  	return 0;
>  }

[Severity: Medium]
Should asus_reset_resume() also schedule intf->resume_work to release
stuck vendor keys?

USB core invokes either driver->reset_resume() or driver->resume(), never
both.  When the Ally resets across suspend/resume, asus_resume() is not
called, so ally_resume_work_fn() never runs and vendor keys (KEY_F16,
KEY_F17, KEY_F18, KEY_PROG1) can remain stuck pressed.

[ ... ]

> @@ -1801,12 +2635,22 @@ static int asus_probe(struct hid_device *hdev, co=
nst struct hid_device_id *id)
>  		}
>  	}
> =20
> -	/* Laptops keyboard backlight is always 0x5a */
> +	/* Laptops keyboard backlight is always FEATURE_KBD_REPORT_ID */
>  	if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
>  	    (asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID)) &&
>  		(asus_kbd_register_leds(hdev)))
>  		hid_warn(hdev, "Failed to initialize backlight.\n");
> =20
> +	if (drvdata->quirks & QUIRK_ROG_ALLY_XPAD) {
> +		ally =3D hid_asus_ally_probe(hdev);
> +		if (IS_ERR(ally))
> +			hid_err(hdev, "Failed to initialize ROG Ally HID extensions: %ld\n",
> +				PTR_ERR(ally));
> +		else
> +			/* Readers take this with rcu_dereference(). */
> +			rcu_assign_pointer(drvdata->ally, ally);
> +	}

[Severity: Medium]
Can asus_work() interleave a backlight FEATURE_KBD_REPORT_ID write
between the SET_REPORT and GET_REPORT in
ally_gamepad_send_receive_packet()?

ROG Ally devices carry both QUIRK_USE_KBD_BACKLIGHT and
QUIRK_ROG_ALLY_XPAD.  asus_kbd_register_leds() registers the backlight
listener before hid_asus_ally_probe() runs, which immediately queues
kbd_led_work in asus-wmi and schedules asus_work():

CPU0                                  CPU1
asus_probe()
  asus_kbd_register_leds()
    asus_hid_register_listener()
      queue_work(kbd_led_work)
  hid_asus_ally_probe()
    ally_gamepad_check_ready()
      ally_gamepad_send_receive_packet()
        ally_dev_set_report()
                                      asus_work()
                                        asus_kbd_set_brightness()
                                          asus_kbd_set_report()
        ally_dev_get_report()  <-- reads response to wrong report

Because nothing serializes ally_gamepad_send_receive_packet() against
asus_work(), the concurrent 0x5A write can clobber the MCU transaction
and cause ally_gamepad_check_ready() (or later command exchanges
concurrent with backlight updates) to read a mismatched response.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D3
