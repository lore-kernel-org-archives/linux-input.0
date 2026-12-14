Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284849;
	b=WT2FLdiVBk3JI1eT9YnGaP+4pDC/hpwjvJcO4MxurSE2b+1/hr2PU6kXG2kBIIlasP/g
	 KP1EPBHhjgalvG2DOTdQWul8K0xm0wesJ0ZC3QI2GT1m5rb0tn6ADR8tnC0lQcz8+wCvO
	 6wn2vyRwM3nTczbBr/XK3FNRfliWxEaDTJ4zzWEx5ZiMwnsHavVhP+h0erAmNUwVUxeBm
	 QWyDFYFfiF/O4iugRG8OEuG5zjR1CB0JmQX/G2TNfSmnsHGU7UzA94gQYeopnDlhpbnuy
	 n2yeWk0AkUP+sAoc/C79+t2Hxa4G5VS+zraXhKty7kPgWy9a+kiYtLkGvIBSw7Ufcrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284849;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=C5tM8Kd31R8vpY8z6YMoC0sTAc/L+dolvtoTyP+IbxM=;
	b=sj5z4neIm4Eydwhgz1QCa96q2QJxttfiMUUUbWt5tqme8rFTeTnOx+JKBlmM+vU8RCqc
	 7EMkc4prJyWYxML//0M9PxJB1b6O9Dd4LScznv1TIccYBEH1eq0nhvbqCWM8SuCPb6GPi
	 Zd+jdWJ7vcYqCcvEXEsyw0ROTn8/Y8R+J4InTdZ04EUO+49pwyGN4SsbRauK0uiEYxf4n
	 JfvF62bhFCTdiEt4Tj+k9dh6IdPBf4gtAkCXaPbf5Z2ZKCzXLDdi//GhOn2TaEbNzF+aB
	 mxFo9DiTjNugY2AakUaBRVcTowDyoIF4F+qsYeGrg+jL/es6VCiLPmPZuzn7UUdXC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIQnAzVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D34F606A31D;
	Mon, 14 Dec 2026 21:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIQnAzVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1021F00936;
	Mon, 14 Dec 2026 21:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284848;
	bh=C5tM8Kd31R8vpY8z6YMoC0sTAc/L+dolvtoTyP+IbxM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=lIQnAzVU12P2oz/BOlaB4YbCJ1paVHZuiiamUrlV4TKVVFlaNjDfhywu7vp68kdsL
	 RIz8ni3Czm9EbRhJ0YxjDK0SC6axJtWz5OWKWKSmJR07I93xLNxXNJEgXFXkHX/SnY
	 Y2X44bLkVkyv7qNfTQMWMHeMc7L1QYk6Uovvci8KSbY4e6MB1hym3RYfY5gf9fZMYp
	 SmPnSf+vZ4n1lRP0TBGe4/Gsb12TpVSWD48g1vNRU3CgJSha61VfWJ0DSVG5MmmERE
	 NqCHhuxELwQOSv0GWHLbjwTioGAeC2UR1dWg+JX4q/hgzSVO1pt1VCpr+B6iD0zWj1
	 tugqG5I6rz58A==
Date: Mon, 14 Dec 2026 22:47:26 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Gururaj Naik <gururajnaik166@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    Basavaraj Natikar <bnatikar@amd.com>, 
    Basavaraj Natikar <basavaraj.natikar@amd.com>, 
    Sandeep Singh <Sandeep.singh@amd.com>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] HID: amd_sfh: Restrict DMA to 32 bits and add
 Dell Inspiron 7405 quirk
In-Reply-To: <20261212073109.16992-1-gururajnaik166@gmail.com>
Message-ID: <94no8077-r8nr-r693-rp6p-s9s349ooq8s7@xreary.bet>
References: <20261212073109.16992-1-gururajnaik166@gmail.com>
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

On Sat, 12 Dec 2026, Gururaj Naik wrote:

> This two-patch series fixes 64-bit DMA corruption in amd_sfh and enables
> working sensors on the Dell Inspiron 7405 2-in-1 (AMD Ryzen 7 4700U
> Renoir, PCI ID 1022:15e4 rev 00, BIOS 1.20.0):
> 
> 1. Restrict coherent and streaming DMA unconditionally to 32 bits
>    (DMA_BIT_MASK(32)) in amd_mp2_pci_probe(), avoiding >4 GiB allocations
>    and memory corruption in identity/no-IOMMU or forcedac configurations.
> 2. Add a dmi_sfh_table[] quirk for "Dell Inc." / "Inspiron 7405 2n1"
>    calling mp2_disable_intr so MP2 firmware acknowledges sensor commands.
> 
> Both patches are based on hid.git for-next (commit 563171caffa8).
> Validated on Arch Linux kernel 7.2.9 using an out-of-tree build with
> these changes: all four advertised sensors (accel_3d, gyro_3d, magn_3d,
> and op_idx) enable with DMA addresses below 4 GiB and stream cleanly via
> IIO with no MCE or memory corruption faults.
> 
> Changes in v3:
> - Rebased onto hid.git for-next (commit 563171caffa8).
> - Per Basavaraj Natikar's review, changed Patch 1 subject to "Restrict
>   DMA to 32 bits", removed the mp2_ver >= MP2_VER_1_1 conditional so
>   DMA_BIT_MASK(32) applies unconditionally, and updated the commit
>   message to reflect the identity vs. translated IOMMU findings.
> 
> Changes in v2:
> - Dropped the HID report routing fix already queued via for-7.4/amd_sfh.
> - Replaced the global intr_disable = false change with a targeted DMI
>   quirk in dmi_sfh_table[].
> - Added Fixes tags and corrected patch formatting.
> 
> Link: https://lore.kernel.org/linux-input/20261127044717.129941-1-gururajnaik166@gmail.com/ [v2]
> Link: https://lore.kernel.org/linux-input/20261113213533.13139-1-gururajnaik166@gmail.com/ [v1]
> 
> Gururaj Naik (2):
>   HID: amd_sfh: Restrict DMA to 32 bits
>   HID: amd_sfh: Add DMI quirk for Dell Inspiron 7405 2-in-1

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

