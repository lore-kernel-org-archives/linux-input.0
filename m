Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750502;
	b=duslCaPCBSJuhCyhD7KijVvBPrrRxdr/EeNO2QCx4HFbxtuAIb5v2ci8tp48sRq5BWtq
	 J3dF228o+RjPks3hSoD0VNpFt7Q74RyMC33iS4efZxZGvAdSide8RG428Z+tQ0aPfdd2k
	 3n8NFHUJMhro11ey182luS/d7EfdnjHoumKWkClOcR2iSciyBvIkbxE1Ga4hpXdaSl4YG
	 GIMMyjraBeENEDBZbGHL+4XN0xo0WGYGN89WPjooN11RDIePI+xdEPvPay0gWLDtWHoFB
	 UO8rUvW+LmwwtiSUAV79oxPc+ok8B3XeiBbHuakBJhyqbSmQsH5S4AtB3DkSIxAXVxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TTkkt8nuQipi6mNj4tnuptBFBK+jhTO4bWYdRxswQ50=;
	b=xW/htUT2530chL+a9AmKXvL/Pj379C/2R2Q8h4gB8d70btriydkdh7agPQwPr9Z6W6hV
	 lg5VOShnj48AdCypwZcOW5BASc63Ha9Io7wvbUCmEXGNo3fWGHHkHjASDF4Qq+7+HQkBi
	 B4IvTX/WW26rV9jMMmDeEw8e8FlA9PHV8gmjZ7vpkIwSaWxUMFrZ3IFGBM6i/zhovKfGY
	 eiNuhofbEih2AOx2vr4AZeRyPLJUyEIdWZx0CyuryyccbFvcQlaRFxSvBHpHICi6ErjkO
	 oxDaz3Yits5JHeiGJgClp07CFQyJymi+TqpWs3TUHE3Ndc9nh8l0ZplKQlJsNRuN8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osI7k6Ww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3071F606A31A;
	Sun, 20 Dec 2026 07:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osI7k6Ww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6221F000D9;
	Sun, 20 Dec 2026 07:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750501;
	bh=TTkkt8nuQipi6mNj4tnuptBFBK+jhTO4bWYdRxswQ50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=osI7k6WwS6gZsBnez934QGXmU73UrARWrvt1sSJFLaKWuqh6SSbo0pyavUAALUZ1e
	 LmyXhFnj4o1LO7KGygMtPdjQA94UZoIm/rM47B8kiPUFA0adIU27Ffstc8OzKuhMzh
	 NR3/S6PUSEUp2wnhyBW081VVQpkM7fkqJCj+3uuqZAohqV47qeKf/BjVZq2Y4fo4dr
	 nAUgzsSoGNTHk7+IDhp3fuDdPVSk78GZR8xg+V53ejwxQKA9Cp5LKxgWrZCe/LQjJv
	 8g2PQzoyzZhBuHBDqc4F03E9UOJuEptsBTLyLkUdvgXcccF/X4vIPpNaKis0My0O17
	 xxskLQ+jU21cw==
Message-ID: <sashiko-outbox-280141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 07/13] dt-bindings: input: touchscreen: add SiRF
 AT550 touchscreen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuugo Yoneda" <yogo.0917.sabu@gmail.com>, devicetree@vger.kernel.org
Cc: linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261220-at550-rfc-v1-v4-7-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-7-15a6f2a10d4e@gmail.com>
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
Date: Sun, 20 Dec 2026 07:08:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: sirf,at550-ts: clocks and interrupts omitted from
  required
--

commit 7945bbafda46bd03a9c91be8ad0d4ff019930f29
Author: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

dt-bindings: input: touchscreen: add SiRF AT550 touchscreen

This commit adds the Devicetree binding schema for the SiRF AT550
resistive touchscreen controller and registers it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/input/touchscreen/sirf,at5=
50-ts.yaml b/Documentation/devicetree/bindings/input/touchscreen/sirf,at550=
-ts.yaml
> new file mode 100644
> index 0000000000000..6edb03afd99d6
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/touchscreen/sirf,at550-ts.y=
aml
> @@ -0,0 +1,40 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: sirf,at550-ts
> +  reg:
> +    maxItems: 1
> +  clocks:
> +    maxItems: 1
> +  interrupts:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    touchscreen@80120000 {
> +        compatible =3D "sirf,at550-ts";
> +        reg =3D <0x80120000 0x1000>;
> +        touchscreen-size-x =3D <4096>;
> +        touchscreen-size-y =3D <4096>;
> +    };

[Severity: Low]
Should clocks and interrupts be listed under required and shown in the
example?

This binding describes a fixed on-SoC MMIO block that declares both a
clock and an interrupt, like the sibling sirf,at550-timer.yaml binding.
Leaving them optional lets device trees omit them, which locks the DT ABI
so they cannot be made required later without breaking older DTBs.

Omitting clocks and interrupts from examples also leaves both properties
unvalidated by dt_binding_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-at550-rfc-=
v1-v4-0-15a6f2a10d4e@gmail.com?part=3D7
