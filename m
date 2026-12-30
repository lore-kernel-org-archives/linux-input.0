Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617625;
	b=eW+4Np2Pkh/y+/OzgSppFnov2mzwOwbu4Udaw9pckJrhzCA9s3Cocean5S9m/hjzMj/D
	 k6ukGLsG+QXdfb1ZIgMKYYGYlSAJE+T3vRufxVOpV9NNkOsXy+HASckc41FlJuNtq8BI5
	 QFSCBE6CK2gxe0HWzavJJ1ts2f1OwR6OoE/pHezdWbW/QHF1sYriL4ZzvSVNqBUIZJtuB
	 i62rTRmFBUmsaHRVymGQw4e1IH8ocYvnzGV5kMcgRsKUkw1e77J1+zdkCtecRW4RLu1Tk
	 yrCnuJXlqEi4AIxPMdUUiJR08X7ELlhwxAK8MJixJedYQG/2onqdLRzpD3h23g6Mcpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617625;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I+FveQWNp32qSnHg6X7EXLSixN3JmMpVpODaz1DwMEU=;
	b=1+PxUChl/zlgdlhvEMFsBh46aJZhaTPy1ROfGM9YwoHZmweV4nXNxTnK8rl8FXD54sii
	 WEFWsM/CQdXQGNNVXRb4c0zZkp7I/u9Q4u+xgc4QOitX+KmhDfxdZFnGD0rJu1NcL9WuA
	 9As8pXLcn3QiWC1C3uAilswcvbO7w+nGrU9i634zvknKzHMXMy3XfXGqGZ8B1LVeRjFKx
	 7hDlJprORSw0LryXau8ZPm5nlBNFWIF04TjbPCpZk77mHtotEbx6l2Pj4qsQNKwoEV9OG
	 VH/ymc0cM+Zdneswwwieq4OaMtzFeE7WAiZpTqdoECCLYiEcehV7Yl6uT1UtTQyBOmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcBrYC3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA3B606A31F;
	Wed, 30 Dec 2026 08:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcBrYC3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6394B1F000D9;
	Wed, 30 Dec 2026 08:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617625;
	bh=I+FveQWNp32qSnHg6X7EXLSixN3JmMpVpODaz1DwMEU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GcBrYC3Z7bHASoWrEHZFTcC2qlFnRYFN+eDtqh1yC9Nnj/MgjrlMwIzZHiex06zuT
	 F6NrVO2z8kIqjJzN1oCfhR+WGHx3Kd7w7ucBATj58qVpuichgy4s85vBzcV9qACVkr
	 jl+neVOFqcXi2ko9xntPbZBi2mZKb5z0+G/+bb5KNm0EEq7tYO98J4ulpTET7wZunQ
	 /8pLIPSzEEG8qo1bhN2kbolwXdxIdQNFKgcXspAovFp8Gk2E4wxj86HnT7a7HMt4H/
	 DAjhZ8HLNcwNGumKkVCkJjSbVpizf+6Izzv1/kUp/MIDVsratyD/3oZQStHXb/7Nmc
	 iYwAkCpgyXiGA==
Date: Wed, 30 Dec 2026 09:00:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harpreet Saini <sainiharpreet29@yahoo.com>
Cc: linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-input@vger.kernel.org, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: Re: [PATCH v7 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
 sensor
Message-ID: <20261230-exuberant-savvy-myna-fcff1e@quoll>
References: <20261229-paj7620-v7-0-346b8d6e3b83@yahoo.com>
 <20261229-paj7620-v7-1-346b8d6e3b83@yahoo.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-paj7620-v7-1-346b8d6e3b83@yahoo.com>


On Tue, 29 Dec 2026 22:26:37 -0500, Harpreet Saini wrote:
> Add Device Tree bindings for Pixart PAJ7620 gesture sensor.
> The sensor supports 9 hand gestures via I2C interface.
> 
> The GPIO controller properties are included to describe the
> hardware's ability to repurpose SPI pins as GPIOs when the
> sensor is used in I2C mode.
> 
> Signed-off-by: Harpreet Saini <sainiharpreet29@yahoo.com>
> ---
>  .../devicetree/bindings/input/pixart,paj7620.yaml  | 92 ++++++++++++++++++++++
>  .../devicetree/bindings/vendor-prefixes.yaml       |  2 +
>  2 files changed, 94 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




