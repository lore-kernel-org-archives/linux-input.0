Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.6.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804224;
	b=ZCM7VSYTifoblJkRLy4EIqSEutNP1ynqMBm3Di+pUp+D2i8mmTDG+QYvvossHFnEEJSp
	 MsXKfZA63Vsmhzbg1gvRn3Rz3+gdqc7E5+y9v03pXzSgm4edGo58T7YxGjY0/tooWMaUs
	 tCqPSIOBgJ2Uu70lWP7aENg0AW2yALb3axejQKBjfRDVLRWnkx0HlouvrLYIfQOsi7/Ws
	 2iunjNKN60v/avajecjXG0+MScsWfXjgDXmCHHCZuSkaOwIUek8icQV7wsvbh1GFGjLWa
	 TQbz6vlOGOS6z8EkWMT/T7Hk+c2/sO/qdpUrvRA2li36nr8UjW5qmnGTMoFs/Lhz6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804224;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Content-Language:
	 In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=NZlZUZcYX8yGPvE7WAhEoTXFSALF6cSN2Cs5aTN1XRo=;
	b=c43/VpegJA/OjSOu2k6/0ccptnetgSaVmMoS4jvSq0+gZgbdmrNT9PGNN4TmPIRgpmAJ
	 30ZVdjIS4zdzMUMjdB8XRMPUs9olSLrfpp6wc2egEG4CHEcnWQe9pzkdeyHOu8XOyNNG4
	 6nPjaH4cTQa8vIKsJ8DGzFcNsU5L5Nmcw8ciRhJpdOlCArACmYLUo2pv0vkd0LkLAhPOS
	 IVGA/0aVq8/Edh/JzdIYLUCZcQRrZRpMBQiHHH2QAd7kMdCtWcAfoki1mYPOc5BnaR+H2
	 ud0VmEXXDJTPbpWZ4I8p27llOgAT4j1AtQdcks1p/b3xFb9m+zLyqXsmM8MCYT/mWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=plamper.org;
	spf=pass smtp.mailfrom=rsend.plamper.org;
	dkim=pass header.d=plamper.org header.i=@plamper.org header.a=rsa-sha256 header.s=resend header.b=pFbloraO;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=ISEMiEnr;
	arc=none smtp.remote-ip=54.240.6.53
Received: from a6-53.smtp-out.eu-west-1.amazonses.com (a6-53.smtp-out.eu-west-1.amazonses.com [54.240.6.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AADB606A32D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 08:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AADB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=plamper.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.plamper.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=plamper.org header.i=@plamper.org header.a=rsa-sha256 header.s=resend header.b=pFbloraO;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=ISEMiEnr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=plamper.org; t=1796804222;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=ibzdQOZBZa+GMIgY5/2RphagPX9r3t2OE7wZ0SX+Iqw=;
	b=pFbloraOjAR1o4ulh3RMsaP1r69AS3HGKfQsDkUPiUKlg8ngqFSnVseqGud3lPqA
	b9RaSTLPuGpFZL409wmRDeVLO9sxSAp+YOJyLMorONA7oGpVWb35wS1sRsM08m5AIqA
	n6n3m/wlwsnJj/ERQHeIj9Ct4xnkqIiKWUE+oW+w=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796804222;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=ibzdQOZBZa+GMIgY5/2RphagPX9r3t2OE7wZ0SX+Iqw=;
	b=ISEMiEnriNJ/eMaNoZY9XRRc30NfizXOCqDY+JpqfLVmLVN3+QaF1yqTn3M5JKpC
	pTFnsAFsY+Udj/dT4C35J+Sdtw0wKMHKxGkkBcTm+NfHNYPVWsTC5Buf1giQMdX9C67
	EUEpksQx/8NMhT5zBfKtwEhpT2zKQ2iFeEptVj40=
Content-Language: en-US
In-Reply-To: <2d78dce1-b0ce-4244-a10f-de36e63e3a96@leemhuis.info>
From: Felix Plamper <felix@plamper.org>
To: regressions@leemhuis.info, linux-input@vger.kernel.org
Cc: jikos@kernel.org, bentiss@kernel.org, hadess@hadess.net, 
	regressions@lists.linux.dev, edouglas7358@gmail.com
Subject: Re: [REGRESSION] HID: logitech-hidpp: Signature M650 Bluetooth
 side buttons broken in GNOME/browsers
Message-ID: <010201a259e09dad-e34d4da6-ac33-4047-9a7d-13bee9b5e2a1-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Wed, 9 Dec 2026 08:17:02 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.eu-west-1.Sw8hhkdcFV1Jv48eoSd9T/PdcdaaGD2FHsmn8ZbG7K5i5ZGicKkVGZpxTgmAo0b8qBT5TIaKIDvLFxUT2JYBzX2mmPYCVr21Q6WrIYM2Ls1QxuEEPO/T918BlhElb5KDJ2Tzrvxrl6s8Q99Dy2uZtmx+6ucyEPUxJX6R7n2EHDU=:1.eu-west-1.mn4CV6NdxyxonKM+/Hjvd874GJxbRQyaS3Zo0NapPlc=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.6.53

Hi Thorsten,

> FWIW, that is 81a2f7801c11c7, merged for v7.3-rc1
>
> You used the word "appears", hence: could you try if 7.4-rc5 is still
> affected and if a revert fixes it?

I went ahead and tested both:

1. 7.4-rc5 still reproduces the issue (side buttons emit BTN_BACK and
   BTN_FORWARD and do not trigger Back/Forward in GNOME or browsers).
2. Reverting 81a2f7801c11c7 on top of 7.4-rc5 restores BTN_SIDE (275)
   and BTN_EXTRA (276) and fixes Back/Forward navigation.

I also tested changing m650_reprog_control_mappings[] from
BTN_BACK/BTN_FORWARD to BTN_SIDE/BTN_EXTRA on 7.4-rc5, which fixes
Back/Forward navigation while keeping the new press/release hold timing.
I'll follow up with that 2-line patch in this thread shortly.

#regzbot introduced: 81a2f7801c11c7

Best Regards,
Felix
