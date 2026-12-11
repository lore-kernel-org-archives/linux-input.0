Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958984;
	b=1vxz5OkTGcTooU9xNw9/3xs+HKHe7AEyfs7zD8RFgxWTMz3WYw1OMs8DhBXY3H8Oa3ur
	 mfGTS2te5sjc/XOijev37BnjGTS4691XB+2RLoVAT3TdY1TPos7CcWLiRvg8C/dch9Gt3
	 83G4bD7nIP/KyNR3cfNDVUV5Y2PrqPfwk4quXbmWlXKXh7cMp7bFSDMhzsGzeWMhKtzOQ
	 rMYx4m0jAi1y8wbHAGstRTONT1O4daZKM0uX1ir1ojUA9R0EQkJWUccpjcVx8S5/pYcJd
	 LB0KfUBG4z/1EJ9fl7mfAyLgeLcvXQffaew4uX1hQpWbwHxKgcgk99fIhpIlJxxMDGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=doKXY2OgHiV4qrcoJLiOUPvlJI4wPZXL3Mw8A+AdGeM=;
	b=LtQlaSKcXjQXEnjltelQDM5jUE35daBsKuFmuhoA3m5cgdKQWztc73QG1mQOmPwmATGs
	 iyQUc/yH9/A0M4LhhSBkzhi4ULRjC1VX2rd+tpzAYCwWoekbLPpGQkwyr42B1gq+G5lE+
	 kZ3p9cLyr50DfKLs7uuJ/9IQbez5MpWhphhdmhRsylA1pamciax+tKN3bnekIcvFlP8hD
	 8bK6uX90KzSHTdX+kvoQTwz16Uj7uo7xfbSPzooG96zLL7FUzC+YyHBSwhmyJ9Oaw2Ggu
	 P2a6BSufX9KmWkBM4g+0QrihvAcUhPv2AeZ2PQ8igZtGAYxL6nI4vdGHTYWVBdHtLIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpgq7fGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FC5606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpgq7fGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0E61F0092B;
	Fri, 11 Dec 2026 03:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958983;
	bh=doKXY2OgHiV4qrcoJLiOUPvlJI4wPZXL3Mw8A+AdGeM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lpgq7fGEFWyPoVxYVNSvr2guIIFN+Oy7P18xJ1xxZlmdv/YDUOV8ldPH9QMNB3s8U
	 Oheb860AhcawWC7QyQfsaSdxn5Bo9fyizH+6dpqnVjV+qR0kVgplXnbky26zRxlEyi
	 PwNpBdVgNdxsbl4hbDuCMRo10WIOCoVDSgFLK0+B8wxRGxhFFz+dcMIgq+ujhlllC1
	 nLSqXukvHrvvITeaEiXQc79c5zZO0M3InVqtWX4T7mZpa5t0iqvhDJqK1KV7PRWSmj
	 2rpnvX4NtCSmEkXHjTQsv3+wtZvSzAcPIz5EUF5cT9Z9UNkFlmc4tsdTp5vn6CFi7/
	 0JFVZfTgFpEdw==
Message-ID: <sashiko-outbox-262451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/44] HID: pidff: Define attack/fade max and retires
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-23-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-23-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:16:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: pidff: duplicate S16_MAX macros PID_ATTACK_MAX and
  PID_FADE_MAX
--

commit c76febda1cbbb87892f93568ebeb058e9422ef88
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Define attack/fade max and retires

This commit defines named macros for attack/fade level limits and retry
counts in drivers/hid/usbhid/hid-pidff.c for use in subsequent refactors.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 2bbd8267d96c4..b469c1d691683 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -17,12 +17,16 @@
>  #include <linux/stringify.h>
>  #include <linux/usb.h>
> =20
> -#define	PID_EFFECTS_MAX		64
> -#define	PID_INFINITE		U16_MAX
> +#define PID_EFFECTS_MAX		64
> +#define PID_INFINITE		U16_MAX
> +#define PID_ATTACK_MAX		S16_MAX
> +#define PID_FADE_MAX		PID_ATTACK_MAX
> =20
>  /* Linux Force Feedback API uses miliseconds as time unit */
>  #define FF_TIME_EXPONENT	-3
>  #define FF_INFINITE		0
> +#define FF_ATTACK_MAX		S16_MAX
> +#define FF_FADE_MAX		FF_ATTACK_MAX

[Severity: Low]
Are PID_ATTACK_MAX and PID_FADE_MAX needed alongside FF_ATTACK_MAX and
FF_FADE_MAX?

S16_MAX (0x7fff) is the Linux Force Feedback UAPI limit for struct
ff_envelope attack_level and fade_level in include/uapi/linux/input.h.
HID PID attack and fade output ranges are not fixed at S16_MAX; they come
from field->logical_minimum and field->logical_maximum in pidff_rescale().

In commit "HID: pidff: Refactor set_envelope_report",
pidff_set_envelope_report() passes PID_ATTACK_MAX and PID_FADE_MAX as the
input max to pidff_set_scaled_to() -> pidff_rescale().  Using
FF_ATTACK_MAX and FF_FADE_MAX there lets the PID_ duplicates be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D22
