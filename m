Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097520;
	b=BbfWMA4XY3+GCct1rE/vNnyzTTc5rvTsHO3OjnHKg8GBGggGAlCUdfmHctH9JUBOha8d
	 +Ko2KZwTZHFDsChv5LDjy0hy/UteNckPqQUgiBsTfsz6U1EepPUMWFP14NXq6iUcjUKwS
	 g2LIjxX3zI6YJamYD+mSbGSq867DW8DKRRihazBmT+iUjzWTfQTiBcr4WTcs++NFVLh7m
	 f7+Tor4os3VjbuIUWg605fuSTBnniZ+0+De971BvmmDagKGeBxgC6T699v3BBb7pK7+2q
	 fih18fKQwHA6meWhFQnXbJabs6EDKKmEQpAF5o8sOOQJlvBDlkZXqfQW6Lc24EGXsdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Rnx+tX/iksBPShob1aBIXLqtI0lHWM+iBEmkhV5BPB8=;
	b=JL9vN0gkco9MFDeKL+4J9yno+DnQFm83DCr+QHFQlwG+qHTtw7wX4PPfIa93oDRVRuEh
	 Y4W2Fy023kal3IEnzt692q5li4CoUH0rmRxkcH7sEWwJoL0H6iEAkOpaUSXi1/JUsms+K
	 Thdv8GYEcSyEtg0cnh4woZz7Npb1ym3JpBcFvtDPnDpReEvH2WNH2KlwTRKARvNWb7NU5
	 S5tXXQnFqw6/BY56gcWcnPREDAYpJ62o6pz7ou7QC6gsb+LV1mEQ+63RnvQosb2FEnc2+
	 FQGZVCHmkEgd6M77DCkp2/XNkxb+UkgjzeS6sAfg+HeO3qnzemqZt5E7gP5nhoZ4o0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1OU2YUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3749F606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 03:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1OU2YUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30A11F000C1;
	Tue,  1 Dec 2026 03:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796097519;
	bh=Rnx+tX/iksBPShob1aBIXLqtI0lHWM+iBEmkhV5BPB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J1OU2YUA4VUGwPCYmkzkiyKV6gvf6KU0NQ2bkIWniqH5Lhcp78DaeKJ6PslzPDp0P
	 YHVVtDSdJoREctaO0hW3xmwptfOiPthtO8cFZTUtkDTU3ExOoJZPOI3PM3It4d6XuI
	 pb1XLcM0ifuBQ+vIE5FsAGD3kazJ4Q4V+WTbwD9FkC7kgfC/ViEejBI345emXMC3dx
	 bexx75WSqLMersdZDxp9FF8Raw7NEflnOmINrO8l6JjE0al8mDgX2hIDZPe/EgB3JA
	 9o4qtrMTM9vCljC2Ay5BzVUo/v/RN72cbid/sTps0t6Tlv6l7L+Ld9kmCxBFZWHsBt
	 O4Tc9LU7zoAjw==
Message-ID: <sashiko-outbox-242475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] Input: ili210x - widen the firmware address types
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aibing Chen" <chenaibing@cmss.chinamobile.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261201035212.105-1-chenaibing@cmss.chinamobile.com>
References: <20261201035212.105-1-chenaibing@cmss.chinamobile.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:58:39 +0000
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
- [High] Input: ili210x - missing Signed-off-by trailer in commit
  message
--

commit b37cc900f57c44df663d60c1a8b3f926f69b5acf
Author: Aibing Chen <chenaibing@cmss.chinamobile.com>

> Input: ili210x - widen the firmware address types
>
> The firmware write command carries a 3-byte address, but the address
> variables are all u16, so an address of 0x10000 is truncated to 0.  The
> firmware blob validation explicitly allows the last block to end at
> SZ_64K, so df_end can reach 0x10000 and the dataflash area is then never
> written.
>
> Widen end, start, fw_addr, ac_end and df_end to u32, from the ihex parser
> down to ili210x_firmware_update(), so that the full 3-byte address range
> reaches the command.  Use put_unaligned_be24() for the address and for
> the CRC instead of the open-coded byte shifts; the CRC is 16 bit, so its
> upper byte is the constant zero.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/all/202112071130.VjoibOrG-lkp@intel.com/
> Fixes: c6ac8f0b4ca9 ("Input: ili210x - add ili251x firmware update suppor=
t")

[Severity: High]
The Signed-off-by trailer was placed below the first "---" separator
line under the v2 changelog notes, so git am strips it when applying
the patch, leaving the commit message without a Signed-off-by trailer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201035212.105-=
1-chenaibing@cmss.chinamobile.com?part=3D1
