Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422803;
	b=SKIR34xQ1kYa6Q4+UbE7i2rdjTkcvsViwf0gNJIdJG/gRsHikTHZGkuueWftYeQTdo/S
	 nUwSqFINimiCoLV0JqgNP0xMdVa18J3+Xcer6xz0eNTHM+BdpwUQXsoUn8BlPtun01F90
	 BoCPhpnjDcv7wfrJNMekxbaNAatrTsh8nbAE+67AdblBgHkxx7WXgZSEduWiK8IFoStUR
	 Csp7PMA4XkV4sO5ZJPjNKdVHTXtTp9SOX9gDkARNtqSNKhVIK/C4gXDjViNQEYz2QHCLx
	 /re3B9QZoyyXzLNfxHiokc9EyNMvn9mng1iJvzORPE4LrwL2p2Knccn1ZPzq3R0anoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OuH6l+EVfvLOapCPoNqnruDae1qQdEIKepIHNOlGV8k=;
	b=IhU0/Dao5etVtLoBpBPDiT2qaRHdzJag/mr7JW2AwqLWM2bYdiscY7pYLVVNmtOuZXOU
	 7MW3FYh6Kp5T35sFFkUjCp2I0huImC9vpqwS5/7w3cjAyzdrIvrwEcQI0JVmmZLALM6ge
	 1PQwoEBVwQBu+PzgzO10uA91y5Tm7aLyGk1Pog495YVPKZTV2F0pxXAZEnUlKaDu0zA6g
	 oN9MRqjmfEi/5UsCyu2fFajTwMGIl4kefUPC7VQoM9ynIvAmMN5ES30irQRmP+PC38i6n
	 2Lot91u4xft1k+DOUKKxWuArabRo+enqcfRu4oMzP0OCp3Dav/oyND/Mo+pB/GFkVtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN6Fqg3R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0055606A322;
	Fri,  4 Dec 2026 22:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN6Fqg3R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72B921F0093B;
	Fri,  4 Dec 2026 22:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422803;
	bh=OuH6l+EVfvLOapCPoNqnruDae1qQdEIKepIHNOlGV8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PN6Fqg3R0jtF5p3cSfgFGPXqsRgRLXL25ENQSPiqCEchiWWl2uGnb5eUol9UW7Knh
	 72rd22Amv7QI6C+AgFpaBbXKlgSe7KZ/tdlufikbsFThFsP+3/eHTEF8qlIWlCsnte
	 jTDly9+xf5FBDrfMcx/dYAhhMZq4KCuNI1QW/Czm6lSZAuT7qfog+XNb2j+F3D5wBQ
	 RnKFn6B2JxYmd9fcvkIPtwoxLWZ63RyNFgIjdF4LbjEC5UXDwzI9DGtEvzSsBytcAZ
	 23/mlc1nRMBnrsdVsgiAp3/FXqHm67CyFejE2xw+o4OCp+IH655OC90Gu65HN6WwsO
	 PzFsTXDzqyBJw==
Message-ID: <sashiko-outbox-250746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: input: touchscreen: samsung,s6sy761:
 Introduce reset and mode-switch GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Mattiolo" <marco.mattiolo@runbox.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>
References: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
 <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:20:03 +0000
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
- [Medium] dt-bindings: samsung,s6sy761: board I2C bus switch modeled in
  slave binding
--

commit e01649d8dd942787fd1b897cbaadc40016274910
Author: Marco Mattiolo <marco.mattiolo@runbox.com>

dt-bindings: input: touchscreen: samsung,s6sy761: Introduce reset and mode-=
switch GPIOs

This commit adds optional reset-gpios and mode-switch-gpios properties to
the Samsung S6SY761 touchscreen Devicetree binding.

> diff --git a/Documentation/devicetree/bindings/input/touchscreen/samsung,=
s6sy761.yaml b/Documentation/devicetree/bindings/input/touchscreen/samsung,=
s6sy761.yaml
> index 1ffd17af3c53f..6f9af51d8461b 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761=
.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761=
.yaml
> @@ -25,6 +25,16 @@ properties:
>    avdd-supply: true
>    vdd-supply: true
> =20
> +  reset-gpios:
> +    description: Reset GPIO (active-low)
> +    maxItems: 1
> +
> +  mode-switch-gpios:
> +    description:
> +      Selects the I2C bus master on boards that share the touch bus betw=
een
> +      the AP and the SLPI sensor DSP. Asserted gives the bus to the AP.
> +    maxItems: 1

[Severity: Medium]
Should mode-switch-gpios be part of the Samsung S6SY761 client binding?  An
I2C slave touchscreen controller does not have a pin that selects its own
external bus master; physically this GPIO drives a board-level switch
between the AP and SLPI I2C controllers.

Adding it here creates permanent DT ABI for external board hardware and
forces every touchscreen binding behind this switch to duplicate a non-chip
pin (as in st,stmfts.yaml for Pixel 3), while hiding bus topology, settle
timing, and SLPI arbitration from the I2C core.

Could this bus switch be modeled at the I2C bus or board level instead, for
example via i2c-mux-gpio.yaml, i2c-arb-gpio-challenge.yaml, or a gpio-hog
if Linux statically owns the bus?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-crosshatch=
_touchscreen-v1-0-9f76ff10eab1@runbox.com?part=3D1
