Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977085;
	b=Dg4MtSYSftMIb9Oytz/138D0R6QHwsOLpMZTkLE26IUfx+YxX99vCwhUN8XoWkdS3m5I
	 MZ3EmHHuav3kmAgyFnCTSO27g88ssL53Wc4DYu3J1hVLTeu2Nn3b5yOMcrCYCfBRXSGj/
	 UjXYQDKm8EINnUgkC64PTPD2/6UAwUl32HXojw9yeI2zWTDZsT0M0rpGEbrN66Xe6VSjx
	 4FHSfCMp3HM0RUlmgBe1vtBDE7j+xDHRSW4KvurCKD+eqEcgw4UmJTRi39mp47NWuyjbf
	 FyP3xLZB2oO4pIncX9Yz/dDjXHZSOS3KFnAM96zUhLotQJ7Pja0Zb4ZBz6qkUtwVKSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977085;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2hadIc3Mhc4utlM0wD1eS+mcvzZA3hiYEqxwFUFG4G8=;
	b=eeMX3xEqHNpdG3Tc/azwps+k52m8K/MPYyXQp1fRIecpiMf8x7sXj6BjyZSYXltl1FWN
	 tCOw9hGtiPsmGcGTENclbbngu5/XAXCDlMtJNosmulcCN5KncxT4H/H4YE7IdVE2kvKGT
	 dOfgpFYI1HJUFIe4yi99B/IPup4O7xZyx/42cg3pbqSvITSX3+uOUv8yiynMJmbNn5xcu
	 +NWT9ix4KD6guzr7F61bfIxyhIEuJQA8ohb5W09dBlZOt0j9rVKc2gzGS5Lyf67USi+We
	 ZKzk4JuZkjpAg9j7z6HfLol70Hh05C3654OGGznF5ul/m4cjOGK6LstUR2+YDFTKXaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X+6cm3Bf;
	arc=none smtp.remote-ip=91.218.175.100
Received: from mta0.migadu.com (out-100.mta0.migadu.com [91.218.175.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C29606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 08:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X+6cm3Bf
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/uI1eZcGAvjdchE+YfbsNGyXwZRNvZZeDR4xIYrel8E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796977081; v=1; x=1797581881;
 b=X+6cm3Bf7ojpTVT4EPj+vZiPDwbARdWs/v5ctuV7iUKbSVXJEStYJBjYMbZcTGSO6p1u0DlF
 j4hpVJuvaGMg62V9DadrDY/+GNAa7EFDneezyTKg+ss6kL1Z3c2mktBi64cA8TVJpNeOum8jJJ6
 fHCPaa98m/5LO0uLw/Tc+DjU=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5e8587b5271e33de;
	Fri, 11 Dec 2026 08:18:01 +0000
X-Mizu-Trace-ID: 5e8587b5271e33de
X-Migadu-Flow: FLOW_OUT
Message-ID: <212ed6f2-fe7d-4bb8-80ad-ce961ba8d45a@linux.dev>
Date: Fri, 11 Dec 2026 16:17:31 +0800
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
Subject: Re: [PATCH RFC 1/2] Input: introduce MSC_UNICODE character events
To: Qingyan Li <soragoto@soragoto.io>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Dexuan Cui <decui@microsoft.com>,
 Harry Cutts <hcutts@chromium.org>, Peter Hutterer
 <peter.hutterer@who-t.net>, linux-input@vger.kernel.org,
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com
References: <20261211-input-v1-0-f241b15db982@linux.dev>
 <20261211-input-v1-1-f241b15db982@linux.dev>
 <BN8PR14MB34416B72B81F9597093D0F7ED2532@BN8PR14MB3441.namprd14.prod.outlook.com>
Content-Language: en-US
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
In-Reply-To: <BN8PR14MB34416B72B81F9597093D0F7ED2532@BN8PR14MB3441.namprd14.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/11 15:54, Qingyan Li 写道:
>> +  - Each event represents a separate submission, even if the same value
>> +    is reported consecutively. There is no release or autorepeat state.
>> +    Consumers interpret the value without applying a keyboard layout or
>> +    modifier state. The events are delivered only to input handlers,
>> +    not to the device's event callback.
> I've been thinking a bit more about the event semantics.
> 
> Consider two hypothetical input devices:
> 
> 1. A keyboard with over a million keys, each corresponding to a Unicode
> character.
> 
> 2. A stenotype machine producing resolved text, or a virtual machine
> receiving text input from its host.
> 
> Could we reduce the second case to the first by representing each
> character submission as a pair of press and release events?
> 
> This would preserve meaningful key states when the device provides
> them, while still allowing stateless character input to be represented
> using the same interface.
> 
> The reverse transformation, however, would lose information.
> 
> I wonder whether it would make sense to model Unicode input with
> press/release semantics (conceptually like an extended key space,
> without requiring the kernel to maintain a huge key state bitmap)
> rather than as stateless character submissions.

I think you're right. A programmable keyboard with a key mapped to
a Chinese character or a mathematical symbol is a good example.
I'd expect holding that key down to allow autorepeat, and userspace
should be able to handle combinations with modifiers as well.

The HID code already receives both press and release events, so
there's little reason to throw away the latter.

The remaining question is how to deal with SYN_DROPPED without
maintaining a large key state bitmap in the kernel.

thanks,
Cryolitia PukNgae
