Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291865;
	b=ZVJLlri60x5T4D2cFSPbXfvbNpurwo/qQEOUYe1rRG4pagP6NDpy7p0jJLIP6EMbtJPp
	 XJxaReoPbBGzqdMCD1dwoFBvPEp5A+MXHahXjjMiIM1KBA9gysviZZj6YdsOpQ5lpw/IL
	 BotMWWMhwHeYE/QEywd5/GbgSNIb9yQcZjYmokbHOD7kRjnr7IZ8bKJ2t0JLmPwnWbIGX
	 7ox51YNANOMYv6NXiRmiBw70QMYmzdt+d0qYbYvPVTrlC8DGkFxutvY1AJPiMcW7GnHVW
	 DsY3o12ESk/7TRltyYN0w6lTD/uI9COKCbMWOUXNufZMM+2SKb0FKl/wS/QemyN8X9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K/C8+ctbdNvOO7d6wUDlTOhSS/tQ+HEUF1huwFSco2o=;
	b=ePY0uy6v/joHhMH6GpwSkwrPwf6umZd4t9i51l42BYhRN1TqgaelzKJHwkO/RIcFqT+c
	 AEPyHnpSBv4yAyTbdNBJtMFynKoU7b1OTdWPdq/9Kh9mF7o5GgwYpUeFC8kZSZnwuIYlf
	 LydhpJnf/9M26qVo6zxRpHw2O6rA5hwEcvp9O8wbCPWzVuRJmjGzzlPQVz0692DjNrO7s
	 kIAXCTwud/AjewYC0yqbBDKqpWWlHdKdr0Ygnu3eMaIcSR6CAYhbv5aS/KMxr/oW6w4kP
	 VEFT2PRux/TUBodRUSa1Qzt40hn/b2gnOMawbMdw8CcLFdvzQ8wJ07Gx9+gxof+Sfrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OSIGoNQp;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56272606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 23:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56272606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OSIGoNQp
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so245805eec.1
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797291864; x=1797896664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/C8+ctbdNvOO7d6wUDlTOhSS/tQ+HEUF1huwFSco2o=;
        b=OSIGoNQpXFTypp3JlnTg3fYA4goGgK169CM+tAqonljKRox4PjCSeyHv6owHiLsfGk
         cFNtxLLU3UfN+QWJgG0ryaChZuuZbPPVULT2NNcIb9b/9heVr3DPBQvXhESCsQ+o6CDn
         n8+smZJe9hvXD8X0BCKc1iKxyr4+yWdCcZ+EAlmDuQJaefttCObWezKG+vB4dwPt5/73
         mC3urzh4sXsNq4J6WX84XmuJ5V8XEELyh/QvllemfM3fatj9Prb5l+zDvdjtt6RRg2TR
         CtU2mtQEZ1ugdl2KkEPWBb49TijaPUw3DspbSTUO6K+KVZc292mek1vUHdZ6rodQKKs1
         jttA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291864; x=1797896664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/C8+ctbdNvOO7d6wUDlTOhSS/tQ+HEUF1huwFSco2o=;
        b=tFyeYeKpJe1BtdbOjJdkHSpzGBYMqe4GsRKRa7UQVPHU27n+Vk4KgHgMpqI5c50LSo
         Tu0x96LTTnh6EmRrpvCs2+DMCyPcm1tuIOLzWAnJMYccEZzgfGdmSIzUNzPNxH6wTa6V
         xDf0S9ssKPmDMBwd9MYyfGFHYME4hHmG2iH/MY7F8dZmSDzWlDu9c93uokXThD90/AvO
         XcBCvXuBMEaTg/PgvYO7PBFRSeurnSFsD3rEfXss8yGr3S6M2Y0KcsmPmr9q50AhtcXD
         C4odatfjJqmGhzE3QrKYVgR3d5cFeSbucoCZIC/M6ui4cbp6eMVxkDJB+5Vst/wS8a0X
         oWrQ==
