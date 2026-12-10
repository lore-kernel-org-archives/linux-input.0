Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927125;
	b=hbXJPC5oE2XniSo8RBYVS+ilMNTIz2pM9o3jVSZ8G50/bfDdhNHvgOknDs6uJx2/hgjN
	 ZFJMRXr7fx3F+hb4+Lm9UaGhz5PY31XMyNHyw4JxwA/PUmNOroNFE8NlW3x+pgM18X4H+
	 l358YsUqZRQOJf3sd3oKfF/DkVGee0tOSBwWg6q6ao1cESs+fpYmsGwEMzxlc7s6fd1Be
	 h4w4af5prXVxNSUP3BAuqQK3P+2GQfXMgUpgblfMEL1YU5BDLrX34FUMFPIQ+hlt1+PxW
	 TuYxhZi/Le7QeNQsqsOvUW9K7DOAQjkGprCRvjAErzbFENAtRliEp3s88SePeMrLOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yu6hznaUTxMF0R87OCrVtV/v+7u/GEjNsny44ugivfk=;
	b=NfubbmH/M82TP9EroRxDDsfUCc69ml0EE585oHURZTyERfupg7chl4f7tCmcmdv0qvBU
	 cKttGLXQtuMsETyW+INsHe+xakiKqZ8Cc1BDTan/H5PqaJXFZDf8GkB2x8nwgLkFyl5wx
	 5gQ+ZxzfMGZ4XBuh6UhEHuKcMfIc5so5OMkmG6qK98FXBd2AICSoYtyUSwEhTbkysrwJB
	 TRbjF423T0EWrBI91jXlCkXidRcKLq1SQGnH7e/FzcZcp0yxcSoQt02xGDeU1wSIqUVOr
	 X9XsMXJR9hK3oa1sBrSRGC7Z1x+pBa+4QAfGzTHPA3p358Yx0pHS3NEi0q4I1xkbfzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3yjmFY9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2807606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3yjmFY9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321A91F0092B;
	Thu, 10 Dec 2026 18:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927125;
	bh=Yu6hznaUTxMF0R87OCrVtV/v+7u/GEjNsny44ugivfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b3yjmFY9i25rbtQXKIWcPM3wqkYNAbw6zdg3PxaNHxSL03NXyKWo34cpFmlfGCBD4
	 2sOh2ASlX9N+tfP9OBmv6hmyMtqLOsKX2xDDcPWDASxcIX7+bSplGxYTYtlo5YyO1y
	 ZwGR8Yh3Iuy9XKrHPkDXEw8+nQVybzSrJPTvqcED0iLtIOwF40N1FblkiC/cBlB86D
	 e7zY6N8YOHDL8+3N6iTvaWPSDIRTJaK/vkzrPdNYxnVoCMd668Vc57z+lynar6KU07
	 7XeXQ/y9HRaeS7Gro+E+2ih0eAkgEtFsrFMr9mg4XLfwTz6yQYoKfijF9FnBDYt+RK
	 gq2hpbq6vS7gw==
Message-ID: <sashiko-outbox-261842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 04/19] HID: asus: add gamepad configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-5-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-5-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:25:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: asus: deadlock between ally_prefs.lock and USB runtime PM
  resume
- [Medium] HID: asus: backlight worker races with Ally 0x5A
  feature-report transfers
--

commit f1befb0908020f39f4945d0ac43448dcebfdc0ff
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add gamepad configuration

This commit adds capability detection, persistent configuration state, and
an xbox_controller sysfs attribute for ROG Ally handhelds.  It also updates
hid_asus_ally_reset_resume() to wait for the gamepad MCU to report ready
before reinitializing the device.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index dc48d55043647..08465666b49c0 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -803,6 +817,280 @@ static int ally_get_endpoint_address(struct hid_dev=
ice *hdev)

[ ... ]

