Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568965;
	b=2RA02hsAgsedR1s1m7xbYkz8Vk6UK9ilUlsA+owDxMCwb7fHVYLEpPZTkpxIyFCIx9x+
	 IRIERhHNNQknfV6N04REBej0OMeM+Kv7z6P3b7bNBFs7FU3p2zPh+EmLvxqOmnq4FfPnA
	 n1h1NAJ2Al4E9dHeagRlqx0hgW7q2OyDRaCytfQSjHGSI+CFejmYqvWh8waGJ3NzTneXg
	 KMMPS2AqVeR2PCWMib0lBSQxAQewgvozBmgvrQAd1dsgJtI73UXiTqL0Dgo3TWQ7BhaET
	 KQfwfBqF91lScVmydt3Mo1bV+9nqGW+10dh0onEEhynxO+IpPw5gwFRKjfN7Xm0f0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1bSsBf5OK0884fu5KIqOY4RCMzbgtulubVKmCIxSPOw=;
	b=j2dwytlLsBz+44t8cRzfftBWzrdU0Zpi9cSqbDQjPoOeOGUrBFDIDZ9aQy79OZotzEbV
	 ezerNTxdrrCW+2mw3uTIdpQLFyOTB/aJAUFgO+74cxhtRhYS/Q+f5YS2Y1AWSvYpGuQwI
	 li9e4iKgCbmZoxh7x44GDV2oWJ5vYZCosTaWTT06z3uAIYKd8Dz9+6qx7ysprc47G2CKu
	 JLabnKKFIuRQ5PZPNUMRyX+uEuJRpyAwvac3x1xpaD9r2HEd/vkFXydcqXDpQR5o0qyLp
	 BwcB7PdFItwuYiCVLW15Tc1w8VLFhi0PK1Q9oEt7def1JWUP0k2G/RSCyfTH3FxAb8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cykian.net;
	spf=pass smtp.mailfrom=cykian.net;
	dkim=pass header.d=cykian.net header.i=@cykian.net header.a=rsa-sha256 header.s=google header.b=AZnDFrxd;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DC3606A335
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 18:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58DC3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cykian.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cykian.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cykian.net header.i=@cykian.net header.a=rsa-sha256 header.s=google header.b=AZnDFrxd
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560203069c7so74610571cf.1
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 10:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cykian.net; s=google; t=1798568963; x=1799173763; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bSsBf5OK0884fu5KIqOY4RCMzbgtulubVKmCIxSPOw=;
        b=AZnDFrxdnx6y4Q9hPLOlcCW4OQsyTfh9HGFnNynZvY5ILAbYKMcTFt1RSpBXqhLQdj
         bbgBizLvvCRv0lWur1QfzLnbu+uAhGHiarrEUeXfLHFuWwL78UhCudsq3fA+064BFTZc
         wGIDPLVieP+JEJOFNZJQUhs6Tu3v9HrP3NSP0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798568963; x=1799173763;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1bSsBf5OK0884fu5KIqOY4RCMzbgtulubVKmCIxSPOw=;
        b=w+6NDpGVUoW6z6CbAEMqBr98l3W8fDZjEJovf40MDJyNvys7UTzJ5U6nWggFxJO/GI
         UUsjwA0092mUzpfCrKpavC8uVVPSXnM9IY9rw5VPR3r7AIlH9LULRzMS9JGSwwe8riIE
         xdpPwGB1Gw3c5b1zbjd1wnznNrD6TVDzBzBrs5BeuPIFyCofw4d4ogX/Cj3vpj+jPAog
         Dn8j0dEY08QvJE2SC2zSjViqHmcWc9NYFo6x3wAbiCEJpzrytuKmfH3eYT+mYSTeE1fR
         PVbQXeojTOQNMV7YdjNoAsXkFeMUVX8ZgdtTRw5YjFvF+pGk7+EmXhyqwxtfeIjUPcbA
         IEzg==
X-Forwarded-Encrypted: i=1; AL+hErHS+jad4acZVWmDOsVt89xOyX/ixlmTdp4Uv7K2gkHOjb60ax4Tf4aZibGvj+X1AldlCcYB/FHnarBg2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQbgRxWr3nZzuZAZ036mAQa6bpRevlAh24gUfO+MGMNLqSczXT
	6lFHUGJB9C2vA1weug9jL3vgZ4zcOiNDF7q/7aLRlSY9RlrbNdtxng2654knUiTsfr07qKdtFbj
	se2JYcg==
