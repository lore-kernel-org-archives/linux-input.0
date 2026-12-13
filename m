Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151815;
	b=QAJWkKU66gRCEIlrhp9YrOabdRitGC/ZzsVP5wVg7RBsFNLTwUvwUQPhUnr/RZFU4LMB
	 TElvCNJdOIrXARTbO3myej+6b9n9zxlfzNQCpx/VJ1+p8UiKjkGNGICTcfnw+GKqBpWCg
	 xirFmwcO05so6y3/zzLpD5ulUu6eap3mALf5uH6dVP7slpnuowSI1gU11t24K9esDHp8i
	 9rDGVdABccGJpAdXL8Q+qfsOlyyyXQc71lQc2neKTgT++Ma5SYkZYoygQzHLka/Gx8gNC
	 xqddl51FiC+0B8ahB54b1h9KZr/CWjPi7mZVhmAdQDY5q1F1dAZaHY1xreN+gpwJAEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aE/S186F63jFO9jqLOWOlWbiGfqNKjSCd4i/5LHFI8M=;
	b=ta/zrKxmhzOdgeAaNtQHMX2eLBwP2wjbtgHGHoimmhjJ1autgOQstgkYr/5OP+bMPCGM
	 Z1H/GFlz1EffkzstZ39bDhxd01L8Xrk/WlfArRW9DpwrmIUQj6hTywY6ynzkTGcCnD3cL
	 q9LbpjlRGHD0Pyx1QnmBtB3xVd/w4Y5vH5x7ALv/mmvQpLNBFFDcIsuLhrweVUjds2/+1
	 OfHaSErN/+inBBULGyLjhxyptAsf7+3//psG9FX0P/u99pApX+3mheRXlhJKEPyrFR28t
	 j14Ym5cvPFfh3KhFIxkfabi3+YrBOXrNSTGqM/HVzRHm5TWZ8OcSUYuobvDLVM81iTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpWg1mO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86C2606A32E;
	Sun, 13 Dec 2026 08:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpWg1mO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 761321F01562;
	Sun, 13 Dec 2026 08:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151815;
	bh=aE/S186F63jFO9jqLOWOlWbiGfqNKjSCd4i/5LHFI8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cpWg1mO6PXSQSgbX9FZfnfgLOajm9hqqrSQfMg0o1F0ux9LiH1xXpG4VI3K95KD6d
	 i4LjwC4tn0qlxk0aks/96Zzr9MeHT27azZYgn9ZLAPOzKPcDl67OMDdoeIUAf/7FlH
	 M6W3PKg20t8B9rlA1VjT3dlH95NSCbffVdqJjJ7fNF3Y2eCf6QpdXzJn2p7KxrIFM4
	 oZb8hNPi5jgrQ7bdE2CUmdn1/OqJ0n/7krwK8cc3GoT3WFpQQAxlMfzy/A+X8oC5qK
	 7FJbO1agZfb0/r9eVvDpEoFHM5B4aWneuIQRRcjsd1Fu4sNa4oAi40Lyh77YtINqPP
	 V8ZHcO9hjlz/A==
Message-ID: <sashiko-outbox-266484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: input: mediatek,pmic-keys: Add MT6363
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
 <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:50:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: input: MT6363 keys duplicates and allows
  child-node interrupts
- [Low] dt-bindings: input: MT6363 keys allows unpaired 3-interrupt
  configuration
--

commit bae42fb087c70d67f7d9318fe987eb2d47458d6f
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: input: mediatek,pmic-keys: Add MT6363

This commit adds the mediatek,mt6363-keys compatible to the MediaTek PMIC
keys binding and requires interrupts and interrupt-names on the parent keys
node for MT6363.

> diff --git a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.y=
aml b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> index 140a862ecfbeb..920f6510fb2af 100644
> --- a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> +++ b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> @@ -11,6 +11,21 @@ maintainers:
> =20
>  allOf:
>    - $ref: input.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6363-keys
> +    then:
> +      description:
> +        The interrupts of the MT6363 keys come from the interrupt contro=
ller
> +        of the SPMI PMIC, and are given in the keys node.
> +      required:
> +        - interrupts
> +        - interrupt-names
> +    else:
> +      properties:
> +        interrupts: false
> +        interrupt-names: false

[Severity: Medium]
Should mediatek,mt6363-keys forbid interrupts and interrupt-names on the
child key subnodes, or reuse the existing child-node binding instead?

patternProperties already defines the same four interrupt names on each chi=
ld
key node.  Without disallowing them in the then branch, an MT6363 node pass=
es
dtbs_check with interrupts in both places, while mtk_pmic_keys_probe() reads
IRQs only from the parent device and ignores child-node interrupts.

If parent-node interrupts are intentional for MT6363, setting interrupts:
false and interrupt-names: false under patternProperties in the then branch
would prevent conflicting definitions.

[ ... ]

> +  interrupts:
> +    minItems: 2
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: powerkey
> +      - const: powerkey_r
> +      - const: homekey
> +      - const: homekey_r

[Severity: Low]
Can interrupts and interrupt-names accept an unpaired 3-interrupt list here?

With minItems: 2 and maxItems: 4, a node listing powerkey, powerkey_r, and
homekey without homekey_r passes dtbs_check, even though MT6363 keys have
paired press and release interrupts and mtk_pmic_keys_probe() fails probe if
the release IRQ is missing for a configured key.

Using oneOf for the 2-item and 4-item cases (or fixing all 4 entries) would
reject the 3-interrupt case.  Note also that fixing powerkey and powerkey_r
as the first two items prevents describing a homekey-only board setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-keys=
-v1-0-1ba26a95e838@yahoo.com?part=3D1
