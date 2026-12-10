Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926596;
	b=0Iuj/L/ZcQXwGcpcipoGRSL3Yr9E1l7jXa4s9/inibkulDM5DSqai3IHUk3EbOCtR5xM
	 vRv/JdFt23YH8gmEQsPLGiXXOrUZ5qZkBncHWyLQXln3E070sBa/3tD5d+KAyLpC0pr0w
	 vO3vgfq6QDBv4xNWqHo0aschQ2k7k/rhze1r7oW0mmUC5hD8Kqb96JX9F2QeVfWyaHI1A
	 JJl7uSX6Cn1+b9XSpiFF+vJYuLC1+Io7N20CmtwzrwPoC4qJSDsJfjCRp10bH2vCHKYep
	 0qUxQn0KWTemY8Hoo0exWel0jiK1PjAYnARfy38KwPwXSJATCAp59dipqKYYK4QJ6JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fbm6eLIQ2N+i1mPQdswLVE1t7qdfMHunF/np7Svi0aM=;
	b=rGUS3zDuaLzXjMasN8MKGWA8ooT3miwG6Ha/ZWLCzdc5bNLjePgvQxMdBg7PBG2CVuS3
	 jLDpvflRm6JkHAU50UGA9WNTXPkAJ1npGb3iOK/H78f+eb4WLQ5YR1RAtEK6Y7FWxgzYS
	 hJxXPcv9JwuOeGM9S4+U7xUeDKEY4XuX1Gr+5siUs5NxXlgdTFIYS76DzRC9W00R8PXhU
	 xwolysvVPUFvfBPZoi/hLAlWMHCBObPL4p0qbQu2xGrlPqZ+ub3UCn/Itcd2DZWU9+Jvl
	 VFTsX2sejH4lz9bGdAFiXDapZfuLPMbNclkjeC8KZm64wLwhjml1kpHizsR3b0vpqjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQftga22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BC8606A33A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQftga22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 549761F0092B;
	Thu, 10 Dec 2026 18:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926596;
	bh=fbm6eLIQ2N+i1mPQdswLVE1t7qdfMHunF/np7Svi0aM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lQftga22RJaNg3k8OmcgOYbVgXAAEPuoP3wMI0/PrMSP5N8GDjdPH3D7ealC05rio
	 q/lWYq34a/OstFX0tPGiB4WbPHKuIX5Ltk8rBCKBnO5TCvEXfPSDr9qhvoxkLdDdWI
	 bmUCoxFbiV5T7RaIQ/5DX2PHwPoZ9V/bPWN6/uoGXyvRKwiIv7HqRK5oeCaWjD1vHJ
	 HbGp/GtNwovJOhC5NmyTy5l5whbCDsQq7+KY8gzmqPilqcM1f9le5hIjnWqG+ILUTm
	 pEibT5MIBDTNkI7B3xxzuVviTWDO20WVZJaBO0eaKsi0aYYdBd7tCohA+jDSoKVa84
	 GaUhYfPeTKbtw==
Message-ID: <sashiko-outbox-261818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 06/19] HID: asus: add joysticks inner and outer
 range configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-7-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-7-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:16:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] HID: asus: lock inversion between ally_prefs.lock and USB
  runtime PM resume
- [Low] HID: asus: mix of goto unwinding and scoped_guard() in
  ally_prefs_setup()
- [Low] HID: asus: ally_prefs_setup() mixes goto error handling with
  scoped_guard()
--

commit 1c22258a7af3472ab8d5444d1531585c1f360316
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add joysticks inner and outer range configuration

This commit adds sysfs attributes under left_joystick_axis and
right_joystick_axis to configure and restore ROG Ally joystick inner and
outer thresholds.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 28ed44b490eaf..8416d240a0925 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1163,6 +1174,212 @@ static struct attribute *ally_right_vibration_att=
rs[] =3D {
>  	NULL
>  };

[ ... ]

