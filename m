Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162319;
	b=R/6WCb7NQMmvaCT069YzFIkiDgnSeIJHAaLDTeDQfHaL82MvfW0PvionR0M+UpAQsluC
	 O72VbD6nKUxssOqklwOrqrtHaZSqo9YulDB8JwNUD1sB6JHpEFNz6ogFoNQGkTAQwUxAL
	 5nLv0EA11PhGM+E1bUqUr/c7aEpCf9KxmMyVtZ5IAgNEQBeyA9nohBc1iaigzYLsSgk4Y
	 aI1Vip5f29s0Muyw5nxAodIcOBPMLgUT8EM6U14JkF2fibBr5V2n/yoSv/SQ1iNEPVBd5
	 W+adoQ+byRolBIeTcfC5kz2WpKpZGbJFr84DZXW4SKY9w92cCeOZ0vtVK9pkzCTjVzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
	b=V8m6K+XRMX3MggUbgDhudkcrwAJXrg+EWkGkmN4v4URSF5cm2ze2TrWDnsh2GwkAzFQk
	 ZWh92/tht0q/QVTezqwhgNphngFIWMczPF2bxwkTd+598xazExg3srM7SUeGyJm357Vkv
	 fWSZ9KtCw7YX8QCOQnA50o1Azsu4ktIARzznuxh8lzjTxRv1dIeDUVnyVrQDdFLtOTsUp
	 uyHAKbd+7gkG05tKDujctcgZX4DcUAPtuZNG6OWhiumXdaGmsmsm33US6IDv3weeq+ZaL
	 JWqhp1SEZW00zRMJfYcrv4PiBOkTzLHX/3+yLXs0wJarRQqqLHSh8BzPFXqkKWfWisw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9Zz51v7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D11A606A322
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 21:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D11A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9Zz51v7
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b59dfe466bso5721440c88.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 13:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162318; cv=none;
        d=google.com; s=arc-20260327;
        b=P9EXGyiSBhHmxDTZPyM+JOwm4AxRcPMTD7WnWr19Z2wXrR+Yowlf8G/p3KQwND11kw
         ySdFpHemLOMy3J6FEjEWZCVbacRUo6bSAQn4AxPpmWhWaW2vvb0C/lx2wLeo4oHvUTSX
         8wYKZetDb0vWWfQYigeQGlpvTazkuvjhAQOyZewElLq8zi6LoLUoR4kBvSfLnco+nNPi
         xtKlHcJqrBKPz8fw3znqxT4VvPeumRXak7idMcQvULjcnQobzYvV8PzTvwuJKFmuQIcb
         OqBM2zOUyQ4JtVNIceuwWi6jhILPMvAlwMzg6sS0eg3T0VVx8cWczhLrOvGeBsg+b6T/
         1MKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
        fh=de2x/3tw01H/DqiYfC6/e6F06UPtWCfQr+D2NXPectU=;
        b=raCp2VavRDzXTc+ixMm3AlvVKHb7xnQaRUkJhewZ1bc8xjdq3C0phnghdYIKEw0t1z
         TMvPAmVh51SfBdnp7zliLXEwD1nI+/5m68NTMtXiRL3HGCRm35hN3hbp4IdM70pWB8/q
         wYa8kBaLsUp2mZvTw63B+wSbnqKOcSt67JuEgfAeWGMiPcWoMzcRowPcZ2sBZs6ceouP
         HgtpDQXaQCv1KobT3gf60uAedMh7bArSIE6EtvJh4WDn38HHGcuPg5mmIxCjNn6ety1C
         UR/h4TkYYjcKPi4Mk47xY3unmwrqrlAMdu9tJbaoFwGHSDOpLNykU6ufnk/UNutRN6dF
         8TvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162318; x=1796767118; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
        b=H9Zz51v7/SzhE0uccB5DUSgGmFM7ElSt+Essc1EP4P3hntwySxcO6lx2lPzqq8hc66
         z+1Jlj2Hil67e+IhdbKbMO/vZ29jKIIhTT4xmQw+IT/hziqzMGYOSLMD9t4b4O3wOIi1
         JcyIcCZPfGz50nku0MYMj6Mo8J6fdTRAAyhQg8hc43FeTTOqMEoGmha6l2SPJMorHgws
         TvvT48J6oKUE+QSp0IQXvJHGBLjjld6Gc4MyUkM/v9QYCv0nensZ7y17MDTg9lq0aENM
         8inDXwoDa0kvwfOBgOi8y0YWgKbf22cfWaC4Ra8kpHE4EmXjikZ4KOb4Ov+ZaWxOcnOp
         RQDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162318; x=1796767118;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
        b=DEeOgUgWv6W5p7ntAwgn8JSrW/Fw3U/5czjOUWP/Dcw7cu+TM2f3LQZhmSMQ/zj1Zx
         NNpWuCKO8olMkT+fGQhwi/ktdzPa1iIagtXYdKivH9YnjNuL7Xy/QrRLcVyiupLkbKag
         jJBe88gd0JrCMOLhpmyxoszE+XyVwRuZFUxXO/Wzz4gZduBat4n3YFZKoJFqDaHxK9iB
         saP7lFJ+2ENL0Dz90A40RcXf3GLAHlXJWqQecmYoyj/nmlhgJGlVl0ctD2mxS1t7DilT
         92AG1MwaHY0aqi8WQyzHbYu9IqAp5sq6KG4C+/AFv+VIwmnFzajEMg11rbkm3jyM9FFQ
         rqpQ==
