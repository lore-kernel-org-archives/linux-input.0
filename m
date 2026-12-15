Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304302;
	b=UlGrriiApaK7AEyLylGU5qqBZEMgzdvr+nL0FiLmakCucUqH9cdfxzTMxw81NW3yEtUO
	 J/NeK2JKmVB3aMvN7pQqzKBkAtwrMt0JsFo710a9931jDzghSkvblWC2Ie9lCUUpJlWWl
	 j2kwcwMqzuFRlET2B9xbGiyp4TpJCqWiO7NIyCHV7JLg6IB9ArauhBYP68B/3stV/uivK
	 pvjL6HZQJErlWRBAM+QrX757TLR+LRuqidIotrKOwpJwdS9/iicLLt7Ds2P2u1fMAc6Oj
	 UeM1VITWj76qsRKfRHcnK1vG+LZ/1bjeZmxqwS2vOwp1I4Fzu7qt4mVBmX5QbT41gFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304302;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JOoH10xMapv2RChwSNGV4n0wpCIfCNlHICKS01LELio=;
	b=ZiWZuqc3PsGJ2ZDvAsqHcrQqXVk7rGcvPH+XrCert+KxfWsrtIhZJjd32F504PpuZ0ua
	 WVbx6NdQz8zywcAl7MuynRHRXjyBamW9ipOYK9dTnEOQU1AORlfiCMWekYnOfgPA6mZyi
	 bHptUT9H0PH0DHz9vJY9q+qmI8g9qtrhyZ6eUi7yeBPJobUWWR0i4lmUnfseDG0M2nqaf
	 JwoxAYOnh/UCBSSwjQHTJBsiPQ/9nZDsul7l1DZzID6XKwHPJw67vg2HIxEi6pPraruzR
	 qmMM1TIyk/KWstSnQbpBzsB5U4D0QjhWvf5jIbg9AURNfHW5vnsfbXJ2lWWN5oLNEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kasbju9j;
	arc=none smtp.remote-ip=95.215.58.189
