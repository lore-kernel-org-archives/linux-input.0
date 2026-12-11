Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959966;
	b=y+qNnL4RzdiSQOCajt0djAHXVrrGFvHiRFrtGvP2qlz8nXizSNxMjzm7nH0Xg4ON2onL
	 cGA9YvFyE7JLGFSrF2UJLIXF0gSqMlfPM/7cgq8APY/OxsT+IHy9x3F2vn+MFZ+eC3r9W
	 2Lg9VUqn+ejB4I3lP0arZIbWp03NwuoVeqWuAcKSTpGbK8WlpLp/WcvLoanWdZtw4+rh4
	 padWCHd1yC58HGvcOPaQA7TwzQBLmx6n5KTCBpB/UjKAfi/OPDkJOb/kaO2wjsb2yN9+k
	 v6GKo4tUeKJ+x+sqRfJUFIw48rSd2ALYsZZgDSyKpKZ/wREXcAw7ugkLIusCgdKjkSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bO9JsOh9F6ywnTgElPWm82Fd4vAGvMmg8taDhuQBZfo=;
	b=BS2LVvPtcJ4ywe/rS2qpeszGUi6kxNq1o0Uy96vt82z/FVDf1auJ9IgrcFmemUWirPUu
	 Po9L93CfwkxETCkuC3SMQ2UEadoselEzNcQgt38FVuKyAlLGtbmGS/oIXE5gRH0WqQgXZ
	 1pVZSfAELotovTezqhXEJSkxzk93jw4NBl5xynvSZrfPsJyvHHRzurQOztRWNAtZUguYs
	 4YRZdeQW7fmc6ecO3USNbsggLjivIZji7/i/pJc4NbZFBYwIj+lNLmeZrZez6jsIZB5h4
	 k+NNc9V0kXpuSs1BCsVEriHbovHLGPp2TV7wDvPvUjBRppmkNHigVX8kujPJM/S4XwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5R4LvNx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4187606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5R4LvNx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9785A1F0092B;
	Fri, 11 Dec 2026 03:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959965;
	bh=bO9JsOh9F6ywnTgElPWm82Fd4vAGvMmg8taDhuQBZfo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W5R4LvNxyWPY3UZ0IS7N8gC0IBxWU4qsaM9iPNXbOH7LyMORr1PM/hEkWEK7tNr5M
	 2duYiRnwhGEe9M3vpCbbAWyDwU/jqffJEuHeok7I2eq+DmW8NWNslRjqlBXkbj8tOK
	 18C/K2QFVDDH+QsmehGIsChoiIAcnc2pQTGiP1/OrZqTRKBsCsMWy+lM3BdPXXHncH
	 wES9Y7P0l4g0Cc2g2sdSOAHTm9+7DqGEmsMab8PwMgGc1KaC0eSBVjapXp7dXq6wuy
	 VpRd7RWNhOsfzE+eMlw6Q+g0+Y6ttFNW7kTL9dKulNrRlrGn2rrLNltLKrj5mFpn3e
	 ESSRcQ6u81X1g==
Message-ID: <sashiko-outbox-262521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 40/44] HID: pidff: Refactor driver init
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-41-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-41-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:32:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] HID: pidff: wrong fallback in pidff_get_safe() rejects optional
  pool usage
- [Medium] HID: pidff: u8 truncation of max_effects before clamping in
  init
- [Medium] HID: pidff: pidff_fetch_pool() skips PID_POOL fetch if
  optional field absent
--

commit 623a409348ec65020759291a25fef81511dacd8c
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Refactor driver init

This commit refactors hid_pidff_init_with_quirks() to use
pidff_reset_effect_cnt() and pidff_get_safe(), and unconditionally logs
max_effects, max simultaneous effects, and device memory size.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 7e6c01e0a1f80..491dba00e1623 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c

[ ... ]

> @@ -1782,19 +1782,15 @@ int hid_pidff_init_with_quirks(struct hid_device =
*hid, u32 initial_quirks)
> =20
>  	pidff->max_effects =3D umin(pidff->max_effects, PID_EFFECTS_MAX);

[Severity: Medium]
Can pidff->max_effects truncate to 0 before umin() clamps it?

Commit "HID: pidff: Keep track of device's max effects" changed
pidff->max_effects to u8 and assigns logical_maximum - logical_minimum + 1
to it before this umin().  A 0..255 Effect Block Index range (count 256)
truncates to 0, causing input_ff_create() to fail probe with -EINVAL.

Counts in 257..319 also truncate below PID_EFFECTS_MAX, and inverted ranges
(logical_maximum < logical_minimum) wrap into positive values instead of
failing.  Computing and validating the range in a wider type before clamping
to PID_EFFECTS_MAX would avoid the truncation.

> =20
> -	if (pidff->pool[PID_SIMULTANEOUS_MAX].value)
> -		hid_dbg(hid, "max simultaneous effects is %d\n",
> -			pidff->pool[PID_SIMULTANEOUS_MAX].value[0]);
> +	hid_dbg(hid, "max effects is %d\n", pidff->max_effects);
> +	hid_dbg(hid, "max simultaneous effects is %d\n",
> +		pidff_get_safe(&pidff->pool[PID_SIMULTANEOUS_MAX], -1));
> +	hid_dbg(hid, "device memory size is %d bytes\n",
> +		pidff_get_safe(&pidff->pool[PID_RAM_POOL_SIZE], -1));
> =20
> -	if (pidff->pool[PID_RAM_POOL_SIZE].value)
> -		hid_dbg(hid, "device memory size is %d bytes\n",
> -			pidff->pool[PID_RAM_POOL_SIZE].value[0]);

[Severity: Medium]
Are PID_RAM_POOL_SIZE and PID_DEVICE_MANAGED_POOL ever fetched from hardware
when a device omits PID_SIMULTANEOUS_MAX?

Commit "HID: pidff: Refactor fetch_pool" moved the check on
pidff->pool[PID_SIMULTANEOUS_MAX] in pidff_fetch_pool() ahead of the
pidff_hw_get(pidff, PID_POOL, true) loop.

Because PID_POOL usages are optional, a device that omits
PID_SIMULTANEOUS_MAX never has its PID_POOL report fetched, leaving
PID_RAM_POOL_SIZE and PID_DEVICE_MANAGED_POOL at 0 and causing probe to fail
with -EPERM.

> =20
> -	if (pidff->pool[PID_DEVICE_MANAGED_POOL].value &&
> -	    pidff->pool[PID_DEVICE_MANAGED_POOL].value[0] =3D=3D 0) {
> +	if (!pidff_get_safe(&pidff->pool[PID_DEVICE_MANAGED_POOL], 0)) {
>  		error =3D -EPERM;
> -		hid_notice(hid,
> -			   "device does not support device managed pool\n");
> +		hid_notice(hid, "device does not support device managed pool\n");
>  		goto fail;
>  	}

[Severity: High]
Does passing 0 as the fallback here reject devices that omit the optional
PID_DEVICE_MANAGED_POOL usage?

Previously, probe only failed with -EPERM when PID_DEVICE_MANAGED_POOL was
present and explicitly reported 0.  With a fallback of 0, a missing usage
causes pidff_get_safe() to return 0 and abort probe with -EPERM; passing a
non-zero fallback such as 1 would preserve the previous behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D40
