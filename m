Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486618;
	b=MUis4fqeUGTgL9vripTAPxhDqOd6leNkML9ncP2cTaAbj/oXInwMyw1LtEqqpa7mvDyO
	 UmeISuZuQ1frRAmP+C8SN/DZ98+bJZzG/U5AyFpRyLGQwEcuRtVHpt/H48erD6D9iVNH5
	 Oo9mPuce+e+9iXSwM2tGR5qM2nHniky2dvQDRhVh3H4nVTFLYukKmprDnW/oUJZdZJ7ui
	 57RIfY08+FSxseGyLqmWiDln7TjnwBzFHeGcwlNX5XelKaMDy3oR0J/jvDwUQ1udg3j6B
	 74KLLCudCxqnYLLbCPCNoopEMHG8+iPo76zkfA5P/VT/Dhe1DTfgtAf8qKiq3WIIHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486618;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WgSQFxdIxQj8nMH0LmEr4thdlwvfO0L4ZTschhXK8Pw=;
	b=5VFmGBeN3g3x/UVKlpm58/ycHHHkMosAtu1SJjcyAKksMBrVFNYrrLqKiVHNBLbb+2Z3
	 5eY+qr5dce9zGW8r2ce5BVZcKiSdSxcvmTG90rBJOTGcV9Nrx2kdP8f7Uu/cb2mYn8VoM
	 QpmFKfanBaWF8bZHTTifAOEKc02h4Ln2dBtcD65QN/PhryNeXzNRebQL/sPIw8iHjA2vO
	 6isJJkokIzmO4LRaLmoslqD8wkLCLA/enw6VzhAcDdzhLGaN4LGkDhRRNDn/fMp9bXf2O
	 DcedygFleof/+tB/VAN4mQAUCXJz5xym6aJsmuBiWwVvMCiZh6Zm2fNEAOrZBTOh8OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaL6uP4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576FC606A31F;
	Mon, 28 Dec 2026 19:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaL6uP4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0731F000D9;
	Mon, 28 Dec 2026 19:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486618;
	bh=WgSQFxdIxQj8nMH0LmEr4thdlwvfO0L4ZTschhXK8Pw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BaL6uP4xyX1vh/T3Oa+PlD3dwJP7eVru2dxUFPWGqHVUthYWR2c7r3BMZkSLTCdbR
	 PdXYRVCFcADOp43PexFEQlisROTLgf9llW6j84VlBgXetZXdXZ1dRT3ig6aL2NbBCK
	 UzXmLP4v2DyXwL9YHyxcbVcOEYf+CPb5dl+3ewRx3SmitqduhiTpUoeTb2CCQ2Crbr
	 h/asK+TRXjZcjARqqozUzfpOyaPZiognB96dlCRkGmBEkpMRaV97B9XcrVp52D/fxz
	 8fA42H59JPsz1MFw8fBRX1W56lggRHt4KNNCtoOxl2PW69aW23VDE0Q1PEftyqzKG3
	 RqkuigNmCHhTg==
Message-ID: <b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org>
Date: Mon, 28 Dec 2026 20:36:54 +0100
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
Subject: Re: [PATCH v7 3/3] platform/x86: lenovo: Supply Yoga Book actuator
 properties before probe
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe,
 linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com,
 dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-4-mauriziocasciano7@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261224232935.572695-4-mauriziocasciano7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Maurizio,

On 25-Dec-26 00:29, Maurizio Casciano wrote:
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
> Sashiko flagged the borrowed GPIO reference. OpenAI Codex assisted
> with implementation, testing and the commit message.
> 
> Link: https://lore.kernel.org/r/ayys1-Mdc1o_huii@google.com/
> Link: https://www.ti.com/lit/ds/symlink/drv2604l.pdf
> Link: https://pcsupport.lenovo.com/us/en/products/tablets/yoga-series/yoga-book/downloads/ds119813
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>

I agree with that the others have said, this is much too hacky.

