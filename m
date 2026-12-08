Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719595;
	b=Ub2FsXX2ZwDNBt+vQaAI2XK3S/kYxM/SJDSRg6u1wOrjJW+8+A6kg0PWdthYYMYec/0L
	 sqWb4D1Zv6kZXMMiIkLXopu+0n/qI4lPkqmvpuqnEERk1ztCCPSfp9l472youvVKLkSn9
	 SPhkKoANnwYhR4YaRFx+xosocrB4xFFn22Ha5uS04h86hFeLW1kzIy1cje5X5vUtQNlc1
	 +4KsblNOI221WLvDUEL7mjoYcAfh7HlLCcdbQM3Bdq0hjRjHNZZRB8yLDo1E/1CF5nPBj
	 10yIAcEOUo727HKNQY0lBudVdXFayTYP7smloFpDfwwZk3FSP3ciuib0ooxiLvZyutw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719595;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oaqz0CNuA978niJJFKFkqabLlF6gEGhYsAN65wB9wn8=;
	b=HZHZQuTdBxLkszFNmK2yg4MBgCt43ZHTmfPWQQZ3lEl2KUDD5CnwGSrzTscnWmWgTbyh
	 7ZhqpV7BIJ2800OnxKam2U9d8LjwkDWTNQOuCzQXltqq3SwIg9m02Z1Px55xyND/uEaig
	 BqQKlnc021fn4qh6+4HI6b2/4V7a/Oq8SdZn+lpUC8AC+nkR/zr4ERZn6+UcDr94SC/Le
	 p6caXo48NecKsKDqbDdRcl7yNGoYCClc47oL+hOaG/9WVdHVtRcy54ctmo1aDMJ+yaCAn
	 boIMBSMcKTh21ansGtuZAf7qQectbQDAbO2D+TubT21mOZQkNfjn6p6/DKz2kYs5Msg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IE9bqZeE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD37F606A31D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 08:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IE9bqZeE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DC6B1F00A15;
	Tue,  8 Dec 2026 08:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719595;
	bh=oaqz0CNuA978niJJFKFkqabLlF6gEGhYsAN65wB9wn8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IE9bqZeEKZ1amcCF/S6XDzmPCjYx1LnXZRfY/stFt46R8K7FKvNrAeVjShdHuuDF7
	 PKKXJxaBj7dN1yRdpCcS6Xf9k0tI0Ri8mZzlCu8lyrQFNwUXmKyRCdkSA1a/PLGeYh
	 aNdJ/xIqf46+laVQcB+TdKtmvqieEZvhzdd9WkMHpWWfLf/oiw6Nr3yen7LAI9qBE1
	 2dPTdl7RGfXaRKHXUUMT7gSH0+/Fa1MPm2Zh4smWDP57y36yckugmZq0Q45dr0yd71
	 LP+DHqtFzYLrKbcuYgVjC1LqxIgq4SrGZBlzlSJIQbnA5z0i/git4sw3HcgzDOLe6V
	 JFW9lMeLNJgVw==
Message-ID: <dbf297cd-4316-4115-8518-3956415d3151@kernel.org>
Date: Tue, 8 Dec 2026 09:46:32 +0100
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
Subject: Re: HID: logitech-hidpp: G920 FF init fails with -110 since "move FF
 initialization to .input_configured()"
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Gideon Heinz <gideonheinz02@gmail.com>
Cc: linux-input@vger.kernel.org, jkosina@suse.com, bentiss@kernel.org
References: <CAPb1+K1-pirdLGZ1wTUw26G6pvhg7rGP3QZ172ys5DB7rNCf5w@mail.gmail.com>
 <f37327374f65a93439c6cf0c6287a820@gmail.com>
 <CAPb1+K0aFMox4-FTjODmOSN7iHDXfFGq-2jGfQyXcp+X_rNioA@mail.gmail.com>
 <44267fc27bb527b5ea390ac53553dd7a@gmail.com>
 <CAPb1+K3ca9HdcNxF+sckhL7-Ud11k5E+1vxmzsVK=h4srC3A4A@mail.gmail.com>
 <c0f01b2823565b5ecf0cd86a175650e1@gmail.com>
