Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116391;
	b=TDNUNGvSymVSlLBHRVhhr5ButBiHYuycfJ+DPqwtSDQxc/CnvuPx3ajscwroNzZRYev/
	 7hg6bflU7L5zEkFUTO65egpsFmkUooylXvOHX5jS3089663CCBVhiSXMYqUErNU109gW2
	 80wiaFKhh3DLwKJoScpO0Ylfp2mZM5QVCGcvwRUwYTw1aZ5G84x037yntFbVQPMgGOIxM
	 sl5Z30b+j0Dpy32GZ4Fgl+w36ROePmmq9jRxrAPTG9PqVgTUDTvLWcYTxxIkThtERs1Aa
	 8ym3CNlJ6NZxanQIrnaBENaflCOG8LycMLnYkDby6RETdyMNKTTAkT636HXcmKBQiVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
	b=EfJnyeTanMzWTyksEMGwlGyMUK1BD7yXalxKTuyN0PLGMqpAXH8epEDAkz/7W5289QsS
	 9Li5zJM2xj0IXxywjwxozOdJNSAJ43CQp4mVqMkzrAHsn/oIfEUtx3HDKkMurEg1gvR8d
	 6BHZjZgHRYSVV/oyMQ5g45oXjOyAvbDqPkMb7k08ha1hSM3tL5NkTc9/jfS0hpDqbzbDk
	 CzF3oMeBwQS/4ckdHawCiBxzVl3C/MwZbkji8GfIx6AGOHJTBFx3uGz5iF7I2Es816zah
	 hUYBzaHLiyT/a7h8prSHoMb1Ow9M0CD4RzOoxMYZx6RVtrpTNaQnCqsveSK1mgEP0og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRogAXM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF0D606A327
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 09:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRogAXM7
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f07a960666so88370635ad.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 01:13:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116391; cv=none;
        d=google.com; s=arc-20260327;
        b=gG6rFeWAMkKZXvWhgnWrBGKpfGGKt2gmrsW4eqhd7O/VjndbkhuJqj5mkaceFfZfc+
         gOZeshztJA3VIZYVrYZ0ey0r3FdsWWi6N7RamvRYGgqnNE8hbRCxu7iJ9KE4IMRJCnTm
         y63eEfQ+n48yrniBvbGANuW1+4CRxXW+wzJqIicbNnAVFvlew/injwb79VsXGsXYfcls
         FNduUnCGO+N8XosaVNvkVat7lSATvQjo0xqyIzMLN9qMo8vjVn5tRpS+hR5r933nvMbM
         kfbE9t5k/Sqi6NEEOhZY9eo6fGeXgzbfXecZVfrgvsiDxmm/medFxOY88r8pD8NbgVKS
         5tjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        fh=1LYaqAHKFM/UWRGWvRctYDBC2j77K6EgDJZG73wSG18=;
        b=KW3w5UVfTcuOVWUbggpuAlSoTACHEHRfF5XvZmErgxn8f/oBAvC09WvM7R769WOlHW
         3KRkCrulM80c64E+tvMxGpa2qdH9CPdaNK5+RKL84x9n/4WnGQ0UPbQtltPIYNFDyqtp
         z657/bwIS7tFrSAwIhhqmHUKb8pa06nc44yCPgzN5a0waJgBbDNUHmrdoDNdv+jJn/T3
         P0yy5fR+lTDXC308d81b4gzx6+sHECe8hUyA+h0dusb0E9QtzBb06C8LmkWBM17JCtTy
         FHX5ZpR4NeiQclVgoAtphcLGsLeFqQyI19H5H7U7MmB3HuwgGhCg/cLpHFey4GHRcZfX
         dBBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116391; x=1796721191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=LRogAXM7y4a5oQdVqpfHHI0babbOVBQTabVFP/w25at6nur78vXrvFetKFj1INA10r
         3k0L6oXvjBClD31O8RdgQR9Gp2ZE0MKoNzfnhFy2XUoqdYdTx4VOHsl4O7KzAnnjxBwo
         0WdPQcOmJsTXERy3D4/92ReczasCtRTGswgbAiYX/yeu1u0JxWZ4xyhiOfvcZeySKw0c
         fGdwHCoECEvOe1baVqKRYLJG/JSdgzQjh4F4nzwx/tQWc7Yd6H/bcYAfpc790Q6yY6se
         iCjBkZAUid7Njjgf0V7VhsbUuScZJ5TpUS0A6FLslyfrTZwpVfTXCBBXLgj6lmGBJ68t
         7xEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116391; x=1796721191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=oj3NNXKKv1qDSt/sXLJwFoB11756QVsLFZQL7fP+iqoSljI1TwH3zK/8W1vCv5ewOX
         l/idhYKtMEKuxTnpgPAyIRzKo8W4WquRQHJelh+xKCoow64OhvpLl+A2gy2XZTglqH6p
         vfjaHjvC6I0ZV2QnrmsYwPZlNRyS/F/d5Xf8tMSZaywYRdRrxUfVV9vVa5m+RfT1yAf+
         l3t2qHyfRnZpWyM+YunV2wqnZ5JXW2iDPo+FJuosQ/q6y9bNKBPVAbHAeUqUJKa9/GbG
         csWfQZJGAcuA25vdal0ep0mXrwfD6FumsrK5pv34+opVgavNhgOAOiYDX7DOczo7u9th
         jd3A==
