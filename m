Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655351;
	b=DSfnAOqlw2Eb9OTe8vJqduaivb/Y1z4IBR467trIDB16ozf3XS9so7FmCTO1d6fRLE7b
	 u8ywAkAVtg+OvdivaUxUZ87f2ucu37LY2PYqZPmsJi8ZEL0GFhhurfYsF8LbFdpqri0SC
	 HtSAhYRBGkg6gUijrzOqzdA5xK/XmecIMJme/dYvkp/zn4gxwtWo69Hpcg3/Gkm5ikRJq
	 cPH8trRmZfxcL42XbbYPds4TFR1jhlFYPEgJsUwkFmDjDEFT2Ho6n6kAvPySDfWm52p1s
	 ylx56PopPs42rvTU31CXvGnfSW13wXWAxBVTBImWhSlaEPZmlcRC0DYm+6WNKNRQyEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655351;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SraIQVUcJSNZZSkX+m7lcKA5gKc8/eTJ5elu3/+5aAs=;
	b=w3AAx7KTmB3SNvLZdW7Wx1jvsQztI9UJ392pfrgvDtU9gAcJtn3iZaNwa8CTpx2kXju4
	 kJjs290FRqAteVn46cdHGC+V1cMeCb+mU24ovQ9W5vN/MoKxjk8AzjGgyZ6n00eL8SstB
	 Bp1LOfMmSQtaE0UVl3JFQC7OqTuF/F8HYq349c78gGtqYvOqcGo+LQZoE7q4FTyLfdZT+
	 BPqgoYOXjHMy2wh9cWoEU25C9WiiCZY45IcS+f/73PJZ4mFYGm9Mq3rdKItUGQzYkRy1U
	 7yM0LKLUVbCKC796S9fAur4GizpW6dobbXaqF++SXZyHOb3l4DPSn/ROGbn2Xt1o8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uubcce8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9936606A31F;
	Mon,  7 Dec 2026 14:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uubcce8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672231F00A15;
	Mon,  7 Dec 2026 14:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655351;
	bh=SraIQVUcJSNZZSkX+m7lcKA5gKc8/eTJ5elu3/+5aAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uubcce8Juaj/Oh+2/qsJnEjGg1XXzkycicoGaU/xfehZwVpvSa7WnTx1TMeBEsVE3
	 2AMqP2JxWEH/SGSb5/7b2xcgeDZ/tj3Hxk6NFEYqDDuDT7kjuyiSYSuRPW8lr6IzUq
	 JHpkFrblG/WrF6cWZkTIiQMs3Mg86IjELUtYj1wVVceowgfCbwFtY/I2/80Tv6cT2E
	 Hxe4Wf9pYotHbRRuSYhgzjHN7RzsUzX3KF1OVQ6nkCJ++AC4pQCitsHJmqfbMnCnUg
	 KCI4xAkm2m8uL5RV+LOUcrka7J+4pvYtOXHOlh2xl1Xb43Ng3tyY4QTxfuvUe7fqOE
	 5hu1v5ocuIViA==
Message-ID: <sashiko-outbox-254297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/8] arm64: dts: apple: Enable DockChannel HID on M2
 and M3 laptops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Reeves" <michael.reeves077@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-8-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-8-5981a5a9700d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:55:51 +0000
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
- [Medium] arm64: dts: apple: M3 MTP compatibles missing from mailbox
  and DART schemas
- [Low] arm64: dts: apple: custom keyboard OF alias violates DT policy
--

commit c75b6f303bfaaf464270f724c4af693e6e645697
Author: Michael Reeves <michael.reeves077@gmail.com>

arm64: dts: apple: Enable DockChannel HID on M2 and M3 laptops

This commit enables the MTP mailbox, DART, DockChannel mailbox, and
DockChannel HID nodes and adds a keyboard alias across the M2 and M3
laptop device trees.

> diff --git a/arch/arm64/boot/dts/apple/t602x-j414-j416.dtsi b/arch/arm64/=
boot/dts/apple/t602x-j414-j416.dtsi
> index 0e806d8ddf81b..52862feb2c640 100644
> --- a/arch/arm64/boot/dts/apple/t602x-j414-j416.dtsi
> +++ b/arch/arm64/boot/dts/apple/t602x-j414-j416.dtsi
> @@ -16,6 +16,12 @@
> =20
>  #include "t600x-j314-j316.dtsi"
> =20
> +/ {
> +	aliases {
> +		keyboard =3D &mtp_hid;
> +	};
> +};

[Severity: Low]
Should the custom keyboard alias be dropped here and in the other seven
modified DTS/DTSI files?

Custom OF aliases outside the standard subsystem-generic set are disallowed
by Documentation/devicetree/bindings/writing-bindings.rst.  No kernel driver
queries /aliases/keyboard: dchid_create_work() reads hid-country-code from
its own node, and mtp_hid carries both keyboard and trackpad interfaces.

The commit message also says the alias is added "so the transport can expose
the internal keyboard", which inaccurately implies the kernel driver relies
on it.

[ ... ]

> diff --git a/arch/arm64/boot/dts/apple/t603x-j514-j516.dtsi b/arch/arm64/=
boot/dts/apple/t603x-j514-j516.dtsi
> index bbee373044f94..e564dcecfeebf 100644
> --- a/arch/arm64/boot/dts/apple/t603x-j514-j516.dtsi
> +++ b/arch/arm64/boot/dts/apple/t603x-j514-j516.dtsi

[ ... ]

> @@ -67,3 +68,20 @@ &serial0 {
>  &fpwm0 {
>  	status =3D "okay";
>  };
> +
> +&mtp_mbox {
> +	status =3D "okay";
> +};
> +
> +&mtp_dart {
> +	status =3D "okay";
> +};

[Severity: Medium]
Will enabling mtp_mbox and mtp_dart on the M3 laptops (here and in
t8122-j504.dts, t8122-j613.dts, and t8122-j615.dts) break make dtbs_check?

The M3 SoC nodes from commit "arm64: dts: apple: Add MTP DockChannel HID
nodes" use apple,t6030-asc-mailbox, apple,t6031-asc-mailbox,
apple,t8122-asc-mailbox, apple,t6030-dart, apple,t6031-dart, and
apple,t8122-dart.

None of these compatibles are documented in
Documentation/devicetree/bindings/mailbox/apple,mailbox.yaml or
Documentation/devicetree/bindings/iommu/apple,dart.yaml, so enabling these
nodes fails schema validation across all nine M3 laptop DTBs.

Adding the M3 compatibles to both binding schemas before enabling the nodes
would avoid the dtbs_check failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-apple-m=
tp-keyboard-v6-0-5981a5a9700d@gmail.com?part=3D8
