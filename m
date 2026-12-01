Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158698;
	b=YFPqxgMr9xsCibOxOfXombEnobRsCx9escK1fcwpWazjtrVw+DN6dtSwjKnBGnFq8e74
	 RfefKKx11ZQA88fh1qFzpENMlkRMDFg7uyLK15WFcnpkfL5zfZAk8aH3QWhg76bSUrvti
	 loZVK/AWTAXONkBc52IxFDisMeSwe6lVF/PWgagPrcvicDaNYblZezXOdefSOjND3xzse
	 kbx4ieR4u7Dk8IQcGwDm5S4omgQLQf94U9aAQL3xlttp/b2+K0MOEESqsPDmvlfC37BuS
	 7DP9P354Kxn5yuD1D8N/9c5EnazqAlOz6+M9tP73aFcj7JkTksTwvIl9VR/1ckUoIwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158698;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t48RFkhFeFuTs8/JYeLIeOsnYFQA+DO+KlMuWiHCTCY=;
	b=vOeG2UlPekJGDtKaKpJjBFMHxJkJ7Y8F0Tz9zH4CX1aSVLMoDuu8FN5ftmGBQ0oauX6I
	 +Cv4UpaD8mYY/P/zJkqOqhJlWy+O4VlADH6uEaYWU+FDewgAPskwK63ii6eKpG3JPdkP2
	 pSqg+X1nvlqguVxI1BcaKCs2vpYbWxPXCxb/S4SuZ4gMAMuw1e9h1K25j+bQrZl9nOX0v
	 nyJUZLEYnBu3/q965wbzHwtbPOVrSEMj62HK3ZoFTpOBa832htTeff/oKgcKzVWYdAzjQ
	 brmeZukL0u5uZQ7Y8t9aud2xOPhKeFiYHcpOKEszO5VxJUc8uWfLeNabLEy0grK4fWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqzGg+ry;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DDB606A32F
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 20:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqzGg+ry
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0454C1F00899
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 20:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158698;
	bh=t48RFkhFeFuTs8/JYeLIeOsnYFQA+DO+KlMuWiHCTCY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CqzGg+rySLQvTXNQOW997pDHah+Qk2Ze90V/LjNshs4oi+BBygY3JDrk+pOi0FJTk
	 8eNz3E3df3gM9NbrxGr7QULC/ZiicSTrbkoND0N16yd9gHLauv1FjabbCldIVgCgSm
	 +GomJhX3qQbGc6gZChQDGNA6wBlSkKRy/mymJTJ4QaJWKO5Wvw6uRlB4Aba5YU/y7W
	 8FYmyq+0BeADPQEFAj5EPNUxRq1BhxsPacEfjD8Ft9OyU+1fUwOLsRM7ukVnoJ6POd
	 lCjbWvdrIFGAtleDzffVG2PXofoMMbFiXbkLmYXlzj2b0y6ORH3YkEs/LYKi3XfZhb
	 quan+OHy2fTdA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3683680edso770450e87.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 12:58:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHuXH+QsI0WQ+8Svo+eep0pe9g9XRNs7w5hR5p8prnKKJFrTVWi5fWPofWdueCbquG9/dfjAKbvlw+KA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+lojzERI1g9PUdBbXT8BiqjAvLpAfD7AWrtOyv7Qr+PY7V/Tus
	vYfrkFn6XDJkow9SDfRz4QpunQGQulJ7oFbMiSa40eEH5imhlyQPERRzk783gIWK/3Ysj/OGWdm
	iy7QxjnCrXqe0IsHA/fZH1ngaHX1wMLc=
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id
 2adb3069b0e04-5c1bc6f633dmr11845562e87.4.1796158696796; Tue, 01 Dec 2026
 12:58:16 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117200423.19561-1-michael.zaidman@gmail.com>
 <20261117200423.19561-4-michael.zaidman@gmail.com> <sashiko-outbox-219595@kernel.org>
 <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com> <aad705560d3d562f7ad7703092433a88@gmail.com>
In-Reply-To: <aad705560d3d562f7ad7703092433a88@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:58:04 +0100
X-Gmail-Original-Message-ID: <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>
X-Gm-Features: Aa3M54o5wlOoOQvsCuZKTKgleEE4lsnnPQeAQS-bTbudjXkp--wbEXjPpYw9MLQ
Message-ID: <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, 
	Michael Zaidman <michael.zaidman@gmail.com>, linux-input@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

On Mon, Nov 30, 2026 at 5:35=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> Yes, kernel/subsystem/gpio.md in review-prompts would be the place for
> it. It already triggers on gpio_chip usage anywhere in the tree, whereas
> a separate pinctrl guide would not load when a driver avoids pinctrl
> altogether.

I don't know, it could be a mux between i2c and spi on the same
pins and a GPIO driver wouldn't trigger it.

They could appear in MFD but I think Lee would immediately
see it so that would be safe.

> That said, this rule is not really documented in the kernel tree either,
> so neither humans nor LLMs have much to go on. If the diff below matches
> what you have in mind, I am happy to send it as a proper patch.

This certainly makes the kernel a better place!
Send it to Bartosz.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