X-Forwarded-Encrypted: i=1; AL+hErEzB+s5dzj5Lgq9rBPerfHGqP0n6g0aHphlItu4TlP93O3uLwqx4iTA97PFTkZOUNGe8tQ0Ii8CzJkvBQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1qhDG/hjUC1Uvhj+UXfCfPqaPZiCeW3NjC3IeNcZs/MqpDLlQ
	93OYmluCyNqDhFtkLjq3kpXdrvO6QYXQcsJjv0SYAIkXQWDKKJrXPM16ofPEQnSdPRKJB/t8d7g
	x7nL+o7ILRiM6vkPftsucSDrNs066pak=
X-Gm-Gg: AZFdTZf2CA2t/HLPqwcovTjAplOfF3YxS4/UpEbaO5TznWP75glQ8M8FBRQth1krnD7
	Jy9vjkIlc/mzMnF7R4zV03HtuR9/ElxPYC3eYEYYfDbPw5LG7J5K6cx8W8j+YeULKE7Mgb2uS5B
	DDCj1Gr2aPvMNkqWN5s5rkxObh6lPIvxd0g3l7i7luTCqPvzAYr4JLTxFRQeBNqgJAvejPonApM
	bj1wfBWY+KehZzMzCmxt4hSqifpXMVzvBJTF+BN5omybdogAoFQYlitsQBSfD6e+CvpsMQFdzp1
	XgDfjEHz99n8kyC/UzpQbKrgTe8NPx0bFnqcpZuDF6do4rkErJvigltfA+zDvtCUR+PQdQ5gY38
	AVeAbztmIWVY4pXWwm8nIv4v/7Pa1k80=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr37601561a91.28.1796116390618; Tue, 01 Dec 2026
 01:13:10 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
 <aw1NUZlvl3cQdsfJ@hovoldconsulting.com> <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>
 <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
In-Reply-To: <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
From: Manuel <naranjo.manuel@gmail.com>
Date: Tue, 1 Dec 2026 10:12:33 +0100
X-Gm-Features: Aa3M54qumt-EW1WNVZXqsS8nU0p-Apxq9Wq_P7lSaQh43XEktWOM_bcYVpvgeok
Message-ID: <CAE+Q+ymwXKYNUF+=Ca5wLmzuP3morC1y0scrpGY2CRgZmnuQFg@mail.gmail.com>
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Alright up to you. We can ignore the entire list of changes then

Manuel

-----------------------------
Naranjo, Manuel Francisco



On Tue, Dec 1, 2026 at 10:09=E2=80=AFAM Johan Hovold <johan@kernel.org> wro=
te:
>
> On Mon, Nov 30, 2026 at 11:44:21AM +0100, Manuel wrote:
>
> > Because I was part of the company back then and it wasn't a sales succe=
ss,
> > it was used pretty much by us and a few other people who were not reall=
y
> > Linux people.
> >
> > I'm fine with it staying in the kernel as long as it doesn't create any
> > maintenance work for you.
>
> Ok, thanks for the details. I think we can keep it for now, but it's
> good to know this in case anything changes.
>
> Johan
