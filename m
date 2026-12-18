Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608025;
	b=UA4gfNxT4T5n7GiEGZrI/d5kWEj282gr6x4aUO2cGrEYvVYp+EX0N6HrHd3H+nF6aEux
	 jhtiMWD0Zyu39TrHe//F5ghZhPUDk3yc+Nmu/DSUyFliPqygPokDV6DrwnfhFJDFW/D0k
	 V+A/VUVkugHins/Eq8dJpyABrKqyx6ZsJH0Eyrdjkux9rvwkZg5APKVAh9tjLD22+ttO+
	 t8UmWx2HaNKD1bMRBcbAROS1VHM0AQY2YfNu7wo10zhStzocZOHRlL/PPBoPw+hzapJgS
	 4eiI+vVoHDxfxIosuWcOeW2W/pjIZGv8m1GhHr2KcP/mzTjJFNCVtEfKRb1icxWIJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nYY05+xpXNVrDkLG7qL6LjoOetVBNo9ryIBfgk65I4c=;
	b=4cBVgE2c6y7B+W6uUp+HDdSU+PIdL2UY50NXe7gcEt3vZuupsvLtcTNoMLF+XQGfmGyp
	 TkKKYJRW309W0psnGTP52om5uvVpFev4b7J6YJ06/PjQISy01QhWKUDYO8O8G71b0Skwd
	 AoQUO28kyTyEgymeomQp9QL3hHbRZ6N/Xyfi2esLhu+AjJn2jegNUNvG2pHrHe0Sk5G3P
	 vfeiW/Moc9AF1JUibmcpUDn9p8r9nYjER6T9CRlDPJWBagoYFpjz2SssXQmDvgYP+6WE6
	 jfR06K1vc+2OT9dOLe9S3Umt7UxGOD/K0hiJ+GMnYuLwgs04kufcZxmAkDXEs3Kv2uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA+WelBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F35B606A334;
	Fri, 18 Dec 2026 15:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA+WelBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12031F000DB;
	Fri, 18 Dec 2026 15:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608024;
	bh=nYY05+xpXNVrDkLG7qL6LjoOetVBNo9ryIBfgk65I4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YA+WelBkonwqAZPhnxmYcvE0R5AL0hU5FedpA+St3zbpboskrnpdjA7LDzONIePKl
	 zwOZtycAFohKfMxzDZLqcVVRNOCkD74Q+Bh2/4qQerIi7Rw6XzvtYNCtmK8xr1iejc
	 QfwHItRGkDwAy8ccAP2lpqCPQllcKvGtuGTWCJR8qvCuIJglOfVC2p5U/Gx71RRtk5
	 X5oTsLmDY/8gruClH0ASz//F9RGWUt52SnEB2Ni4zfKI1+SAzH9Yb1UnNGZsDoSzYg
	 gmREN/lfRdIM8sRhVW6AGT19pZumUvR78YUAdHKpuK1Z2CGjWUUH9vYGQscKVskMjg
	 qExLsuVwLfM/w==
Message-ID: <sashiko-outbox-278038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] Input: tm2-touchkey - add support for
 cypress,zeroflte-touchkey
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218-input-tm2-touchkey-zeroflte-v1-2-b3bba093bcc6@gmail.com>
References: <20261218-input-tm2-touchkey-zeroflte-v1-0-b3bba093bcc6@gmail.com>
 <20261218-input-tm2-touchkey-zeroflte-v1-2-b3bba093bcc6@gmail.com>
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
Date: Fri, 18 Dec 2026 15:33:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] input: tm2_touchkey_report_bitmask() decodes invalid 0b11 as
  key press
--

commit cd8b346feb717b6d8f4e5a4ccee7746fec54e4a9
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

Input: tm2-touchkey - add support for cypress,zeroflte-touchkey

This commit adds support for the cypress,zeroflte-touchkey controller varia=
nt
in the tm2-touchkey driver, including two-bit per-key bitmask event decodin=
g,
per-key pressed state tracking across suspend, and skipping LED registratio=
n.

> diff --git a/drivers/input/keyboard/tm2-touchkey.c b/drivers/input/keyboa=
rd/tm2-touchkey.c
> index 2f5ea04a46024..560dde42a9e5f 100644
> --- a/drivers/input/keyboard/tm2-touchkey.c
> +++ b/drivers/input/keyboard/tm2-touchkey.c
> @@ -32,6 +32,16 @@
>  #define TM2_TOUCHKEY_BIT_KEYCODE	GENMASK(2, 0)
>  #define TM2_TOUCHKEY_LED_VOLTAGE_MIN	2500000
>  #define TM2_TOUCHKEY_LED_VOLTAGE_MAX	3300000
> +#define TM2_TOUCHKEY_MAX_KEYS		4
> +
> +/*
> + * Zeroflte Cypress touchkey register 0x03 uses a 2-bit status field per=
 key:
> + *   0b00: no event
> + *   0b01: key pressed
> + *   0b10: key released
> + */
> +#define ZEROFLTE_TOUCHKEY_KEY_MASK	GENMASK(1, 0)
> +#define ZEROFLTE_TOUCHKEY_KEY_PRESS	BIT(0)

[ ... ]

> @@ -130,6 +149,31 @@ static void tm2_touchkey_power_disable(void *data)
>  			       touchkey->regulators);
>  }
> =20
> +static void tm2_touchkey_report_bitmask(struct tm2_touchkey_data *touchk=
ey,
> +					int data)
> +{
> +	unsigned int state;
> +	bool press;
> +	int i;
> +
> +	for (i =3D 0; i < touchkey->num_keycodes; i++) {
> +		state =3D (data >> (2 * i)) & ZEROFLTE_TOUCHKEY_KEY_MASK;
> +		if (!state)
> +			continue;
> +
> +		press =3D state & ZEROFLTE_TOUCHKEY_KEY_PRESS;
> +		if (press =3D=3D touchkey->pressed[i])
> +			continue;
> +
> +		touchkey->pressed[i] =3D press;
> +		input_event(touchkey->input_dev, EV_MSC, MSC_SCAN, i);
> +		input_report_key(touchkey->input_dev, touchkey->keycodes[i],
> +				 press);
> +	}
> +
> +	input_sync(touchkey->input_dev);
> +}

[Severity: Medium]
Can tm2_touchkey_report_bitmask() report a phantom key press when register
0x03 returns 0b11 for a key slot?

Only state =3D=3D 0b00 is skipped before testing ZEROFLTE_TOUCHKEY_KEY_PRES=
S, so
an invalid 0b11 field (such as a 0xff read during tm2_touchkey_resume() bef=
ore
power-up finishes) is decoded as a press, latching touchkey->pressed[i] unt=
il
a later 0b10 release or suspend.

Explicitly matching 0b01 for press and 0b10 for release, and ignoring or
warning on 0b11, would avoid fabricating stuck keys.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-input-tm2-=
touchkey-zeroflte-v1-0-b3bba093bcc6@gmail.com?part=3D2
