Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798322120;
	b=gG78AsNIQYe0XrxirLN5xCsJBrh25i4i/3xcu2RZNMOqs3MMJncBqBQcIHfknrikqZmZ
	 ZrSYAiZP8jlgEZqJY7AvKEE4k/K5J3xzjIDRUKDWMU02oUD1+Z81rcHCVzgbmBMrvISzE
	 UdFAQb5WQxZygxeuHUdPGso9J58gyXJ0jTOXRtjpsM36p6UX5flFi32rRUcaKvw2H4tAT
	 Sdt9fGp97187QnrYrcS/JxFvd83fNSqM1EeBpCGP+KDoYA9s5i6riRupZ50NtbTkM2+dW
	 p6dAboPjq/6fdFVS4P19hIBhJIdx2u01uAPlyRBHoWCtEY55amFxfBsiX4DftChosjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322120;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=noqDz7ruqHMLTL3mGKvYQcnY+a8VuFwIxgBWcFsQAfM=;
	b=R2+fP7v3vt34JzjCGX92CU2w7YVhIUuYuRM4KSC4eJuP1PRwTUGIWoJF1sSGaP200dOD
	 Voo43clDAX3WKzkSSlMOD70gp8Cn/o4oCxFFssZrn94Qxmy95YuvL1EBYDjVb2ctC/kvb
	 gAGFjhY+5hov+fdrMjSiEmtCYSQQFkK3b8PZfjBEUR7rSDyW4rh68NkXs2RiDnlGv7t/n
	 o+mKq5KdeqfTXBA4eS4iRcw2Dv3ON4p+kxgIG9YgF2eH0+vwFrXSXWqvcY8Ivk+4/JFBB
	 Lo5SJZQU1CRMsPia+leVi7lrPHxF26gCKKU3ZuqNFPPF2eGWy1aUt7tX+cXWu813dtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=D9sbVt0r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15466606A31A;
	Sat, 26 Dec 2026 21:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15466606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=D9sbVt0r
ARC-Seal: i=1; a=rsa-sha256; t=1798322097; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kbKATXQoDZuuygs59x9JGgwEMOcDmU9kQTT+TlJPW3VDyYTrZOvh24OUK7VdzudalYn8hPNVg8BGcMxuOn0/Pi3nCqT1Fp7U4C/74E8hrQ8ByGOvv085fI6GmvKaG0u+CFimu+fvGqb/ihc1L5jvFF1cIzZ6Tvu2At5A57i04xg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798322097; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=noqDz7ruqHMLTL3mGKvYQcnY+a8VuFwIxgBWcFsQAfM=; 
	b=jc60p1xGjb0Ic9XHRm8zz+er1eYY4rQXLvegV2X8eer/lKg8XCHYXkdORKCfYMSQnGOTW5amPq7dF8rtPFMp/rE+N3xkwZ55GxsjCiszd+kvVrIhJL0R0g+4vlCeapWoetJ4yTmSTzaPm0KWSDUecrs/NxqoHPM+FKbVS4T3dEg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=D9sbVt0rrQJjGBrBBaZiO7WUs7aQRpFkIb4PYkp5ia2r9xFG+XETCasvTgR3n1jOYZYrkDPrHpAaS/iI2QsVibOgg+uGkzLcgVIBNzN41BnGoq09wnmPQoPKTAI/fvXJZxV5Lx7oqPm+mOG5ra7Ry17BIDTyq14zhsTwHt1qIbeBxjRrMdk5/ar3hk3eZotMspkLDfYBBIE4IMr63yNyrygsYvXj8laHk/oNWGJTrfxN05iUNpq5Hoz5/uJfvERBFinE6YqYgxeHsBS8eZHMriIzCKV+zPDpzBfElauPIfi1LVbDe+5iwSsD/m3ZqFNPvjqp9SaSRGJ8v4su8wXIYA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=noqDz7ruqHMLTL3mGKvYQcnY+a8VuFwIxgBWcFsQAfM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798322091853202.98035672320975;
	Sat, 26 Dec 2026 13:54:51 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 3/3] platform/x86: lenovo: Supply Yoga Book actuator
 properties before probe
From: Rong Zhang <i@rong.moe>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org, mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, 
 i@rong.moe, linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
 dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261224232935.572695-4-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-4-mauriziocasciano7@gmail.com>
Date: Sun, 27 Dec 2026 05:54:38 +0800
Message-Id: <179832207882.25444.6073493085328284177.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Maurizio,

Thanks for working on this.

