Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926523;
	b=A36ACb91u2I+NtJ1B8z3rDFOPKP+snrJPxsBHJrLbfnT+fDWBw+Lo22nzWGvsJ3Wilml
	 GXjMEhGsQhbT8tc7q8/Y/n61hN6uek/HktBjMyisQ7xbPfvKcDiF9kEF25jLscqO5BpCf
	 vYK8NHLz+8qPyqJWGQW3i5N+U3G+PgQHGcQ/5D1KIjy8cwij7UYTZPycBZDNdU59kW7v3
	 beXd2QdBCJQohafnd5t6bhK4sXbCTB9Ug1cAPRLdiY1bcx2JtEcmn8e++zp00knibOnT1
	 A6dH6w6ZXm85Jffv4Z9fFbRNJPnxQwaoszMv5DAtylLp3MuaIN0qDikdDEMWa5efCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XzsUC1RsF+lK247iGfT/0vOTeDVXxQCoZrgRQKXEpqM=;
	b=lC0FR1Aa+FPLkAV4cG5gBiT2Q2xzR+KhL14YB/iMes0Q+kpjlOYEkYOnv6VZ/RL+wlsX
	 TW4apOxktlfdQHslxKRHouERLIRP95pebuACDr0785LLW9190CS0eoo+S34pIY38kPM5c
	 pfGMmnqQDTxkNt7u0DGJCmgU8CqJkqxNojX/sZdm7FNbqSV6kUaH6SLfXgI/LVgN/y7jt
	 iQTlOp8CTAaHHbcNjne6QTDUJr3l5zBSSVE3UT4ys3nLETvXxSXY564mkhCSrdoHvpck4
	 gYF6igTdmZFbDp80c+ph0yULkl1w7gPVkVijfePFWaJt6hwp8PDNFeiNyWoZZSYtSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vt8D7TqF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7650606A680
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vt8D7TqF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 958B71F0092B;
	Thu, 10 Dec 2026 18:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926522;
	bh=XzsUC1RsF+lK247iGfT/0vOTeDVXxQCoZrgRQKXEpqM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vt8D7TqFrbl5PzFLfSheM3J+R8FmLwmYFY9OtyOXhRVRe14h1u5C53mSic1I95aVD
	 45xg62wgNowcA96i1z+mSEqZTgNYkNOrU5MoXRop6aY13Wa1Q20ysKsriDq69PBruu
	 fie5jUp/1CWKKds8fePt2oAWS4konODrM4CArfOF6Brf4Za0rc9qNhCZU++40FOhOJ
	 pBtqi2worvgj8c9O6P3GL4lOXDS5LFT/0DnSjmxuUgYa3mVi/3QR1tOM60CS5u1g48
	 MvSokWRgfbHRCQlxijrIxQE8NLhXVuEWCMpeg0VSv+EhWUs1d7Ifkip47D77dY3CnN
	 mYy6IA8e/bvGQ==
Message-ID: <sashiko-outbox-261815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 07/19] HID: asus: add triggers inner and outer range
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-8-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-8-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:15:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: asus: deadlock between ally_prefs.lock and USB runtime PM
- [Low] HID: asus: duplicated calibration helpers and hardcoded lower
  bound macro
--

commit 8d55984e33474e23cf09587599fa27f2dd49bb5c
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add triggers inner and outer range configuration

This commit exposes sysfs attributes under left_trigger and right_trigger
to configure ROG Ally trigger travel limits and restores the saved values
during device initialization.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 8416d240a0925..3e20efd6b6f7c 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +static ssize_t ally_trigger_limit_store(struct device *dev, const char *=
buf,
> +					size_t count,
> +					enum ally_trigger_limit which,
> +					int lo, int hi,
> +					const char *group, const char *name)
> +{
> +	u8 value, v[ARRAY_SIZE(ally_trigger_limits)];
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
> +			v[i] =3D *ally_trigger_limits[i];
> +		v[which] =3D value;
> +
> +		ret =3D ally_set_trigger_ranges(hdev, v[ALLY_LEFT_MIN], v[ALLY_LEFT_MA=
X],
> +					      v[ALLY_RIGHT_MIN], v[ALLY_RIGHT_MAX]);
> +		if (ret)
> +			return ret;
> +
> +		*ally_trigger_limits[which] =3D value;
> +	}

[Severity: High]
Can holding ally_prefs.lock across ally_set_trigger_ranges() deadlock with
USB runtime PM?

