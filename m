Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454168;
	b=TuHOuDE/BFGqMzGGfbOH2rB+5IHYlmSkKU81ixFXT/ntGrAbSL+soiybarEhls7u2qGD
	 nnlpDEX1AlQcZ8k+o/x82YHEetAkXaqCMtG8z31v1utMCWrpW4nUbV4aUbyMiY+h6A6P9
	 /BruuZN+EdaO+6J4er44yPYxTM2LXFY+ahQGYGdaFSMUSFYD5JBH0lKSMrh4+PUdUwF0E
	 SivU/tOf1c2+/sNu0POsDQVaGh7RzOF/uop/BAlumYrrtpho1c5B+myYgh5u7VGZwJtim
	 c5gk131wXCPb/kkFKwANBGlkPeP8kMDxnkjMA+e2HEfMpGB4JorIWvE9nkjcbqrBdog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Hk5F3Y79U3z4o7/CuILgMS15g8qQZCf2uJ8oqqrZvlw=;
	b=eMjfSCGmPUOYfeEvVKSRGbyQYJZEUJu/U2BKj77epQpCQNaXJ9ZckfniTuWu4d4M8Bv7
	 eCL4Za9dK/KgQeM+e/3/fHuS2HAtpyHzsXbTis0Z/vZgKrFhgFgxLmChM77ucR9Q9h+GK
	 Eg0VgnYYAHw1m3hJpvIf9vm47TkLUkgZL2UK4QYApw+BSbRL7rpAQthcaFSBNAx2XDNF8
	 bnfa27XA2XcIa+cMS8MVygsytecd/Rp8hgiJvCB9Sxl1ixFWUGD6ratOGJQlfjdtuQElc
	 S/uJvyip9wn+oVec6aeDtO0YGCZdzMx6gMtUqd1Ib/Y3oKPM3iYBbq3/xxWGmsxd1Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztyrNKtG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3A7606A33C
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 20:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD3A7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztyrNKtG
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so1073024b3a.2
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 12:49:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797454167; cv=none;
        d=google.com; s=arc-20260327;
        b=ALvlKera+ImRsH0qUtjjNOFDHYzd0TjepSIhhyLhozBgi3wOzCl/BcHhyvUJpY7W7F
         U9XndigZx8Mlc+8/uXkjuBmvmnyKvz9JG7+c02zphZ5F4KIdX4oAUtQSD/RiFYVGIm3G
         p+qRoludmBD79zZR3jJ5PxOnErEcvUGddj/V8z5vEBRplh86EpM9bgUuBojVZHCwtjET
         QTuc33rwHkzPFb0rUlFlUDa76MZW5zdShwmzMuGM06rcffY4Y6EpLPfhRIBsAzZY+v/e
         HL5/9n6Q2O9XVUlJpMUisI8JNM601QfnWab6Mutppqtp9RIFraCpSEP9q7F9SE4Qi3QH
         Figw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hk5F3Y79U3z4o7/CuILgMS15g8qQZCf2uJ8oqqrZvlw=;
        fh=WlDMrYQtt5W5SoCX49chOYYuevk+PayYZCzTf6tLsAk=;
        b=Gpm+RKe1E5X5kXQPM2S8BhoLVKTRrGB5nw9ue/P2+4e+KMJj/BjJHu4Hv3bNAKfylE
         QvfIX6yTAWYsXz+6F/J3dpBWPoelkauN6xo2s8qh+cfXLbB07XHrMxnkt5ynQfAbUoKE
         99HJPXRyAJ0yhFzZFkv7ORP20FKyteZAfwn5lgElxTgPFLUA3d7krGiq/PQ6jd/DIuyX
         LthJefyeMk2M/htKqREJGISX6GkwggIhWf5VTq27vCPa5w7m+MCn+GczyiShXOD3ENH9
         1Nr4Zjf0APwsLjFmNb8pqeH340CCtSunZNJaKQrlAKhVKsylf0Asa2UxiObgUmZMABvc
         9Fqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454167; x=1798058967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hk5F3Y79U3z4o7/CuILgMS15g8qQZCf2uJ8oqqrZvlw=;
        b=ztyrNKtGMbH/h2H70n1mNqe7UfB9R26/UJk6QgqBRcNhEtiUmkmtPZdh3zX8SkLGE8
         mVfM4J6l2wKqChwVaGfWtuFCtMaEjspHE/XHTN0vq99hAB/iR0kXsYDurB4sV4fTUCXG
         1hc+/6+rhkmuBgEf4dH3CGAkJ3S0FRSVAbO37FdzjDsNXkF9YTLRnANk8zGRSC9H5uy1
         sgTLDrgZmWr/Z5j7tgXX3lUMURbnXt2g9CKx/LLck0vbaKptwHH6VTH6pdxB0sabk/Fp
         7N5piRqqb9PajsIqMZVssWzWjnenRGPhjFDKABHTsW1A/8sanbNZ+4GDoPu9/Cd7wZJn
         cPMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454167; x=1798058967;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hk5F3Y79U3z4o7/CuILgMS15g8qQZCf2uJ8oqqrZvlw=;
        b=GstnO2QePmcxdrFPkCVbTrTuu1CoOJCcuALNJfDf17LKur/Qhd4kO7eP9tquDOg7/M
         NOxwioY+emA5pWPOPAee54R0/lcxiDLncJHLBu6IpcrW59We4kvp267KXrj7/cCo0EDf
         /KqIyFP0loIJZw6eTEH82Td1ZpKU22bpSWYi/E24h/PD0SdR74WfUnB8t17UVUbBRKLW
         LFMdQvkSGLYDbBdmiN1MIDp4TnaZYZxYIduSw7hNla1PNeNBSJC/iglpef2GsLjaKemd
         G8Nbk6yliJcNd18HMlOF/rpQJINnqMij+acyPrQCOQIk8gkh6BaLkJUiJbt5ZdSM4s3U
         uMNw==
