Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773593;
	b=MhLOYqsIfaIU280S8d3QVxl8uEN6pjW5lgJNsjg2PgwUHFo8nh/+NTx5rUM2mEgFxi03
	 /7WjJM3hYzSpsh0irHR2lIrQ2Q1/tr6zE1SLenr9zmGKMUBMQVTgOsTeZ2TuAYJWPikhE
	 3arWPdOKJ3GqNTeohpX/F7XNtyUJktwaOELOLMu79oY267wrlt7I7ioT/YDUzzRog28am
	 SrQKf4G+3QbAgaxRbhdPyUR8wlafsgHlFooIss9dRK0ZfEVOddDARmrvGy2ZN5I6IYsOV
	 ev4BOVOOr3wmtonaWiyPCskldfmu6fXaJf8RMWp0vu0H5s6iFCMp5273ZvirEi7FJvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
	b=48Iq6aTDTJ+gL270v/16hg6fWD06Xzf4cSp41P51ZuUQSpR/0izB1vZIgCSzjRGhszOn
	 cEBI2LVJ4z5VsQd4uY0jlrv/Bfqhib8Gw8PmNqCwlAqbBv0ct+VJqusxb1yVlZ35B8RyP
	 GD7IjaqzLs+Xg1z29q/2/xaxQPP2+vSOUJIim+T2MttTGbenEoN1i/UsZ2VHGZuibYdRn
	 IH1AhHWEdfR3hSrm7Qzqb3tOuGyAodv0NRnhWjBCqQB3zS/HDqIYDR2klGiNgy8gzyO/5
	 hTioA696+YOp81vmjsJyQQJrM1so4h3HyUCE0wPNBwWOBjwYPxLwMuqZwkFkbz4bouw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=E6EtSe9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A73D606A336
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 13:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A73D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=E6EtSe9f
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so2267989e87.0
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 05:33:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797773590; cv=none;
        d=google.com; s=arc-20260327;
        b=mCH9o1J1L0QSGLhktJpSw/6aYAGQ0v1DiCqWzjs4CHROwJKY0pE+s4HP3v3HghdtH1
         vzInq++r+VCT/+QwfCJu8D99mK1AzxLCI27eMbbS9ebXQuTXXcaHFKH0r1S6MgffeVH7
         zxA+mp47UXzSnD8PoRb/VDmKx+KN27PII6SEOWX4W6eh+rS/JH3fAJePY5djPG7YE6l/
         O04EUyAoet7hkDCWOsjWtzecx4VQsMbaJi/4m5TUOl7nNt9GQ94YKg6BQqIoodRQJjO7
         67K2DJgACsw5W74t2YwYG0MTcvk3CWyoB/rVfGVPi9en0ul2hsW+G4PxUwnCxwz/1CMe
         5BNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        fh=MoG2+Q/Uc19RymufsieDejB4/C1jETYE1PcKK2Gnbzg=;
        b=U0gFPKrKqxgVlzu23Do09iYsRh7pA8HBlx1yF4yFY5mOmwnTDREjfRVPR3U1aCm/hI
         BMbUPdmVZLK6upGhy/s/iwsILqieDDuHt5uUfOJn6cdkinnam+OKsN4w6kbhqMI1Bv44
         XqtVk7iByknrQLHoJpx2SzAES0wbowWqn34c0DtpiUxn7nzPA8gfEbChivVb2O2DZ2A5
         4FaUAEnmpgnyZDZBiufdQsyQ/YC8Jt/vOwyR+36uysZXWBvBS6cBnUFYV4aUyRDIPpsy
         AVLbFiu97J+2obMs4V2Ly8RMeyef5yehxFKtcwO2Wt6GGyTmT1bmKEvwQNDjI3SOGnRt
         BZ0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797773590; x=1798378390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        b=E6EtSe9f110pxl9B2uuOcaPrS9HWtgetBQm8KQuMZimDPY+RcAaSyBVBPVF9919qx/
         W3gI+L3dUpWhPbwo9dqeu+wX9Q4MKK03bAw/t6ZPCQ3vcfKoWKejtNFESbp/GEnOABdD
         1pIUA3OEiWwOYJO5D/DPnxaXwZtVvarfdJcTmTrAxxnO3gZwWrQPbJ4NP8O4Nrz36BKI
         QAOT35vbuQ6RACSdNi81F7Uv+XmtUrYaFNXKLqypCLOX33l+qAaC4H968D4uG3wP3R0Q
         aWr7+XEO5FfZZrvJ2qD5cfVah7gnBAkHtPbUl4aY86b2/huoXtXhcTWlirLF/1IthVVB
         urrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773590; x=1798378390;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        b=dmrERZ112r8sVy5wOHU8l9ncD3FwJC55N/TA+KH1TFE+nT3Z/1rT8hW0zAQpou/Ov1
         JKOwYBoMuX8FpHJV0KlEDFMPUwPnEcOZq6oDEZwITgJzEbcpSWNYIPbO5cj/uLA1iaVk
         tcv12PxiiPoZiZEO3kMlDEXnjgSyO5tg/4CcpiGeWAP/25Mj+JYG3o6XgAwZo2/3g5yc
         keXN8aPY0tSbV4GvzfxkFemKknpdNM2uQrHvLhsdavkZvsnWjylj9mLyOtDDovkfXKMf
         i7scdISvOGApjRkCU4dGYwHoWOihhnf6zJKYDm7ixdF0DhaVjgUv3NUfpJycORDy8AbK
         BPVA==
