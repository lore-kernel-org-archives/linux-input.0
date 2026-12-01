Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161551;
	b=clFV78bGYkCKHIjvsBgclkpyF9H8FaVXyaaYC3SDjM/J+xPeluFmQztO+9WXyAkp4KAq
	 /9/672dtTBKhz8AFif7eZ9rxuVGsixGTQLmFEDylPzm4bpmN7jNa0pwkKyV7hL3feezsQ
	 3ubmg7f+KIJA/jJGol1xlsAApSLrddNgxVZiTmXULvB4DPElRjyTH3iiDgzXwG46sT7Ok
	 vKex2L+hSYeBRmjtP9YKDtWD/So0wzfWFGROBB9OIV54+AvM15PZQcSr/8gJwwPR1H1eL
	 ZBBEJfXDKj60K5rE+xVX7to+V0yN4NlAall1CH6Q6MrEpV4DI1SBT4f13XKk3KV3UZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4rzGlbUBLR2mJonilwZjt4+haMc97nR066JvZNUZVh0=;
	b=rptvDRmqK3wGPnXb7K0dtCb03zTTW2dBrzscgDxHYe8dI7LLvdKX0yit7es0AqHuBFaf
	 wP+Nz8JuF0NBn9LP/vI+T+yIY9A66+1PRG4y7jIoWX6MtZNjUZIBTrA9K6zpP7OmWvIwS
	 6OJV92odlvSxVZvqG9qfcFkbOlSeq14qfQov8HmmdivLshjfNKcfS1mbAeFQDUiGAOmQu
	 7jGzxQ1Fc3IpAiwrryLz9887noBZiMeOVhngoLfP47bE3J9zzm6EqT19aFINaHyHy3MFO
	 poNY0KCqfK2U5cu/7eK5Nx4N1YI6gLlcyqHuvykTsQDCVjfP3cED4nWsYV/6aTN60XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jc56VjpC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50751606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 21:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jc56VjpC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7571F000C1;
	Tue,  1 Dec 2026 21:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161550;
	bh=4rzGlbUBLR2mJonilwZjt4+haMc97nR066JvZNUZVh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jc56VjpC9nEJcRxn0Qlp5S0aK4N+a7h682c37A/XFh/HdiFFkmV1F699BtlSilikQ
	 l/s/KmcwuEsyUFaMQUiEx/YH4gLE28PV7qZOmOzrne3cvgkbxhxJEY4/TDlVZbpmAB
	 CVETLaqp7IF22ctjs3aZFHkg/cZCRb8Wvhz7etdFeJaDK6lqLACum0kWtQzwMaciQm
	 oG/X7rmClzziCIcuRN/9KLqy4E/QYPRk0Brbj6lU1VlL0TbXshWQGNtuj76Yo35Iia
	 oPqEmLTorRSCklm0nrwvQz359IwFQScZhm+5uAVSersTZtwrjU5iX4jxnBr+8Z28Zi
	 W26hwKWyBxaZQ==
Message-ID: <sashiko-outbox-244290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] HID: asus: support the Zenbook A14 (UX3407RA)
 keyboard backlight
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jesper B. Christensen" <jaytersen@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261201213143.5377-1-jaytersen@gmail.com>
References: <20261201213143.5377-1-jaytersen@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 21:45:50 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: asus: backlight restore in asus_resume() bypassed on
  I2C-HID resume
- [Medium] HID: asus: asus_kbd_set_brightness_cdev() returns byte count
  instead of 0
- [Low] HID: asus: unlocked initial brightness set after
  led_classdev_register()
--

commit a00a581139058a6387bd604ffc2d0f43de055296
Author: Jesper B. Christensen <jaytersen@gmail.com>

HID: asus: support the Zenbook A14 (UX3407RA) keyboard backlight

