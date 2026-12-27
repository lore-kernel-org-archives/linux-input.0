Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344700;
	b=qGHYmkzYC+EbjQfu7CmOxXZX5VqAK8ekyXzGcgNkGRMYHFto5er5FRsCwPv1xXwChNZo
	 14oN5cFIje5DiBcQymaUknwvlRUr1ueoozuz0Ey1UMHKFs5r+HcWfhTrEzVbM1OEf5Skr
	 TitzuIdh9IRw/I+8RDo/DWAZp2+EutnG1KDGhZAdlQE6poyA9VzYCZGKG1QviRNHCR8GI
	 mWfXFkNBvyp0B8b3hpShnDxOYFow9vECEcmTEjU1JyOHc4rPD29MXqzfhap//rfpd5Snd
	 0o4EV+pdRcvFWVJNolN5YNsR9hb+S1qSbKSruxdCNQqIsazhKejqegl1s7l80VvooIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PMCGyiS975BFS1MQRpE0b+sSKa6dku5AoVPQ23c1AqQ=;
	b=bJTGPFoGdDWg4fzIBkEAjOJOt/wTh1ycIOE+3BWO9mKN1mpZRGujKzpVDGZsy1BnCMpH
	 8PB2fT5M2dglrgvpwhd0LFfmsqNX9/pOCJ3ODXcW8H2V+unS/bwDMNmUNbCVVKaVs5/FZ
	 5WhUfavwwDMFSAXY9mM+UcuO0emtGG6vVoCy0Emq3AChiB9G7RRDNXbbyEkC9+02L1Wdr
	 tEVJxTHahATL3tkm1z1yWPpyYppD5FInB33wmuHMCxc8WHA7hLEMqHh38LXh1dDXwun5P
	 OW7tpaKtGEfXI96VeK6jOxgQUL33WtFimcnCExRUSy125w/Vv6JblkXPRx6rZsr5csg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TSEYqD/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48301606A31A;
	Sun, 27 Dec 2026 04:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSEYqD/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2BB1F000D9;
	Sun, 27 Dec 2026 04:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344699;
	bh=PMCGyiS975BFS1MQRpE0b+sSKa6dku5AoVPQ23c1AqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TSEYqD/FOF82BMglEmIwXqutwBeuvOW4MIy8et+HOy50tF8awlhv/N3ORdqJUVaJy
	 YXC4G4633mB5wZD2dtT2CMft3ypw4+05+lQERmLGisQiDXA0qs3pR1/5cTzai6JeDi
	 c7riUZz5NYkIbzLHMvDQcOyC/It3wGtD6YDKs+SfEmJ4jjiUrMnw6ih5B3iASq+RuR
	 fdYZU2iVEea8lFtrr/WDrlI0p7M7XsJ8ezoq/OOhdrllqa32xDppP+NtucOEbA6KBk
	 xtS6Cv0fGmVfJrFuyGVLYcc7TbJ4uh6ODxrtcpvuVTT+Nc34Ilplhksnj0655NIdhF
	 GF6LdSjqQsx3w==
Message-ID: <sashiko-outbox-289371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 03/48] dt-bindings: mfd: qcom,spmi-pmic: Describe
 PMICs as single devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-3-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-3-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:11:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] dt-bindings: mfd: qcom,pm8150.yaml piles 15 conditionals into
  one schema
- [Low] dt-bindings: mfd: qcom,spmi-pmic.yaml misclassifies legacy
  single-USID nodes
- [Low] dt-bindings: mfd: qcom,pm8150.yaml omits GPIO hog child node
  pattern
- [Low] dt-bindings: mfd: qcom,pm8150.yaml over-constrains pmi632 pwm
  nvmem-cells
- [Low] dt-bindings: mfd: qcom,pm8150.yaml omits OTG current limits on
  usb-vbus
--

commit dc781b655b2e3097e23d346567a2659631486a2a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: mfd: qcom,spmi-pmic: Describe PMICs as single devices

