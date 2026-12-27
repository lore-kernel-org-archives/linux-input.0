Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356183;
	b=XOpDSLzzZ77J2YVh9/M5ytXvarOTiWV1bIjNY/jfNsJ2zGsGtJQAqT+TKuo6ZV63WOEA
	 x1+nXgib1be9dmdBastou1xAkQ13uagh1mNbH65Be/lOUwh+i5F0vB5EMUVk5E7lSci7c
	 rrc5jNpMN6hTuj1EbFOE6eaRNvlMkYTyeTt8+bY/bD4Xl2rC3umcaQYIjCcKuK2k7m2ig
	 j21cprW3WmCA0G0T5+YDdWyASsY1Nr9xyalTRELheJPDoiK8Rg63xxDW4846qYVFGbBJ1
	 diNTWVh4m84sM3+oGoSvSk12CThYljZqVCzIVEbfnDj4OAJN1gF2mN1QoojWeY8WBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HE2H85nJEGnVfv5kUppsYNCeITlz81KhqMI2ZJLKV1w=;
	b=QGXtB3KLdWSclwslCun3jd3MQ3949JyW+EwwyzLCXTTvqxYk1ffEOQHjiRxYaW3BKo8a
	 UIoYiONmnoCbPngGh54zq+BYRot3KWvuh7zezW0GR/Qcn9Mdqcf3x8i2dxbd/M/Wx4cQq
	 yH2rG506wVd4wRYb6LXTM7xis8DshjPiJMq4L7EDcZbN37VrZHalOEVfL+TxasR9MrkmM
	 IJE10WI/1kv5GynusBbBNaZ6inkLmPzCiO9rcmVwb2dNVdYqrPuz6f3sL7NY6IJGu+LL1
	 8lJv3WMd2crL9Gfp717W+u+F84AU5o2Wi6+jSVQ6ojpQ5HqgXSZOIBBpKBFFPwHzyig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8m0HDdg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E98606A31A;
	Sun, 27 Dec 2026 07:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8m0HDdg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CC01F000D9;
	Sun, 27 Dec 2026 07:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356182;
	bh=HE2H85nJEGnVfv5kUppsYNCeITlz81KhqMI2ZJLKV1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P8m0HDdgAXzT4Ujw9BV3z5O/mQFOIxyujRI7ClGIocTdCxpByAvUj9TjAX9rP7AET
	 EEsupqDh0ra8solTJrRFEZ8ZP4drBbI5RI8MBt/Wz74sEq6pZfNeOLo/312JaTdUAo
	 9Oekq5HMq3HRWt2ZtZ5F0+Ko0OfEGGv0PM0qGF4OliSQQTS/9jJjI41paq+ohnID15
	 5e6HHQGVncZ9vEOoMCKEOpw/LfaL1CK5pY8kHO3gMDtfgzE1vJO4JQuWBvujIkLfo4
	 HZEiJTPAPiQTym9HLAK99h0fV44hq1uYkDEl2WasmS/7wJIZ9UHSwRb6w/41zNLnV9
	 s4GLO0XUrPYmA==
Message-ID: <sashiko-outbox-289455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 6/7] arm64: dts: qcom: sm8250: move usb-role-switch
 to usb_1_dwc3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227071544.11513-7-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
 <20261227071544.11513-7-rofikcoga@gmail.com>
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
Date: Sun, 27 Dec 2026 07:22:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: missed qrb5165-rb5.dts cleanup and wrong
  commit message
--

commit 8368abe96284f06bf8c9bf95f846104722a5c069
Author: Abdur Rofik <rofikcoga@gmail.com>

arm64: dts: qcom: sm8250: move usb-role-switch to usb_1_dwc3

This commit adds the usb-role-switch property to the usb_1_dwc3 node in
sm8250.dtsi and removes it from sm8250-xiaomi-elish-common.dtsi.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/q=
com/sm8250.dtsi
> index f975c2183269a..51899cb144516 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
> @@ -4231,6 +4231,7 @@ usb_1_dwc3: usb@a600000 {
>  				snps,dis-u2-entry-quirk;
>  				phys =3D <&usb_1_hsphy>, <&usb_1_qmpphy QMP_USB43DP_USB3_PHY>;
>  				phy-names =3D "usb2-phy", "usb3-phy";
> +				usb-role-switch;

[Severity: Low]
Should usb-role-switch also be removed from &usb_1_dwc3 in
arch/arm64/boot/dts/qcom/qrb5165-rb5.dts?

qrb5165-rb5.dts includes sm8250.dtsi and sets both dr_mode =3D "otg" and
usb-role-switch under &usb_1_dwc3, so adding usb-role-switch to
sm8250.dtsi leaves a redundant property there.

This also contradicts the commit message statement that all other
existing sm8250 boards override dr_mode to a fixed role, so the commit
message should be updated accordingly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227071544.1151=
3-1-rofikcoga@gmail.com?part=3D6
