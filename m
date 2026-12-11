Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007203;
	b=4WI4fpxFzuldgPHd+kjKi9dKN1Gg5ULt5qKyp6kVyTWtjT7lFT8MX570PILxKvWUW++j
	 enwjwLApXuWIe6DVPCQ61j7P0TBfRG0ETXDLw4N8CitoHC/ANkHu6zY7J98bjVPFcuvhl
	 0eA4vUQdeqqrMyMX5gNKkm1lR/1nSCO0sZk7iXpJz84bn1Sznz2ilEKCW8AAmlAio+/pd
	 PSxRHRYOJV+RXj4fqCHaJyzOPRZyD46mMowCNH23K+gelCHmwNb6U9ukqQE9N5yqV2/eq
	 TZRTFv3Nll8XeMkVZGGZmDu89ULIdESeg0DXGcIuUAPJsphalx4OLnBEmY/lBFyX6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007203;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=B6CN/cE5KwKk2Z5sSMWbk6rwKSs7OyymYdj63wfIKNM=;
	b=0JQr8hlnDlXNP06Lc3zcdzgJOqayl0C1uu/phNE3eoadgk7kp9jHMAdLUh66q1bvPRXa
	 AVmQaKRy253y+964EXM2mrc3vgN94u/Lp0f6d+sn+2snTwVVzLpJf5FyiLdcjuytrnPP5
	 mPhvDjOjY5T/bqRVAg9qtY3vAHGijAP8N/pMlVdvN5pAvBQ4o4k0gmdy3+MNJsBWCym9w
	 ii2e5p1KLbsWLd2Ge1UQWZTki2RFGCgYrhd2RcfnjvNs7njZ1xERIxsiSL1O3xozrWxtC
	 E0RtkFCnGUj4OgcgH5IjNU9w7RyBRluFil4jBxO19BkGzGphWiQoXYtAdLmt3QIqNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HVCrVT4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B80606A331
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HVCrVT4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 140C91F01569;
	Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007203;
	bh=B6CN/cE5KwKk2Z5sSMWbk6rwKSs7OyymYdj63wfIKNM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=HVCrVT4UiclRAApw6f37yQ34+ZQ+l2DQD4Nm51o4zOgFQuS+KPgKVXFJ5BL/BqC/D
	 KAU2t3MKr7IKLwsWdPGOzxIpNHMmbUovAfiDgFZ4l4N38K4WpDQ4/stDeCkGdbf2Hx
	 E19ghvHlTg9tPOKDLnPPqVQqY0IjhQOlxs7cyAbNSs6DuxOzUh2mBaGlYbdsiQPjqF
	 aM7NqCb+DKRk71bCi8fjN8XGKBgIwNCGqBA7BSc5ukk89hiA7y3fmXy3w7bXUj8zH6
	 WdOlqm8QW5H1WIfkUfwxqgH2SwSNoGmvNSadjjdxBFcYLYH3vPnd8mf4umIdSNWn0u
	 /Ci4EaE0igedQ==
Date: Fri, 11 Dec 2026 17:40:01 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: WhiteDoor6767 <gururajnaik166@gmail.com>
cc: linux-input@vger.kernel.org, benjamin.tissoires@redhat.com, 
    Basavaraj.Natikar@amd.com, Sandeep.singh@amd.com
Subject: Re: [PATCH 1/4] HID: amd_sfh: Fix 32-bit DMA mask truncation on
 Renoir MP2
In-Reply-To: <20261113213533.13139-1-gururajnaik166@gmail.com>
Message-ID: <566r9577-4s1n-933o-9285-5r76s47s8s69@xreary.bet>
References: <20261113213533.13139-1-gururajnaik166@gmail.com>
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

On Sat, 14 Nov 2026, WhiteDoor6767 wrote:

> From: Gururaj Naik <gururajnaik166@gmail.com>
> 
> AMD Renoir MP2 Sensor Fusion Hub uses a 32-bit DMA engine. In upstream
> kernels, calling dma_set_mask_and_coherent() with DMA_BIT_MASK(64)
> resulted in allocations above 4GB (e.g. 0x110ff9000). The Renoir MP2
> hardware silently truncated the upper 32 bits and performed DMA to
> 0x10ff9000, corrupting active user/kernel memory and causing MCE
> hardware memory corruption faults and bad swap offset panics.
> 
> Restricting the DMA mask to DMA_BIT_MASK(32) ensures all DMA allocations
> remain in the 32-bit physical address space, restoring stability.
> 
> Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
> ---
>  drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> index 1234567..89abcdef 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> @@ -298,7 +298,7 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *
>  	pci_set_master(pdev);
>  
> -	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
> +	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
>  	if (rc) {
>  		dev_err(&pdev->dev, "failed to set DMA mask\n");
>  		return rc;

Basavaraj, any word on this series, please?

-- 
Jiri Kosina
SUSE Labs

