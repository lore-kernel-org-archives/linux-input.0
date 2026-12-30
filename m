Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662310;
	b=GvqicL5o8vYXGLMY1Sj91LUmQP7kVMQdG5nnzoHPhx/dS68ZiRfe9TDt4riCRMSt3N0b
	 YTxX1wX3Cg8CW4V+h8eb0fXLakgBOAiQA0ju2YEuudsE0LFAjJJ6ds6hbWGsrV70PHbEe
	 2zlefePUhjT2QfWVreU523VCzfvr9fisFJru1aYduOGL/yzgYwsDzBhC9MWyVpKAD23Xc
	 Qi+l+r5MJjN+Tv1+/fK5Elm6R+1iT3YVDNXsXwn1DTjDTIA1djVRMMI+OZEFvejAqKKBL
	 gvqeZzRhLTBv+XXMWcvduSzOImxcgHJt3i7ZgnF8cVPOR5R0r3pYkEYgJR/uVQrbuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l+tz7eylRmHBt1AJVRiqVw1cdNeA0rzH+qN8iQvFTD8=;
	b=KoTh+gFih/FD1geoQLlmTgPnYynrAUh3xWlEXHXImr/axXYQcRysaMz+3iAsuU+7S1RO
	 eoOA6UsKQkMsBwYDkHdIifRtbzDoG+OHwYG8bup8FB102GzrCMEtR0fk1oP7mnqTPh7u7
	 M7HT0fM+simGuKFskPyUBmNotAcjZ8obI7/vSmlEwhIrFQAvKwqyz9InO9acOKyuizHlc
	 W/a11oWo1Dpu4BImrnytzyPtEt3xywKq6uHv7Ayv++zbCNZ8TV4LxFOe1n8gpcHxu1fs2
	 x4Iuq9VOx1huW3Mll9DWiVFJjPG12G4fSwPD9JnMp3tIOsZpbrrVDAEaZ/sCmn8RGwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdCPjQe7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4181606A31F;
	Wed, 30 Dec 2026 20:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdCPjQe7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4D81F000DA;
	Wed, 30 Dec 2026 20:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662310;
	bh=l+tz7eylRmHBt1AJVRiqVw1cdNeA0rzH+qN8iQvFTD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IdCPjQe75bSASTYkSrCLpxIqSew7Sma3HifBKTLsgKnXE3vQCbjkUqBUdZq7vfOx5
	 CYFKQ5qC25M3mug+58Z024wT3yP4GGG9XW33C0C4ZUDPhVjQ69GkTnwkm/IUzQcK6M
	 KCBsjob6TtG8fXHmvVANqXtu/Mw3VVD+Nvm0FIZsJ7PjizegcLrcJts4etqXKSoqOR
	 bxLWsR6OullCe9U+SRqM+VAAqzeIPnOcTHGXoXe2ucKHuwmI+p6MWEhrpS+mtRv4mK
	 sj1GhomXMnV7YeC48ezcn7fgvMb02rZk4CgiAVxrrmhjV0z4+1fvro3P35dUKTlty9
	 sqo+D2HVOziaA==
Message-ID: <sashiko-outbox-293292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harpreet Saini" <sainiharpreet29@yahoo.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261230-paj7620-v8-1-49d10781b37f@yahoo.com>
References: <20261230-paj7620-v8-0-49d10781b37f@yahoo.com>
 <20261230-paj7620-v8-1-49d10781b37f@yahoo.com>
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
Date: Wed, 30 Dec 2026 20:25:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: input: spurious spi-peripheral-props.yaml ref in
  I2C-only schema
- [Low] dt-bindings: input: property order and continuation alignment
  style violations
--

commit 3342531099109595afe833dd9ae9dd6b9e430701
Author: Harpreet Saini <sainiharpreet29@yahoo.com>

dt-bindings: input: Add PixArt PAJ7620 gesture sensor

This commit adds the Device Tree binding schema for the PixArt PAJ7620
I2C gesture sensor and registers the pixart vendor prefix.

> diff --git a/Documentation/devicetree/bindings/input/pixart,paj7620.yaml =
b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
> new file mode 100644
> index 0000000000000..ef7e150f66889
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
> @@ -0,0 +1,92 @@

[ ... ]

> +description:
> +  The PixArt PAJ7620 is a gesture recognition sensor with an integrated
> +  infrared LED and CMOS array. It communicates over an I2C interface and
> +  provides gesture data via a dedicated interrupt pin. When operating in
> +  I2C mode, the unused SPI pins can be repurposed as GPIOs.
> +
> +allOf:
> +  - $ref: input.yaml#
> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#

[Severity: Low]
Should the /schemas/spi/spi-peripheral-props.yaml# reference be dropped
here?

The description, vbus-supply, and example all describe an I2C-only
sensor whose unused SPI pins can be repurposed as GPIOs.  Including
spi-peripheral-props.yaml weakens unevaluatedProperties: false by
allowing SPI bus properties and SPI chip-select reg semantics here.

If SPI attachment is also intended, the I2C-only descriptions are
inconsistent, and nothing prevents combining SPI properties with
gpio-controller and #gpio-cells.

[ ... ]

> +  linux,keycodes:
> +    description:
> +      List of keycodes mapping to the 9 supported gestures.
> +    items:
> +      - description: Keycode for up gesture
> +      - description: Keycode for down gesture
> +      - description: Keycode for left gesture
> +      - description: Keycode for right gesture
> +      - description: Keycode for forward gesture
> +      - description: Keycode for backward gesture
> +      - description: Keycode for clockwise gesture
> +      - description: Keycode for counter-clockwise gesture
> +      - description: Keycode for wave gesture
> +
> +  gpio-controller: true
> +
> +  "#gpio-cells":
> +    const: 2

[ ... ]

> +            linux,keycodes =3D <KEY_UP KEY_DOWN KEY_LEFT KEY_RIGHT
> +                             KEY_ENTER KEY_BACK KEY_NEXT KEY_PREVIOUS
> +                             KEY_MENU>;
> +            gpio-controller;
> +            #gpio-cells =3D <2>;

[Severity: Low]
Should gpio-controller and #gpio-cells come before linux,keycodes in
both properties and examples?

DT coding style orders standard properties ahead of vendor-prefixed
properties, so scripts/dtc/dt-check-style --mode=3Dstrict flags
gpio-controller in the example as out of order.

The continuation lines of linux,keycodes in the example also align
under < instead of KEY_UP, which dt-check-style --mode=3Dstrict flags as
a continuation alignment violation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-paj7620-v8=
-0-49d10781b37f@yahoo.com?part=3D1
