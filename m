Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532283;
	b=QkP13FX/iYj3AxGNV1yJJ1zNzzXIA0YRkOS/JM/yH+C/pY//p3XOWp6F+eAKdykrBUZZ
	 ZW3emvNOQCabDgA1CRrcH1m3eLE/g6F6bApBbxHhs4FIu0qxxmGhJCO+ThkV5O2WU94Xo
	 gHlngycgHvXGPvU2rFGheCyzduXW2pyx9Sk/DW2BJ8sEbSDwWsThz8fbTmnfIy162nT32
	 B2akiPYYumzcXZR8VOZzLeRTJx0xhQwMkipYigx/pVMsUE3jeUBZiE9vE7o6lTq1T56P2
	 yEEAz3BBrmudfp/imiaqEG/1EJ/O1QDBhDOYK3+MUKNwv4vZ7vSMW5qCprtK536+mZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GaIaA4obv1E4wpWrNDNebbJjtDi5JKBkZa5QfwFlLYU=;
	b=Vvy9SYFcX8hkrGQTGYg1+dScQfWwZnjQPkEh/NLhTj4eTjgCMN163ZP8QTh2PocAPPQL
	 NfMJR/JzuIoInt4OA1V8K+1C4WcBj9CC/rv9LwCG4XJ+95+crxlyL5QGa/TVHM/bI8cxH
	 34AGtfG9CiyxIOZoO22gLSRehhpXhd8OGsby0hDU8bbjfIyrVx6blELxYrkF0lGhYN1Wv
	 BixnCkBHk+4mHn2BkMg4VyErKYn4C761TopIlSRNHVJHzt9w/VMsXJOHmuprBRo4cqRXD
	 tvGoNhtWSq5MAwWgdc8btEFtEBfCbOfI5YL5YCt5IFND6rLAR8EgwOSmQSg7UgyqVXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ccNMv/QX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36784606A31F;
	Tue, 29 Dec 2026 08:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccNMv/QX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6A71F000D9;
	Tue, 29 Dec 2026 08:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532283;
	bh=GaIaA4obv1E4wpWrNDNebbJjtDi5JKBkZa5QfwFlLYU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ccNMv/QXcJ8jGbP04F2qti7Zf0HP4iytkkcgbDCarlChGvQhR4D5YpavTQvsZBzoz
	 ygibOeAjPFDzFNkAt7vv3GBzhCdeHxH29HE/IREDAOEptpARje7jHCNNi8EcsPnaJQ
	 t14rg4PfMz2SeiPoGTZOWy5+fZ855xZ5vBoducoSzJ+4Qt71xnHSPicGH9aHRfpF5v
	 y/k0eK5LNfOOv5/AjbB4XLmW5iwrs40/8DW3RdlVlNVeeH/EQx4y9novo1tlw9W/+1
	 VhsE2H/9lDmdmJDKg01b0kKVrR+p213EmGZRT+ilAYO9ZS4GY5gMmUh2o5pd8mqLNY
	 LkKkDvLMhwqWQ==
Date: Tue, 29 Dec 2026 10:17:58 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: nick.hirras@gmail.com, linux-input@vger.kernel.org,
	linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org,
	jikos@kernel.org, bentiss@kernel.org, andi.shyti@kernel.org,
	wenst@chromium.org
Subject: Re: [BUG] ACPI Chromebooks: probing an absent touchscreen powers off
 the fitted one (shared GPIOs), i2c_hid_acpi fails with -121
Message-ID: <20261229081758.GB2848@qnap.lan>
References: <179843212657.591534.2875498004648797609@gmail.com>
 <6c8d375d0d3ccad9a6c689935863fd2d@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <6c8d375d0d3ccad9a6c689935863fd2d@gmail.com>

Hi,

