Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797167821;
	b=myQZSk+Z4uXh+rYyqDwOoryPPPIPDQTkXXuq6Q40y+ewobr93TqHxSbEsoeE1qpTEhyx
	 7Fg3d9n4rkzPsON1RJn37EkrSaRR+A8KSGW5xW55+t2IFFqwBIdNx5GHM83n5KKIIrcL/
	 O6taEbKv07BZyYDyV9xL/HwHvYquHzwGeSidgwjfKxDTzsZc0UqRv+6rcUwxjj4GFWUns
	 xBknaJDjv9nqoWYsOS1lAZL6tetymEZiUdRjHHdzh7/F6oau4nVxdmFXqC1GSqOE+vzdI
	 PFQsbbEQAzRPg+/z6qXSop3EzrAKuOYJpWNm28Qz1G9tkWs97x7CccHk57BltTOOJkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/0ONIELF6A0y1aaR27vvMl2jSVu2Zrd7WGN5sJ3sMhU=;
	b=USEUk11qHjC+kFfBJ0DnTBLTuzge0LAzIF4ZOAZJHzDT2mm4gXzPdlLNUdH1bQ9BZPWr
	 IsB1PPCk/s1VMZOgwSh0FESm2msj7bg4oy9bJvbiKaKmXYlXHH9Qo5ZWLuc5zh5mcrShk
	 FCOAc9iYc33iyQLj4wU9W2pZytMDBSwejA4Vd/Z5h2MxRpByiYaEaKSLnYj3Dyy2DI2se
	 G15In97oUgMtIZaf9UR1pzTW5Da78t0VN9XTKuW0FggkvHuTBTkOD1CUCkITCSFrds2i+
	 sAxgnq6CUYL9hJWtAWCM0HcgWpBOX9eH4Im+ztu+hPQb5Wy0KIeQAbs2mkIhOXO/BEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8v4K16Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2834D606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 13:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8v4K16Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9E41F00936;
	Sun, 13 Dec 2026 13:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797167820;
	bh=/0ONIELF6A0y1aaR27vvMl2jSVu2Zrd7WGN5sJ3sMhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h8v4K16Y4yCol9HNgBU/ot8bLeBaM4YH53HO5meBo8aRMOWfCoM8VEmOoRxmX5jwG
	 bssVZ4FtHzwXue5BD0iMmXYx+WxJb+wTDJo169Q6FSaB9iflrtN/kYLMC8SPoq2mqx
	 US9i61VsdmV7jGCFDTSGAPwXxtLtandxQWta5siK8/QgKpqP/Pk9Ga1IgaVrQQ1MQ1
	 wdwB+IGKKXKIEhWfHeoIBnvK5IZ6p2xM1oksRL/mKc5S1FjfpVwoYzBgUf0zzxPHa9
	 3uyOgUwXmSimH42wtpiEiUsH/gh1KG6vV4QltQ/Zi3h6RBfYnSiMW/F7cx7EkS2ana
	 Lx5r5lh1EimmQ==
Message-ID: <sashiko-outbox-266801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: amd_sfh: Use a 32-bit DMA mask in an identity
 IOMMU domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212000257.264394-1-Basavaraj.Natikar@amd.com>
References: <20261212000257.264394-1-Basavaraj.Natikar@amd.com>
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
Date: Sun, 13 Dec 2026 13:17:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: amd_sfh: conditional 32-bit DMA mask leaves translated
  IOMMU exposed
--

commit 4ca4c2d82ea67df301ad6532d95864d81bbdbd55
Author: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

HID: amd_sfh: Use a 32-bit DMA mask in an identity IOMMU domain

This commit restricts the AMD SFH PCI device's DMA mask to 32 bits when
the device has no IOMMU domain or is in an identity domain, while keeping
the 64-bit mask for translated IOMMU domains.

> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh=
-hid/amd_sfh_pcie.c
> index a0a7cfaa24e6f..83e335a03b3a7 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c

[ ... ]

> @@ -484,7 +487,21 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, c=
onst struct pci_device_id *i
> =20
>  	privdata->mmio =3D pcim_iomap_table(pdev)[2];
>  	pci_set_master(pdev);
> -	rc =3D dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
> +
> +	/*
> +	 * When the SFH PCI function is in an identity (passthrough) IOMMU
> +	 * domain, or there is no IOMMU, the MP2 sensor engine is handed
> +	 * untranslated physical addresses. On a system with memory above 4GB
> +	 * a coherent buffer can then be placed beyond 4GB, which the engine
> +	 * does not address correctly and corrupts memory. Restrict the mask
> +	 * to 32 bits in that case; a translated domain keeps the allocation
> +	 * in range, so the 64-bit mask is fine there.
> +	 */
> +	dom =3D iommu_get_domain_for_dev(&pdev->dev);
> +	if (!dom || dom->type =3D=3D IOMMU_DOMAIN_IDENTITY)
> +		dma_mask =3D DMA_BIT_MASK(32);
> +
> +	rc =3D dma_set_mask_and_coherent(&pdev->dev, dma_mask);

[Severity: Medium]
Does leaving dma_mask at DMA_BIT_MASK(64) for translated IOMMU domains
still allow coherent allocations above 4GB?

In a translated domain, __iommu_dma_alloc_noncontiguous() passes
dev->coherent_dma_mask as dma_limit to iommu_dma_alloc_iova(), which only
prefers sub-4GB IOVAs while pci_32bit_workaround is enabled:

drivers/iommu/dma-iommu.c:iommu_dma_alloc_iova() {
    ...
	if (dma_limit > DMA_BIT_MASK(32) && dev->iommu->pci_32bit_workaround) {
		iova =3D alloc_iova_fast(iovad, iova_len,
				       DMA_BIT_MASK(32) >> shift, false);
		if (iova)
			goto done;

		dev->iommu->pci_32bit_workaround =3D false;
		dev_notice(dev, "Using %d-bit DMA addresses\n", bits_per(dma_limit));
	}

	iova =3D alloc_iova_fast(iovad, iova_len, dma_limit >> shift, true);
    ...
}

With iommu.forcedac=3D1 (which clears pci_32bit_workaround in
iommu_setup_dma_ops()) or when 32-bit IOVA space is exhausted in a
translated group shared with the GPU, dmam_alloc_coherent() in
amd_sfh_hid_client_init() can return an IOVA above 4GB.

That IOVA is written directly to the MP2 registers in
amd_start_sensor_v2() and amd_start_sensor(), which would hit the same
addressing issue and cause IOMMU faults or corrupt unrelated buffers
mapped at truncated 32-bit IOVAs in the shared domain.

Since a 32-bit mask under a translated IOMMU only bounds the IOVA while
backing pages still come from arbitrary RAM, could amd_mp2_pci_probe()
just set DMA_BIT_MASK(32) unconditionally without inspecting the IOMMU
domain?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212000257.2643=
94-1-Basavaraj.Natikar@amd.com?part=3D1
