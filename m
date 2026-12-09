Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820224;
	b=U1Ak/meiGTagu0uGzXS6JTRtbFcDIyWxYkhC6oUKQjDYZkNuR0J8q+iqwf/WZNQZV/DQ
	 FRvV2UFLfvT2rhwdD7kXuclyNpRKGEslzyh/geDETflFSh0WKCjqoXfkw+u9QyCdFBaw5
	 OuAzq1C7DpPVY8AwrrKcjcQQWSP7Rq0DD4eMOt7M9whHzFkGGzNtF8Gs29ZThifJQwWOF
	 fWGuj4qs6INQwf+KaBKOV0tsXJTcHq1EqX98hU0KW5cJU8Phg0VxpDSqa34bkd0RitUBD
	 3kCuyc24IG3U5M6LJf71CQrirry3w+bX6wYPzimU5zQlw4Wn5n1rJbscKtO1MOZHTTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
	b=noy4vgsNIzWkm/9AdkZg8YLv4lUJKR2ZrrnKQsjPqJ4kcYyS32/232bU9tK5QjusH8rt
	 dR22k96hZaX5gtFs9hHhUYfBbKsiuioBIuoiBF7EREhlRQr1bSiFzg1SOJL9qY9aRjpqc
	 0wsHGYhVcq8X2WcpSxrlY7p9eAwn7ccP/MIwC47Q/uRLg8qvdXnF6qdNEnstql8Ci62O4
	 A0LmgfCHEj8feRlOM1J2HWe1TvyveK30zD3Pvj+9qkX0bzyD+HF5H0hvo3QH1DAHGsiyA
	 XovmWks4XQ3p7eRMbhQMiMH/THKywFTpy6g9MJNej+jXrw8i7upefvadp7ziNInVYGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdEToYVp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D47606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 12:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdEToYVp
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4e2ec4b42so6300217b3.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 04:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820222; cv=none;
        d=google.com; s=arc-20260327;
        b=SWOC2qZs8xRfY04advf5wQqjBoeTwdNnZQatomip+sxMYximedQlmmNxrBWLjs371r
         pP5UGSpRhZOek+W3mAVXFqDnKxBwmh+ujix7UoK3IwrRGNRbn4HVIkyoIqEHVy1DqyIT
         1ZLwFrIOmRGIlumsehnHlQD+6HumMIx8hgzA4eNAWAuJYN42HhAwokfZF442cEE9DomF
         8qTz6XFWlyYPSxg1HOOA3bBnHRl6bfZXesqkATdGcYDA0V0K+nhDbyLAdfjlX0H3sbpC
         frrjB6oa/6N3z9xzKFN+PwcGojxE3x2Uf1mdaUbpTzJhiilzI+BveQ3pmd7W2Ia11a4r
         sezQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        fh=c0e82r0inmdqEmk9J8NzHMYbr9BvU13mCehos28amm8=;
        b=o9z60Ow2+iJvc3kvFUTD6+NcJ8M/5tEsC4FrcE+Bv614Gf8Ae8RiBB8wkyr4Vr+g5o
         pknpvj3JqWrl6RqBQYIm4uk6+ctdpqj+ms6hJ1CoKGPwvq7j7uC3cs5PZ3n3jyvjNhyh
         6C7jD+utZkm4OmVFMBGuZQK/jWv8PWEGwLBuZJDxozgPFU0KzdauczQ8XHWhi07x5c+c
         rBTZ6z1ZtmRZVEwsSWTi1HhexXeYdOA5OcVSmVIIseOKPX5BSmALXZE1gOFq+A2cZWOw
         aZp6j5MDOQhyMvVHRz389GFtn+bahp9LxRbyd6IKMPwGLFS3JFvzp8AJe4BaPDtwM3wU
         dkRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820222; x=1797425022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=ZdEToYVp8+W3kofY1WOdK1Nccwj3jYzf+ejivOnLui/llsUbqAgTF8vmqpRjwMlXY/
         EiCSegyiUGj5e4jQvct74K6vbbtUFnQbKtJliXY3nMwWVVY3To+CJPpkX1zvhmojp+60
         Oc8E8iorCJtS5sSInpI9w7EdJUO6LD3dbJs/ZoMqVIqNyGfw4VP57kzHmd/XNuVykT9H
         TxAhiXx3XpIYRvzb0/+4ONUWozuZzPSt9PPO8iViIbfhfYiF1b0UCpwDfd+chF5RkBjX
         VS1zqPzN2CjYFQk5oY7yk+6oskBTWNSaz1klsdEx5IlXrq4ifWjNBaJ8rhEIIFg/bDuA
         TtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820222; x=1797425022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3tyEiWS6NoWfG1DhykbejD+wfF088P/w9jRmj4Bpko=;
        b=M/gdpigZz5zeeSDK6otKLrLOgMvbQoVKUHNMMKZvZ1XOqxhGKag9Rncwa23gifKVVb
         p5ZOwfJDLVgpqOidUzKrIwfavYFCatqz3YS8PDpr3OjYBzV/x0TncCA82qxg9t2tjL1x
         3wtU7UdP2QjQvCxYMjpvgCMhvO7jmBbiasz01DI3ouHVlwpgn4QPwWnJAgHE6UplIt2U
         xlKvIEr/ecKNKBzuN7vtdibSeuzFZ9F2cNMo5q81vSWTad1KVwFWma1goN+/W7K1MjBP
         ZrU2uMp5hLe0xqAT97ypY3NPr4xbKDTjD8Bl0wcfTwjqaYxwo4XBVhZy+MoWCcL7MmY+
         AH/g==
