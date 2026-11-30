Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043247;
	b=Mhh46NT+qPEjsZ4/dmkq6KXo6jdfphaAYBhQNwyCdCrfyXMxw3q+595YzZdLoSGX2EpU
	 +IbDRyMo5UaylUThrpjsJwdjK65l2lGQ9uQlkHdYtXBAvcSfl/Gyz2vGc5eqwU14ksbMY
	 9Eh1J3kw/QUnQSTvgohniKwOJKjg9mIdCgI4tcGEBbE7OfV/6WFc7/pfQShVe+aDACTk8
	 e0uocC95oqb27AXGlwccd6R90P4FtwATY2sRXT4RgEcxZDzbJYVScRXb45f2GSPxRmmqx
	 6kxI+RN/gpoTeXaUKcAS0onW7x70JsRNwEJTLDa5uODLy+BSRiBBtBTNx/y24bFMrgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
	b=wT9sxY9WAaDPqvlcydt8AZEouVlCCBmVFnvohAvlHToocThRknuPhwKT2DijxNpH9Dah
	 Dj62TjUkZCAYIOEpYsWYeWG5CZGbr9NSruvnIeLsdMObgdeQdmaePkGilrz+iQaQkCSaa
	 w9CzSNLGRumZDocfbh45hGH4RA6nIquhcJnxgk6PjUwH8iEHu6gNWZhKEYgBizrfl+38U
	 eTjRf3ogTOgyNIjbLa4pUiY5NV+x02+TI6mOQjsXqjviHyJKC/B4rlXPvX7hP9Odr7H2s
	 6S6KLVIqhYmUk6c4QT1g1A912klzZIdkoZ1R/ESvjsAiXbvVdX1gDD855mJINEG0JeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQPuurXz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADE4606A325
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 12:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADE4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQPuurXz
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921342fae7eso107621706d6.3
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 04:54:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043246; cv=none;
        d=google.com; s=arc-20260327;
        b=E39flo9o+x1rX8CFzTgAZ7WpiQq3bMeGCdUtrcwkriKdHlOFfRPZwaznlp70/vbPWQ
         somtyUvoF/VlOHYq2uKMmSQWyFiCZVCmHxTsqzJxG+w/OfhvahsGrIoZlIHVmFyt6Q7X
         iJCk0+tQRvMCF5CednHEkxOPO7Lfuv3nHaaW1jtYwADiYsGXt0Jwyn8VBZxU0594HzNp
         pMYN3bivfrFkzjPPJXZS+MCyVdOQTzaSNmtbbndR/h2ak26dlgcSirLNyIxOrsurfOiu
         EsUosC0wQA4b/Rph/SgYAmWocMcw63eP9Nnr6V4olDUQ9ZjT6vAjmWT36JtMAcPdsxE4
         7obg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
        fh=MmJf5bq2qCr2yBfPGHE9kTt/lubglXpXkDfwgyprz+Y=;
        b=NhjWSbIwFGzCpU5zinCdJxxpP4+iWNMGFcOqKd3u8MQBCicH233JcqNq0eSY4vOl1p
         At0rCohjCWthgucstOvkCr3BUDUcLGBN1ywQW+VwdARnJYdCosaxhYui6IIY5Q+9lmJp
         ul/GF4ZFPFexsPGbXL0li6F8whrAtXPBVFszCvQNbck2il02utgvm7aGJMDn4/2ZwRPY
         MvDUdssTmxd63BV8Cs3JBfI2pUCorxV5aLsHEwx8HWyLF/uwE5Jos7HSv2Egcs8vCSYp
         8XuCGU+IxKarIY92j97sTrEPfKjloUrv2VAjkxPPucwKnTFmqVqEzkz9dC2+k/t0xHjE
         JPfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043246; x=1796648046; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
        b=NQPuurXz3mWTd+qGP6RrnUw3V8AdhyyGAYcq0SoLhSxeQBKBz6d7+ezETob9xYEtkL
         J9V03QfYzr6b6HAo7Q29/ZE1hy/Qkt+NbKQwJh/YBk+z4BpB9a03PvbOA1NF81sQzz1z
         7l4TAleIsZ1zHHIJfbHq0KCzGGNC3WYOWQgmd1+hj25960YoD46esMtz6YUBPZeQn6Fj
         yud18dZ7H47fFPaw08v5WI+rzcjlfSH/0b4rQQO2RO+N3mTBrsfAZjB5eMhwO6y0rCFa
         PmDemRhkrMxvvYlYlR5QYHIEks9tdhJX5On1oCy1mhnvyPgLD18iXEoZemBTr4RY9EGF
         uPiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043246; x=1796648046;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
        b=nKbXk6qu5BzkBbm/lBmG6im6hfIA9A2jzV6WVkLxr7RzaXL3YJQWuYLQPPxySj6LTs
         +dCZa7vDBJ+mJ0wk8nx31m+dcU1cWDoLePnQ8FhMlMkaH6XGmaA+ra+tCHhtkuaM8EM2
         wnx+uHtbUDwi3gr9/YTRejLpaNpEfA3Ho0mYlSrCtCpB22EctngTB4myxDE8Hz7nZjm7
         0QCRdG3YvVzoWRAWWOFiSUb+MIW/65jaeICQ1HiHxAoZKl9S9T40j0C2VewR47c3G1aN
         y23KLZ1o31VrNKpZDgc/fn+lo5w8VRby6BSdcuq2X5TMJsLIQuVWsuebPZxkAinQ1ap0
         1Kiw==
