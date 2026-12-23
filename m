Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050046;
	b=B+Xm+8SoIRtojgVWQqQi7es+TJ3p4ac70r+Pfm8ELjgOIxnX+A+9L/aCISqnY3jSJhXx
	 ZVMPvdFnMadKyqd4yaREY1mxwStQJrocUXnSsrbRPm8sE/fwlAK5A3XtMUFW2EZdLFAnd
	 nn+ts72/JyPggLtVKrOcZTeoUiizmUjXIgiRS9TnaDyXwihOmg7JuMMJ4YP+WnRkHjPF3
	 prx8U9rCzZ6u9H1zNjPtHk430t9MbTW2WdXmmKZiPcSMJXeMGy2jJ9dx7D9f9iuwNTxMN
	 pCOBlSM59D2PoQ7UXhrqSNOYnXapFo+84RJrYSQSwf+IzCtBdKR69WgdBQmF+p7lRRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XAl1H+UcgV9yninv0R30uOPn4vJ/hcdJHd3Ow3fmMSg=;
	b=vWq/852w1qZSUA1+I4xZLr7QDiKbKwvDow24PnJrl5+bOfYheFSvFLFN2l67rZTXn8Nl
	 z04SI93VO+jEQloeonmRR/z7r6vPt3xwXgmCnJ31+BCpEF+ATs00mS8vCPsnLmhuCEUUI
	 y8qKH1xaxjNoVck7GtoOP1mHshi5Kjav4Duudlay6HAsIlRGONIh0tnLEvAnuhwniI2jv
	 1x//WhZ13XFyzmhtc/775SC0j0FE7wMwAId9Jvm7NKJt63xz/aNpcBoTgC4h+A+eDrreC
	 e4sF+7L3nI60BMbZ5ZRCgfFyg5ToAtWaFYmvfPaa+GaZjcoBjhGn4Gqn9y5EJ2xk3Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qriJSRUb;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264A1606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 18:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qriJSRUb
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so1985415c88.0
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 10:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050045; x=1798654845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XAl1H+UcgV9yninv0R30uOPn4vJ/hcdJHd3Ow3fmMSg=;
        b=qriJSRUbzCzISYH5wzdATnV07iN0ssK0GXN7hxhzVfGIZPEDwiUjUIyJgZ+6KSHuyG
         U9qPEBVvOIyQIu6HOUg3pGwaTXqsWIIR4VVxJfd/rCk98CkpJkWGJBFj5N3R1EPSez6k
         ntJuu/d7hlFI14F/BJ3Ppm5DCxGxEh4PR1LQ6zZvNSf7Li0kyX8FHIhvjHDC0ItrXJQv
         D1LhU2dlVnyRvh1C5i+H4lw73rDSg8KjUMdnN6aPPDfDUmx1gAAajrUymCuYtCVEvPHK
         +dnhaQXR1pWtP4eB0f+vpYRdINX1MvXjDdYxnij8PmN20MUwHUuBRmqM5tmdfnuGvV5C
         woxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050045; x=1798654845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAl1H+UcgV9yninv0R30uOPn4vJ/hcdJHd3Ow3fmMSg=;
        b=fNMN+xwFZF7D9/AzbZV67qwmXWHH0NQf7WHxPfIlmTWho1ZVjSUFc+cljT6beRF4on
         ALA4sXwwHGJj0bwZxYnPPLbgao+4aHQLYPiF2QwSDBNpXVgYDy97zWuIZNhgoYhddUJR
         dlOFSNC02qANrFGNt2zvGdD5YVaDwtsffTTeOv9uT5MJqvtjKgImWOx5AjuhNw+yYvNy
         8vCa491w+He7vVDQe/G7N0B2uk8vmrDtciGR7T1siVa1LCTqB7adTbYo9VPG7EO2ixAD
         VViD8N1K90qkdf37eiLltXapgNbRngZKi9Cr7ARiaKc7tXKc+tEKecycMXngE5eScPw9
         94YQ==