X-Forwarded-Encrypted: i=1; AL+hErHB4OMVCHj4Q8SDXgm8NKX56s6vV5kgDpjEQ+kK/jiEkfv/KdJoz6MiGclQnLGFfKihGQ+UJmy6EzCYkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4v7sL+zKquRuYCdgPFs0dNwnH2XtsKqcG9eYCgFJafYJXPk6U
	AogTBYkgnvhAlrXqEOQkbxaYyO1QjdL/NErN8JRE7r0mTIxZYcwNf2CA3I8cZMJwtJiZfCtCybV
	tSkDeDwQaObrH1HNR9AbpKaH0pJti884=
X-Gm-Gg: AZFdTZdJVEhWPKOwRzJ74TYSXXhDPSzSbJfjq3sy+8GJjIzpbaDVFoUV5F1OcvFJynP
	mgo4kbtc6j8Tx8wahFHADalNMibEAyAcyvDBIuws/Up/G4AgjttR23e7YHEIhMbCyOcsYNTTqT2
	OhQNfGT736SU3En4VXK6TY7bwqwOUorkgoIcGJlCBNbIj7563lTZd90rSzib+6jOH8tEZ30/xDI
	rH1dQzFh6CDzslW6BA2PV+j0NH4UckToG3my5B4AKdvxHJ5klPeex8Oncau0USgMph9nTwXHw+r
	mG+1zIhOQXjWsOcK5IOA1cqGfBgDWDnt1Kz0D/uFBG81wU4BGRAd/Ow8FnZXbE2KnsM2jUVW3HU
	rqY6SirASz5t15isXtV8b4gn0L+DyxEqhnHn/589rBfdwXZThV1j4ZJQ5X9Y=
X-Received: by 2002:a05:6a00:a243:b0:8e0:89a7:201e with SMTP id
 d2e1a72fcca58-8f08d0eec76mr3459475b3a.52.1797454166614; Wed, 16 Dec 2026
 12:49:26 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211082859.97967-1-kenhou@kenhou.net> <20261215182941.774873-1-derekjohn.clark@gmail.com>
 <20261216104519.1032985-1-kenhou@kenhou.net>
In-Reply-To: <20261216104519.1032985-1-kenhou@kenhou.net>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Wed, 16 Dec 2026 12:49:14 -0800
X-Gm-Features: Aa3M54qhtcyoFJrbmLu_kUPXDVMD4pO4cYGFEUXPBwCjzNCRCK-nKX4xyJpdq-8
Message-ID: <CAFqHKTn5PZ1D1oTKhNGAnVmoE9zi4WSarAEOFKmO4sJTdV2EWg@mail.gmail.com>
Subject: Re: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
To: Kenhou Iijima <kenhou@kenhou.net>
Cc: Jiri Kosina <jikos@kernel.org>, Ana Veto <green.koala2979@fastmail.com>, 
	Denis Benato <denis.benato@linux.dev>, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:45=E2=80=AFAM Kenhou Iijima <kenhou@kenhou.net> w=
rote:
>
> Hi Derek,
>
> I have the v7 rebase ready on top of your v4 series with the two hunks
> adjusted as you described.
>
> Since the kernel test robot already flagged the unused update_kobjects
> label in v4 5/9 (which breaks CONFIG_WERROR=3Dy builds here as well), I
> wanted to check before posting: are you planning to roll a v5 of your
> series? If so, I'm happy to wait and rebase v7 onto v5 so Ana only has
> to rebase once; otherwise I can send v7 on top of v4 right away.
>
Hi Kenhou,

Yes, I'll clean those up today. Thanks for checking.

- Derek

> Thanks,
> Kenhou