On Mon, Dec 28, 2026 at 09:43:34PM -0800, Dmitry Torokhov wrote:
> Hi Nick,
> 
> On Sun, Dec 27, 2026 at 10:28:46PM -0600, nick.hirras@gmail.com wrote:
> > On a Lenovo Flex 5i Chromebook (Google Taeko, brya, stock firmware) the
> > touchscreen does not work after boot. The firmware lists two alternative
> > touchscreens, and only one of them is fitted. Both ACPI nodes drive the
> > same enable and reset GPIOs from their power resources. When the driver
> > for the absent one gives up, the fitted one loses its power in the
> > middle of its own probe. That probe fails and is never tried again.
> ...
> > Earlier discussion
> > ------------------
> >
> > In 2021 the ChromeOS patch that honors "linux,probed" was posted here
> > [3]. Dmitry objected that the I2C core cannot power up and reset a
> > device properly, and that without the patch there would only be devices
> > in sysfs with no hardware behind them, which cause no problems [4].
> >
> > With shared GPIOs, probing such a device does cause a problem: it takes
> > the power from the one that is fitted. The ChromeOS tree still carries
> > the patch. It was reverted there and then restored in late 2024 [5].
> >
> > Questions
> > ---------
> >
> > Which way would you like to see this solved? I can think of these, and I
> > do not know the code well enough to choose:
> >
> > - an ACPI counterpart to the OF component prober
> >   (drivers/i2c/i2c-core-of-prober.c), which seems to address the same
> >   second-source problem on device tree machines,
> > - not probing "linux,probed" nodes on the same adapter in parallel, and
> >   trying the ones that failed again if none of the others was bound,
> > - honoring "linux,probed" as ChromeOS does, given the firmware that has
> >   already shipped.
> >
> > Probing one after the other would not be enough by itself. If the fitted
> > device is bound first, the absent one still cuts its power afterwards.
> 
> Thanks for the detailed report.
> 
> Coreboot did eventually switch from "probed" to runtime "detect", where
> firmware probes the bus itself and omits absent devices from the SSDT.
> Unfortunately, Taeko's shipped 14505.704.0 firmware predates the brya
> backport of that change, and older branches like volteer never received
> it, so there are still plenty of machines in the wild with this broken
> ACPI setup.
> 
> I still do not want to support "linux,probed" generically. Besides
> encouraging new boards to rely on it instead of fixing firmware, it is
> fragile. i2c_new_scanned_device() only works here because
> PowerResource._STA unconditionally returns 1, which causes
> acpi_device_init_power() to run _ON early at boot. Once _STA reports
> actual device state, scanning fails because the device is still powered
> off.
> 
> An ACPI counterpart to drivers/i2c/i2c-core-of-prober.c would not help
> with already-shipped tables because there is no clean way to tell which
> devices are mutually exclusive or share GPIOs; _STA returns 0x0f for all
> of them and the pins are hidden inside separate AML power resources.
> Serializing probes does not work either. As you noted, if the fitted
> device binds first, the absent one still cuts its power afterward. If
> the absent one runs first, its _OFF cuts power while ACPI still
> considers the fitted device to be in D0, so it never re-runs _ON.
> 
> We have historically worked around firmware bugs on shipped hardware, so
> I think a closed DMI quirk is probably the lesser of evils here. We can
> honor "linux,probed" via i2c_new_scanned_device() only for affected
> legacy Chromebook families matching DMI_BIOS_VENDOR "coreboot" and
> DMI_PRODUCT_FAMILY values like "Google_Brya", "Google_Volteer", and
> "Google_Dedede". We should log a FW_BUG notice and keep the list closed
> to newer platforms. Once firmware moves to "detect", "linux,probed"
> disappears from the SSDT anyway, so the quirk becomes a no-op on fixed
> firmware.
> 
> Mika, Andi, what do you think about scoping "linux,probed" behind a DMI
> quirk in drivers/acpi/x86/utils.c, something like below?

Works for me.

If it can be done without exporting the function even better (I would
just put it directly to i2c-core-acpi.c).

