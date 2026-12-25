Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218008;
	b=giWU7HqgTyKjOtyqQgDP683nbjcAbti3uilHqstv2Q/IOL5V7C1Jw1R8Fxlch0cx6m2k
	 QK4vizbpBHnIMV7ozrn7QgrU1DILfuAXAd/eRHY+8sG1Q2pH84vgCSIeW6WvyiXqo7IBe
	 OHcwMjYxGmtDjocrCLYYWuuD138hhhGuuItqP7dcg3hPhaMHLcOKhyGoUhvZd+fNG8Xx9
	 7RGbo7SVSxsVix88yz1W80kVJGOigt+MN1jbAL/RH5DvR4LuJ9xE6eeEMfftonPNk+x/x
	 Pef4A/QFPvJYXRccU94P0Ygny10iiVHmRNc6JiUEedA0DiuGKasli77elRbxSK8WLeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t0QQu561NYjymJ2NLMgTAyJ/w/GaOtNrSCDBA2y88m8=;
	b=owAKUP+vedLd3pUZv46aadjYLkbJXRYJI1nWALkFKceGyPQfDwdlVoMtbooff5f534FM
	 7yDcIZuWt0fVeZ4Wdg8nOgXSZ+0PNwXQx4sWX5HDgxbuYyyjfTvRynKK2rTFTKwssphve
	 tI8Cs6KBTpFS7ylojkfbC3o7hVqivg0qHXO8iOE5bNcmnzdItRbf0f7SNT/Vv75RyKoqm
	 shq2ILEFcjxu7cynsrcU0RK/5Do172//isI11P+FxfiQM48dGNQ7bHbvfWap6WLPdmVMo
	 3L4WMBLwgHma1B1uCCLVLo1Q4l8WSFpxHAH5evdBlN8Su3OCPzr7dvW57NnB3wYxCvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtpUr1YT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0509A606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 17:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtpUr1YT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F6C1F000D9;
	Fri, 25 Dec 2026 17:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798218007;
	bh=t0QQu561NYjymJ2NLMgTAyJ/w/GaOtNrSCDBA2y88m8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dtpUr1YTELr/su3eLd82jCLJQUWGx94L0xXvjoGNV25KZRu+//Q1UzRMwub9YU2mB
	 dKOnC71in06Z9CpP/nVu8f9VMONn0VgTTTp3ujNBcFe0zO6Efl401xWsT1/5Q8UAC+
	 sqTwoXktJSmgmFqKWed9H86wHUn9UXIrb5+Sze69IMatAszuSSPw8vLy3elbjB6hhc
	 J0HXk5/xyKTF9xldWa+ViVYZO2TPiA726ZLdycVBRUjdty4R4icOATvUMNU7b1DdVd
	 T0LbEWP8U9MGOYSgfcEV+zc0ncREjuVoLmZX5OTaoTNDSk71ZQmGO24eXesEFDj+dS
	 HQ5Axw5lyVtfQ==
Message-ID: <sashiko-outbox-288351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: asus: Support single-zone I2C LampArray keyboard
 backlights
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Feng" <steven@joint-cloud.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <tencent_1C65EFF654F87089E102620F0A2F15952C08@qq.com>
References: <tencent_1C65EFF654F87089E102620F0A2F15952C08@qq.com>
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
Date: Fri, 25 Dec 2026 17:00:06 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] HID: asus: LampArray takeover disables autonomous mode and
  forces white RGB
- [Medium] HID: asus: asus_kbd_set_fn_lock() bypasses LampArray report
  ID overlap guard
- [Medium] HID: asus: asus_kbd_register_leds() skips LampArray fallback
  on report 0x5a
- [Medium] HID: asus: asus_remove() sends LampArray I2C report after
  device power-down
- [Medium] HID: asus: unclamped brightness wraps u8 in
  asus_lamp_array_set_brightness()
- [Medium] HID: asus: LampArray ignores lamp attributes and hardcodes
  U8_MAX intensity
- [Medium] HID: asus: asus_reset_resume() replays unset zero brightness
  on LampArray
- [Low] HID: asus: split __free(kfree) declaration in
  asus_kbd_init_lamp_array()
--

commit 9c7b31f6ae550304ee56bb8d8820146d48f3c780
Author: Steven Feng <steven@joint-cloud.com>

HID: asus: Support single-zone I2C LampArray keyboard backlights

