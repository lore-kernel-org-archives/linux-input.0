Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198145;
	b=Dw4E3ZmYNwc3Wn0+IbWTmxuuWI6q4WQwgtGKguEO2G2kILY+8kGIB0fuvvS4C3HIjLxC
	 2fXZeM6/0i5j8Lp3UxXfyZ3eDOvbzTtELw4I92S2GiBVqQowIjgjbq2+OuN/g5a2n7ayk
	 obb3jd46fEhpwUYaSj21whqacwiu62G22EIuExhPE4PLQSQ2fRGDXW6iweTuytzssjBt2
	 FQwSk24rksC7uL/R6UAbArK4BskiCcQM4KLm23D/umxGuqZR7yxOJwkbGw6/0vXrNRRBO
	 PhYkIlDHfBswRyhDUtsPeS/NnlyRXkxQ6pUe1FntI4cCaA2UikyPVgnUtIXXIWm2NUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BaZxFSNb+GVwkB5c3Y6OhrEQ9IhwGV7Zz575o973B2s=;
	b=0LQwoXPs1d8mrrpv3shWdpi8aemMUWZxGDM1YSH28JHaYKekDs2Kglihw/zsn5BYaSAB
	 5V3Resg4geqaskzA3CD1fknIDMvFmtezmARfLqVsHwTBoxHBuLV/wY5FLJmfxE7s/R+f1
	 G33nzCbKI0P2DdbuR7ZLKCBM4GcOdLkpKnGhcY4la3cFqU8rgbZ8OyObjY1+8upss2UIv
	 /OnWoLanBma6fF7IHUU2/T05u0nkV0qOCM1T43G3dSYNG1jNN7VePd2G6VepKWwOVcbhu
	 pDpjn/pNgy1ftXfsovEs4CRN8bPLXmhKOUU7WlqcSKLUiQA9SlG6L7FP/ckaBJk3OwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G70glrAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBFA606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G70glrAs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AE671F01562;
	Sun, 13 Dec 2026 21:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198145;
	bh=BaZxFSNb+GVwkB5c3Y6OhrEQ9IhwGV7Zz575o973B2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G70glrAsytlKx0o5Tuq6Csqsi5khnF1+QPgMUexCi1lMxFDlBwi8ibu5MFKO5tIZ0
	 6m09v393f49s6KW1wJRDLg2fbszVhDv4XfD9ZVEWVvolikcx9rrDH86JfIPM0Wfy49
	 Ds1ENtPwSYL9uJ9RkD+co4MiBGxuRWXUM/8hAGwoHZ4atVd/gJD2XfSa23Fw1jaRsq
	 HAg5FAWmRz50goB6MEXqlJyS0tuKUHfAtpm5ACTCgc9Dx+1y/zKx9QQMWZgjqPcmGF
	 0LtHSVov3R3prIN9jLKRBxhjr/PyZCGzN/8gSyvtCxsz/XWjeFFVJzA1D+jZamA+72
	 VTy/cy25P5Pxg==
Message-ID: <sashiko-outbox-267310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 07/20] HID: asus: add joysticks inner and outer
 range configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-8-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-8-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:42:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] HID: asus: rpm_resume() self-deadlock on hid_hw_power() in
  reset_resume
- [Low] HID: asus: coarse cal_live gating exposes unsupported threshold
  sysfs files
- [Low] HID: asus: ally_joystick_defaults() unconditionally programs
  10/90 on probe
--

commit aa4ffc77b8f2ab92af947f9eaf67db188f481fdb
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add joysticks inner and outer range configuration

This commit adds sysfs attributes under left_joystick_axis and
right_joystick_axis to configure and restore ROG Ally joystick inner
and outer thresholds.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index bc02062d2bafc..472b30af43789 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +static void ally_joystick_defaults(void)
> +{
> +	guard(mutex)(&ally_prefs.lock);
> +
> +	if (ally_prefs.initialized)
> +		return;
> +
> +	ally_prefs.left_deadzone =3D 10;
> +	ally_prefs.left_outer_threshold =3D 90;
> +	ally_prefs.right_deadzone =3D 10;
> +	ally_prefs.right_outer_threshold =3D 90;
> +}

