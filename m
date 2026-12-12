Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100461;
	b=bI37DZOopTFtSyw611KV5LdgfImD5tRLAuhT5pylbvnxiIXRn9IY1LS+iPdcD8pSZU41
	 q2ZmqgL99jPGqZB+m47jeKEo1/Kj9pHu1LztTUoMvFxROmqqQitjc991q4nijMZB66H4/
	 sFueZaemexuvz9xL8iW5kbKk/N/5Y60LW3uXwdk3n2sKk9fX6qsbEASDjWg0Tm1u8J5B1
	 149QLtP9X5Hw6s7T0zsdV6EaQxhJQLnFEIHGSb27H5EVr+znfHk9q/1EQDBFmSV+HJByB
	 rWxrvTT6pd4py/pbjtKNJWsvjtvJM7B6Vr3AzNkssBJCEt8IwxsWxnk8xzzesY+WagA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9hwP7iLg5Yo4Ii0XphtEtlYaiZagpotug4+Mvp5D9Uo=;
	b=S4Hr4fP+hOOvQB4Pv2rWVXQId8BQdop0lgwHypzIxqC9BbhgBt7pzjx7d3IaJa+wCG5q
	 TDuwGoLMeRxohGPjbe8rTy7chX5+/HiQhRmer/p1re2lgsWVXYAVy035Ix96kjbqHdkgA
	 ckk835+G2epRBgS26TpeF2RMRBjCHPJ9b1RJL655R6oA3qXNUnkWSA24iFsSNr3xx9P50
	 /9ZCFvcipEJAEPYei8zEe6igpcLVWTMPG8TvTK/fU2jvt/ixbNp3ZGiuNgtsTZEKc9VHe
	 ELdp83GP1oXoGUGhGX8IuKkNedawB3pwz+mLq31nOepwpENTh6uD/6QYvn+aR8Ufrvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LB+hit3m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDF8606A31A;
	Sat, 12 Dec 2026 18:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LB+hit3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F11D1F01562;
	Sat, 12 Dec 2026 18:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100461;
	bh=9hwP7iLg5Yo4Ii0XphtEtlYaiZagpotug4+Mvp5D9Uo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LB+hit3mdTrmREV0DdLEnH+ESsweLaEPvtRK0V25dKg6z1hAxHsUzkwWqwzPboeaa
	 +ygDiZ25hqXTHtiZBElsgAMQ1GYa55BggYCMBvi3KPkXw66QGxdYIkKk69+5v1fXpH
	 VPAiHmJk8DG9VJXIEzvCCBwi9b2c3P8cTIGkyrHYJk34kpHNqKzQ0Q/EMj3lyJIXmF
	 J/N1D2c0x/V4QSfMxwA6nLc5uHvK+taoDqOvlm6rgc+Fq3rvGR2EARLX7DmHXCLZ8p
	 +lGjbUJoV9fnW9Rj/9/TF79QH6sLGj4tjVWGusssK/tIMIIopi7OeP3mZC4hIsB0oF
	 O6dmgPRL7jxaw==
Message-ID: <sashiko-outbox-265895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
 touchscreen support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marco Mattiolo" <marco.mattiolo@runbox.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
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
Date: Sat, 12 Dec 2026 18:34:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] Input: s6sy761: s6sy761_power_on() leaves reset GPIO
  deasserted on error
- [Low] arm64: dts: qcom: board-level I2C switch modeled on s6sy761 node
--

commit 3a873fecdef5b8bd5baeb046b748874c008697ba
Author: Marco Mattiolo <marco.mattiolo@runbox.com>

arm64: dts: qcom: sdm845-google-crosshatch: Add touchscreen support

This commit enables I2C2 on Google Pixel 3 XL and adds the Samsung
S6SY761 touchscreen node with its supplies, interrupt, reset, and
mode-switch GPIOs.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts b/arch=
/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
> index 3b788757b7303..17b09df49998d 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
> +++ b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
> @@ -21,6 +21,28 @@ &framebuffer0 {
>  	stride =3D <(1440 * 4)>;
>  };
> =20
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
Does enabling reset-gpios here expose an unbalanced error unwind in
s6sy761_power_on()?

In drivers/input/touchscreen/s6sy761.c, s6sy761_power_on() deasserts
sdata->reset_gpio after enabling the regulators, then jumps to
err_disable_regulators if any subsequent I2C boot check fails:

drivers/input/touchscreen/s6sy761.c:s6sy761_power_on() {
    ...
	/* release the optional reset line, then wait for the boot */
	gpiod_set_value_cansleep(sdata->reset_gpio, 0);
	msleep(140);
    ...
err_disable_regulators:
	regulator_bulk_disable(ARRAY_SIZE(sdata->regulators),
			       sdata->regulators);
	return ret;
}

Because err_disable_regulators disables the supplies without first
re-asserting sdata->reset_gpio, and s6sy761_power_off() returns early
when sdata->powered_up is false, a failed probe or resume leaves
active-low GPIO 99 driven high while vdd and avdd are off.

This risks back-powering the controller through its reset pin and leaves
no reset release transition on a later s6sy761_resume().  Re-asserting
sdata->reset_gpio before regulator_bulk_disable() in
err_disable_regulators would match s6sy761_power_off().

> +		mode-switch-gpios =3D <&tlmm 136 GPIO_ACTIVE_HIGH>;

[Severity: Low]
Should mode-switch-gpios belong on the samsung,s6sy761 node rather than
the bus or TLMM level?

GPIO 136 controls an external AP/SLPI I2C bus switch shared by
sdm845-google-common.dtsi across both Pixel 3 (ST FTS on i2c2) and
Pixel 3 XL, and s6sy761_probe() only asserts it once without storing the
descriptor.

Encoding board-level bus routing in the samsung,s6sy761 binding leaks
board topology into a generic controller ABI and ties GPIO ownership to
driver probe lifetime.  It also prevents sharing the switch with Pixel 3
without duplicating a non-IC property into other touchscreen bindings.

Handling this at the bus or TLMM level instead (for example with
output-high in switch-pins, as sdm670-google-common.dtsi does for
ts-switch-pins) would avoid extending controller bindings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-crosshatch=
_touchscreen-v2-0-fddfb2c4ab62@runbox.com?part=3D5
