Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303805;
	b=xZMlDa8JNd1HLr+M8M1yIxFp/GweI/Dh3gT03ffrM3XeqXUA8RYahL+ro0gOlo8rJV2y
	 Uh+WC8pr7Rk/TeCjyGumaUq5oufFEC2OIJu0UEIy0uu5LS1c2hyusoUPAd8oheV8VgMyh
	 uFIOeHQphU0ZeDaYsDEMICf4iK1EBfVPOhkApIrXetrp5gl1B8dxW/+bH9Zi/Jx1K6ImF
	 P2qYFKD3JUM1uK2rXKhiN0uQsULoc8S1RThumaKItjCBftSvIuvjt3zlBVVTZMMAKBOSO
	 vPOE/Pe+RrMB11CzMn3devmgc4WOd+m/A1Cr2cQQRQfyJ4OmP6wBxi/KJvz6geeZi5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pm7PhIGiaEYxxV3xlZM+hujvY/IfX42CoQqdE2uSo5g=;
	b=J40XI28xYP1SoltJJROkcokEoOixNUaZSa6uHVB083MPrd0wpfsWyK5t9OadGOpsMCeS
	 iiiyuUqlbhBPFonu4zwef4Lpc1Iq6jP/Ib1HuIPWJWnZIFbKMsjKp2l8F1UBKoAekNF0u
	 qwUe5C0Omfg1AP/gjT1+B0bGAwyFcMAOI7jykkS84Wz0XO90s7ZTDxp2MYQWUb487AkjG
	 6ULFufGZAgmL/C1Ap2RDowJIV2Iobv3jgQKT4hZlyjtGuiUeI1TM12+6AkNUZHfnpqVOx
	 p49L5J5KoAp+MwwraiZnN/n5jhloETSED9pMo7jqbsBQX61BxL6OegU7cREYO12KxHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5yX304w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5145A606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5yX304w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC8F81F00936;
	Tue, 15 Dec 2026 03:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303805;
	bh=pm7PhIGiaEYxxV3xlZM+hujvY/IfX42CoQqdE2uSo5g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5yX304wo0c79MJLjOPodWAhdpcH0wWlFVEB5IFdj9VVW+JritNYW4/D5r6vaxqCd
	 nWli2O+i8pQBSHGUKS0U6zmxW7gT+CDZOYCMpDlE/oepzIEtJvTTw5CUC0mL4CLH06
	 vLvzXb2bf4CTMVMfBlfyqJrzs5mzZawdUIuJrkoYXoX8/6vtWJTDxvQDSdqtK7Je0q
	 9gufI0C1FwEBkUuutLqeY4G8UuXVUVS6hZOq6yOL7760yYMPzak65EKniQzJOcCJnK
	 FyhvjF0VlVNcMv5hDndSvk8+1p4u+5M57JDi3LxYoCl3Md+x6sbgK4khRix5yIVVuf
	 MHKESPN6fEEPA==
Message-ID: <sashiko-outbox-269878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 07/20] HID: asus: add joysticks inner and outer
 range configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-8-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-8-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:03:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: asus: coarse cal_live gating exposes unsupported threshold
  sysfs files
- [Low] HID: asus: ally_joystick_defaults() unconditionally programs
  10/90 on probe
--

commit 5ddae47d642afc385d2615729055058bfd97297c
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add joysticks inner and outer range configuration

This commit adds sysfs attributes under left_joystick_axis and
right_joystick_axis to configure ROG Ally joystick inner deadzone and
outer threshold values, and applies them during device initialization.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 168df03429323..55e5e44945b7e 100644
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
Should ally_joystick_defaults() use 10 and 90 instead of neutral 0 and 100
bounds?

hid_asus_ally_init() sends these values to the hardware on every probe and
resume when user_cal_support is true, clipping 20% of the nominal joystick
range even when userspace never touches sysfs.  If these non-neutral
defaults are intentional, the commit message should document them.

[ ... ]

> @@ -1403,7 +1642,32 @@ static int ally_prefs_setup(struct hid_device *hde=
v, struct ally_intf *intf)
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

[Severity: Low]
Can this expose non-functional threshold attributes when a device reports
anti_deadzone_support or resp_curve_support without user_cal_support?

Neither joystick axis group defines an is_visible callback, so all four
threshold attributes are created whenever cal_live is true.  Without
user_cal_support, inner_threshold and outer_threshold fail with
-EOPNOTSUPP while their _range siblings still report 0 50 and 70 100.

Gating these groups on user_cal_support, or adding an is_visible callback
to hide attributes whose capability is absent, would keep sysfs consistent
with the device capabilities.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D7