Content-Language: en-US
From: Jiri Slaby <jirislaby@kernel.org>
Autocrypt: addr=jirislaby@kernel.org; keydata=
 xsFNBE6S54YBEACzzjLwDUbU5elY4GTg/NdotjA0jyyJtYI86wdKraekbNE0bC4zV+ryvH4j
 rrcDwGs6tFVrAHvdHeIdI07s1iIx5R/ndcHwt4fvI8CL5PzPmn5J+h0WERR5rFprRh6axhOk
 rSD5CwQl19fm4AJCS6A9GJtOoiLpWn2/IbogPc71jQVrupZYYx51rAaHZ0D2KYK/uhfc6neJ
 i0WqPlbtIlIrpvWxckucNu6ZwXjFY0f3qIRg3Vqh5QxPkojGsq9tXVFVLEkSVz6FoqCHrUTx
 wr+aw6qqQVgvT/McQtsI0S66uIkQjzPUrgAEtWUv76rM4ekqL9stHyvTGw0Fjsualwb0Gwdx
 ReTZzMgheAyoy/umIOKrSEpWouVoBt5FFSZUyjuDdlPPYyPav+hpI6ggmCTld3u2hyiHji2H
 cDpcLM2LMhlHBipu80s9anNeZhCANDhbC5E+NZmuwgzHBcan8WC7xsPXPaiZSIm7TKaVoOcL
 9tE5aN3jQmIlrT7ZUX52Ff/hSdx/JKDP3YMNtt4B0cH6ejIjtqTd+Ge8sSttsnNM0CQUkXps
 w98jwz+Lxw/bKMr3NSnnFpUZaxwji3BC9vYyxKMAwNelBCHEgS/OAa3EJoTfuYOK6wT6nadm
 YqYjwYbZE5V/SwzMbpWu7Jwlvuwyfo5mh7w5iMfnZE+vHFwp/wARAQABzSFKaXJpIFNsYWJ5
 IDxqaXJpc2xhYnlAa2VybmVsLm9yZz7CwXcEEwEIACEFAlW3RUwCGwMFCwkIBwIGFQgJCgsC
 BBYCAwECHgECF4AACgkQvSWxBAa0cEnVTg//TQpdIAr8Tn0VAeUjdVIH9XCFw+cPSU+zMSCH
 eCZoA/N6gitEcnvHoFVVM7b3hK2HgoFUNbmYC0RdcSc80pOF5gCnACSP9XWHGWzeKCARRcQR
 4s5YD8I4VV5hqXcKo2DFAtIOVbHDW+0okOzcecdasCakUTr7s2fXz97uuoc2gIBB7bmHUGAH
 XQXHvdnCLjDjR+eJN+zrtbqZKYSfj89s/ZHn5Slug6w8qOPT1sVNGG+eWPlc5s7XYhT9z66E
 l5C0rG35JE4PhC+tl7BaE5IwjJlBMHf/cMJxNHAYoQ1hWQCKOfMDQ6bsEr++kGUCbHkrEFwD
 UVA72iLnnnlZCMevwE4hc0zVhseWhPc/KMYObU1sDGqaCesRLkE3tiE7X2cikmj/qH0CoMWe
 gjnwnQ2qVJcaPSzJ4QITvchEQ+tbuVAyvn9H+9MkdT7b7b2OaqYsUP8rn/2k1Td5zknUz7iF
 oJ0Z9wPTl6tDfF8phaMIPISYrhceVOIoL+rWfaikhBulZTIT5ihieY9nQOw6vhOfWkYvv0Dl
 o4GRnb2ybPQpfEs7WtetOsUgiUbfljTgILFw3CsPW8JESOGQc0Pv8ieznIighqPPFz9g+zSu
 Ss/rpcsqag5n9rQp/H3WW5zKUpeYcKGaPDp/vSUovMcjp8USIhzBBrmI7UWAtuedG9prjqfO
 wU0ETpLnhgEQAM+cDWLL+Wvc9cLhA2OXZ/gMmu7NbYKjfth1UyOuBd5emIO+d4RfFM02XFTI
 t4MxwhAryhsKQQcA4iQNldkbyeviYrPKWjLTjRXT5cD2lpWzr+Jx7mX7InV5JOz1Qq+P+nJW
 YIBjUKhI03ux89p58CYil24Zpyn2F5cX7U+inY8lJIBwLPBnc9Z0An/DVnUOD+0wIcYVnZAK
 DiIXODkGqTg3fhZwbbi+KAhtHPFM2fGw2VTUf62IHzV+eBSnamzPOBc1XsJYKRo3FHNeLuS8
 f4wUe7bWb9O66PPFK/RkeqNX6akkFBf9VfrZ1rTEKAyJ2uqf1EI1olYnENk4+00IBa+BavGQ
 8UW9dGW3nbPrfuOV5UUvbnsSQwj67pSdrBQqilr5N/5H9z7VCDQ0dhuJNtvDSlTf2iUFBqgk
 3smln31PUYiVPrMP0V4ja0i9qtO/TB01rTfTyXTRtqz53qO5dGsYiliJO5aUmh8swVpotgK4
 /57h3zGsaXO9PGgnnAdqeKVITaFTLY1ISg+Ptb4KoliiOjrBMmQUSJVtkUXMrCMCeuPDGHo7
 39Xc75lcHlGuM3yEB//htKjyprbLeLf1y4xPyTeeF5zg/0ztRZNKZicgEmxyUNBHHnBKHQxz
 1j+mzH0HjZZtXjGu2KLJ18G07q0fpz2ZPk2D53Ww39VNI/J9ABEBAAHCwV8EGAECAAkFAk6S
 54YCGwwACgkQvSWxBAa0cEk3tRAAgO+DFpbyIa4RlnfpcW17AfnpZi9VR5+zr496n2jH/1ld
 wRO/S+QNSA8qdABqMb9WI4BNaoANgcg0AS429Mq0taaWKkAjkkGAT7mD1Q5PiLr06Y/+Kzdr
 90eUVneqM2TUQQbK+Kh7JwmGVrRGNqQrDk+gRNvKnGwFNeTkTKtJ0P8jYd7P1gZb9Fwj9YLx
 jhn/sVIhNmEBLBoI7PL+9fbILqJPHgAwW35rpnq4f/EYTykbk1sa13Tav6btJ+4QOgbcezWI
 wZ5w/JVfEJW9JXp3BFAVzRQ5nVrrLDAJZ8Y5ioWcm99JtSIIxXxt9FJaGc1Bgsi5K/+dyTKL
 wLMJgiBzbVx8G+fCJJ9YtlNOPWhbKPlrQ8+AY52Aagi9WNhe6XfJdh5g6ptiOILm330mkR4g
 W6nEgZVyIyTq3ekOuruftWL99qpP5zi+eNrMmLRQx9iecDNgFr342R9bTDlb1TLuRb+/tJ98
 f/bIWIr0cqQmqQ33FgRhrG1+Xml6UXyJ2jExmlO8JljuOGeXYh6ZkIEyzqzffzBLXZCujlYQ
 DFXpyMNVJ2ZwPmX2mWEoYuaBU0JN7wM+/zWgOf2zRwhEuD3A2cO2PxoiIfyUEfB9SSmffaK/
 S4xXoB6wvGENZ85Hg37C7WDNdaAt6Xh2uQIly5grkgvWppkNy4ZHxE+jeNsU7tg=
