Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750925;
	b=CcP2syyA/fXKtxfwp1nMsodVSMpJ1h4/AUaVCli6cSTzpHjfXTldXcBAcuJ+amIOZhGI
	 XeVaIGTe/J1uAGXzn4cCILjVi3O8dzwMGbhruF8JTfaM0PWihdDO43MAHpze150bgHNH4
	 OXjap34mwzKANobyM4NhxahcbAq5ZJaJhUL/HEI2n1sLxJy8yTcJ3vtzFqc4OWb3BOaxi
	 yliqBmqu48KmRVGetnnh0Xfi+jzLPI7eI0CnSsQDQAzdMEpNWsnhEyVAP33dGiLPfsfpD
	 VWxLsMBjrxSUPaVp7RyQuq9lv0948VJMHKB0Rhuk0qX2OcZBjWkcQrRlWPtyfNk1new==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m/bdhzUIsj5cDS3DlGwCJ4W8L12qXGJCxNXk96RLqXE=;
	b=Uau2Gek3GrudTdszmTK9QVJhjE7D0HJzcNmlP6zPFgFtjpZ0I3hi33bsJLmsKUdHE76t
	 3q0i6cbHv0zWZrRcsB/EExhdRhsVWeg3QIUc46EB9UdWSwci21j9CQbGYJbIGfzeb3yxu
	 CxhLRX54VyzoV1eXBxeH52VMI20wKIs3COB0MSoGnVcRz+r5eHOzMlTDYBzdkieAe7XRB
	 T2P3rT7wPKdhjwRixnz/5Y/JRHOWiMPmKIrAgsBge79JKZlYW5iXK3FdnVO96fdjEZB5o
	 5AXHjS+RWEgzksbZKUOTM91YFN0vHK46/twBG8jH0KMNvyYze+6WZ3LcpyEuR1TEaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIuBm7so;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1005606A325;
	Sun, 20 Dec 2026 07:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIuBm7so
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 103651F000D9;
	Sun, 20 Dec 2026 07:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750925;
	bh=m/bdhzUIsj5cDS3DlGwCJ4W8L12qXGJCxNXk96RLqXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AIuBm7soRSzNfgKxMhAbqM83fLGNyOykz2WnW5Nq78ecypGIPNwBSDA6i4ns9jUjM
	 7s5gRj8MdkWNqHXAlEXcCJycc+tu6CbJGWh6iMqlHc4LBr9HaguUCGL1OqrqkbfFku
	 Z8J29vKcOxYxwWHUIOoAK8UB6pyHHQ7E6yKe+Qy/h4YGajnpFxLeB8WbGNpYc4f6Fb
	 Are5PVKKeQeSXeO8FvuguwQNRBryXwYYEHH9bfNeMyO3y9fDRURFhK+Eo+G4YhtCRz
	 rMJFrycGZg+quaP9TVyg4k8mQ8SnFXlXv0Z9mx0aR/5rV3i3skoFBeqlsHP9+OfpAs
	 KJdluLOqTpRpA==
Message-ID: <sashiko-outbox-280151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 11/13] ARM: at550: add SiRF AT550 platform
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuugo Yoneda" <yogo.0917.sabu@gmail.com>, devicetree@vger.kernel.org
Cc: linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261220-at550-rfc-v1-v4-11-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-11-15a6f2a10d4e@gmail.com>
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
Date: Sun, 20 Dec 2026 07:15:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: at550: ARCH_AT550 unnecessarily selects
  ARM_ERRATA_411920 for r1p5
- [Low] ARM: at550: unnecessary mach-at550/ directory and empty
  DT_MACHINE_START
--

commit b2f4797967cfe0f7019ed15c641cfa118ec77e92
Author: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

ARM: at550: add SiRF AT550 platform support

This commit adds Devicetree machine support for the SiRF AT550 SoC under
arch/arm/mach-at550/ and documents the RAM-boot firmware handoff contract
in Documentation/arch/arm/at550.rst.

> diff --git a/arch/arm/mach-at550/Kconfig b/arch/arm/mach-at550/Kconfig
> new file mode 100644
> index 0000000000000..b3a0c187422c4
> --- /dev/null
> +++ b/arch/arm/mach-at550/Kconfig
> @@ -0,0 +1,13 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +config ARCH_AT550
> +	bool "SiRF AT550 platforms"
> +	depends on ARCH_MULTI_V6
> +	select ARM_ERRATA_411920
> +	select AT550_IRQ
> +	select CLKSRC_AT550
> +	select CPU_ARM1136R1

[Severity: Medium]
Does ARCH_AT550 need to select ARM_ERRATA_411920?  The commit message
identifies the core as MIDR 0x4117b365 (ARM1136 r1p5), whereas
arch/arm/Kconfig notes that erratum 411920 only affects ARM1136 before
r1p4 (along with 1156 and 1176).

ARM_ERRATA_411920 is compile-time only, with no runtime MIDR check.  On
ARMv6-only builds it replaces the inline I-cache flush with an
out-of-line v6_flush_icache_all() call that masks interrupts, repeats
full I-cache invalidation four times, and executes 11 NOPs.

This adds latency on hot paths such as __sync_icache_dcache() for both
AT550 and any unaffected platform co-built in an ARCH_MULTI_V6 kernel.
Unless earlier AT550 silicon uses an ARM1136 prior to r1p4, this select
can be removed.

[ ... ]

> diff --git a/arch/arm/mach-at550/at550.c b/arch/arm/mach-at550/at550.c
> new file mode 100644
> index 0000000000000..affcc9eb3e21d
> --- /dev/null
> +++ b/arch/arm/mach-at550/at550.c
> @@ -0,0 +1,11 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +#include <asm/mach/arch.h>
> +
> +static const char *const at550_dt_compat[] __initconst =3D {
> +	"sirf,at550",
> +	NULL,
> +};
> +
> +DT_MACHINE_START(AT550_DT, "SiRF AT550")
> +	.dt_compat =3D at550_dt_compat,
> +MACHINE_END

[Severity: Low]
Is a dedicated arch/arm/mach-at550/ directory needed here?  This
DT_MACHINE_START block sets no custom machine_desc callbacks, so the
built-in GENERIC_DT fallback in arch/arm/kernel/devtree.c already
handles booting with identical runtime behavior.

Recent arch/arm cleanups such as 9685b2975972 ("ARM: mach-hpe: Rework
support and directory structure") avoid mach-* directories for DT-only
platforms without custom hooks.  Moving config ARCH_AT550 to
arch/arm/Kconfig.platforms avoids adding arch/arm/mach-at550/.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-at550-rfc-=
v1-v4-0-15a6f2a10d4e@gmail.com?part=3D11
