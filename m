Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654523;
	b=m6tJLlqzMBgK/sC3rO+nEsqmwDQtvX1WnRwiKijLu3t5ThyGD8BjSkLTDasIGqz1JSjQ
	 1g0OlZ6fZVzK/3p7te3sqcNQzOYKRxiLSaXISFXbo0O66hDmkbK11SGdF/pwpxs3j3QLd
	 jmpSLgRuDJf/Rli9iKeZWxk9nFA38I9Ubh8ahVN0J9hy5l0p0s2nH+xlSbtxoI/98Ffeg
	 yKZPj4tP1Ca39jW8M7s6PPSAFm5coRWdqxbGaBOhgCLV1/J8AJ/G72Geu3naNnFAdw/DJ
	 ojE20EIO5ZYd/gYpFM35FY2X03OmojWJWpcm/2hwlKbtDSx2Z196GVVJ0Cgri6EKKDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+0Zo68lHg8tzw7twaGaFEQzn4wNuDt3tGlAgle2ERT8=;
	b=J90y4DKoo10YxJEJKj9rvrthRnAnAIxYqsIv+LzKctSqUIR1O7+Suu5zUwJp1phqEXJQ
	 xEAcbH3XRu7bwhz0e4dy6BHiQf3NmSTjGL97C74QOCFe3WPVjjSvQg2Uc7AnUBknYk77i
	 Oad8nM3use1rlFikapI8qx/dNuYoY8OzpL7Tc0UFRZaiOoD1exE+pq600D7V0tXrwtTac
	 Isr75N1nMD9ggdUFQm1qG0KFEblCNAUrW/mN6PAYtLl5KYlAckgyd64vZ68L4L8KSnQIW
	 JmISzA0cyG1hBX9UlBZ+sJ5eTD+hGRpWoP5kNbubjQAZog8bCCi6UZsTebyc9Hg8IPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aY0hQ/C/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD35606A31D;
	Mon,  7 Dec 2026 14:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aY0hQ/C/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CAB51F00A11;
	Mon,  7 Dec 2026 14:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654522;
	bh=+0Zo68lHg8tzw7twaGaFEQzn4wNuDt3tGlAgle2ERT8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aY0hQ/C/UpAyMZqWuT8BFM9cY2g/FGJT1nK61hVgAwrmReWo3palTS9ads6kclkdQ
	 Z+RhZpablB2j0Xoss5XOV1L79omyHlCLsY+5pKRqEfATSrCHoKmC+hlUsbpx3qLpp0
	 zQYyc7DhDY+4l/2u7Mz37NDejLOuuekqwnhL6yeRBwoan3IyyORNy59VxHJvNoSb+B
	 6QyJ2Xj/DEEi3NnNVNiwdvJHRGRmsmJztuKLg8MoJN+N6GucKKWQyGspy39xYvPq45
	 IdQB83OxnbDxmk6oUgGkeNN/LL06p6UzOV44fD8RPU7CJRfX1tT+upBJkd2K6IiI91
	 EUwFTtfRA3OUQ==
Message-ID: <sashiko-outbox-254267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/8] arm64: dts: apple: Add MTP DockChannel HID nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Reeves" <michael.reeves077@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-7-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-7-5981a5a9700d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:42:02 +0000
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
- [Low] arm64: dts: apple: use generic mailbox node name for mtp_mbox
  nodes
- [Low] arm64: dts: apple: DTS coding style regressions in newly added
  MTP nodes
--

commit b8d42f0326e238051c7b7da320ac0fa4cbbc8676
Author: Michael Reeves <michael.reeves077@gmail.com>

arm64: dts: apple: Add MTP DockChannel HID nodes

This commit adds disabled MTP nodes (RTKit ASC mailbox, DART IOMMU,
DockChannel mailbox, and DockChannel HID client) for the Apple SoCs used
by M2 and M3 systems.

> diff --git a/arch/arm64/boot/dts/apple/t602x-die0.dtsi b/arch/arm64/boot/=
dts/apple/t602x-die0.dtsi
> index 05819755a18fe..a377912d35d2d 100644
> --- a/arch/arm64/boot/dts/apple/t602x-die0.dtsi
> +++ b/arch/arm64/boot/dts/apple/t602x-die0.dtsi
> @@ -162,6 +162,53 @@ pinctrl_smc: pinctrl@2a2820000 {
>  				<AIC_IRQ 0 857 IRQ_TYPE_LEVEL_HIGH>;
>  	};
> =20
> +	mtp_hid: hid@2a9400000 {
> +		compatible =3D "apple,t6020-dockchannel-hid", "apple,t8112-dockchannel=
-hid";
> +		reg =3D <0x2 0xa9400000 0x0 0x4000>,
> +		      <0x2 0xa9c00000 0x0 0x100000>;
> +		reg-names =3D "asc", "sram";
> +		mboxes =3D <&mtp_mbox>, <&mtp_dockchannel>;
> +		mbox-names =3D "asc", "dockchannel";
> +		iommus =3D <&mtp_dart 1>;
> +		status =3D "disabled";
> +	};

[Severity: Low]
Should these new MTP nodes follow the devicetree coding style in
Documentation/devicetree/bindings/dts-coding-style.rst to avoid
dt-check-style regressions?

In all five mtp_hid nodes, iommus is placed after mboxes and mbox-names
rather than in alphabetical order before them.  All 20 newly added MTP
nodes also omit the blank line before status =3D "disabled", unlike the
existing disabled nodes in t6030.dtsi, t6031-die0.dtsi, and t8122.dtsi.

Finally, several compatible lines exceed 84 columns (mtp_hid in
t602x-die0.dtsi, t6030.dtsi, and t6031-die0.dtsi, and mtp_dockchannel in
t6030.dtsi and t8122.dtsi), whereas mtp_hid in t8122.dtsi wraps its
compatible property across two lines.

> +
> +	mtp_mbox: mbox@2a9408000 {
> +		compatible =3D "apple,t6020-asc-mailbox", "apple,asc-mailbox-v4";
> +		reg =3D <0x2 0xa9408000 0x0 0x4000>;
> +		interrupt-parent =3D <&aic>;
> +		interrupts =3D <AIC_IRQ 0 693 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ 0 694 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ 0 695 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ 0 696 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-names =3D "send-empty", "send-not-empty",
> +				  "recv-empty", "recv-not-empty";
> +		#mbox-cells =3D <0>;
> +		status =3D "disabled";
> +	};

[Severity: Low]
Should the five mtp_mbox nodes use the generic mailbox@ node name instead
of mbox@?

The Devicetree specification and
Documentation/devicetree/bindings/mailbox/apple,mailbox.yaml use mailbox@
for mailbox controllers, as do the adjacent mtp_dockchannel nodes in this
commit.  The t6030.dtsi, t6031-die0.dtsi, and t8122.dtsi files previously
had no mbox@ nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-apple-m=
tp-keyboard-v6-0-5981a5a9700d@gmail.com?part=3D7
