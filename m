Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074722;
	b=KxxJMxmFX2ngEsJ8z9xjZ4tz7olfIRzSHO0txBs8dekwqCSostfXuMDjA24U0SGDo3vE
	 Xy9ztvOfMo2UJbFrbAyYyh6EOBhkPV0iBXZJpfK2BGoKqwDiCccWIPCGd3/DGeAU1STUp
	 BEOGaZZcqYsLkCLenZoJc6PhEjc+GW/CG96BIZfjKAs5qiOZZOyVp6fjck+V65ZwVuOMG
	 E3PcgQZ7kuTAcC8v+Cgo1Wj20c0UV73gNT1zf9gZtl66q9WV/DNsfYpk45j0bW1oDmaBn
	 OvKIR8r95NMNme0aDMqF6hLp+b+4/ZihmOxzm/5xaA0sVZxwNSt0THqVbznR0SVE5ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074722;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=vHYFGcVH0yGJuL/+LTUNw0EwmcUmSy/OzsXnAIU2ANQ=;
	b=VY/bVMirSjZx9lvVlM3EQDH0NDnGBP4tnfPUfvc+QlkLFv3mwD3AINbTRUNL7see5RU/
	 atlVErEsiegXmg+zyguoP72DNWyFkUyYpKlhW7iVqrbX3z3zEKtAcbPoDugqJuyG6BQ+S
	 xwT+TSzmmvQCQgzh19hCGNjkBI6u80Z2o5NWgFGUL7Zln0jmGcUijC56LP12dee5sEx1T
	 f6GQzzMSlklh/d99THh9N6h4rqHDyMV0fKZJrvqPdmXihibkXIRSyOf9vlvsuX/+ynL/n
	 LgFFWaL6y+U0iHkWQGPXBq3kw8/199bkWVVK94GGKRuh7XHoovYCBY8OkkL5+Ev//fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=VEqc+90X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF86B606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 01:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF86B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=VEqc+90X
ARC-Seal: i=1; a=rsa-sha256; t=1798074717; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=a8bb5WY8bTnsp8uCROSF1MjOwryuexZQ5LRVgiBHriTNYJXErn682YkxS6g6ODq222Bcs2MXFqsRXdqOi2tnBSiwUyofD13IIGn+Dou6WS3mSAdFqv0Bp73lfeypU0MsN5j/cmc/79EXOaIUQAK9kIbLv6X9AyA/gLvFgusWKSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798074717; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vHYFGcVH0yGJuL/+LTUNw0EwmcUmSy/OzsXnAIU2ANQ=; 
	b=i0skHPNsFO8c8oE9p2i9NSufXLEtX+9Bwp5VjsfrAy4gpiXIilyQNxxfrDXb+6JkDwOWeoZltqJoS7b2gA51jGA0vAveI+2TX/Z+z/FTWWkgmg2xcoo08feRN1AkEVyQQwLKD8ZXnxx8IBt0R5926D5LLPKZf5Zt4JiOgceXP4c=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=VEqc+90X64TPz2gKRNJ5NPd8iXMwQVxfUqj1Luibp/WgvBqs0e9y2Vzi8gixBKE8Hw2xT297Di+OFmRdNIjoZu0573Hpk8Lbq4DWB21a/a0VthA+S7ip4cr8CR6wikKbp7BgacREaU3xSqrhKvfdulnUC3z7WqzD1/yunhhRoeM=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=vHYFGcVH0yGJuL/+LTUNw0EwmcUmSy/OzsXnAIU2ANQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798074716283664.1017603976823;
	Wed, 23 Dec 2026 17:11:56 -0800 (PST)
Message-ID: <e835f30c-8ba1-416b-9b1e-b26df12afba3@bmak.me>
Date: Wed, 23 Dec 2026 17:11:55 -0800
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
Subject: Re: [PATCH 2/4] HID: hp: Register the battery once its level is known
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261224005825.1716517-1-brian@bmak.me>
 <20261224005825.1716517-3-brian@bmak.me> <sashiko-outbox-286683@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-286683@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/23/26 5:07 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] HID: hp: missing Fixes trailer for commit 7a7618c8427e
> --
> 
> commit a2a7574ed27db2df7572831456e972c983152611
> Author: Brian Mak <brian@bmak.me>
> 
>> HID: hp: Register the battery once its level is known
>>
>> The battery is registered when the headset connects, but its level is
>> only known once the headset reports it. Until then, reading the capacity
>> returns -ENODATA.
>>
>> UPower checks the capacity of a peripheral when it is added. If it
>> cannot be read, UPower ignores the device until it is removed, even if
>> the level becomes known later. The HyperX Cloud Alpha Wireless, support
>> for which is added in a later patch, takes about 0.2 seconds to report
>> its level, so it would never show up in UPower.
>>
>> Register the battery when the first level is reported after the headset
>> connects. This also applies to the Cloud III Wireless, whose battery now
>> appears with its first valid level instead of as soon as it connects.
>>
>> Signed-off-by: Brian Mak <brian@bmak.me>
> 
> [Severity: Low]
> This fixes the -ENODATA registration window introduced when
> hp_headset_battery_get_property() was changed to return -ENODATA until
> the first battery report arrives.  Should this include:
> 
>    Fixes: 7a7618c8427e ("HID: hp: Do not report a battery level before the headset sends one")

If that commit goes in without folding this change in, this commit will 
need a Fixes: tag. However, that commit hasn't been taken into master 
yet. Therefore, there is no SHA I can use. If that commit gets taken 
into master without my change, then I will add the Fixes tag at that time.

Thanks,
Brian
