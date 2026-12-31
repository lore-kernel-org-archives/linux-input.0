Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702772;
	b=2KnjJbgPrAp2kWpXclDhnuXIoMkaDx2qJ7RCnJE9o3HN3yl6IV5Xl7pqAqKLfsya8uV+
	 LWrOUkAa91lqhDL5u21Z3EdEAHdwicNygL2WjdwTPtzyfRaGqjy/vhnxjxZ4Ef2K7ooip
	 1HfMmRaPo8N3pLPBlZYYh4aZjEQSMxE9HJR3V3wPIpZBLvmuaawSQF1H1GEaws4jAevNT
	 QivVns6MCrbUB0L9F5uOESUjjIGuga8cDksLFaNYzGH7bLemnJJsTzWgSUG1HkiBxMI7a
	 WiBy/SIZC3nc64Kyvbh1t1DI7XZcH7GSgUccds1iWhLM2Ulx0im/ekKWMarlSEpMIpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702772;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y4EMzqJLRazLRCK9NmZjn7pNWr4FCGuRURM45nxdv7I=;
	b=0F41olRsxOarfnxCl6cPeCZ04ar//wNuJ5P/xbNtncM773GCjSHlbGzZ0srkxuq+qNod
	 W31qAmH4XSW/V1nXRp0A1+oItaMQ0lKv7Qvt10Iqo1ItzyTlpEDhL88NPsLBs+y9fhwL0
	 14vdyLBlOPQa6FG6Lm1d07Qu/GZTaCKKc9ibeR8lKJRkgxgx+0nCfhV4vRD/zWpGj2nta
	 9hX5JxQ70XSLfC0HDC0oPzw3LZ+PCEXCSgxqcry6C1VgJFWh3xOmBHEsBJGwacBUo/T3E
	 TqoG07haeHVZzPDaea8qLs80qIEIx9w3XXaEuTle3tgmzoy+vnzxbzgtSW98P/G+0nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MdcRBN/f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B915A606A31F;
	Thu, 31 Dec 2026 07:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdcRBN/f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419D41F000DB;
	Thu, 31 Dec 2026 07:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702772;
	bh=y4EMzqJLRazLRCK9NmZjn7pNWr4FCGuRURM45nxdv7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MdcRBN/fiiVAAS+BgHdyr6WZ+f4WyZV6ZOsZRZ5ToPMCYWMcy0Pi9+WI/QkEhtSXE
	 SMSwhcZxITOu5U3aRut7nqe/E8r+WPlOAkDQtN2Wf1iXfEhXW5rhOZrX3xUJ4xsZXz
	 JCmXGx3r0KwuIKg4NCaDjZA7WS0CHPiWGKdvZzcKLDfSjaXmq966cg1Ou2xCFgKan8
	 Tm/17JwkyCwHdoV1xmTIB+xk8+tDLovZFNvze9zsrToivy17R854ExtJ4cOoD4Qg/K
	 B3k4gV/1k4kImsRylRZjefbtyEWAnljIj8zck/guwI7VLt1nkDwDvjsJFRuZHuhfRg
	 w7fFAQ6NnS4gQ==
Date: Thu, 31 Dec 2026 08:39:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harpreet Saini <sainiharpreet29@yahoo.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v8 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
 sensor
Message-ID: <20261231-tasteful-wombat-from-eldorado-2c5b5b@quoll>
References: <20261230-paj7620-v8-0-49d10781b37f@yahoo.com>
 <20261230-paj7620-v8-1-49d10781b37f@yahoo.com>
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
In-Reply-To: <20261230-paj7620-v8-1-49d10781b37f@yahoo.com>

On Wed, Dec 30, 2026 at 03:16:16PM -0500, Harpreet Saini wrote:
> Add Device Tree bindings for Pixart PAJ7620 gesture sensor.
> The sensor supports 9 hand gestures via I2C interface.
> 
> The GPIO controller properties are included to describe the
> hardware's ability to repurpose SPI pins as GPIOs when the
> sensor is used in I2C mode.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Harpreet Saini <sainiharpreet29@yahoo.com>
> ---
>  .../devicetree/bindings/input/pixart,paj7620.yaml  | 92 ++++++++++++++++++++++
>  .../devicetree/bindings/vendor-prefixes.yaml       |  2 +
>  2 files changed, 94 insertions(+)
> 

Feedback from Sashiko looks reasonable, please address it.

Best regards,
Krzysztof

