Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798081233;
	b=nGof9p0EcbnNVKH6H058RVpYTcMrQwqA75DwdcD8OgYAYwvsUP67lDJSQtO84MXA0kUf
	 x1bR0B+4u/CfIO5x+sPX+0XZTgAKz6onYyNM5mhJobtuVs4x9HHUthM798lJL16XOKDFD
	 sEIDkrwE7zyptCo6X/odWYqapEZpnbiet4Kn5ZQMwnEyLlrd13vHE2hHiktsS8ljwrZL3
	 Im4/RhQkyyzAuHU74eRN8OPtjaszj5Q0x4lkXQmVd+H88AfmITXsoyesWAkz6kN7X7Ab1
	 gO71O0BE19oW1smPjuAFHlSbHbv/Z5zomntkhCPVYnTN/TqheWYlhBHbR0+U7I58TMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081233;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=wdalJQrTzpjXM6bFuqMZhU3r5Jf6CqdElTJwb4AG5+w=;
	b=hzR4PQ/Schbyy7WDxD572r00m5hbw9WjZ3LD5YmP2i96QTKmf5Th3Xj570TA1XKMGoEc
	 JtNAypdVPp4XEVIM23icgcsQfcM1xSNKV1bnLFSDwafpEXyPhEInRlLoVJT4OvX7w8AnE
	 5BM4/ykCiEYEre8X/0k7x0V428LzxXjep0dSon47BO/YAkLnPI4i2hzk/CbIfQZrbxIIe
	 lh4XOiixQCgvGxip2yVCPKxDc757ylG7Kukh4D9V4F5cqknSDxguNqiVECtWsJXzEYJ8D
	 PUQn3OgVjF8saZTyDGM6WMU4DN6VO1jYtUabM3r0FzGwdlb8WVsVAJq0x3sZnlFCoOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=Qr3ceGaO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
Received: from sender6-pp-g120.zoho.com (sender6-pp-g120.zoho.com [165.173.180.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC28606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 03:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=Qr3ceGaO
ARC-Seal: i=1; a=rsa-sha256; t=1798081230; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Cb8vXpFVzYYsjiVm13GXE8waEdrJczzkoJAAc/0brBU3gnnlZyhv1PNt/THGa/RPoSNq7tHcDCUrGNzePHteUZJ9Dd2A7JMU1EfYCUsUIGviXhrVI8I3+/qJTdD9c+IAuytd2ywAZGBUKC+i9dOfXqgklgu1jX6/HWO8ZdRACus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798081230; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=wdalJQrTzpjXM6bFuqMZhU3r5Jf6CqdElTJwb4AG5+w=; 
	b=H+KkSlRljNGvSbd380gVujO50exCL9/8c1XyfgOG4xmjB5Fqk0HQv687vj0TCvc2PUm8VHlF/m9z+GSAsRx7IHgqm4uADQPmDcsk/MnQrGRRplJhuzVkNy+wkIq4GW42XAnPSVV31NA5bi9VM2RVNXGzZZW6SB0uyrHpfdEXiX0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=Qr3ceGaOPEYwo9ey7cO7MGGyqxnIjsd/tJvLhLqhZVKcCgTiRZTF2e4RUxoI01SdcZiLjqcj0NzIKKE5bGjRHG2rCBkm+dtdjVWiJclWPOY7qq+nYM8EsN4bdDcWJL6xui9l4oqoMCakpGLPINtRL+LCyQjHOEVSB11jlB/W9Y4=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=wdalJQrTzpjXM6bFuqMZhU3r5Jf6CqdElTJwb4AG5+w=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798081228069835.3557787618215;
	Wed, 23 Dec 2026 19:00:28 -0800 (PST)
Message-ID: <3e112dfc-b672-4176-ae98-ba64446decfa@bmak.me>
Date: Wed, 23 Dec 2026 19:00:27 -0800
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
Subject: Re: [PATCH 4/4] HID: hp: Add support for HyperX Cloud Alpha Wireless
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261224005825.1716517-1-brian@bmak.me>
 <20261224005825.1716517-5-brian@bmak.me> <sashiko-outbox-286695@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-286695@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/23/26 5:19 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] HID: hp: direct pointer cast of sysfs new_id driver_data in
>    hp_probe()
> - [Medium] HID: hp: poll_work disable count leaks after failed
>    hid_post_reset()
> --
> 
> commit 4a232f42dec5f8a90be16f77f06298b56019923e
> Author: Brian Mak <brian@bmak.me>
> 
> HID: hp: Add support for HyperX Cloud Alpha Wireless
> 
> This commit adds support for the HyperX Cloud Alpha Wireless headset to
> hid-hp, including conditional polling while connected and disabling
> poll_work across suspend and resume.
> 
>> diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
>> index 524d8b5034845..1a2fe560e296a 100644
>> --- a/drivers/hid/hid-hp.c
>> +++ b/drivers/hid/hid-hp.c
> 
> [ ... ]
> 
>> @@ -448,7 +481,8 @@ static int hp_suspend(struct hid_device *hdev, pm_message_t message)
>>   	if (!drvdata)
>>   		return 0;
>>   
>> -	cancel_delayed_work_sync(&drvdata->poll_work);
>> +	/* Reports can still arrive, and a new connection would queue it again */
>> +	disable_delayed_work_sync(&drvdata->poll_work);
>>   
>>   	return 0;
>>   }
>> @@ -460,6 +494,7 @@ static int hp_resume(struct hid_device *hdev)
>>   	if (!drvdata)
>>   		return 0;
>>   
>> +	enable_delayed_work(&drvdata->poll_work);
>>   	schedule_delayed_work(&drvdata->poll_work, 0);
>>   
>>   	return 0;
> 
> [Severity: Medium]
> Can poll_work's disable count leak if a USB reset-resume fails?
> 
> In drivers/hid/usbhid/hid-core.c, hid_reset_resume() skips hp_resume() when
> hid_post_reset() fails (for example on a transient USB transfer error).
> usb_resume_interface() logs the error without unbinding the driver, leaving
> poll_work disabled with depth 1.
> 
> Later suspend/resume cycles then move the depth between 2 and 1, so it
> never returns to 0.  Battery and connection polling remain permanently
> disabled until the dongle is unplugged or rebound.

Will fix in v2.

>> @@ -468,6 +503,8 @@ static int hp_resume(struct hid_device *hdev)
>>   static const struct hid_device_id hp_devices[] = {
>>   	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS),
>>   	  .driver_data = (kernel_ulong_t)&cloud_iii_info },
>> +	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_ALPHA_WIRELESS),
>> +	  .driver_data = (kernel_ulong_t)&cloud_alpha_info },
>>   	{}
>>   };
> 
> [Severity: High]
> Does storing a raw pointer in driver_data allow arbitrary pointer
> dereference via sysfs new_id?
> 
> new_id_store() in drivers/hid/hid-core.c accepts an arbitrary unsigned long
> driver_data from /sys/bus/hid/drivers/hp/new_id and passes it straight to
> hp_probe(), which casts any non-zero value directly to a
> struct hp_headset_info pointer.
> 
> Writing a small integer such as 1 to new_id causes an immediate kernel oops
> when hp_headset_poll_work() dereferences drvdata->info.  Pointing
> driver_data at readable kernel memory with header_len >= report_size can
> also overflow the buffer allocated in hp_headset_send_command().
> 
> Storing a bounds-checked enum index in driver_data instead of a raw pointer
> would avoid the invalid dereference and make new_id safe to use.

Will fix inn v2.

Thanks,
Brian