X-Gm-Gg: AZFdTZdGDouEMQiS0mMh6dlriOtnRISMCPYTUctk3g3ndMbtsp9S2U1jli7qL7EPGs2
	o79CTVecdpjGgnw164g9z3ZeTfub1AS35nQIo3ogaj7cGj4i1f+FO7VAXjCqDplT6Wbj//0mZNF
	EezLzWnwNcYlMuz7vrQZwzR3dZXA2cs8Hq2lbo4cajb/igI5zCQbR1oWYdlR86W1+CmqMEitYyd
	yjUHyfIgbsCeOOmjhxma6y/9GH8iMxB79M1n5fWxfOpToi66NSTE1JPERdo7TpmYhwZBv1EDE7C
	NMhj7Ufm2rxXBXgoG555ufvZfsUy1y71z/rFR/5oohF3lFcrCIy1l0sF+Tf3rCW8DHoTpi5f79z
	iU4c0IcOO0AzswnzI6owlf1C8zaVPoVdRd/Gqm1784zvc0CzMHRyCXWDDNZqhf6J+XoIiLE68zp
	rzUNhOBJ3oAoDdoXOtdLgJlIin8gCc5BONxqrp/fnXBEzo9gjpmWaWrPQ/F4RDqBuI9hP1qqsUO
	eiVwy3y0qCAEF2FTSDbBo9MGcZ7OJ+m1oJo/Xhv0q2umZIX1egTq6FtwZnOiOJ1PO1+pDMv407u
	CN4LdW4kDkCRbxVDloRyPAZC8egzC40o50RONyQZq+U+rti2wmtu85h6ItKHXxjfXmLoTo3ayVg
	LGZu1h39NANoXrsAYBgayabQP
X-Received: by 2002:ac8:5f51:0:b0:55e:ae5e:8db3 with SMTP id d75a77b69052e-5608f45dfccmr382958781cf.27.1798568963297;
        Tue, 29 Dec 2026 10:29:23 -0800 (PST)
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com. [209.85.217.49])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm254275611cf.7.2026.12.29.10.29.22
        for <linux-input@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 10:29:22 -0800 (PST)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7dd88740877so3493731137.1
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 10:29:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFeCuvfNk4UVGEbvC+I1uBBngUthT/sBUFgFJ677tR90mcHQxy54AwghuhtnL4l0n2RYnNKVXON3oaY3w==@vger.kernel.org
X-Received: by 2002:a05:6102:b0f:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7ddc00599d4mr7510314137.20.1798568961958; Tue, 29 Dec 2026
 10:29:21 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAARcAci8kyjyvHybfYi+sMr91JqOCDkzpGPed1E=GB9ScyEc2Q@mail.gmail.com>
 <CAARcAciDCkQs1xnzAomxO6D9RWxSyiWBrFnb=WWoNv9SF0oPgQ@mail.gmail.com>
In-Reply-To: <CAARcAciDCkQs1xnzAomxO6D9RWxSyiWBrFnb=WWoNv9SF0oPgQ@mail.gmail.com>
From: Bertrand <ba@cykian.net>
Date: Tue, 29 Dec 2026 10:28:44 -0800
X-Gmail-Original-Message-ID: <CAARcAcjUhKrr0Rn7h9jKjJckwmctwynGX6XVed9x1dRCHXmnAQ@mail.gmail.com>
X-Gm-Features: Aa3M54q2ktpU09hlbP5qv5X6y_X_9oT9w2A-4dvpIXUFdfP5980s_ljLi6ONG60
Message-ID: <CAARcAcjUhKrr0Rn7h9jKjJckwmctwynGX6XVed9x1dRCHXmnAQ@mail.gmail.com>
Subject: Re: pinctrl: cherryview: INTMASK accesses fail under chv_lock,
 I2C-HID touchpad IRQ stays masked
To: Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> On a Braswell laptop the I2C-HID touchpad stops working regularly
> until its driver is rebound. The cause is the touchpad's bit in the GPIO
> controller's INTMASK register

Quick follow up to add new interesting data, including a
confirmation of a failure mode I could only infer before.

2026-12-28 13:57:25, uptime 50 h:
  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write lost: wrote
0000c10b, read back 0000c10f; fix rewriting
  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write took after 1
rewrites (fix worked)

Another lost mask, repaired on the first rewrite.

2026-12-29 10:11:23, another boot, uptime 54 min:
  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK read wrong before
unmask of line 2: read ffffffff, kept 0000c10b, re-read 0000c10b (fix
uses kept value)

This is the read that the current chv_gpio_irq_mask_unmask() does
before writing. It returned all ones, and a second read right after was
correct.

Problem: The current driver would have written ffffffff, unmasking every
interrupt line of the community, including the GPE-only ones, and the
next mask would have written fffffffb. That matches the values of the
12-24 23:17 event in my report, which I had only inferred. With the
fix, the value comes from the kept copy, so c10f was written.

Nothing else was in the kernel log around either event.

So far the fix has run for about 3.5 days of uptime over 6 boots. It
repaired three lost writes (two masks, one unmask) on the first rewrite
and ignored one all-ones read, and the touchpad never froze. This also
shows that verifying the write is not enough by itself: the read before
the write has to be avoided too.

Thanks,
Bertrand Achard
