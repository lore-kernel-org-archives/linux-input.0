Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814943;
	b=F1XY18Udn4J8vNe5rvdpeZN+7u1oKgVcBMYhZ+RXdSfPIdbU9NvqL299R20gUcPVXCWm
	 RKJkqh1apr38xkWc0atGos5z27Zj86wEVPDrJBEUZPRh+yg0UPIbOX7xZChMG/v2kfx6P
	 kkw/MA3d+itEyS7dbsT/XYbLqLRbiCbCZbnDcCBJvi6A7Ve4N8RaKRGNyD3h0iZsBKNet
	 m9TSFryR9dxa0xwHyA7oYxlBjAypk9TwtoZ5ekZFaBYIoTTs+JyvlGUXs4Rk95bZ3Ykv+
	 EbSdLSBx55cXE0AaN4hEd6hDFrWGw2cop/H2/P2H1x4odgmKxSSvfvOhey6jFT/cKjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E2S+L/QKoIAfnwuvQ0JiTUewV1Ju6tyZwdRNY+aKe5E=;
	b=Hs5Z+Dc69zTgO8yu37nwb+mN0e5uQPr+XJI6bwcKFtt6tw6ZYZFCoN4vXmxcWUG4ZeSt
	 B9Co4A6O8o1zfB+/jKKr4KXn5KmtV3Kevb95sRDIx3kn974XNAqWRZBSPJxbZOJubOfcE
	 iyKBNNzO0ukXgAVj6D8CtUwSvHzn5fxUhdeD2J0sJXsHAQJZ4+KCG4ottZDJq1wsffpg2
	 7zFBvJFgA5sIApr2RNTfPVxFkMvjbfUfGcskzWdI03WdXlHA0ltVWRpwJINe7VB31J645
	 tymt0LWj20i0xgcmvpLnXUw5sZUzTqyP0xzVIDGlBGEBcoI6TZ7iwajcyvdE3BIQNGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZPhD/bYU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213C2606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPhD/bYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902F41F000C4;
	Fri,  1 Jan 2027 14:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798814942;
	bh=E2S+L/QKoIAfnwuvQ0JiTUewV1Ju6tyZwdRNY+aKe5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZPhD/bYUY5yh8z1MveBg1+hAocGrYYbQtfphKtneqnbz0OvLgX7kwdv/nnV2omilc
	 kPfoPlNqsSAUtYnHK7Y3X46DiWW4iUjJTJIbJLSS2fNT9WASMt7nLm3sLI4dSpQQrx
	 OjBZY0YmKHykG0V9SQO9LrvnomE5eDFvxOrA81mGvKaQ5n+WefAa2v0xvt9V/XVCxv
	 8Ey4OWLbMlhD4E7x1UPONXakmpnuVHaLIGp3IXhSGsQF/nr/nQQaOkl8WmkrgBVU0Y
	 undSxe2tZ8hoDBDFkhTinGHRl7bEJojonJ03u7CWYZmH9IvG/Hp5TTCJPZ5+rw6ydv
	 w0aCz3+izYDDg==
Message-ID: <sashiko-outbox-294792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] HID: hid-sensor-hub: Fix 1-based enum bounds on
 Shinetech ASUS HPD sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Arjoca" <ardox@axos-project.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101141939.61434-4-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
 <20270101141939.61434-4-ardox@axos-project.com>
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
Date: Fri, 01 Jan 2027 14:49:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hid: move local ifndef-guarded Shinetech USB IDs to hid-ids.h
--

commit 5ec4db9b8b5d30287c2d2e20acef9d6b757faf38
Author: Adrian Arjoca <ardox@axos-project.com>

HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD sensor

This commit adds a report descriptor fixup in sensor_hub_report_fixup()
for the Shinetech ASUS FHD webcam (3277:0059) HPD sensor to shift seven
enum logical bounds from 0..N-1 to 1..N.

> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
> index 4b440fdac91e6..3f83017a9851b 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -17,6 +17,13 @@
> =20
>  #define HID_SENSOR_HUB_ENUM_QUIRK	0x01
> =20
> +#ifndef USB_VENDOR_ID_SHINETECH
> +#define USB_VENDOR_ID_SHINETECH			0x3277
> +#endif
> +#ifndef USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM
> +#define USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM	0x0059
> +#endif

[Severity: Low]
Should USB_VENDOR_ID_SHINETECH and USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM be
moved to drivers/hid/hid-ids.h without the #ifndef guards?

drivers/hid/hid-sensor-hub.c already includes hid-ids.h, where HID drivers
centralize USB vendor and device IDs.  Defining them there between
USB_VENDOR_ID_SENNHEISER and USB_VENDOR_ID_SIGMA_MICRO avoids duplicate or
inconsistent definitions if another HID driver later uses vendor 0x3277.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101141939.6143=
4-1-ardox@axos-project.com?part=3D3