I believe that the solution Dmitry gave to suppress the drv2604
ACPI enumeration completely using the drivers/acpi/x86/utils.c
mechanism for this and then just fully enumerate them as classic
I2C clients is the best.

There also is an Android YB1-X90F/L where manual enumeration
of the drv2604 will be necessary anyways because of broken ACPI
tables there, so we will need manual enumeration anyways for
the X90 models.

I actually have both an X91F and a X90F (or maybe one of them
is the 'L' model) myself. So if your interested in helping out
with supporting the Android model better I can help.

I believe the HW is 100% identical and they just have different
BIOSes.

Regards,

Hans



> ---
>  drivers/platform/x86/lenovo/Kconfig           |  11 ++
>  drivers/platform/x86/lenovo/Makefile          |   1 +
>  .../platform/x86/lenovo/yogabook-haptics.c    | 114 ++++++++++++++++++
>  3 files changed, 126 insertions(+)
>  create mode 100644 drivers/platform/x86/lenovo/yogabook-haptics.c
> 
> diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
> index d0bfa6673bcd1..8ff8f31414651 100644
> --- a/drivers/platform/x86/lenovo/Kconfig
> +++ b/drivers/platform/x86/lenovo/Kconfig
> @@ -242,6 +242,17 @@ config YOGABOOK
>  	  To compile this driver as a module, choose M here: the module will
>  	  be called lenovo-yogabook.
>  
> +config YOGABOOK_HAPTICS
> +	bool "Lenovo Yoga Book YB1-X91F/L actuator configuration"
> +	depends on ACPI && DMI && I2C=y && GPIOLIB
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
> index 12816d8d5e24a..fa962b12e85bb 100644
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
> index 0000000000000..35bd67fa61874
> --- /dev/null
> +++ b/drivers/platform/x86/lenovo/yogabook-haptics.c
> @@ -0,0 +1,114 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/* Missing actuator properties on the Windows Lenovo Yoga Book. */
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
> +
> +	if (action != BUS_NOTIFY_ADD_DEVICE && action != BUS_NOTIFY_REMOVED_DEVICE)
> +		return NOTIFY_DONE;
> +
> +	if (!i2c_verify_client(dev))
> +		return NOTIFY_DONE;
> +
> +	for (act = yb1_actuators; act < yb1_actuators + ARRAY_SIZE(yb1_actuators); act++)
> +		if (!strcmp(dev_name(dev), act->name))
> +			break;
> +	if (act == yb1_actuators + ARRAY_SIZE(yb1_actuators))
> +		return NOTIFY_DONE;
> +
> +	if (action == BUS_NOTIFY_REMOVED_DEVICE) {
> +		put_device(xa_erase(&yb1_providers, (unsigned long)dev));
> +		return NOTIFY_DONE;
> +	}
> +
> +	if (!has_acpi_companion(dev) || device_property_present(dev, "mode"))
> +		return NOTIFY_DONE;
> +
> +	provider = acpi_bus_find_device_by_name(act->controller);
> +	if (!provider) {
> +		dev_err(dev, "missing GPIO controller %s\n", act->controller);
> +		return NOTIFY_DONE;
> +	}
> +
> +	/* Keep the borrowed GPIO reference alive for this particular client. */
> +	ret = xa_insert(&yb1_providers, (unsigned long)dev, provider, GFP_KERNEL);
> +	if (!ret) {
> +		ret = yb1_add_properties(dev, acpi_fwnode_handle(to_acpi_device(provider)),
> +					 act->pin);
> +		if (ret)
> +			xa_erase(&yb1_providers, (unsigned long)dev);
> +	}
> +	if (ret) {
> +		put_device(provider);
> +		dev_err(dev, "failed to add actuator properties: %d\n", ret);
> +	}
> +
> +	return NOTIFY_DONE;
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
> +		return 0;
> +
> +	return bus_register_notifier(&i2c_bus_type, &yb1_i2c_notifier);
> +}
> +
> +/* After I2C core initialization and before ACPI enumerates the adapters. */
> +arch_initcall(yb1_haptics_init);

