Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523017;
	b=ZCoIRd4dORwlq4YoykG/8hiNmWti+dnlh1RiYUW09eXdQG5YlTuqVrqJa89fHV2ygABE
	 IDIO4OKKqX28qN4Zted+xvzZOxD9HKpQ8g+Y3JPeFH8OAfZXth8tOKtwmNqJLDXTgtUyO
	 68duAfd/A2NIwDkLNwvju07Mxn0GLY88QNkAvjJR6YxT2m8AA40gurNaDXxSm8Vx7R1b8
	 LL9oD+KyUzjriXNm/yuBX2+nDPACgo/LnkbV5/a6T6wuEgXVm3XhExd6d6aRzcQ0C9vXA
	 xvJMLsJbQExOwLit2efwN1cukDo5Tzj4tJQXChnAjsjH1rgumFPqOkyh0no1h720ObQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=s8Y5RYbBej8QNE34SY1iy4buPmkS5F2ZurwjFUlD9Q4=;
	b=UBEyjxPacxKhcl9PtIQH2Ug8iuyuhrExJBtMFQ1rJQcskWiGSeTdEqS3VWKOucBr0sGW
	 ZrVBMp0OZ8VENOXIprtnTrvjXFWohTjHUm2q9TlfygB3s51bSLtcVoLUL53tlY3NHfazw
	 AmW3n1xL0PZGRRoY05mKseHEkpNY3IFATm+zIJrG8Ma6Y+Zo41Kz9KT5BjkxJf9Mpqams
	 YEIVeTYZZ8W6z7VTAFGcR/4qOX0vwbN/5U82S30Ra1qf5jCjTNIcelz1w7p0IfJlCaRFM
	 TFWzKKq8IyWu9AaXYg/O+d+cFxxFvzcTrct69ZiKeptgtMQhhX4haPv+WxCcJLCrssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8IDBm5s;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E54F606A335
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 05:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E54F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8IDBm5s
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10592088eec.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 21:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523016; x=1799127816; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s8Y5RYbBej8QNE34SY1iy4buPmkS5F2ZurwjFUlD9Q4=;
        b=v8IDBm5sldN4HK0AHZ8Nuh8fBCFldIscmH8POB0Kk0Mv91xyZHcW+G7+JWfemCm3vB
         DIj7LoLxPeRVDoOqEcg4ZVPgmQvErUP4jlgfKGe1A9T5UNcXNsu8zEnZWe4ASnyRgPWi
         SYAWebRRddq2LlMQIcIqWQp+wUlzPtDZ2rd3SYdthtx5qToPINShywTzQj7bcaMRU7pE
         SOvmTEOehioS8FHdXq/ikdjsyCg+achj0shBmwta/AtGrHGp27X9LL24xNGVInxjmFZg
         N4Lk33bCFYgZRdhSLDj69WZrEI/7rfYDjJp9145yznPvCKB7xBPNxLaSmnB4iN/c7vPg
         yenQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523016; x=1799127816;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s8Y5RYbBej8QNE34SY1iy4buPmkS5F2ZurwjFUlD9Q4=;
        b=TiROMh80JujkYK8VLAgccE7tFFwjAK34LgraTmHP19Spu6sqrc5OONKbOq9cYBXeV5
         u0T91KCL8atgBt1GoF7xYWhM44w4O6W0NatBIgKOiCNhGh14V5bq1zKQRyHFyk0vnepp
         J4bphgj7oLkG+dfZtZEfqpbLWqXRlLb9XK1UKjEjVytFVl5kdDHpAoBVZqBJZ23/8Bwv
         rMn6ElF4bix2Ry5FkZCOkAotpx/Pfr2bjZ/+GYRzf7+8lZrBxHqFf2tQmGn66DK0OlOt
         37uNBarNyi/qib7aX8Xm+iClobtUvHq0NrBDoogeICIGrfB41k+geNGxFyJWmrpKQSYp
         WiWA==
X-Gm-Message-State: AB4q+uHWBQusv9JZHdZSEAS6jYkTDWW9N19pf68AXESu1vev0c3W5h/M
	4SowrBldLPnvdktRPQ4X48+EjfcA1pTItN/80tzjblnWTC5JtPYHXHIn
