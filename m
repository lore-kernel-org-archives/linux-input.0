Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798503727;
	b=rU7AfL27RS+wu2ukqyMw3v8Ln0C3GS08OLAv8dzWaxnfVAXQBkKMREf3xP+UkWpcLz0+
	 sw4QGOPVX0Pi58gFKCO2BpkAsLxJ7daRB7G79H9hwGUn6s2yyTGyq8HYq5zzOES0xNmID
	 pTZkJZQf0HHVz3FR/eRd7mQUs0IEjRwm/4liIaL1QEME3VGOypNYOw1Ja/CElbLsVr7Ey
	 /vbE2um24gPze/dU5RCOE8O35xRmf3NmDQdCs3Fi0n6G16nwbV1kfwhRhxGu08XmsbRda
	 pikG/u4JMcSKnu2uiKIMlz9M9oHCq/AxfultCo5md9uC0kn8EjcQ/4cu9dpcednP6IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
	b=y9jMNnz3Z5lFxJHmV3dA/PNWz2L1u2ZCGU0XAPIrHDGy88KyOiX2Wn0KbQoBZPJrlnAx
	 /LGdNnsPdHHq2805jbdrCDozK68SfyhYk1asgugbCAIMKePCci+3SuKerVN2qY29BG+zx
	 rStpu6ygG1Vr1h/oxPFFPfdbjbx0GtponKy/dPEqhM5kO1OvkH/m4U1yGodM9OCJyTG9M
	 Ld6Q9e98rBh2mypynFs0EfzvEjLY1vghvoWVPRADlMrKoeSWTKQTASYaO90/AmaAHhazT
	 ZgDHn6G/758rPlHc9IdyUO03rQLO6nPRIsvE8GNTcoTLzJftff34OwQPtBx+BvjaTsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu2jCxyr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785AE606A6A1
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 00:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785AE606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu2jCxyr
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso3295423241.3
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 16:22:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503726; cv=none;
        d=google.com; s=arc-20260327;
        b=NiryJxmIVwpX1tXQxsbzDIAGlC46lxQ9R7qWvcgYUIxkTIfiQe5p91NOzI0o8w0zNP
         o8IxOO0SHmR+xt5K69OVx76upsS2mYSZuJAmJmiW6s8QEokDM4jz0mL6xCyJXLAZ7FI/
         p+zk9qfpAH6pB+anBhTjbFLjtILIhNB2vCpeaOyPT//5Qp57Lrh5V4u86l2KS9ehmqxL
         DqE1jaxR1M3bShvmn1maP0VQqR8fynFVtT23/NbGIq1FcQQwRO0hAFINaJNDXM+mbmWQ
         RclGDYBtf2A7VzkE7QeuFBRJCcSo0qUG8rA1Vvqam2qktTDDB9zVm7nphp8ltopDzQfj
         blMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
        fh=Pqwt1ihf5AQI1lgtR99TRh/Rap+GXMIlncwxWWJKPtA=;
        b=o2ropeqDC9+4qo0JN7sPHMmNni5Jz2fIA6x0MjfTVwvWyqjFBLHJB/r8jELzl0A3Pn
         LyMjaDz72PIpZmMfoHaxY370EVJN+kbCF+VpGvtAoCus3v8Enx70uU1p8z5P6SMHOIY8
         dYRon44iE9j2vfbVH/lgs8MjwnL13qYHHVMEcwzruPUbP/QEQdQiT5Dg4aX3Dt61VlMU
         gwGF6tKvJQuPVcUoMGchI+oebGXb2D5IRw678rst/y4W6K8e6icPLvxcyDr2sQdgwDBK
         HJfN/O1NzNaxtAFRNUo3RiYZk1KW/NVvUUkdpdbS3UuLHpEWG1lyTDYcO/q9evhq13mn
         TXnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503726; x=1799108526; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
        b=Qu2jCxyrkxws1DktWISGMCeYONdtuVidbU2nK/xbmhq+bY/Ke2CkeSYhY4Axv6TGKM
         sd4eDypNekzu9b2bG5LUQ5R4CLOFZSDsEOwb13YcAaEAz6W+ctVRTreczJEm8Q3KkCus
         jsvHPcY7gIGjCOofz9Pxsj2vdIn4pXRQHI77VimdlSNSy0S6KZVdYf55AWtrzVL91sga
         4hLFxQZccb0L79As/6a2klWi+h3RtZD+ftjMed5sHk2bA6nYd+2YUr7hKbwAcp+5+u57
         Gd9MBmnvIMDpD9VZJ4vaps+L6NqfePF2ZfyzSZXOP0nwJAvUqt+e66MZql8L74FqtgUs
         5XAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503726; x=1799108526;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7jLBtiw176RlJhMIGXihLC3Yb6pgMFlpJkmfMOj3FcY=;
        b=NsW6t3ox+Wk6hgvPthJN/0gGPZL8bbDLnh1LIlLYhqEm5/4WSow6ccvCvY+HoGBJN/
         9kkhdwj086GBrD+K6p2dasJim55/KEw7iRn9HNRJFqoo171lF/3lc38yOhiaH3YMbLch
         FiHRMsFBziCM/5wrFYxPR9dnfQzf6fY4TnsAYK1vm0wxFtVZb1zy3KGF7RY5NOFXdzBd
         0rDZdY2t3KnKdKeX2Y4px/cUS3OtgxvxKVFFR6aFPKJBFYbP6btTmdmFvCiJAK2otmep
         t8OwClbP2ao9TnZfIw2CHXhUHhM+q+dM58+yLVYQJtj76BS8GFKFPcWATX2Ou4jngsaU
         bQkw==
