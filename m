Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467179;
	b=l/mJacKbSlSSzznRHmI8aYtxUmgfe9o9q4H+8G2bsHlzUv/wIUnOaqvw3d5AuuymWCqZ
	 B4PU/ebgxP5DKFSoACEWWa9zL0x6G1v0kSo1o17UKOircMUlSbbevezOg0Zm+V2nX+927
	 51uohhV+++CcYGkK4vRSZ3uQvexzI3RbyxIMsco48v7Li4eS0sFOW1emcGc5S/OCPviUo
	 9PArqA7joebIwq00OIcWa9vOcClzSdBHauBf5fW3pATuVCUIhoZVlTXzessRLoo5GKAot
	 5IfMw98rjXFL4mmk+v6XUFDN3O3NJ9eX2r97DgRB/Kklp7SI3CyVYM208VcGIfovMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W6ObhXbwJnrbDkTzbNVQktLrFvk7TLPkxv2Srkx8S34=;
	b=SovCsFrUDo7lAQQqq9oVJRJR7CbeVrWNr6wNSABPoijCQdS2TFtTjXN/Dca9Dy5JX/lD
	 YZ5FrkpFxxMH0xcjiLqauBpKBVATXYxPiPNBGSZ+8tlgMgRrWU5+9iSUh9sFEZMzfJfOe
	 CikYFUs8Pamzhq+nmeHOgXZt5J2a3oPL2weaTvmQu4Jx1HPyR77wotNg/JyK3eh558kjn
	 zL1k+rVIjYzeymFGUg6kx4uideWMgCgw1ovsILTqFgb25yy1TMOhVVJlr/suZjtyzw6dS
	 qxmOQIYB7OAzKisGi6elxVg/ApwxQAlFOnFinRvES1aoF/yzuLT29hSifz+r7awu6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHM3n8Ci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CC7606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 14:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHM3n8Ci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB701F000DA;
	Mon, 28 Dec 2026 14:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467178;
	bh=W6ObhXbwJnrbDkTzbNVQktLrFvk7TLPkxv2Srkx8S34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nHM3n8CiJA5yjMxg0q38i/34sPKelwuXdKNO8qkyiF8vd1Q4kE8ClH7GvsHJvT7Nc
	 HRQmJckDDue0zrl8WC8gc5ieiW1eTba25HS5gBizXjxRbKl24hB1ZVBt4iAf0/TMkp
	 M1pP06H5DsmO5Xfoso0fsCYuxBTZaZbiC/cWIS8nhtrmVhsx6svhBfZfgZNYonsyrM
	 qBivWRE3cQ2wbN+4D/sF36712z0ZJN7TA1y8j+/p2GHB6U3y+FOKwAS/XEZL9tK3/B
	 lv1oVBORe9weNiYwZqtMK0mmK+ZW7O5AxqGWohmv+fqE+4/E0tYetoVV7cats6uqSl
	 hZUk9D9YjStzw==
Message-ID: <sashiko-outbox-290515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: evision: Filter spurious key reports on the
 Sharkoon SKILLER SGK30
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?THVjYSBSb2RlbmjDpHVzZXI=?= <otzelot2021@outlook.de>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <AMBP191MB2886F30910526C2CF1B5C076CE22A@AMBP191MB2886.EURP191.PROD.OUTLOOK.COM>
References: <AMBP191MB2886F30910526C2CF1B5C076CE22A@AMBP191MB2886.EURP191.PROD.OUTLOOK.COM>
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
Date: Mon, 28 Dec 2026 14:12:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: evision: missing reset_resume drops hidinput_reset_resume()
  for 320f:5016
--

commit 5750b8e25d990919a3c43b91fbb1c8ae58a85ac7
Author: Luca Rodenh=C3=A4user <otzelot2021@outlook.de>

HID: evision: Filter spurious key reports on the Sharkoon SKILLER SGK30

This commit adds the Sharkoon SKILLER SGK30 (320f:5016) to hid-evision to
filter spurious Consumer Control usages 0x0500 through 0x06ff on report 3
while preserving hid-generic's per-application input device layout for
devices sharing that USB ID.

> diff --git a/drivers/hid/hid-evision.c b/drivers/hid/hid-evision.c
> index 3e7f43ab80bb6..d5ef0ebbec0ea 100644
> --- a/drivers/hid/hid-evision.c
> +++ b/drivers/hid/hid-evision.c

[ ... ]

> @@ -66,6 +86,7 @@ MODULE_DEVICE_TABLE(hid, evision_devices);
>  static struct hid_driver evision_driver =3D {
>  	.name =3D "evision",
>  	.id_table =3D evision_devices,
> +	.probe =3D evision_probe,
>  	.input_mapping =3D evision_input_mapping,
>  	.report_fixup =3D evision_report_fixup,
>  };

[Severity: Low]
Should evision_driver also provide a .reset_resume callback to preserve
hid-generic behavior for 320f:5016 devices?

On USB reset-resume, hid_reset_resume() calls hid_driver_reset_resume(),
which does not invoke hidinput_reset_resume() automatically when a driver
leaves .reset_resume unset.  Unlike hid_generic_reset_resume(), evision_dri=
ver
drops hidinput_reset_resume() after a USB port reset.

If any device sharing USB ID 320f:5016 exposes a HID_GD_RESOLUTION_MULTIPLI=
ER
feature report, skipping renegotiation leaves the device at default scroll
resolution while the host keeps its cached wheel_factor, resulting in slow
scrolling until reconnect.

Adding a .reset_resume callback that calls hidinput_reset_resume() when
hdev->claimed & HID_CLAIMED_INPUT is set (matching hid_generic_reset_resume=
())
would keep parity with hid-generic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/AMBP191MB2886F30910=
526C2CF1B5C076CE22A@AMBP191MB2886.EURP191.PROD.OUTLOOK.COM?part=3D1
