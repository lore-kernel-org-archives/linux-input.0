Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498291;
	b=zXupZbckSikB//tw0qpIudZYsazK3/GlUnI+jKmdZG7fdSjWOaq5srUT6kekJ3fs1EmI
	 Gmnq3ysNDfVkdfSoP3yaOl1d+HoKrp+GuIJZ+ywZcE4XZKpmkDyUDoIV5GgV0VrWxwm5G
	 Ltd7KDC0gwVaCLPrkgnhvwT3O4sY8JZFrnbsX/Xn6OALIskjWYU5bF70S+sZH08HbQBVZ
	 7wy8dh2JNHHuXm8kNecqt6TlF/LzLYj0lqQuLB4ZmF4F7N3Nm05c/1pfz2tyMgwD+xHHF
	 ApIxsOBgEBhZmM5JpCrxCI+kOCMMuJwFxr1bGkz8DxW53ZCg1CjOqM+SjXfrd5CgqWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
	b=VIq5Q1F41vZ+PxmuwaznAHVrzLRUamVZDUSMvtS/+uDcHUjokFwYmtvv+FtpMHgDXZlZ
	 Ozdw9fGSA7cu5e660x7x5mR27c+AmyG8E+2A5YjOvoMeDGrNi/T4NSVk+BM4rrNGxviKN
	 AJQBbLO1OS/5tYp+VzjWDEqUkYcKIFBVqRDKqOMz1nZEIEB7lJa99Leyy5CaI/0t3wULs
	 ukNA5JT1l3FSeEkMC3i+RKZ3nf1NjQH0Ho3JLA3AkpGXQMETqlntyDUVoHttSGBDBhLek
	 yeljV/u5lg8j5AiTQD9s4QKODoMKf/2TKwGoAULXcIldultgHeBPGkpiBjbVO7LSWHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=dG66ejel;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B47606A329
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 09:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B47606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=dG66ejel
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b2069b8551so4841811fa.1
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 01:04:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498289; cv=none;
        d=google.com; s=arc-20260327;
        b=gHLJnF4yMfNrNbd/y08+NcIImv1Wse4zDlJ0umacHNpgrGjljQraT5PoJiLpYXYCcC
         jSPvN3dgpyvMZembzVq7ho0ZcBMcOfEgpSBtjdavV8++rkK6FI+Jv3j5EFVGfswpSdt6
         ODO8PqlkGfntZsrCrh6cTDqg6gRS8IduHpIgx/i8apff2czh9p4Sh+8LODv1sDlVn+CI
         tdThmRNEacIjPl40K7AgXA4HMAaF92Sdlcd2CZa7QbMb/JYErP+rnDq/80cixS2cnQnT
         h3td17VymgsPegxDKRFfzEvRPbKglTRbFzEzM4pEEMuzhqY5HT/fHkh7x1yNi6kjOoO0
         7mYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        fh=RX9JfGHeXeqr1MfGzyg2uy/nLq9Lbz9uL4cHBbwH5no=;
        b=tDkGncLalW18n3UjQfylXh5T1nij7h7KmCeLgcFGd3yhJLAUDWfjbVI874JJVkW/2u
         CdwosOQ+lkbz1TgME8IFiu63L6X0HH4lbjc9ClsTSPvSBV5XCi/CvHRPOG2PQqERdD7y
         +WDJNFs7B6sHGcPXyQrQqrKugSvKhxz4TnAYYjUXoKnOYMgjudwOBQz4nkbycERZ7TsO
         PZEVALIM3quTjW1Ta0OCs61ubzVfZQ8uwgreF7Sw0fjh3OUAjS0CSVJyyw+uc3/tCvi8
         XA8RdCFJ0FMoCJx8sn10IAmCrWihW42tX6itrO1OYxGql5KSpKOFYewA2iLL+7m+8/+y
         rM9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797498289; x=1798103089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        b=dG66ejelMLcvBnwNGtbSzm865Ss/qO3gFHfcZNx4sPaeh+o39z0Wl3NsmUlkuv7vIK
         o4TsbZn4dZ37HAuFRTQNpdivEMtBUVjNOsEqmYtRHxSLawkofjBnr0ahQiiFYJDqw5OS
         9JC9zdi+/zLoihGAxSpN0hTwFllXTsxKoDuLL/EGEVQkwoufzU996QaVuRGt6MT3jn6D
         gInL372x6UhUzqpMd8URUV8S2S3N3Vij0jFT9ZbiuBRVNcYW3Vc2+Z5de60sZqMEmKzj
         tA+rHlJYwPgXG+I8P+WxrSH4Hv6hzXzApLyFifT8SXNsg+8a7N7aX1HdJYRp9qPAJU0k
         Iq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498289; x=1798103089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        b=GO0sDhDvQvySagjJg999XNjbdo7Rv2RV1uaS+ZFyHu2Fa7bHlpfjveiWEeEZQXyjSt
         SjOEoPgAQCYlI3X3U+Jt+82ncVp8YYTlNXbYXJkvrl1snrfdEmT2S0VZjsH5NUTsSH+D
         WLTo8yIhZxF/DTmgXWxLIFflm5UwMeOAqY4QY2BCUqpMtzAO5hgfjtXKoUUr3Be5yJ2D
         HOfMJy/ZOQXDEzCKhP8fnW58WKx20PUEgTAQWB6kczqSGLfk2nV0NDqx2lSpgGxTQvSR
         qpQ4CtVGmHbowLGZLdfbzs5FGEseUx19caF8spzBdyuXL63jgWeZZgv86Ikld/SSLwcF
         M2jw==
