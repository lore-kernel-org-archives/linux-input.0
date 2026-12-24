Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098509;
	b=ngv45banQVhLISATOnRgtQeF9RtzceGvdEAbwWHQ89ciMfudvNtfw5GfObVnb5pNGFDt
	 G72ilYWJmgnplDGh6m7EMp3fO9Kd7WEf8yyMVvm4XNAXR/MFTZ9KaljklTSvjza6CHUOQ
	 S7nJ4UyBPS6ruEfckmkfB1HCZ4vokaV3zDUQhb0YY812Z6SznS8KWDFgWdZdsx2ysUPtm
	 09vG3kZ4P/LS57ICPtJy7X+OzWzs8TxyYEqa0v5fQM8Q6+hOeG4TobzBA9sHk0C4lHU/A
	 JeU0OMAmiBhnTrT6yE+BYx0VqwJa8hG3Q9Uo6Jxol5DGA2ym6bzJZc+lmVHQpShsKuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098509;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=zFUqJbAX1uutoZhnHAz4jvmKRnihEYDEBfUhCWK5Sag=;
	b=Brg5vzQReWj+uZjZBYhe2pM8HCc0VjWIRPfliM49fzB1GZ2++L66p8ell9rnLMe4/tDM
	 xU2V6m6Zc/bSK0IXGi9IU42CtCbmVmoy28HHm33pVeiF0KPs3aclh0Hf6iNx3qQD3Om0c
	 ZiaCbejAnfkh9gyy+2n62B0Y4MAeB8NYPgWOAfsF9rmAmHXIV9Af6eqNF7Lr247RD/3eE
	 Qt9N761QEPv4ok5bEZMFnWDD33/7vjwlUii2DWF0Vq4UpDXGps31mBQVVhrJLhAuYNg4T
	 U0sEjmlhDB/EnDb5/stMmtI2nwSoeaG6Hq/m9H8UMjPgdS41ENYUJfHN6T8MWWdtxAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=QgJFdNfp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
