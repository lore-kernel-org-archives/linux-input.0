Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100308;
	b=plPEbM/05fR+c3WkqxzIrLKh5he+CATS9SIwEtz5mFmrRJ7hCdxTcoZ432XaESDhmBhA
	 TUUIanpwFwgxVSQkZmVhArevHAMJheJTXFEyyajO4LJEPXKj7f8moYu4yXQfUVGbN4q+V
	 6ZrLb3weKid3NEHtgQLwxgP6XV4yCDZz7L4JqQD77DCJBOuMXUe0SvCC0Ts+qCbDQiG6i
	 a4ajcwgP70SmANMBnzvMnET+/2F4lJokEqgZmnfLCCltoU1pFlZ1rUfJWqNlCR1dgTeGR
	 VGLuWcSqbNv/RMsOhMlxrSIqmND5d6XU9gwrAuNpN2amqXNt5nwv3VuQ/khuYVRldoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=31zp1ym4qhyjjdKPPnKSehwlJGxh5HkCy+KSaHPaEWI=;
	b=NVc72tvbSjfJJLF34lmbLHxMI7Q9qsy5cWSwGh6z36i3EPreZ4+aJJyBMi2FpqiQwnbc
	 Qm+YHbcqRIn1NtFF2c83fpS5AGTPop4RM5qvl9R/QteQyhzDmv9UImr+fnKwjjEeZRE2j
	 xXnwepfnS9W5I7nvQr5hM7KQNS5NM8POtMUBWhaEWigUr/jg5KF61bA8GvjI9oM9VqyPu
	 qMZOjh18j1EzRkaAlg2Txx4AAoY8fisHkqVhctFIrOEzMgtvJnEKHg2tkAGeJ/5yGxLaN
	 0IwD3FR3swB509NNb6z7HwzxarAfYiNMGKQNY3Hv5rWCgR+iPtrDkUHH0uPHt8wJpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LmDd8W/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DFA606A31A;
	Sat, 12 Dec 2026 18:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmDd8W/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1040E1F01562;
	Sat, 12 Dec 2026 18:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100308;
	bh=31zp1ym4qhyjjdKPPnKSehwlJGxh5HkCy+KSaHPaEWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LmDd8W/rgDCT505eXrkhr0CKbQY+FTUTqg0ynzGCWCeouengt9TWJTlJtHJMBf4hX
	 BSRdyLbzrmRwzWwdezkR4pwY0VEj1i/F7iI6k2y3+3XPnDQuGY26iDO70yGwbBGJwf
	 mqQLmIdfNTZeQtKoHkX0a0SOu/PGXNj7tjHYGzheYe2dVd5ShuJ5Tfk9hDHRR8mmE3
	 LBOmqcKKrsMMD3iwYUNlngf++RVuCCszm0hYPtK0pFoGC3/VZQDRHU45b/mNQaNQqR
	 C0OWESBEQr5uuClSmXzcCA2Z4Cr7s67oJTedAw8HaMrevRTZ3+OHZ0YaZvl7l3rjLu
	 eA8jjLpiIUBQg==
Message-ID: <sashiko-outbox-265893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] dt-bindings: input: touchscreen:
 samsung,s6sy761: Introduce reset and mode-switch GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Mattiolo" <marco.mattiolo@runbox.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212-crosshatch_touchscreen-v2-1-fddfb2c4ab62@runbox.com>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-1-fddfb2c4ab62@runbox.com>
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
Date: Sat, 12 Dec 2026 18:31:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: samsung,s6sy761: board I2C bus switch modeled in
  slave binding
- [Low] dt-bindings: samsung,s6sy761: mode-switch-gpios active state
  unspecified
--

commit cae7a129455a745c7e0ef8580e52f1d3c6e0cb8e
Author: Marco Mattiolo <marco.mattiolo@runbox.com>

dt-bindings: input: touchscreen: samsung,s6sy761: Introduce reset and mode-=
switch GPIOs

This commit adds optional reset-gpios and mode-switch-gpios properties to
the Samsung S6SY761 touchscreen controller devicetree binding.

> diff --git a/Documentation/devicetree/bindings/input/touchscreen/samsung,=
s6sy761.yaml b/Documentation/devicetree/bindings/input/touchscreen/samsung,=
s6sy761.yaml
> index 1ffd17af3c53f..0754195a1a7dd 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761=
.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761=
.yaml
> @@ -25,6 +25,15 @@ properties:
>    avdd-supply: true
>    vdd-supply: true
>=20
> +  reset-gpios:
> +    description: Reset GPIO (active-low)
> +    maxItems: 1
> +
> +  mode-switch-gpios:
> +    description:
> +      Switch between touchscreen SLPI and AP mode.
> +    maxItems: 1

[Severity: Medium]
As reported by Dmitry Torokhov on v1 [1], does mode-switch-gpios belong
in the Samsung S6SY761 touchscreen controller binding?

The GPIO controls an external board-level I2C bus switch between the AP
and SLPI rather than a pin on the touchscreen IC.  Adding it to slave
schemas duplicates permanent DT ABI for a board quirk across unrelated
touchscreen bindings such as st,stmfts.yaml and samsung,s6sy761.yaml.

Modeling this via pinctrl (as sdm670-google-common.dtsi does with
ts-switch-pins) or at the I2C bus level with i2c-mux-gpio.yaml would
avoid polluting touchscreen slave bindings.

[Severity: Low]
Does the mode-switch-gpios description specify which mode the asserted
state selects?

The description only says "Switch between touchscreen SLPI and AP mode.",
so it is ambiguous whether the logical active state selects AP mode or
SLPI mode.  Future DTS authors could invert GPIO_ACTIVE_HIGH and
GPIO_ACTIVE_LOW and route the touchscreen I2C bus to SLPI instead of AP.

In drivers/input/touchscreen/stmfts.c, stmfts5_setup_input() requests
mode-switch with GPIOD_OUT_HIGH to select AP mode, so the description
should state that asserting the GPIO selects AP mode.

[1] https://lore.kernel.org/r/axNsBVyU9JV0I6I3@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-crosshatch=
_touchscreen-v2-0-fddfb2c4ab62@runbox.com?part=3D1