This commit adds a new qcom,pm8150.yaml schema describing 11 Qualcomm
SPMI PMICs as single device nodes instead of per-USID nodes with
per-function subnodes, hooks it into qcom,spmi-pmic.yaml, and adds the
PMIC_SDAM() offset macro header.

> diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8150.yaml b/Doc=
umentation/devicetree/bindings/mfd/qcom,pm8150.yaml
> new file mode 100644
> index 0000000000000..77e539db1b49f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8150.yaml

[ ... ]

> +  regulator-usb-vbus:
> +    type: object
> +    $ref: /schemas/regulator/regulator.yaml#
> +    unevaluatedProperties: false
> +    description: VBUS output
> +
> +    required:
> +      - regulator-min-microamp
> +      - regulator-max-microamp

[Severity: Low]
Should regulator-usb-vbus preserve the current-limit constraints from
qcom,usb-vbus-regulator.yaml on regulator-min-microamp and
regulator-max-microamp?

PM7250B, PM8150B, and PMI632 all use pm8150b_curr_table in
drivers/regulator/qcom_usb_vbus-regulator.c (500000 to 3000000 uA in
500000 uA steps), so without minimum, maximum, and multipleOf
constraints invalid limits pass dtbs_check and fail at runtime.

> +
> +patternProperties:
> +  '@': false
> +
> +  '^mode-.*$':
> +    $ref: /schemas/types.yaml#/definitions/uint32-array
> +    description: Reboot mode values, see power/reset/reboot-mode.yaml
> +    maxItems: 1

[Severity: Low]
Should patternProperties allow GPIO hog child nodes matching
'-hog(-[0-9]+)?$'?

Since the PMIC node is now the gpio-controller, of_gpiochip_scan_gpios()
expects GPIO hogs as direct children rather than under pinctrl.  With
unevaluatedProperties: false in qcom,spmi-pmic.yaml, any board DTS
defining a PMIC GPIO hog will fail dtbs_check.

[ ... ]

> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,pm8916
> +    then:

[Severity: Low]
Should this binding be split into separate per-family or per-generation
schemas rather than using 15 per-compatible if/then blocks in one file?

Despite the commit message stating these 11 PMICs differ only in GPIO
count and set of functions, the conditionals also diverge on USID
counts, three ADC generations, two ADC-TM layouts, PWM nvmem-cells
rules, and opposite typec vdd-pdphy-supply requirements.  Splitting them
with shared common definitions would keep the schema maintainable as
more SPMI PMICs are migrated.

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,pmi632
> +    then:
> +      properties:

[ ... ]

> +        pwm:
> +          properties:
> +            nvmem-cells:
> +              maxItems: 1
> +
> +            nvmem-cell-names:
> +              maxItems: 1
> +
> +          required:
> +            - nvmem-cells
> +            - nvmem-cell-names

[Severity: Low]
Should nvmem-cells and nvmem-cell-names remain optional on qcom,pmi632's
pwm subnode?

In drivers/leds/rgb/leds-qcom-lpg.c, lpg_init_sdam() treats SDAM as
optional and channels 4 and 5 in pmi632_lpg_data have no SDAM offset, so
requiring these properties rejects valid PMI632 boards using plain PWM
or steady LEDs without SDAM.  Conversely, the pwm subnode omits
dependentRequired pairing nvmem-cells and nvmem-cell-names, allowing a
qcom,pm8350c node with only one of them to pass dtbs_check and silently
skip SDAM setup or fail probe with -ENOENT.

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
Can this branch misclassify a valid legacy single-USID qcom,pm7325,
qcom,pm8350c, or qcom,pmk8350 node that omits #address-cells?

#address-cells is optional in the legacy binding (for example on a node
with no addressed children or only an unaddressed pwm child), and
'#address-cells': false evaluates to true when the property is absent.
Such a legacy node is then validated against qcom,pm8150.yaml and fails
dtbs_check for missing gpio-controller and interrupt-controller,
breaking the backwards-compatibility claim in the commit message.
Matching single-USID new-style nodes on a required property such as
gpio-controller avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D3
