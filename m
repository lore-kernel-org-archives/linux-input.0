Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100254;
	b=VXI9DIDoCzZcPmuQPHASG/UrDCFy0ZIUWynnyj9QQ8YOjaD65ov6l0DpVNJlqzTnHGga
	 KSrVMiFhP/iGg9YrALCJIbw528oH2E+MIRuoPnt+31dDNpGw4JNCG4g01DPeKbk70GsuX
	 syroGnxYCx5RuHXMfgvGpBx56pwWv0sjlP2/Ku9SLRVFZVyrSkU5LOkDwQb+kp1Jz6Pq0
	 +MiTzRnlc5WMuHAXrzslJuYr1wchfNOVv+eRlCz6+3PYAeUtk1o/xs8KNII5TqfIJiJhc
	 KBPydp35WL1NIMR/nmbhwnNpmmnDQVw1P4LLE9xp1Lk0aR3No4nedI50ZYQGc7lrr7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Px7JQuL64wmInyq7QE2W5KDfOTX63SpoL2pU8WyrmAQ=;
	b=w1t1vP9KZqG2JsIptVojjg9V5Y0sSPCLBOy1oOKZaeXB24L5lp3nxbmhau6v6CZJbsGL
	 8/r35hUbatH642q0biJp5xJN0IalZiuUhY/G8cHUiV4D8JSOnmS6YzuD5PCzxWOenEfp7
	 lqATzp2NqMtlbJrajE4Io1rueTYsHkWTMWQi3sIJ6cwZ3XshJ7/2ldi3zi18AMlEl+VPR
	 0h6QlDvxTwyqg2Sc9L53Ds4IqHdKsKTkEQrbUGwZuaBtLwZXPrsMZWT7V1d/dS/qjNBJG
	 xfxcYy6Robj9EBwEVpjpqlBMTVyELGm9dov2DMDvJTJLxJNTU1p/2x2RS5r1GU55WTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTRId3Xk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4CD606A31D;
	Sat, 12 Dec 2026 18:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTRId3Xk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0B821F00936;
	Sat, 12 Dec 2026 18:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100253;
	bh=Px7JQuL64wmInyq7QE2W5KDfOTX63SpoL2pU8WyrmAQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QTRId3Xkx7LEUDAwpztvHgXAwnZWmwV1bPdCMClTxw6Bl2Ga3krwooRum3Hg9Y5UJ
	 THp5LXKW6rEoaJZWplUPpuNky+0y3qfI2HUczNMGoRubL0t3t0c/c2mYIFui5NWdDy
	 O1YPcnQx7Hl7IZXC1Zwl+tPVwf298uhyBYCr5+6RNUvxdd3pSkh+WgbSdirCFpKSE+
	 5/alw5cVIHAN0uifzeYtE6Ju9gm+/FTb+DROyHnJTLRpUovu6WDjZE0D4jp+3aMJue
	 RaRj2snvTiOxEhuy1wrk8h3LIq5vRwfok6aXVH7eGGZrs06wb1eJehMwEYYxRZFOFY
	 okPxk8AgvGgHw==
Message-ID: <sashiko-outbox-265889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] Input: s6sy761 - Add optional reset GPIO support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Mattiolo" <marco.mattiolo@runbox.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212-crosshatch_touchscreen-v2-2-fddfb2c4ab62@runbox.com>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-2-fddfb2c4ab62@runbox.com>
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
Date: Sat, 12 Dec 2026 18:30:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] input: s6sy761_power_on() omits reset re-assertion on error
  path
--

commit 6ba294b691e8565eefedf0066fbcbd3f4e5ad64c
Author: Marco Mattiolo <marco.mattiolo@runbox.com>

Input: s6sy761 - Add optional reset GPIO support

This commit adds support for an optional reset-gpios property in the
s6sy761 touchscreen driver, releasing reset after enabling the regulators
and re-asserting it before disabling them.

> diff --git a/drivers/input/touchscreen/s6sy761.c b/drivers/input/touchscr=
een/s6sy761.c
> index c6cc5cba577a1..5972a3194a7dc 100644
> --- a/drivers/input/touchscreen/s6sy761.c
> +++ b/drivers/input/touchscreen/s6sy761.c

[ ... ]

> @@ -301,6 +303,8 @@ static int s6sy761_power_on(struct s6sy761_data *sdat=
a)
>  	if (ret)
>  		return ret;
> =20
> +	/* release the optional reset line, then wait for the boot */
> +	gpiod_set_value_cansleep(sdata->reset_gpio, 0);
>  	msleep(140);
> =20
>  	/* double check whether the touch is functional */

[Severity: Medium]
Should the err_disable_regulators path in s6sy761_power_on() re-assert
sdata->reset_gpio before disabling the regulators?

If an I2C transfer or boot check fails after reset is released,
err_disable_regulators disables the supplies with the active-low reset
pin still deasserted, risking back-powering the unpowered controller.

Because sdata->powered_up remains false on this path, s6sy761_power_off()
also returns early during probe unwind or suspend, leaving reset
deasserted if resume retries later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-crosshatch=
_touchscreen-v2-0-fddfb2c4ab62@runbox.com?part=3D2