X-Gm-Gg: AZFdTZe5Lv57Fux1oZYzVELGkq9t2PrMqXcnGQ7a0/onk2O1Qce5J7H/BADhRi43RKe
	ZxUxYcP9VyBD5rnJciIatAY+YnH4DKSFzKc5gVqdwk4pyHCs3b6JxAe4+fCMXW2r36Sd4hsMhit
	8/ml8O9x7FD9kw0I2LWIsCeR1fu3FKmSn0CR9xSKQa4FbCuTNXlL/kJOwLKtwJcLBeQqWJUMsHw
	9cG3hgKDUZXnuunBQEQCYgconJ+iV/GQERxh2MlRtB9ynQo75gRtHvUlU5ZkpfTlgVZ8Yof4mWo
	sCg6AqKaFNlPElCqnDET3nKnTJnuTfsYH01tuMR4xIsnzWvfFeRc9CsnbE0eDNRYYOuTIIfo/k7
	z7dWV7LimFlozyATENlPLAc9vXhk23SDWkm0/l+fsfPxcuxv4Uw2QdhAZYY/UvTfJSfZGyu20Nn
	hPivlO2CSODsojt6aeQXyEPs3DtiJW3JJAjqTKV1yn2BQpP56EhTOUkoFSr4aS1I36CvpzruVqF
	f9k+eycZ7boQyFDMK9zlSldzTwWLOillYYIWtbDi8oR/JZmpT4XgM/o1yp7r5Az7uS0SSQwE2T1
	crEbd+ca4qmYPaV2AncP/SAqfe/6EXp/Jcdnkk72cq3PIbnEnPRJKu1PNF7tKOgCvuWXhl/yGcy
	WcSYYox6eigZSnbM=
X-Received: by 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38b181e7623mr34897563eec.1.1798523015558;
        Mon, 28 Dec 2026 21:43:35 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm77842799c88.4.2026.12.28.21.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:43:35 -0800 (PST)
Date: Mon, 28 Dec 2026 21:43:34 -0800
Message-ID: <6c8d375d0d3ccad9a6c689935863fd2d@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: nick.hirras@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	westeri@kernel.org,
	andi.shyti@kernel.org,
	wenst@chromium.org
Subject: Re: [BUG] ACPI Chromebooks: probing an absent touchscreen powers off the fitted one (shared GPIOs), i2c_hid_acpi fails with -121
In-Reply-To: <179843212657.591534.2875498004648797609@gmail.com>
References: <179843212657.591534.2875498004648797609@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Nick,

On Sun, Dec 27, 2026 at 10:28:46PM -0600, nick.hirras@gmail.com wrote:
> On a Lenovo Flex 5i Chromebook (Google Taeko, brya, stock firmware) the
> touchscreen does not work after boot. The firmware lists two alternative
> touchscreens, and only one of them is fitted. Both ACPI nodes drive the
> same enable and reset GPIOs from their power resources. When the driver
> for the absent one gives up, the fitted one loses its power in the
> middle of its own probe. That probe fails and is never tried again.
...
> Earlier discussion
> ------------------
>
> In 2021 the ChromeOS patch that honors "linux,probed" was posted here
> [3]. Dmitry objected that the I2C core cannot power up and reset a
> device properly, and that without the patch there would only be devices
> in sysfs with no hardware behind them, which cause no problems [4].
>
> With shared GPIOs, probing such a device does cause a problem: it takes
> the power from the one that is fitted. The ChromeOS tree still carries
> the patch. It was reverted there and then restored in late 2024 [5].
>
> Questions
> ---------
>
> Which way would you like to see this solved? I can think of these, and I
> do not know the code well enough to choose:
>
> - an ACPI counterpart to the OF component prober
>   (drivers/i2c/i2c-core-of-prober.c), which seems to address the same
>   second-source problem on device tree machines,
> - not probing "linux,probed" nodes on the same adapter in parallel, and
>   trying the ones that failed again if none of the others was bound,
> - honoring "linux,probed" as ChromeOS does, given the firmware that has
>   already shipped.
>
> Probing one after the other would not be enough by itself. If the fitted
> device is bound first, the absent one still cuts its power afterwards.

Thanks for the detailed report.

Coreboot did eventually switch from "probed" to runtime "detect", where
firmware probes the bus itself and omits absent devices from the SSDT.
Unfortunately, Taeko's shipped 14505.704.0 firmware predates the brya
backport of that change, and older branches like volteer never received
it, so there are still plenty of machines in the wild with this broken
ACPI setup.

I still do not want to support "linux,probed" generically. Besides
encouraging new boards to rely on it instead of fixing firmware, it is
fragile. i2c_new_scanned_device() only works here because
PowerResource._STA unconditionally returns 1, which causes
acpi_device_init_power() to run _ON early at boot. Once _STA reports
actual device state, scanning fails because the device is still powered
off.

An ACPI counterpart to drivers/i2c/i2c-core-of-prober.c would not help
with already-shipped tables because there is no clean way to tell which
devices are mutually exclusive or share GPIOs; _STA returns 0x0f for all
of them and the pins are hidden inside separate AML power resources.
Serializing probes does not work either. As you noted, if the fitted
device binds first, the absent one still cuts its power afterward. If
the absent one runs first, its _OFF cuts power while ACPI still
considers the fitted device to be in D0, so it never re-runs _ON.

