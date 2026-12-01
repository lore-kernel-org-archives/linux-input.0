Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158633;
	b=1woSlIj9BRIYMzTA+cDLw7LKONySmTqBY5r/ZlFYQbu4pqVg1xoHXfa7FjvEO+j2lhx5
	 GEjjapEcQZm5Qfkp1HFDgJihQN+O8Z2RFQAK49UV7xfGeDX+jw+rBk9NGLxHZcoBbNA9w
	 VxhJd/v7EqHxkVKdiJKi3P7FDp+N8WmHukYloSuNosTDgenOHA9ZXvQ9lCVzT+l+ZZf5W
	 p27LPEIwDD5SLQhaMzLiW9KdOevfbawVP4SiXYe/394cjEwvtySGQZEoEiItCsqy900Fm
	 U8TlCPD/JizecC3OgRTweOArRHev7Qk11xOxRWSgZaXqA6/cpvch/lPbWwFSJ64STXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yUKSCd6/zHpmHT6NjAOcaTReHNqNohSqPM7Xrp+FnPM=;
	b=NJJNHUVPdKeGohSIMtpgHfNSkI8iHkC5rsQVVwgFKBSq4m1nv2okKR40oSDZM4aJgawI
	 TrXRLXMlULypAFYdervbdgLt2pVJUoucDMiEoqR7CAOBE7vjZOfU6Q90H1WYKBOTjrJwb
	 /mzulgRNEZFjblLHu2+xt3d+bn09xsY34q1+LkRj7L/TCVzRSV1j1SatqmTFvsl9jM/k7
	 OIgbRnjz+ZTFKOFZBX7alYdC8fw7tsHdbaHxGVeCwaV/gFZeglZ2JCrWNMzgw1+TstUvF
	 oQ3h0xI7AXEoVibAP2VnoUiwjQpwaupcVDjyFTlVN2vf/7V+lkNfh25y9ecZM9n6Yxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKeGwYhf;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4C8606A682
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 20:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4C8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKeGwYhf
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae417eb235so105141031fa.3
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 12:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796158631; x=1796763431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUKSCd6/zHpmHT6NjAOcaTReHNqNohSqPM7Xrp+FnPM=;
        b=DKeGwYhfVNGZp/ZF3YwE0dsAyYdJJnLatOl/ddP02sDx9zHW5UjTIuA9XG/yy2I6bh
         qTEnjyzJ4U7XQ2LmuVY1To/nnYaSBTLKNbV6fFgWshMW6O/vgQzd9lzQCfFL52y9RPYD
         7zdQDXh+Ecb9wHfy4bmbURKAmF2e/nDES4XXPHtYOmZ6SHELWqM5YZFBciM215fMBeog
         ANQgE/j5+XmgPRvQloJJysThjzaecUryWefuPOEflKtdHi/61TV06iEOk4VaMDmliy9y
         Xx91GzvRSQG8YQ/DMJOPEc/uh2GODC/mgM3eJjLImjyG6yx+2hH+dRvEpzj2cu4FdbWR
         lUCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158631; x=1796763431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUKSCd6/zHpmHT6NjAOcaTReHNqNohSqPM7Xrp+FnPM=;
        b=2CsZeZFQw/q5etvtQBbwh2PYIfwWJS0/SOEYkUyZYiRzjBKOMFI+QJnQOuD43Unwo4
         cga/mFGOkmJW7pB47NFVkbuVTJ4YIiTclDlikIJRDiZxUlfUFiPYNsKknWho8gCGwirF
         /PEFpPXGFR1Me+AFqvjA7G53j5JVdggqk7RaibZr+DMybg8eWDVj3L/SIjxljClp9nxu
         Ij4hVdjX1CITFGWf+47OvaAiheSTweW+DylyIxO/pcasrhgR2I9T5aE75v6q984Y1Sd7
         9bfGbvSLJqmZm1EV0UVbS6bais3p8oKk2h6PpuXO3NeTc8vs1Wo9793IonFbOhgSO+vZ
         PRMg==
X-Gm-Message-State: APuU4Z9162pAkD44wNvvNWK4LGIREc59O8/ZbTR1whyixi2jE1vxMBqY
	NEvkRZ+V1aQxNI6McpugSjYuF5363+lNkJDyaZSfeFy86v8iQhT3xpKr
