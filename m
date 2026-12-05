Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796436757;
	b=LnAR/ZmMarDMFElqiwHQ/UvBIgF/sesalHZYfgJltzU0dzAbyuZHP9s9/bM9KDNKScYT
	 dsDyb4xuZBvZRMunEwTqQwT/mPSCsnQaAW4FOQxzhk5vgNagiP/xs41g9lqoZPK2u1HLN
	 O13wyoOoJkoEoqqij5jgl4TlRHOBjMYVfgQ18+mY1LAadVifDhTPvLhHr2p015RkPg9Bp
	 NtvSjf3Yy5opgvKXaK5LeLrju+rRk0p/NEGzdib8jhxqV3zPNLivgISEKPna8ERtXQSdh
	 YBzwIKIk8tQko9S+arOebDtT8sS6gOpvjZtk9o03jvo5XU3g++dvE0fvNkTDN5zRtnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436757;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Chocolate:X-Operating-System:X-Uptime:User-Agent;
	bh=WV6Kw/1TNklaDOnIzNLdTdUgEj7G/gV1K9JV6TZ40Jk=;
	b=U6cODkVMFAHu/DFrKC2ra9oiJEpB5zD2pr65ia/OFd0Ek+c1+sSqgz74AKOPz6R4vPmL
	 FePUrOQTXg+06o/Sm9q72jY/pC4keVzKjjDV26Xs2Gj/tt4L/QTdIV2T0jOz/b9sEE9hO
	 wCp6FQIztqmoD6dARD4PBEV45PE3+XUjNCv8bFZdEGlshrOXcPc/XsAwdq3UL3v+Sf1Nh
	 nCIP9UxgzG5xRbw25gH0OiAB7tyF3xwaXF4clXmrYy7wpjvUdb40TBUsPlmPbJnZEwrJR
	 uoLNkP7FT3qaFYUW4hbxAxRaWpv6mUMBuZc+qFsyBDbnOfxAGnYCVFClX4ySYgLV48Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b="XvCIc+w/";
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723FD606A322;
	Sat,  5 Dec 2026 02:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=XvCIc+w/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=WV6Kw/1TNklaDOnIzNLdTdUgEj7G/gV1K9JV6TZ40Jk=; b=XvCIc+w/P5Fr6pn2
	5+abMo2QwHmIOE0AHg3HyOlvMGCr0aC2+hVz/XMvswKBJ/FbfXtHZcxMEidKz1Gj945YQZtcmf0nd
	dkLHcTOLWu15UGqLc0XwdSrF/l7DCQV/bmWW/jgfb9YA+0/qP1wRijQoVY4AijDFvJcIoIjGE+IXy
	9RXAVdTTHblqKYfUbbF9SGid/+vqx5ZapQ0WbfGMUQecYuioD8dGdYiSS76GBnnpYT2lZAoxKL3wn
	S2cUxz3RH5Act9iftYHbV3qnTH8JYyftAorWVbHjHbzxRIBhyZAyrkoLJ42Kg2MkYYtol6JlXDU2+
	zirHeo9sa2jZnhKpPA==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xZfGG-00000004yGT-1YKo;
	Sat, 05 Dec 2026 02:12:28 +0000
Date: Sat, 5 Dec 2026 02:12:28 +0000
From: "Dr. David Alan Gilbert" <dave@treblig.org>
To: "Jesper B. Christensen" <jaytersen@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
	jikos@kernel.org, bentiss@kernel.org,
	jens.glathe@oldschoolsolutions.biz
Subject: Re: [PATCH v3] HID: asus: support the Zenbook A14 (UX3407RA)
 keyboard backlight
Message-ID: <axNzDNcF1A4UZr43@gallifrey>
References: <20261201213143.5377-1-jaytersen@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20261201213143.5377-1-jaytersen@gmail.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.118+deb13-amd64 (x86_64)
X-Uptime: 02:10:54 up 12 days,  2:35,  3 users,  load average: 0.07, 0.02,
 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* Jesper B. Christensen (jaytersen@gmail.com) wrote:
> The ASUS Zenbook A14 (UX3407RA), a Qualcomm Snapdragon X2 Elite
> (Hamoa)-based laptop, carries its main keyboard on an I2C-HID device
> with the ID 0B05:0220. Its Fn/media hotkeys are emitted as vendor-page
> (HID_UP_ASUSVENDOR) usages on report 0x5A.
> 
> In addition to the the standard I2C keyboard quirks and the keyboard
> backlight quirk, a few new have been added:
> 
>   QUIRK_KBD_REPORT_SIZE: The UX3407RA seems to only accept 64 byte
>    reports
>   QUIRK_KBD_OOBE: Refactor existing Out-Of-Box mitigation into a
>    quirk.
> 
> The keyboard backlight is software controlled. Since WMI is not
> available on Snapdragon based platforms this change registers a
> separate led device that sends hid reports to the Embedded Controller
> (EC).
> 
> Signed-off-by: Jesper B. Christensen <jaytersen@gmail.com>