Received: from sender6-pp-f119.zoho.com (sender6-pp-f119.zoho.com [165.173.180.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17FA606A31A;
	Thu, 24 Dec 2026 07:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=QgJFdNfp
ARC-Seal: i=1; a=rsa-sha256; t=1798098505; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=F1H3zPUgxakEpB12Wm2v+ftO+zg1f2x6JJL/BvV1CG0irQBXwDNp9hQtoop3oQwtTEGF2ocVEo7xp+9ptUmo1TH0W4HBx/xzPpSb84SK29AyjG4iLwLM2hqexvkaeb4SiWaR6+eBy/D5xnkiipL4rxpFmd3i2yISVOxv2uwU1Ys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798098505; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=zFUqJbAX1uutoZhnHAz4jvmKRnihEYDEBfUhCWK5Sag=; 
	b=ksVxudn69CsC4rXTDt5JjufSREdHATrcKwdNrixpD9Mx3Jns4xc8u+TZ2Sqk6YZErmqwAmalMS+YxS90eyamoa2ryp5Ffru76AdwH9tGLKCM7k/gK+XTXVoB7STsO69AALzixkjQd/rcyK8ecpRHrSDxZUSoFYlXTIALfN7hOc0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=QgJFdNfpcxJfJBKh6rrKhO0dI89Zm4/AuaXaOHfmQyhzMN6hPvaXNw8tzpXW50NAx4gdKIIk9qgL/+uOUUkNL3hbuthutjt9MKb23FW+iUbyCKbbj4UVDdacqFUvha+gfipgNI3DuIxZiHawrMeyvumq+cw3dJYImXg5+PtIhRU=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=zFUqJbAX1uutoZhnHAz4jvmKRnihEYDEBfUhCWK5Sag=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798098503077274.3793664353227;
	Wed, 23 Dec 2026 23:48:23 -0800 (PST)
Message-ID: <0eddc67e-d248-4d47-a3b2-50e2a85a383a@bmak.me>
Date: Wed, 23 Dec 2026 23:48:22 -0800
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
Subject: Re: [PATCH] HID: core: Keep the device powered while removing a
 driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261224045519.615749-1-brian@bmak.me>
 <sashiko-outbox-286889@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-286889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/23/26 9:12 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] HID: core: recursive rpm_resume() self-deadlock in
>    hid_device_remove()
> - [Medium] HID: core: unprotected teardown in hid_device_remove() on
>    power failure
> --
> 
> commit 68e5fb2c616565282226842ec53c33df56920ca8
> Author: Brian Mak <brian@bmak.me>
> 
> HID: core: Keep the device powered while removing a driver
> 
> This patch wraps hid_device_remove() in hid_hw_power(PM_HINT_FULLON) and
> hid_hw_power(PM_HINT_NORMAL) so that a USB HID device stays resumed while
> its driver is removed.
> 
>> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
>> index 32b3c11a7ce60..d247f06eee3fb 100644
>> --- a/drivers/hid/hid-core.c
>> +++ b/drivers/hid/hid-core.c
>> @@ -2888,6 +2888,15 @@ static void hid_device_remove(struct device *dev)
>>   {
>>   	struct hid_device *hdev = to_hid_device(dev);
>>   	struct hid_driver *hdrv;
>> +	int ret;
>> +
>> +	/*
>> +	 * Keep the device from suspending, since the PM callbacks of the
>> +	 * transport driver can use what is freed below. Do this before taking
>> +	 * the lock, since input reports are dropped while it is held, and
>> +	 * resuming the device can call a driver callback that waits for one.
>> +	 */
>> +	ret = hid_hw_power(hdev, PM_HINT_FULLON);
> 
> [Severity: High]
> Can calling hid_hw_power(hdev, PM_HINT_FULLON) while hdev->driver is still
> bound self-deadlock in rpm_resume() on a runtime-suspended USB device?
> 
> USB interfaces set pm_runtime_no_callbacks(), so resuming a suspended
> interface leaves intf->dev in RPM_SUSPENDED while rpm_resume() resumes the
> parent udev->dev.  If the HID driver's resume callback re-enters
> usb_autopm_get_interface(), rpm_resume(&udev->dev, 0) waits for itself.
> 
> For example, when an idle hid-rmi device (hdev->ll_open_count == 0 after
> rmi_input_configured() calls hid_hw_close()) is unbound or unloaded:
> 
> hid_device_remove()
>    hid_hw_power(hdev, PM_HINT_FULLON)
>      usb_autopm_get_interface(usbhid->intf)
>        rpm_resume(&intf->dev, 0)         /* intf->dev stays RPM_SUSPENDED */
>          rpm_resume(&udev->dev, 0)       /* udev->dev -> RPM_RESUMING */
>            usb_runtime_resume()
>              ...
>                rmi_post_resume()
>                  hid_hw_open(hdev)
>                    usbhid_open()
>                      usb_autopm_get_interface(usbhid->intf)
>                        rpm_resume(&udev->dev, 0)  <-- sleeps forever
> 
> This permanently hangs the unbind or rmmod task in TASK_UNINTERRUPTIBLE
> while holding device_lock(&hdev->dev) and leaves udev->dev stuck in
> RPM_RESUMING, wedging subsequent USB PM operations and system suspend.

Seems this change has expanded existing deadlock conditions in other 
drivers.... I see a similar issue in hid-asus too. Let me scratch up a 
v2 to address these.

> [ ... ]
> 
>> @@ -2908,6 +2917,9 @@ static void hid_device_remove(struct device *dev)
>>   
>>   	if (!hdev->io_started)
>>   		up(&hdev->driver_input_lock);
>> +
>> +	if (ret >= 0)
>> +		hid_hw_power(hdev, PM_HINT_NORMAL);
>>   }
> 
> [Severity: Medium]
> If hid_hw_power(hdev, PM_HINT_FULLON) fails, does proceeding with
> teardown leave hid_device_remove() racing with hid_resume() and
> hid_suspend() again?
> 
> When usb_autopm_get_interface() fails, pm_runtime_resume_and_get() drops
> intf->dev.power.usage_count back to 0.  On a transient resume failure,
> such as usb_port_resume() failing to resume port_dev, rpm_resume() reverts
> udev->dev to RPM_SUSPENDED with runtime_error still 0.
> 
> Another interface on a composite USB device can then resume and suspend
> udev concurrently with teardown:
> 
> CPU0                                    CPU1
> hid_device_remove()
>    hid_hw_power(..., PM_HINT_FULLON) < 0
>    /* usage_count == 0,
>       runtime_error == 0 */
>                                          usb_runtime_resume()
>                                            hid_resume()
>    hid_hw_stop() / hid_close_report()
>    /* frees URBs and reports */
>                                          usb_runtime_suspend()
>                                            hid_suspend()  <-- use-after-free
> 
> This allows hid_resume() and hid_suspend() to access URBs, devres
> allocations, or HID reports freed by hid_device_remove(), causing a
> use-after-free.

This race condition appears to have been here for a while and this 
change doesn't make it worse. I will attempt to fix it in v2 though.

Thanks,
Brian
