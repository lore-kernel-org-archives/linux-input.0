Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796091981;
	b=MZLfrqd2MC3l3f9l5LineVRXQtyYc+kue1DthZWN8cPdFpXKZSoDjsmCP3x2714hAEp4
	 eM0bb3lrfYmQ2m7wtnYKucgi4v/TOkz+jlJszd6PKPifmrQ3SgAbfHFBPbcOmI37pwbu9
	 4g6oAqN7hsbdzlnDdEEwHTUaMAenFEB3JD5AAnz1jmCc7Cy7P0kBb0gnT8cFjSVIGp/f9
	 s6Zy0T9o3OoVVlCvNUyFIv1yVIoXQZnHHefaVJzG1GQ+N+DyubAXxId6cy/nA2vZuYiIQ
	 R0hkLmaFcEW0EnPRCl1es+y40DPfOzS0dTauuIHygWYf+tF9iIjRhk9Fklr3XOmnNJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=spH7DP+fzhCGqaYTk9uQ/85qJwLGgV8ELraPcmb+b/4=;
	b=ihuDkXI3jjXM+9TG/9Gr0Uswm2g4dqNH7MLckxlXwRDu08P23n+I/2zyomluisVFidxe
	 J8aVq88lcjyya0VqlgG8D+OsH/zgDjxJanZA8ggsuMSdnWIP+zsAZwPvXZQhvgjhnU2Vf
	 qk/9jnCSjf8PIJTjESc6z1ZkV4QoVI/iRleoXRen3Whuh4r9Z65qEV336BtJ6e17Su6FI
	 dE++KytAtboGYjrz6eigw1NwLnseoyqEGtE41OOOg+g+f2ZfdsZE+NsqJPsgAeJ1hXsg1
	 0/UC41V3RagaeIOGpceo/yfgoTpEjrwN0yR2ZQac81Z6bNGtIpl0XakPeCpSqx7VXQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdVfIRMS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BAE606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 02:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdVfIRMS
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae2ab35d82so92555231fa.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 18:26:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796091980; cv=none;
        d=google.com; s=arc-20260327;
        b=Dqa/dT3ts9f2RwelKFieoZ7K/Bw2o7pZHdlMxP2HpbMOdsSmM8BlAQM18J/1aL0gp/
         R/vB6Mf/RAVGzH0BJXJUg5H33a2MIlAxiSOasgHsIqpxCNpzn7tMsiarOdpCdpa2Bt9R
         oOlMgKDhtuQysshaE130+VyJA6hGLtFDZ77dJuTxrnhTNp6yKOQolyuznvEHe/TkMBY9
         yhhouBmHTtvxf8alXJtFacTH7z1DGHxK/EtVv9PuMwIchrTPRFAIbpRjPDMYJbu15pzn
         aEZXfoRCNJIxDzyfGCrfsZs+LyPnE6KtnRFGVaiH22fAXLpQ78VeAzL9p2MdchsGu95K
         S0QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=spH7DP+fzhCGqaYTk9uQ/85qJwLGgV8ELraPcmb+b/4=;
        fh=dfvPRi+t5KvUF1qpgNVmacxvd83mvku6fE8K+/2kbH8=;
        b=UZo1xWAqGDujiA5auNvqCfuF9SNXQllU+INnrrRpnn34zu++8dkqgGP6vFtPKKquRV
         Iz7Ga1vT7J771FWPP0+fHPO5U2u8WEr3CTCykpAleC9THGD0oFtbaubHkztbi9uUJ8A+
         9W6L7zHMaLlaoSRhYo5Dw3kj/Rn1tKJarP8DMT5QadA57TCxESi+gYAET5wut3h8bNuI
         QH9nZZuonljEALPR3JaP7wK0XoMHnymoszCd320RnFKyrHu3i1zF3KS1xC6oyGjN2pPL
         FlFL0PeXc2yVkbp+YtctPs7lsUozMTWB5SjwvAph43tGgAZUaquroZSwDCPrM6jRm+Dh
         9nEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091980; x=1796696780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=spH7DP+fzhCGqaYTk9uQ/85qJwLGgV8ELraPcmb+b/4=;
        b=tdVfIRMSlHCkV57lKu35+0rThz/bSjdX+Tk/zOLTsq730nXNNE1aifYV1DhDYWaa13
         /wOOktqPLRHCA/IZ1tWLrK4zFzMx7q7xGWSWA0M3XsW6+EjoegVQWGhXXQfWK72qXMT+
         UklJ4J8VqDPnyoOO/IvkAKmfuzJ1lawgf9ouo0w9oQRjV5v9fXXeFUSbeV7y3+vMdFTz
         r+dNqv4ZANTDl4sNH6L1F2K9DJAKgP4T7qdwJHcSM21Dfg6sk62sOBUkq8q6S8x+EdfE
         Mbww/h0rxCzgt+MF97AgUxGEIq1wHEuI6P6TCLQyH46lMI+A+HgvXKmalh7RkUqk8XwD
         nL/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091980; x=1796696780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spH7DP+fzhCGqaYTk9uQ/85qJwLGgV8ELraPcmb+b/4=;
        b=Pcgx4adUT5DafBdRScXX+j7D+w2l3U+H3fTSU7mlCu2lvKsDcXRc9h8dbFfIVE+zTc
         bbkPY4HqfVVRF1+3mgmS2cr3zsYGDF55lbHlGW56vVtRQKx+jd9zMbTKZ1mvv74qF9cp
         t80zzpWrgb1mlHxkBQF1QabePxNNeIAqvkK+2JxGgbav/CWHypaSw4GcqM+Na/i4LEYj
         52mLFA0+D/FTGPXS+t8HPbY8WKIzjICV+fJB01c9LfUMmeREPqpyKBTJ2oTG0YPn6fJX
         Ln7p10UWmVr5bzLnpUpfKUpQSiFMSQb7S038tlRZAIgpHfatLfn0jXKAjJj9WU+kLfCf
         AmqQ==
