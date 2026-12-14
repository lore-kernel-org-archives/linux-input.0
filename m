Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258335;
	b=WaH6/QYIM8NmDrmr2NmC3wnnUCsg3g4/2Ht8ZkRySbmsg7s9Y7cbBIiyT5f0m07aS6ZP
	 tndOz+1Wkro62/6JPVyHHkCHViljY2E760uYxHm0c2zp8PA+tf6iF7T57A19VVjxs5Ikl
	 xIzi+MKCz4LNytei05jf5Rzp0NQSq60yJZusymUJvt6H98JyzXBX0214DnouCiwrk+V2O
	 l5TDHD3KXsyPbXZwey7LA6w/NOcMQuLQBHGEFNmheWZ5x4YwSxPtdH3HqCwllXnj38Akz
	 JSWWkUtDmzGpT8i5WhYiSq3hrmH+1Cr0VICRUGnNf5NMfAC6KZk6olFUL0GE+tQTYtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258335;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i+etvXLl2JXgsKqDIOTO6Iy3kT7S5UdGDBMyjSnvVXE=;
	b=tckGqBYwl5uarEpyjOuVlMmF90zUtanOYQac7m9Xe+8q2jk3gJaelp62p+ELAa5ICHau
	 6ZJqQU5esb2kW79TtXjdH/7kjBYKZI26MbErCRoRhspAjfYAyF6k72ErvnlFVJkHEt0g9
	 LTIEvZWcT+TaP0ThFLeacOowrgBf2wOfgUB4lBYdWsBGL/t0PduHIubaGOyGSEpW9EyFo
	 Ss3Ww9lcUzDBMT2kN2JOsaqA4b8nL3IpYi0mu60DLYjtK08x2VgHSTviaT/8snrvC3BGQ
	 PQV6sW+QVArVq3C0LuqKYeJkNrxm6AJGold9LpHzcZjnLoHKZCExncP0rBCF+0Nj7sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUy4Rm9i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4DF606A31D;
	Mon, 14 Dec 2026 14:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUy4Rm9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006011F00936;
	Mon, 14 Dec 2026 14:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258335;
	bh=i+etvXLl2JXgsKqDIOTO6Iy3kT7S5UdGDBMyjSnvVXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CUy4Rm9iIsw7uau9x381sLMWaADaiMnWRYLaSSBnz9TSaMRHKMzL0JcHVkBLDjSeI
	 NWvtBJuMcgbALjrzNwKtEFnlkOPjBEHGL6MTcFiILfNyJcDWhwcakwVMvAbgwodR6N
	 PXnlGOJmC+GlPqNPZamolnPZZi9FbxY8WTbhRGZHHYTWuf4TB5BS/dOOk917yJmAFP
	 ZjSo6nScwdwe9/yjxqJejMGcEDp1FaWUj4X0q5q1WCrjeSJro3avpaFYB8mDWennLo
	 dbn0dkAEEt01CKZH/dhvEIxgkO7DBccpbLf6BhfUAxCTon1RoXAjnVHAZ8Fvb+LIh9
	 i5IK0FvhfiUFg==
Message-ID: <sashiko-outbox-268690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 RESEND 3/3] arm64: dts: qcom: sm7325-motorola-dubai:
 Add vibrator support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gergo Koteles" <soyer@irl.hu>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <8278b709bd23b2973be7809edbd2d818b3332c79.1797256849.git.soyer@irl.hu>
References: <cover.1797256849.git.soyer@irl.hu>
 <8278b709bd23b2973be7809edbd2d818b3332c79.1797256849.git.soyer@irl.hu>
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
Date: Mon, 14 Dec 2026 14:25:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: vibrator@58 missing in
  sm7325-motorola-dubai.dts
--

commit 471d43f278ec114cfdeaa4aef7ef4da698e8de20
Author: Gergo Koteles <soyer@irl.hu>

arm64: dts: qcom: sm7325-motorola-dubai: Add vibrator support

This commit adds the awinic,aw86224 vibrator node under i2c4 in
sm7325-motorola-dubai-common.dtsi to enable haptic playback.

> diff --git a/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi b=
/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi
> index 3860ab8508a09..a90407a404511 100644
> --- a/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi
> @@ -721,6 +721,17 @@ fsa4480_sbu_mux: endpoint {
>  			};
>  		};
>  	};
> +
> +	vibrator@58 {
> +		compatible =3D "awinic,aw86224";
> +		reg =3D <0x58>;
> +
> +		interrupts-extended =3D <&tlmm 47 IRQ_TYPE_EDGE_FALLING>;
> +		reset-gpios =3D <&tlmm 46 GPIO_ACTIVE_LOW>;
> +
> +		pinctrl-0 =3D <&aw86224_int_default>, <&aw86224_reset_default>;
> +		pinctrl-names =3D "default";
> +	};

[Severity: Medium]
Should vibrator@58 also be added to sm7325-motorola-dubai.dts?

sm7325-motorola-dubai.dts does not include sm7325-motorola-dubai-common.dts=
i,
even though arch/arm64/boot/dts/qcom/Makefile still builds
sm7325-motorola-dubai.dtb alongside the csot and tianma variants.

It defines its own i2c4 node without vibrator@58, leaving its
aw86224_reset_default and aw86224_int_default pinctrl states unused and
systems booting sm7325-motorola-dubai.dtb without haptic playback support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797256849.gi=
t.soyer@irl.hu?part=3D3
