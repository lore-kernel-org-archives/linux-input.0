Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166499;
	b=wR/DUpOjnshEFvg5LyqwtzKwHZTcQJ13UzOdlLrNfpTrpvaK+RtMZJC5Gg9gzdasB9mh
	 h6scqsaotZjgSqGTWqufbfdJoherq0/jgsNukxCgt4Y5jTAEh5VCqQwuMR0az71WDRkwg
	 hHlXLVbYyrLMCUdZE3Ua0Ska8YOqOAQwpmzwkJ/n7P0hfeby0XCRsroIDTaXxxEROMWjr
	 gELo5GX5zojNe7cRJBR8xy29erQtXbZly3hGq3NpDcSqJV8nml8YWeKq8fPkR3l1rql4x
	 DUIEG6QvAIpuEqxaEcJ11FuQNnxZCz0LDDywMpUmnKEKYOsZgg+VPMH+rO1W2H0hHng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166499;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:From:
	 Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=0ezuVrGW/qLIV8k79n4cWlk2Xu/jipkKN/RN8ZUR7io=;
	b=khDF8Hf3XZJQhBTmC8z4TQMTRjm9oR/kXczHW3DJIbgZspf+IbbDM477V9J18FH7PI3n
	 fASP1aCCSf01Qjs4zEFT9z2XPEO/qiGTv0AOCMQwmEff+i+g0vyfdgSB6kQdu2LLEMb5N
	 ICFWtKzk4x2XDcosS1aNWVsjKVz7IcFZECW4Y4cPZyysncC5FB9Im8qaEUEZ9ILNwFEn0
	 YAzwUgKvHuTW58fAJg5rI4KtRRwH9a8zLzWIvaapnlKMswAE4wP0jHq47e8FgL6L9gDfc
	 eUeKE0TkdvBVP/sK4SP8/K5hFFj6KMwY7tu0SoJvKtv7mkEZ//bJj2hjXnHgJIm+m7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=joseduarte.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8267D606A336
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 23:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8267D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=joseduarte.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51d158acc6so775676366b.0
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 15:08:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796166498; x=1796771298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ezuVrGW/qLIV8k79n4cWlk2Xu/jipkKN/RN8ZUR7io=;
        b=OJftovmsVBYTqA4HFldfV2hFPsmVvL8o5JY3HDTwEer+22k/yYyE0jRNTMRdDoGkkZ
         JxZAMYgN1FnwAuorRimD1SPkxS0Amhd4LPOt5nGMhFy1IVNGHI7RBFGFK9NWkWPQqll2
         qr+xNZp6F2JEptnk+d5DBlIXpCdaAeyidatLTT7M/qZUoeIjvdimKQ4JkjREe11hLp4e
         UB2rXnP18Bha682J0UfXqagQ6e791jVEYylnWlVY8g5YD6H2+W4wTlXcFaFyyqfUjmb8
         0AQIEpqLEM5Fh4PBk19xBH0WGDvCThR6MT6mo+TThmN5t+T+RVGehVCOzUc0xo9rY3/V
         oUuA==
X-Gm-Message-State: APuU4Z/zrz1E0TxMM5zZwcoSULjBGbUiYpWG4U6bNn3yapjXDTRIIlvt
	qcksyYCmFkQRZadUompc1ZGtbRw0jgE17GKCWK1gMHKLAoHOK322dWFs/NIdcGLh3+Q=