On Fri, 25 Dec 2026 00:29:35 +0100, Maurizio Casciano wrote:
> The YB1-X91F/L firmware enumerates two DRV2604 devices but omits
> their mode, library, rated voltage and enable GPIOs. Register an
> I2C bus notifier before ACPI enumeration and provide the missing
> properties on client addition. This covers late adapters and
> driver rebinds without detaching a working driver.
> 
> Keep the GPIO provider referenced until the client is removed.
> The bus removes its name symlink before the final removal notice.
> Key each borrowed provider reference by the client address so a
> replacement with the same name cannot take over the old slot.
> The I2C core removes the software node before the final notifier.
> 
> With the default voltage settings, both DRV2604L controllers on
> the YB1-X91L report failed auto-calibration even though the keys
> vibrate. For the 205 Hz AAC ELV1030A actuators listed in the
> maintenance manual, the default 0x90 rated voltage code requests
> 3.56 V RMS at the default 300 us sample time. The 0x90 overdrive
> clamp limits the peak to 3.06 V (TI SLOS866F, equations 5 and 9).
> 
> The drv260x conversion maps 1800 mV to 0x51, one step below the
> 0x52 in Lenovo's vibrator driver. This targets about 2 V RMS on
> the DRV2604L without raising the clamp.
> 
> Dmitry Torokhov requested keeping these quirks in board code.

Suggested-by: ?

> Sashiko flagged the borrowed GPIO reference. OpenAI Codex assisted
> with implementation, testing and the commit message.

Move below `---'.

> 
> Link: https://lore.kernel.org/r/ayys1-Mdc1o_huii@google.com/
> Link: https://www.ti.com/lit/ds/symlink/drv2604l.pdf
> Link: https://pcsupport.lenovo.com/us/en/products/tablets/yoga-series/yoga-book/downloads/ds119813
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> ---
>  drivers/platform/x86/lenovo/Kconfig           |  11 ++
>  drivers/platform/x86/lenovo/Makefile          |   1 +
>  .../platform/x86/lenovo/yogabook-haptics.c    | 114 ++++++++++++++++++
>  3 files changed, 126 insertions(+)
>  create mode 100644 drivers/platform/x86/lenovo/yogabook-haptics.c
>
> diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
> index fa1f1bc07dbf..e1c9deb59ba2 100644
> --- a/drivers/platform/x86/lenovo/Kconfig
> +++ b/drivers/platform/x86/lenovo/Kconfig
> @@ -242,6 +242,17 @@ config YOGABOOK
>  	  To compile this driver as a module, choose M here: the module will
>  	  be called lenovo-yogabook.
>  
> +config YOGABOOK_HAPTICS
> +	bool "Lenovo Yoga Book YB1-X91F/L actuator configuration"
> +	depends on ACPI && DMI && I2C=y && GPIOLIB

Usually it's prefer not to stack unrelated dependencies in the same
line.

Meanwhile, considering that INPUT_DRV260X_HAPTICS `depends on GPIOLIB ||
COMPILE_TEST', I'd suggest not tightening the requirement. The code
itself doesn't use GPIOLIB functions, so relying on `depends on
INPUT_DRV260X_HAPTICS' should be enough.

And we rarely (grep it!) add `depends on DMI' for DMI-based quirks since
it's enabled by default with the switch hidden behind EXPERT to achieve
similar semantics of `depends on DMI || COMPILE_TEST'.

> +	depends on INPUT_DRV260X_HAPTICS
> +	default y if YOGABOOK || X86_ANDROID_TABLETS
> +	help
> +	  Provide the missing firmware properties of the DRV2604 haptic
> +	  actuators before their I2C clients probe. The actuator driver
> +	  itself can still be a module. Enable this for the Windows models
> +	  of the first generation Lenovo Yoga Book.
> +
>  config YT2_1380
>  	tristate "Lenovo Yoga Tablet 2 1380 fast charge driver"
>  	depends on SERIAL_DEV_BUS
> diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/lenovo/Makefile
> index 12816d8d5e24..fa962b12e85b 100644
> --- a/drivers/platform/x86/lenovo/Makefile
> +++ b/drivers/platform/x86/lenovo/Makefile
> @@ -11,6 +11,7 @@ lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)	+= wmi-hotkey-utilities.o
>  lenovo-target-$(CONFIG_LENOVO_YB9_KBDOCK)	+= yb9-kbdock.o
>  lenovo-target-$(CONFIG_LENOVO_YMC)	+= ymc.o
>  lenovo-target-$(CONFIG_YOGABOOK)	+= yogabook.o
> +lenovo-target-$(CONFIG_YOGABOOK_HAPTICS)	+= yogabook-haptics.o
>  lenovo-target-$(CONFIG_YT2_1380)	+= yoga-tab2-pro-1380-fastcharger.o
>  lenovo-target-$(CONFIG_LENOVO_WMI_CAMERA)	+= wmi-camera.o
>  lenovo-target-$(CONFIG_LENOVO_WMI_CAPDATA)	+= wmi-capdata.o
> diff --git a/drivers/platform/x86/lenovo/yogabook-haptics.c b/drivers/platform/x86/lenovo/yogabook-haptics.c
> new file mode 100644
> index 000000000000..35bd67fa6187
> --- /dev/null
> +++ b/drivers/platform/x86/lenovo/yogabook-haptics.c
> @@ -0,0 +1,114 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/* Missing actuator properties on the Windows Lenovo Yoga Book. */

I believe you'd need a pr_fmt() to make the error messages useful.