> +static ssize_t ally_threshold_store(struct device *dev, const char *buf,
> +				    size_t count, enum ally_threshold which,
> +				    int lo, int hi,
> +				    const char *group, const char *name)
> +{
> +	u8 value, v[ARRAY_SIZE(ally_thresholds)];
> +	struct hid_device *hdev =3D to_hid_device(dev);
> +	size_t i;
> +	int ret;
> +
> +	ret =3D kstrtou8(buf, 10, &value);
> +	if (ret || value < lo || value > hi)
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &ally_prefs.lock) {
> +		if (!ally_prefs.user_cal_support)
> +			return -EOPNOTSUPP;
> +
> +		for (i =3D 0; i < ARRAY_SIZE(v); i++)
> +			v[i] =3D *ally_thresholds[i];
> +		v[which] =3D value;
> +
> +		ret =3D ally_set_joystick_thresholds(hdev,
> +						   v[ALLY_LEFT_INNER],
> +						   v[ALLY_LEFT_OUTER],
> +						   v[ALLY_RIGHT_INNER],
> +						   v[ALLY_RIGHT_OUTER]);
> +		if (ret)
> +			return ret;
> +
> +		*ally_thresholds[which] =3D value;
> +	}

[Severity: High]
Can holding ally_prefs.lock across ally_set_joystick_thresholds() deadlock
with USB runtime PM reset-resume?

ally_set_joystick_thresholds() reaches asus_kbd_set_report(), which calls
hid_hw_power(hdev, PM_HINT_FULLON) -> usb_autopm_get_interface() ->
rpm_resume(&udev->dev, 0).  In the reverse direction, a USB runtime
reset-resume enters hid_asus_ally_reset_resume() while udev is in
RPM_RESUMING and acquires ally_prefs.lock:

CPU0                              CPU1
----                              ----
lock(&ally_prefs.lock)
                                  udev RPM_RESUMING
rpm_resume(&udev->dev)            lock(&ally_prefs.lock)

 *** DEADLOCK ***

CPU0: ally_threshold_store() -> ally_set_joystick_thresholds() ->
      asus_kbd_set_report() -> hid_hw_power() ->
      usb_autopm_get_interface() -> rpm_resume()
CPU1: usb_runtime_resume() -> usb_resume_both() ->
      hid_reset_resume() -> asus_reset_resume() ->
      hid_asus_ally_reset_resume()

If udev is already runtime-suspended when userspace writes to a threshold
attribute, the same path self-deadlocks synchronously on ally_prefs.lock
without needing a concurrent resume.  Either way, the writer and the USB
device's runtime PM state hang permanently.

Acquiring runtime PM via hid_hw_power() before taking ally_prefs.lock would
avoid the lock inversion.

[ ... ]

> @@ -1222,15 +1441,44 @@ static int ally_prefs_setup(struct hid_device *hd=
ev, struct ally_intf *intf)
>  		}
>  	}
> =20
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
> +			if (ret) {
> +				hid_err(hdev, "Failed to create Ally sysfs group '%s': %d\n",
> +					ally_cal_attr_groups[cal_n]->name, ret);
> +				goto err_cal_groups;
> +			}
> +		}
> +	}
> +
>  	scoped_guard(mutex, &ally_prefs.lock) {
> +		intf->cal_sysfs_live =3D cal_live;
>  		intf->sysfs_live =3D true;
>  	}
> =20
>  	return 0;
> +
> +err_cal_groups:
> +	while (cal_n--)
> +		sysfs_remove_group(&hdev->dev.kobj, ally_cal_attr_groups[cal_n]);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(ally_attr_groups); i++)
> +		sysfs_remove_group(&hdev->dev.kobj, &ally_attr_groups[i]);
> +
> +	return ret;
>  }

[Severity: Low]
This isn't a runtime bug since scoped_guard() confines its lock guard to
the inner block, but ally_prefs_setup() now mixes goto error unwinding
(goto err_cal_groups) with scoped_guard() cleanup helpers, contrary to the
Cleanup API guidelines in include/linux/cleanup.h.

Unwinding inline (matching the preceding ally_attr_groups loop) or moving
the group creation into a helper would keep the function consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D6
