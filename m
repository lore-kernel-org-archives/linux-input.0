Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047962;
	b=nxOnCXm0tv9/bObQLesmp+ZfxPXAlgyWou3rtRORBQ/zWF/6j5LslhMmbc0Xc+BM7+Wn
	 xmGM2fLcjvuGDZh03aJMJahh/3zd2D57Pg4oEDekhK0kWYf2hXzEDi0A/0M95WYqwMt8G
	 m+/Sy10YZ0uJn6f25nSQmbH9sO+FRNVGWmlpGlxFzz1g6zaIN26/IDnbYTizk9hBhw6gt
	 DklV+fdSf5gAV0Lxp8T9TzkY5d/Oluq23YGU/rJ6gUluztnkeco1hnn8wOHgRFukz6L4H
	 CF5+ZneQ5d97oKd+9Z7BDLGfrqWqzawoj7XY/S2uzKCREKA4HSohNEnMMQ+qsJRQy/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GsmKdByh0XKIBScXmwMxaNKfu2NkSKIzJ0Ijz4w22Ow=;
	b=0y9co8w31rqvpM0qbGSAQrv9GU3gYyf3XD2PJVVoEqMtNX5SqvPCyz0wS0noLwctnRN0
	 fBwncs7lJQliin8st9r2OPGvvOJIeyED8yU55fjwDc7lO/Z/NRQtv8jFZacOxhvXAQB/A
	 rRu2SWCrYSHcxURqyAgT3Ds9+p2Ib/ijR6y2LYTPCf8DwX5olVfkjX+fPfO3sYafxTZfQ
	 eos/9k2PFG/+yZ5ppPH3bzo0gL+A2pSnM+Dtr0Kx3QfqRUFz6LqBnYygyGMjLUOzKMatn
	 CJa/yB9wYwY/tHAgY/FCcP1EvXxQekWGq14TxkEdWLYbjmIijBoarJ4BVL560qyq6nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oq+r9WkN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7353F606A31A;
	Sat, 12 Dec 2026 03:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oq+r9WkN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92B91F00936;
	Sat, 12 Dec 2026 03:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797047962;
	bh=GsmKdByh0XKIBScXmwMxaNKfu2NkSKIzJ0Ijz4w22Ow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oq+r9WkNb+Ir2chMO6FNOQv1XyhCUMnrGYk+x3FsGcCdBLtiLIfa5zBnDhoU3Q4h4
	 SEGwIoiyuEYwehmsMGzSNtUcxYlIc8M4sibh7+XVhgzCvTqQ8y2TLNeikvs3Z6B8Ix
	 oBMFD4rMXWDcSvIm5wlqUFxwYc2NOC4Dq+3z4XCkMYfTKjr3dSUJCtm+fPzZMv6TMM
	 qTRcoqd2UIla5VAnpFSeDs0bLUVELpSKsKuM12IG2Gjt3HGJAgw4wvsQ1r6+mQiBsb
	 F/rumLVcr9nqmpJLMQQYebWgwm7ExFbd5PdiAwjmCzdZvk7ihpQvdw3K/p+z060ttj
	 5mgjq2Wtt/8bA==
Message-ID: <sashiko-outbox-264974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm)
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212033807.32422-7-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
 <20261212033807.32422-7-rofikcoga@gmail.com>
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
Date: Sat, 12 Dec 2026 03:59:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: qcom: timelm: missing mdp_vsync TE pinctrl for
  cmd-mode panel
- [Medium] arm64: dts: qcom: simple-framebuffer omits display clocks and
  power-domains
- [Low] arm64: dts: qcom: use generic regulator-* node names for fixed
  regulators
- [Low] arm64: dts: qcom: bias-pull-up without output-low on active-high
  WLAN_EN
--

commit 4d54a44f4cfe77f7c1a6897eba23c3b905c997a4
Author: Abdur Rofik <rofikcoga@gmail.com>

arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

This commit adds the initial device tree for the SM8250-based LG V60 ThinQ
5G smartphone and hooks it into the Qualcomm arm64 dts Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/b=
oot/dts/qcom/sm8250-lg-timelm.dts
> new file mode 100644
> index 0000000000000..8d49c82f7f8b0
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -0,0 +1,829 @@

[ ... ]

> +		framebuffer@9c000000 {
> +			compatible =3D "simple-framebuffer";
> +			reg =3D <0x0 0x9c000000 0x0 (1080 * 2460 * 4)>;
> +			width =3D <1080>;
> +			height =3D <2460>;
> +			stride =3D <(1080 * 4)>;
> +			format =3D "a8r8g8b8";
> +		};

[Severity: Medium]
Should framebuffer@9c000000 specify the display clocks and power-domains?

Without them, simpledrm leaves the bootloader-enabled display resources
unreferenced.  With gcc-sm8250 built-in and DRM_MSM modular,
clk_disable_unused() gates gcc_disp_hf_axi_clk and gcc_disp_sf_axi_clk at
late_initcall_sync (and mdss_gdsc/MDSS clocks if dispcc-sm8250 is built-in).

That blanks or freezes simple-framebuffer output until the native MSM DRM
driver takes over, or permanently when booting without it.  See
sm8250-sony-xperia-edo.dtsi for the SM8250 display clocks and MDSS_GDSC
power-domain properties.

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
Can these fixed-regulator nodes use generic regulator-* names, such as
regulator-s6c-0p88 and regulator-vph-pwr?

Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
node names outside the regulator-* pattern as deprecated, and
regulator-ts-vcl/regulator-ts-vdd above already follow that convention.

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
Is panel@0 missing a TLMM pinctrl state for the mdp_vsync TE pin?

panel-lg-sw43103.c runs in DSI command mode and enables VBLANK TE output,
while dpu_encoder_phys_cmd_tearcheck_config() expects external hardware TE
sync.  Because mdp_vsync is an alternate TLMM function on SM8250, nothing
muxes it without a DT pinctrl state.

If the bootloader does not leave that pin pre-muxed, TE pulses never reach
DPU INTF_TEAR, causing tearcheck to fall back to 2 * vtotal wraparound
(halving refresh rate with tearing) or commit timeouts.  Attach an
mdp_vsync pinctrl state to panel@0 (plus qcom,te-source if non-default).

[ ... ]

> +	wlan_en_state: wlan-enable-state {
> +		pins =3D "gpio20";
> +		function =3D "gpio";
> +		drive-strength =3D <16>;
> +		bias-pull-up;
> +	};

[Severity: Low]
Will bias-pull-up without output-low assert active-high WLAN_EN prematurely?

really_probe() applies wlan_en_state via pinctrl_bind_pins() before
pwrseq_qcom_wcn_probe() requests wlan-enable with GPIOD_OUT_LOW.  If gpio20
starts as an input, enabling MSM_PULL_UP pulls WLAN_EN high before the
QCA6390 supplies are sequenced on, and leaves it high across probe deferral.

Once pwrseq_qcom_wcn_probe() drives gpio20 low, msm_gpio_direction_output()
also leaves pull_bit set against the low output.  Using bias-disable (as in
bt_en_state) or adding output-low avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212033807.3242=
2-1-rofikcoga@gmail.com?part=3D6
