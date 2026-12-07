Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652874;
	b=yOTUd8gDWB4VjA4ysOO11QTEwkbtemudE4rADskMA6RHY2OPF0Vl09lggQ6tOTEkrXpV
	 pi2kBIAQSEj0A7arHuTirmtdxNZefhmu40B0DnW/DkfzniugKs4SlohIiAuBLSL56UJSc
	 +uP28Y4E1T1SDuPDzyVL97CoMIA8asZTW8TOJ2sgeNLXV2OIpHuVSssNY1u2PJIIwpZZR
	 7h5Sd/YqiLVqxhRI1s3ouuObdx6HuarwRAigcQaGkVZVVESDrSjicNrHSAdmHO54sC6mA
	 PhYAgIGl0j9db5hUmAxTzIb6jtvnBrfkIzKr19tnmUVwZsZp0n+vx8nf6udUaPbE1Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Na9iYMzdZg9ljLm/3lx78/0kNKC+v/Wzgs+VDKX8Bxs=;
	b=PfG0jQXTgteC3ziFoQAOD2wSmbZ5NHSSCCFk0gaeRNRbpw3Q+RUTxV+h3hGVRLY0umwV
	 WWnzODvg6IbN9IAQZB9Oq97YkEdyIcZY2zYX28Gi/cjbHivszx0S7GzihFD+4TDO1UGEV
	 AZ3A3p1FVPBV4YkAsv9hUeng5unwoQRmyEXpnANUehnjBNrjPdeptLDEBrRDkYarKYvZR
	 D7lilxOSfEdxy1NbuTDtt9rsAZbOyZgON84Ly+k7hJKTUsuLd7UbXQJGiMpCJEABXujwz
	 Z+C+VttTYl1Rfo9OxEkX+w9fw9FzB45oqzy3E1H6Yb9j3rRJy+kv/gnHudIrN5Rjv8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl7fRmIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142F5606A31D;
	Mon,  7 Dec 2026 14:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl7fRmIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF151F0093B;
	Mon,  7 Dec 2026 14:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652873;
	bh=Na9iYMzdZg9ljLm/3lx78/0kNKC+v/Wzgs+VDKX8Bxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vl7fRmIeYQiACbto8yHsWol2M1eDfUzGsJcmij2wSbtuq0JOn9jpPrj8gWHDTGtwQ
	 PZrPRUKiA5jcrYQ1dra1b/mWznyV15h4XNb5bfz2vLShWvQQBF4LPG0vgyH5P4nkJQ
	 k+BNw+z6W4FfA6WzVRSECpqrLiFLwJ3DdrkDKvvZs+BfgjTC3GtN2/Sowi/t6yNZ6S
	 KsWqQ15cKmvhqET522F/iJHuA8Ajx7cLRHa+voVF/SRhFiNqbP3t0rDQYK5uCj/hv1
	 bAdtty+1aH3quoOjIXIl9howaHuJEJ34iV+oDE7z/gZGbrrxjJc1Ck0Qmn7jRdbtm5
	 3lA2RgL8EbFDA==
Message-ID: <sashiko-outbox-254216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/10] power: axp20x_battery: Add support for AXP192
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TW9sbsOhciBNw6F0w6k=?= <r4nd3l8888@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <20261207-axp192-v8-7-26fc6a4890b4@gmail.com>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
 <20261207-axp192-v8-7-26fc6a4890b4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:14:33 +0000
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
- [Low] power: supply: axp192_batt_ps_desc uses inconsistent sysfs name
  axp192-battery
--

commit 27ceb7ccb31b62d44fadad395caa0099ce18c631
Author: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>

power: axp20x_battery: Add support for AXP192

This commit adds battery charger support for the X-Powers AXP192 PMIC to
the axp20x_battery driver, using a dedicated property list without
capacity reporting and a constant charge current lookup table.

> diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply=
/axp20x_battery.c
> index c412d3a7c34d8..223ad8072579a 100644
> --- a/drivers/power/supply/axp20x_battery.c
> +++ b/drivers/power/supply/axp20x_battery.c
> @@ -972,6 +972,29 @@ static int axp717_battery_prop_writeable(struct powe=
r_supply *psy,

[ ... ]

> +static const struct power_supply_desc axp192_batt_ps_desc =3D {
> +	.name =3D "axp192-battery",
> +	.type =3D POWER_SUPPLY_TYPE_BATTERY,
> +	.properties =3D axp192_battery_props,
> +	.num_properties =3D ARRAY_SIZE(axp192_battery_props),
> +	.property_is_writeable =3D axp20x_battery_prop_writeable,
> +	.get_property =3D axp20x_battery_get_prop,
> +	.set_property =3D axp20x_battery_set_prop,
> +};
> +
>  static const struct power_supply_desc axp209_batt_ps_desc =3D {
>  	.name =3D "axp20x-battery",

[Severity: Low]
Should axp192_batt_ps_desc use "axp20x-battery" for .name instead of
"axp192-battery"?

Every other descriptor in this driver (axp209_batt_ps_desc and
axp717_batt_ps_desc) uses "axp20x-battery", and sibling AXP192 power
supplies keep the "axp20x-*" sysfs naming (axp20x-usb in
axp20x_usb_power.c and axp20x-ac in drivers/mfd/axp20x.c).

Using "axp192-battery" creates an inconsistent sysfs ABI name under
/sys/class/power_supply/.  It also prevents reusing axp209_batt_ps_desc
in commit "power: axp20x_battery: Estimate AXP192 capacity from the OCV
table", where .name becomes the only difference between the two.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-axp192-v8-=
0-26fc6a4890b4@gmail.com?part=3D7
