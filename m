Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278524;
	b=bXPfyLYq1j05VlmxI8Ui8N3QWqO4p7piTUvvXlIzTZGiT3DG0oILKIz810m9obLW1Q7j
	 Idl9n7hQbQsGJdbd0yPGGsBCB/XgdKyJacp9IMxhlWsfhym6+55KFQvRgRXT5vu3493AL
	 SGQupO2Zap1l9/3lGilGyWlZSavNFTa5BMgj4BMwMgcMrwCCuqOhsvKXjgPqbBk25NAr+
	 pByqYCNVguc5b2029Kdai6Y6tQrXM0amR5kZMsCD2O8iT54hlSkrL4w70lbS/HVZTfCDX
	 n5dNeKkfBuZoN73mLR76wT2PtGAoCm8g5WPpqHawquQma0fz+W0PKerhFhNfWcJbj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278524;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=IbZqHIQZY22mnZ0LCOy/w6e3uiDux8d65mIhsVcD0rw=;
	b=sQRYEqRQTpY0yw+ODHyXpGwPMnlDCNb9dGgvmG38JDTqw+YgMOwZb3AIez4xVLu/+HBc
	 mY21fZZeQSgwXqummnYsPP6iLuMudNyJ/rl1EdW9xtaq3tWJgmQPSiMFQ/L5EtVPo15kQ
	 Ci932GpsRAFywgpbmmAFjWGAlLkkhRuE+YjMjVOPKcOs4ou3Llc+HCiMVtd2YVh8T68iP
	 pDWxj8Of/S7HSxuXvOz7YdbMKU0bT7cEU0auWYxxcQI/x1jhHkvjDFzd1IlSylhcW8d+y
	 Dcs1Iqo/kg+ovJZFO7HuzQMxeUkboB9xO/mZui4CY2DiiiBt06sGMJlrIGo5ABqd2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxPYDEW3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBC2606A31F;
	Mon, 14 Dec 2026 20:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxPYDEW3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1598E1F01564;
	Mon, 14 Dec 2026 20:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278523;
	bh=IbZqHIQZY22mnZ0LCOy/w6e3uiDux8d65mIhsVcD0rw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=JxPYDEW3kQBQujA+sHRgwx/CADOFF9c7ugk5B9oCWZMloTmdh8ew/RVnh7RaRytVt
	 hAqpQ0W33NdmQQZfjJjrZrdhs4b4HipCAFctiaZtjZuMXHcNY54ML73zmfdxeYzP4i
	 VqTQFzRFe82KEuqQ0Zq96mSIxvtLTGx0ia8Pk4ej4gcCrWRUljr4qzBujUF2Veq0hD
	 I9CpnGoMqsgJhz3ofqHqAxPTXS4bt3MOwF54MKS5KZHqQw+GvTYBC93NHiE5oPcaFz
	 n/XMy7RhVrjWQal33hLa6ooW0tpPf0jUZrf8KtWAHrQ1Y9RS22zq6v5I39qadZ/mgc
	 b9h2BsJT1u+eQ==
Date: Mon, 14 Dec 2026 21:02:00 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Emfox Zhou <emfox@debian.org>
cc: Even Xu <even.xu@intel.com>, Xinpeng Sun <xinpeng.sun@intel.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: intel-thc-hid: intel-thc: rewrite PRD tables on
 reset
In-Reply-To: <20261114231733.3916070-1-emfox@debian.org>
Message-ID: <oq3nsnsn-3qn5-1qr0-pn5s-44127o9o37p3@xreary.bet>
References: <20261114231733.3916070-1-emfox@debian.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sun, 15 Nov 2026, Emfox Zhou wrote:

> RxDMA reset takes the DMA configuration down and puts it back, but leaves
> the PRD entries as the controller wrote them. A frame that was queued and
> not read keeps its shortened length, so the next frame runs past the end of
> the table: the controller reports a buffer overrun, which is a transfer
> error and leads back into the same reset, with the tables still untouched.
> 
> Write the receive tables again while both engines are paused, before the
> configuration starts them. The configuration is the wrong place for it: on
> resume it runs with a frame that arrived before the suspend still queued.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>

Even Xu, could you please review this one? Thanks.

> ---
>  drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> index c80ef8c20..28a1aa97b 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> @@ -211,6 +211,9 @@ static void thc_copy_sgls_to_prd(struct thc_device *dev,
>  {
>  	unsigned int i;
>  
> +	if (!config->is_enabled)
> +		return;
> +
>  	memset(config->prd_tbls, 0, array_size(PRD_TABLE_SIZE, config->prd_tbl_num));
>  
>  	for (i = 0; i < config->prd_tbl_num; i++)
> @@ -598,6 +601,10 @@ int thc_rxdma_reset(struct thc_device *dev)
>  
>  	thc_dma_unconfigure(dev);
>  
> +	/* Still paused: the configuration starts the receive engine again. */
> +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx->dma_config[THC_RXDMA1]);
> +	thc_copy_sgls_to_prd(dev, &dev->dma_ctx->dma_config[THC_RXDMA2]);
> +
>  	ret = thc_dma_configure(dev);
>  	if (ret) {
>  		dev_err(dev->dev, "Re-config DMA failed during RxDMA reset\n");
> 
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> 

-- 
Jiri Kosina
SUSE Labs

