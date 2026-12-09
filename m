Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836311;
	b=bNZp0VAbGGikpPT5qlboroDecOc2aXTxOjr4+GMGavXEPjaBnwCRYzThtpTOGL2WvgtE
	 ro3tNGBUYyiMDSsfKLUJQFpc1v/LKCEQ7DHCwF4bYHG3UOnQyQCa23XiRjZZY8FbxwXCp
	 pbiQj7cHUsVzdewmQ1EcU8s5odBw7N0E5bFaUvjmqWIKKYNZ5plJ8A03/LqUTRTlQcQwe
	 1ZzzEichoXoxn8+/u9jbVMRtaaLRh1D7i1rz6sVLL1P4s4N0tA5DeZPw09t3OqrhB7H4B
	 3fXlLov0cHE3DlFJo3nYKCZB/gzQbnXrz120mroL9dFjbQk9OZ7SQZmBVWG7qI3jZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tZ73aHuJDOEvec36VUVbG7vXvKF9ByhLh4bflay0Jqg=;
	b=xoEFkkar6HHGHJsuyjVY/b+HdZR015gCnp/hHQcBztAPPjMnwDSlaj7/kUPLhCc1GGOy
	 iLEu0FiRFRfoj298k9+F2LuRYjPfEa9/aQlFj9F+Cg9a0jKV6LTJKQU8q0Klr7xi+d0GO
	 I4S7AijfkOw7eP+Sy6aEhjF22SwNzcBphXjUCeCaiGdSiipSUwH0mQWjCBcd8V+QP3L3n
	 3H4rCekOeqf3eRpqIvEn44sJpAsbfasPoblXkV58BAqJmu/Z4vFJOQ60k+zXGHGwe9jnB
	 qeaAn3pfhsIW7NGDRwVr85uJTKyUS0zNGeQ23WxGpyrbfdO7IgaW3DT/Pav8XsqoyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7H3BvJ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642CE606A336;
	Wed,  9 Dec 2026 17:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7H3BvJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050E51F00936;
	Wed,  9 Dec 2026 17:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836311;
	bh=tZ73aHuJDOEvec36VUVbG7vXvKF9ByhLh4bflay0Jqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E7H3BvJ2YWaK4gfXaMiffq/H3iSvv7qS3qigIgME0m8Phd6mGOGnbTH5n/YKAICyo
	 USorfYvgnXHP2+AxuHbrmsUyXje+CQ69qPi89BYRRhVlDLRGvXJiKih1Q6ldgCBDcl
	 rt+ZU07YYdl2DHcStrLo6AZ2wcqLLFUm27ZprFlr2OvJOMCCjHylcuxXE4TtpEtCrD
	 8lzKlmjD14lh1ZhoE6rtqlyzty2CoACshTiXlbV9bRmqsvAkEKiqxYMOyERoJEocOp
	 rgWsXrNtmmQtZjCk+g/BqMUS84UbGEOSKLAQV/hb2+2GjwpTRfmyjXHPadfqmQbYGw
	 KEP87PxgPa3gg==
Message-ID: <sashiko-outbox-259247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sdm845-tama: Declare
 touchscreen as a panel follower
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209-topic-rmi4_panel_follower-v2-3-726a9bfd2041@oss.qualcomm.com>
References: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
 <20261209-topic-rmi4_panel_follower-v2-3-726a9bfd2041@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 17:11:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] input: rmi4: rmi_i2c_panel_unpreparing() suspends
  already-unpowered device
--

commit 881a85e108f9d3efc0cecb1d2a074a66741eaca3
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

arm64: dts: qcom: sdm845-tama: Declare touchscreen as a panel follower

This commit replaces the fake incell-supply property on the Xperia Tama
touchscreen node with a panel reference so it uses the drm_panel_follower
lifecycle instead.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-sony-xperia-tama.dtsi b/arch=
/arm64/boot/dts/qcom/sdm845-sony-xperia-tama.dtsi
> index f13ed815c3187..678727326c6d5 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-sony-xperia-tama.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm845-sony-xperia-tama.dtsi
> @@ -443,12 +443,8 @@ touchscreen: touchscreen@2c {
> =20
>  		interrupts-extended =3D <&tlmm 125 IRQ_TYPE_EDGE_FALLING>;
>  		vdd-supply =3D <&vreg_l14a_1p8>;
> -		/*
> -		 * This is a blatant abuse of OF, but the panel driver *needs*
> -		 * to probe first, as the power/gpio switching needs to be precisely
> -		 * timed in order for both the display and touch panel to function pro=
perly.
> -		 */
> -		incell-supply =3D <&panel>;
> +
> +		panel =3D <&panel>;

[Severity: Medium]
With this enabling the drm_panel_follower path from commit
"Input: synaptics-rmi4: Support drm_panel_follower", can
rmi_i2c_panel_unpreparing() call rmi_driver_suspend() on an already-unpower=
ed
sensor?

After initial registration sets rmi_i2c->transport_registered, a later
rmi_i2c_panel_prepared() failure (such as in regulator_bulk_enable() or
rmi_driver_resume()) disables the regulators and leaves rmi_i2c->powered
false.

Because drm_panel_prepare() ignores follower errors and leaves
panel->prepared true, the next drm_panel_unprepare() still calls
rmi_i2c_panel_unpreparing():

drivers/input/rmi4/rmi_i2c.c:rmi_i2c_panel_unpreparing() {
	...
	if (rmi_i2c->transport_registered) {
		error =3D rmi_driver_suspend(rmi_i2c->xport.rmi_dev, false);
		if (error)
			dev_warn(&rmi_i2c->client->dev,
				 "Failed to suspend device: %d\n", error);
	}
	rmi_i2c_regulator_bulk_disable(rmi_i2c);
	...
}

Since rmi_i2c_panel_unpreparing() does not check rmi_i2c->powered, it runs
rmi_f01_suspend() a second time while the sensor is off.  That issues I2C
writes to the unpowered device and overwrites f01->old_nosleep with 0,
clobbering the saved nosleep state.

Returning early in rmi_i2c_panel_unpreparing() when !rmi_i2c->powered would
avoid suspending an already-unpowered sensor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-topic-rmi4=
_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com?part=3D3