X-Forwarded-Encrypted: i=1; AL+hErFl0F4l/UPCOn9Mg09A3wQmJsUpCO+KjnIlyCGHXixFKA0uJ4cmCWuVpYm76byWx3RlGjw+BwLImuAX2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnoGpYCdyD3WC2jx5r5R9/5UzHtlSY7QdvowPCQonBOZZvvDoA
	baQUS4mFLeHhoQOgCBQj5JIdIT8Nn9ql1wuHnqsBULbF8+Dr+Lcxw5bGd8WmEG37okxjAFkSAVp
	xeX6mGueK5xBRiDNd1NQzS2N8FVr7hAaTgHzXGBM8og==
X-Gm-Gg: AZFdTZccj1L64xGXKD4y8bIpqvaRH//PBiqqJKP2YnORHp9rpYQzB8pVIMa2QKhoORf
	jyEv3o7BcBVnBJF6T6Lpx/jYnQwmqV6+iukV5BepVj3SrqS2W8xRIalGIpIULbyPwKd5Xj1zymZ
	09/2LSOOqX/MwLCvxMAooRqLOrjiW8hUdOGxEXydbj5FOpMPuvTYxzvdaUhuI24+Mi0eeMeBaRH
	Sochk2r24/OUMggAvQTQh7foeHLTu6ZEFfrmeRmt/ddxKtNVjWnXR7WH/LmF/WAtGXEhs6GkRe+
	ennA2n2Ejmbjy+vDYOqVZd0JiIlXklPGMBf3WONwCVrKdYN7+CheABYWET/FVyc2ksHpBC9U2W9
	4XPqeq+LIauC4bkiImv7LOyaO/wmnckqxCCEGGTyEMhLwJoPCMdC6pk5MDQ==
X-Received: by 2002:a05:651c:a1b2:b0:3b0:1d19:699a with SMTP id
 38308e7fff4ca-3bba60de88cmr2879241fa.21.1797498287191; Thu, 17 Dec 2026
 01:04:47 -0800 (PST)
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
 <ayK-cabdeW4cXc6n@google.com> <ayLBOfO01IvIcyfv@google.com> <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com>
In-Reply-To: <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com>
From: Zixun LI <admin@hifiphile.com>
Date: Thu, 17 Dec 2026 10:04:36 +0100
X-Gm-Features: Aa3M54q-5v19pTsuKE1O9u9XqJigjZEEzQuC5C9EWJrNGY5QBWGbNzd3i6MPWYE
Message-ID: <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:05=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 08:55:31AM -0800, Dmitry Torokhov wrote:
> > What we might need however is to suppress setting LED state when in
> > K_OFF mode so we do not disturb other parties.
>
> I put together a patch below following this approach instead of scoping
> kbd_start() to a single device.
>

Thank you, I'm also prototyping a patch based on your K_OFF recommendation,
at a glance it looks like yours. I'll test your patch and report back.

Zixun
