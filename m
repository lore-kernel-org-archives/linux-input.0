Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345447;
	b=KQOsUScijLRi4mvcOdzz/t2Z8YenfQuHwbK6+i3TvzEm0+e6NuWt5xpa0mvdM/1ADzHq
	 C4mVqgu1UMvd9nhAhYKg2RqVdT3Y6E4mCEYdVUTrqjmeY0JCLI8s/LjGoY9Rd+8yEDUds
	 mi1rFv1TU0q4Hdq66gAUhjfwK2sVbIwo7Q0FTlWtVMgOfo0occLR+V5JQoqWV5eOEaHhK
	 kEMoBGyUhyiqEC0xCRnoLSCnDNgA9VkvbVeIzOg7RKGe9bleA08prn+FsHtbrftjoqDDu
	 VgYEInbev1fFWKvfaeBzQLjHth1UYfkschJOz/ro7seaKi/gi9X6/I7A5qqDQeRgkgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vjIYkfK8+/YsOffV41XE2sZHDVdeXKZ7lx2vIXuO9fg=;
	b=WIBv8Q98F5rQf5TAXhIHDOG/LuVpE6GQavZyW0wQIzv1QiOcbzqGFFXgvKx4+MbhnTj5
	 vQrX2g5F0EIaMgpMymY4Vc5vBJqlQU8I+VdKjCuU2mNtHDks8AvdjkELpMIsr25tZsKgM
	 gDJ5lermhcjYFszNlO2MBT+9JRq1dEy29F808o/2G9XOfyh2GaOlbWH+iRMyKb895K4vg
	 1A9Xdmh0Ii6kiqiT1rd0aDgrJ6OFnIGSAB7AJ5r7TGRvZ131Wuq1Ok7GN0ecm0PecGRGg
	 A4AGB8T+Yhek91xcJBtAQkNAYhUC9caXfmunhq+SntcRn1p9XDVGB+mIAVD5l6ZlZJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtLbatf4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39621606A31A;
	Sun, 27 Dec 2026 04:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtLbatf4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227E01F000D9;
	Sun, 27 Dec 2026 04:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798345446;
	bh=vjIYkfK8+/YsOffV41XE2sZHDVdeXKZ7lx2vIXuO9fg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dtLbatf441ALfIJIm512QTnW4xD0K7lroiiwGGiT1OyBFVhyFP8nUVY3vowbxsuJD
	 0d1RYhxHgokaxX6kq+Mq8lThB0LTCUxwo/YQ5dkDBSnVFrQlG6H4KdQ/i58USoE/7s
	 wwrEWK23/62PyLmTiQo6iPZCl8tqgOaJoEpxM8XVwGrLoV71+/ne6xqiQzGTahzBwf
	 +pc/KiqcTItD+rYvq1gonyuOWbmb6l6eMBBHPKt5vJc4FFcW29oUPJbsE4WWbHACh8
	 RtF2XmvUTXQxoKXALedL5Q9/XmMWxdGsmCiqOZReTGfFzvlS1lZDx4/zUFx4mbZUpJ
	 tBK2Ce2Kty0vA==
Message-ID: <sashiko-outbox-289396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 48/48] arm64: dts: qcom: apq8016-sbc: Switch to the
 new PM8916 bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-48-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-48-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:24:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: apq8016-sbc: nested pm8916_mpps breaks leds
  pinctrl probe
--

commit d377863f813ba9827e8cacb8dba885ec539c4954
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: apq8016-sbc: Switch to the new PM8916 bindings

This commit switches apq8016-sbc.dts from msm8916-pm8916-legacy.dtsi to
the single-node PM8916 binding in msm8916-pm8916.dtsi, updating GPIO
references, gpio-line-names, and pinctrl nodes accordingly.

> diff --git a/arch/arm64/boot/dts/qcom/apq8016-sbc.dts b/arch/arm64/boot/d=
ts/qcom/apq8016-sbc.dts
> index d3520696168f3..f442ce6a08ae1 100644
> --- a/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
> +++ b/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
> @@ -5,7 +5,7 @@
> =20
>  /dts-v1/;
> =20
> -#include "msm8916-pm8916-legacy.dtsi"
> +#include "msm8916-pm8916.dtsi"
>  #include <dt-bindings/gpio/gpio.h>
>  #include <dt-bindings/input/input.h>
>  #include <dt-bindings/leds/common.h>

[Severity: Medium]
Can nesting pm8916_mpps under pm8916 break the leds node pinctrl probe?

In msm8916-pm8916.dtsi, pm8916 is the fwnode for the pm8916-gpio pinctrl
controller, while pm8916_mpps is its child node.

If leds probes after pm8916-gpio registers but before pinctrl-spmi-mpp
does (for example with fw_devlink=3Doff), dt_find_controller() walks up
from pm8916_mpps_leds past the unregistered pm8916_mpps node to pm8916
and returns pm8916-gpio instead of deferring.

pm8916-gpio does not implement the MPP function "digital" used by
pm8916_mpps_leds, so pinmux_func_name_to_selector() returns -EINVAL.
pinctrl_bind_pins() propagates -EINVAL as a fatal probe error instead of
-EPROBE_DEFER, leaving all six board LEDs permanently disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D48
