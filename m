Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651262;
	b=eePI1SSoJXfv30ETZUrWarU65NEZwgEezNts3CCMNyV/eEqlqQLzuoRtD+IL8lIuQnds
	 O2w6BOfvHJ6eyrAsmKc+3jLEX/d6ys02dPE13HcR7vPu/QvHQgmuz6lIj8rneVSB4nTwX
	 uhO++PA5tb4TSG0ZbbsPRquY8w7OaiCsqMIDPmceupnZcjQRyfcHDuatiGxnFVWKwTd3g
	 QJ81cNJt/yc9+qqEGnnsX9LFko7zR2BBjPzFSs/ebHbaYkWhTCoInUwIvLimciGH9M2bq
	 TRmcwQfw+jJCoW10DNg1P98VLcB2rH+XrN9+hWu4Ijq5HdKYtNOgRkcCjh/YFhHuYJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lI0W+K9OQbC8uqglFYMORIMO+4YE8X2YpeTcvpvzOJ0=;
	b=U0h6wwXsoH84J8udgdsQRcOXdYp1XrharP7CcZvzihThFYjKDB4rcAi/ZgLGXBQhPNya
	 Rh1b2cZRCTlAvGAkjnty9DRDqb4BYXJ+NRVar6bH0Jb7GPSLyGHrwpmCt1QD5I2DINoUP
	 UbLHhapxXo7oGSUJcFkgab+w0n41oG3INYA2Z40oa4JkN8Wig3OSSH2NXoP1Mzc1STIAA
	 C79opLJojXWNhryU7J6Ayqz9baiwLZXWENuvo1HO7ipivoeN4D/AGRHgfRVJ9Bd+z+8UZ
	 ei8zStZ0hjrH/pvgUe5zdkeKYc9+REjN0HFmBSpj2W0A094mxxY1qq/mwvxEaN5sTfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWmKMrCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E555606A31D;
	Mon,  7 Dec 2026 13:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWmKMrCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11931F00A07;
	Mon,  7 Dec 2026 13:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651262;
	bh=lI0W+K9OQbC8uqglFYMORIMO+4YE8X2YpeTcvpvzOJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mWmKMrCLCR4NsLQ9GV9azDM8+OXDDdn5RBjmYBLEJfrMzDmdep9i8I1mpP4NlzQ1n
	 G7HEr54qyaGcDO1BJaEj4/RE6ZfiKmwvZb/BRPebtl6BUdiWdFiNbsSObMmKbyAqWX
	 Oy7OYEaH0a1ass3y+R2PxRnPer35+pC23NAAgHhdVMetZTjXjb3LhJZ2VuBu2g+r3N
	 HOGCDnhfX84varR1ROOc4XbJBuj7HfT83AoCjEXz9Ik0iAS7OgkLU3XLHXBTFwXTlT
	 1H2xJoa8fd0gp5a2JpIKJNqGWiFPaj24B3nfV/CwIgK6a/O29W3DqL00oekU2oXSo6
	 3R8Nofxn82rCg==
Message-ID: <sashiko-outbox-254170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/10] power: axp20x_battery: Add constant charge
 current table
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TW9sbsOhciBNw6F0w6k=?= <r4nd3l8888@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <20261207-axp192-v8-5-26fc6a4890b4@gmail.com>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
 <20261207-axp192-v8-5-26fc6a4890b4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:47:41 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] power: axp20x_get_constant_charge_current() indexes ccc_table
  with racy *val
--

commit 8d1f181beffd87a0a1fb2053725f81d1d0c13b64
Author: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>

power: axp20x_battery: Add constant charge current table

This commit adds an optional lookup table (ccc_table) to struct axp_data for
variants whose constant charge current cannot be represented as a linear
range.  It also replaces the hard-coded 300 mA fallback minimum with the
first table entry or ccc_offset.

> diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply=
/axp20x_battery.c
> index 4af1a209c9cf3..a954fe9062393 100644
> --- a/drivers/power/supply/axp20x_battery.c
> +++ b/drivers/power/supply/axp20x_battery.c

[ ... ]

> @@ -253,7 +261,10 @@ static int axp20x_get_constant_charge_current(struct=
 axp20x_batt_ps *axp,
> =20
>  	*val &=3D AXP20X_CHRG_CTRL1_TGT_CURR;
> =20
> -	*val =3D *val * axp->data->ccc_scale + axp->data->ccc_offset;
> +	if (axp->data->ccc_table)
> +		*val =3D axp->data->ccc_table[*val];
> +	else
> +		*val =3D *val * axp->data->ccc_scale + axp->data->ccc_offset;
> =20
>  	return 0;
>  }

[Severity: Low]
Can indexing axp->data->ccc_table with *val read out of bounds if *val is
modified concurrently during probe?

axp20x_power_probe() registers the power supply before calling
axp20x_get_constant_charge_current() with &axp20x_batt->max_ccc.  Since
constant_charge_current_max is writable from sysfs once registered, a
concurrent write can race with the in-place update of *val:

CPU0                              CPU1
axp20x_power_probe()
  devm_power_supply_register()
  ...
  axp20x_get_constant_charge_current(..., &max_ccc)
    *val &=3D AXP20X_CHRG_CTRL1_TGT_CURR
                                  axp20x_battery_set_prop()
                                    axp20x_set_max_constant_charge_current()
                                      axp->max_ccc =3D charge_current
    *val =3D ccc_table[*val]
      <-- out-of-bounds read if *val is reloaded

If the compiler reloads *val from memory after CPU1 writes a microamp value
to axp->max_ccc, indexing the 16-element ccc_table reads past the end of the
table.  Reading the register into a local variable before storing the
converted microamp value into *val avoids the racy table index.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-axp192-v8-=
0-26fc6a4890b4@gmail.com?part=3D5
