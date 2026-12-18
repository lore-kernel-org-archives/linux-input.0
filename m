Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604203;
	b=z8E7/nQ8NpnAZkdQCk4+SVIWxRVcby1gb8UclzImzsmgCrTs/lEQJQdCiqBWfzQY7iUs
	 g4MM0ZFnZoN0yeVIN4744nS5hLVTYkoT4MI3bcAMkfp7BthqNovJLEKruqFHqlEBB5zQt
	 2NFAWSPsDMwhFM9cSmxygRe7zY+/ckayb4I+KlSQ7vAr1yOVk10c8DdGUZ3lqz7mXxmL5
	 LGpkah9xs1FrIynuxQy7aD/VwUzNp/Iv5xpQqsT2pMqDioNQ30ka6HZLF/Fz2UntOQSQT
	 Zttp6vNAtre/QbckJ2wSKvJc+kYIeF3BRydOztpeDDoSA8Y5C+Ha2HbMyqVMU7y5W8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0THZQdng5erC3p6FYvQmoPH0kvTZU8nq/s9JSY7bBgQ=;
	b=5fTLcL4lNvaMRH2Gsr+7fjO4Dl4ylQ+exU4pWFzqyB2pWetY7v7IohszGTfLIZiUBIio
	 0DUf23ljz3sNx1phe7gc9brAxVBIYszkCOVelcMlOec6D3P+QMNQR4+7i+mcD2Q+WqVB3
	 o5zmkDeMkiJDtgIzzfp78N65Qg3KJSTttvkf2vxyHNKmdFKTBCL1XpifUlr6KvFU/7OP7
	 7HjuI37uypcbg2B+poBvGDTySd/FiV9pueN7h6OgVG9Fky8G8TbQ0aCw+3943oeeq7SnI
	 j9FEnquyuvqMdpXzi2ufjRNq4UjArpiUES4NWvjRi1xFL8zBCkK4E/SB7oyoLBvx1Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Us2zj+3N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07289606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Us2zj+3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E691F000DB;
	Fri, 18 Dec 2026 14:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604202;
	bh=0THZQdng5erC3p6FYvQmoPH0kvTZU8nq/s9JSY7bBgQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Us2zj+3NHb1Q7TCr0tEbpCqV9vS+luystZ822nYrZhp5M7ITohZQGE9GglLEP0Xm2
	 1ZLc0Tv2Qw1z4sxaArZ3MQdxRpQ9Wt8zPHijX4K+oCKXRcVPWdJTzaiavTkilYOqBq
	 TQC+6RaH+n2rAtOGOsLxIoAAFoukAgXmB6ofk00uICdlnK37zeKo2p2kAcDxghz4Ag
	 k2WtXaMm6iJJcqk5iAomwZts0bQB1z2mBv9vS1sPjT0B6zv1oqoZOVyIwN+pzhFhuc
	 BapnmCzX83LuhxmloH9iHnVd+Dgrm+3JPBSVvuK28O7eKvRnlMapHRvbJHRIUYJk41
	 qncxtnyaLrI6w==
Message-ID: <sashiko-outbox-277931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 05/20] HID: asus: add gamepad configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-6-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-6-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:30:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] HID: asus: 0-delay resume_work races USB runtime PM during
  reset-resume
- [Medium] HID: asus: unsynchronized access to ally_intf.resume_init
- [Low] HID: asus: ally_resume_work_fn() ignores hid_asus_ally_init()
  error
- [Low] HID: asus: ally_set_xbox_controller() calls hid_hw_power() under
  lock
--

commit 4af54d29513708ce7c5aea0b76cff9a57f48de77
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add gamepad configuration