X-Forwarded-Encrypted: i=1; AL+hErFQJ8AagLltpo9ltV7aj8y/uLjaf3NExueIaDKVJ0bBBxo6MleIUvtPMJqYc9dwm3TkNOI9mdDuOtTi/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmABlmTNJDwSQgeYvjM34jGF6JBHVhZ9tKs+Nxr3udMEGdReG3
	qqHSVOIeaJf8EnSpYnsIoflNv0Sm1XUtO2SWaJ/HbJ7NN4yHqi6iO6CcFD9yNhuoI4Ty2tW1KHY
	PgdOu8PtXTD+DkEiPWMLUa4jrOyPhHXJ5emvXplB+bg==
X-Gm-Gg: AZFdTZeeFYL5QdmbEvtAv56HkKPF73GUO40HfYxHgU0wxL+ioiywBkhlQGQRxAJwsKN
	SAPw0CZ9moK7FCKMn7IEwxeV/A3qFm0RQgJoVJErE1XL8s2jw42GuF02Nrx9tSpzseNqy+bE1Gj
	jor+nKNEMmzstyZuPghGbnXHJQP1GOQ7yTq3WNDX9ERLXjVShTzN+Q7RhO+s1g221J2kg6wGytw
	B4SVw15t0OIUamENKG9v/L1w8v0cJ3h2CRgbMYqhKcJ8Ep28diwyCvwaYydf3vnbhyHLgP4AjWQ
	OrsySsIL7s9xKszK2p0FW8d0glMqreq3fESHgOc5aN7KBnJzisLzUmygViA8AK9D0Nyk8tzBsk9
	G8mwpoHYI7OffUCr4MBiO0WrxnhW4khnGUzGVe6w9UXZbr7LMRZq8SYg7O890Ep5DkQSGUF9wbq
	SHOoPNPl0Pw+hhkw==
X-Received: by 2002:a05:6512:3d87:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c580a43394mr1163515e87.42.1797773589814; Sun, 20 Dec 2026
 05:33:09 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com> <ayLBOfO01IvIcyfv@google.com>
 <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com> <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
In-Reply-To: <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
From: Zixun LI <admin@hifiphile.com>
Date: Sun, 20 Dec 2026 14:32:53 +0100
X-Gm-Features: Aa3M54qKoklTATLbWc3aekh-aHm_Y6D2kYnYShJd9yrk3yCgf_QbJPP9jV24u7w
Message-ID: <CA+GyqebcOGmLEkTVFRBD1wJqu3AvJjmhLC3pwDeHNEoEV+T1hQ@mail.gmail.com>
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Thu, Dec 17, 2026 at 7:05=E2=80=AFAM Dmitry Torokhov
> <dmitry.torokhov@gmail.com> wrote:
> >
> > I put together a patch below following this approach instead of scoping
> > kbd_start() to a single device.
> >

I've tested your patch and it works well on both Wayland and Xorg.

Tested-by: Zixun LI <admin@hifiphile.com>

My LLM checked your patch and raised a concern about programs who set the
LEDs with KDSETLED such as SDL, a keyboard that is connected or released
afterwards keeps its own LEDs instead of showing the ones set with KDSETLED=
.

Thanks,
Zixun
