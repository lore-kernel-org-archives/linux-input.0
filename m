Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765551;
	b=slPzEdEtGpEQOAqrx7aLxNKDCXay+dMNCnczQmrK+MT6fakKHRs9eqb2RxwgxyY5DEBB
	 y7HyvH34cigqL9PiTQMnw1t9AhR/yuvrK+9Msoq0/IlvNjkdmuRxi6wB1uCBnujlnMo6v
	 fMc9sIcwUHi2CnRr1qb81TpFwtJKjtYkQJLyxj1WD0QjpKvQK5HB/KmZdaBrxitqp3xc9
	 ipyiEDoGAczE9P/6dLRtOcmXxutS2rVnx9rtzt81+0DeKOz1dncA5Sxz9Js/EnwTMVRhi
	 Ydo/9GewLMXX8cGSAQYgM9mzuOXQYY11WFEc6v7/fvZJ/TTu4xbRSFqGrYN4PQRztOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PnmQHhrZHBRFrfWAft1wbxXESBrM/LHREotpx9YOCHY=;
	b=ujmOsHfbi2asQ7+Rl2Q1VbMp39IN6Msqh1nn7iw3cUTXkDOFXVG01TrJC/7hB3/bDW2p
	 bghn5A5cdxZ/sRzL1xcKVPTIhs8DZUzAJ/pzdxxur0fWOoUbdRKPlv1XtVCa0HtM9b6ht
	 UZPvAnc/Rj4eJ4eAsieFZWf2v4wrpcx4AAYolQTuhk3lt/CDDIsBZHYgP5D89yDOpkmAh
	 U3kLxvRbDFTLDevcDuMuMlQ+WfEH0lDPPMgjbYH/tsam4D7osIx4fxyQ+nS1ixWPOc0bg
	 AV3FCo38FJQkwE45CC82CQS085aCKPy/NFGl1FyASzTvUh7TCZOCynNsqBcX31itNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPZCq8d3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F73606A330
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 21:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPZCq8d3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96AEA1F0092B;
	Tue,  8 Dec 2026 21:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765551;
	bh=PnmQHhrZHBRFrfWAft1wbxXESBrM/LHREotpx9YOCHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PPZCq8d34TfPZtUh+hEBebY/c90IKKzGMGRfZKS7uncxzQBcnQ/U+sHKjocNkPRvM
	 CSpn2S5sC45vjfM7jc4b/qlwel3qWGPJEEPFbl0WXPyz+7HRBm/IAnA7j2IvIyPTIe
	 K5yVC/+j6QkJTSVfAQSKWW5ouKOaDtVjENrSwQMY2pO0U6C4KrQPJgM7O1HtP0sIFC
	 iEpTUYXWTntYIYQTgRA+w79nKx9XsaWPAN/RTuJZVCxYJnyvhdp5/aMQZxe3EfTSLc
	 JqADGyVey9Sqev4Ta/3BL36pLKtGldM2zbiizdjNpIflO1gpbjGE2t339uOIUyE5Yg
	 WKk9DDIBgDDHw==
Message-ID: <sashiko-outbox-257512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: Intel-thc-hid: Intel-thc: Copy every page of a
 read DMA frame
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammadreza Hendiani" <reza@hendiani.de>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208-sp9-101-thc-sg-copy-v1-1-bfd750976b45@hendiani.de>
References: <20261208-sp9-101-thc-sg-copy-v1-1-bfd750976b45@hendiani.de>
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
Date: Tue, 08 Dec 2026 21:32:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: intel-thc: dead nent in read_dma_buffer() and
  calc_message_len()
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] HID: intel-thc: missing SGL sync in read_dma_buffer() &
  write_dma_buffer() [1]
--

commit 4b01b9dbf04d2aa39f08fe7a7d5a8a9af8abf2c2
Author: Mohammadreza Hendiani <reza@hendiani.de>

HID: Intel-thc-hid: Intel-thc: Copy every page of a read DMA frame

This commit updates read_dma_buffer() to pass
sgls_nent_pages[prd_table_index] instead of the PRD entry count to
sg_copy_to_buffer(), so frames spanning multiple pages within a merged
IOMMU DMA segment are copied in full.

> diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c b/driver=
s/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> index c80ef8c205742..28b79094674fd 100644
> --- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> +++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
> @@ -640,8 +640,14 @@ static int read_dma_buffer(struct thc_device *dev,
>  		return -EMSGSIZE;
>  	}
> =20
> +	/*
> +	 * nent counts PRD entries, which follow the DMA segments; with an IOMMU
> +	 * one segment can span several pages of the CPU list. Walk all pages
> +	 * and let mes_len bound the copy.
> +	 */
>  	sg =3D read_config->sgls[prd_table_index];
> -	ret =3D sg_copy_to_buffer(sg, nent, read_buff, mes_len);
> +	ret =3D sg_copy_to_buffer(sg, read_config->sgls_nent_pages[prd_table_in=
dex],
> +				read_buff, mes_len);

[Severity: Low]
Can the nent local variable in read_dma_buffer() and the u8 *nent
parameter of calc_message_len() be removed now?

With sg_copy_to_buffer() using sgls_nent_pages[prd_table_index], nent is
written via &nent and never read.  calc_message_len() is a static helper
with read_dma_buffer() as its only caller, so dropping the unused output
parameter and updating the comment above avoids leaving dead code behind.

[Severity: High]
This problem wasn't introduced by this patch, but does read_dma_buffer()
miss a dma_sync_sg_for_cpu() call [1] before sg_copy_to_buffer(),
and does write_dma_buffer() miss dma_sync_sg_for_device() after
sg_copy_from_buffer()?

The scatterlists are mapped once with dma_map_sg() during setup and
reused across transfers.  On systems using SWIOTLB bounce buffers or
non-coherent DMA, omitting these sync calls leaves bounce buffers
unsynchronized and CPU caches stale, corrupting touch data and breaking
the input device.

[1] https://sashiko.dev/#/bug/linux-6baba47c-7328-4175-88d7-815d30bcfbb0

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-sp9-101-th=
c-sg-copy-v1-1-bfd750976b45@hendiani.de?part=3D1
