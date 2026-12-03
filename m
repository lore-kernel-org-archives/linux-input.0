Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293701;
	b=c7BZ0cHwBUOfviHeSmltzR1AfmkfwIBD3kPxpQgTwUq6EP7S0/3tat6f1ltyUKhHAGjT
	 Nz6h8VPT3J4wti4Ts9NRyvuzu2HbZkOJDVTKilZlZrdYyHwzMv/t28NKGPil7iT4y4NJk
	 Z72kkiTz+6a8xj5k8VsLoEj4wVIeJhceVg70EN8RBf3cXGkg7O+VBBRZByY3GrC6tD4hp
	 h0RaX0OhXeKxnHUi9QlQLQ1ShShornkrdbU5gmY9y+WkdJotLfUdEv/xpA0hYBu8Kjn+Z
	 sDGdqhxGKlLH2Mef1hnlhXDsijYmT8B3znCVzX1DN+MKsSW9M9E5NfbNu1/RFboy78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
	b=jGcGy9CVEdYwJ2/l2ozbc19qqMWvCCpfDtxfDeTOA2E8HK0U9WnwtpkscMHK8bOk9ntF
	 rLbI17MDV/LrgxEnMT8qBw6Chsp16nm7X5oLgwafOqROMiCEJwY4kXq9ZowslfCxNFzl8
	 MIxiAmQDP9c16AzRACjPO85wL7p2o3cKuTjmPacGP7LQp74OzqDWpTUnh93py1t5PzwZa
	 OO8DMkem6Gu1Q8l2/DQu27V8HzbB8Fgu6JR6XhjBwPTki9NB+d/vrsl8Twj7hlk5Gv4LH
	 yQClMKSJIz/AFbtv75koMeb3nJp/3dgU5G52XuQb7Gva1hOl1vfELaF4MBGAhQALF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VV56OlWJ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2C8606A332
	for <linux-input@vger.kernel.org>; Thu,  3 Dec 2026 10:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2C8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VV56OlWJ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so446154f8f.0
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 02:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293700; x=1796898500; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
        b=VV56OlWJpkTDetRL3dvPmM/CPQzEuV4Inh1pLSVJN7I0AvbZJPwYaFtLJd5+qtuP/o
         R3N0qt6IGjS6JN9JujIXyw0wcxMpLVf52wsVk357AjJMCPA2Dc6ZBGL+4bpUQ9snkIKo
         BYjSjRDV4xvGtTjQAmSD1qTwSXBafAWDGzjRicbiccGSIDVQemiALGau7fn3qmTNeVBz
         aiWw5cxE0rs55U/jM4ek6HvIzlc8EMr02YJHr94UP50EjWRslzKM6ullfjdHvjyFSoGj
         kMgiryB9ozG4wacNRpvnfN2eWJqz8LjbRtA4IHZthh3I+LVcKNtRdoQz0hl2xTYfFyVN
         TkqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293700; x=1796898500;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
        b=FoEe8it9pQhIWvnN92EYAPTb0KAOEjE9BPNkjAaZMOUyUUyL31l0kXyZURVR/MTZ2n
         fgqz6FxVs+yYI9GFc3gTnzwQ11BbvfH4rQ8l412LrXWgDTJsDB5TJWw2rLKG9EkUrN6w
         jtXir9UriUYxbmklJ1cqhxOGtjnNoqT4F3wvsBJTYUUq8OxETYWLkK+aHHUthQ783Dmd
         Qd2pe6YVJHZWnnkutTBgttRjlstGsixrgwsOHt5Y5zy1sqVoCzdyXdvHZ7ZCijQ25ysu
         kjez9SF5lRTgb/WOgWCVbVj4b77cAEaVS2mYCwuJbP2S2H398hKZE7yBb9f+gYXTi4rL
         Qz+Q==
X-Forwarded-Encrypted: i=1; AL+hErHgcLS9GTXK/rIDdlL6PETzT5+sRlwH7hQEVU8gWZl6Opy7X12tZo8xnNiKfdFuWupZV0lbCJoG2W3M3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q3Nq9Rm3d6TBfqpnaavPuBrKhT1nZyuJkFNlGNOiVNtWCfmws
	D7SMpTDVCoMOTrrzR0xx+UhKf+kqQIsF2yiJlpCdXD1sLT/WynL9QpA6GMSKQ+buzFQ=
