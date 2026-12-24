Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089153;
	b=EIP2Ze8rhuOcAWISi6b2YlIkr7GsXaaTv3sj7Aeu8TpyueKKDJrbStqcN7kUdMWC7Gtt
	 UAvI77kWD1I8f9h00J9psJF6r4e4YZc5gLtlChi1IbATTy8b/4BMAcxAs+Y6XSfTJzxaY
	 zjcYCgaz5+hS7Sfmlr56FQ5LgI1nMrzPyijZam4vWkrcHtcH391CIC+mQ/TgFkKKBltAO
	 SNzB7NOFc4H2A2mv7ijlNbrkFjB6FJYpF9B60M7Z9C7t+wD2/5wTyovMZ1sesVSc72QVR
	 XOjc92akw1GK8NCuaMh9zpgSIVg4eaJBPoKgMRKP3bs3IzTLCia8nRbzRlXh8WpM2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uKT64j+VgExpGdi2MGC0vzzNuahAnFnrM4UJ2zJfCQs=;
	b=VGcuZ7jrHYxzcsRlQMhutgk8REw78AOH03ES1/6ZpeDvx3GowkVzDSg/RLjTDPWfyrAB
	 Sun1PQKDt2hTkKT2Zp4snSXpwy3k8jrTH1POfFKXjbXtRcHD/FS0gnR+cUTz53Nat3bZ2
	 LYHuIA+vVLDaE4kUD1IJFYYtwceAnE1Akql7r83TDGlSY4n4f1JbdveMTIPmx2w81gVRM
	 lTA7gULDXUZsFWwBwunm9IBFb64Y3rGs3lwONGylcO3j4NQZvzO3ZZLF851XkJueFN3KA
	 TGOTRFo6WRoBeTgGQOCbNQ13a5eyCxL8RWo5HoLYOV/3Ep13wp0Of1eMCMLqGk4GlbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkXHDKQO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B49606A336;
	Thu, 24 Dec 2026 05:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkXHDKQO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D68A1F000DE;
	Thu, 24 Dec 2026 05:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089153;
	bh=uKT64j+VgExpGdi2MGC0vzzNuahAnFnrM4UJ2zJfCQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JkXHDKQO7d2/llW8n0Wm8xi6rmEykkznX4Hvk9FaprHJNlcZ5VXAPuEShMp6YEqGX
	 fkwA3f44wTpSPWqv4i5l29khiGX8rKS76jMvnFxLAqbFILG0vkGPIPhJM+lhhejtgN
	 gA0pHKQP9KVMwyA9yPufSJi93n8l1BTpNNrLJ0/A4Kgf3eDFo/w9mFBOwylgsHy8zT
	 pBCaYz0ZI9OfqRI8YTmYK4V9d4CE3fJeUlF0zIsSWVOGwpmGXzOPnwPgd/8GGoSfSR
	 kBY5RbM6F0IhpXfD5PVLxQMS8X2qJgd4Bk/5pVVsxBcsK8OhHuLJyE8lZXAvPYXNh9
	 vuDK+EUy8IfQA==
Message-ID: <sashiko-outbox-286889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: core: Keep the device powered while removing a
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224045519.615749-1-brian@bmak.me>
References: <20261224045519.615749-1-brian@bmak.me>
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
Date: Thu, 24 Dec 2026 05:12:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: core: recursive rpm_resume() self-deadlock in
  hid_device_remove()
- [Medium] HID: core: unprotected teardown in hid_device_remove() on
  power failure
--

commit 68e5fb2c616565282226842ec53c33df56920ca8
Author: Brian Mak <brian@bmak.me>

HID: core: Keep the device powered while removing a driver

This patch wraps hid_device_remove() in hid_hw_power(PM_HINT_FULLON) and
hid_hw_power(PM_HINT_NORMAL) so that a USB HID device stays resumed while
its driver is removed.

> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index 32b3c11a7ce60..d247f06eee3fb 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -2888,6 +2888,15 @@ static void hid_device_remove(struct device *dev)
>  {
>  	struct hid_device *hdev =3D to_hid_device(dev);
>  	struct hid_driver *hdrv;
> +	int ret;
> +
> +	/*
> +	 * Keep the device from suspending, since the PM callbacks of the
> +	 * transport driver can use what is freed below. Do this before taking
> +	 * the lock, since input reports are dropped while it is held, and
> +	 * resuming the device can call a driver callback that waits for one.
> +	 */
> +	ret =3D hid_hw_power(hdev, PM_HINT_FULLON);

[Severity: High]
Can calling hid_hw_power(hdev, PM_HINT_FULLON) while hdev->driver is still
bound self-deadlock in rpm_resume() on a runtime-suspended USB device?

USB interfaces set pm_runtime_no_callbacks(), so resuming a suspended
interface leaves intf->dev in RPM_SUSPENDED while rpm_resume() resumes the
parent udev->dev.  If the HID driver's resume callback re-enters
usb_autopm_get_interface(), rpm_resume(&udev->dev, 0) waits for itself.

For example, when an idle hid-rmi device (hdev->ll_open_count =3D=3D 0 after
rmi_input_configured() calls hid_hw_close()) is unbound or unloaded:

hid_device_remove()
  hid_hw_power(hdev, PM_HINT_FULLON)
    usb_autopm_get_interface(usbhid->intf)
      rpm_resume(&intf->dev, 0)         /* intf->dev stays RPM_SUSPENDED */
        rpm_resume(&udev->dev, 0)       /* udev->dev -> RPM_RESUMING */
          usb_runtime_resume()
            ...
              rmi_post_resume()
                hid_hw_open(hdev)
                  usbhid_open()
                    usb_autopm_get_interface(usbhid->intf)
                      rpm_resume(&udev->dev, 0)  <-- sleeps forever

This permanently hangs the unbind or rmmod task in TASK_UNINTERRUPTIBLE
while holding device_lock(&hdev->dev) and leaves udev->dev stuck in
RPM_RESUMING, wedging subsequent USB PM operations and system suspend.

[ ... ]

> @@ -2908,6 +2917,9 @@ static void hid_device_remove(struct device *dev)
> =20
>  	if (!hdev->io_started)
>  		up(&hdev->driver_input_lock);
> +
> +	if (ret >=3D 0)
> +		hid_hw_power(hdev, PM_HINT_NORMAL);
>  }

[Severity: Medium]
If hid_hw_power(hdev, PM_HINT_FULLON) fails, does proceeding with
teardown leave hid_device_remove() racing with hid_resume() and
hid_suspend() again?

When usb_autopm_get_interface() fails, pm_runtime_resume_and_get() drops
intf->dev.power.usage_count back to 0.  On a transient resume failure,
such as usb_port_resume() failing to resume port_dev, rpm_resume() reverts
udev->dev to RPM_SUSPENDED with runtime_error still 0.

Another interface on a composite USB device can then resume and suspend
udev concurrently with teardown:

CPU0                                    CPU1
hid_device_remove()
  hid_hw_power(..., PM_HINT_FULLON) < 0
  /* usage_count =3D=3D 0,
     runtime_error =3D=3D 0 */
                                        usb_runtime_resume()
                                          hid_resume()
  hid_hw_stop() / hid_close_report()
  /* frees URBs and reports */
                                        usb_runtime_suspend()
                                          hid_suspend()  <-- use-after-free

This allows hid_resume() and hid_suspend() to access URBs, devres
allocations, or HID reports freed by hid_device_remove(), causing a
use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224045519.6157=
49-1-brian@bmak.me?part=3D1
