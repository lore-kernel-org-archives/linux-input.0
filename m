Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599545;
	b=VYul0IDKIGvw2Ms7GkZO+A2dSDnON1LMe85G18iuJKwUjaBoPZuVlwP0xURWV8yZM9C3
	 HpnQPDYns7xdeet5N9QuOOPiZMvxwgO1n84T6i+RuO1PA24WddJEUCxbdk7OHJqDWRk4c
	 BfvAERBspMWL6g3O/CbfW2+aGl+dA6rWFcPpexB3Pkk3q9tpJku/5RymYaUM4wOTmmAJB
	 aDljmJcXV3aTJ9N63HbR6RR9kplN9Qu2duAlUmjbH5G8nnPfZxddMVZHzQz5ez7JX3/yv
	 X+JrSXlBH84xfOgw8evPE1NfZ42AY5uB1obWnAyZ9YzsHQ42Yn1lJ9KUol4KWunxhTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sHUJuFEx9UnREDSQQQav1Ixct2h+IRZB2OxjcF8RHnw=;
	b=XXZGz2lB7Pl5QMaa52VAM+B5nprdWLsF9uqZgaz0QZMCt2o0zccDdt3g4QJuGsgcmdNt
	 DT82UJdgqYCq5/9OqOp7j1WRGo6uyWxMP3NJBQzC3k4Ze3hlfo/nujdSSnlhNO1ck16sJ
	 QovcJ4012ByUg+vs+3u783gsb83/jU0STo9lZM2VLMkKNPcnwRDEcYphwdmj5Y2KxKdqm
	 SuqzpNI6ZeLgNO+ee9wEHZH1Ak9eS843k1UM1D3T3m7fe6wgo/oZbt35EGCLe83O+mFz6
	 CJo2sDILQJDvpeyve8wz4JoRGA8LVR3sqYE6V42AcImaqdZhDGyKElBewJc0nyZOF2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrZYQUhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09F9606A31F;
	Sun,  6 Dec 2026 23:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrZYQUhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543741F0092B;
	Sun,  6 Dec 2026 23:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599544;
	bh=sHUJuFEx9UnREDSQQQav1Ixct2h+IRZB2OxjcF8RHnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BrZYQUheaq39mWAeTuGuNigERTGxBHPc+54cxu5d4PcyG3w8YXwYHHBR7Ljev7U7h
	 HvjDIMbYykb/N1GAxuB0hJa7mjn/H2838/NdCBQu87tRYPedCw4+VfC9h+a0TDuLuD
	 9z3zSHLOuTLpxLcFQNISxn7fJbTDnnnK8MGxjtRhyYREA1gL41D2OlDrqNtYe64TiD
	 PTrQRSRkvUAviPEH5VCJGpTV4OmZd/gnT5nUSIWfKzhNFcwhW1Q2AyTeqJnqQr2Jbm
	 t5i2PJYvHjrsuiIacnplY1dbbfwPMkipeGO26OJv3Gv56qpGjoWUA60aculAeeeW2g
	 k9Od6dnlm0EOw==
Message-ID: <sashiko-outbox-253031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 01/10] dt-bindings: input: Add Qualcomm PMI8998 /
 PM660 haptics
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-1-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
 <20261207-qcom-pmi8998-haptics-v9-1-96f5d7ab4ee9@ixit.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:25:44 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: input: inconsistent prefix and undocumented high-Z
  options
- [Low] dt-bindings: input: ambiguous drive-period variation percent
  descriptions
--

commit 68e868c08c5e347d3685af27138c00cfc1b591e1
Author: David Heidelberg <david@ixit.cz>

dt-bindings: input: Add Qualcomm PMI8998 / PM660 haptics

This commit adds the Device Tree binding schema and shared constants header
for the haptics module in the Qualcomm PMI8998 and PM660 PMICs, along with a
MAINTAINERS entry.

> diff --git a/Documentation/devicetree/bindings/input/qcom,pmi8998-haptics=
.yaml b/Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.yaml
> new file mode 100644
> index 0000000000000..57266e01d5c25
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.yaml

[ ... ]

> +  qcom,drive-period-min-variation-percent:
> +    description:
> +      Minimum variation of the drive period measured by the auto resonan=
ce
> +      detection. The auto resonance is disabled when the measured drive
> +      period is outside of the accepted range.
> +    default: 25
> +    minimum: 1
> +    maximum: 99
> +
> +  qcom,drive-period-max-variation-percent:
> +    description:
> +      Maximum variation of the drive period measured by the auto resonan=
ce
> +      detection. The auto resonance is disabled when the measured drive
> +      period is outside of the accepted range.
> +    default: 25
> +    minimum: 1
> +    maximum: 99

[Severity: Low]
Could these descriptions be clarified to state that the percentages are
relative to qcom,lra-period-us and specify the direction of each bound?

As written, a minimum variation of 25 alongside a maximum variation of 25
reads as requiring the variation to be exactly 25%, rather than allowing a
25% decrease below and a 25% increase above the nominal LRA period.  It is
also unclear why the upward variation in
qcom,drive-period-max-variation-percent is capped at 99%.

[ ... ]

> diff --git a/include/dt-bindings/input/qcom,haptics.h b/include/dt-bindin=
gs/input/qcom,haptics.h
> new file mode 100644
> index 0000000000000..f3de3543eebed
> --- /dev/null
> +++ b/include/dt-bindings/input/qcom,haptics.h

[ ... ]

> +#define QCOM_LRA_AUTO_RES_MODE_QWD		0
> +#define QCOM_LRA_AUTO_RES_MODE_ZXD_EOP		1
> +
> +/*
> + * Shape of the waveform driven into the actuator
> + */
> +#define QCOM_HAPTICS_WAVE_SHAPE_SINE	0
> +#define QCOM_HAPTICS_WAVE_SHAPE_SQUARE	1
> +
> +/*
> + * High impedance options of the auto resonance detection
> + */
> +#define QCOM_HAPTICS_LRA_HIGH_Z_NONE	0
> +#define QCOM_HAPTICS_LRA_HIGH_Z_OPT1	1
> +#define QCOM_HAPTICS_LRA_HIGH_Z_OPT2	2
> +#define QCOM_HAPTICS_LRA_HIGH_Z_OPT3	3

[Severity: Low]
Should QCOM_LRA_AUTO_RES_MODE_QWD and QCOM_LRA_AUTO_RES_MODE_ZXD_EOP use
the QCOM_HAPTICS_ prefix for consistency with the rest of this header?
Since dt-bindings headers become part of the stable ABI once merged,
renaming them later would break DTS users.

Separately, qcom,lra-high-z in qcom,pmi8998-haptics.yaml points readers to
this header for the available options, but QCOM_HAPTICS_LRA_HIGH_Z_OPT1
through OPT3 have no description of the hardware behavior or timing each
value selects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-pmi89=
98-haptics-v9-0-96f5d7ab4ee9@ixit.cz?part=3D1