X-Gm-Gg: AZFdTZeeKx+OVoNy+goBDZ5cGn+FW/atonUhU38+WSiUMpTEDNKPgxKbZOe2qqUQKCC
	TZhoK0WWtgGGpDbmI9HZpkHWlft0Mu3y9sEHHt2Tou6U+wzkOvumXJmIOaOe0FJNWsMajvwUUjs
	YWlwDN3FU5cNue6uJfiKoeypIaUi7k4D2kknmX6ooWeSF/MeZFSYDf3r9PoZ5L8pwsmmZcE6xtO
	zS4M2hZogjBjTc6XFSAs+3KN5LajK18OIbiYbP73XUBkZTGAW2sonLISbU5mcWmtdfZ+h3/uJSP
	HPqq1bvOoSHI9cPHcbVCajinjjz0/cAf81F0rDLwLPfqQBPa5b2fOYzsGoewESlB/uOKEXgTAcy
	unxqhoeRqoJ3FSlKj5LRROXz8my7h6G4MHn+gHei3GG9nRu0/loOpBsQTp8tL6zyzzVJXeh793q
	dYI/SMtH13Hd3Q4seGD69hCh3Mgl3XII4Na+L9umgXT62cUy3Mo5qJz+hqN+ZfJwn0ToO8OG2w+
	JGCU0FH7weyLwfGRSsvv7psXTvlV0UkOWpwrOIJNvtuk6Eo8pApYlCrYCqDpy5mmiaDnAPhR97f
	0fvJp6/DpMR03T28Ib/rk3rxjL8KJiI6TUiGPXnQN29vuQpnymuh9DjGJEfE590CL94=
X-Received: by 2002:a05:6512:3d29:b0:5c1:47d6:8258 with SMTP id 2adb3069b0e04-5c1bc80120bmr11016925e87.41.1796158630849;
        Tue, 01 Dec 2026 12:57:10 -0800 (PST)