X-Gm-Gg: AZFdTZePqTE2Fd3NDhUL1zMVDwXQJ27ZgTe0qPJLGJ68b7r8hMkowwDW4Q8Lq8oM5dM
	9/cF+BhHEJ4GXY2AoiyPpPJj8FoRyh8b2KiRXs0dMueNDMe9+qpggbdfq5wtMGL4RpRSZ03RlrZ
	sfkggDPOsaIWIyuscYExbsEOmfpR3l9kCoM1tVDSEEz+RXfmHiP7Aj1sEnzsBm7PTfCrndU7GoG
	Y2/4BhSBxeFZa5Fp686f2RP9+g+GZtovH3gHGriqed0CL2bpfVGSAB/Z0TMzGcCe448FeQkU+kh
	8U83STshcxxOORfYDxzaGJJgp8GCYubHWOw7M9+350+Rv5GQBxCQZlZ4jQ5NpJH8QaDZnMkZ2kl
	okxFvSzWBEH/8Lb+zqpZ//7x2co6cPaWgxXiLe96TiUyFZz+G2r61Q73dqh06BjptPzbpc5ScaQ
	6WXQguowBsq+vJRJpT+0lB3oa/IL78Z3Gy+fpKjclB/Ea9FI5YHDc3Ys6J/pOftgXkcUoBSTkL7
	7ewZ80SpXooL46wIv2uqFSm6Rn9Q3z3FJNcO4cSZxl3d8BrfxPMmROCELOgFeFacaVPC9Au5bQT
	+pZXHwUEXimcoIWVj8IhShfX91IovPmz4g==
X-Received: by 2002:a5d:64c9:0:b0:4cf:f441:d72d with SMTP id ffacd0b85a97d-4cff441d8d3mr2272349f8f.9.1796293699937;
        Thu, 03 Dec 2026 02:28:19 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm5237882f8f.59.2026.12.03.02.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:28:19 -0800 (PST)
Message-ID: <9b9d07921a05c8520fc53552f7c59ed6f7d8c2ac.camel@linaro.org>
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <lukas@timmermann.space>, Lukas Timmermann
	 <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin	 <peter.griffin@linaro.org>, Tudor Ambarus
 <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>
Date: Thu, 03 Dec 2026 10:28:38 +0000
In-Reply-To: <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
	 <awz3XATT4k0l4T0Z@google.com>
	 <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
	 <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lukas,

On Wed, 2026-12-02 at 19:15 +0100, Lukas Timmermann wrote:
> At first, I tried to do this patch with regmap as I thought it would be=
=20
> cleaner. But the touchscreen isn't really register based but works on=20
> single commands. As far as I understood it, regmap has features like=20
> caching, bitwise operations and handles IRQs in conjunction with=20
> registers.

REGCACHE_NONE is the default, and custom framed SPI protocols already use
devm_regmap_init() with custom  .read/.write callbacks, e.g.
drivers/input/touchscreen/goodix_berlin_spi.c paired with
devm_regmap_init_i2c() in drivers/input/touchscreen/goodix_berlin_i2c.c

> So on second thought I kept the transport code and just did=20
> the split.
>=20
> But I have to say I'm still learning when it comes to kernel=20
> development, so any advice is always welcome. :-)

Regmap is great, as you get tracing and locking and debugfs for free
and it's a nice abstraction and you should be able to get rid of the
manual I2C transfer code in this driver.

It looks doable - you could do something like regmap + a separate
cmd(dev, u8) callback (like drivers/input/touchscreen/tsc200[45].c) to
allow for the 0-byte payloads (SENSE_ON|OFF) and custom SPI .read/.write
for the framing (like drivers/input/touchscreen/goodix_berlin_spi.c)

That would reuse devm_regmap_init_i2c() and regmap locking/tracing for all
data transfers (except the 0-byte payload).



Cheers,
Andre'
