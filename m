Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104811;
	b=BIFTfG/2R89jG+WG4Vg3UY6yeSm+1qVVeLAq8FZZrpK17mZ0zG3mT7pf6O/VN35DfqV3
	 efQmEzECPLHlUjLl6UxrMO91ReYYxNaY1U+fice/Qi/SqlV+cYMzklVDZsUtiKWUQEX3p
	 S2uCt5XIWH8bMgJrLQDcBomj8Iwu4LCrIM3xZ+/pAd82/UI8Gd4MZRu+gycIYkzozJOQ+
	 rvKt2QD6t3mV0fjx7BEEKtVGKNa4KPE9Vgir1Z8uSGahllHS3RVB9Rbd/d2WdXYeVH3RA
	 VsX8BEeJZZguiYqEsGv8fUkxZBSozeapIMPt1edlYn2B5qH+ZnXeixantf51tXlKM/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OyLfdhH1dJExmMoS97FNR4eaAIQCgxeSD9BOFwvS1g0=;
	b=hf4bxhdoyGR6W6neohMwZauEZCiWQqRG9t2j2I3p7m8Mvv+DrzRU1+v4ioOxY1dNbP1/
	 2rw2MuumaUQHEk7U3LRgZfgT5WS07O/7CONZx10FzvP0bOGt0Lj+uD6kHdq0xMdQs8LDN
	 N2ZdtnzlDTITPncL7yQWFAhnBnGRap/02m3cjXmBmmCdp06qCzVA4klPiXFCxTI+FT+Pc
	 2OsD2hbfgJGDdBDBYPeqV1XV2vRZhGrheOZ7DeFSy56dTQc6utA9+j9F8ChkMaXkZRELv
	 UVOaa2icuINP29KukPcxeSIvqob2QRvuz+S9EQFEsYZDslDPUc1GdGVfZZXxcrTVbWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwqva4vL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A19606A327
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 06:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwqva4vL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA971F000C1;
	Tue,  1 Dec 2026 06:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104811;
	bh=OyLfdhH1dJExmMoS97FNR4eaAIQCgxeSD9BOFwvS1g0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iwqva4vLZlguGwmFCSs0JBIezvV8oUr/z4lbsyQMdFXZi892Ve2RLq2LBOb38j8rT
	 CZdqWql/uSGtMcjxKGGZ62wwgj4B5h3mLFyA5MQYAx/bXks4csOluJvQDyh7ochcQ3
	 DF1d1xLO4BIg3xwgD2ekmwemCd+6CDSCN0JyD1Jd7suLAxG8LSHv12+XhA1iqYqD8P
	 +onN63p8hFuD5dMSVagUXO63PYIjkISdfb4MTTLDdrjb183M6uBgAhzQorHebzOs04
	 7q7aZUkas7fYPJgAd7XyWAMXjEZlY9D2xqzpv7pl75w/kXu3Re+V1wDkm9oniArjv0
	 JO8xmcQkrWDIQ==
Message-ID: <sashiko-outbox-242659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: sx8654 - ignore incomplete SX8650 coordinate
 pairs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <179610455108.3.15606708745723347564.sx8650-coordinate-pairs@gmail.com>
References: <179610455108.3.15606708745723347564.sx8650-coordinate-pairs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 06:00:10 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Input: sx8654 - missing Fixes trailer for sx8650_irq()
  coordinate fix
--

commit 12155aa9e73f47376a0fb49a3647b577ba99b71f
Author: Fil Dunsky <filipp.dunsky@gmail.com>

> Input: sx8654 - ignore incomplete SX8650 coordinate pairs
>
> Invalid samples can leave one axis unset. Reporting that scan sends
> a spurious coordinate and resets the pen-up timer. Require both
> axes before publishing a sample or extending the timer.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

[Severity: Low]
This fixes a bug in sx8650_irq() where incomplete coordinate scans report
a spurious zero coordinate and extend the pen-up timer.  Should this
include:

  Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179610455108.3.1560=
6708745723347564.sx8650-coordinate-pairs@gmail.com?part=3D1
