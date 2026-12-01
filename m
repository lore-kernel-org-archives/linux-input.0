Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158469;
	b=0IQhFWk91O3ADHju0GoDWDC/RlwhBQ07DrKiLTOgdn0v+NjcVoN1j0/tMC7sHvRWBZcP
	 MBlruF3m1LW+fYplClHH5ybDj8GXzVxYwVGQ2nh6kFz2xpzHcIkOYv2AxmK4RcwHk5hW2
	 TixRYL3R76j4OcyY7g4O7xMV+NwCZmfSbppLJB0d7vnnFRFV2YMkM+sYFFqSQhn2vjXbp
	 Ll+OjiKpdeR8ehL2GW9Q8O5RdYtcIA/f/AkOmi4qdnMQNzc/NZUr0HGgr9sT37CBrqnmn
	 abyAGxS1Vq4ALdBjHnJQp5uMxvA5Hp0NUYf2z7Py2Rgnv5Pf0n0ry+9V9KLUY36nvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=yMX7r9VIxnWwppsAGigZTXG8THYToHGE+XMCGQNQCRU=;
	b=DHoaNnIOf931ivaLPwWSpXzdeP1FLJ4BARnVNppcuVDogAH00EdY15YLdSOCD8TTOb3o
	 BlqdUCtOykqPG/XBX0yxTFdfli+ueej0wWyMPcy/tYvEF5ly5AseT7NZ3ejag8yI1IMeq
	 haIS1W+nr7n6j1T1YuIFRJuvqz91EChqVP3jj3888QzU85NWLjuXZsSmSDxC2z5mF1JMt
	 z8B+nyexAS5UCgmh08RoYE4alqiFinPOrvytLnkDgxVLircpvpBK59mrDkuJlQIDOefmm
	 ilD9fl9IbAIgYea2zL58+2xvAGiNbHE0Aqqu8otps3QTY/qNks8LLrSopMxeL4lD9cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc5KJ1Jp;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB87606A333
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 20:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB87606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc5KJ1Jp
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so18486361a12.2
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 12:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796158467; x=1796763267; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yMX7r9VIxnWwppsAGigZTXG8THYToHGE+XMCGQNQCRU=;
        b=kc5KJ1JpIfKPyxOwxCMu9JKHmICbB24wNkFT9clrW9NmnvTjAdAc1F8vuMuFY167Z9
         Kuro2hRl81D/tPPj+lvKEkXSFGvnObxJeYLdLl7gkZPX9Dfx/NeTcllqN4QFq9ztB9xE
         HJiu+VypZWP2+nAuZ08EGmcz3OvT0c7WEYTFSi0MSALCi4Vcg2jpbVAS4HFeMNV40ndE
         4dwPG7DSfA8JVP+5841cm27jeg9RTbnxvg947zp+Acb88QEE4DeztlEWHTri47xgcZPG
         1UV150aFUa1SJgyeIg3PNIMgLR4w0foardsZTqvf2FqdsEKM15zVFr10iY3Y5n97iLkK
         4azw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158467; x=1796763267;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yMX7r9VIxnWwppsAGigZTXG8THYToHGE+XMCGQNQCRU=;
        b=Ncl/P4co1YZrllI4qNO6S4DbvStVNdplCzbIEOkMLLhyb13AGGkXWnnPJb6/2NQcnX
         V/Og9qKsdgl4rqgKm6BFyOeXG0lUGH2IXeeYycd3OhaxD/DIYnL0jAeg2iNB71xKSUFJ
         qT1UoyLjjYe2y4XlLYkj2lcORlYCiQPZG+OL1A3vCzYbedo0BrkkywQCggpSKLJsbCQl
         swb5ZB5o1IH/lzgCjx5wPNk4z+OjR/t7o49E73r1lInYOKCRO69mPaTd0Ir7FmyoTyXC
         JNGzc4FHwWlovCtY02lLJgABoLK2GZ5We+IZ8a1NF0HOF9+rqS9Qw9uiDXPzE8obE/uu
         eWtw==
X-Forwarded-Encrypted: i=1; AL+hErFxndS/W0B3vGUUPNG5wu2O7kZmvXKk++qL5XyI77JiX0B8z/g4n7u9bmUyYKvix/pOZTOV4ibxqaNmvA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8R8C5QzkBnOHXDlNCV4Hi+qv5uMNirnqktRDE0w+kvQl72k0Dv
	0qw1CPAZM1LZbRmLt//KckFj+7hfv8eB32quJFnWMa+F76UMphFy6Qal
X-Gm-Gg: AZFdTZfX5q/ENJKF5nPYrthZqLg8IjbTUxdWGXd8bcvblBgLwCYN3R7X50A0uU4PTxQ
	JiHi2FoxKd8xoRE2Ju22ROqoQNonFT+JIB3S8aC8bPK2MAd2yK2GeH4BLXMDm3xTSgESTx+OU+u
	AEkGZx5B4sFStvKNCus8L7MWYKA0VRVPFlhXKZ3BUa1erye4dJyslUC8lQ8/n5xEWM+w0xFb+TY
	rSEXK/mmfA/cBxoMFXNoiXlflL0RP1W1TpYznHMgdMecGWXMoxzwFGVkdmarbYrr4bmGusc65gU
	mACEb3MK35JRTvGIsrlU6JVzWeJ+Xw2vqBlSiLpwk4Vl0ZOtEqAKeXnOL4vllpLBgNQ2+fBj26B
	LFzLRkAd4NEDq2gufEp2z0kB0sfHl3OhKj2FOREG9q8MLeUVU0KKdVeHf63xvbLGyVSth3PAtPR
	ZtyGfHns42LqHmIB0tw8B64YsY40bDuBVBtKRk1fGh5qgvHzVxFlF8KhG/pdzdgjMCe2amYfynp
	pTlYObf237cn/ZZpWFWGiv8UiMxBzhQuq6EsvSUU57lw4kWN+Fj7dSHztJsoaTCTqVV7CLgKGQx
	w8m6LHKyxN2taReMI+6ltJF/N4dbE5eX0vLomfD58vp0i5aYtHCVV4SIPDk/K48e2Phy8HO5TA=
	=
