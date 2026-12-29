Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798503730;
	b=G+GBlQJ6lIwVY2LhFoc0ucmw+o0X8AzmVAh9sRuFzmYCoqVKpw7x7++btlnJY4I6QiEB
	 M4auav5kVcYLMaDLpktPOtTOzVJ2iMz7lnzO/Sw+pt/ilvCWDiRoTGe9Lb8Pz9XKgBCAy
	 RywuBgedeqH50+gyqXF6HIfvj5vmr9v32JPbHwmULjSCeddz92RjSgQxn//PIQm3Uljwc
	 DaaTfhTt9qPdIAkb9VrPWFS5xmG15PFfIAdlTahw60N0mCjFH5aO1F8XLT5UkZkx+Toct
	 lZ6DUaXA+2aKT3v8ZTN2YvDM2L+W9V4fVDJqOhn48bv2DD307G4v2uQ0efkJYDMPN2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
	b=3D4iV09a5i53uwdyKHNsJWoFLF0slomumcTgu9inQMAsDh2V8wrrloPHr4ED1LXepf6W
	 LzbD9drg8dizSEuu9RUuIe/u7t8VTi80ZuZkJXEO661t4R8u3f9g06hLWbVwVlHIEC3nK
	 6KC+w9a7githDzyWfcS7EP6Gv1Eyd7NcU3s+lGnySLg9hIxnV7E9d+4a0zmC3yxwpM+bN
	 5zy1ioMUOy8grgjcqOFjrwQYgz7ZiJrVEH8Zdrc4y3iPTvWNcOnQHoWHrhxF/1pewA6Xl
	 jAucJGL7e3dlHaV1fWAHJ02WKHbrgsYCcC2t/EaUOhAiRM5V7Gxi8obqp0Ccuf06zLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoMEUYK5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF51E606A697
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 00:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF51E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoMEUYK5
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7dbbdb25f95so3211898137.3
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 16:22:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503729; cv=none;
        d=google.com; s=arc-20260327;
        b=MvnauVyailsI4Ffx56I9KCB6TFf62ZkEfVjtyklEZJcKJso2J7jesKLB2SytlQIhfg
         5zrFvVvLfSPJ9OjfPSvdGQQDbjCWJ6913h84RbwIJS6c/QIvF2b3T+9Aid3T9xclIbQG
         a1USixz5GnZHTdshE1o42etVhsjXROy8xaUwYxRCrISiWQdyxU3ZA7aSko21SRd/UvPy
         w2eABGJJ/O5C+XRY5HhE5nC3Fv7vrP/bt1DgwBpBz6H6fPMe5IkQpHMxoyTYnuK+MASw
         gYZHL9WPB204f8wnzDy4Crl0dv0ddzzNC3Ernv50JZm9aqGcGqXCssxAlfzD7UyUjU4o
         7O0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
        fh=FCkb1Uvg22ZQ6PBJkoXEBj9NYr2m58kLYWV3157ZVqk=;
        b=RJ5PGVB0Yv9a9uMIawXV9+73Tacnx5Q/h2pi9DdpUSdA5xpyg7dJ5HYyqcmh3r/jIk
         PcuoOegi3QmAkHDMwblWDlLFD3YCAI3YfUgj+L0edlmVLBizfnpR/m0PKjqCqrZrePMQ
         eKNVEXrEZSRBvVmumYVzpVICiwaip7kK4FhYesTHg1bgypF9cm4lJQH5uOMR4DOcIRyt
         +eGyqqXzJlMT+06oV2MKkUeyFi0qIzKwcUVqWEjV7FuDhtmQRh27t2ga6UMw+GgxTNE9
         hOpLjycfgBSpnmlPI0iQqDj6D65kwt52+6bx98hPjGJlL54kwKb90UGJ3aGjD8/Vv/Ab
         ptgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503729; x=1799108529; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
        b=yoMEUYK5EntrYZ4tBeIPcepoejgkGcP3Qmsc26G2sqJqYRYl8XuHHzYSTR/JG/xYjH
         a9byAPvnpgvBgilheL1KopjuFHgRTMejbVjCo5E2U+fKsabV6ucGC8n3iNjiX6bWdhDd
         6JESyZ7Ds1PLpI5xsDsq4DNuyrQ+qzIupf6inwBcreNcHAqxbgD+o10Y8l0h2YIrRIFH
         d338gzPFQWZLBtrCL2Q9ZoZKe/cHn/UhyWy6cYy2wn/pLwnf5XvApxdVydl6qkUsZels
         uNID5cT5jO2rtNSk1dV5zNvP0H+vX5ByV9I/j7n8/5S+6so3lWW/L3mX0mUVwZ3QIwKp
         0NPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503729; x=1799108529;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mI/CXpWUHagsVZn6pIiC8MgRH4319BFfUHYNSFqdWs4=;
        b=xkKAuu1fPyg1uqQQAR8fUh8TYb13+1PkgjnXjjrYrmn2CZC5PXMZVDP6PpKpaUTAM5
         ZvWhm3nLJYV/4KmkVqoSLrAKDDkDwdQgQXfPoEslB29OCNZy/OCSCkKHgMj1vCIGRW8x
         2Ej2IRBHj98fetxi8H2SADJY+WXOAu/LYZSgKn4hba5mhT7mvsdm+CHGB2yysHefEBzI
         HV4ayIgpNT3A8uDQV2eukxba+GtJ9BuIqi/PHqUJUPNjKDmMu1ZTlUS9tDFY3rrKpjIr
         govnFS+fk4ylEhEvvu/zUG1NIi4Z0QJzWUqvXnWvmrBYGI9sc+Uzf+DeljmrLB0qwMgh
         Z07w==