X-Forwarded-Encrypted: i=1; AL+hErGA77pbua5hH6K/xWV3EFfMRclbcn+9UDHoKZPf3yF290Y1zppcv2sO1PqulhGSgO8O5MRB1JlfR9zhtQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tDNItFCq/HcN8vby2AWmG2boRkE3NtMoxmES30Nq1Y78HIC2O
	sxmM/8xMqA6OCn4Ozq/nZZIKpcWxtCplHpKmKXQNjAz3ni3FZ7TLus6/9F8a8K5V3f2HyZ27mSH
	hxasC7tf/DVURO062DZcyjD3VmcX7kqSEQ+E54PBWWg==
X-Gm-Gg: AZFdTZeqBJiqZZpeZU17nqQ+JdSO6nli+dJ8ebQvYiN20KB3bLxYqQ4lM7hseu8zyU/
	/0Q77QRN7WdTGQK7fzd4mFGoM+uMTp6cyLGlBlmiqlCpS+i9uPgbDCtmu+Vzi6Ed4UwnMsK2Vb8
	KJ6X4nyJj6jdtV3eLWAW4pVyrGQbb1CO/A9EjDYPGtQ0QJvIzQLn73Jbn2u7/WNJZd4mI9gB/gT
	isXZjW9G5q6Y6mulwmBrubG4khxAWnWNFmnZwDhPYjT4n+T+V1Jn3JG9DFsRbx5+kcdnAKZ4T4p
	01LLGY5FyB1x6cSkcWsIEYw9Y648NCHvdqnrewKDXY/RP5bpO8ttqyrTcrxAzWXJEnpl4457xV3
	jKAvGdIcvVkMg6uGAZIACdwlCS/uFsnPqmq9rl91Qd8jOCIJHopEStnHZzcM4+b/dcLxjxaYNuR
	RMudbm162faSdoj4UmKBW7MKnX5MNlj6M=
X-Received: by 2002:a05:6214:529b:b0:921:6536:79cf with SMTP id
 6a1803df08f44-92165367aadmr390627056d6.5.1796043246072; Mon, 30 Nov 2026
 04:54:06 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795589119.git.u.kleine-koenig@baylibre.com>
 <CAA6zWZLp998F363tRSwJ1VuS6djfnGqPDDWjXC3o=JvYkCuOAQ@mail.gmail.com> <87ba5a17-5007-4d41-8cea-76328e789537@roeck-us.net>
In-Reply-To: <87ba5a17-5007-4d41-8cea-76328e789537@roeck-us.net>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:53:54 +0000
X-Gm-Features: Aa3M54qqzIm437Ta-hKoLXIHNxQtflOma7pcgafka0hawEijxChmaU1yDcfK9mg
Message-ID: <CAA6zWZ+U=PxsttDLjcz3Be8jnzV3MSXgQowUYxsbhvitUjuF0Q@mail.gmail.com>
Subject: Re: [PATCH v1 0/9] HID: Make driver_data in hid_device_id a union
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
	Danilo Krummrich <dakr@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Takashi Sakamoto <o-takashi@sakamocchi.jp>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Aleksa Savic <savicaleksa83@gmail.com>, linux-kernel@vger.kernel.org, 
	Ping Cheng <ping.cheng@wacom.com>, Jason Gerecke <jason.gerecke@wacom.com>, 
	linux-hwmon@vger.kernel.org, "Christian A. Ehrhardt" <lk@c--e.de>
Content-Type: text/plain; charset="UTF-8"

> On as side note, unless I am missing something, it seems to me that
> both series above might miss drivers/hid/hid-steelseries-arctis.c,
> though possibly I misunderstand the code.
I have looked at the dates, so the series were created before this
module existed in its own C file.
