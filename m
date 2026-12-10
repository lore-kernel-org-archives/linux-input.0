Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872213;
	b=Nnk8Ya2jjGdN6q26Zn+126nVYa9kwje7UwtcGXwlTJV0y4CXKqERcM3ViigGeJh93lMw
	 zlewHbCaCoKOBCSOK/GJ2NAB7zP1srlUJSDdtfXycIPlpYyCF/fkpEyZox86W+1sREYJ6
	 jiSG2Tiu4SfmnBcMkXzRrI4m2YswudlhMtnAccWmwVsHPdMVJSPdpwLn/1eFTec/KCGJQ
	 T+yw+NkwbkcpdY5uHj5Yv500FiKs/hdoOGktQ37Ugf1C0OR2WS9IjgGDvYW1q+cA/RQ5f
	 43XZnM/jYTF2Ts6C/RsTBJxrLuRgtybx9FOba93b9wCQbnsA7Y/iFICg8Ouo2tVMMOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RVZ2Qq8DuiMJSy/x2rAoVL9muuVq5pqZtNNLTXGYoLw=;
	b=5UPek9RHVLTp3sLvOUIl7nYGJcSv2Q73UOiOS/QuOLIGAkSvmpzOaDSkqx7FGfEk3plq
	 0ifbnUOEmskSSUgNz+wEwm47UAkeTNdZB1WX/y6rURNaU42zFdYIGuvQWIboI9dJDrg9c
	 rtdPMP1+x6u7pSEwhkfO4wFmRk8nePBgKG5k2tLITf8fjRYcqgRYO14bfx4rY4M0edhlJ
	 UAcxOV65lk8i6p5Kz3bZ0WuW2XVAC9VJYx6/GaXkONAKp4c5tqaeScTz+EuqM3f7sKGRV
	 JdL4HK17YNRqCXcOvvVcf1K20cH2nNoxiGepNn4c3zc7TrJx0+zxTkiQEgjVvcXXgXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ito5l6rT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77DA606A32D;
	Thu, 10 Dec 2026 03:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ito5l6rT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DD091F00A06;
	Thu, 10 Dec 2026 03:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872213;
	bh=RVZ2Qq8DuiMJSy/x2rAoVL9muuVq5pqZtNNLTXGYoLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ito5l6rTQC3iHzhKFpPm8WeixMS49fEdVS++LtwamBhh580Td8/AiJZun8X+H2uv2
	 Hjq6vWwGZwf+whYcEVT7p3cxEHZFgLooLkVFQ+ekdPtAa0ebkmXrsrR9C/kifz9+ta
	 pqim1zts16O7zaFgBl8gLbH7VgOEWDk4OVeJGgnwNTxjoBOgrKFTgWiwarxj891aJx
	 bE6BwEgucbmOsH13EjQF/hBvXr/gJwAi1gOZ0kEjzVO3qL9q1i8vlZSRoI+rEwF3NO
	 ZpYEpladlMVqkINlrKG4/STMcfLk4ZW131cGJo+LAiKd0qwBUb2F9gBrIv9uf8iFPJ
	 tsOe8ero3Tt/A==
Message-ID: <sashiko-outbox-260047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: usb: describe the Xiaomi Elish
 keyboard MCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jianfeng Liu" <liujianfeng1994@gmail.com>, linux-input@vger.kernel.org, linux-usb@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210025628.3190701-2-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
 <20261210025628.3190701-2-liujianfeng1994@gmail.com>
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
Date: Thu, 10 Dec 2026 03:10:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: usb: non-canonical ordering of interrupts and
  pinctrl properties
- [Low] dt-bindings: usb: AP_SOC_SLEEP_N locked to required default-only
  pinctrl
--

commit 9f130d3fc0f3a8fd83161136f085f353ad115c81
Author: Jianfeng Liu <liujianfeng1994@gmail.com>

dt-bindings: usb: describe the Xiaomi Elish keyboard MCU

This patch adds a Devicetree binding schema for the WN8031F keyboard MCU
(usb3206,3ffc) on the Xiaomi Mi Pad 5 Pro, documenting its power supplies,
default pinctrl state, and notification interrupt.

> diff --git a/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-=
mcu.yaml b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.=
yaml
> new file mode 100644
> index 0000000000000..9d675197f2887
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
> @@ -0,0 +1,69 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: usb3206,3ffc
> +
> +  reg: true
> +
> +  vddh-supply:
> +    description: 3.3 V supply connected to the VDDH pin.
> +
> +  dvddh-supply:
> +    description: Switched 1.8 V supply connected to the DVDDH_BE1 pin.
> +
> +  pinctrl-names:
> +    const: default
> +
> +  pinctrl-0:
> +    description: Default state that pulls up the AP_SOC_SLEEP_N signal.
> +
> +  interrupts:
> +    maxItems: 1
> +    description: MCU notification on KB_AP_I2C_INT_N.

[Severity: Low]
Should interrupts be listed immediately after reg in properties?

DT binding conventions place interrupts after reg (as the example node
already does) rather than after supplies and pinctrl properties.  Also,
if pinctrl properties remain in properties and required, pinctrl-0 should
precede pinctrl-names to match the example and scripts/dtc/dt-check-style.

> +
> +required:
> +  - compatible
> +  - reg
> +  - vddh-supply
> +  - dvddh-supply
> +  - pinctrl-names
> +  - pinctrl-0
> +
> +additionalProperties: false

[Severity: Low]
Should pinctrl-names and pinctrl-0 be dropped from properties and required?

dtschema already allows pinctrl-* and pinctrl-names on all device nodes.
Constraining pinctrl-names to const: default with additionalProperties:
false blocks standard states like sleep, and requiring them rejects
boards where AP_SOC_SLEEP_N does not use per-device pinctrl.

If AP_SOC_SLEEP_N is wired as a controllable GPIO signal, describing it
with an optional *-gpios property would avoid locking the binding ABI to
a static default pinctrl state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210025628.3190=
701-1-liujianfeng1994@gmail.com?part=3D1
