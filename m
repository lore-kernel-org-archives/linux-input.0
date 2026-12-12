Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083087;
	b=KCAH47RzsSTGE4jSrRO2Zah/jkL6fQqSyw74W1gMpkKxIs8cwsvSrw3tNSgtJZUDZ8vx
	 BOMdXxT3k81DyPehUt5G+cv1xQa5yvpDN4w0nsZAoGgxS8JucRP08DQJSPQCxotOnzQeq
	 51dn2rkv19VUg7RQNGCT+uDZ9ez4gwajmw5dFt7/A0b7NUDicJGVp3qzWSf9ounpdhTHK
	 EpEF62vFNeSzlpxV9YWLPp+9tXVpUuV4oV0WUmkjxI65vHqypQ9uqNSX6LM3bt6JQWaLu
	 fucUf6hnGJNWBGR3MxwY5v6AasE5AWLe+oAxYSZlKLEUNMDBrutdsQdbZoTjcrL6k+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083087;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LnyUsEstH69COpMSgExdlLVKQGlN5KVJ5OuK8C26oH0=;
	b=snVCR0P+XdMrVjHcxmjrs3wCWnfBUU+tL+FeJ/blZCzMAfF5TBnXNMqHicT7sCw4uIwn
	 f9LdTjh2pSFdcnxXZpEcTKYx5AUr+L96mN4n2rk6FDKBEqorTPgsabX+S7xjGbN/bWg/W
	 uQz2GK3M0xr+bRr+17wVhXPpIlSPuCHeKNaFQQN9b8JIY3eYz7zDOs9CiKQWtH7p/j65i
	 imXEU1qJ7hggy3hk5RBduOpvr0krwv6R1mWMTyVOfk/P2qS6wkxEPmZGKKxh+MPBjIXhn
	 1a0gfjDYPRXZSNNHlJohWBF7C4C0IEqcIB8wkK9vyuaYdSQY7DVM0molc2EFVTyvMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=steDbtJ9;
	arc=none smtp.remote-ip=91.218.175.9
