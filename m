Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926695;
	b=KNUR7PayaFQ0X4FUI4cx0jtiO3EwT4Soz1PWK/YpvJbSY6M663U7F9oVVnM53ZOEBxSJ
	 ZF+0oqACCcE6jQkNNmuwScnMkncTXUECd8pS1ffCume5KdMXUVHzBkdKiX02sXsNKCRm5
	 tOL/8iFvlkq2q3GtwPboEprdOLBj3ag0Ell/Tph8FlWbCh64Is6xQBl4sQjYtacMpZBU9
	 AYNbyO6zPz2+7KM3miADzrCwAJYP9MNA2BRavptqQRm54WuA8JPzqbX5fPRsVaVbx4iUf
	 DGYFUjMwQe1beyWPN4hxaPI6IGLHSmEKGAjSe7X6DmQVInFhNoMeiLt7io4Hf/IJNoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=na2eLAQzGxvik+weupJ8f8viNY8KNLQvqdY/NBvRf0c=;
	b=DbqqHucrx+Lvs25/KIYReX1FbTz8B0FAYRWUIgSJEJBSH1BRq8FQhi3yTAXAbn09gQtW
	 kedZt59cooET6oQ5/39IoHTqxPfN0jKD6DSRj9F7f4KwJ8gpK3rnQdoh8xtPW2cgrMr4i
	 8ZYQUgXTDzeJTMGSldjTD9mcOi9vvTeWNFkw+md2E23wXaHN7F8Xs8IVwcFayzg407qTf
	 dbfhuKgbc7skdPPROE01XzY5w918TUgiI03VxZr+3anHy2gi5k2wzcMmG+wk+PNZIwaQw
	 XK9obKYjBA7wHW+4dRwz4QjglAZlDvSSdJFR2y3J+/+Mr/Md7FXYroIQyKlsKZxWmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3Hg3cj8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D017606A32F
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3Hg3cj8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9291F00A06;
	Thu, 10 Dec 2026 18:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926695;
	bh=na2eLAQzGxvik+weupJ8f8viNY8KNLQvqdY/NBvRf0c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d3Hg3cj8RzsApwyjO8e1lA1PDQk90IJTlRkmrZ22215na1EvqdXFiP6iyknAT484Q
	 cr4/ZIVoBwyUWbTa6he7kbEByQ5hODR7MBcMreaSsR7x7O7zNzMfo6wf33svMXXc30
	 hld3mM8IrjN987wWSI6R1wyAQcmBT3HIEpSPNuAXSWQHwGAjbFewfoUr2V8t4xxRFK
	 O/HjdnTh/S+2xc98T5jwMFhpNcvD0A44pUPKhfkS4apuefO9Z+172X0zhlPLggz644
	 aoHasedWTKOgezrCHMHbgHezrBhpFCF1Xoy8kFCGHlq/w72fhsGcDv1W+SE2emL1u3
	 /8ooq1fXcuy4A==
Message-ID: <sashiko-outbox-261823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 08/19] HID: asus: add joysticks anti-deadzone
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-9-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-9-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:18:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: asus: lock inversion with runtime PM in
  ally_anti_deadzone_store()
- [High] HID: asus: deadlock via hid_hw_power() under ally_prefs.lock
--

commit 5baf685dfc8683e19e9c110793583d82fb5aa622
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add joysticks anti-deadzone configuration

This commit adds left and right joystick anti-deadzone sysfs attributes
for ROG Ally devices and restores the configured values during
hid_asus_ally_init().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 3e20efd6b6f7c..0cdd3b3886a91 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +static ssize_t ally_anti_deadzone_store(struct device *dev, const char *=
buf,
> +					size_t count, enum ally_joystick which,
> +					const char *group)
> +{
> +	u8 value, dz[ARRAY_SIZE(ally_anti_deadzones)];
> +	struct hid_device *hdev =3D to_hid_device(dev);
> +	unsigned int i;
> +	int ret;
> +
> +	ret =3D kstrtou8(buf, 10, &value);
> +	if (ret || value > ASUS_ALLY_ANTI_DEADZONE_MAX)
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &ally_prefs.lock) {
> +		if (!ally_prefs.anti_deadzone_support) {
> +			hid_dbg(hdev, "Anti-deadzone not supported on this device\n");
> +			return -EOPNOTSUPP;
> +		}
> +
> +		for (i =3D 0; i < ARRAY_SIZE(dz); i++)
> +			dz[i] =3D *ally_anti_deadzones[i];
> +		dz[which] =3D value;
> +
> +		ret =3D ally_set_anti_deadzone(hdev, dz[ALLY_LEFT_JOYSTICK],
> +					dz[ALLY_RIGHT_JOYSTICK]);
> +		if (ret)
> +			return ret;
> +
> +		*ally_anti_deadzones[which] =3D value;
> +	}

