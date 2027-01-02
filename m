Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880305;
	b=WxGW+aV8WSIPBtbLTIzNSDxBmFTcFvl/J7mHYrLw9aanhd6ZEqooVTmXpjL/jAj57Az3
	 6YMg82uDKOjSClWvkl+O9lGxQnGV3vmKdCL8ZbF5nu5sZawDRLCHSFD+9dOB/DqP3WhJR
	 F9ke+WGeWqb4fSbNtHjW2q5eCIWGwG9wALQhIq42o3BvOd4DPZu22gaBRq+dV9reFdeQi
	 FCpYJXgV254KyJp6dwmpZMTYE52wvoHkRNp5LY9cHtB3Z1yEG7IsdCLCZhXRtmGsBl5Fu
	 eHV6ujLtGw6s4My7ULC/J1m6syfuFQujLxxTp0fc2DenTZVRYzZ2V+lajlQan0fv9kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880305;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wEPnRVu0SkPDXcdvmuP6Rgi/nn7AXHHMz6rT/2i1ai0=;
	b=yqA9wb+vPhkTBrpVssbXSM2QQTBRKU13YQwRb3vaTYCqIlKkiFW/RKjXpmjrH6NIUwkx
	 O9vn7QMk7NcCv2KuIhyxSpB2DdfG+F3P06znp8V/o0XKtLmeiqjNjd7oZHgUWw2fc8gcH
	 /1WE6fd46fhchLl0nCUfm2mE0sTQ40AzNpQH4tH52RJwYnUi4jGwSuHU0YG+eoQHqO17g
	 mtV5EZeV52dW7r0lfkvDFFngNuUYCwrlhVUiCOZWmOzAQ9957zwvvc6Z26ck9dSf14iaH
	 TsES6w1v/N6FJb6cN9UYobSWhViCb19YQTybit9gfIJNKD3HVNc9NERoQ5Xt1xpCwEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7L2y7Uh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B91606A31F;
	Sat,  2 Jan 2027 08:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7L2y7Uh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5011F000C4;
	Sat,  2 Jan 2027 08:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798880304;
	bh=wEPnRVu0SkPDXcdvmuP6Rgi/nn7AXHHMz6rT/2i1ai0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y7L2y7Uhryr4EJvHtYax1YhPrt3bckKsS50o5mG32Em7QKqyMhVPszG/zGkGKhZSQ
	 8U7c33aUqIyQFEBSGEX22R5sVyn7kzDPBQRP+fNe7auMxyFmUBdY+bU/56dxM/IGPF
	 taYVD3R/W1n4mAjhObjEBnshncj/PHVt6nG/kxdYTLbQF+SMx2AYQDZnIcGdIyv0I6
	 S+Qw8ik/Ud+CF+T+0Gxdf/kHrU3bHNIb61loMC+9Zw4yxP0+6E5nuuJTFL44bvhnx7
	 llJkONtdZjzy2JMP/8q3EONjOsq8ztx6PO14L9hsYATuPaHaXDI+eUAV4p1H6VucWV
	 l7qP9hy24j0nQ==
Date: Sat, 2 Jan 2027 09:58:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harpreet Saini <sainiharpreet29@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-input@vger.kernel.org
Subject: Re: [PATCH v9 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
 sensor
Message-ID: <20270102-handsome-parakeet-of-enhancement-620a1c@quoll>
References: <20270101-paj7620-v9-0-9fa842085045@yahoo.com>
 <20270101-paj7620-v9-1-9fa842085045@yahoo.com>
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
In-Reply-To: <20270101-paj7620-v9-1-9fa842085045@yahoo.com>


On Fri, 01 Jan 2027 01:58:36 -0500, Harpreet Saini wrote:
> Add Device Tree bindings for Pixart PAJ7620 gesture sensor.
> The sensor supports 9 hand gestures via I2C interface.
> 
> The GPIO controller properties are included to describe the
> hardware's ability to repurpose SPI pins as GPIOs when the
> sensor is used in I2C mode.
> 
> Signed-off-by: Harpreet Saini <sainiharpreet29@yahoo.com>
> ---
>  .../devicetree/bindings/input/pixart,paj7620.yaml  | 91 ++++++++++++++++++++++
>  .../devicetree/bindings/vendor-prefixes.yaml       |  2 +
>  2 files changed, 93 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




