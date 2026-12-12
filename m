Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037019;
	b=NTFACwuNWhEsneQrKkXw6Y6VPVzxmm0Y97gOU6WH/2XtrMyFVQXOJ3HnJONvpWZSWzwy
	 TGX8U8iVm96ySe3hejwo4BYLAuPDGq/vVDC7JRLwBHEUPZifx2CH0LmXe96Dk+Mbdo9jQ
	 w1kF/sl300OAbmaH+QMdwUJBhJl7OhznGTaN0YTlcZ+0ZNdSn18xVX2Oaa0ivetC7XZPt
	 VTcxsMEsXaQtcD/FeEaJoW5ZGX4SwfN7dfC/fw3s2lU097gMrtpvtEYxGRhBkhvf3PfYc
	 hL358nieM1afM+UXcDPeawonhQos7fXmM91foOIEbR9+1d5oXGtbrecnLvaDenNUTJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rWp4T55zUfzenrpTFAD3kYzIsM1E4lIbKxitTc+HeWQ=;
	b=FUgDtV/A3ayPQJA1+xiCRK9XQwRLmIiUbUfPqv+muS3HW7PYgvR5XSZosrG8hUDlBNTA
	 3MxJj7pNR93SOj7gV99MeSk3O12op/4Jtj8o4VbwlHkW1wa9IqK7PPQTi/ww3d1LLxJyH
	 BxRuagf19h/GDxMTQzb9eYyjqNiyfPi2WaIr5e9iboCpjkefPhO+5hPVhHFbGLgllsN+T
	 PTMJ7FtdpAJ03v0NAbGzVzS6f1NryE83oxNF2RKnKFs6fMlComGdtvX4D55QXabt+de9V
	 2k0kpDnpDM9wlL72jTg9S4wTKdObfU99MX4Btaoaa3V88+POoUUcfyKeTmeyV3kUDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTIYCV6G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7444606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 00:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTIYCV6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742481F00936;
	Sat, 12 Dec 2026 00:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037018;
	bh=rWp4T55zUfzenrpTFAD3kYzIsM1E4lIbKxitTc+HeWQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTIYCV6Ge8836GCFifd8/K7cwYA20tRw5v7pe1+nY0WYHv1QjadA/uvUrDEhQpNCr
	 yP1cdGt5nAgGTRMdMSFJolUdcnD4ygsSpYBA0Nt4V4tBEz7kn7dyyt0YDku95RdLDY
	 bJhLI9xHdPbvZjwgXWM1iYJAnfTYFdap4/vdpvYQwgI6EypUIf6RFSJ4z0If3qKku6
	 KiZKUh38MrBnXr6kZZTe8nluFtSk2AqhnWmAFiifMqbLPDkOOndYs4ID6XBHeQMdTs
	 7/fiB6EVDxb831p+qQwUOUd9zFsKFfuLFCi3UfOgGDh6rpmlEQZNavzDaGZzc2Klxi
	 KZoEH1aAc7y9A==
Message-ID: <sashiko-outbox-264831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: amd_sfh: Use a 32-bit DMA mask in an identity
 IOMMU domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <bnatikar@amd.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <5609de9c-66a3-4c01-af8e-c24e6da18b43@amd.com>
References: <5609de9c-66a3-4c01-af8e-c24e6da18b43@amd.com>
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
Date: Sat, 12 Dec 2026 00:56:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: amd_sfh: 64-bit DMA mask in translated IOMMU domains
  allows >4GB IOVAs
--

commit 07d24edeed2954a45633f4f2abc2bed12171e21a
Author: Basavaraj Natikar <bnatikar@amd.com>

HID: amd_sfh: Use a 32-bit DMA mask in an identity IOMMU domain

This commit queries the IOMMU domain for the SFH PCI device in
amd_mp2_pci_probe() and restricts the DMA mask to 32 bits when the device
is in an identity domain or has no IOMMU, while keeping a 64-bit mask for
translated domains.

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

[Severity: High]
Can leaving dma_mask at DMA_BIT_MASK(64) for translated IOMMU domains
still hand the MP2 sensor engine an IOVA above 4GB?

A translated domain does not guarantee IOVAs stay below 4GB when
dev->coherent_dma_mask is 64-bit; it only prefers 32-bit IOVAs via
dev->iommu->pci_32bit_workaround:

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

When booted with iommu.forcedac=3D1 (which clears pci_32bit_workaround),
dmam_alloc_coherent() in amd_sfh_hid_client_init() returns an IOVA above
4GB.  Passing that address to MP2 re-exposes the hardware addressing
limit, causing IOMMU faults or corrupting peer buffers in a shared group.

Querying iommu_get_domain_for_dev() also couples the driver to IOMMU
internals unnecessarily.  Setting DMA_BIT_MASK(32) unconditionally fixes
both cases without restricting physical backing pages, as
__iommu_dma_alloc_pages() still maps arbitrary memory into 32-bit IOVAs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5609de9c-66a3-4c01-=
af8e-c24e6da18b43@amd.com?part=3D1