We have historically worked around firmware bugs on shipped hardware, so
I think a closed DMI quirk is probably the lesser of evils here. We can
honor "linux,probed" via i2c_new_scanned_device() only for affected
legacy Chromebook families matching DMI_BIOS_VENDOR "coreboot" and
DMI_PRODUCT_FAMILY values like "Google_Brya", "Google_Volteer", and
"Google_Dedede". We should log a FW_BUG notice and keep the list closed
to newer platforms. Once firmware moves to "detect", "linux,probed"
disappears from the SSDT anyway, so the quirk becomes a no-op on fixed
firmware.

Mika, Andi, what do you think about scoping "linux,probed" behind a DMI
quirk in drivers/acpi/x86/utils.c, something like below?

Thanks.

-- 
Dmitry

diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -631,6 +631,47 @@ bool acpi_quirk_skip_acpi_ac_and_battery(void)
 }
 EXPORT_SYMBOL_GPL(acpi_quirk_skip_acpi_ac_and_battery);
 
+/*
+ * Legacy Chromebooks whose coreboot firmware does not detect I2C devices
+ * at boot list all second-source devices in the SSDT with a "linux,probed"
+ * property and shared GPIO power resources. Keep this list closed: newer
+ * boards must detect devices in firmware and only expose present ones.
+ */
+static const struct dmi_system_id acpi_quirk_i2c_probe_dmi_ids[] = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_BIOS_VENDOR, "coreboot"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Google_Brya"),
+		},
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BIOS_VENDOR, "coreboot"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Google_Volteer"),
+		},
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BIOS_VENDOR, "coreboot"),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Google_Dedede"),
+		},
+	},
+	{}
+};
+
+bool acpi_quirk_i2c_client_needs_probe(const struct acpi_device *adev)
+{
+	if (acpi_dev_get_property(adev, "linux,probed", ACPI_TYPE_ANY, NULL))
+		return false;
+
+	if (!dmi_check_system(acpi_quirk_i2c_probe_dmi_ids))
+		return false;
+
+	pr_warn_once(FW_BUG "using legacy \"linux,probed\" I2C probing quirk\n");
+	return true;
+}
+EXPORT_SYMBOL_GPL(acpi_quirk_i2c_client_needs_probe);
+
 /* This section provides a workaround for a specific x86 system
  * which requires disabling of mwait to work correctly.
  */
diff --git a/drivers/i2c/i2c-core-acpi.c b/drivers/i2c/i2c-core-acpi.c
--- a/drivers/i2c/i2c-core-acpi.c
+++ b/drivers/i2c/i2c-core-acpi.c
@@ -278,6 +278,8 @@ static void i2c_acpi_register_device(struct i2c_adapter *adapter,
 				     struct acpi_device *adev,
 				     struct i2c_board_info *info)
 {
+	struct i2c_client *client;
+
 	/*
 	 * Skip registration on boards where the ACPI tables are
 	 * known to contain bogus I2C devices.
@@ -288,7 +290,15 @@ static void i2c_acpi_register_device(struct i2c_adapter *adapter,
 	adev->power.flags.ignore_parent = true;
 	acpi_device_set_enumerated(adev);
 
-	if (IS_ERR(i2c_new_client_device(adapter, info)))
+	if (acpi_quirk_i2c_client_needs_probe(adev)) {
+		const unsigned short addrs[] = { info->addr, I2C_CLIENT_END };
+
+		client = i2c_new_scanned_device(adapter, info, addrs, NULL);
+	} else {
+		client = i2c_new_client_device(adapter, info);
+	}
+
+	if (IS_ERR(client))
 		adev->power.flags.ignore_parent = false;
 }
 
diff --git a/include/acpi/acpi_bus.h b/include/acpi/acpi_bus.h
--- a/include/acpi/acpi_bus.h
+++ b/include/acpi/acpi_bus.h
@@ -721,6 +721,7 @@ int acpi_disable_wakeup_device_power(struct acpi_device *dev);
 bool acpi_device_override_status(struct acpi_device *adev, unsigned long long *status);
 bool acpi_quirk_skip_acpi_ac_and_battery(void);
 int acpi_quirk_skip_serdev_enumeration(struct device *controller_parent, bool *skip);
+bool acpi_quirk_i2c_client_needs_probe(const struct acpi_device *adev);
 #else
 static inline bool acpi_device_override_status(struct acpi_device *adev,
 					       unsigned long long *status)
@@ -737,6 +738,11 @@ acpi_quirk_skip_serdev_enumeration(struct device *controller_parent, bool *skip)
 	*skip = false;
 	return 0;
 }
+static inline bool
+acpi_quirk_i2c_client_needs_probe(const struct acpi_device *adev)
+{
+	return false;
+}
 #endif
 
 #if IS_ENABLED(CONFIG_X86_ANDROID_TABLETS)
