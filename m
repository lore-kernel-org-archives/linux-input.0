Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198415;
	b=zRv2LwcWl+6qHiPTjXviLM9oBqI0E5V4/FwVqs4XkCPvvVAPTJH2f5A09E8tHqmUwULn
	 XSDevLEMkR/o7hjh3Dxodjk8UKS0ETofgYiVg17rKqOtX3FvY4eqIIhzz4cIlrzB1cNBr
	 RmD2VNnw45Pxd0PViFRq7JbekWrTDinRm1m3dgG7c8k/WYbqpqVKQhhLT9awkmYf0lhX5
	 6wJE+aYljAYmYfu/sb8LwS5COgDzlw/Bxx9FMzFDXSXYWXQwxk2eaV5ZNu48P1MxlbS1I
	 UiIANtTXQ5QQhcEOmR2Q/Jp7jo+DJPxKLj5Imlcj3C7OoXpFOESwcKTDiUyCETI+yFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uCc14+aGYDQEnj1XKUgN9G5xOeX2vF3/AeVpQvqc/gc=;
	b=lyZrgadp60qBz/Z8XWySZEL4BvJ2tbrdax61gA4dN/gElNlMb7TWsEnSx0bWWoKt8uzi
	 zCEdl9I2XOYN9HKomJqpJLR3kxgDIESyyclWuzg0b0g9/YAmWW8UBwWpZQH14yDZR6rTu
	 9kBxmfY+5MmNMxvvPDFhxsWeva2vgk/omDKpRHbnf24lj+NMlALnB0ZqrfTVCCgT0b6At
	 B/n2yFT6w40ghpZ5OYxtEddceEs8Z7UAciVJqYmmqi3cDl20fYG/Mk0a/8XB2QYZ61c0w
	 zlw2+kpQ2ckzIfxbmNiaqUlhxFEWM8fkql6anDJ+bZqWa/hIjtRVQGPBG1u17OpTJVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hv2bKciV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FCF606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hv2bKciV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8E21F01562;
	Sun, 13 Dec 2026 21:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198415;
	bh=uCc14+aGYDQEnj1XKUgN9G5xOeX2vF3/AeVpQvqc/gc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hv2bKciV280SvEJ2yejBBsGjyFlVMLh8D3zu20Gh8TxhC4fAQRhNN7fRrfmiRw5gk
	 xntyRLKz690wH+Y1BOQG2v1nquxNGBA4MjEGYc7KnBr/Q2WU3yaMc4xuBf3J/4DmVh
	 CEMKTMy4rMOEUvVGdKZFYMCYeSSuQoxxFjh0P9S3Epa++2x0tgXhyXeltBrjtHN5Vn
	 VxGY62AX1JjkNhVQN44u1sGhBKlx+rphOOBQDl8B8ZCX3Q0FIe8Sqp+EprAzK3EIXx
	 +7q/CgwLpl8wBlJ2ZjwjM4YZn3p1B1aN3fXMNsT67gJ1bUGuR0PA7O8iY6YTegi717
	 TAMdvWFN5Ea9g==
Message-ID: <sashiko-outbox-267321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 18/20] HID: asus: document ROG Ally sysfs attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-19-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-19-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:46:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: asus: ABI docs omit calibration group gate in
  ally_prefs_setup()
--

commit 96128df62a44de05ada34c0957393fc914dea2d0
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: document ROG Ally sysfs attributes

This commit documents the sysfs attributes exposed by hid-asus for ASUS
ROG Ally and ROG Ally X gamepad configuration, including controller
emulation, operating mode, vibration, joystick and trigger calibration,
and button remapping, macros, and turbo settings.

> diff --git a/Documentation/ABI/testing/sysfs-driver-hid-asus b/Documentat=
ion/ABI/testing/sysfs-driver-hid-asus
> index 30e0d17d4cecc..8a11a4b1944aa 100644
> --- a/Documentation/ABI/testing/sysfs-driver-hid-asus
> +++ b/Documentation/ABI/testing/sysfs-driver-hid-asus
> @@ -93,3 +93,399 @@ Description:

[ ... ]

> +What:		/sys/bus/hid/drivers/asus/<dev>/left_joystick_axis/inner_threshold
> +		/sys/bus/hid/drivers/asus/<dev>/right_joystick_axis/inner_threshold
> +Date:		October 2026
> +Contact:	linux-input@vger.kernel.org
> +Description:
> +		Size of the inner dead zone of the joystick, in percent
> +		of the axis range. The default is 10.
> +
> +		The files are created on the configuration interface of
> +		a bound ASUS ROG Ally or ROG Ally X controller. Reading
> +		and writing return -EOPNOTSUPP when the controller does
> +		not report user calibration support.

[Severity: Low]
Should these calibration entries note that the left_joystick_axis,
right_joystick_axis, left_trigger, and right_trigger directories are only
created when the controller reports at least one calibration capability?

In drivers/hid/hid-asus.c, ally_prefs_setup() only registers
ally_cal_attr_groups when user_cal_support, anti_deadzone_support, or
resp_curve_support is set.

When a controller reports none of those three capabilities, none of the
twelve joystick and trigger calibration entries exist at all, so
userspace gets -ENOENT rather than existing files returning -EOPNOTSUPP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D18