X-Forwarded-Encrypted: i=1; AL+hErGIcmsyX8ocn1ZkVZUmF3q2XNXdgIc7vA/D6QYlfVo71+TdXK9YeqA7TbksGZYJj1E070UAKMB1Si+IrA==@vger.kernel.org
X-Gm-Message-State: APuU4Z86jgw8oqL2s3NkuHM2v4RRvTASdL8A0FETb1Ybxsr8//52p7F4
	/dsosxjJCjM/KxL0rjl+4XQ1Wcv1T5ueVlEmgfzDayVWjp22rRB1EJBnXqejzLvlMRKj/nGv5Fm
	BgbycMn8uV9Avs7hN8LW6HSfvFk0WcDk=
X-Gm-Gg: AZFdTZfL1DaC1ybV2+9+7kjZHBtnbHurgH+iJxH7cLVYqVbebVMU4v3sbfOTuZ9Bs3J
	Vx6ykxsoISJW9L+oNojSxO4FaqYq35U6K8/BuUBiY3ueKGuTVopuvvGMdx7iLDJstLitD7ipasV
	gl9fBBbCVptcozJP725zzZ0QYZ9CwtN+g8qVKLJFTNwc6u8NUWegdxhMRfEK8eVxYKV/U5eSK+o
	VCnQsgOpj6js+8+BZJmjan+6C7XOPb+Wil2JWp/qauBVnD5EFoSMUBTOZIY4Xx5K7YQGfiO41RH
	sUn7Irs0gupRJOA0npF4FKb39Kgcno+l7s5/dQn2v2tBNNppsktETqmYbdTkZpIeKbH5WLzYb/s
	P3CMLF96pgaEAzi/W5jLKobwfugOaFAcU9bxcmzXxlM1M8XtM22PuQl99noAJrP66WbC0Su4Hl8
	nFZGobeAqYQ3uI5nK+G7+9+qzsUXWlB8774vidFUI1JeAS7W7oWzs9ru1nrWddLfl6YHxiLQakY
	g4C5sZOnS//fMQ=
X-Received: by 2002:a05:690c:f08:b0:8b5:9560:47f2 with SMTP id
 00721157ae682-8b735aa4d9fmr12928307b3.15.1796820222564; Wed, 09 Dec 2026
 04:43:42 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
 <20261207-haven-arrive-8f07b1223590@spud> <CANpmGNtJeWGsoBi6C581Dug7PDz5nbJDeSg9jn71ezsET+xrVg@mail.gmail.com>
 <20261208-snarl-unexposed-f932930fd875@spud>
In-Reply-To: <20261208-snarl-unexposed-f932930fd875@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:43:31 +1100
X-Gm-Features: Aa3M54psQaWhXHtdhx6s1jGR3S2l-sGBmD755BIEhWp7lhi9L_wyUk9UJrc1v8E
Message-ID: <CANpmGNs3Og=0CRUotYxgHk4wqB8Dp4Cwa_jCk+syO3WBUb1Qjg@mail.gmail.com>
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties schema
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Wed, Dec 9, 2026 at 7:26=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> On Tue, Dec 08, 2026 at 06:24:07PM +1100, Michael Reeves wrote:
> > 0 is the default value to mean that the HID device has no specific
> > localization ("Not Supported" in the spec [1]), i.e. that the specific
> > localization is either unknown or irrelevant.
> >
> > In the specific case of Apple hardware, it means that the bootloader
> > hasn't been able to determine the localization of the specified
> > device, or that the device is not localized.
>
> The thing with defaults is that it means that any device without the
> property has the default behaviour, which you're prescribing to be
> that there is no localisation or that the localisation cannot be
> determined.
> I think I would expect the default to be set on a per device basis
> rather than globally, presumably the default for some other device could
> well be something specific.

It more so means "unknown localisation" (and in Apple, that could be
unknown because it isn't localised OR localisation can't be found). If
a HID device doesn't specify this property, then its localisation
status is unknown. So then it seems suitable to be the default? If the
localisation is known, then it overrides it.

> > > I dunno enough about USB HID to know why this is needed, but it is od=
d
> > > to me that something like this has only become required now.
> >
> > This isn't for USB HID (which can report it at runtime). It is just
>
> Well ain't that confusing.. I think you need to reword your commit
> message explicitly to cover that the intended use for this is non-USB
> devices that cannot report it. As-is, it looks to someone like me that
> this is intended for USB HID!
>

Will do so in v7, thanks!

Thanks,
Michael
