Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624874;
	b=aVgYMg6keWQbZUFMCP8R0Mv1LcTSjjoLXHyw6lyC+SZZsZ1MjD1SSkrayFEttgIad+Zs
	 ZkzdGSkyz7LzMJ14ORm9cD39Hkbo98KB7X12U1dCBD+22KFitY6ztXH2y4p05RRyudooU
	 RPBk9ruWDLCJn5gmAL3VAOqP4Ve7kkr9HvFKSviu76ZyfE/lNVhRR3NqraEkBpUo0Jr3p
	 PWdEYzwDRv+vqF7Csxg4jBiE0eGZwzMlZz5KqfztGk22bWEm2eby4uVo4E36G90InHfha
	 dV5CwOSNLHDwRtTCteSG9dPWBRouHCuhMD9gZGYbKc8hNEXwJiELDEUagKeYM1hbk6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IOpNbVvaGQHH+zucCxDLq3uef5Kst2zMu5MqGMVsD6A=;
	b=g4rfvcLNHzZmV+gbztE6N0NSPtST+U5KYWv1CFw8X8AtBt3O0JUB4tm9NvROiJZfS2f8
	 qhy8MzwTTYx6FTPWwmWM8qTim648rGBqubiR6LfUzfBiyFKZKUpJR5y/sQBS0pxCZMfR3
	 p3lQYXbTF0LcBJh1hX3tuSz9aKl5BZvXyBtVhICsTffMcGuxjME4ubXzD4RFTHYarvMJC
	 W6VlJue827XKx8KSAbPUEcs5n/WT7Otw4P/K2eVZSIIJkzt568pfY9TfyRy0yUEtwERGj
	 YAK/5TcpByHE+OsMcAqBOjnLT5oYoB2olxdD9GHLciu171jI6i1quSps+PBswq+dOZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODLVsjmS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741CE606A31F;
	Wed, 30 Dec 2026 10:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODLVsjmS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99021F000D9;
	Wed, 30 Dec 2026 10:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624873;
	bh=IOpNbVvaGQHH+zucCxDLq3uef5Kst2zMu5MqGMVsD6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ODLVsjmSnciLnXKsg/d4H/a9Cvs3vP96/rz+TKtGJaPCQ7MwkPisfBsUQURGwRPJ0
	 NxKS9aQJxZ2Yy+zKSuiSs2xGffAKnBdcVgXsjLb8Hv5KnB7vNAmMws4dviGLx2Qmar
	 giHAzHCkrCzMO3E25QGTpohDYNbZvPMHecpoDBl/eWn8mgynu2IaffIqp/afk/N1td
	 eL69zEw0W0wSmkAhPCijpTDo9mWUwC6FaUXF8DVMfB0y/KCHzgpsUmv2BO/uuwbZpe
	 144v5X075KGYskwNNMYFgpUay08RTENxcmZPkE1pm/XZ5nXkZxwaurlGp3D5w+cKCb
	 yJIdUDsO+JkzA==
Message-ID: <sashiko-outbox-292659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: input: Add Nuvoton MA35D1 keypad
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Feng-Yi Hsueh" <fyhsueh4linux@gmail.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261230095537.99535-2-fyhsueh4linux@gmail.com>
References: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
 <20261230095537.99535-2-fyhsueh4linux@gmail.com>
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
Date: Wed, 30 Dec 2026 10:01:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: input: order clocks before interrupts in
  ma35d1-keypad.yaml
--

commit 46571ee06b230f83050b89d932756f40427c7207
Author: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>

dt-bindings: input: Add Nuvoton MA35D1 keypad controller

This commit adds the devicetree binding schema for the Nuvoton MA35D1
hardware matrix keypad controller.

> diff --git a/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypa=
d.yaml b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
> new file mode 100644
> index 0000000000000..ff4f94166f0ef
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
> @@ -0,0 +1,75 @@
[ ... ]
> +properties:
> +  compatible:
> +    const: nuvoton,ma35d1-keypad
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
[ ... ]
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
[ ... ]
> +    keypad@404a0000 {
> +        compatible =3D "nuvoton,ma35d1-keypad";
> +        reg =3D <0x404a0000 0x10000>;
> +        interrupts =3D <GIC_SPI 79 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&clk KPI_GATE>;

[Severity: Low]
Should clocks be placed before interrupts in properties, required, and
the example node?  Devicetree bindings follow the canonical property
order (compatible, reg, clocks, interrupts), putting clocks ahead of
interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095537.9953=
5-1-fyhsueh4linux@gmail.com?part=3D1
