Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570658;
	b=WhIxOjj+ASWA4w8wlT5nUugFMg+PyM38UpzLXi5xSjz7aEUhxmeEaWpCTt+464kRavlQ
	 cLRaHthpxKHKEmU1fIbfv6TYe2UXRT1osGz6Dkh0ki65lIknEm5QLxPaDw+FuusTuhwhD
	 BnrR94pqIir6Na11wt2H0Qklukbeyf+WJoy/ZSLqpr/ndViqLyIvZRIR1xDFgrwu9EJss
	 suouzGjSCqGBCrwpXBJtyYsOdAJpOwY1K0ExoqTFaiFQJtbQj1Yuc9IS/NH2uBZ2aSmdZ
	 Ml0FckKLKc11GkZvM4ojWkpKF0pTHEGse2rhYjNs+WGIURVIcgpVvHrtxcHMGQXF8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570658;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=7bhbjIlGFZev0SGQuRzMC8pB5rlp8EMZdCqjYmmAkWE=;
	b=eXYYWddRPZMBc6nAL3fhj/hp0X+K8JAjoL8ug+ma8CcGAGhu5H+gsSWQuGemNt/ffNcf
	 y4tFExSkcSCC6Mu+AynJ1j6mEOUGfx1/RzJOuYseNxoKcRIuAF21ifJKurtb6TvCipXk3
	 zaBKkgfaJk5b0BVyjTr+7XzYl/ezY0MBHtVgT6cnT00+KFYnrVT0ojsJEQwc5T2pk0M4Z
	 xFxHJmlsWDEUVwBTXqHt46DUSczIN6izgVkw+Uu+IDVyOZUiN8oDF6nP2C50qeNsXwAZw
	 wdsmhTRwufiWw2L9/2d3oFsJRGlX0FgU75A4MmTZT9Odan+PAK73lTw5WzJfu0UhXaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OB33MAUi;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F9A606A322
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 15:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F9A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OB33MAUi
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id a5lLx02ya4vCDaE5yxy3Oh; Sun, 06 Dec 2026 15:24:11 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id aE5yx1uRCI1BWaE5yxC0xs; Sun, 06 Dec 2026 15:24:10 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b157e1a
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=4TBjeb_2VdthRTu_oAYA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=7bhbjIlGFZev0SGQuRzMC8pB5rlp8EMZdCqjYmmAkWE=; b=OB33MAUi+SmQ
	AkUgO6CcY1QfozLT17cl0jgaqDkoixCdH6syy3IAInBc7Q7o3plKsmK5OFJ3zoxUSyReixLxjE1Sj
	V0PsTWv5c7c5roMGPOTE95g+OwGm6bHI0Dwes1hkcu7ejs+xxH60N3IZzsCRLaOXHgBeEuAeRfQtk
	SuhcySK5YYXs0SWiVfY20bZbM1NaOPRM6j8q8rrGuWZ9/42qZAvc/Dre/u2y10d3j36jJ4mnCqHOh
	FlFAGSKXcG8qQy9DR6ih+IybhUkpm3WUPba7+0FfpqiT2tvpgleMTHxpNLvUeBsDcJLCxvmpLk6uW
	rfoYMPiPYd1KZ3It3M3nfA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52052)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaE5x-00000002EMF-3Ue7;
	Sun, 06 Dec 2026 20:54:09 +0530
Message-ID: <4d49da6e-4d94-4765-8da1-5ea8f38aaa7f@roeck-us.net>
Date: Sun, 6 Dec 2026 07:24:08 -0800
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
Subject: Re: [PATCH] hwmon: Add Razer PWM PC Fan Controller driver
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: dmitry.torokhov@gmail.com, linux-hwmon@vger.kernel.org,
 linux-input@vger.kernel.org, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev
