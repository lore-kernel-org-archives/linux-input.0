Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422978;
	b=T7zNcFK4JLUs8HHg1J/1a2CCK3zVOd1OttO4Zs09xzV/Z40kTlcRYJXH4WsAkDF/mWWY
	 k7Bcj0O+CLdDCSUwCzO2UbwmzK9vKtGZouLgctL01gGntETvINVPULXHoMsNYUoJ8LuhN
	 chiX9lN6y5oyrQ2WHU3F/cWlPLEtCCN3ZGkN59w285nYGFubQs8IapVxq3EM/Fv3r3Jad
	 L4w53oCcsdd7w2eLRbCe36lQObTcAzbnYUvfeR9BkbMeQR9BGTJTfeBA+FcSqVU4Nm1ES
	 B9p54VXx/yxaGqTDu7xGfRpqm+o2UIQLOr3V0nLTIeGtT+4JpKVsAelj3fRrFWiofYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xr8oCNv713f/bFyhEVwnLLFIybuP0+ih2L2kxh+ymBk=;
	b=lckxxieNLwD8KR43/LSu36FXX2sNPT1uB42OTFsVuinC99g6f6mwdyVmxHmLl4SYIuK5
	 2JyjA1cc6iLvCgxhmkv41GXdsJnWJWLoWUiIs3rPS6zh27L1L63f7Z+iIe23HxEi8g/Ft
	 2fxB3+zqDDFz71uTjVq9NWejtx78cLDOkb/XW4vaIROWSGfFrGuvsdiqAmDXKT7vg8U6a
	 YN6ShR2a++yySbYGVIPE+Kb3a5tpyPVgrCx+irAKBUuSXU/gWcSya/LEaMuN4m/s/L+Fb
	 XFP39Na1Yy0IQzL+7/Veq3gCKgUfh7EWbc8Sapfxhrns63Wtp7Ljd0RrPmnFyt4cHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdEdN49z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3779606A334;
	Fri,  4 Dec 2026 22:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdEdN49z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000D61F00A07;
	Fri,  4 Dec 2026 22:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422978;
	bh=xr8oCNv713f/bFyhEVwnLLFIybuP0+ih2L2kxh+ymBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WdEdN49zdXfWQB4ZHNGZn2yOn4pdYnhjip76CCoofq/sFJiSTMBIHvYACsknmOfPZ
	 ZngsfIvTfFwIgqHTtL9zOnC958WfS98p3JWhkR4TkF7UoT1kqGHo9B9bZ8trR7dpfP
	 BjFVcXOoVssyDzHHud8lWdQ5w6Y/Z8hL2/myPUqCgY3GE+r5+MJHnl3IwyrMWl1/kI
	 p5GJ5fBgmhE8077jodke4KNf5thFilnd7/XJM8Cm8lWXhWtSLb2qbGcHK0QcdF1Lpy
	 Ee+vjdAb1vOYmDd/fLJm6GZWXPyctodyT7ewf+xzy752ECYwutrd2UaCpb/EGBdaAg
	 5VORUVQTtdAHA==
Message-ID: <sashiko-outbox-250749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
 touchscreen support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Mattiolo" <marco.mattiolo@runbox.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261204-crosshatch_touchscreen-v1-5-9f76ff10eab1@runbox.com>
References: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
 <20261204-crosshatch_touchscreen-v1-5-9f76ff10eab1@runbox.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:22:57 +0000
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
- [High] arm64: dts: qcom: crosshatch accidentally deletes mdss disabled
  override
- [Medium] Input: s6sy761: s6sy761_power_on() leaves reset GPIO
  deasserted on error
--

commit 64cc994b433a5ec33a076729ba6ce3a2c5dbc02b
Author: Marco Mattiolo <marco.mattiolo@runbox.com>

arm64: dts: qcom: sdm845-google-crosshatch: Add touchscreen support

This commit adds the Samsung s6sy761 touchscreen node on i2c2 for the Google
Pixel 3 XL (crosshatch) and removes the disabled override for mdss.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts b/arch=
/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
> index 2a81ca1d00b1b..7550a0b1041dd 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
> +++ b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
> @@ -26,9 +26,26 @@ &framebuffer0 {
>  	stride =3D <(1440 * 4)>;
>  };
> =20
> -&mdss {
> -	/* Disable for now so simple-framebuffer continues working */
> -	status =3D "disabled";

[Severity: High]
Was removing the &mdss disabled override accidental?

sdm845-google-common.dtsi enables &mdss, while &dispcc remains disabled in
this file.  Because &mdss depends on &dispcc for its power domain and
clocks, msm-mdss repeatedly defers and fails probe at boot, delaying
sync_state() on mmss_noc, mem_noc, apps_smmu, and rpmhpd.

> +&i2c2 {
> +	clock-frequency =3D <400000>;
> +
> +	status =3D "okay";
> +
> +	touchscreen@48 {
> +		compatible =3D "samsung,s6sy761";
> +		reg =3D <0x48>;
> +
> +		interrupts-extended =3D <&tlmm 125 IRQ_TYPE_LEVEL_LOW>;
> +
> +		pinctrl-0 =3D <&touchscreen_default>;
> +		pinctrl-names =3D "default";
> +
> +		reset-gpios =3D <&tlmm 99 GPIO_ACTIVE_LOW>;

[Severity: Medium]
Does s6sy761_power_on() leave reset_gpio deasserted on error now that
reset-gpios is wired up here?

In drivers/input/touchscreen/s6sy761.c (added in commit "Input: s6sy761 -
Add optional reset GPIO support"), s6sy761_power_on() deasserts reset_gpio
before the I2C boot checks, but err_disable_regulators does not re-assert
it:

drivers/input/touchscreen/s6sy761.c:s6sy761_power_on() {
    ...
	/* release the optional reset line, then wait for the boot */
	gpiod_set_value_cansleep(sdata->reset_gpio, 0);
    ...
err_disable_regulators:
	regulator_bulk_disable(ARRAY_SIZE(sdata->regulators),
			       sdata->regulators);
	return ret;
}

Because sdata->powered_up remains false when s6sy761_power_on() fails,
s6sy761_power_off() returns early too.  On an I2C failure during probe or
resume, the active-low reset line stays driven high while the supplies are
off, risking back-powering the controller.

Should err_disable_regulators assert sdata->reset_gpio before calling
regulator_bulk_disable()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-crosshatch=
_touchscreen-v1-0-9f76ff10eab1@runbox.com?part=3D5