> 
> Thanks.
> 
> -- 
> Dmitry
> 
> diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
> --- a/drivers/acpi/x86/utils.c
> +++ b/drivers/acpi/x86/utils.c
> @@ -631,6 +631,47 @@ bool acpi_quirk_skip_acpi_ac_and_battery(void)
>  }
>  EXPORT_SYMBOL_GPL(acpi_quirk_skip_acpi_ac_and_battery);
>  
> +/*
> + * Legacy Chromebooks whose coreboot firmware does not detect I2C devices
> + * at boot list all second-source devices in the SSDT with a "linux,probed"
> + * property and shared GPIO power resources. Keep this list closed: newer
> + * boards must detect devices in firmware and only expose present ones.
> + */
> +static const struct dmi_system_id acpi_quirk_i2c_probe_dmi_ids[] = {
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_BIOS_VENDOR, "coreboot"),
> +			DMI_MATCH(DMI_PRODUCT_FAMILY, "Google_Brya"),
> +		},
> +	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_BIOS_VENDOR, "coreboot"),
> +			DMI_MATCH(DMI_PRODUCT_FAMILY, "Google_Volteer"),
> +		},
> +	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_BIOS_VENDOR, "coreboot"),
> +			DMI_MATCH(DMI_PRODUCT_FAMILY, "Google_Dedede"),
> +		},
> +	},
> +	{}
> +};
> +
> +bool acpi_quirk_i2c_client_needs_probe(const struct acpi_device *adev)
> +{
> +	if (acpi_dev_get_property(adev, "linux,probed", ACPI_TYPE_ANY, NULL))
> +		return false;
> +
> +	if (!dmi_check_system(acpi_quirk_i2c_probe_dmi_ids))
> +		return false;
> +
> +	pr_warn_once(FW_BUG "using legacy \"linux,probed\" I2C probing quirk\n");
> +	return true;
> +}
> +EXPORT_SYMBOL_GPL(acpi_quirk_i2c_client_needs_probe);
> +
>  /* This section provides a workaround for a specific x86 system
>   * which requires disabling of mwait to work correctly.
>   */
> diff --git a/drivers/i2c/i2c-core-acpi.c b/drivers/i2c/i2c-core-acpi.c
> --- a/drivers/i2c/i2c-core-acpi.c
> +++ b/drivers/i2c/i2c-core-acpi.c
> @@ -278,6 +278,8 @@ static void i2c_acpi_register_device(struct i2c_adapter *adapter,
>  				     struct acpi_device *adev,
>  				     struct i2c_board_info *info)
>  {
> +	struct i2c_client *client;
> +
>  	/*
>  	 * Skip registration on boards where the ACPI tables are
>  	 * known to contain bogus I2C devices.
> @@ -288,7 +290,15 @@ static void i2c_acpi_register_device(struct i2c_adapter *adapter,
>  	adev->power.flags.ignore_parent = true;
>  	acpi_device_set_enumerated(adev);
>  
> -	if (IS_ERR(i2c_new_client_device(adapter, info)))
> +	if (acpi_quirk_i2c_client_needs_probe(adev)) {
> +		const unsigned short addrs[] = { info->addr, I2C_CLIENT_END };
> +
> +		client = i2c_new_scanned_device(adapter, info, addrs, NULL);
> +	} else {
> +		client = i2c_new_client_device(adapter, info);
> +	}
> +
> +	if (IS_ERR(client))
>  		adev->power.flags.ignore_parent = false;
>  }
>  
> diff --git a/include/acpi/acpi_bus.h b/include/acpi/acpi_bus.h
> --- a/include/acpi/acpi_bus.h
> +++ b/include/acpi/acpi_bus.h
> @@ -721,6 +721,7 @@ int acpi_disable_wakeup_device_power(struct acpi_device *dev);
>  bool acpi_device_override_status(struct acpi_device *adev, unsigned long long *status);
>  bool acpi_quirk_skip_acpi_ac_and_battery(void);
>  int acpi_quirk_skip_serdev_enumeration(struct device *controller_parent, bool *skip);
> +bool acpi_quirk_i2c_client_needs_probe(const struct acpi_device *adev);
>  #else
>  static inline bool acpi_device_override_status(struct acpi_device *adev,
>  					       unsigned long long *status)
> @@ -737,6 +738,11 @@ acpi_quirk_skip_serdev_enumeration(struct device *controller_parent, bool *skip)
>  	*skip = false;
>  	return 0;
>  }
> +static inline bool
> +acpi_quirk_i2c_client_needs_probe(const struct acpi_device *adev)
> +{
> +	return false;
> +}
>  #endif
>  
>  #if IS_ENABLED(CONFIG_X86_ANDROID_TABLETS)
