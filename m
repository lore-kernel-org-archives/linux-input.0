Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344399;
	b=REo0PjhG3TGT0q1eVFPQLBfcuQVaNwBzeSsEoez+vDlHR9V5urjdK5i0jvz04yB0thKI
	 ivyxo5g1ZKAowlnpadEUUqHlamZdPZJV8WdEfs/FS+GR4Y2o7PVEX9y8pFaDNCkQRhf+j
	 zLP5WQfmLGLvfCK2xDHOLRD6MR1Kyxjvb1a4RIN6rbLtyOoVhFcas/3XfFeWcBh3GQHm7
	 YvDt1tiAim8gyB0ycygkIXMu5mn9HOerImXlStNVcz/CPpWqGB5riL1EJvDPAsVl/gT4n
	 zvfYDgC/fOVCjKjRxoGauZqfzEyLuBInv20eCbps13uSNSJfKT+kw1ywKwBVgOg3chw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ul8AjxiycaBg2cEZJcujzRFwACegY/BZluVl6LuABqg=;
	b=E9fA6eGCVLpPcxaVexwY5Llh0IUfEFAM4FugyvRlkpxlj0diS7EWFAHwpVVu4r5/b0TE
	 7PYtapV4abJH9TtKrq6WiLZQh312m4zm5UwwOnATUJwr7upJTf4YjiT8JHcGUDUoVrlRq
	 ekaQX0DiQKdOZEuEzDopf+xCycZB/RnT6WPHoo/OfRrq1NQmBwE3es3F46jd5cwbN8lWI
	 /FK+gA5S0L+9S2OWWyBqRi1OvTJPEZHejQF1H02B73+7rMe2SQUlE479lvTckdx6SGuc1
	 j48OcyOt1inIXS/N3XYAfgL6/paCzDci/jjZoJFS03+5M03eM4XxM6mv8z26uOADxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3vwACBS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B05D606A31A;
	Sun, 27 Dec 2026 04:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3vwACBS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4559D1F000D9;
	Sun, 27 Dec 2026 04:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344398;
	bh=Ul8AjxiycaBg2cEZJcujzRFwACegY/BZluVl6LuABqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N3vwACBSGQumclIjsVy99rkkr8jtPvPt/72GH0DGWnrg0TpBzQDUM169pe+uTGk7G
	 TONWlz44jpcp5Q2wEzuxjz8aoUOyxCaYlnCj09GVjRGBrtGIlxT+/vaE01efwQPnaI
	 ILfTxm+NnKQFXmih1tlHmeHtiugTZoJP9K/Q0m1/KyNnKrzuOfFbx4X+z9MfXJG3FW
	 60HP+vWHkz0bFCllQW9G9/YUCG7aZzskinroWm+P4PCClnSGJipyuTI8/SuqXG0bVO
	 G4OjEwhMCfe9AtKdRb8D+mfTnWJSvnA2MCzWNnOFYphhTL7rZCBbc8pp8Qh1Yf0q3q
	 BPSABnzPa9fNQ==
Message-ID: <sashiko-outbox-289350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 02/48] dt-bindings: leds: leds-qcom-lpg: Allow using
 NVMEM cells for SDAM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-2-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-2-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:06:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: leds: missing dependentRequired for nvmem-cells and
  nvmem-cell-names
- [Low] dt-bindings: leds: nvmem-cells lacks per-entry items
  descriptions
--

commit 3cc025e62ec62fe9069b15debffa8690522f870b
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: leds: leds-qcom-lpg: Allow using NVMEM cells for SDAM

This commit updates the Qualcomm LPG binding to allow describing SDAM modul=
es
using nvmem-cells and nvmem-cell-names in addition to nvmem and nvmem-names.

> diff --git a/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml b/=
Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
> index 3da0fe532e748..893081907ce56 100644
> --- a/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
> +++ b/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
> @@ -94,6 +94,20 @@ properties:
>        - const: lpg_chan_sdam
>        - const: lut_sdam
> =20
> +  nvmem-cells:
> +    description:
> +      The same SDAM modules as in the nvmem property, described by the c=
ells
> +      covering the whole memory of the module (128 bytes). It has to be =
used if
> +      the PMIC provides a single NVMEM device for all of its SDAM module=
s.
> +    minItems: 1
> +    maxItems: 2

[Severity: Low]
Should nvmem-cells use a two-entry items list with per-entry descriptions
instead of maxItems: 2?  Because nvmem-cells has a fixed ordered pair of
entries matching lpg_chan_sdam and lut_sdam, listing each entry under items
matches DT binding conventions and enforces the two-entry maximum implicitl=
y.

> +
> +  nvmem-cell-names:
> +    minItems: 1
> +    items:
> +      - const: lpg_chan_sdam
> +      - const: lut_sdam

[Severity: Low]
Does this schema need dependentRequired to require nvmem-cell-names whenever
nvmem-cells is present (and nvmem-names for nvmem)?

Documentation/devicetree/bindings/nvmem/nvmem-consumer.yaml only enforces t=
he
reverse dependency (nvmem-cell-names requires nvmem-cells).  Without a
dependentRequired rule here, a node that specifies nvmem-cells without
nvmem-cell-names passes dtbs_check, but the LPG driver silently skips
SDAM/PPG initialization because lpg_init_sdam() looks up the cells by name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D2