X-Forwarded-Encrypted: i=1; AL+hErE43R5v08uGkYbiAuZk5JZEJAwAUxg+TZ8nyA0O2YxLvmvb9vUazdi3oIstIYt01hGwvb02/j9Y5dirAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFCXOl5VTgoZVXbOo7ia/RRhtLDbPk6ASG2K4rlLKwRREW6oxX
	1Lk3qyoNsNSa4yTMqNSFowCNdWXkfRLH5Ozk96AQPuESD9iPmBEGmfK5
X-Gm-Gg: AZFdTZe+qBYJ1M3QcD2q6qtRawZooo0hLxaL6+e3otf08nACXyTdiVuXNhu1oA+f3Qs
	qUMmTeNpkMCNdn1iZvhS65P0AGgVcz6PzDRG2DH1nll4nyBZoJOOqk20/RY1TGBivsjCDs30h9s
	9+LGFL3j5Imvc0MBTMLAKqKVVqQHDlzDVHDQVYesq3VJ91l5fn1DyRhfKEVc2rgnuKdcxVGIUZl
	l3RZJuldG+1U2fBg7kcLFaRlgJPQcK6PPLgbJiMXseaKdlnCOPqZO+cMjuUPmR8MCiO78MUzxBI
	6X/TtouhSrADaVLVZuWo50pkCgQVY48sJbSWHj01Wj2sip7lrBUujVixTQNotLpA03TLN50CZf+
	cRK9+8qJddiKyaDcdAsjFrT1BdvePUgsjVPfjNyDFxMXI73ukW0YcvmsaDJIh+uxPa6XEmz9iQs
	aHL0rUI0QdJDdSUK/yP7GEOtYdIpHJiCWHcAVIHi9vSiQpUIAABZTZtaxnqNzFuxNHUB6brOit6
	NyuPigdzCGPL1QNO/eieOdCqYygW0De2+Q7u4Xzh/PVz5tQ1kCd1zvfX96g1j+puVLtM1+8+Ea+
	dW7WEfCgq4MnhCOL+VfFyPbXNiMfhnKRpbiIJYHppFLoTa0XB+eMjNHb0iQLJdXhdyZGybU1v8U
	zQo50J/IwpoJgLrJF
X-Received: by 2002:a05:7023:e50:10b0:1c6:fb26:839e with SMTP id a92af1059eb24-1c9b62b83demr5260114c88.9.1798050045104;
        Wed, 23 Dec 2026 10:20:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm33407693c88.2.2026.12.23.10.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:20:44 -0800 (PST)
Date: Wed, 23 Dec 2026 10:20:42 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jeff LaBundy <jeff@labundy.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 5/5] Input: goodix_berlin_spi - validate SPI max
 transfer size
Message-ID: <aywQ9TMpqa-b0dZ7@google.com>
References: <20261223152259.2165114-1-lee@kernel.org>
 <20261223152259.2165114-6-lee@kernel.org>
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
In-Reply-To: <20261223152259.2165114-6-lee@kernel.org>

On Wed, Dec 23, 2026 at 03:22:32PM +0000, Lee Jones wrote:
> goodix_berlin_spi_probe() subtracts the SPI read and write prefix
> lengths from spi_max_transfer_size() without checking that max_size
> exceeds both prefix lengths.  A controller reporting a small maximum
> transfer size causes an unsigned size_t underflow (or zero
> max_raw_read/write), bypassing regmap transfer chunking.
> 
> Return -EINVAL if max_size is not strictly greater than both the read
> and write prefix lengths.
> 
> Fixes: 3aa182bbc5b6 ("Input: goodix-berlin - add SPI support for Goodix Berlin Touchscreen IC")
> Closes: https://sashiko.dev/#/bug/linux-a8b8e506-08b4-44c4-bf67-3c8ef31c6da7
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied, thank you.

-- 
Dmitry
