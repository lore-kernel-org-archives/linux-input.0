Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409155;
	b=IaympD2qDmHGMb3QhbhNFo3Zn7Zaez0DdxpkbQNf8iKLG81zOcqVllQ2sg2HVB1vG9qE
	 zkQ2IyOOO3gGVUzPmd+3vf104MlAr99M8m672UJjWcZuVfSnbjO132IHvaVidg0CgLs6/
	 v0xbAAWTco9okw8krWdEJxjvXQH8fo4qsdUvH9xt6bmNv+ZCxjTgUFoPlNHaeHdabadfK
	 ly9qHW4gv4LKEHLginFbSKKiuJVvPEBrWU1CsGeEB1tXIiecGkCX6RPb6RaFigK3HSOMQ
	 JBOvx18ajtXBUn/yaDHdYxeDGKph7ds5sKip24f0s1rtlauvXinv2B9RVUNXWjzk4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FIOAY73xjGiUSg4z2bVTus8migaZl7VxUJmZrfZ5jGQ=;
	b=wxicmF8kWZsazz/Rdcl/jZX5DoE5Xgtazg7kSLZ0c5iQZWRs477Cm43jr5TyFOlnLAQR
	 fBrmxkIDbUMMywo4drkGe461QhnrHLjgGpBHf/a+xAl+KNVeMNerPMMj4MNyB09UKOnHt
	 GcQd0PK8CTrjDQligwwLQqtOI5bzQSZk8amoN29ypJHB6OFl3ht3bJ1z0Zhk0AHlLBHhU
	 1YA5TKS7jlcIC3voOhlRXdA9f+z4LPobfXnpQv8FRQOFI3mNmzP/hyL4rWUB/gQJsgvsy
	 N0ERp8JyW2XiIrSuvPOOHV9NQTSpuzVIAG7EAHO7vX1Ze/Zv1kyG4sU12J9w7J291ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adLMVESd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9431C606A320;
	Wed, 16 Dec 2026 08:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adLMVESd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107711F01566;
	Wed, 16 Dec 2026 08:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409155;
	bh=FIOAY73xjGiUSg4z2bVTus8migaZl7VxUJmZrfZ5jGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=adLMVESdUyEcVqTFepZmQi9M8TeJd+l0l8Du95WrGcZ/3gwsx5Tc6We9/9sJZuNLK
	 o7hLuaN1TsqqSqzqEbx0pwRxyFapVDUD4ZpcTYh5jPLccfeauFVe7H0zVXm/360Qx8
	 L0WdiENp/XR1jDf1kkFqm0dbwUMVj/pMMJ+P4ZeRrpeDpkpFhXEtgjhWChcjCPmqCf
	 Y6YZpFagLuHQTAnxSvTnPly/ZoRGnVO5QoaSQWhPQ85fndCndVecKS1u3lRnlaFfPI
	 SB5FrpWShpT8hOdzTDLdk9kumZl4E07enThHq+PiwuV1knvNY6/OJsDfiLvpRM0Ubl
	 bI5uSz+3hyjZg==
Message-ID: <sashiko-outbox-272476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/6] dt-bindings: input: add Jadard JD9365TX
 touchscreen
Reply-To: sashiko-reviews@lists.linux.dev
To: Hefei <3066883572@qq.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-input@vger.kernel.org, linux-leds@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <tencent_ACE97E33118E3DF1FD72A20A8CEF7FE0590A@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
 <tencent_ACE97E33118E3DF1FD72A20A8CEF7FE0590A@qq.com>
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
Date: Wed, 16 Dec 2026 08:19:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: input: jadard,jd9365tx.yaml leaves poll-interval
  untyped
- [Low] MAINTAINERS: Jadard JD9365TX entry placed out of alphabetical
  order
--

commit 3e9c326591147ca32f2ddf8a0fadd6ca8fd26fd5
Author: Hefei <3066883572@qq.com>

dt-bindings: input: add Jadard JD9365TX touchscreen

This commit adds the Device Tree binding schema for the Jadard JD9365TX
in-cell touchscreen and registers a MAINTAINERS entry for it.

> diff --git a/Documentation/devicetree/bindings/input/touchscreen/jadard,j=
d9365tx.yaml b/Documentation/devicetree/bindings/input/touchscreen/jadard,j=
d9365tx.yaml
> new file mode 100644
> index 0000000000000..677ef42ce4b47
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx=
.yaml
> @@ -0,0 +1,63 @@

[ ... ]

> +allOf:
> +  - $ref: touchscreen.yaml#
> +
> +properties:
> +  compatible:
> +    const: jadard,jd9365tx
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  poll-interval: true

[Severity: Low]
Does this leave poll-interval untyped?  touchscreen.yaml# neither defines
poll-interval nor references ../input.yaml#, so poll-interval: true accepts
any property type and leaves the millisecond unit undocumented.

Referencing ../input.yaml#/properties/poll-interval would inherit the uint32
type and millisecond description from input.yaml without exposing unrelated
input properties.

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index b1a5568837809..335f80bd4d2b2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14316,6 +14316,12 @@ L:	netdev@vger.kernel.org
>  S:	Odd Fixes
>  F:	drivers/net/ethernet/jme.*
> =20
> +JADARD JD9365TX TOUCHSCREEN DRIVER
> +M:	Hefei <3066883572@qq.com>
> +L:	linux-input@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.y=
aml
> +
>  JOURNALLING FLASH FILE SYSTEM V2 (JFFS2)
>  M:	David Woodhouse <dwmw2@infradead.org>
>  M:	Richard Weinberger <richard@nod.at>

[Severity: Low]
Should this entry be placed before the Jailhouse section to preserve
alphabetical order in MAINTAINERS?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9D9FD0E629E=
BB713B56F5CE163C12AFFDB05@qq.com?part=3D2