This commit adds HID LampArray keyboard backlight fallback for I2C ASUS
keyboards that lack the vendor 0x5a backlight report, discovering the
LampArray feature reports by usage and size and routing brightness updates
through the existing WMI listener.  It also avoids sending vendor
handshakes to overlapping LampArray report IDs, replays brightness on
reset-resume, and restores autonomous mode on removal.

Link: https://github.com/OpenGamingCollective/asusctl/issues/284

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 4f5749c9b2dbb..4514f2781b731 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +static int asus_lamp_array_set_brightness(struct hid_device *hdev, u8 br=
ightness)
> +{
> +	struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	u8 value =3D brightness * U8_MAX / ASUS_EV_MAX_BRIGHTNESS;

[Severity: Medium]
Can this multiplication overflow u8 when brightness exceeds
ASUS_EV_MAX_BRIGHTNESS?

In drivers/platform/x86/asus-wmi.c, do_kbd_led_set() drops asus_ref.lock
across kbd_led_update() and then passes the re-read asus->kbd_led_wk to
listener->brightness_set():

CPU0                              CPU1
do_kbd_led_set()
  asus->kbd_led_wk =3D clamp(...)
  unlock(&asus_ref.lock)
  kbd_led_update(asus)
                                  kbd_led_set_by_kbd(-1)
                                    asus->kbd_led_wk =3D -1
  lock(&asus_ref.lock)
  listener->brightness_set(-1)    <-- truncates to 255, wraps to 171

When brightness down from 0 writes -1, kbd_led_update_all() skips negative
values, leaving the backlight stuck at 171/255.  Clamping brightness
before scaling avoids the wrap.

> +	const u8 buf[] =3D {
> +		drvdata->lamp_range_update_id, ASUS_LAMP_UPDATE_COMPLETE,
> +		0, 0, 0, 0,	/* First and last lamp ID, both zero */
> +		value, value, value, U8_MAX,
> +	};

[Severity: Medium]
Does hardcoding U8_MAX for the intensity channel break monochrome
LampArray keyboards?

asus_kbd_init_lamp_array() claims any single-lamp keyboard LampArray
without querying LampAttributesResponseReport for lamp 0.  On keyboards
that drive brightness from IntensityUpdateChannel (with zero RGB level
counts), writing U8_MAX leaves the backlight stuck at full brightness even
when brightness is 0.  Devices with fewer than 256 channel levels also get
out-of-range values, and non-programmable lamps are still claimed.

> +	int ret;
> +
> +	ret =3D asus_lamp_array_control(hdev, false);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D asus_kbd_set_report(hdev, buf, sizeof(buf));
> +	if (ret =3D=3D sizeof(buf))
> +		return 0;

[Severity: Medium]
Does disabling autonomous mode here permanently override WMI RGB modes and
userspace LampArray colors with static white?

When asus-wmi is bound with kbd_led_avail set, asus_hid_register_listener()
immediately queues kbd_led_work during probe, which invokes
asus_lamp_array_set_brightness().  Because autonomous mode is never
restored until driver removal, any I2C 0b05:19b6 TUF laptop using WMI
kbd_rgb_mode effects or hidraw LampArray clients is forced into static
white on boot, brightness updates, and resume.

[ ... ]

> @@ -979,7 +1028,80 @@ static bool asus_has_report_id(struct hid_device *h=
dev, u16 report_id)
>  	return false;
>  }
> =20
> -static int asus_kbd_register_leds(struct hid_device *hdev)
> +/* Never send a vendor handshake to a LampArray feature report. */
> +static bool asus_has_vendor_report(struct hid_device *hdev, u8 id)
> +{
> +	struct hid_report *report =3D hdev->report_enum[HID_FEATURE_REPORT].rep=
ort_id_hash[id];
> +
> +	if (hdev->bus =3D=3D BUS_I2C && report && report->application =3D=3D AS=
US_LAMP_ARRAY_USAGE)
> +		return false;
> +
> +	return asus_has_report_id(hdev, id);
> +}

[Severity: Medium]
Should asus_kbd_set_fn_lock() also be guarded by
asus_has_vendor_report(hdev, FEATURE_KBD_REPORT_ID)?

The I2C 0b05:19b6 entry in asus_devices[] sets QUIRK_HID_FN_LOCK, so
asus_input_configured() at probe and asus_event() on KEY_FN_ESC
unconditionally send a 64-byte SET_REPORT to feature report 0x5a.  If
firmware assigns ID 0x5a to a LampArray feature report, that payload
corrupts LampArray state (for example, byte 1 is 0xd0, which re-enables
autonomous mode on LampArrayControlReport); if 0x5a does not exist, it
issues invalid I2C-HID transfers and logs errors.

