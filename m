Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805844;
	b=UxfK5qtGlgwM4kZBU6DuLc9Cah5qpkjIu6cTImHMPjzEIp/sMFmeKq+s7KyWU/1D7zM3
	 n+WAB/bR/CDRplrGTi7f8Bb/laiGu/so8CSEMNMi9O+9QgWiAUtEGmTBNxo5+2LBnTVmw
	 3cvQxG7wEwPp3RxN6BVwsSrYgU1OX/sDxvjBSbNF5Tjm/l+jNKShn3oruZx9y/abhixSJ
	 GODMQn3LzzxoWgUv4O8LUxdV8m/BGNfwMp8s8l17g2TPewe1vKbzn+gkNoXlzaUrrws0J
	 1zJF3nEdB4mElFrSpQIKNs/ITbvRSjn7jvKOXxatVLeesy7Ef5BzjdAiLEvmAAbvFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=OmvyRD8g+fEyGPVyREvSNDqH6kVv6NcdOuIPNtxipK4=;
	b=5Y4rms/ZjmWMjYU0V9CR7TeCiDAFEzsLPk+tWTAb6b3XbFK5/LtR/AxLp6wlrBAZcuFT
	 iqm8efjQJEb8ZU2P8NrP1Gx+5cc4AxPHdHYZbxKkHcWyi3rycQvVoOVJa3GExbT/u7mKi
	 92P3RtiQgpriZAatdeAplKmBxi722oR1tEZJVLxrAD8cIjs/vzhXXuLGsbs2uUnnXZYQU
	 BqWlmIzBMK26cVnu9dsrCt0tFgKuStr1oNeC4kacHXkr15SoMxRl6XOh4bH+7LlJZ1+Zt
	 o146BDCzrFKawZ9uKz9DBpa4BmAA7delKb7azdqwSXIbM5vRmvLT4/iYdE5o38IToig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="HTa/ZxzM";
	arc=none smtp.remote-ip=188.68.61.103
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DB8606A32D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 08:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75DB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=HTa/ZxzM
Received: from mors-relay-8403.netcup.net (localhost [127.0.0.1])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jkq9N2Ng3z8B6l;
	Wed,  9 Dec 2026 09:43:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796805784;
	bh=i296HGC850tOgzdRgDfj4Qqigl/ujFIfHZLNhj7RJOs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=HTa/ZxzM2JJnCBctb79rci49ncc8ec1UPOEjAP72Jw0T0zvGeaUtvi/b8uwq/IAts
	 HV1zfI/cm7kd6qLbe+aM0MpEy4e64cphTggrxQmWietbpLLUqOWsk4YXUENaR7cxkL
	 AarXjlfxaLJ2Htpt/IuD/WVCoJ/c5KJfr4n+qGzKRc+tBPpVStMdcc5YxvjotYvcCD
	 k0b3ARtX21dm+xKWUwxkvcFvu8gnqbHgiehQTWKY9dGfFhz5+BxW0Asj8wWWUaM7uJ
	 pwNXTAK8llFQs1DN+6oYfdf2wOE3z8i7I7QAIjujd6cJh9P6SdzO1bChwwIPfdsONI
	 xwx03KUyQ5gMQ==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jkq990PhDz8CdX;
	Wed,  9 Dec 2026 09:42:53 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jkq9808BLz8vJd;
	Wed,  9 Dec 2026 09:42:52 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 3C89F5F790;
	Wed,  9 Dec 2026 09:42:01 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <80698ae4-fc25-4813-9bd7-ad423a2ddcf8@leemhuis.info>
Date: Wed, 9 Dec 2026 09:42:00 +0100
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
Subject: Re: [REGRESSION] HID: logitech-hidpp: Signature M650 Bluetooth side
 buttons broken in GNOME/browsers
To: Felix Plamper <felix@plamper.org>, edouglas7358@gmail.com
Cc: jikos@kernel.org, bentiss@kernel.org, linux-input@vger.kernel.org,
 hadess@hadess.net, regressions@lists.linux.dev,
 "bluearch@t-online.de" <bluearch@t-online.de>,
 =?UTF-8?Q?Erik_H=C3=A5kansson?= <erikhakan@gmail.com>
References: 
 <010201a259e09dad-e34d4da6-ac33-4047-9a7d-13bee9b5e2a1-000000@eu-west-1.amazonses.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <010201a259e09dad-e34d4da6-ac33-4047-9a7d-13bee9b5e2a1-000000@eu-west-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179680572171.1834103.13857158056687977166@mxe9fb.netcup.net>
X-NC-CID: huYsAR3cxU80YXlgSQRSZvTT/aTYW++KIf+Pb0iPflv0IKRpnaU=

On 12/9/26 09:17, Felix Plamper wrote:
>>> After upgrading to Linux 7.3.4 (NixOS 26.05, GNOME 50 / Wayland), the
>>> two side buttons on my Logitech Signature M650 (Bluetooth ID
>>> 0005:046D:B02A) stopped working for Back/Forward navigation in GNOME
>>> apps and web browsers. The same mouse still works as expected over the
>>> USB dongle.
>>> 
>>> This appears to be a regression introduced by:
>>>   HID: logitech-hidpp: enable reprogrammable buttons on Signature M650 

BTW, bluearch﻿ (now CCed) reported similar problems here:
https://lore.kernel.org/all/1796382262707.170544.84722c5502e2a4ab2299606885eb75a74ebffa4c@spica.telekom.de/

>> FWIW, that is 81a2f7801c11c7, merged for v7.3-rc1

Elliot Douglas, btw, that is a change of yours.

>> You used the word "appears", hence: could you try if 7.4-rc5 is still
>> affected and if a revert fixes it?
> 
> I went ahead and tested both:
> 
> 1. 7.4-rc5 still reproduces the issue (side buttons emit BTN_BACK and
>    BTN_FORWARD and do not trigger Back/Forward in GNOME or browsers).
> 2. Reverting 81a2f7801c11c7 on top of 7.4-rc5 restores BTN_SIDE (275)
>    and BTN_EXTRA (276) and fixes Back/Forward navigation.
> 
> I also tested changing m650_reprog_control_mappings[] from
> BTN_BACK/BTN_FORWARD to BTN_SIDE/BTN_EXTRA on 7.4-rc5, which fixes
> Back/Forward navigation while keeping the new press/release hold timing.
> I'll follow up with that 2-line patch in this thread shortly.
Thx for testing. I see that Erik Håkansson (now CCed, too) has been
working on a quirk for M650 wrt to side buttons when the device is
"connected through a Bolt receiver":
https://lore.kernel.org/all/20261002-bolt-input-rfc-v1-3-333e1f350586@gmail.com/

Is that the case for your configuration? Or does the series help?

Ciao, Thorsten