X-Received: by 2002:a05:6402:c88e:20b0:6ba:eaf2:159e with SMTP id 4fb4d7f45d1cf-6baeb1fe111mr14364655a12.18.1796158467241;
        Tue, 01 Dec 2026 12:54:27 -0800 (PST)
Received: from fedora.localnet (81-224-151-184-no600.tbcn.telia.com. [81.224.151.184])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm15685099a12.1.2026.12.01.12.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:54:25 -0800 (PST)
From: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
To: Sriman Achanta <srimanachanta@gmail.com>,
 Richard Thomas <dicion001@yahoo.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Bastien Nocera <hadess@hadess.net>, Christian Mayer <git@mayer-bgk.de>,
 "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 Martin Oberleiter <martin.oberleiter@netixx.it>,
 Michal Pecio <michal.pecio@gmail.com>
Subject:
 Re: [REGRESSION] hid-steelseries-arctis: Arctis 7 (1038:12ad) floods "input
 irq status -75" and drops off USB
Date: Tue, 01 Dec 2026 21:54:24 +0100
Message-ID: <4NqFAxIBT6KxKCLoy1neBQ@gmail.com>
In-Reply-To: <1630927346.1412133.1796065950539@mail.yahoo.com>
References:
 <822491757.1403966.1796063993274.ref@mail.yahoo.com>
 <822491757.1403966.1796063993274@mail.yahoo.com>
 <1630927346.1412133.1796065950539@mail.yahoo.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi!

On Monday, 30 November 2026 20:12:30 Central European Standard Time Richard 
Thomas wrote:
> Erik, in case it helps you reproduce it: it happens reliably here.
> The receiver is on
> a root port of an Intel 700 Series xHCI (8086:7a60), not behind a hub.
> Other full-speed HID devices share the bus behind a separate hub.
> About 4 s after hid-steelseries-arctis binds, every interrupt IN
> transfer on EP 0x83 (wMaxPacketSize 32, bInterval 1) completes with
> -EOVERFLOW, about 1000 per second, until the port drops and the device
> re-enumerates. With the driver blacklisted there are no errors and no
> disconnects.

Unfortunately I haven't been able to reproduce it no matter how I try. Various 
combinations of USB ports have no effect.

However, I also could never reproduce that possibly related bug that both me 
and Martin's patch actually aims to fix (I had it reported by someone 
privately, who tested and confirmed my fix), where battery is incorrectly 
reported as 3%, so I guess it's possible that this bug is only triggered if 
you also suffer from that other bug?

And I think it's possible that that other bug is triggered by timing issues on 
different hardware. On some hardware, messages are sent quickly enough to 
trigger the bug, on some other not.

> 
> That fits both Michal's theory (overlong packets from the receiver
> until the port is disabled) and Martin's fix, which stops the
> back-to-back status requests and stops polling for battery while the
> headset is off.
> 
> I'm happy to test Martin's patch (or Erik's msleep variant) on Fedora's
> 7.3.6 and report back with Tested-by. As far as I can see, neither
> patch is in hid.git yet. Since this breaks the receiver completely for
> affected users on 7.3, could one of them be considered for
> for-7.4/upstream-fixes with Cc: stable?

Personally, I like Martin's approach to actually wait for a response much 
better than my own approach to just implement a sleep. Especially since he 
also never sends the second message if the device is not connected.

My 10ms sleep was inspired by what I found here:
https://github.com/loteran/Arctis-Sound-Manager/blob/
342194fb24873b343a4b38336aa14bffabfe6e09/src/arctis_sound_manager/devices/
arctis_7.yaml#L2-L3

That claims that Steelseries' own GG software (on Windows?) implements that 
10ms sleep, but I don't know how that was deduced.

So, Martin's approach is definitely better, but perhaps it would be good to 
*also* do the 10ms sleep, just to be safe? Perhaps the firmware clears buffers 
and won't trigger either of the bugs as long as it has time to reply properly, 
and just waiting for the reply is enough, but without insight into the firmware 
it's hard to say.
Maybe check how long the wait actually took?
Something like

	ktime_t start;
	s64 elapsed_ms;

	start = ktime_get();

	if (!wait_for_completion_timeout(&sd->connection_reply, 
msecs_to_jiffies(STEELSERIES_ARCTIS_7_REPLY_TIMEOUT_MS))) {
		hid_dbg(hdev, "No connection status reply, skipping 
battery request\n");
		return -ETIMEDOUT;
	}

	elapsed_ms = ktime_ms_delta(ktime_get(), start);
	if (elapsed_ms < 10)
		msleep(10 - elapsed_ms);

Maybe the chances of wait ever being below 10ms are slim, but since it seems 
to be a timing issue, you never know. And yes, msleep might actually sleep up 
to 20ms but I don't think that will be an issue here.

Regardless, I prefer Martin's solution as-is without the extra 10ms check over 
my solution as-is :).

Cheers,
Erik