Received: from mta1.migadu.com (out-189.mta1.migadu.com [95.215.58.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107EE606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kasbju9j
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SOOqF/dOcHmah1/7rfjAA6bAXOyMrt7xMsSWjSTe74Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797304299; v=1; x=1797909099;
 b=Kasbju9jVfqknU8cGqdHwGujJ5vF+H/f2v91HTtYH/hm0PU9FUObjb65b0VPFufWPRLguFpu
 GVaVXr46rQRKMB6q2fLcIg9FOqbcTEzzw0ekuhEkEEsNIWYsuOm1s8ZkgsfC+gFpWcbg3wSMEP7
 T08nEH9oEqAcCqoJwNRT/TOI=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 110016b36a2fd03b;
	Tue, 15 Dec 2026 03:11:39 +0000
X-Mizu-Trace-ID: 110016b36a2fd03b
X-Migadu-Flow: FLOW_OUT
Message-ID: <dd179b65-872d-43fa-9011-bb05427cb3d5@linux.dev>
Date: Tue, 15 Dec 2026 04:11:34 +0100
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
Subject: Re: [PATCH v19 01/20] HID: asus: size feature reports from the HID
 report descriptor
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-2-denis.benato@linux.dev>
 <sashiko-outbox-269902@kernel.org>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <sashiko-outbox-269902@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/15/26 04:08, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] HID: asus: report type mismatch in asus_has_report_id() and
>   asus_report_len()
> - [Low] HID: asus: redundant kzalloc() and dead min_t() clamp in
>   asus_kbd_init()
> --
>
> commit 06b825670c4b47d940bb2d55975d1567c02f38f6
> Author: Denis Benato <denis.benato@linux.dev>
>
> HID: asus: size feature reports from the HID report descriptor
>
> This commit introduces asus_report_len() and asus_kbd_get_report() to size
> feature report transfers from the HID report descriptor instead of hardcoded
> lengths, and updates asus_kbd_set_report() to zero-pad short payloads to the
> declared report size.
>
>> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
>> index e41874df54003..c5faffbccf0be 100644
>> --- a/drivers/hid/hid-asus.c
>> +++ b/drivers/hid/hid-asus.c
> [ ... ]
>
>> +static size_t asus_report_len(struct hid_device *hdev, u8 report_id)
>> +{
>> +	struct hid_report *report;
>> +
>> +	report = asus_find_report(hdev, HID_FEATURE_REPORT, report_id);
>> +
>> +	return report ? hid_report_len(report) : 0;
>> +}
>> +
>>  static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t buf_size)
>>  {
>> +	size_t hw_len;
>>  	int ret;
>> -	struct hid_report *report;
>> +
>> +	if (!buf || !buf_size)
>> +		return -EINVAL;
>> +
>> +	hw_len = asus_report_len(hdev, buf[0]);
>> +
>> +	/* The payload (including the report ID) must fit the device report. */
>> +	if (!hw_len || buf_size > hw_len)
>> +		return -EINVAL;
> [Severity: Medium]
> Can this cause a regression on devices that declare report 0x5a, 0x5d, or
> 0x5e only as an Input or Output report rather than a Feature report?


To my knowledge no such device exists.


> Since commit 62fc76876294 ("HID: asus: Do not send feature reports larger
> than declared"), asus_kbd_set_report() fell back to buf_size when no feature
> report existed and capped longer payloads.  Now asus_report_len() returns 0
> for missing feature reports, causing callers to fail immediately with -EINVAL.
>
> Meanwhile asus_has_report_id() still matches Input and Output reports even
> though its callers only gate feature-report paths.  On the ASUS T90CHI dock,
> where report 0x5a is an Input-only item, asus_initialize_reports() now logs
> -EINVAL warnings on every probe and reset_resume.
>
> Similarly, an XG Mobile interface declaring 0x5a without a 0x5e feature
> report now fails asus_probe() via err_stop_hw.

Again, impossible. An only three models of xg mobiles with this protocol
exists and none of them is missing either 0x5a nor 0x5e.

I'm not fixing a problem that doesn't exists.

> Commit "HID: asus: add support for ROG Ally handhelds" later adds a !hw_len
> fallback in the report helpers, but asus_kbd_init(), asus_kbd_get_functions(),
> and mcu_request_version() still return -EINVAL when asus_report_len() is 0
> and asus_xgm_led_set() still checks ret against asus_report_len().
>
> [ ... ]
>
>> @@ -681,19 +768,20 @@ static int asus_kbd_init(struct hid_device *hdev, u8 report_id)
>>  		return ret;
>>  	}
>>  
>> -	u8 *readbuf __free(kfree) = kzalloc(FEATURE_KBD_REPORT_SIZE, GFP_KERNEL);
>> +	u8 *readbuf __free(kfree) = kzalloc(hw_len, GFP_KERNEL);
>>  	if (!readbuf)
>>  		return -ENOMEM;
>>  
>> -	ret = hid_hw_raw_request(hdev, report_id, readbuf,
>> -				 FEATURE_KBD_REPORT_SIZE, HID_FEATURE_REPORT,
>> -				 HID_REQ_GET_REPORT);
>> +	ret = asus_kbd_get_report(hdev, report_id, readbuf, hw_len);
>>  	if (ret < 0) {
>>  		hid_warn(hdev, "Asus handshake %02x failed to receive ack: %d\n",
>>  			 report_id, ret);
>> -	} else if (memcmp(readbuf, buf, sizeof(buf)) != 0) {
>> -		hid_warn(hdev, "Asus handshake %02x returned invalid response: %*ph\n",
>> -			 report_id, FEATURE_KBD_REPORT_SIZE, readbuf);
>> +	} else {
>> +		cmp_len = min_t(size_t, sizeof(buf), hw_len);
>> +		if (memcmp(readbuf, buf, cmp_len) != 0) {
>> +			hid_warn(hdev, "Asus handshake %02x returned invalid response: %*ph\n",
>> +				 report_id, (int)cmp_len, readbuf);
>> +		}
>>  	}
> [Severity: Low]
> Does asus_kbd_init() still need to heap-allocate readbuf or clamp cmp_len
> with min_t()?

The need is not strict, but the code looks better this way IMHO.

> asus_kbd_get_report() already allocates its own hw_len-byte DMA bounce
> buffer and copies min(buf_size, hw_len) bytes into the caller buffer, while
> asus_kbd_init() only inspects sizeof(buf) (16) bytes.  Using a stack buffer
> u8 readbuf[sizeof(buf)] avoids the extra kzalloc() and -ENOMEM path.
>
> Also, asus_kbd_set_report() already rejects buf_size > hw_len with -EINVAL,
> so hw_len >= sizeof(buf) is guaranteed here and cmp_len is always sizeof(buf).
>
