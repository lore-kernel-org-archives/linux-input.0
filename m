Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561993;
	b=C6IzpzsXLWhyoA/FOeOVmnrluMViaf7hCkXx1UPgh7VY1YAQfcqrtnbxNQ/xe6ZWM/9v
	 257kT7uyNTU/FIFaSsrtEyvG1S3P7wbFYYeTEJN9fwELs9LUmfdmxrAwE6FgM6bj+LjcA
	 5RlsvgHAKUrO8alupJhfRFjlsP1rMqhNm65xvPV+N8W+CzES+N0N8BhMCVrYpwQMtlYWn
	 29gzTNU74yod5Ydnjrh7Q2MLL/va21wiEupkPQwCTGomIu/pN5mF0rUS96V5oFI7A3do0
	 lyyKz5lXM5Ir7RSvkeGdW/DKkTaTxnYNQi81MONSGTQlVI51TCAwNWF87x7ayeEhQ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dDtfNxXKsSxKuEmzpODK0jRcqUwaPwkqHSQtDGsmDwo=;
	b=l4A1vVSgTUqBp0ZgQCte5AkPHxzTpNQ26GI5Gln4ImdzP5vJtIHA3P3PYML9EbajQ/AY
	 yx4B7pz9/HqUDL9Pzn+CjMLAjTjlD6uD/UR1anprzg312cxVEP0b7NZrWoBlY0kZuNfUX
	 Tx8h1v4ECA4uLHmLVTZpz0C9Pkjf/VqmgHqK4tvQ1S8Q17C1V9DcVCN4Ke6SztjFlBWGM
	 kLTI2VURn3GH/Rdcz6rb+Buckxkkz+Ftic3B7kzj0LjKJVXgTeGA3tG9Yn5TmTKAqlp6z
	 htP8NsHU/eeT2id5+WKDkniktj6ttuSJkpdKY3r/68UpPXWUvOrCg9r85pM+DaYmwKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyfhAFgo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEA1606A31F;
	Tue, 29 Dec 2026 16:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyfhAFgo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53241F000D9;
	Tue, 29 Dec 2026 16:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561993;
	bh=dDtfNxXKsSxKuEmzpODK0jRcqUwaPwkqHSQtDGsmDwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FyfhAFgo718Hv4+Zoh8EfIdGkDMC1u/DaHvr9oa1sMys73s2Wd4cGbQ4lKb7onsnA
	 iumsut7vBLFf6Qu/66V7CFCz+IP1PxJc5plFQau9rrIVRpQbjZgY7UrCG3KAf+S9d4
	 khcxK9jq7Sq4i54Bv+aIi9wC3xD7qcupOtbTHcY5XopdnVHCRNWwhC/2K+la4co4xw
	 1HVTzZtfc0be2OPRxQCZUHB78CacgZN8lzW9Zi6sjEuwhkVnOqV70vRrQCeRCPbyvH
	 cBl5amO8ommNYKEW3j9KTIn0OnZI5bYkusHEX2aY/O11H6h8dGvhX7xXrBCX0vIhjt
	 /C0+GfWVexAcQ==
Message-ID: <sashiko-outbox-291795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 09/55] dt-bindings: mfd: qcom,spmi-pmic: Describe
 PMICs as single devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-9-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
 <20261229-b4-spmi-pmic-flat-v2-9-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:33:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: mfd: qcom,pm8150.yaml piles 15 conditionals into
  one schema
- [Low] dt-bindings: mfd: qcom,spmi-pmic.yaml misclassifies legacy
  single-USID nodes
- [Low] dt-bindings: mfd: qcom,pm8150.yaml caps PM8916
  gpio-reserved-ranges at 2
--

commit 8882a9fc44ac96d1bd2192ed6af64c9cd01a34f8
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: mfd: qcom,spmi-pmic: Describe PMICs as single devices

This commit adds a new qcom,pm8150.yaml schema to describe Qualcomm SPMI
PMICs as single device nodes listing all user IDs, updates
qcom,spmi-pmic.yaml to reference it for matching nodes, and adds a
PMIC_SDAM() offset macro header.

> diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8150.yaml b/Doc=
umentation/devicetree/bindings/mfd/qcom,pm8150.yaml
> new file mode 100644
> index 0000000000000..b11d04377f453
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8150.yaml
> @@ -0,0 +1,1076 @@

[ ... ]

> +allOf:

[Severity: Low]
Should this binding be split into separate per-family or per-generation
schemas instead of combining 11 PMICs under 15 per-compatible conditionals?

Beyond GPIO counts and function sets, these PMICs differ structurally in
USID reg counts, GPIO+MPP vs GPIO-only pinctrl, three ADC generations
(VADC, ADC5, and PMK8350 ADC7), three PWM nvmem-cells contracts, and
opposite Type-C vdd-pdphy-supply rules.

Splitting by family and sharing common subnode definitions via $defs or
common schema files would keep the conditional matrix manageable as more
SPMI PMICs are migrated.

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,pm8916
> +    then:
> +      properties:
> +        gpio-line-names:
> +          minItems: 8
> +          maxItems: 8
> +
> +        gpio-reserved-ranges:
> +          minItems: 1
> +          maxItems: 2

[Severity: Low]
Should gpio-reserved-ranges allow maxItems: 4 here instead of 2?

PM8916 combines 4 GPIOs and 4 MPPs into 8 lines, matching gpio-line-names.
Every other PMIC in this schema allows ceil(N / 2) disjoint ranges (for
example, qcom,pmi632 has 8 lines and maxItems: 4), so capping PM8916 at 2
rejects valid devicetrees reserving 3 or 4 disjoint ranges.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/=
Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
> index 7a889d8883835..9f3fef16be962 100644
> --- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml

[ ... ]

> @@ -250,7 +255,45 @@ allOf:
>          "^adc-tm@[0-9a-f]+$":
>            $ref: /schemas/thermal/qcom-spmi-adc-tm5.yaml#
> =20
> -additionalProperties: false
> +  # All user IDs in one node, PMIC functions have no device nodes
> +  - if:
> +      anyOf:
> +        - properties:
> +            reg:
> +              minItems: 2
> +        - properties:
> +            compatible:
> +              contains:
> +                enum:
> +                  - qcom,pm7325
> +                  - qcom,pm8350c
> +                  - qcom,pmk8350
> +            '#address-cells': false
> +    then:
> +      $ref: /schemas/mfd/qcom,pm8150.yaml#

[Severity: Low]
Can matching on '#address-cells': false misclassify valid legacy
single-USID nodes for qcom,pm7325, qcom,pm8350c, and qcom,pmk8350?

Because #address-cells is optional in qcom,spmi-pmic.yaml, a legacy node
that omits it (for example, a minimal node or a legacy pm8350c node with
only an unaddressed pwm child) satisfies '#address-cells': false and is
routed into qcom,pm8150.yaml.

Validation then fails on the new schema's required gpio-controller and
interrupt-controller properties (and pwm's additionalProperties: false
rejects compatible).  Matching on a property required by the single-device
format, such as gpio-controller, would keep minimal legacy nodes valid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com?part=3D9