ally_set_trigger_ranges() calls asus_kbd_set_report(), which invokes
hid_hw_power(hdev, PM_HINT_FULLON) -> usb_autopm_get_interface() ->
rpm_resume() on the parent usb_device while ally_prefs.lock is held.  In the
reverse direction, a USB runtime reset-resume holds the device in
RPM_RESUMING and acquires ally_prefs.lock in hid_asus_ally_reset_resume()
and hid_asus_ally_init():

CPU0                              CPU1
----                              ----
lock(&ally_prefs.lock)
                                  udev in RPM_RESUMING
wait(udev->dev.power.wait_queue)
                                  lock(&ally_prefs.lock)

 *** DEADLOCK ***

CPU0: ally_trigger_limit_store() -> ally_set_trigger_ranges() ->
      asus_kbd_set_report() -> hid_hw_power() -> rpm_resume()
CPU1: usb_runtime_resume() -> usb_resume_both() ->
      hid_reset_resume() -> hid_asus_ally_reset_resume()

If ally_trigger_limit_store() synchronously triggers that runtime
reset-resume itself, it also self-deadlocks on ally_prefs.lock.  Either way,
the thread hangs uninterruptibly with ally_prefs.lock permanently held and
the USB device wedged in RPM_RESUMING.

Acquiring hid_hw_power(hdev, PM_HINT_FULLON) outside ally_prefs.lock in
sysfs store paths and avoiding hid_hw_power() inside reset_resume paths
would break the lock-order inversion.

[ ... ]

> +/*
> + * Generates <side>_trigger_range_<limit>_limit_{show,store,range_show}.
> + * @lo is the lowest value the store accepts; it is 0 (no check) for the
> + * "lower" limits, matching the original code, which only checked the ma=
ximum.
> + */
> +#define ALLY_TRIGGER_LIMIT_FUNCS(side, limit, LIMIT, which, lo)					\
> +static ssize_t side##_trigger_range_##limit##_limit_show(struct device *=
dev,			\
> +							 struct device_attribute *attr,		\
> +							 char *buf)				\
> +{												\
> +	return ally_trigger_limit_show(buf, which);						\
> +}												\
> +												\
> +static ssize_t side##_trigger_range_##limit##_limit_store(struct device =
*dev,			\
> +							  struct device_attribute *attr,	\
> +							  const char *buf,			\
> +							  size_t count)				\
> +{												\
> +	return ally_trigger_limit_store(dev, buf, count, which, lo,				\
> +					ASUS_ALLY_TRIGGER_RANGE_##LIMIT##_MAX,			\
> +					#side "_trigger", "range_" #limit "_limit");		\
> +}												\
> +												\
> +static ssize_t side##_trigger_range_##limit##_limit_range_show(struct de=
vice *dev,		\
> +							       struct device_attribute *attr,	\
> +							       char *buf)			\
> +{												\
> +	return sysfs_emit(buf, "%u %u\n", ASUS_ALLY_TRIGGER_RANGE_##LIMIT##_MIN=
,		\
> +			  ASUS_ALLY_TRIGGER_RANGE_##LIMIT##_MAX);				\
> +}
> +
> +ALLY_TRIGGER_LIMIT_FUNCS(left,  lower, LOWER, ALLY_LEFT_MIN,  0)
> +ALLY_TRIGGER_LIMIT_FUNCS(left,  upper, UPPER, ALLY_LEFT_MAX,  ASUS_ALLY_=
TRIGGER_RANGE_UPPER_MIN)
> +ALLY_TRIGGER_LIMIT_FUNCS(right, lower, LOWER, ALLY_RIGHT_MIN, 0)
> +ALLY_TRIGGER_LIMIT_FUNCS(right, upper, UPPER, ALLY_RIGHT_MAX, ASUS_ALLY_=
TRIGGER_RANGE_UPPER_MIN)

[Severity: Low]
Can the trigger range helpers share the calibration boilerplate with the
joystick threshold helpers just above them?

ally_set_trigger_ranges(), ally_trigger_limit_show(),
ally_trigger_limit_store(), ALLY_TRIGGER_LIMIT_FUNCS, and the eight trigger
device_attribute declarations closely duplicate
ally_set_joystick_thresholds(), ally_threshold_show(),
ally_threshold_store(), ALLY_THRESHOLD_FUNCS, and the joystick attributes,
differing only in the command ID and the four ally_prefs fields.

Also, ALLY_TRIGGER_LIMIT_FUNCS passes a hardcoded 0 for the lower limits
instead of ASUS_ALLY_TRIGGER_RANGE_##LIMIT##_MIN (unlike
ALLY_THRESHOLD_FUNCS), decoupling store validation from
range_lower_limit_range if the minimum constant ever changes.  The comment
above it also refers to "matching the original code", even though these
helpers are newly added in this patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D7