X-Gm-Message-State: APuU4Z/CMkgQyMBgwt/8PkoZoB3CAoeqwc5r6ETeHyOe+M4S6Oyxspze
	3RKkCFHASbO4mMIBjEV0b/GW4eSF6Y3POhzw7UjBDrx5bIqGi83/zkKM2xWuZjDhNZR17J8NGyP
	eH8R/rqvnPL6vdJ/LtBgS6C9KGCL6u7M=
X-Gm-Gg: AZFdTZe5k9KeczbRJhKknKvDroglMFY7fUlOf2v9ivzycgVBwdDFhDyWzLH4vJFD5m9
	AAE4/nKlbq34/3rI+ZaC+Slpi0gmA6AmzFXUVf1Kzene9qJezVyH8vzfADdn+56XEMbsc7OEgz2
	OkepdVt5aqV4Wt+nRcG+JaCD8i0wdazv95vLPYEk13CBtrTm/KPxULCsqjQGSEC8Z2I7tZtRO+M
	IHoQCTeREK091o9usIgZCg9Pc8ciNtBja5dNPMVrsqhRjjdpJMnRfWP8L48c7hL0U5kEXOtxPSe
	fA2VBf/1r/2z2W+e5tW8ME6ecITSQS/kINk5UisCP3f9ul0CRCUgNfirosWXgIkwN10WljLfNr8
	bMB+dLOExXiqb1mE4rmB7U+hotq/F0LeMLL1gd4rzp/5jB71+u0ficp2aNdtFHU77fM7l7jHTzW
	M/gCjncb3rHQ+q2i8ZXvkVlXeFLjHLevGDOu/8nVhPXHmBXSn+pVbJ0OK9i+hV
X-Received: by 2002:a2e:b8c3:0:b0:3ad:f267:a741 with SMTP id
 38308e7fff4ca-3ae7f8d46d5mr111123981fa.1.1796091979391; Mon, 30 Nov 2026
 18:26:19 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
 <20261201020704.3545243-4-sanjay.govind9@gmail.com> <sashiko-outbox-242361@kernel.org>
In-Reply-To: <sashiko-outbox-242361@kernel.org>
From: Sanjay Govind <sanjay.govind9@gmail.com>
Date: Tue, 1 Dec 2026 15:26:07 +1300
X-Gm-Features: Aa3M54pl8hORxDZc82TqR_t5KPjRkwA10YlaI2jEsSjtk_f-5MTpUwrtxL0z6rI
Message-ID: <CALQgdA1kLFkwnoqVL3mh9KKcVDJGz+74-HPBcY_xf4Ttw4LC5g@mail.gmail.com>
Subject: Re: [PATCH 2/2] HID: sony: fix battery name clash between RB4 PS5 guitars
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:13=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> [Severity: Medium]
> Should sony_set_device_id() allocate an ID for all SONY_BATTERY_SUPPORT
> devices instead of only SIXAXIS_CONTROLLER | RB4_GUITAR_PS5?

In practise, navigation and motion controllers either arrive via BT,
where uniq is filled in, or via USB, where their mac addresses are
explicitly read. The probe fails if that request fails, so these
controllers would never actually hit the case of a zeroed mac address.
If it's worth it, I can raise a V2 to make it allocate an ID for those
controllers, but it shouldn't be necessary.