Tested-by: Dr. David Alan Gilbert <dave@treblig.org>
  on my UX3407QA on 7.4.0-rc5 (and some local other hacks)

> ---
>  drivers/hid/hid-asus.c | 74 ++++++++++++++++++++++++++++++++++++++----
>  drivers/hid/hid-ids.h  |  1 +
>  2 files changed, 69 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index f8339740b9ba..93d90ac5655e 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c
> @@ -68,6 +68,7 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
>  #define ASUS_FAN_CTRL_KEY_CODE 0xae
>  
>  #define SUPPORT_KBD_BACKLIGHT BIT(0)
> +#define EC_KBD_MAX_BACKLIGHT 3
>  
>  #define MAX_TOUCH_MAJOR 8
>  #define MAX_PRESSURE 128
> @@ -102,6 +103,8 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
>  #define QUIRK_ROG_ALLY_XPAD		BIT(13)
>  #define QUIRK_HID_FN_LOCK		BIT(14)
>  #define QUIRK_FILTER_CAMERA_COMPANION	BIT(15)
> +#define QUIRK_KBD_REPORT_SIZE		BIT(16)
> +#define QUIRK_KBD_OOBE			BIT(17)
>  
>  #define I2C_KEYBOARD_QUIRKS			(QUIRK_FIX_NOTEBOOK_REPORT | \
>  						 QUIRK_NO_INIT_REPORTS | \
> @@ -176,6 +179,7 @@ struct asus_drvdata {
>  	bool battery_in_query;
>  	unsigned long battery_next_query;
>  	struct asus_hid_listener listener;
> +	struct led_classdev kbd_led_cdev;
>  	bool fn_lock;
>  	struct asus_xgm_led *xgm_led;
>  };
> @@ -585,10 +589,19 @@ static int asus_raw_event(struct hid_device *hdev,
>  static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t buf_size)
>  {
>  	int ret;
> -	u8 *dmabuf __free(kfree) = kmemdup(buf, buf_size, GFP_KERNEL);
> +	size_t alloc_size = buf_size;
> +	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
> +
> +	if (drvdata->quirks & QUIRK_KBD_REPORT_SIZE)
> +		alloc_size = (buf_size > FEATURE_KBD_REPORT_SIZE) ?
> +			buf_size : FEATURE_KBD_REPORT_SIZE;
> +
> +	u8 *dmabuf __free(kfree) = kzalloc(alloc_size, GFP_KERNEL);
>  	if (!dmabuf)
>  		return -ENOMEM;
>  
> +	memcpy(dmabuf, buf, buf_size);
> +
>  	/* The device may be runtime suspended, e.g. for a deferred backlight change */
>  	ret = hid_hw_power(hdev, PM_HINT_FULLON);
>  	if (ret < 0)
> @@ -598,8 +611,8 @@ static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t bu
>  	 * The report ID should be set from the incoming buffer due to LED and key
>  	 * interfaces having different pages
>  	 */
> -	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, buf_size, HID_FEATURE_REPORT,
> -				 HID_REQ_SET_REPORT);
> +	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, alloc_size, HID_FEATURE_REPORT,
> +				  HID_REQ_SET_REPORT);
>  	hid_hw_power(hdev, PM_HINT_NORMAL);
>  	return ret;
>  }
> @@ -706,7 +719,7 @@ static void asus_kbd_set_fn_lock(struct hid_device *hdev, bool enabled)
>  		hid_err(hdev, "Asus failed to set fn lock: %d\n", ret);
>  }
>  
> -static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
> +static int asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
>  {
>  	const u8 buf[FEATURE_KBD_REPORT_SIZE] = {
>  		FEATURE_KBD_REPORT_ID, 0xba, 0xc5, 0xc4, brightness
> @@ -716,6 +729,20 @@ static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
>  	ret = asus_kbd_set_report(hdev, buf, sizeof(buf));
>  	if (ret < 0)
>  		hid_err(hdev, "Asus failed to set keyboard backlight: %d\n", ret);
> +
> +	return ret;
> +}
> +
> +static int asus_kbd_set_brightness_cdev(struct led_classdev *led_cdev,
> +				    enum led_brightness brightness)
> +{
> +	struct asus_drvdata *drvdata = container_of(led_cdev, struct asus_drvdata, kbd_led_cdev);
> +	u8 level = (u8)brightness;
> +
> +	if (level > EC_KBD_MAX_BACKLIGHT)
> +		level = EC_KBD_MAX_BACKLIGHT;
> +
> +	return asus_kbd_set_brightness(drvdata->hdev, level);
>  }
>  
>  static void asus_kbd_wmi_fan(struct hid_device *hdev, struct hid_raw_event_data *data)
> @@ -996,7 +1023,7 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
>  	if (!(kbd_func & SUPPORT_KBD_BACKLIGHT))
>  		return -ENODEV;
>  
> -	if (dmi_match(DMI_PRODUCT_FAMILY, "ProArt P16")) {
> +	if (drvdata->quirks & QUIRK_KBD_OOBE) {
>  		ret = asus_kbd_disable_oobe(hdev);
>  		if (ret < 0)
>  			return ret;
> @@ -1012,10 +1039,29 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
>  	drvdata->listener.brightness_set = asus_kbd_backlight_set;
>  	ret = asus_hid_register_listener(&drvdata->listener);
>  	if (ret < 0) {
> -		hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret);
> +		if (ret != -ENODEV) {
> +			hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret);
> +		}
>  		drvdata->listener.brightness_set = NULL;
>  	}
>  
> +	// Non-x86 architectures do not have WMI, just register a led
> +	// device directly
> +	if (ret == -ENODEV) {
> +		drvdata->kbd_led_cdev.name = "asus::kbd_backlight";
> +		drvdata->kbd_led_cdev.brightness = 1;
> +		drvdata->kbd_led_cdev.brightness_set_blocking = asus_kbd_set_brightness_cdev;
> +		drvdata->kbd_led_cdev.max_brightness = EC_KBD_MAX_BACKLIGHT;
> +		ret = led_classdev_register(&hdev->dev, &drvdata->kbd_led_cdev);
> +		if (ret < 0) {
> +			hid_err(hdev, "Unable to register kbd brightness led: %d\n", ret);
> +			drvdata->kbd_led_cdev.brightness_set_blocking = NULL;
> +		} else {
> +			asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev,
> +				drvdata->kbd_led_cdev.brightness);
> +		}
> +	}
> +
>  	return ret;
>  }
>  
> @@ -1499,6 +1545,9 @@ static int __maybe_unused asus_resume(struct hid_device *hdev)
>  	if (drvdata->listener.brightness_set)
>  		asus_kbd_backlight_set(&drvdata->listener, drvdata->kbd_backlight_brightness);
>  
> +	if (drvdata->kbd_led_cdev.brightness_set_blocking)
> +		asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev, drvdata->kbd_led_cdev.brightness);
> +
>  	return 0;
>  }
>  
> @@ -1636,6 +1685,9 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
>  		}
>  	}
>  
> +	if (dmi_match(DMI_PRODUCT_FAMILY, "ProArt P16"))
> +		drvdata->quirks |= QUIRK_KBD_OOBE;
> +
>  	/* Laptops keyboard backlight is always at 0x5a */
>  	if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
>  	    (asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID)) &&
> @@ -1676,6 +1728,9 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
>  	if (drvdata->xgm_led)
>  		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
>  
> +	if (drvdata->kbd_led_cdev.brightness_set_blocking)
> +		led_classdev_unregister(&drvdata->kbd_led_cdev);
> +
>  	asus_worker_stop(drvdata->worker);
>  	hid_hw_stop(hdev);
>  	return ret;
> @@ -1691,6 +1746,9 @@ static void asus_remove(struct hid_device *hdev)
>  	if (drvdata->xgm_led)
>  		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
>  
> +	if (drvdata->kbd_led_cdev.brightness_set_blocking)
> +		led_classdev_unregister(&drvdata->kbd_led_cdev);
> +
>  	asus_worker_stop(drvdata->worker);
>  	hid_hw_stop(hdev);
>  }
> @@ -1813,6 +1871,10 @@ static const struct hid_device_id asus_devices[] = {
>  	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
>  		USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD),
>  	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
> +	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
> +		USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_A14_KEYBOARD),
> +	  I2C_KEYBOARD_QUIRKS | QUIRK_USE_KBD_BACKLIGHT | QUIRK_KBD_REPORT_SIZE |
> +	  QUIRK_KBD_OOBE},
>  	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
>  		USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD), I2C_TOUCHPAD_QUIRKS },
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
> diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
> index 61c1c6673de1..fc6d93338fec 100644
> --- a/drivers/hid/hid-ids.h
> +++ b/drivers/hid/hid-ids.h
> @@ -222,6 +222,7 @@
>  #define USB_DEVICE_ID_ASUSTEK_T304_KEYBOARD	0x184a
>  #define USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD	0x8585
>  #define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD	0x4b42
> +#define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_A14_KEYBOARD	0x0220
>  #define USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD	0x0101
>  #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1 0x1854
>  #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD2 0x1837
> -- 
> 2.53.0
> 
> 
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