Received: from mta0.migadu.com (out-9.mta0.migadu.com [91.218.175.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7D0606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 13:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C7D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=steDbtJ9
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JGJ8oNHrXvgYLcEf3EdkXl0s/r4g8AtA9zjN8U3YYJk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797083084; v=1; x=1797687884;
 b=steDbtJ94We6W8zNGzJbI8O+FX5AvIw2dp6yZNHaOqwP9AQ0+I15LwOXPPp7FGvZSEb55pHJ
 DB3w5vhEFGUqW2PqxRkhr//HkCxXFQe0Q1oHEHsiRaPoPJ1avkXZO2lvm1gvDwXFD9F4uySJ5RG
 WGha39Ek3aL6fK7xQRHYCwFc=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ec8c3f00df7a4cc7;
	Sat, 12 Dec 2026 13:44:44 +0000
X-Mizu-Trace-ID: ec8c3f00df7a4cc7
X-Migadu-Flow: FLOW_OUT
Message-ID: <3d93b2ba-86bf-44d4-9007-ed4123bca5f1@linux.dev>
Date: Sat, 12 Dec 2026 14:44:40 +0100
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
Subject: Re: [PATCH] HID: asus: Support I2C APMD0001 airplane mode LED
To: Abdullah Aamir <abu378072@gmail.com>, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>
Cc: "Luke D . Jones" <luke@ljones.dev>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212022019.54608-1-abu378072@gmail.com>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261212022019.54608-1-abu378072@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/12/26 03:20, Abdullah Aamir wrote:
> Some ASUS laptops such as the ExpertBook P5440FA expose an I2C-HID
> wireless radio control device (APMD0001:00, 0B05:0220) whose 35-byte
> report descriptor defines a Generic Desktop / Wireless Radio Controls
> collection on Report ID 0x04 with:
> - 1-bit relative Input usage 0x000100C6 (HID_GD_RFKILL_BTN), which
>   hid-input already maps to KEY_RFKILL.
> - 1-bit Output usage 0x000100C7 (HID_GD_RFKILL_LED).
>
> Currently the airplane mode LED on the F2 key never lights up for two
> reasons:
> 1. hid-input ignores non-HID_UP_LED output usages, so hid-generic
>    exposes no LED class device.
> 2. Although the descriptor declares HID_GD_RFKILL_LED as a 1-bit
>    Output report, the firmware ignores HID_OUTPUT_REPORT writes and
>    instead controls the LED via HID_FEATURE_REPORT (SET_REPORT) on
>    Report ID 0x04 with inverted polarity: [0x04, 0x00] turns the LED
>    on and [0x04, 0x01] turns it off (matching ASUS's older ACPI
>    ATK4001 asus-wireless driver). GET_REPORT returns 0 bytes.
>
> Add USB_DEVICE_ID_ASUSTEK_I2C_APMD (0x0220) to hid-asus with a new
> QUIRK_RFKILL_LED flag:
> - Register an "asus::airplane" LED class device using
>   HID_FEATURE_REPORT Report ID 0x04 with default_trigger =
>   "rfkill-none" and LED_CORE_SUSPENDRESUME.
> - Warn and continue if LED initialization fails so KEY_RFKILL input
>   handling remains functional.
> - Keep the existing KEY_RFKILL input handling and device name intact
>   (do not rename it to "Asus Keyboard").
> - Unregister the LED before hid_hw_stop() on remove and probe error.
>
> Tested on ASUS ExpertBook P5440FA (BIOS P5440FA.317): bound hid-asus
> to APMD0001:00 (0B05:0220) and verified /sys/class/leds/asus::airplane
> manual sysfs toggling, automatic rfkill-none trigger syncing with
> rfkill block/unblock, intact APMD0001:00 input name and KEY_RFKILL
> capability, and clean driver unbind (backported to running 7.3 kernel;
> compile-tested against hid/for-next).

Hi!

Same as the other patch: I can't understand how to apply it:
please rebase on top of review-for-ilpo and make this part of
a patchset.

> Signed-off-by: Abdullah Aamir <abu378072@gmail.com>
> ---
>  drivers/hid/hid-asus.c | 94 ++++++++++++++++++++++++++++++++++++++++--
>  drivers/hid/hid-ids.h  |  1 +
>  2 files changed, 92 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index e41874df5..8d0bd7ed4 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c
> @@ -45,6 +45,8 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
>  
>  #define E1239T_TP_TOGGLE_REPORT_ID 0x05
>  #define T100CHI_MOUSE_REPORT_ID 0x06
> +#define FEATURE_RFKILL_LED_REPORT_ID 0x04
> +#define FEATURE_RFKILL_LED_REPORT_SIZE 2
>  #define FEATURE_REPORT_ID 0x0d
>  #define INPUT_REPORT_ID 0x5d
>  #define FEATURE_KBD_REPORT_ID 0x5a
> @@ -104,6 +106,7 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
>  #define QUIRK_HID_FN_LOCK		BIT(14)
>  #define QUIRK_FILTER_CAMERA_COMPANION	BIT(15)
>  #define QUIRK_ZENBOOK_DUO_KEYBOARD	BIT(16)
> +#define QUIRK_RFKILL_LED		BIT(17)
>  
>  #define I2C_KEYBOARD_QUIRKS			(QUIRK_FIX_NOTEBOOK_REPORT | \
>  						 QUIRK_NO_INIT_REPORTS | \
> @@ -154,6 +157,11 @@ struct asus_xgm_led {
>  	struct hid_device *hdev;
>  };
>  
> +struct asus_rfkill_led {
> +	struct led_classdev cdev;
> +	struct hid_device *hdev;
> +};
> +
>  struct asus_touchpad_info {
>  	int max_x;
>  	int max_y;
> @@ -181,6 +189,7 @@ struct asus_drvdata {
>  	struct asus_hid_listener listener;
>  	bool fn_lock;
>  	struct asus_xgm_led *xgm_led;
> +	struct asus_rfkill_led *rfkill_led;
>  };
>  
>  static int asus_report_battery(struct asus_drvdata *, u8 *, int);
> @@ -1265,6 +1274,34 @@ static int asus_xgm_led_set(struct led_classdev *led_cdev, enum led_brightness v
>  	return 0;
>  }
>  
> +static int asus_rfkill_led_set(struct led_classdev *led_cdev,
> +			       enum led_brightness value)
> +{
> +	struct asus_rfkill_led *led =
> +		container_of(led_cdev, struct asus_rfkill_led, cdev);
> +	/* Inverted polarity: 0x00 turns the airplane LED on, 0x01 turns it off */
> +	const u8 buf[FEATURE_RFKILL_LED_REPORT_SIZE] = {
> +		FEATURE_RFKILL_LED_REPORT_ID,
> +		value == LED_OFF ? 0x01 : 0x00,
> +	};
> +	int ret;
> +
> +	ret = asus_kbd_set_report(led->hdev, buf, sizeof(buf));
> +	if (ret < 0) {
> +		if (ret != -ENODEV)
> +			hid_err(led->hdev, "Unable to set rfkill led state: %d\n",
> +				ret);
> +		return ret;
> +	}

I would have used else if here and spared a line.

> +	if (ret != sizeof(buf)) {
> +		hid_err(led->hdev,
> +			"Unexpected partial transfer for rfkill led: %d\n", ret);
> +		return -EIO;
> +	}
> +
> +	return 0;
> +}
> +
>  static int asus_input_configured(struct hid_device *hdev, struct hid_input *hi)
>  {
>  	struct input_dev *input = hi->input;
> @@ -1557,6 +1594,38 @@ asus_xgm_init_err:
>  	return ret;
>  }
>  
> +static int asus_rfkill_led_init(struct hid_device *hdev,
> +				struct asus_drvdata *drvdata)
> +{
> +	struct asus_rfkill_led *led;
> +	int ret;
> +
> +	led = devm_kzalloc_obj(&hdev->dev, *led);
> +	if (!led)
> +		return -ENOMEM;
> +
> +	led->hdev = hdev;
> +	led->cdev.name = "asus::airplane";
> +	led->cdev.brightness = LED_OFF;
> +	led->cdev.max_brightness = LED_ON;
> +	led->cdev.brightness_set_blocking = asus_rfkill_led_set;
> +	led->cdev.default_trigger = "rfkill-none";
> +	led->cdev.flags = LED_CORE_SUSPENDRESUME;
> +
> +	ret = asus_rfkill_led_set(&led->cdev, led->cdev.brightness);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_led_classdev_register(&hdev->dev, &led->cdev);
> +	if (ret) {
> +		hid_err(hdev, "Asus failed to register rfkill led: %d\n", ret);
> +		return ret;
> +	}
> +
> +	drvdata->rfkill_led = led;
> +	return 0;
> +}
> +
>  static int __maybe_unused asus_resume(struct hid_device *hdev)
>  {
>  	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
> @@ -1715,6 +1784,14 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
>  		}
>  	}
>  
> +	if ((drvdata->quirks & QUIRK_RFKILL_LED) &&
> +	    asus_has_report_id(hdev, FEATURE_RFKILL_LED_REPORT_ID)) {
> +		ret = asus_rfkill_led_init(hdev, drvdata);
> +		if (ret)
> +			hid_warn(hdev, "Failed to initialize rfkill led: %d\n",
> +				 ret);

I would have put ret in the same line: I don't see issues doing that.

> +	}
> +
>  	/* Laptops keyboard backlight is always at 0x5a */
>  	if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
>  	    (asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID)) &&
> @@ -1722,10 +1799,13 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
>  		hid_warn(hdev, "Failed to initialize backlight.\n");
>  
>  	/*
> -	 * For ROG and Zenbook Duo keyboards, skip rename for consistency and
> -	 * ->input check as some devices do not have inputs.
> +	 * For ROG, Zenbook Duo keyboards, and standalone RFKILL devices, skip
> +	 * rename for consistency and ->input check as some devices do not have
> +	 * inputs.
>  	 */
> -	if (drvdata->quirks & (QUIRK_ROG_NKEY_KEYBOARD | QUIRK_ZENBOOK_DUO_KEYBOARD))
> +	if (drvdata->quirks & (QUIRK_ROG_NKEY_KEYBOARD |
> +			       QUIRK_ZENBOOK_DUO_KEYBOARD |

Why splitting a line that was perfectly fine?

> +			       QUIRK_RFKILL_LED))
>  		return 0;
>  
>  	/*
> @@ -1755,6 +1835,9 @@ err_stop_hw:
>  	if (drvdata->xgm_led)
>  		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
>  
> +	if (drvdata->rfkill_led)
> +		devm_led_classdev_unregister(&hdev->dev, &drvdata->rfkill_led->cdev);
> +
>  	asus_worker_stop(drvdata->worker);
>  	hid_hw_stop(hdev);
>  	return ret;
> @@ -1770,6 +1853,9 @@ static void asus_remove(struct hid_device *hdev)
>  	if (drvdata->xgm_led)
>  		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
>  
> +	if (drvdata->rfkill_led)
> +		devm_led_classdev_unregister(&hdev->dev, &drvdata->rfkill_led->cdev);
> +
>  	asus_worker_stop(drvdata->worker);
>  	hid_hw_stop(hdev);
>  }
> @@ -1909,6 +1995,8 @@ static const struct hid_device_id asus_devices[] = {
>  	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
>  	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
>  		USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD), I2C_TOUCHPAD_QUIRKS },
> +	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
> +		USB_DEVICE_ID_ASUSTEK_I2C_APMD), QUIRK_RFKILL_LED },
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
>  		USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1), QUIRK_USE_KBD_BACKLIGHT },
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
> diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
> index f84166707..07180044f 100644
> --- a/drivers/hid/hid-ids.h
> +++ b/drivers/hid/hid-ids.h
> @@ -227,6 +227,7 @@
>  #define USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD	0x8585
>  #define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD	0x4b42
>  #define USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD	0x0101
> +#define USB_DEVICE_ID_ASUSTEK_I2C_APMD		0x0220
>  #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1 0x1854
>  #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD2 0x1837
>  #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD3 0x1822