> +static int ally_check_capability(struct hid_device *hdev,
> +				  enum ally_command_codes check_cmd)
> +{

[ ... ]

> +	ret =3D ally_gamepad_send_receive_packet(hdev, buf, buf_len);
> +	if (ret < 0) {
> +		hid_err(hdev, "Failed to check capability 0x%02x: %d\n", check_cmd, re=
t);
> +		return ret;
> +	}
> +
> +	return buf[1] =3D=3D HID_ALLY_FEATURE_CODE_PAGE && buf[2] =3D=3D check_=
cmd &&
> +	       buf[4] =3D=3D ASUS_ALLY_CAPABILITY_SUPPORTED;
> +}

[Severity: Medium]
Can asus_work() interleave a 0x5A backlight report between the set-report
and get-report here?

asus_probe() calls asus_kbd_register_leds() before hid_asus_ally_probe(),
which registers the asus-wmi listener and immediately queues kbd_led_work.
That asynchronously runs asus_work() -> asus_kbd_set_brightness() ->
asus_kbd_set_report() on the same 0x5A interface without holding
ally_prefs.lock.

CPU0                              kworker
asus_probe()
  asus_kbd_register_leds()
    queue_work(kbd_led_work)
  hid_asus_ally_probe()
    ally_check_capability()
      ally_dev_set_report(0x5A)
                                  asus_work()
                                    asus_kbd_set_brightness()
                                      asus_kbd_set_report(0x5A)
      ally_dev_get_report(0x0D)   <-- mismatched reply; returns 0

Because ally_check_capability() returns 0 on a header mismatch rather than
an error, an interleaved backlight report silently latches a supported
capability such as xbox_controller_support to false until re-probe.  The
same race can also hit ally_gamepad_check_ready() during probe or
reset-resume and cause it to fail with -ENODEV.

[ ... ]

> @@ -1112,6 +1422,23 @@ static int hid_asus_ally_reset_resume(struct hid_d=
evice *hdev, struct ally_intf
>  	if (ep !=3D HID_ALLY_INTF_CFG_IN)
>  		return 0;
> =20
> +	/*
> +	 * The sysfs attributes stay live across suspend: hold the lock while
> +	 * running the ready handshake so xbox_controller_store() cannot
> +	 * interleave its set report between the check-ready set and get
> +	 * report, or send a command before the MCU is ready. Release before
> +	 * hid_asus_ally_init(): it takes the lock itself and re-applies the
> +	 * stored configuration, so a store landing in between is applied
> +	 * against an MCU that already passed the ready check and is then
> +	 * restored by the init itself.
> +	 */
> +	scoped_guard(mutex, &ally_prefs.lock)
> +		ret =3D ally_gamepad_check_ready(hdev);
> +	if (ret < 0) {
> +		hid_err(hdev, "ROG Ally device is not ready: %d\n", ret);
> +		return ret;
> +	}
> +
>  	return hid_asus_ally_init(hdev);
>  }

[Severity: High]
Can acquiring ally_prefs.lock here (and in hid_asus_ally_init()) deadlock
with USB runtime PM resume?

xbox_controller_store() holds ally_prefs.lock across
ally_set_xbox_controller() -> asus_kbd_set_report(), which calls
hid_hw_power(hdev, PM_HINT_FULLON) -> usb_autopm_get_interface() ->
rpm_resume().  During a runtime reset-resume, usb_runtime_resume() enters
hid_asus_ally_reset_resume() with udev->dev in RPM_RESUMING and acquires
ally_prefs.lock in the opposite order:

CPU0                              CPU1
----                              ----
rpm_resume() [RPM_RESUMING]
                                  lock(&ally_prefs.lock)
                                  rpm_resume() [waits for RPM_RESUMING]
lock(&ally_prefs.lock)

 *** DEADLOCK ***

CPU0: usb_runtime_resume() -> ... -> asus_reset_resume() ->
      hid_asus_ally_reset_resume()
CPU1: xbox_controller_store() -> ally_set_xbox_controller() ->
      asus_kbd_set_report() -> hid_hw_power(PM_HINT_FULLON) ->
      usb_autopm_get_interface() -> rpm_resume()

If xbox_controller_store() itself triggers the runtime reset-resume while
holding ally_prefs.lock, the same thread self-deadlocks recursively on
ally_prefs.lock.  In either case, USB runtime PM resume, sysfs writes, and
subsequent xbox_controller readers hang permanently in
TASK_UNINTERRUPTIBLE sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D4