> +
> +#include <linux/acpi.h>
> +#include <linux/device.h>
> +#include <linux/dmi.h>
> +#include <linux/gpio/machine.h>
> +#include <linux/gpio/property.h>
> +#include <linux/i2c.h>
> +#include <linux/init.h>
> +#include <linux/property.h>
> +#include <linux/xarray.h>
> +
> +#include <dt-bindings/input/ti-drv260x.h>
> +
> +struct yb1_actuator {
> +	const char *name;
> +	const char *controller;
> +	unsigned int pin;
> +};
> +
> +/* A replacement client can reuse the name before the old removal completes. */
> +static DEFINE_XARRAY(yb1_providers);
> +
> +static const struct yb1_actuator yb1_actuators[] = {
> +	{ "i2c-DRV2604:00", "INT33FF:00", 79 },
> +	{ "i2c-DRV2604:01", "INT33FF:01", 47 },
> +};
> +
> +static int yb1_add_properties(struct device *dev, struct fwnode_handle *gpio,
> +			      unsigned int pin)
> +{
> +	const struct property_entry props[] = {
> +		PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
> +		PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
> +		/* Keep the 205 Hz AAC ELV1030A below the overdrive clamp. */
> +		PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
> +		PROPERTY_ENTRY_GPIO("enable-gpios", gpio, pin, GPIO_ACTIVE_HIGH),
> +		{ }
> +	};
> +	struct fwnode_handle *node __free(fwnode_handle) =
> +		fwnode_create_software_node(props, NULL);
> +
> +	if (IS_ERR(node))
> +		return PTR_ERR(node);
> +
> +	/* i2c_unregister_device() removes the client's software node. */
> +	return device_add_software_node(dev, to_software_node(node));
> +}
> +
> +static int yb1_i2c_notify(struct notifier_block *nb, unsigned long action, void *data)
> +{
> +	struct device *dev = data;
> +	struct device *provider;
> +	const struct yb1_actuator *act;
> +	int ret;

Reverse xmas tree.

> +
> +	if (action != BUS_NOTIFY_ADD_DEVICE && action != BUS_NOTIFY_REMOVED_DEVICE)
> +		return NOTIFY_DONE;
> +
> +	if (!i2c_verify_client(dev))
> +		return NOTIFY_DONE;
> +
> +	for (act = yb1_actuators; act < yb1_actuators + ARRAY_SIZE(yb1_actuators); act++)

?!?!

What a horrible coding style! Please use an index variable.

> +		if (!strcmp(dev_name(dev), act->name))
> +			break;
> +	if (act == yb1_actuators + ARRAY_SIZE(yb1_actuators))
> +		return NOTIFY_DONE;

It'd be more tidier to factor out the searching code into a helper
function, in which manner you can refactor this function with a switch
statement and prevent checking `action' twice.

> +
> +	if (action == BUS_NOTIFY_REMOVED_DEVICE) {
> +		put_device(xa_erase(&yb1_providers, (unsigned long)dev));
> +		return NOTIFY_DONE;

If notifier has done *something*, it should return NOTIFY_OK.

> +	}
> +
> +	if (!has_acpi_companion(dev) || device_property_present(dev, "mode"))
> +		return NOTIFY_DONE;
> +
> +	provider = acpi_bus_find_device_by_name(act->controller);
> +	if (!provider) {
> +		dev_err(dev, "missing GPIO controller %s\n", act->controller);
> +		return NOTIFY_DONE;

Converting errors to NOTIFY_DONE requires comments.

> +	}
> +
> +	/* Keep the borrowed GPIO reference alive for this particular client. */
> +	ret = xa_insert(&yb1_providers, (unsigned long)dev, provider, GFP_KERNEL);
> +	if (!ret) {
> +		ret = yb1_add_properties(dev, acpi_fwnode_handle(to_acpi_device(provider)),
> +					 act->pin);
> +		if (ret)
> +			xa_erase(&yb1_providers, (unsigned long)dev);

Does this need an error message to make debugging easier?

> +	}
> +	if (ret) {
> +		put_device(provider);
> +		dev_err(dev, "failed to add actuator properties: %d\n", ret);
> +	}
> +
> +	return NOTIFY_DONE;

NOTIFY_OK.

> +}
> +
> +static struct notifier_block yb1_i2c_notifier = {
> +	.notifier_call = yb1_i2c_notify,
> +};
> +
> +static int __init yb1_haptics_init(void)
> +{
> +	if (!dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L") &&
> +	    !dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F"))

Nah. Please use a DMI quirk table, in which case you can use inexact
DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91") like x86-android-tablets
does.

> +		return 0;
> +
> +	return bus_register_notifier(&i2c_bus_type, &yb1_i2c_notifier);
> +}
> +
> +/* After I2C core initialization and before ACPI enumerates the adapters. */
> +arch_initcall(yb1_haptics_init);

Such a platform-specific builtin driver is too harsh for distributions.
I wonder, do we really need a builtin driver to fix up the properties?
We can modularize the driver by utilizing device_reprobe(), see also
cht_int33fe_register_max17047(). In this manner we don't need a separate
driver either, by converting YOGABOOK_HAPTICS to a knob of YOGABOOK.

-- 
Thanks,
Rong