Received: from [192.168.0.79] (0x573d5d96.static.cust.fastspeed.dk. [87.61.93.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c36c124439sm153662e87.33.2026.12.01.12.57.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:57:09 -0800 (PST)
Message-ID: <42627ca9-4df7-482f-87da-f0cd352ae281@gmail.com>
Date: Tue, 1 Dec 2026 21:57:07 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v2] HID: asus: support the Zenbook A14 (UX3407RA) keyboard
 backlight
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261201185118.342672-1-jaytersen@gmail.com>
 <sashiko-outbox-244006@kernel.org>
Content-Language: en-US
From: "Jesper B. Christensen" <jaytersen@gmail.com>
In-Reply-To: <sashiko-outbox-244006@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Please do not merge this, its crap. I'm working on some fixes.

/Jesper

On 12/1/26 8:02 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] HID: asus: always-true QUIRK_KBD_REPORT_SIZE check in
>    asus_kbd_set_report()
> - [High] HID: asus: sleep in atomic context in
>    asus_kbd_set_brightness_cdev()
> - [Medium] HID: asus: unconsumed KEY_KBDILLUMTOGGLE and LED desync in
>    asus_event()
> - [Medium] HID: asus: error fallthrough and LED init order in
>    asus_kbd_register_leds()
> - [Medium] HID: asus: teardown race on kbd_led_cdev in asus_remove() and
>    asus_probe()
> - [Medium] HID: asus: unsynchronized kbd_backlight_brightness updates
>    across LED paths
> --
>
> commit 88e8e96de263e1806c05ad0eaf08fe87ba34473c
> Author: Jesper B. Christensen <jaytersen@gmail.com>
>
> HID: asus: support the Zenbook A14 (UX3407RA) keyboard backlight
>
> This commit adds HID device ID 0B05:0220 for the ASUS Zenbook A14
> (UX3407RA) I2C keyboard, introduces QUIRK_KBD_REPORT_SIZE and
> QUIRK_KBD_OOBE, and registers a direct LED class device for the keyboard
> backlight when asus-wmi is unavailable.
>
>> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
>> index 4f5749c9b2dbb..1e940a495c41c 100644
>> --- a/drivers/hid/hid-asus.c
>> +++ b/drivers/hid/hid-asus.c
> [ ... ]
>
>> @@ -477,6 +482,7 @@ static int asus_event(struct hid_device *hdev, struct hid_field *field,
>>   		case KEY_KBDILLUMDOWN:
>>   			return !asus_hid_event(ASUS_EV_BRTDOWN);
>>   		case KEY_KBDILLUMTOGGLE:
>> +			asus_kbd_illum_toggle(drvdata);
>>   			return !asus_hid_event(ASUS_EV_BRTTOGGLE);
>>   		case KEY_FN_ESC:
>>   			if (drvdata->quirks & QUIRK_HID_FN_LOCK) {
> [Severity: Medium]
> Does KEY_KBDILLUMTOGGLE both toggle the backlight in the kernel and get
> forwarded to userspace when asus-wmi is absent?
>
> When asus-wmi is unavailable, asus_hid_event(ASUS_EV_BRTTOGGLE) returns
> -ENODEV, so !asus_hid_event() returns 0 and hid_process_event() reports
> KEY_KBDILLUMTOGGLE to userspace after asus_kbd_illum_toggle() has already
> advanced the hardware brightness.  In addition, asus_kbd_illum_toggle()
> does not update drvdata->kbd_led_cdev.brightness or notify userspace via
> led_classdev_notify_brightness_hw_changed(), so a userspace power daemon
> handling the key event will toggle sysfs a second time from a stale
> brightness value.
>
>> @@ -585,10 +591,18 @@ static int asus_raw_event(struct hid_device *hdev,
>>   static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t buf_size)
>>   {
>>   	int ret;
>> -	u8 *dmabuf __free(kfree) = kmemdup(buf, buf_size, GFP_KERNEL);
>> +	size_t alloc_size = buf_size;
>> +
>> +	if (QUIRK_KBD_REPORT_SIZE)
>> +		alloc_size = (buf_size > FEATURE_KBD_REPORT_SIZE) ?
>> +			buf_size : FEATURE_KBD_REPORT_SIZE;
>> +
>> +	u8 *dmabuf __free(kfree) = kzalloc(alloc_size, GFP_KERNEL);
>>   	if (!dmabuf)
>>   		return -ENOMEM;
>>   
>> +	memcpy(dmabuf, buf, buf_size);
>> +
>>   	/* The device may be runtime suspended, e.g. for a deferred backlight change */
>>   	ret = hid_hw_power(hdev, PM_HINT_FULLON);
>>   	if (ret < 0)
>> @@ -598,8 +612,8 @@ static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t bu
>>   	 * The report ID should be set from the incoming buffer due to LED and key
>>   	 * interfaces having different pages
>>   	 */
>> -	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, buf_size, HID_FEATURE_REPORT,
>> -				 HID_REQ_SET_REPORT);
>> +	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, alloc_size, HID_FEATURE_REPORT,
>> +				  HID_REQ_SET_REPORT);
>>   	hid_hw_power(hdev, PM_HINT_NORMAL);
>>   	return ret;
>>   }
> [Severity: High]
> Should this test drvdata->quirks & QUIRK_KBD_REPORT_SIZE instead of the
> constant macro QUIRK_KBD_REPORT_SIZE?  Because QUIRK_KBD_REPORT_SIZE is
> BIT(16), the condition is always true, forcing every feature report sent
> through asus_kbd_set_report() on all Asus devices (such as the 6-byte
> asus_kbd_get_functions() and 16-byte asus_kbd_init() reports) to 64 bytes.
>
>> @@ -718,6 +732,38 @@ static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
>>   		hid_err(hdev, "Asus failed to set keyboard backlight: %d\n", ret);
>>   }
>>   
>> +static void asus_kbd_set_brightness_cdev(struct led_classdev *led_cdev,
>> +				    enum led_brightness brightness)
>> +{
>> +	struct asus_drvdata *drvdata = container_of(led_cdev, struct asus_drvdata, kbd_led_cdev);
>> +	u8 level = (u8)brightness;
>> +
>> +	if (level > EC_KBD_MAX_BACKLIGHT)
>> +		level = EC_KBD_MAX_BACKLIGHT;
>> +
>> +	asus_kbd_set_brightness(drvdata->hdev, level);
>> +	drvdata->kbd_backlight_brightness = level;
>> +}
> [Severity: High]
> Can asus_kbd_set_brightness_cdev() sleep in atomic context?
>
> asus_kbd_set_brightness() calls asus_kbd_set_report(), which sleeps in
> kzalloc(..., GFP_KERNEL), hid_hw_power() and hid_hw_raw_request().
> However, asus_kbd_set_brightness_cdev() is wired to the non-sleeping
> led_classdev.brightness_set callback (which the LED core invokes from
> atomic contexts such as the software blink timer and LED triggers) and is
> also called directly from asus_event() -> asus_kbd_illum_toggle(), which
> runs in USB interrupt URB completion context on USB HID keyboards when
> asus-wmi is absent.
>
> Using brightness_set_blocking for kbd_led_cdev (or deferring the update
> through drvdata->worker like asus_kbd_backlight_set()) would avoid
> sleeping in atomic context.
>
>> +
>> +static enum led_brightness asus_kbd_get_brightness_cdev(struct led_classdev *led_cdev)
>> +{
>> +	struct asus_drvdata *drvdata = container_of(led_cdev, struct asus_drvdata, kbd_led_cdev);
>> +
>> +	return (enum led_brightness)drvdata->kbd_backlight_brightness;
>> +}
>> +
>> +static void asus_kbd_illum_toggle(struct asus_drvdata *drvdata)
>> +{
>> +	if (!drvdata->kbd_led_cdev.brightness_set)
>> +		return;
>> +
>> +	u8 current_level = drvdata->kbd_backlight_brightness;
>> +	u8 max_level = EC_KBD_MAX_BACKLIGHT;
>> +	u8 next_level = (current_level + 1) % (max_level + 1);
>> +
>> +	asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev, next_level);
>> +}
> [Severity: Medium]
> Can concurrent calls to asus_kbd_set_brightness_cdev() race on
> drvdata->kbd_backlight_brightness?
>
> CPU0 (sysfs brightness_store)     CPU1 (KEY_KBDILLUMTOGGLE)
> asus_kbd_set_brightness_cdev(2)
>    asus_kbd_set_brightness(2)
>                                    asus_kbd_illum_toggle()
>                                      current_level = 0
>                                      asus_kbd_set_brightness_cdev(1)
>                                        asus_kbd_set_brightness(1)
>                                        drvdata->kbd_backlight_brightness = 1
>    drvdata->kbd_backlight_brightness = 2
>                                      <-- out of sync with hardware
>
> sysfs writes hold led_cdev->led_access, asus_event() holds
> hdev->driver_input_lock, and asus_resume() holds neither.  Because
> drvdata->kbd_backlight_brightness is updated only after the blocking HID
> transfer in asus_kbd_set_brightness(), overlapping updates read stale
> levels and can finish out of order.
>
> [ ... ]
>
>> @@ -1012,10 +1058,28 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
>>   	drvdata->listener.brightness_set = asus_kbd_backlight_set;
>>   	ret = asus_hid_register_listener(&drvdata->listener);
>>   	if (ret < 0) {
>> -		hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret);
>> +		if (ret != -ENODEV) {
>> +			hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret);
>> +		}
>>   		drvdata->listener.brightness_set = NULL;
>>   	}
>>   
>> +	// Non-x86 architectures do not have WMI, just register a led
>> +	// device directly
>> +	if (ret == -ENODEV) {
>> +		drvdata->kbd_led_cdev.name = "asus::kbd_backlight";
>> +		drvdata->kbd_led_cdev.brightness_set = asus_kbd_set_brightness_cdev;
>> +		drvdata->kbd_led_cdev.brightness_get = asus_kbd_get_brightness_cdev;
>> +		drvdata->kbd_led_cdev.max_brightness = EC_KBD_MAX_BACKLIGHT;
>> +		ret = led_classdev_register(&hdev->dev, &drvdata->kbd_led_cdev);
>> +		if (ret < 0) {
>> +			hid_err(hdev, "Unable to register kbd brightness led: %d\n", ret);
>> +			drvdata->kbd_led_cdev.brightness_set = NULL;
>> +		}
>> +
>> +		asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev, 1);
>> +	}
>> +
>>   	return ret;
>>   }
> [Severity: Medium]
> Does this still call asus_kbd_set_brightness_cdev() when
> led_classdev_register() fails?  The error branch logs the failure and
> clears brightness_set, but falls through without returning.
>
> Also, when registration succeeds, led_classdev_register() calls
> led_update_brightness() -> asus_kbd_get_brightness_cdev() while
> drvdata->kbd_backlight_brightness is still 0, so calling
> asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev, 1) afterwards sets
> the hardware and drvdata->kbd_backlight_brightness to 1 while leaving
> drvdata->kbd_led_cdev.brightness at 0.
>
> [ ... ]
>
>> @@ -1676,6 +1746,9 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
>>   	if (drvdata->xgm_led)
>>   		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
>>   
>> +	if (drvdata->kbd_led_cdev.brightness_set)
>> +		led_classdev_unregister(&drvdata->kbd_led_cdev);
>> +
>>   	asus_worker_stop(drvdata->worker);
>>   	hid_hw_stop(hdev);
>>   	return ret;
>> @@ -1691,6 +1764,9 @@ static void asus_remove(struct hid_device *hdev)
>>   	if (drvdata->xgm_led)
>>   		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
>>   
>> +	if (drvdata->kbd_led_cdev.brightness_set)
>> +		led_classdev_unregister(&drvdata->kbd_led_cdev);
>> +
>>   	asus_worker_stop(drvdata->worker);
>>   	hid_hw_stop(hdev);
>>   }
> [Severity: Medium]
> Can an incoming KEY_KBDILLUMTOGGLE event use drvdata->kbd_led_cdev after
> led_classdev_unregister()?
>
> CPU0                              CPU1
> asus_remove()
>    led_classdev_unregister(&drvdata->kbd_led_cdev)
>                                    asus_event()
>                                      asus_kbd_illum_toggle()
>                                        if (!drvdata->kbd_led_cdev.brightness_set)
>                                        asus_kbd_set_brightness_cdev()
>                                          <-- uses unregistered LED and turns backlight back on
>    hid_hw_stop(hdev)
>
> led_classdev_unregister() turns the LED off and unregisters the device,
> but does not clear drvdata->kbd_led_cdev.brightness_set, while HID input
> events remain active until hid_hw_stop().
>
