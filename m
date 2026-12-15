Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310100;
	b=X+CPiYD96xaj+1oafbhYFsi6WvP6TE41sIgHG+TgYivOPOj1+Du9LcVsma4hNsj7Z1Xv
	 egNWG4+q7wJUkWhZwKdkm0tONWDXcH+FPBtCfKd4oSJxX3pxrrXl9/3R1bHlSiKIyPjbX
	 M1rloBZ/hf+S1vS6gwtxp9F6nJh7020nXeMmVGYu+meybsO0yF+fuh4eCOmU/ZTHsAh1w
	 /6Kp1kGELK8NYvWxrSmMlfDQXuVtwn3FO+U7GQxl3vKFES02h/2umLgY2Y5e2VNRIMJDE
	 AiWkX2JMqopvAoA2KSugHmsYoOfAkOTMy4tVt1poBnOSQBWy8MfaQ0fnYKP/0+UBrng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oCLjNziWSgVhuaovf//VviFDpLfbq+3sA685Vef1prw=;
	b=30xheJl2um2WE5mcg+8PiMkpOZ3CjrwpmWBdTNGRG/HMfVOJl4rwVj+7Lo1P69S1lbgH
	 GXD0YsNt7uibMehgCIOPSGaAySTY6Scq5RI9upaW52fpme+P2Fyb1PORIgbRvuPlzX6MS
	 RN8Fc9jLsL1oH5X1mAtKjygC49xBqX8BRxtf/nEpAtpO7Ocf7/4KBSsUtFhjsKZlJ6ryo
	 YCitYYq7T5Rvke5P1oieOmR4GGfhLPOGNYsKNIcQL1gKPw/Yv120JHFlrhqRWRLK10Dd/
	 PbTEcuqFXORe2Ocyqp6zETVCttL+Kp/1A7aZpQzqJZbVKy2sEEeiK5uNnpwkzi5iWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOtLzF+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6FD606A31D;
	Tue, 15 Dec 2026 04:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOtLzF+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 678301F00936;
	Tue, 15 Dec 2026 04:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310100;
	bh=oCLjNziWSgVhuaovf//VviFDpLfbq+3sA685Vef1prw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AOtLzF+BMCiRKSCv532iz43kv5xi/KAPsOqzlw9f7A7YcPfP0xKcgKY5VuubmcFwB
	 NIoJIiMnzRuNjUMc5U0kluUKJhParoPNnxbwH3sT/xZlIcmCCbla64ZtcY6w/YruJn
	 i+qL187GAPVRnvm2XvGGFJ4YWE74Dr6uDKPkkaNRBB4j1Ul0SAWVkof9TwjHRKQvgE
	 TscAxzNDu3YvUo1a+X6W4cLDPZDjibMuLC5FwtXa02Q0KeXJVKWbvQ5VFpIA7IfFrE
	 qheJZQB/bR1wKqSsuv+CTY5PEnoqfg+DMKKdWkNbaAZH+slnkICKApwlsvhQrfEhmR
	 2vpdZFOiwrCKQ==
Message-ID: <sashiko-outbox-269995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm)
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215042726.73674-7-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
 <20261215042726.73674-7-rofikcoga@gmail.com>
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
Date: Tue, 15 Dec 2026 04:48:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: timelm: missing mdp_vsync TE pinctrl for
  cmd-mode panel
- [Low] arm64: dts: qcom: use generic regulator-* node names for fixed
  regulators
- [Low] arm64: dts: qcom: bias-pull-up without output-low on active-high
  WLAN_EN
--

commit c5940409feb8d39cca653245ed12c74f0b2d1469
Author: Abdur Rofik <rofikcoga@gmail.com>

arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

This commit adds the devicetree for the SM8250-based LG V60 ThinQ 5G
(timelm) smartphone and adds it to the qcom Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/b=
oot/dts/qcom/sm8250-lg-timelm.dts
> new file mode 100644
> index 0000000000000..eca195b29e3a4
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -0,0 +1,844 @@

[ ... ]

> +	vreg_s6c_0p88: smpc6-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vreg_s6c_0p88";
> +		regulator-min-microvolt =3D <880000>;
> +		regulator-max-microvolt =3D <880000>;
> +		regulator-always-on;
> +	};
> +
> +	vph_pwr: vph-pwr-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vph_pwr";
> +		regulator-min-microvolt =3D <3700000>;
> +		regulator-max-microvolt =3D <3700000>;
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};

[Severity: Low]
Should these fixed regulators use generic regulator-* node names such as
regulator-s6c-0p88 and regulator-vph-pwr?

Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
non-regulator-* node names as deprecated, and smpc6-regulator also
misspells smps6.

[ ... ]

> +&mdss_dsi0 {
> +	vdda-supply =3D <&vreg_l9a_1p2>;
> +	status =3D "okay";
> +
> +	panel@0 {
> +		compatible =3D "lg,sw43103";
> +		reg =3D <0>;
> +
> +		vddi-supply =3D <&vreg_l14a_1p8>;
> +		vpnl-supply =3D <&vreg_l11c_3p0>;
> +
> +		reset-gpios =3D <&tlmm 75 GPIO_ACTIVE_LOW>;
> +		enable-gpios =3D <&pm8150l_gpios 4 GPIO_ACTIVE_HIGH>;
> +
> +		port {
> +			panel_in: endpoint {
> +				remote-endpoint =3D <&mdss_dsi0_out>;
> +			};
> +		};
> +	};
> +};

[Severity: Medium]
Is panel@0 missing a pinctrl state to mux the TLMM mdp_vsync TE pin?

The lg,sw43103 driver configures DSI command mode and enables the panel
VBLANK TE signal in sw43103_init_sequence().  DPU command-mode tearcheck
uses hardware vsync mode (defaulting to mdp_vsync_p when qcom,te-source
is omitted), and mdp_vsync is an alternate TLMM function on SM8250 that
is not configured elsewhere in sm8250.dtsi.

If the bootloader does not leave the TE pin pre-muxed, TE pulses will not
reach DPU and frame pacing falls back to the 2x vtotal wraparound (halving
the effective refresh rate and causing tearing) or commit timeouts.
Defining an mdp_vsync pinctrl state under tlmm and referencing it from
panel@0 (with qcom,te-source on mdss_dsi0_out if a non-default vsync
input is used) avoids relying on bootloader state.

[ ... ]

> +	wlan_en_state: wlan-enable-state {
> +		pins =3D "gpio20";
> +		function =3D "gpio";
> +		drive-strength =3D <16>;
> +		bias-pull-up;
> +	};
> +};

[Severity: Low]
Can bias-pull-up without output-low pull active-high WLAN_EN high before
the QCA6390 PMU power rails are sequenced?

really_probe() calls pinctrl_bind_pins() before pwrseq_qcom_wcn_probe()
requests wlan-enable as GPIOD_OUT_LOW.  If the bootloader leaves gpio20
as an input, the internal pull-up asserts WLAN_EN during probe (and keeps
it pulled high across probe deferral), and msm_gpio_direction_output()
later leaves the pull-up enabled against the driven-low output.  Using
bias-disable like bt_en_state or adding output-low would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215042726.7367=
4-1-rofikcoga@gmail.com?part=3D6