References: <127ffc49-8561-4ec5-849d-aacf330f6318@roeck-us.net>
 <SN1PR12MB25285F20EAB355A45871DD4DA5482@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <SN1PR12MB25285F20EAB355A45871DD4DA5482@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaE5x-00000002EMF-3Ue7
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:52052
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNh+hEQmHpPwZLQhinXxFXEBtYkqvlSBYbSfrI17KFeBOdNcHQoHmxGHJBtQa87GHB91cfa6aJHV18x8LkkoE1TJB+Tp3ufkyGul+qYJJAG3gFzeEKNm
 pXFqcJY64NFdBhKtBCO70KGLWC9E3Zor7KWyZlf2qc0DWda3LpjY6rUcAYNZSN96l37bjOvkOpiqKI6jfL/zS4T1tmVQ5KUdkIhgxJUmm4EOKNOphAYjw44b

On 12/6/26 06:46, Victor Chernyakin wrote:
>>>>>>> +static int razer_pwm_send_report(struct razer_pwm_dev *d)
>>>>>>> +{
>>>>>>> +	unsigned long timeout;
>>>>>>> +	int ret;
>>>>>>> +
>>>>>>> +	++d->current_sequence_number;
>>>>>>> +	d->current_sequence_number %= 31; /* Synapse also wraps around after 31. */
>>>>>>> +
>>>>>>> +	d->report.sequence_number = d->current_sequence_number;
>>>>>>
>>>>>> [Severity: Low]
>>>>>> Is there an off-by-one in the sequence number wrap-around?
>>>>>>
>>>>>> Using %= 31 wraps 31 to 0, so sequence number 31 is never emitted and the
>>>>>> counter wraps after 30 instead of after 31 as the comment states.  When
>>>>>> d->current_sequence_number wraps to 0 on every 31st transfer, an all-zero
>>>>>> response would also pass both the checksum and sequence_number checks and
>>>>>> return -EIO immediately instead of retrying.
>>>>>
>>>>> I messed up the comment, the code does match Synapse though.
>>>>>
>>>>
>>>> That seems unusual. It makes the sequence number space 0..30.
>>>> It _might_ make sense if the sequence number space is 1..31 (with 0 being
>>>> invalid), but that does not seem to be the case here.
>>>>
>>>> Sashiko's concern is specifically the use of sequence number 0,
>>>> with could result in accepting an all-zero response. Is it possible that
>>>> the intent is to use 1..31 for sequence numbers ?
>>>
>>> It *is* weird, but Synapse really does seem to use 0..30.
>>> I've looked through my packet captures again to make sure I'm not
>>> missing anything, and yes, the highest sequence number is 0x1E (30),
>>> after which the next packet's sequence number is 0.
>>>
>>> Re: accepting an all-zero packet: yes, I can see how that could
>>> happen. But is an all-zero packet a particularly likely failure mode
>>> that we need to guard against? We don't validate the reply packet
>>> too rigorously anyway (e.g. we don't check that the .command or
>>> .payload_length fields match what we sent). If you think this is indeed
>>> worth guarding against though, I'm happy to add that, it's only a couple
>>> extra lines.
>>
>> Did you try to use 1..31 and/or 0..31 for sequence numbers instead ?
>>
>> My personal preference would be to either use 1..31 or to use 0..31
>> and have an extra check to ensure that packets with 0 sequence number
>> are correct. I am not convinced that the Synapse code is correct.
> 
> I tried using 0..31 just now and it works, the firmware doesn't seem picky.
> I could imagine that the reason Synapse uses 0..30 is because, somewhere in
> its source code, someone wrote "i %= 0x1F" when they really
> meant "i &= 0x1F", but since both work, no one noticed.

That is what I suspected.

> 
> Also, sorry, I think I got confused about the all-zero packet. It's not
> that the current code would *accept* an all-zero packet; it would
> recognize that it's invalid, because 0x00 isn't a valid RAZER_PWM_STATUS_*.
> The question is about how it responds: currently, it fails with -EIO, but
> Sashiko is suggesting trying to read another packet instead. I think
> the current -EIO response is good as is. If we get an all-zero packet,
> something is really wrong, and bailing out immediately seems correct.
> 
> So, given that, I'll switch to 0..31 for v2, but with no extra check.
> Does that seem correct to you?

Yes.

Thanks,
Guenter