X-Forwarded-Encrypted: i=1; AL+hErEggnGszbB0jY2A7xeU5kboJ/vlF0Jfd6JrBzM3EP+b39P3NMioJhzBlewaZqrRsjvpbQd4bOi6G+A6dA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzw+I8pgG+DU1RVys1v78LDUC98zxHL6qLu23Xnk+Ezy3CWfKr
	Kk8GAaxpffms0KukAsHZc54JVYIB7i8nYYdQ6TC+rkDNiEV7cEEja2UlQj4Y75vg27Nezr19pkt
	H1wgaRxev1vOS9UCv9Lqpyt0GXb9aMiBq6A==
X-Gm-Gg: AZFdTZdzuUpgWV3kUYpKPZR4gTc0WdQ7u6XF5cQq9kmTpuhRJgK75Mcy30JfQx+TXoG
	1YRvje5XKEW0E8ndqaTgnoL6nBk4haB9RyyIQ3TcXewWXmKkb5HQNOugN0LXHXX7ZlRnr80EB0L
	VxPM2J1nV9lR0Nx4tm7jPTGig0T97MUIbt1oK6bXhHAKdAILqE+yZ5O3YfYZymmTVfKktfOEtLI
	+uvIq1JxcjfS6OQg/rQWrmKccxO2nxTynQffzoYkv2wUf6HMpzlEN+3HLfGbkKcCJOAmYoDbWa5
	4g4rBW0mpPdGPg+SkZj1gfFmABxt9GRJcJYF3LbPgcITc/36psNJfI5R3sGhJ7NDrQmTlXAq93w
	QcFcKDF4D3NaJfs+TFcyNUpBxk19i5Zo6lb4IHiHqKEr0vmlNSAnkThBlYHKKx40R8VEHZXg69z
	Jov7UezVKPvOmqJQ6UESn58jeVp8d4h/d7jrkFJA==
X-Received: by 2002:a05:6102:e06:b0:7db:bc7d:9bbc with SMTP id
 ada2fe7eead31-7ddbffdc032mr7305673137.13.1798503726498; Mon, 28 Dec 2026
 16:22:06 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 19:22:05 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 15:15:52 -0500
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
 Mon, 28 Dec 2026 15:15:49 -0500
In-Reply-To: <00da05fb-ee7f-4a7f-9034-2b7e25ab8ea8@kernel.org>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-3-mauriziocasciano7@gmail.com> <00da05fb-ee7f-4a7f-9034-2b7e25ab8ea8@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Mon, 28 Dec 2026 19:22:05 -0500
X-Gm-Features: Aa3M54rxag-2F-e52AYFBzRxdOaLhlQaKo2aKxaWmN5xUrHaxaVjtTVcysoWvIA
Message-ID: <CAO7O_xhx3JU4dTZs0mLJm4=UzjXBQr=79myc+575W_Y3KTu3PQ@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
To: Hans de Goede <hansg@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
	linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
	dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

> Thanks overall this looks good to me, but please drop
> the "optional_gpio_irq" and "lenovo_yb1_x91_modules"

Will do. Thanks for the review!

> Do you have a matching alsa ucm config somewhere?  I would love
> to give this a try on my own yogabook.

Yes, here's the UCM config for the X91L:

https://github.com/Yoga-Book/Yoga-Book-ALSA-UCM-Config

It supports both SST and SOF. The SOF long-name alias is specific to
the X91L, so you may need to adjust it on the X91F.

Best regards,
Maurizio
