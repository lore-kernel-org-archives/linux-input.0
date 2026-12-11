Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960074;
	b=ZA2K5srXCjZv5C3MVpsI+Ft/Cr96Ymbe/xAts5GXbGJ7HQeIx0gcNEe54Aeobbyxiizv
	 Fu7IOZxBQsMFKyGqm9pUdWXoTN+Me11oDoO6d/9FCSUlIP4Cl9+Zx89bgQ7odFQQt7+wx
	 TwH0GTqgYzQCaVVWl8/8hROhHalBkNJxwuZe7lRdHdz+Q0xiOf5viKM3JgtAUrl9Qlmir
	 YsJTEUcNYEPPEWmLqBGYcRr5uZ60rYOscEWOjk+dEfW6QHCxpGS3fXQgLS4/CAykpaTQz
	 pf2P2oxyOLvEmjzeTBYnbKlgCdoww+sFcdVQE16scio5J3HDv/T83q1NR54lNmiiLXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kXTGxrsUQk3TZnV+3LGaFC9nKt61srP2uy089oFLOVw=;
	b=hLZdEM3KHjn6cRyHzZgAk8HpzY98Iy6S/hx1D6IC14XjHPniP++W1uezll3KGjsIo2Np
	 zEAilDHXKfjtlZONk1VWlgSVtowmKTgT89l1dHOsXwjtJjlSTNVSigqK2dcXWJZDpHPN7
	 Y2VW2S/+HCMcm0Y5FxlXALLLeWWEVGT39OmlHmioLhkgBLVdyq6F1wxV8w0rfb33tg0Ru
	 prDntoaWjgDA60ByVjDXQFyO/cnIw6Fh4XcKDZZjcxcwZmxRTsn3FB4wI+RfhhRQUqTzz
	 t4LyvGsUojTnFkXEpvXakTM7Ze9/wxGip5bOWWrt9DoTHdroRl2bnf8/TRS2hSszXIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSr27bFe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD35606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSr27bFe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17C911F0092B;
	Fri, 11 Dec 2026 03:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796960074;
	bh=kXTGxrsUQk3TZnV+3LGaFC9nKt61srP2uy089oFLOVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kSr27bFeNOYXS/yRMVd3jx8/tOo/AgVP/r72zyHYt+gCnZTTa5bXWGSsnvZa/X4g+
	 hqFMREZKuV/jWEppk7rnABAfJFNylabcCBlZT9fIAF0umhffltNS7iB3g8hfbA19Ok
	 CsUPPWeZhCPBN7pLESMrTf0OEW/43hMJ2uKNrCkKLU+M/3HvcpsORlWevmnGinthmu
	 nO6226uy2DE2MTf5Ykep/xq2snxLraZr8YClu2FtupEJC8cCFudy9dCbdUq0Vj4e1h
	 wubCh2PeJ00yTMrIwLhY/EShgSqAzIew9ucAyY/M+LDbnelpK9hVhb1X8BbbRhGbgK
	 QeF297GtdHcjA==
Message-ID: <sashiko-outbox-262522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 36/44] HID: pidff: Refactor effect erase
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-37-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-37-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:34:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: pidff: u8 truncation of pidff->max_effects before
  clamping
--

commit 88f5331563efe610f9c5c819679d52ac431c8ff2
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Refactor effect erase

This commit refactors pidff_erase_pid() and pidff_erase_effect() to use the
report and effect-count helpers, and returns -EINVAL early when the device
holds no effects.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 2a47001b9f59e..b611e1be23ddd 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c

[ ... ]

> @@ -1093,10 +1095,7 @@ static int pidff_erase_effect(struct input_dev *de=
v, int effect_id)
>  	pidff_playback_pid(pidff, pid_id, 0, false);
>  	pidff_erase_pid(pidff, pid_id);
> =20
> -	if (pidff->effect_count > 0)
> -		pidff->effect_count--;
> -
> -	hid_dbg(pidff->hid, "current effect count: %d", pidff->effect_count);
> +	pidff_dec_effect_cnt(pidff);
>  	return 0;
>  }

[Severity: Medium]
Can pidff->max_effects truncate before clamping in
hid_pidff_init_with_quirks()?

Commit "HID: pidff: Keep track of device's max effects" changed max_effects
from a local int to a u8 field in struct pidff_device, which
pidff_dec_effect_cnt() now also reads via pidff_change_effect_cnt():

drivers/hid/usbhid/hid-pidff.c:hid_pidff_init_with_quirks() {
    ...
	pidff->max_effects =3D
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_maximum -
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum +
	    1;

	pidff->max_effects =3D umin(pidff->max_effects, PID_EFFECTS_MAX);
    ...
}

If a device declares a 0..255 Effect Block Index logical range, the span
of 256 truncates to 0 in the u8 field before umin() runs, so
input_ff_create() fails probe with -EINVAL.

A malformed descriptor with logical_maximum < logical_minimum also wraps
to a positive u8 instead of being rejected by input_ff_create().

Computing the range in an int or unsigned int temporary and clamping before
storing into pidff->max_effects would avoid this truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D36
