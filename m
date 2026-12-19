Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651545;
	b=0P4AzpZ9LJWhDNT9hO6lXtyF2cOEIWYEBLkJTwGAkxxuSbkk4TUUiir7VeTtIopTwLNk
	 zgeIoDwZPZHq6wLGoTmvx1XJHw3LCefAeJKss0wZv8viCAybyHdfLDf4HHymfYYjOjAWB
	 rTXzN3nzHJaYdXI9oNuEJ1JIwY+xz0FV/vxZOKZQVGIMcGC8Pz5aB2fjobhaBAVDw9gos
	 lAp3Vqf13fIN/cBBaqZ8MXUAn4fgBBq+M+ycdRRwvyM4+dP4n5lQXUpER5eeokl6dePb0
	 5fKxlVmLaelE86cwVzEPtI0mxlgW5Ox+3mXkSmOVDDHmrwhf4cvTbFTFBdnh+jDsAyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ie02N8hxWFTYA5fRpVpEN8RErAIebAvUmGZ8OVhhAR4=;
	b=T1ZsK+FrkoahzntvAnj4Wko2wIrzJtbrqIDt93HXRbLiA0UH5Z9An+o4q2vF7DLs7azb
	 RSUf79Vty6hYR4KhwjUm2NyV/KT9iaOX6TrIDvRVntBgIvFHc+ZZZs2dwgkjqYjUnrGe9
	 GzIN1yIS/fY0ZNgKN9R9yC3AV9dYKG9yZq8puilfvtzU5enc741SWCm87QIOzdohkR1vV
	 g3BuuoE4oWV3q9EPwaEogwsFGwUUx/9HZ11DjVLzVHNEgZx2Oe1Qtdhwwjcin7F/6UkeK
	 Nmu9ZoGZMfa2hwu8OQ7fuoZBbxQHy4I5ofUgpX0fiu+K1WEtvPpHRkxursnBiIStRPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aW0WENkx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD062606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 03:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aW0WENkx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B69E1F000D9;
	Sat, 19 Dec 2026 03:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797651545;
	bh=Ie02N8hxWFTYA5fRpVpEN8RErAIebAvUmGZ8OVhhAR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aW0WENkx50cTSNmcvcGHIQVMq7hh2r0FU47b71cgXZd5iPxCmMG4ZbDT1LuEe9im/
	 cVWYxyR++a0gSANPBtW+ZGe3Yz2lI2pPLJ8Co9gvBSB0Lq6RoHKSuJq3kSC9lObKy0
	 fpwz6XuQt0g6+z/amzgU1Dw18pdRVGqdieAFCRdZhkmxHSMcaA+75Dd9pLJfRuK7J8
	 wRBVdMm3+d+sehVG2w9ZcO6RItZ+NFMrux916/lAqxtMqfe82xWB/5HxUY8nlLg7uU
	 M1c/VI1vbQ3mK9QD10UiN9txx685aQ7EAGmLmQytl8EYIuQvkBpvr1r++18+D+xDML
	 khM4uXJNEbmzQ==
Message-ID: <sashiko-outbox-278957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/2] HID: intel-thc-hid: quickspi, quicki2c: Skip
 empty DMA reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261219032508.11-3-emfox@debian.org>
References: <20261219032508.11-1-emfox@debian.org>
 <20261219032508.11-3-emfox@debian.org>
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
Date: Sat, 19 Dec 2026 03:39:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: intel-thc-hid: unlocked plain read of dma_config->state
--

commit 4067d7a7192f0448c3266e726eb6fe964f34e0e9
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: quickspi, quicki2c: Skip empty DMA reads

This commit skips processing the receive buffer in the QuickI2C and
QuickSPI interrupt handlers when thc_rxdma_read_safe() returns success
with a zero read length.

> diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c b/dr=
ivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> index 387a2d643a0e2..a91a3bb762319 100644
> --- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> +++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
> @@ -301,6 +301,9 @@ static int handle_input_report(struct quicki2c_device=
 *qcdev)
>  		if (ret)
>  			return ret;
> =20
> +		if (!report_len)
> +			continue;
> +
>  		if (!pkt->len) {
>  			if (qcdev->state =3D=3D QUICKI2C_RESETING) {
>  				qcdev->reset_ack =3D true;

[Severity: Low]
Does thc_rxdma_read_safe() have a data race on dma_config->state?

In intel-thc-dma.c, commit "HID: intel-thc-hid: intel-thc: Restore PRD
tables after DMA reset" began updating dma_config->state at runtime
with WRITE_ONCE() under prd_lock.  thc_rxdma_read_safe() still checks
dma_config->state =3D=3D THC_DMA_NONE with a plain read before taking it:

CPU0 (IRQ thread)                 CPU1 (SWDMA)
handle_input_report()             thc_swdma_read_safe()
  thc_rxdma_read_safe()             thc_swdma_read_start()
                                      thc_wait_for_dma_pause()
                                        mutex_lock(&prd_lock)
    dma_config->state                   WRITE_ONCE(...->state, ...)
      <-- data race

This triggers a KCSAN data race warning when the threaded IRQ handler
runs concurrently with SWDMA or DMA recovery.  thc_swdma_read_safe()
also does a plain read of dma_config[THC_SWDMA].state before taking
thc_bus_lock or prd_lock.

Using READ_ONCE() for those checks, or checking THC_DMA_NONE under
prd_lock, avoids the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219032508.11-1=
-emfox@debian.org?part=3D2