In-Reply-To: <c0f01b2823565b5ecf0cd86a175650e1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09. 11. 26, 7:10, Dmitry Torokhov wrote:
> Hi Gideon,
> 
> On Fri, Nov 06, 2026 at 07:24:03AM +0100, Gideon Heinz wrote:
>> Short version: your patch
>> fixes the 7.3.1 init failure, and the runtime errors I saw afterwards are
>> unrelated to it.
>>
>> To your question: the constant effect did produce force, a slow pull to
>> the left for several seconds, then it stopped.
> [...]
>> So this is your first case (commands queued after the input device was
>> closed), not the init order. Everything while fftest held the device open
>> was answered normally. The init order is inverted as you expected (the
>> ping comes after FF init), but it caused no problem here.
>>
>> I then repeated the same fftest run (play constant, exit) on stock Arch
>> 7.2.11-arch1-1 with the unpatched driver, with usbmon this time (capture
>> attached, wheel is dev 7 on bus 3). The same thing happens.
> [...]
>> So the exit-time behaviour predates
>> 7.3 and isn't caused by your patch. The init order on 7.2.11 is the old
>> one (ping before FF init), so the capture pair also shows the inversion.
>>
>> Tested-by: Gideon Heinz <gideonheinz02@gmail.com>
> 
> Thank you very much for collecting both captures and comparing against
> 7.2.11! That confirms both that querying G920 FF ahead of the protocol
> ping during probe works cleanly on the wheel, and that the exit-time
> errors are the pre-existing race where closing the evdev descriptor
> stops the USB interrupt IN URB while the async FF workqueue is still
> draining stop/erase commands (with each command retrying 3 x 5 seconds
> while nobody is listening for replies).
> 
> While looking through hid-logitech-hidpp I ran into a handful of other
> bugs and lifetime issues around G920 force feedback and device teardown,
> so I am about to send out an 18-patch series with you on the To: list.
> It starts with fixes marked for 7.3 and stable (including the minimal
> init fix carrying your Tested-by, draining the FF workqueue before
> closing the HID transport on normal input close, switching FF work item
> allocation to GFP_ATOMIC, and fixing an off-by-one on hardware slot 64),
> followed by the probe-time G920 FF initialization rework,
> disconnect/unbind teardown fixes, and general driver cleanups.
> 
> Not everything is fixed in this first batch yet - normal fftest exit
> should drain cleanly now before the IN URB is stopped, but stalls on
> close or teardown can still happen when device I/O is already inactive
> (for instance on driver unbind with loaded effects, or writing the range
> sysfs attribute while the input device is closed) because the 3 x 5s
> retry loop on timeouts and synchronous FF upload/erase handling still
> need follow-up work.
> 
> When you have a chance, could you please give the series a spin on your
> G920, and if anything misbehaves or regresses, ideally bisect within the
> series to pinpoint which patch broke it?

Hi,

we have an openSUSE bug report against 7.3 about this too [1]. Has this 
been fixed in the meantime?

It was reported against CachyOS too [2]. And they have a fix locally, 
apparently [3].

Any ideas?

[1] https://bugzilla.suse.com/show_bug.cgi?id=1292341
[2] https://github.com/CachyOS/linux-cachyos/issues/1105
[3] 
https://github.com/Seafoam-Labs/linux/commit/544315e401727364f7ce3ba771a36f7dc24ba6c4

thanks,
-- 
js
suse labs