X-Forwarded-Encrypted: i=1; AL+hErFzDeWibUjWtp7gRFu9vVqFYseqWxRrQGDRRE5GnEQfgZLWx09FUS3OFp/A/SJdnHyfGFa7gZilYMvRGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+lpW0UT3lcblc6wWZUrYKHkZdB171OrWl6/ES+prxTcU7Twso2
	IZ2xJzZA5UTx0opUMjv6zKPubgTt/puA798zZNMNv7GdnBL3BmXPXidqUTDZosM4viNEYDwtghT
	hlVSa8WciBXliC9Dy5OywEABLXzhbOqI=
X-Gm-Gg: AZFdTZdBjD03KyHPZhmLKtNC+oOrTiDnTcLTGnx9jPZXvJvWuO+2m1nTi+yABV/3tNV
	XdmTLGxC4cJTtmdIoLpwOXMqyTO7mIE/vsklYiVIGpDHA6AksLWkbyzmfsnKkqHNg2wtLnJhkVS
	M9dUYhg041uEAyAtygf9fs8BF6TMizkByQJGHLFE6jUK0/GGTbA66EG4eG1RrOeM7K3KXSIY8yF
	ypmLGqVE0RAlLLES+ZkfgAKoF6vofHjbgfOWbai8Vm+a3DQ6g+NGdPi1x76TPg1Cxvh7nCauiUy
	BWzl6+LijAyjqrBcpGTUJ2ydU2agT2JOq/gWd1vRfMCa/M0Wne2tFg1poL5UrK8Ne4PovnKBeqx
	wTjr3by3xYY0ZR07jOF5GGY9caTQ1bcrv0fPx
X-Received: by 2002:a05:7022:1586:b0:199:e38c:29a0 with SMTP id
 a92af1059eb24-1b55690e6e8mr42491962c88.31.1796162317666; Tue, 01 Dec 2026
 13:58:37 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com> <BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com>
In-Reply-To: <BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 18:58:26 -0300
X-Gm-Features: Aa3M54rvZpejminaLwQtlXHw_QKlCTKG980rkP3rBytc4N1iBxnH6JUCCOiwUOg
Message-ID: <CAPKD0HfNGqFcf8CwMDX=XnXRmrpcxM-bfy3n+HHu=3=Dpjjs+A@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] Keyboard backlight for the Lenovo Legion Pro 7 Gen 10
To: Marco Giunta <marco_giunta@outlook.it>
Cc: devnull+ciro.pedrini.gmail.com@kernel.org, aer@tuxedocomputers.com, 
	bentiss@kernel.org, dcemin@nvidia.com, derekjohn.clark@gmail.com, 
	hansg@kernel.org, i@rong.moe, ikepanhc@gmail.com, 
	ilpo.jarvinen@linux.intel.com, jikos@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mpearson-lenovo@squebb.ca, 
	platform-driver-x86@vger.kernel.org, wse@tuxedocomputers.com
Content-Type: text/plain; charset="UTF-8"

Hi Marco,

Thanks for testing it on the AMD model, and for all the details.

On Sat, 28 Nov 2026 at 18:46, Marco Giunta wrote:
> Could you check by cycling through *all* brightness levels and presets
> with evtest? If so, the other seven codes still reach userspace as
> KEY_UNKNOWN on your machine as well with the current patch 1.

You're right. I went through all levels and all six effects with evtest
on "Ideapad extra buttons", next to c197's report 5: the code is the new
state, the same going up and down, and it's exactly your table (0x18,
0x19, 0x1a, 0x26 for levels 0/3/6/9, 0x20..0x25 for effects 1..6). My
three codes were just where those presses landed.

Ilpo has already applied patch 1 as it was, so I'll send the other seven
(0x18, 0x20, 0x22..0x26) as a small follow-up patch on top of it, with
you in Cc. David: if your series moves the keymap first, it's the same
lines in wmi-fn-keys.c, and I'll rebase.

> One opcode reported in these repos that your driver doesn't use is 0xd1,
> which is called "compatibility". I have checked that on my 16AFR10H it
> returns 0, while on my tester's Y9000P it returns 1, so indeed it seems
> like the right tool for the job. Could you confirm that it returns 0
> on your 16IAX10H too, before relying on it?

It returns 0 here, on every read, both as a 5-byte request like the
driver sends and as a full 960-byte one, and reading it changes nothing
(brightness and effect read the same before and after). v4 reads it in
probe: if it isn't 0 the driver registers no LED and the keyboard works
as before. I can only test the 0 case, so a test on the Y9000P would be
very welcome if your tester has time.

> "legion::kbd_backlight" uses a vendor/product name as the devicename,
> which Documentation/leds/leds-class.rst describes as deprecated;
> ":kbd_backlight" is the documented form, and my suggestion going
> forward.

Agreed, v4 uses ":kbd_backlight".

> About Rong's suggestion to serialize legion_brightness_{set,get}() and
> legion_raw_event() with kbd->lock: if I'm not mistaken, kbd->lock is
> a mutex and raw_event runs in interrupt context, so it can't be taken
> there.

Thanks for catching that. v4 follows Rong's answer to you: the mutex in
set and get, an atomic level shared with raw_event.

v4, with you in Cc:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-b08dfda3f295@gmail.com

Thanks,
Ciro