X-Forwarded-Encrypted: i=1; AL+hErExni3nydirdJ27TqetK00XXEQf2l90r+oy17JrooXolm9erxXaMZwDOwjrJVQ9emBZsEQAlcaIkzb7pA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGHjBLzXaBPvfy/OohLiIhz5AfC38oA9G39wtbaLivrTjKPcu0Q
	SjdCRPtiSBkYjHgCdi+hChjJiNn4aHgFoA27ZXo2D91XGGrbwBgYasrSbS2zM8bwC9ljA2lcpoY
	yNnr7bog/m6A0v9iMz8hAy7OqeQbE2Hs=
X-Gm-Gg: AZFdTZfFiRfHf3L3oP0Og0eMeCd8jetEqupBgTtgeKPffFA1ONBLvEQ0YdQw4CSqY7q
	uD3DfMNNig006wmc35bWuSWPhQAOEqnXqA2A/t2lQiuywj8lZhyPOrVpA4gbbWPxIpLUEBo6tXx
	QPL6vgB5vdBR95S+Qtqh+HtAFdcXLmsNyxRGqBwAFTiymj3SsQn1XzpRqNpZBj7EQ58y1G+YmZ3
	p8gqwnfO4CcrMJw1cUFArMWuJ7HIsEoJY7P00jIhPQYYVBgaUrgK6UBb2EvJTV2NmZEm4ufbwLc
	/z4XFYUSjWVX+Ha0E8Svriw6mWkjZdml1x0EBSrO5CvqU+f7jD9hCjHGLv8QzBjwt1nqgZpt3wq
	vDb9zkjMxn1wdqTbRe8D1ocwTj45AwDBgjVEyNxeKMYNfJrCIFvI6jc6KbtntcHaAdtcWGbiCcz
	PorZV8nIsuyFLIuyQ2COneBqHq0ik4JlzavCIgY7rcSxn+p6ypdsADq9EsJA==
X-Received: by 2002:a05:6102:50a0:b0:7dd:88de:19b7 with SMTP id
 ada2fe7eead31-7ddc00dfe7bmr6208369137.36.1798503728716; Mon, 28 Dec 2026
 16:22:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 19:22:08 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 15:15:55 -0500
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 15:15:50 -0500
In-Reply-To: <b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-4-mauriziocasciano7@gmail.com> <b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Mon, 28 Dec 2026 19:22:08 -0500
X-Gm-Features: Aa3M54pt9zN1o24GLW5Fay01D8RUtFHHT941whYEhKzJTTam7m-SGmGZWdCsEr8
Message-ID: <CAO7O_xhDSv1XOPZpoTbBVaGvrxv6TjAVETjcX_ZtXmB5YjTABQ@mail.gmail.com>
Subject: Re: [PATCH v7 3/3] platform/x86: lenovo: Supply Yoga Book actuator
 properties before probe
To: Hans de Goede <hansg@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
	linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
	dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

> I believe that the solution Dmitry gave to suppress the drv2604
> ACPI enumeration completely using the drivers/acpi/x86/utils.c
> mechanism for this and then just fully enumerate them as classic
> I2C clients is the best.

I'll drop the notifier and add an X91 quirk to skip ACPI enumeration
for DRV2604 only. I'll register both clients in x86-android-tablets/lenovo.c.

Both _PS0 and _PS3 are empty in the published X91L DSDT. I'll double-check
that on my tablet before testing the change.

> I actually have both an X91F and a X90F (or maybe one of them
> is the 'L' model) myself. So if your interested in helping out
> with supporting the Android model better I can help.

I'd be happy to work on the X90 too. Could you test both actuators on
yours once I have a patch ready?

Thanks,
Maurizio
