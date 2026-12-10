Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872156;
	b=2ilbQROEGawNNeT4eHBQbbojwZnBHOWDME91l/7dsmSqNmb+lbTDN/Fv4dhlsTsdTJaL
	 Nfrc24n1r89XqkPUXxjWkkmgU4uq5q0mhpGviXHdTZizvgTXiEtzDQNdpUW3lmmrkCWpz
	 6pJcSFw84BT7UvAnioMc4AfI8FLDwKh15BLsHggseIzoHnvX/HQr6+KHGmxrJjrf0vc59
	 xtaXfCs37EuozlBPe4aGHlppRvT6mg0+mkzvONp70uN6NYb/+ZzNFf5m4Jrmh+59nT9R5
	 VLO6WIMHc/Kx9WIymkJssAlbsEwZrf1WFBA/mfTQ5Po7ESSHm0vbEMBLffMBrWtgwew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f8zFCDP/1k+Dutd4zyMvVOBWtqcSQIn0pPnZYPvqcFM=;
	b=RtUNXOtaCpkuoj176DtP8JxMml+XorKoFIsyUImtWtcstlOtGN3tV9BH2mCMPLUa0mgf
	 8AEzruus2AC247wZHp1BSOdJPt8YadD3ZRA1zapiwNsG9EgYjyCpXtvZ4NskDdORdTAC2
	 8SPMsU818AdGeQVjbCUcQ6Y43Z+16yjdgQlBM8fgKSik8F5cYDlIveFmCeOmsm8pzxDOw
	 glMHI9UKTHc1kOZHRUVZQ9DhQbqtMcqcFfJMtAo/xBLpoK7jBGYKLSnmkoYNbUdvyRwGW
	 j8Ti7IdlNLlTOK4D4AalHwLegmPzey9qsFvSAA+NOFTM1gVr/x3PPmMkHH1PHNW0b3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VK9y12oF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920C5606A31A;
	Thu, 10 Dec 2026 03:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VK9y12oF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4271F00936;
	Thu, 10 Dec 2026 03:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872156;
	bh=f8zFCDP/1k+Dutd4zyMvVOBWtqcSQIn0pPnZYPvqcFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VK9y12oFzfbfeEJtaM+D+McrmzK4Zz/b+0iBJ7h/uWQqTnzhUZN0oieEv/7q3G/Ez
	 H1ScjH6UIY1UMrzGV6K9JyIZiART9W08s/1VTDuzDI/LpvkDZ1qpSFlFsYgkG/OELo
	 YHkXFd7g3rlOMR/P0rGCmo91zqmGH6t8/Ptb41Ga8ycICGuooGNwwJoR3rayllJJXx
	 qRSrRVati9xrt8WD/Zm5mMzPY44ssCgXaER3VuCe7ZVtWi81kidhLtAXqlzxAdJ4W7
	 VFeXMd4MD+CQ6cbO3hKct7zUHvZwCOVcu3XRYP0udLlVvL3B8U5LHZZpZpQSQl4RWG
	 YXJ7i0n/amXNA==
Message-ID: <sashiko-outbox-260046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: sm8250-elish: describe the board
 keyboard MCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jianfeng Liu" <liujianfeng1994@gmail.com>, linux-input@vger.kernel.org, linux-usb@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210025628.3190701-5-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
 <20261210025628.3190701-5-liujianfeng1994@gmail.com>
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
Date: Thu, 10 Dec 2026 03:09:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: keyboard@1 pinctrl-0 triggers
  desc->mux_setting UAF
--

commit 6cb84407c432212378e79731b8bfc0037323ea4c
Author: Jianfeng Liu <liujianfeng1994@gmail.com>

arm64: dts: qcom: sm8250-elish: describe the board keyboard MCU

This commit enables the second USB controller in USB 2.0 host mode on
Xiaomi Elish and describes the onboard keyboard MCU, its shared-GPIO
fixed regulators, and its pinctrl states.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/a=
rch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
> index 945127dacc822..289459eaa6012 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi

[ ... ]

> +&usb_2_dwc3 {
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +	dr_mode =3D "host";
> +	maximum-speed =3D "high-speed";
> +	phys =3D <&usb_2_hsphy>;
> +	phy-names =3D "usb2-phy";
> +
> +	keyboard@1 {
> +		compatible =3D "usb3206,3ffc";
> +		reg =3D <1>;
> +		interrupt-parent =3D <&tlmm>;
> +		interrupts =3D <83 IRQ_TYPE_EDGE_RISING>;
> +		vddh-supply =3D <&vreg_kb_3p3>;
> +		dvddh-supply =3D <&vreg_s4a_1p8_mcu>;
> +		pinctrl-0 =3D <&keyboard_mcu_default>;
> +		pinctrl-names =3D "default";
> +	};
> +};

[Severity: High]
Can attaching pinctrl-0 directly to keyboard@1 cause a use-after-free on
desc->mux_setting?

Two devices share this node without of_node_reused: the platform device
created by onboard_dev_create_pdevs() and the enumerated usb_device
assigned by usb_alloc_dev().  Both run pinctrl_bind_pins() during
really_probe() and allocate separate pinctrl_setting objects.

Because keyboard_mcu_default selects function "gpio", pin_request()
allows the second request, raising desc->mux_usecount to 2, and
pinmux_enable_setting() overwrites desc->mux_setting with the USB
device's setting.

When the USB device disconnects or unbinds, pin_free() decrements
desc->mux_usecount to 1 and returns early without clearing
desc->mux_setting, after which pinctrl_free() frees that setting.

A subsequent USB reconnect then dereferences the freed desc->mux_setting
in pin_request().  When the platform device later unbinds,
pinmux_disable_setting() sees a mismatched setting, logs a warning, and
leaks desc->mux_usecount and pctldev->owner.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210025628.3190=
701-1-liujianfeng1994@gmail.com?part=3D4