[Severity: High]
Can holding ally_prefs.lock across ally_set_anti_deadzone() deadlock with
USB runtime PM reset-resume?

ally_set_anti_deadzone() sends the feature report through
asus_kbd_set_report(), which calls hid_hw_power(hdev, PM_HINT_FULLON) ->
usbhid_power() -> usb_autopm_get_interface() -> rpm_resume(&udev->dev, 0).
When the parent USB device runtime-resumes via a reset-resume,
usb_runtime_resume() holds udev->dev in RPM_RESUMING and calls
asus_reset_resume() -> hid_asus_ally_reset_resume(), which acquires
ally_prefs.lock directly and again in hid_asus_ally_init():

CPU0                                 CPU1
----                                 ----
lock(&ally_prefs.lock)
                                     udev->dev =3D RPM_RESUMING
wait_event(udev->dev RPM_RESUMING)
                                     lock(&ally_prefs.lock)

 *** DEADLOCK ***

CPU0: ally_anti_deadzone_store() -> ally_set_anti_deadzone() ->
      asus_kbd_set_report() -> hid_hw_power() -> rpm_resume()
CPU1: usb_runtime_resume() -> usb_resume_both() -> asus_reset_resume() ->
      hid_asus_ally_reset_resume()

If the device is already runtime-suspended when ally_anti_deadzone_store()
runs and the resume falls back to reset-resume, the same thread also hits
a recursive self-deadlock on ally_prefs.lock.  Both paths leave the sysfs
writer and the USB device wedged in uninterruptible sleep.

Calling hid_hw_power(hdev, PM_HINT_FULLON) before taking ally_prefs.lock
would avoid the lock inversion.

[ ... ]

> @@ -1946,6 +2096,13 @@ static int hid_asus_ally_init(struct hid_device *h=
dev)
>  			hid_warn(hdev, "Failed to restore trigger ranges: %d\n", ret);
>  	}
> =20
> +	if (ally_prefs.initialized && ally_prefs.anti_deadzone_support) {
> +		ret =3D ally_set_anti_deadzone(hdev, ally_prefs.left_anti_deadzone,
> +					     ally_prefs.right_anti_deadzone);
> +		if (ret < 0)
> +			hid_warn(hdev, "Failed to restore anti-deadzone: %d\n", ret);
> +	}
> +
>  	return 0;
>  }

[Severity: High]
Can calling ally_set_anti_deadzone() from hid_asus_ally_init() trigger a
runtime PM self-deadlock during USB reset-resume?

During usb_runtime_resume(), udev->dev is in RPM_RESUMING and the HID
interface is still RPM_SUSPENDED when asus_reset_resume() invokes
hid_asus_ally_reset_resume() -> hid_asus_ally_init():

usb_runtime_resume()
  udev->dev =3D RPM_RESUMING
  usb_resume_both() -> asus_reset_resume()
    hid_asus_ally_reset_resume() -> hid_asus_ally_init()
      ally_set_anti_deadzone() -> asus_kbd_set_report()
        hid_hw_power(hdev, PM_HINT_FULLON)
          rpm_resume(&udev->dev, 0)  <-- sleeps forever on RPM_RESUMING

Seeing RPM_RESUMING, rpm_resume() sleeps uninterruptibly waiting for the
current resume to finish, permanently wedging ally_prefs.lock and the USB
device runtime PM state.

Sending reset-resume reports through a helper that skips hid_hw_power()
would avoid re-entering rpm_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D8
