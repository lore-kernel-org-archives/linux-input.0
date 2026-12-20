Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750610;
	b=JjiLrDe3K56qzZnC1P3bxtKvq5fRJ+ifHYC4YKtqnsMockQDqU/vnKNrrShfS5oTuZWV
	 7Cbtmpnhq1BHfU7iHXWTcHC8cPVno6S6aaawSB71zPX06S2cQbWZ0kbY5CcfqKnuQYSpg
	 hgSYZXV56gIIaE8Ni1e9OiE73FSyawSsT6kujCE8CJAr0LxNfPGPaw5ijJRzGaKSWhWom
	 nKqXuoEDfgrsQGIrS5LZfpSamThgAoazU6mW8PL5ixDbUI9TjLQmsfZlPGwaQW4kaqGnl
	 5jEME4Zxk+ydj8Pa22c2VjwlxQYmpuyCdDUi+0H+Czn/Xbi/iT1/+nIouAWicyxN9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j/R2KDNZtTsaqWhG6ZKYFRbBiuAjfMb8rqPL2yQ8+eE=;
	b=U75V0n+xQs44mCLXSC1XmWkcfnQE6ofFuxNh4XlkUHPyPg+A4CslcpHLPQ7jYUJ0YTFp
	 cvI6fNFbGQfHQaXpz49ey0L7prfCSg6cLMwBfSojyUp+IjMy8DmaQXCT+BsZm6jsSzWSg
	 LCzRqpDY5RApPKRftn4yNxeG8cbeORTsHRkKr0wqy1pLy9f/0FHdDhm8AsHXoDAm6UNSp
	 I713zhkuNGw1bShS3sQl01HexhkOm5UNKiYqAWsF/hbCHo7YiQiQ0sEqs+rxnMsosjtFJ
	 pgoKBj/zzjEQ+jZHJJVGggjbGs5yZsvEKeyt6ATm4PKAuBrurlegeG4/IQgQnijSyig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbJln6CG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5250C606A31A;
	Sun, 20 Dec 2026 07:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbJln6CG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99CAF1F000D9;
	Sun, 20 Dec 2026 07:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750609;
	bh=j/R2KDNZtTsaqWhG6ZKYFRbBiuAjfMb8rqPL2yQ8+eE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lbJln6CG48Ukb9DYpzkc81u8NMZojI2zEWy4HS0vlMGP8aYsWOQ7c/rO+efy+x+52
	 F//WTOgBjphkJxpPQPv98M9wuSLX9IBxEX/IFOljoYPZ7ywFnloHigkbR5WbhUw/AO
	 kPSnBODPkbzo/m4MVPQALgdeDtYCzWcdaHpyiUFFHLuETZAW1tD5Q4jmXh17uH0uK0
	 TtvOh8YzDzfcZR5e2+GWzNHghV40mRlSogiLMOkBez7Jq4lZMWUCiSXDGc7GhEGRZC
	 9HRHt1Dpyqc1YwEJsUwMkKQHcLWJXDch8hmAHpzk3CgNyEUUrfQDrkM//9zSo3HcNu
	 LCbBQxu3aIXEQ==
Message-ID: <sashiko-outbox-280143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 05/13] dt-bindings: timer: add SiRF AT550 system
 timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuugo Yoneda" <yogo.0917.sabu@gmail.com>, devicetree@vger.kernel.org
Cc: linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261220-at550-rfc-v1-v4-5-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-5-15a6f2a10d4e@gmail.com>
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
Date: Sun, 20 Dec 2026 07:10:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: timer: sirf,at550-timer allows undocumented 1-to-6
  interrupts
--

commit f7b04c0e78ec0f6ec1710702b9407d69fbd99081
Author: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

dt-bindings: timer: add SiRF AT550 system timer

This commit adds the Devicetree binding schema for the SiRF AT550 system
timer and lists it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/timer/sirf,at550-timer.yam=
l b/Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
> new file mode 100644
> index 0000000000000..48a8895cde1e3
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: sirf,at550-timer
> +  reg:
> +    maxItems: 1
> +  clocks:
> +    maxItems: 1
> +  interrupts:
> +    minItems: 1
> +    items:
> +      - description: Match channel 0 interrupt
> +      - description: Match channel 1 interrupt
> +      - description: Match channel 2 interrupt
> +      - description: Match channel 3 interrupt
> +      - description: Match channel 4 interrupt
> +      - description: Match channel 5 interrupt

[ ... ]

> +examples:
> +  - |
> +    timer@90050000 {
> +        compatible =3D "sirf,at550-timer";
> +        reg =3D <0x90050000 0x1000>;
> +        clocks =3D <&counter_clk>;
> +        interrupt-parent =3D <&intc>;
> +        interrupts =3D <0>;
> +    };

[Severity: Low]
Should interrupts set minItems: 1 on this single-SoC binding?

This is a new binding for a fixed six-channel timer block, yet minItems: 1
allows omitting channels 1 through 5 without describing any hardware
condition that varies the count, as expected by example-schema.yaml.  With
no interrupt-names property, it only permits prefixes starting at channel 0.

Allowing minItems: 1 in a new binding lets incomplete DTBs validate and
cannot be tightened later without breaking DT ABI compatibility.

If all six channels are wired to sirf,at550-intc, removing minItems: 1 and
listing all six interrupts in the example would describe the full hardware;
otherwise, the schema should either fix the count to the wired channels or
document what makes channels 1 through 5 optional.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-at550-rfc-=
v1-v4-0-15a6f2a10d4e@gmail.com?part=3D5
