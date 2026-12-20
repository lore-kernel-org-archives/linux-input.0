Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750883;
	b=jnUs92ZJSc3zFVZ74GPxD8W3KLSR4ukUYWnqBvjEXhbUGLIVEcrWG9PrQ8sVpUq146vu
	 SVTGOwBdzfGCjS1IcHP9q8ttTWVVqtqmzygrerl6gKQ8HDqPYMgKMLfX2gAJzv7iu4Zat
	 laFZFeoKYx0QL31c+RNnDY7JU3NHW5lj3KKU6hVvoKTwru9sBo4GaRPutpETqOkQGnKp1
	 +mP9tVvi11h3GxggXUKFEvRnmShCyRYsYC/lknBsV1xCSmP7TB7SmXJEUKtB6X+yPalsr
	 lRTL0wHfCaMrtSzfOOKw9qDuHJd6sxe+NXc2yA+5Kf7gsfZNKbvx8YQle9TUN3dz6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P00XwNGkpKVgbKN5JAdO6/YGqmTMEm/2FLANFsB37ls=;
	b=Mmwi8cO3uie727pPrZsWjZjSKOPXYl/iudqdW/34EBJt0ASO7y68W5a6GoR/hd0Ls/7v
	 RyYxIJFvzPCktIDhr4vny1it3yndroz+/xC4Q6EBELud6N5pq7vOAeXPJkVgPbkmMy3hS
	 UjZWZO8B1PFeVLPyHlOPTtQ54W7FvEuoG65e7UuHKVC+UXXDZEXSo0v8O3V4cE4XZm9Au
	 aqFOKdJq4igigkw6VnpCdleS2dJzD81yKL1Ios014ACv9IYH2rQNQkEGScGDQTpj9NRou
	 TsoYDOKXIxzuYQHOw9Q+ECA2C8cVSbZmppOj4xMB5xfyJJre52JZWqtEmmo8vSPJR0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2FT9Wfb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB9B606A31A;
	Sun, 20 Dec 2026 07:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2FT9Wfb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23511F000D9;
	Sun, 20 Dec 2026 07:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750883;
	bh=P00XwNGkpKVgbKN5JAdO6/YGqmTMEm/2FLANFsB37ls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D2FT9WfbOR0/mLVYIJWbV5dAram62uftKwY7Pbh8nSoVwEcE1ovmdJnWlPGqI7Oei
	 qnus4kJ/opbSL0Mg5DSIQZbQS/Vn4Vt879I6nmH0Ottc17XKWw3ZxQwsSoWp4uO+sU
	 wPeiuTDaGxl0mmvCowRM2iagwG2jLXzM/DJ0rIn3oK8itKs7AHbsTsbYzDJfi6GDyJ
	 asB8vpxCKUiG8qzxsTsJAbtcK9/t7fSyVH1YAi4YL4rnjrqyJf7Bow7Ss3Guk0TArt
	 KrXqu0phgzFehZGiqI6ZN49iFSGObCazKQ5+Ie4PZrZKBm/0FgJ7xx2bLy+WF4n2Xz
	 C9+9gaGYizo3A==
Message-ID: <sashiko-outbox-280149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 13/13] ARM: configs: add at550_defconfig
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuugo Yoneda" <yogo.0917.sabu@gmail.com>, devicetree@vger.kernel.org
Cc: linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261220-at550-rfc-v1-v4-13-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-13-15a6f2a10d4e@gmail.com>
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
Date: Sun, 20 Dec 2026 07:14:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: configs: at550_defconfig omits CONFIG_VFP for arm1136jf-s
  CPU
--

commit fd461c59eaefbef92b06e313b5e6b9e62826eb96
Author: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

ARM: configs: add at550_defconfig

This commit adds a minimal defconfig for the SiRF AT550 / YPL514si
platform and registers it in MAINTAINERS.

> diff --git a/arch/arm/configs/at550_defconfig b/arch/arm/configs/at550_de=
fconfig
> new file mode 100644
> index 0000000000000..95d32f2c9c4f7
> --- /dev/null
> +++ b/arch/arm/configs/at550_defconfig
> @@ -0,0 +1,35 @@
[ ... ]
> +CONFIG_ARCH_MULTI_V6=3Dy
> +# CONFIG_ARCH_MULTI_V7 is not set
> +CONFIG_ARCH_AT550=3Dy

[Severity: Low]
Should this defconfig enable CONFIG_VFP=3Dy?

arch/arm/boot/dts/sirf/at550.dtsi declares cpu@0 as "arm,arm1136jf-s",
which has a VFP11 unit, but CONFIG_VFP defaults to n and ARCH_AT550 does
not select it.  Without CONFIG_VFP=3Dy, HWCAP_VFP is not advertised and VFP
or hard-float ARMv6 userspace binaries trap with SIGILL.

Enabling CONFIG_VFP=3Dy is safe even if a hardware variant lacks VFP, since
vfp_init() probes for VFP at boot and disables itself cleanly when absent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-at550-rfc-=
v1-v4-0-15a6f2a10d4e@gmail.com?part=3D13
