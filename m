Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958529;
	b=LU8Huz3n1XxNTAh0IMGX0N4W+V6/gWgPVRszQbd4wQ+FW83OguYCU95FPPYxTzHWYccl
	 3fAOo9xcAtE+ZXXFijSadC/ypMMTKUXzKUePg36SMfAcrd9c3X2f21W0U/IAFKU79B/ke
	 6F+HbJTsDl50bvu13sr4e6OV4Yuxf+WLWCabcnN7UM//T+HjeRf2wDGaKai5la/NNLoAA
	 7UbbfZybgH0uZJvCtpjTEkI+gAkTKEd8AzO1Z70CyvjDWr3zbPQTtPzlhg6wM0EvRAw8v
	 xAtLk5lxJCmFO5BDLhHpijJB/Bs69MQCwqlLxeBat0PVVIjgSKYow62eSRneibSmLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lquUAcgFRsvx9Z7zjINsNt+HjN6LMJHTdaZTN7FmNGo=;
	b=lJ2effTnN57VrX61qzAnO3nNpCKxVaeFN1L3rQBH9VNYw5buaZdYUHvHZcpyf0dbrIhS
	 RdrENBCyUsKufPyb79tNKs9ouHNchhjxMUObwIadhEK/JXadqk7+E7Kve0cR7t5/8FbY4
	 x1UXQiEPitWXPRtrkFEy0f0R8oH58+DFkQDlZkBF+RDp9kBL6ygZVl4vwXD3o2WEgmOOq
	 8VsM5HjxyMwHu95CIRoePFuQdCIVs9XVgiKtEoYfAIOnRF9hh9c6V1WTCTvrJGM6T7b1a
	 l47UmJlZP6WY/dYz4rElHwXEXBlJr7OSaQ+8dq67TcSqh6HB/rBdah+PL00plyZQRpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efNUxEIW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D366F606A695
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efNUxEIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53E181F00A11;
	Fri, 11 Dec 2026 03:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958529;
	bh=lquUAcgFRsvx9Z7zjINsNt+HjN6LMJHTdaZTN7FmNGo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=efNUxEIWaxPsJrx38WWd3kaHpdyOBIsGKhRRW/fWMRv9b/QNCpbX+2CsacsV/KZQ0
	 E6cIYymcJs/8IYWySfQaZeFUJom5wip1R4N6eJz7lSL1O0suQWXqcdy7jr+k6VX+zy
	 b6MmeQNq5IdV86lKTmeYxI+vpzN1/U+eGbrIRWpuYbfOSlZbSA7UkMa2b2brexWk/R
	 nqVP/PR7EZxU7Mrdq5TdvC1wVSclEIE3oOTS+mg5fY6eNVV+sSVghNCmwRX5bntrQR
	 0pVIWRQKLHzKPIXkkPlqKkhsl/HA4DgYn8RXtXL8jUensyOamozyJDaDlLh+Lf6Lam
	 uADR6hvw6YotQ==
Message-ID: <sashiko-outbox-262419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/44] HID: pidff: List all missing required reports
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-13-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-13-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:08:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: pidff: hid_err() in pidff_reports_ok() floods logs on
  non-PID USB devices
- [Low] HID: pidff: pidff_reports_ok() logs array index instead of
  pidff_reports[i]
--

commit 265e2a68965147d647275b7ae3992f7ad0a858fe
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: List all missing required reports

This commit updates pidff_reports_ok() to check all required PID reports
instead of stopping at the first missing one, formats the missing report in
hexadecimal, and upgrades the missing-report messages in pidff_reports_ok()
and hid_pidff_init_with_quirks() from hid_dbg() to hid_err().

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index fd0675d58acf0..f3e65b865c55f 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -1192,14 +1192,16 @@ static void pidff_find_reports(struct hid_device =
*hid, int report_type,
>   */
>  static bool pidff_reports_ok(struct pidff_device *pidff)
>  {
> +	bool ret =3D true;
> +
>  	for (int i =3D 0; i < PID_REQUIRED_REPORTS; i++) {
>  		if (!pidff->reports[i]) {
> -			hid_dbg(pidff->hid, "%d missing\n", i);
> -			return false;
> +			hid_err(pidff->hid, "report 0x%02x missing\n", i);
> +			ret =3D false;
>  		}
>  	}
> =20
> -	return true;
> +	return ret;
>  }

[Severity: Low]
Should this log pidff_reports[i] instead of the array index i?

Indices 0 through PID_REQUIRED_REPORTS - 1 are driver-internal indices into
pidff->reports[], whereas the HID PID usage codes are in pidff_reports[i]
(as logged by pidff_find_reports() above).  Printing i in hex logs wrong
usage codes that do not match PID documentation or descriptor parsers.

[ ... ]

> @@ -1561,7 +1563,7 @@ int hid_pidff_init_with_quirks(struct hid_device *h=
id, u32 initial_quirks)
>  	pidff_find_reports(hid, HID_FEATURE_REPORT, pidff);
> =20
>  	if (!pidff_reports_ok(pidff)) {
> -		hid_dbg(hid, "reports not ok, aborting\n");
> +		hid_err(hid, "reports not ok, aborting\n");
>  		error =3D -ENODEV;
>  		goto fail;
>  	}

[Severity: Medium]
Will upgrading these messages to hid_err() flood dmesg on non-PID USB HID
devices?

With CONFIG_HID_PID enabled, usbhid_probe() sets hid->ff_init =3D
hid_pidff_init for every USB HID device, and hidinput_connect() calls it
speculatively for devices started with HID_CONNECT_DEFAULT (including
hid-generic on standard USB keyboards).

The only early filter in hid_pidff_init_with_quirks() checks for an output
report, which USB keyboards have for LEDs.  Each non-PID device with an
output report will now emit 9 error lines on boot or hotplug unless these
stay at hid_dbg() or the driver first checks for HID_UP_PID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D12
