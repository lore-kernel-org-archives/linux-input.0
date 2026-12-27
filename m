Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798347870;
	b=Ou/0HkiGN1M91ev0ERb1EhibmK1g3o0ULbqsDe1Fph8A1DHIRU93QbGnOM67J2QC4reK
	 4clHI9FVMpfEHDrot+zMYXrUNyUjQa0HMAJWEPaEDtrLuc1SOdi5356eabLCOt42TTCBp
	 pwRRWQeGvPvBGzCBD4PqPafOwbRA8eKICUwpCt+GpJ6l2C8xvT5vl4Me3rxTBMWkDUldS
	 aq8KiL8RxNXgBUYDhx7S3fWJj5o0653PiKQr1RcO0VutW9xMt/gSsKUuRZHXA27+beLYT
	 +fDR5X/CZfCg7QRnIhRLRu8PdGR+6ktaYlbDozeX/yzH2l4i1gh8PlxURGeQZxFIbAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798347870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HiNhxwLJNYhE2pCrWLbvKPi0dlGKOLIvmrWDhK/q5yQ=;
	b=UAnV59ihDmZBse3cR/nJJDtvFS6pAdGWWnR2lM3kCP36Vx8zEO+mh6361/9U9kyO+cP9
	 Ka1blCrjB+0oZclkzJjZ5QM1vexqqdQZiJKw5UJz/IB11PTXNjRZlX+KK6J2vTD7kHokr
	 m9NUZRFH3SbyEoo4OQDWWWeqMdwGJWMxLVuxtc9zC0x6u7LUr+qenVGhfolbDiDo1crZM
	 uIvO7cVJloQnN4rTrbbyixSgub8g0P0Z/n69omLCtQ/hVz14ugc39Y2GlNqsYnWA94T7u
	 0sdK25D64JJn3kKB4mzF0NsOM/HSB/Vwn/PywWtbjk5+K7Gwyb399ObwUSVyip1XJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aO177fQ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81978606A31A;
	Sun, 27 Dec 2026 05:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aO177fQ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66C41F000D9;
	Sun, 27 Dec 2026 05:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798347870;
	bh=HiNhxwLJNYhE2pCrWLbvKPi0dlGKOLIvmrWDhK/q5yQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aO177fQ9kzAYB27hyJaEgkA6eF5Vi7Q5R8bGfEQOGRsodBiXd30rcQWKRS9kk0zk9
	 4mDC8dTal4Obq1Ar7Bvo1Mq2/VE7ue9DkpdrFkRD358XF9xDQCQ84OXQXxW3LbHJ/X
	 2E41gmVFAZs4N7m2S1MvxTOiaKcX1IyzYBIFUfrIHZwLyvDIXuq7QFbqXZPa++rxcs
	 g5JyAILI8L59vtEOf5JaBRnxhpVfQm97S1CCBubweF2k1iV8VmHLnQ1BReUMs1nEyo
	 o7MaTDtIKnR5NA3U2ezH+ZE2c4Wj4N720GzYJ7IODuw6i5l145QVLsaQFWYLjm0Vk5
	 Kll/jGCij6RBw==
Message-ID: <sashiko-outbox-289413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 7/7] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm)
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227044623.20952-8-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
 <20261227044623.20952-8-rofikcoga@gmail.com>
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
Date: Sun, 27 Dec 2026 05:04:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: qcom: timelm: reg_ts_vcl uses PM8150
  hole/reserved GPIO 8
- [Medium] arm64: dts: qcom: timelm: vreg_l17a_3p0 min_uV off-grid and >
  2.5V UFS 3.0
- [Medium] arm64: dts: qcom: timelm: missing mdp_vsync TE pinctrl for
  cmd-mode panel
- [Low] arm64: dts: qcom: timelm: use generic regulator-* names for
  fixed regulators
--

commit eb4c885755713db251793f7e6930e3aca42c4ae5
Author: Abdur Rofik <rofikcoga@gmail.com>

arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

This commit adds the initial devicetree for the SM8250-based LG V60 ThinQ 5G
(timelm) smartphone and hooks it into the Qualcomm arm64 dts Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/b=
oot/dts/qcom/sm8250-lg-timelm.dts
> new file mode 100644
> index 0000000000000..f2fcf68804666
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts

[ ... ]

> +	reg_ts_vcl: regulator-ts-vcl {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "reg_ts_vcl";
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +		gpio =3D <&pm8150_gpios 8 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +	};

[Severity: Medium]
Is PM8150 GPIO 8 the right enable line for reg_ts_vcl?  Both
Documentation/devicetree/bindings/pinctrl/qcom,pmic-gpio.yaml and
drivers/pinctrl/qcom/pinctrl-spmi-gpio.c document gpio8 as a hole on
PM8150, and other SM8250 boards reserve that offset for SP_ARI_PWR_ALARM.

Because pmic_gpio_probe() registers all 10 offsets without filtering holes,
lookup will not fail at probe, and toggling reg_ts_vcl could fail to power
the 3.3 V rail or interfere with the alarm.  Should these enable GPIOs
point to pm8150l_gpios, pm8150b_gpios, or another PM8150 pin?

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
Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
non-"regulator-*" node names as deprecated, and smpc6-regulator also
misspells smps6.  These should use generic names like regulator-s6c-0p88
and regulator-vph-pwr, matching regulator-ts-vcl and regulator-ts-vdd above.

[ ... ]

> +		vreg_l17a_3p0: ldo17 {
> +			regulator-name =3D "vreg_l17a_3p0";
> +			regulator-min-microvolt =3D <2950000>;
> +			regulator-max-microvolt =3D <3008000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +			regulator-allow-set-load;
> +			regulator-allowed-modes =3D <RPMH_REGULATOR_MODE_LPM
> +						   RPMH_REGULATOR_MODE_HPM>;
> +		};

[Severity: Medium]
Can setting regulator-min-microvolt to 2950000 uV on vreg_l17a_3p0 overvolt
a 2.5 V UFS 3.0 flash part?  pm8150 ldo17 uses pmic5_pldo with 8 mV steps,
so 2950000 uV is off-grid and machine_constraints_voltage() rounds min_uV
up to 2952000 uV.

Because both min and max are set, of_get_regulation_constraints() sets
apply_uV, which forces a bootloader-configured 2.5 V UFS 3.0 VCC rail up to
2952000 uV when ufs_mem_hc enables vcc-supply.  Other SM8250 UFS 3.0 boards
use 2496000 uV to 3008000 uV to stay on the 8 mV grid and allow 2.5 V.

[ ... ]

> +&mdss_dsi0 {
> +	vdda-supply =3D <&vreg_l9a_1p2>;
> +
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
Is panel@0 missing an mdp_vsync pinctrl state for the TE signal?  The
lg,sw43103 driver runs in DSI command mode and enables VBLANK TE output in
sw43103_init_sequence(), while DPU tearcheck expects external TE pulses on
mdp_vsync_p by default.

Without a TLMM pinctrl state muxing the TE pin to mdp_vsync, DPU tearcheck
misses TE pulses whenever the pin is not left pre-muxed by the bootloader,
falling back to 2x vtotal wraparound or commit timeouts.  Attach an
mdp_vsync pinctrl state to panel@0 (plus qcom,te-source if non-default).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227044623.2095=
2-1-rofikcoga@gmail.com?part=3D7