X-Gm-Gg: AZFdTZdBO7lRvRHkzsrSfFaTUFqEA94oz6Y9AVb5iA/V94lTezO19GcEAnv1FBtEyxF
	xXPIk6dlYvIcKddw46/Em1JJkiyyBvD4yRX2H1JyxWKYvCEDwFO+R/gFdJidfXu6/viwXahO2tH
	AVt5Yz0ciRzug+HDvvKc0YaQFrp15AB1IX0Dkxfgg9dpwb3stnyAFLHhM7n5VRiJ/b1f7jvLf9e
	LfZEJ8CMgeS5dwhfCiZIbegjR6MHAub7pEoHpzg8LX8U+GP0FSYiw8COky3vvlut5cIqt0pjvaO
	T2f2WPEeRHck9vC7cM+YCijKLgYPPzTrBdhofgSz5VgHlE0T5sIQuR6tecD3hT8u6DQvJQx0Lzc
	8J5pJF7E0807KH9CdsG855MfslYv3zClEsxx3MOhtS1bb4fL1SRAMhk2B7yCsp7ggC2DSWFpuYc
	F02tu60jgUYObWyCdCwn0iD9IjEPxoHnjI8+x8HVeUpJNRNYXtTxvWvuXQNLQ5fMqEkLZj+UiRQ
	TxvPXzypRQWFhqaGJVNNr0Jh1JCF9GyhmTDfXVqH85nP0F4E7vEyGE1EVbvmg/9H8tBsQVEIooM
	KDMw7gfv3K7Ptm4LaAd31BCIjbn0+eHwhfzpJPpmTXFfF+XI7g5fMmF+y2ZG6ulmuYdVyqjYvZd
	JkYIW53uWeWeya9Vm+gC9NoJeXrRbSQ2Bc4e1KyJ3ts4=
X-Received: by 2002:a17:907:940a:b0:c33:dbe8:291c with SMTP id a640c23a62f3a-c513a807be9mr3572081466b.20.1796166497569;
        Tue, 01 Dec 2026 15:08:17 -0800 (PST)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com. [209.85.218.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1281751966b.58.2026.12.01.15.08.17
        for <linux-input@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 15:08:17 -0800 (PST)
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2105035166b.3
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 15:08:17 -0800 (PST)
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2573603166b.10.1796166497194; Tue, 01 Dec 2026
 15:08:17 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?Sm9zw6kgRHVhcnRl?= <jd@joseduarte.dev>
Date: Tue, 1 Dec 2026 23:08:05 +0000
X-Gmail-Original-Message-ID: <CAL0oAWQxWjMD+iG=D9Yc1jHY5Ec2UzU9ztGmHDFM1RJCd5fb3w@mail.gmail.com>
X-Gm-Features: Aa3M54rO3E-Er6nfDeLclxo3NRhq_bEVTh_YucBJ3B0c2sFuxvjTOhS43ce9x_E
Message-ID: <CAL0oAWQxWjMD+iG=D9Yc1jHY5Ec2UzU9ztGmHDFM1RJCd5fb3w@mail.gmail.com>
Subject: [BUG] HID: steelseries-arctis: Arctis 7 (1038:12ad) dongle stops
 responding after headset power-off
To: "srimanachanta@gmail.com" <srimanachanta@gmail.com>, jikos@kernel.org, bentiss@kernel.org
Cc: linux-input@vger.kernel.org, "hadess@hadess.net" <hadess@hadess.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Since hid-steelseries-arctis started binding to my Arctis 7 (2019,
USB ID 1038:12ad), the wireless dongle stops responding a few minutes
after I power off the headset. Sometimes it re-enumerates on its own,
most of the time it doesn't come back until I physically replug it. When th=
e
PC boots with the headset off, the dongle often isn't detected at all.

Before this the dongle was handled by hid-generic and behaved fine.

Kernel: 7.3.5-ogc3.1.fc45.x86_64 (Bazzite build of 7.3.5)

To reproduce:
1. Dongle connected, headset on
2. Power off the headset
3. Within ~2-3 minutes the dongle drops off the bus

Log after powering off the headset at ~22:39:

  usb 1-2: device descriptor read/64, error -110
  usb 1-2: device descriptor read/64, error -110
  usb 1-2: device not accepting address 13, error -62
  usb 1-2: device not accepting address 14, error -62

In another run it reset by itself ~3 minutes after headset
power-off and re-enumerated fine.

Booting with module_blacklist=3Dhid_steelseries_arctis makes the
problem go away: headset off/on cycles and boots work normally.

My guess is the periodic status/battery polling sends something the
older 2019 dongle doesn't handle while no headset is connected, but I
haven't dug into it. Happy to test patches.

Thanks,
Jos=C3=A9 Duarte
