Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514399;
	b=WtmiKyvqUKQzKOsDa1k1npJC39gYxFI9iwLTfdY+4cgqvxqlbIijfg4FRGnRjYxB8waV
	 wvOO8uHvvZTa8Ytit+LG9xpNRaUAoNS473cYP6L1A3is9K8YETBYFobV/kzlwULNqBhuJ
	 Dp8XBDvBrGP0kMVtL1C6wrSnzCAf8Sh1YKlebUUNOc/pDqjfqYFUIjAoQ854slfgWyUnK
	 +/nGDr2zfecAmT+dcgo+8vJY5udJNw8RYqOmJkJf6nBjBnxQWw9OY6O7wX1bZROYjE8Hl
	 midSQwdqyB8jGM4wDXsGcTYrXb/dPc0qSOq2MVHLkF5rJdBsDI7l8gGC07kVdGBxRUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0F70sH8uwrfnBKyK8WpVWqejSS7s3114nH3mEoTvUdk=;
	b=uhkqBJlZhUMajWfJi29/nMeP7ee1kxpM2/NE/AhMAHTrSLQcJz3gUSOiCtGyauW+f0OJ
	 thBXDVXRiIB5v66z6Ch/xrDMu0CP2/xnJQNR+Z3wQXQqo5Z/sjTei6k2NQhNyavaqK0O4
	 7bUwFxUnmRR7uOApu3loZNxHVcDiZa1i50ZR+3FTBs4BN8uRQp93eLYBQkusxNqBZHZX0
	 wJr+QR0/ojnPZ65Y+l0rys1ylzCsqPEoUf6vuWEtYOctE6fDX5EK2wqdYUzWkRXx/CnJ/
	 bVlqG1I+JZcEvzPUFER75poDh9iLEXEF5IIt/A/VGbDz+lydZ4zldfnWsOPZa9Ryx5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZxOmI/Sx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7646606A323
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 13:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxOmI/Sx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB911F01568;
	Thu, 17 Dec 2026 13:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514399;
	bh=0F70sH8uwrfnBKyK8WpVWqejSS7s3114nH3mEoTvUdk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZxOmI/SxGnQJ9czIzjPHfIzlF41xeoVh8wGZhMclIzjj9Mkud66m6mk+I71gDNBRb
	 gXnyEXb+KozcVveGy/PmsUU7uxoTnTQ9ZH9wbOPRx3DEBsZmhPm85O9UX7xl/2/C5Z
	 a0nncThCisdH3YkKLOPpJXrUMftHTkMaflvEQTD9LIwJ1kvKojB3NeFFTeZIEPSd5x
	 P3pSwKiWauo5va3EQSJgG0VnH0guushkrbfhN0SCwRZYGHtjSYFmDl0C6WoAyvRtqN
	 e5pLG460a3JYH1GjPOjePnpoRvWfdfHVMEsvVsP0JguJWYQipL34juQ8OH1/JiWsyk
	 2rfJjLA0gZtLg==
Message-ID: <sashiko-outbox-275368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] HID: intel-thc-hid: quickspi, quicki2c: Skip
 empty DMA reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217130443.11-3-emfox@debian.org>
References: <20261217130443.11-1-emfox@debian.org>
 <20261217130443.11-3-emfox@debian.org>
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
Date: Thu, 17 Dec 2026 13:33:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: intel-thc-hid: unlocked plain state read in
  thc_rxdma_read_safe()
--

commit 3d08a29b5c0d6b3aff5d6d46d1cd0696d7387478
Author: Emfox Zhou <emfox@debian.org>

HID: intel-thc-hid: quickspi, quicki2c: Skip empty DMA reads

This commit skips processing the RxDMA input buffer in the QuickI2C and
QuickSPI interrupt handlers when thc_rxdma_read_safe() succeeds with a
zero-byte length.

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
Does the unlocked plain read of dma_config->state in thc_rxdma_read_safe()
cause a KCSAN data race?

Earlier in this series, commit "HID: intel-thc-hid: intel-thc: Restore PRD
tables after DMA reset" replaced is_enabled with dma_config->state and now
updates it at runtime with WRITE_ONCE() under dev->dma_ctx->prd_lock, while
thc_rxdma_read_safe() still reads it without READ_ONCE() or the lock:

drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c:thc_rxdma_read_safe() {
    ...
	if (dma_config->state =3D=3D THC_DMA_NONE) {
		dev_err_once(dev->dev, "The DMA channel %d is not enabled", dma_channel);
		return -EINVAL;
	}
    ...
}

When the threaded IRQ handler runs concurrently with an SWDMA transfer that
pauses or restarts THC_RXDMA2, the plain load races with the WRITE_ONCE()
update:

CPU0                            CPU1
handle_input_report()           quicki2c_get_report()
  thc_rxdma_read_safe()           thc_swdma_read_safe()
                                    ...
                                      lock(&dma_ctx->prd_lock)
                                      thc_wait_for_dma_pause()
                                        WRITE_ONCE(...state, THC_DMA_ENABLE=
D)
    if (dma_config->state =3D=3D    <-- data race
        THC_DMA_NONE)

Using READ_ONCE(dma_config->state) or moving the THC_DMA_NONE check under
prd_lock would avoid the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130443.11-1=
-emfox@debian.org?part=3D2