X-Forwarded-Encrypted: i=1; AL+hErHb74YAro2ZJdGkAuO0GBRv0g1bwVEkh9aXYY6hQ+N5D151ZMOReL2ZEiy3M7CkG5Moy7w8dl5Mt/3o9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcUCO5gjXIR6R7biKrWW6OpQLkX8NFSnry6wOPNbA8pMvnLFf1
	6RcqxrjQHWulQrZptcq+Q/QMyvI8mPKjJ/Pf7jk0zADv9z9KTZHvZ7MWDPT5uPd3h80=
X-Gm-Gg: AZFdTZezpbN1Md9/dmTsKTqddyCn641aw2T9CG/apWLVFKr0N+uGaWFlNsVbWXbbHPy
	JNULoFgVEk3dlI9RzK69NGbeM3z893KneAO9BGYIoJ4tjxi8+QEkKrwYlTR8JaAsopGYjAE+kzU
	ZyyZUNwRFXQE4Tlh8ZU6UPV16FS0lwHZ3zQK8zq9uysbwE0yP/HQcdHD2ekzqg9LL/AwtRIZmQe
	JLhY5JLioxqnd+M/AJBmoRQvlQmwWb5vkRis1UfHdhsv0sbgEHAod4G5/mEbmK7NnuUjJBXp0ZL
	Q6iZcu9b1sHPO0+L14AktljhaQ9vDiwCzcEGkuQXvZYB5p9p5h+Y/3A9MD9IY0o25SXXTUNtrJj
	qWzBBNuIN5zbisBoGVbFnwuKAAZGSMvw05K67zSNWxVgkF5UD6jverF202S9JJAZwg8CwfSYt3V
	Y110UM75KXUlG9ChocWyiTVHZqIs1tqgCi6H6HRnvJYy9TbZlNjWAeo2WfCofUpP1TgMmRbQj2R
	sDVnICSeqHsF1JeyuxtuXfk0OvkKwOgNkfue8qa8J34F96beZKNk8PQbwMuJ99of02xeDsJX+dz
	geDQekomkMmJBD4jY4kUa6Im3DvwGYG9WOz/3HGIu0RjyW7vn8B3JxENj4iAJxuy1ewOIkTIg2I
	ehUnNyfEaX/2Vb6BM8Fvt3tW213YOT8ZFqsaqbiq3ON8tk8ch
X-Received: by 2002:a05:7300:be14:b0:386:8bd2:da2c with SMTP id 5a478bee46e88-389fc7ffa3cmr8991077eec.2.1797291864339;
        Mon, 14 Dec 2026 15:44:24 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm304551eec.6.2026.12.14.15.44.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:44:23 -0800 (PST)
Message-ID: <4ce65b2b-62e3-49be-b612-69cc9fc17572@kernel.dk>
Date: Mon, 14 Dec 2026 16:44:22 -0700
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] HID: hidraw: don't block on later segments in readv()
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org,
 linux-input@vger.kernel.org
References: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet>
 <a3ab8ee7-8b9a-4145-9acc-9baa804f3990@kernel.dk>
 <34noq418-5os1-oop0-3011-736o56q64r1o@xreary.bet>
 <84a64544-6479-420b-8468-a756bd7ba294@kernel.dk>
 <672rp3sq-19s7-n9rq-0s04-qrpnp40sqp37@xreary.bet>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <672rp3sq-19s7-n9rq-0s04-qrpnp40sqp37@xreary.bet>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 4:43 PM, Jiri Kosina wrote:
> On Mon, 14 Dec 2026, Jens Axboe wrote:
> 
>>> Yup, I agree. This behavior only occured to me when I was taking a second 
>>> look at the read_iter conversion.
>>
>> I had a v3 coming with some tweaks - since it looks like you queued up
>> v2, do you just want those as follow-up fixes? I can send those out.
> 
> Yes please, ideally on top of [1] so that we keep track of development 
> history and avoid rebases.

No problem, I'll do that.

-- 
Jens Axboe