[ ... ]

> +static bool asus_kbd_init_lamp_array(struct hid_device *hdev)
> +{
> +	struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	struct asus_lamp_array_attributes *attrs __free(kfree) =3D NULL;
> +	u8 attributes, control, update;
> +	int ret;
> +
> +	if (hdev->bus !=3D BUS_I2C)
> +		return false;
> +
> +	attributes =3D asus_lamp_report_id(hdev, ASUS_LAMP_ARRAY_ATTRIBUTES, si=
zeof(*attrs));
> +	control =3D asus_lamp_report_id(hdev, ASUS_LAMP_ARRAY_CONTROL, 2);
> +	update =3D asus_lamp_report_id(hdev, ASUS_LAMP_RANGE_UPDATE, 10);
> +	if (!attributes || !control || !update)
> +		return false;
> +
> +	attrs =3D kzalloc_obj(*attrs);

[Severity: Low]
This isn't a bug, but per the cleanup.h convention, __free(kfree)
variables should be defined and initialized at the allocation site rather
than initialized to NULL at the top of the function.  Using
sizeof(struct asus_lamp_array_attributes) in asus_lamp_report_id() lets
attrs be declared directly at kzalloc_obj().

[ ... ]

> @@ -1009,6 +1131,22 @@ static int asus_kbd_register_leds(struct hid_devic=
e *hdev)
>  			le16_to_cpu(udev->descriptor.idProduct));
>  	}
> =20
> +	return 0;
> +}
> +
> +static int asus_kbd_register_leds(struct hid_device *hdev, bool is_vendo=
r)
> +{
> +	struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	int ret;
> +
> +	if (is_vendor && asus_has_vendor_report(hdev, FEATURE_KBD_REPORT_ID)) {
> +		ret =3D asus_kbd_init_vendor_leds(hdev);
> +		if (ret)
> +			return ret;
> +	} else if (!asus_kbd_init_lamp_array(hdev)) {
> +		return 0;
> +	}

[Severity: Medium]
Does returning early here prevent LampArray fallback on hybrid I2C
keyboards that also expose report ID 0x5a?

asus_has_vendor_report() delegates to asus_has_report_id(), which matches
0x5a in input and output reports as well as feature reports.  If an I2C
keyboard has a vendor hotkey input report 0x5a (or a vendor feature report
0x5a without SUPPORT_KBD_BACKLIGHT), asus_kbd_init_vendor_leds() fails and
returns without ever trying asus_kbd_init_lamp_array(), leaving the
backlight non-functional.

[ ... ]

> @@ -1509,6 +1647,9 @@ static int __maybe_unused asus_reset_resume(struct =
hid_device *hdev)
>  	if (!drvdata->tp)
>  		asus_initialize_reports(hdev);
> =20
> +	if (drvdata->lamp_array_control_id)
> +		return asus_resume(hdev);
> +

[Severity: Medium]
Can asus_reset_resume() steal LampArray control and turn the backlight off
when no brightness was ever set?

asus_hid_register_listener() succeeds even when asus-wmi is unbound or has
kbd_led_avail false, leaving drvdata->kbd_backlight_brightness at 0 and
the hardware in autonomous mode.  On the first suspend/resume cycle,
asus_reset_resume() calls asus_resume(), which replays brightness 0 and
disables autonomous mode even though no brightness change was ever
requested.

[ ... ]

> @@ -1692,6 +1831,8 @@ static void asus_remove(struct hid_device *hdev)
>  		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
> =20
>  	asus_worker_stop(drvdata->worker);
> +	if (drvdata->lamp_array_control_id && drvdata->listener.brightness_set)
> +		asus_lamp_array_control(hdev, true);
>  	hid_hw_stop(hdev);
>  }

[Severity: Medium]
Is this I2C report sent after the parent I2C-HID device has already been
powered down?

During parent unbind or module removal, i2c_hid_core_remove() calls
i2c_hid_core_suspend(ihid, true) before hid_destroy_device(hid).  That
sends I2C_HID_PWR_SLEEP, disables the IRQ, and calls
i2c_hid_core_power_down(ihid) before asus_remove() runs.  Because
i2c_hid_ll_driver has no .power callback, asus_lamp_array_control() then
issues a SET_REPORT to a powered-down device, failing to restore
autonomous mode and logging I2C transfer errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_1C65EFF654F=
87089E102620F0A2F15952C08@qq.com?part=3D1