[Severity: Low]
Should probe and reset-resume unconditionally program non-neutral 10/90
joystick thresholds onto the MCU before userspace configures them?

hid_asus_ally_init() sends CMD_SET_JOYSTICK_DEADZONE with these defaults
on initial probe, clipping 20 percent of the nominal 0..100 joystick
range compared to leaving the controller untouched.  If 10/90 is
intentional rather than neutral 0/100 bounds, it would be worth
documenting in the commit message.

[ ... ]

> +	scoped_guard(mutex, &ally_prefs.lock)
> +		cal_live =3D ally_prefs.user_cal_support ||
> +			ally_prefs.anti_deadzone_support ||
> +			ally_prefs.resp_curve_support;
> +
> +	/* Skip the calibration groups when the capability is missing. */
> +	if (cal_live) {
> +		for (; cal_n < ARRAY_SIZE(ally_cal_attr_groups); cal_n++) {
> +			ret =3D sysfs_create_group(&hdev->dev.kobj,
> +						ally_cal_attr_groups[cal_n]);

[Severity: Low]
Does this expose unusable inner_threshold and outer_threshold attributes
when firmware reports anti_deadzone_support or resp_curve_support
without user_cal_support?

Neither ally_left_joystick_axis_group nor ally_right_joystick_axis_group
defines an is_visible callback, so those files are created even though
ally_cal_show() and ally_cal_store() reject access with -EOPNOTSUPP.
At the same time, inner_threshold_range and outer_threshold_range do not
check user_cal_support and still report valid bounds.  Adding an
is_visible callback to hide the threshold and range attributes when
user_cal_support is false would keep the sysfs interface consistent.

[ ... ]

> @@ -1577,6 +1849,17 @@ static int hid_asus_ally_init(struct hid_device *h=
dev)
>  			if (ret < 0)
>  				hid_warn(hdev, "Failed to restore vibration intensity: %d\n", ret);
>  		}
> +
> +		if (ally_prefs.initialized && ally_prefs.user_cal_support) {
> +			ret =3D ally_send_calibration(hdev, CMD_SET_JOYSTICK_DEADZONE,
> +						    ally_prefs.left_deadzone,
> +						    ally_prefs.left_outer_threshold,
> +						    ally_prefs.right_deadzone,
> +						    ally_prefs.right_outer_threshold,
> +						    "joystick ranges");
> +			if (ret < 0)
> +				hid_warn(hdev, "Failed to restore joystick thresholds: %d\n", ret);
> +		}
>  	}
> =20
>  	hid_hw_power(hdev, PM_HINT_NORMAL);

[Severity: High]
Can this self-deadlock in rpm_resume() during USB runtime reset-resume?

When the USB device is runtime-suspended and a runtime wake (such as a
write to ally_cal_store()) requires a reset-resume, udev->dev remains in
RPM_RESUMING and intf->dev remains in RPM_SUSPENDED while
hid_asus_ally_reset_resume() runs.  hid_asus_ally_init() calls
hid_hw_power(hdev, PM_HINT_FULLON), and ally_send_calibration() does the
same through asus_kbd_set_report():

ally_cal_store()
  hid_hw_power(hdev, PM_HINT_FULLON)
    rpm_resume(&intf->dev, RPM_GET_PUT)
      rpm_resume(&udev->dev, 0)          /* udev -> RPM_RESUMING */
        usb_runtime_resume(&udev->dev)
          ... -> hid_asus_ally_reset_resume()
            hid_asus_ally_init()
              ally_send_calibration()
                ... -> asus_kbd_set_report()
                  hid_hw_power(hdev, PM_HINT_FULLON)
                    rpm_resume(&intf->dev, RPM_GET_PUT)
                      rpm_resume(&udev->dev, 0)  <-- hangs forever

The nested rpm_resume(&udev->dev, 0) sees RPM_RESUMING and sleeps
uninterruptibly waiting for the current thread to finish resuming
udev->dev, hanging the task and wedging the device until reboot.
Commands sent during reset-resume should use a helper that does not call
hid_hw_power(), similar to asus_kbd_set_report_locked().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D7
