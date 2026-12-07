Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673753;
	b=rxyuVRi8IKfMnCQv5ZB/LH612yMphSDByA01hhfQGKxzSn9RCLwaKdPpknyWcAgQz8Cb
	 ODwYifA/ZCOb0fZ50z4xTFgLZQ9uGkK5DjLgKZmrBecIQeoZXCLlZW6Z97tGzKMbEVm3v
	 RLsxXBFI45+lURqJ44kxNGGqSrktzMLUjnwKeNRN+B94i0aLUjxrGsblGEdxm4HEZgHzw
	 koJ7gGnEgRsBnAYH4lZjF8nW7vyQNwCpb1UVdsNSyigf5fm+qmsDF5Dijwpvbt2Oj1hp4
	 1kedR1qp85ZD/bmal81zUKZq4wZWUbzjp7dew+yYNT+09iEsc7aIoHyvuiiaNWJ+Etg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673753;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3cp7DwySiJfI8+MkMvvnnR5jvWsvqCOXVDe161uWTII=;
	b=0VYi6umBoQDsjUvMXZIYggG+pRHkGXW6KKlqa64NC2I/cuOZQTV42NRKMB718oaJR04U
	 kED3xzmid/qf++u2WPbc0LtK51GT9TtTcz75cOnxd5nc2eo1GBOy0nV9qF2c+cMeYvLoZ
	 E3Vl1iUri+EyJ0yKgFMEHiR7TD/MPSQLSQzy0p+UL87OHsslYIvYPdEkDCLuO8FC6puXw
	 MoC+YQRx4TamzESQFxcj1CxAmxTTeWjtsQ/RgjX9mcGXp2n5pjM39xHvMoAq4Ru95jWhK
	 YjuOo3qf1zahZO72CYLX3xmYQvCzmi3qiLAtJQgHCj67hZkrg90VH/+UzDk+ffZWjRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KB8enDQ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E9B606A31C;
	Mon,  7 Dec 2026 20:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KB8enDQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA4A1F00936;
	Mon,  7 Dec 2026 20:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673752;
	bh=3cp7DwySiJfI8+MkMvvnnR5jvWsvqCOXVDe161uWTII=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KB8enDQ3JrMOhHFrEQq35889hJLQqnWANjDESJJITmFPrpZDlVrutZAB9AEWenUv4
	 R6y4uTdjS/uBC+6B+uwpB58mGtvFKfxEspbP8Sje482wn8eWGTgcF6WJFFMoU/oPNq
	 In5UPDLL1188je8kxxhqGNdEMCZ10DlFIKpSxGUIkZoV4imDLhDUtDKXQVadUdT55R
	 xa/ISBVvMWb6dhraJwFpOVzRSSWC2pHO82KQuY6RwCk2R+f8BGKWZTt0/Fp4E4Psc0
	 8jArPUR6MyFHeaY2v5C4u8qyTJzuI8FcRdUYzW979Ceq6zsvsxD4JZ+udhF5Zox2Pq
	 3wduBlkyz1gMw==
Date: Mon, 7 Dec 2026 14:02:30 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Conor Dooley <conor+dt@kernel.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-kernel@vger.kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	linux-samsung-soc@vger.kernel.org,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH v2 1/7] dt-bindings: input: touchscreen: samsung,s6sy761:
 Add S6SY791 and reset GPIO
Message-ID: <179667375043.2980846.2384391093001816765.robh@kernel.org>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
 <20261128-lat3st-google-raven-touch-upstream-v2-1-1be5c1029087@timmermann.space>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-1-1be5c1029087@timmermann.space>


On Sat, 28 Nov 2026 14:51:28 +0100, Lukas Timmermann wrote:
> S6SY791 is the SPI-based counterpart of S6SY761. The register map and
> commands are identical for the subset the kernel currently implements.
> Therefore add S6SY791 as a related touch controller.
> 
> Optionally, the reset line can be controlled on some boards,
> such as the Google Pixel 6 Pro (raven).
> 
> Also reference spi-peripheral-props for the SPI bus properties.
> 
> Signed-off-by: Lukas Timmermann <foss@timmermann.space>
> ---
>  .../input/touchscreen/samsung,s6sy761.yaml         | 51 +++++++++++++++++++++-
>  1 file changed, 50 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