This commit adds HID device IDs, report size and OOBE quirks, and direct
LED classdev registration for the ASUS Zenbook A14 (UX3407RA) I2C-HID
keyboard backlight on non-WMI platforms.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 4f5749c9b2dbb..5860f21d002a6 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -706,7 +719,7 @@ static void asus_kbd_set_fn_lock(struct hid_device *h=
dev, bool enabled)
>  		hid_err(hdev, "Asus failed to set fn lock: %d\n", ret);
>  }
> =20
> -static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightne=
ss)
> +static int asus_kbd_set_brightness(struct hid_device *hdev, u8 brightnes=
s)
>  {
>  	const u8 buf[FEATURE_KBD_REPORT_SIZE] =3D {
>  		FEATURE_KBD_REPORT_ID, 0xba, 0xc5, 0xc4, brightness
> @@ -716,6 +729,20 @@ static void asus_kbd_set_brightness(struct hid_devic=
e *hdev, u8 brightness)
>  	ret =3D asus_kbd_set_report(hdev, buf, sizeof(buf));
>  	if (ret < 0)
>  		hid_err(hdev, "Asus failed to set keyboard backlight: %d\n", ret);
> +
> +	return ret;
> +}
> +
> +static int asus_kbd_set_brightness_cdev(struct led_classdev *led_cdev,
> +				    enum led_brightness brightness)
> +{
> +	struct asus_drvdata *drvdata =3D container_of(led_cdev, struct asus_drv=
data, kbd_led_cdev);
> +	u8 level =3D (u8)brightness;
> +
> +	if (level > EC_KBD_MAX_BACKLIGHT)
> +		level =3D EC_KBD_MAX_BACKLIGHT;
> +
> +	return asus_kbd_set_brightness(drvdata->hdev, level);
>  }

[Severity: Medium]
Should asus_kbd_set_brightness_cdev() return 0 on success instead of the
byte count from asus_kbd_set_report()?

asus_kbd_set_report() returns the result of hid_hw_raw_request(), which is
the number of bytes transferred (FEATURE_KBD_REPORT_SIZE) on success.
Because led_classdev.brightness_set_blocking is expected to return 0 on
success or a negative error code (as asus_xgm_led_set() does in this
driver), callers such as led_set_brightness_sync() will receive 64 instead
of 0.

[ ... ]

> @@ -1012,10 +1039,29 @@ static int asus_kbd_register_leds(struct hid_devi=
ce *hdev)
>  	drvdata->listener.brightness_set =3D asus_kbd_backlight_set;
>  	ret =3D asus_hid_register_listener(&drvdata->listener);
>  	if (ret < 0) {
> -		hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret);
> +		if (ret !=3D -ENODEV) {
> +			hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret=
);
> +		}
>  		drvdata->listener.brightness_set =3D NULL;
>  	}
> =20
> +	// Non-x86 architectures do not have WMI, just register a led
> +	// device directly
> +	if (ret =3D=3D -ENODEV) {
> +		drvdata->kbd_led_cdev.name =3D "asus::kbd_backlight";
> +		drvdata->kbd_led_cdev.brightness =3D 1;
> +		drvdata->kbd_led_cdev.brightness_set_blocking =3D asus_kbd_set_brightn=
ess_cdev;
> +		drvdata->kbd_led_cdev.max_brightness =3D EC_KBD_MAX_BACKLIGHT;
> +		ret =3D led_classdev_register(&hdev->dev, &drvdata->kbd_led_cdev);
> +		if (ret < 0) {
> +			hid_err(hdev, "Unable to register kbd brightness led: %d\n", ret);
> +			drvdata->kbd_led_cdev.brightness_set_blocking =3D NULL;
> +		} else {
> +			asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev,
> +				drvdata->kbd_led_cdev.brightness);
> +		}
> +	}
> +
>  	return ret;
>  }

[Severity: Low]
Can calling asus_kbd_set_brightness_cdev() after led_classdev_register()
race with userspace brightness updates?

Once led_classdev_register() returns, sysfs is live and userspace (such as
systemd-backlight) can write a new brightness via set_brightness_work.
Because this initial call does not hold led_access, it can run after a
userspace write and overwrite the hardware brightness with the default of
1, leaving the hardware out of sync with kbd_led_cdev.brightness.  Setting
the initial hardware brightness before led_classdev_register(), as
asus_xgm_init() does, avoids the race.

> @@ -1499,6 +1545,9 @@ static int __maybe_unused asus_resume(struct hid_de=
vice *hdev)
>  	if (drvdata->listener.brightness_set)
>  		asus_kbd_backlight_set(&drvdata->listener, drvdata->kbd_backlight_brig=
htness);
> =20
> +	if (drvdata->kbd_led_cdev.brightness_set_blocking)
> +		asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev, drvdata->kbd_led_=
cdev.brightness);
> +
>  	return 0;
>  }

[Severity: Medium]
Does restoring drvdata->kbd_led_cdev in asus_resume() ever run on the
Zenbook A14 I2C-HID keyboard?

On system resume, i2c_hid_core_resume() calls hid_driver_reset_resume()
rather than hid_driver_resume(), so asus_reset_resume() runs and
asus_resume() is skipped, leaving the keyboard backlight unrestored after
suspend.  Calling asus_kbd_set_brightness_cdev() directly during resume
also bypasses LED core suspend/resume serialization (LED_SUSPENDED,
set_brightness_work, and led_access); setting LED_CORE_SUSPENDRESUME on
drvdata->kbd_led_cdev.flags (as asus_xgm_init() does) would let the LED
core handle suspend and resume regardless of which HID resume callback is
used.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201213143.5377=
-1-jaytersen@gmail.com?part=3D1
