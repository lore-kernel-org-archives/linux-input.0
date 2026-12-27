Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348258;
	b=dfdEZp2rDyG5xchhQDtHjFh/OA+ZFhwnIkU0zqY42vVo2TcwaH9VYE/6WGKZmwwaN7C8
	 b5gco70vqVsL3XcrCInr5iBQSAUAgoLM/UXQKEZ5SrynlkBjMvYVBGPXBXtzyKAddCh84
	 /ecY1VLWlrtIEPv0RSj98NAOnC3t5kSZ5YkHVjJj/YkvZivlhPtghK9QAEyjZwzD3Q5rc
	 CZAIseMhRNmMIiAIxhpYjLOeC55Xx/4SOYOpsDmPgVZwcoSfEeuDv4psIequClhO3FEg+
	 NvOEogAAKckXWj3D30T0y0kW7urgWEwqNm7QI08oF7WC3zhPk63Kw7Uqa3kJ5w+8SKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=9BjPWp+LOHMixu8V4QSDuJfz3RRXvTvrzvlT/i7hGFw=;
	b=Ha2/EUv9uNTWZXNGJZLiGXYENICrtFZv++eUnQpCeApSH5sXpbhhf1nj3g9B9UIY4zAY
	 ytdjwP2XDxtW8ouyiKyRMQgXZo78pp0tH8R7A5tZRjDFtYlhiisQNmspM7uI4qpJmH7Sf
	 SVcW+wdhtsRYflgKn77JzNgMwPi6AEOghSf/e5lXHt+/EtgZNdQrxJWV8cfX46dspeezX
	 xhkNtT5ESef1q8LOXMBmYNIdZJ0stwIaMaeR/YQ12hXdbaN6JabUznXzAwOlvXvIZMdcS
	 C/hSN7IsPO//IlpSIMwvixzTCAh7D4pSy8F/Icymjq53Byuu9wUISCQNl0SIgUi3mTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R250V/sn";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED729606A31F
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED729606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R250V/sn
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so6651788eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348257; x=1798953057; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9BjPWp+LOHMixu8V4QSDuJfz3RRXvTvrzvlT/i7hGFw=;
        b=R250V/sn6vOnGetSfbu0y/ocCiplE+veK0PXt7sLWD4P5v8xLQlKm29A4Qx6m/xe47
         2avAYcwXoeHPXzZIbJYRBmIhYo56OZprTC7RcYtD3e1FT4LPiskGRdFEOVkGWGaFpd0O
         zmycXHWJZbKSiFIwWENoqrjZMxDBN3YY/P6VwWTIzCiwwkZb2HorRmVPujmD7kFjIi3y
         z4bQ7b3hL3twPlleY1FyEyznjU1td5r47DHAInjaxK30I+7H3DB1CYiX0fFhP9d7bbaj
         f7Wc3WJc2vuj27DYWoQkRxnIh78YvPhN63KY5IGZtx6u8zzMpLYmMDpNl6m7OKElKg+X
         boOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348257; x=1798953057;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9BjPWp+LOHMixu8V4QSDuJfz3RRXvTvrzvlT/i7hGFw=;
        b=ZCqZ+gn4stquzeu3ILSs4iCN1TU3iPQcgNuSoWPdkbzlss8GHXMRq2fo1YqiD8d7ai
         J5O6U5inV8gpriKfAOFM6wB8qMycdO4Mv5NR87ORzjdnuO4wK99OLYEDnMV0EgfV49FC
         DQURZqvwyaNUCjWhxEV5YrfgZbXiEoUQkfqvPy/RLU7W8ct2t1qs4Oev39tRP4gH2gSM
         mrlBq9R/tENxt0edCCrlqK1G9QXwybjacRzUlpbnbEl10XNGxAGFW+nrAx7LNPlSTaB7
         OSzd5dv6u7b8D5KywukXZLRB5ZoNU4lvcVW9fg0x0+BTzt0yhoviSq1oFv5uQpaW47r7
         hfNQ==
X-Gm-Message-State: AB4q+uHvcD3Eys8SYxNgiZNI6uGeT3r7vUxrhmapc0j1/oAeb78d9i5R
	CAoxHkfHY4FD2i9yvQqRFK8hBnv5nRdQWuraMboR02UKBG1HP9C2znnX
X-Gm-Gg: AZFdTZdnYfA8gjDht0IKjbn33jQB5i2wZUa1mfjvWyMo+AgIVp3kyMLXdSpOlOKDplG
	Z+KRdHuj2BDjBvJDIxGgdxQ0PyvJ8nt1zUMqMvdU+tkxdmCjNY0O/IpVcsbImNOthVb865x/B4e
	CY9w6n45kaFMDTg/0CmTubb08P0vvkIw56e7a8X+5YqTRCMBZqkreh/O/hNNyp1UuRlrIY2e+13
	o9N80fT9ejw8TL1/8sJm1iHbTqh/RI3ylIO4eZleB1jwz2bjjNJwmrvi5d7+G5d7zYQS2tZT7N/
	uPTa7q0gfyDcgqaOavhbs2HHVRY6zpneX8XCsO8HR15b0g7lDiAMyw6NT+rkIv/kIeDvlbT3x9q
	yTWESRr6Yq99VF4zPexRGExLIGi58fe3vtaK0TgtrCR/n+6ntnF1nk+IA96JUEB71SNLD+khunl
	FtolI0ALJK9f2e9j9Jb9dL68HuBk1L25Y2sbICQ4ZcbSDRGg2GxQ9nUaqXuL/ERaguUj98Kx6dp
	I/RWONLsCzaCo9tiYUPiIPwdL5ebVgOtXFQwsusmuI+U9xVLn/TZ/c3q/EuEHJ4TufnS5PuFhe3
	geTygVTErnm4tkjtreHSB+gc5xJknLDccHy2UOSlMmZSFHMF38O01h7NcG95id6H26tJY7dXtmu
	qbpCk7F0fkmyRxjE=
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr25500349eec.14.1798348256878;
        Sat, 26 Dec 2026 21:10:56 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm28590333eec.7.2026.12.26.21.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:10:55 -0800 (PST)
Date: Sat, 26 Dec 2026 21:10:55 -0800
Message-ID: <004e9fe972cf0264540827cde65b988c@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Murilo Scolari <murilo.v.scolari@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - stop output URB on probe error path
In-Reply-To: <20261227023030.263389-1-murilo.v.scolari@gmail.com>
References: <20261227023030.263389-1-murilo.v.scolari@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Murilo,

On Sat, Dec 26, 2026 at 11:30:30PM -0300, Murilo Scolari wrote:
> If xpad_init_input() fails after xpad_led_probe() has run (for instance,
> when input_register_device() or xpad_start_input() fails),
> xpad_led_probe() and xpad_led_disconnect() may have submitted
> xpad->irq_out to configure or turn off the controller LED.
>
> However, the err_deinit_output error path in xpad_probe() jumps directly
> to xpad_deinit_output() without calling xpad_stop_output() first, freeing
> xpad->irq_out, xpad->odata, and xpad while the output URB can still be in
> flight.
>
> Call xpad_stop_output(xpad) before xpad_deinit_output(xpad) in
> xpad_probe()'s error path, matching xpad_disconnect().
>
> Fixes: 4220f7db1e42 ("Input: xpad - workaround dead irq_out after suspend/ resume")
> Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>

I dropped the now-redundant xpad_stop_output() call from the
XTYPE_XBOX360W error branch, adjusted the changelog and Fixes tag to
point to 4994cd8dadcf, added Cc: stable, and applied.

Thanks.

-- 
Dmitry
