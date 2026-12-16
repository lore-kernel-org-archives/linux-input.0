Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409833;
	b=xF/RuG8+/2sw2HVsiXK0uN7in/JbG/OxQnLzCGifWeo6nsQJuI7NNGbuT3FR6nmASsxW
	 2HcQPFdGts9Q8NuVuu7N8b/pypzqQkxQGqB+qTdcMsLJMg9hpW/0GDF9P2hFoy/MujRn2
	 emi+JNs7B8NZX4QycSZaQhjVTJtESUQ2p7eBuhv4zdaPWUcZo95kEfG20XFpoSSiNYlrV
	 Pv4AiaRvgFOqIbb0HSj0yhcSFT6TSp8TjjBS+RWpZWwdI4I7RdBxOgzf3CRNH7qW+ViYo
	 2Ugiemn9wa6FGzozXmNBb0DXws6EyKNDC7biODdGv4wW0cQsvREP2ZHwpvd5EI4wx1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WYWz6LZmVSCwnNbqR6z9TKIVlzaFhD3RuP0ymhceDO4=;
	b=BCBfE+HOoikHnbGPGMlPXu2uzGFuC3YlebuhD81SyX8Cr4TB4DeXkzrpGxjRPAGTVFhD
	 Ce6ng8yiQNXnCncpMhYLE4uT/fxiSSFxVZb3jDN5uLCcQG7DkRS6tMdqr+2Xxtl1Bvw2/
	 uTY1Fkz+s2SeSmeWuCkMZl3e6K6C+CYG0kToSeqzJFEKCnJ2Skeewh0VYZJs8A5K1aBQu
	 fDizBloj8pSxcYXoY7sFXIFQRp1jobG7BWZlmugVJVarhHZbRX2c6L+k99gIirML6/nmf
	 zmYPySRqKkHu1quOUgsQavg2vpCxwmDC1DGrH6DVUD+a8uEJw5iaFNOIsMf38NBxfTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKiwzC6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2417606A320;
	Wed, 16 Dec 2026 08:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKiwzC6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311801F00936;
	Wed, 16 Dec 2026 08:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409833;
	bh=WYWz6LZmVSCwnNbqR6z9TKIVlzaFhD3RuP0ymhceDO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UKiwzC6dGWC+QbagC+z+nCNFXAY5zeDW3ClWHtLlXPjQRMVLzlBJ+Z6I7h32YsmOt
	 i+w55ve/RNsteQ2jvZsSqfetBLm/wQjXb+SdsYYBowDvcBoAUB9QhLezi7QwM+q74R
	 GGwT9V0Yqo+KSCabs16dEqYIdoyhYwOAdDiXpI6BJVvM9SaQSP7uLuKGl/MOnEZ5l7
	 bZ2f4BrLUbH7ZcEc56OyNeAn0fXn/hIgDSDQXVsjvTpabpHURXtpUgrZSpCUkjotEa
	 xKtKSPtPR9NVrdN14H55gYS4XVgZKztSgXEhDcuE2z6OByOwiC2nQ3QFI8ORqSXIny
	 UMMXne+JanY1Q==
Message-ID: <sashiko-outbox-272514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/6] drm/panel: add VIEWE JD9365TX 7 inch DSI panel
Reply-To: sashiko-reviews@lists.linux.dev
To: Hefei <3066883572@qq.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-input@vger.kernel.org, linux-leds@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <tencent_078C6F7CDC5BC17ECB11963C41FF02A0420A@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
 <tencent_078C6F7CDC5BC17ECB11963C41FF02A0420A@qq.com>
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
Date: Wed, 16 Dec 2026 08:30:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel: missing SET_TEAR_ON parameter in
  jd9365tx_init_sequence()
--

commit d4e4eb2c139368380781070e3a1df96f1df28696
Author: Hefei <3066883572@qq.com>

drm/panel: add VIEWE JD9365TX 7 inch DSI panel

This commit adds a DRM panel driver for the VIEWE 7KF82 720x1280 Jadard
JD9365TX 2-lane MIPI-DSI panel, along with Kconfig, Makefile, and
MAINTAINERS entries.

> diff --git a/drivers/gpu/drm/panel/panel-viewe-jd9365tx.c b/drivers/gpu/d=
rm/panel/panel-viewe-jd9365tx.c
> new file mode 100644
> index 0000000000000..9bd2641f82255
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-viewe-jd9365tx.c

[ ... ]

> +static void jd9365tx_init_sequence(struct mipi_dsi_multi_context *dsi_ct=
x)
> +{

[ ... ]

> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x00);
> +	/* TEAR_ON; Sleep Out / Display On follow in prepare() */
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_SET_TEAR_ON);
> +	mipi_dsi_msleep(dsi_ctx, 30);
> +}

[Severity: Low]
Does this MIPI_DCS_SET_TEAR_ON write omit the required 1-byte tearing
effect mode parameter?

Passing only the command byte to mipi_dsi_dcs_write_seq_multi() emits a
0-parameter MIPI_DSI_DCS_SHORT_WRITE instead of
MIPI_DSI_DCS_SHORT_WRITE_PARAM, so controllers validating the packet
type may not enable tearing-effect output.

Using mipi_dsi_dcs_set_tear_on_multi() with MIPI_DSI_DCS_TEAR_MODE_VBLANK
(or MIPI_DSI_DCS_TEAR_MODE_VHBLANK) sends the standard 1-parameter DCS
command.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9D9FD0E629E=
BB713B56F5CE163C12AFFDB05@qq.com?part=3D4
