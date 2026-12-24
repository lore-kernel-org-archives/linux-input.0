Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798081182;
	b=2jP7CzpiruIf5hm+wgf1V+unQNHRsWAyRK7zVIbfWSINkTNck60Vol+O0X8LkKjIsxcR
	 kqaQ+z89FY5NbbPrtvVq061NShN/lpXajWPwmLwkLxc0CAdzVnKCgshUkMhcD4wmN0oIY
	 5nf+15E+EOWym8+A2+nncxLUaCWpWlmBfLrBsjCO6NvNNLymcc/uMhlhWQKFPCPNj2sbF
	 hX3mLf0QLUXCUfajw3baaW7RCJqFgFCNR4w+Z5TmF3APwEPIkxy/aPX+MQly/STTwFxop
	 KoTiuzDRYdNsiNkjY71LpF2XSvwW16vkEJrhR5DZbUx2k6O8nx/CLehB3bM4JRwRLDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081182;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=KQoV4iEsHRvU4QcyNDOJneM8u88PKA4nBuxuJEpOP80=;
	b=tBFY0f7PCEXj/INVndQtLqI0TressA7ht2uVzxtfRNenvlTJJJsGFhLHGBRXUGBu6K+2
	 eFs61/PFKLpvxEuH5gUj4VVrIkJfzcw4LJjreunXNVCNRwGYUdFW00PNr6y6ZsefqCYR3
	 nb3Uve1fCAZfqyHFKLCZNapBZNmOriLLWuGslaOLui0fXdmnSTTfjR9nfZaxS2YBOm49c
	 mOLMj9tVGX/lSIwlXMqjDjgZF4z0KmhKTohWr9usNoUKlG9qsZD5s8nArfVIAEgFI07rS
	 nXLGiQlB6VApmxNA7AwMzbesUDuVBgh5PMcvi/1fvfo3o5zwJJEVpBNuMb009taeqRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ge7g9TaP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.56
Received: from sender6-of-o56.zoho.com (sender6-of-o56.zoho.com [165.173.180.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57F0606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 02:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ge7g9TaP
ARC-Seal: i=1; a=rsa-sha256; t=1798081177; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HmtH0puW58fBpYpM5DxAXvv9VWEHZ2yS4WvjSWDP74b5rNHiV14EKCvHimr2Ag9DydyjNc9h0/wu6kttMDREHwXZqQoGqnkqeGSHOPKPfq9M5STdzPRCTrcZw/BvyHlyfYvnUONE61DyzN8Ws9wIAp2SYoJQ5YJxWK65UB275Bg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798081177; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=KQoV4iEsHRvU4QcyNDOJneM8u88PKA4nBuxuJEpOP80=; 
	b=eNocwDQuW6qwVG/PuK9XsytOPSpTHin/WOu7VlaJvYx4J9aTV4cnvsdbl0aQZXsgTHXHOIqjVu0Rm6fc+DsYMEqf6Pxzuh64NenjZabLOHDTadNpHmoZEma1rYi13wEz7YmiFFRBCPrdNeJvv8oL58lMeGXnzlkuT/2f04V3KNU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=ge7g9TaPdhrLqjzMrUPAN0i0WxR7lP7HtIXVH8vimgmH+Ap6Lu7AmqA0I7hk61OlxS997Pn1e9j7UAHEZVfLi1WP6Dchpx20iCy6N6R4d2Atu9WfRJR8OtahaXWVBCeqX6+qB+q8T2n7hJYXIsQSYe+InRpG3O1xDQUSbw6rtI8=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=KQoV4iEsHRvU4QcyNDOJneM8u88PKA4nBuxuJEpOP80=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798081176042202.87625994523535;
	Wed, 23 Dec 2026 18:59:36 -0800 (PST)
Message-ID: <11f8959f-ae26-4fb9-8d80-3a7a0d27919b@bmak.me>
Date: Wed, 23 Dec 2026 18:59:35 -0800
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
Subject: Re: [PATCH 3/4] HID: hp: Describe the Cloud III Wireless protocol in
 a struct
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261224005825.1716517-1-brian@bmak.me>
 <20261224005825.1716517-4-brian@bmak.me> <sashiko-outbox-286681@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-286681@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/23/26 5:07 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] HID: hp: unsafe cast of id->driver_data to pointer in
>    hp_probe()
> --
> 
> commit 84b5c934bee8ad6681e8e9cd3db1f4593ebad4f6
> Author: Brian Mak <brian@bmak.me>
> 
> HID: hp: Describe the Cloud III Wireless protocol in a struct
> 
> This commit moves the HyperX Cloud III Wireless protocol parameters into
> a struct selected via hid_device_id.driver_data so other HyperX headsets
> can reuse the driver, falling back to Cloud III Wireless when driver_data
> is unset.
> 
>> diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
>> index 1551a92bb295e..524d8b5034845 100644
>> --- a/drivers/hid/hid-hp.c
>> +++ b/drivers/hid/hid-hp.c
> 
> [ ... ]
> 
>> @@ -296,6 +321,10 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
>>   	if (!drvdata)
>>   		return -ENOMEM;
>>   	drvdata->hdev = hdev;
>> +	drvdata->info = (const struct hp_headset_info *)id->driver_data;
>> +	/* IDs added through sysfs may carry no driver_data */
>> +	if (!drvdata->info)
>> +		drvdata->info = &cloud_iii_info;
>>   	drvdata->is_connected = false;
>>   	drvdata->is_charging = false;
>>   	drvdata->battery_level = -1;
> 
> [Severity: High]
> Can casting id->driver_data directly to a pointer crash the kernel when
> an ID is added through sysfs new_id?
> 
> Unlike PCI, new_id_store() in drivers/hid/hid-core.c accepts an arbitrary
> fourth hex argument and stores it unvalidated in dynid->id.driver_data.
> 
> Writing a non-zero value to /sys/bus/hid/drivers/hp/new_id bypasses the
> !drvdata->info fallback.  hp_headset_poll_work() then dereferences the
> forged pointer, causing a kernel oops (or a slab out-of-bounds write in
> hp_headset_send_command() if it points to valid kernel memory).
> 
> Storing a model index in driver_data (with 0 for Cloud III Wireless) and
> bounds-checking it in hp_probe() would avoid dereferencing a raw pointer
> from sysfs.

Will fix in v2.

Thanks,
Brian