Add gamepad capability detection, persistent preferences storage, and the
xbox_controller sysfs attribute for ROG Ally devices.  Wait for the MCU to
report ready in hid_asus_ally_reset_resume() and defer re-applying stored
settings to ally_resume_work_fn().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 0bafb9e6151df..01d15dccbb13e 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -514,11 +530,30 @@ static void ally_release_vendor_keys(struct input_d=
ev *input)
>  	input_sync(input);
>  }
> =20
> +static int ally_get_endpoint_address(struct hid_device *hdev);
> +static int hid_asus_ally_init(struct hid_device *hdev);
> +
>  static void ally_resume_work_fn(struct work_struct *work)
>  {
>  	struct ally_intf *intf =3D container_of(work, struct ally_intf,
>  					      resume_work.work);
> =20
> +	/*
> +	 * On a reset-resume of the configuration interface, re-apply the
> +	 * stored configuration. hid_asus_ally_reset_resume() only ran the
> +	 * ready handshake: it cannot send the commands itself because
> +	 * reset-resume runs while the parent USB device is still
> +	 * RPM_RESUMING, where taking a runtime PM reference would deadlock.
> +	 * This work runs in process context, where PM is safe. Normal resumes
> +	 * leave resume_init clear, so they only release stuck keys and never
> +	 * wake the device just to re-send the configuration.
> +	 */
> +	if (ally_get_endpoint_address(intf->hdev) =3D=3D HID_ALLY_INTF_CFG_IN &&
> +	    intf->resume_init) {
> +		intf->resume_init =3D false;
> +		hid_asus_ally_init(intf->hdev);
> +	}

[Severity: Low]
Should ally_resume_work_fn() check the return value of hid_asus_ally_init()?

If hid_hw_power(hdev, PM_HINT_FULLON) fails, hid_asus_ally_init() returns
the error without logging.  Unlike hid_asus_ally_probe(), this caller clears
intf->resume_init and discards the return value, silently leaving the
hardware out of sync with the live sysfs attributes.

[ ... ]

> +static int ally_set_xbox_controller(struct hid_device *hdev, bool enable=
d)
> +{
> +	const u8 payload[] =3D { enabled ?
> +				ASUS_ALLY_XBOX_CONTROLLER_ENABLE :
> +				ASUS_ALLY_XBOX_CONTROLLER_DISABLE };
> +	size_t buf_len;
> +	int ret;
> +
> +	if (!ally_prefs.xbox_controller_support)
> +		return -EOPNOTSUPP;
> +
> +	u8 *buf __free(kfree) =3D ally_alloc_cmd(hdev, CMD_SET_XBOX_CONTROLLER,
> +					       payload, sizeof(payload),
> +					       &buf_len);
> +
> +	if (!buf)
> +		return -ENOMEM;
> +
> +	ret =3D ally_gamepad_send_packet(hdev, buf, buf_len);

[Severity: Low]
Does calling ally_gamepad_send_packet() here violate the lock ordering
documented on ally_prefs.lock?

ally_set_xbox_controller() runs with ally_prefs.lock held, but
ally_gamepad_send_packet() -> ally_dev_set_report() -> asus_kbd_set_report()
calls hid_hw_power(hdev, PM_HINT_FULLON).  All current callers already hold
an outer runtime PM reference so this does not deadlock today, but any
future caller without one would self-deadlock if runtime resume invokes
hid_asus_ally_reset_resume().  A no-PM locked helper that only takes
asus_cmd_lock(hdev) and calls asus_kbd_set_report_locked() would match
ally_check_capability().

[ ... ]

> +	rcu_read_lock();
> +	intf =3D rcu_dereference(drvdata->ally);
> +	if (intf)
> +		intf->resume_init =3D true;
> +	rcu_read_unlock();
> +
> +	return 0;
>  }

[Severity: Medium]
Can this plain write to intf->resume_init race with ally_resume_work_fn()?

intf->resume_init is a plain bool written under rcu_read_lock() here and
read and cleared without synchronization in ally_resume_work_fn().  Because
resume_work is queued with a 500 ms delay in asus_resume() and is not
cancelled on suspend, it can already be pending or running when
hid_asus_ally_reset_resume() runs.

If resume_work is already pending on the 500 ms timer,
schedule_delayed_work(&intf->resume_work, 0) in asus_reset_resume() returns
false without ordering the store against the work function, so
ally_resume_work_fn() can read a stale false value and skip
hid_asus_ally_init().  Concurrent execution also races the plain store
against the non-atomic check-and-clear in ally_resume_work_fn().

Using atomic bitops (set_bit() and test_and_clear_bit()) or a spinlock with
mod_delayed_work() would serialize the flag and ensure the restore runs.

[ ... ]

>  		ret =3D hid_asus_ally_reset_resume(hdev, drvdata);
>  		if (ret) {
>  			hid_err(hdev, "Failed to resume ROG Ally HID extensions: %d\n", ret);
>  			return ret;
>  		}
> +
> +		rcu_read_lock();
> +		intf =3D rcu_dereference(drvdata->ally);
> +		if (intf)
> +			schedule_delayed_work(&intf->resume_work, 0);
> +		rcu_read_unlock();
>  	}

[Severity: High]
Can scheduling resume_work with zero delay here race USB runtime PM during
system resume?

When the ROG Ally USB device was runtime-suspended before system sleep,
dpm_resume_early() re-enables runtime PM on udev while its runtime_status is
still RPM_SUSPENDED.  usb_resume() then runs usb_resume_both() before
calling pm_runtime_set_active(&udev->dev), so ally_resume_work_fn() can run
mid-resume and call hid_hw_power(hdev, PM_HINT_FULLON):

CPU0 (system resume)           CPU1 (kworker)
usb_resume(udev)
  usb_resume_both(..., RESUME)
    udev->reset_resume =3D 1
    usb_resume_interface(cfg)
      asus_reset_resume()
        schedule_delayed_work()
                               ally_resume_work_fn()
                                 hid_asus_ally_init()
                                   hid_hw_power(FULLON)
                                     rpm_resume(&udev->dev)
                                       usb_runtime_resume()
                                         usb_resume_both() <-- re-entry
                                           udev->reset_resume =3D 0
    usb_resume_interface(next)
  pm_runtime_set_active(udev)

When intf->dev did not use direct_complete, this re-enters usb_resume_both()
without device_lock(&udev->dev), overlapping usb_resume_device() and
usb_resume_interface() across the composite device and clearing
udev->reset_resume while later interfaces are still resuming.  If intf->dev
took direct_complete, rpm_resume() instead fails with -EACCES because
runtime PM is still disabled on intf->dev, leaving the stored configuration
unapplied.

Because the USB device is already active during reset-resume, applying the
stored settings directly in hid_asus_ally_reset_resume() with a no-PM locked
helper would avoid calling hid_hw_power() from resume_work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D5
