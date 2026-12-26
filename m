Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297658;
	b=ajWi8O6gGvOCvYgB3SyAo7zCk9qBCsqicSUde6dwVd10/NpYVNrwHV9ZmHbGUNJc9JFQ
	 xbe1CVTAJBXbSTXS8bFGaLid5Ij2EgAnPnKPOhrUjETfbDIUIZXd9YOazk7d7hbYJ5ev0
	 Y6KAxCP7ahiTtbJq0YgZId9AXh0Zou1+sLcn5u9vVzN2LNARg80Z2Lkc9JJi353Yga6J+
	 8iSyLaFn68qESeVPxjgPqW5u1CQKW0zROa4BHDaYVZBknKlCTnV7TGdmBvG0dXUpcJKe/
	 BD2b8lY4fAZZGIqJXoGLgyduKX0kJvgjfWHMBqmCBC8boluPKvyu7zbfkKTwms1cgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297658;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VupyYkAbowgF43RkQT8U/Qe5apqVI+skjaecJWB2lu4=;
	b=N7aELnbl6qweJLIP+RR6mNOBDfFL0VwtA9BwWfiOOc9fwnwlHxKYdiPtx83xGgLo+YSO
	 3ZzxjiigQRLcKCmXA7QNZsQcz6saD0EBp6LOZS9Wj4tgeV8i5YIBPHVPPiBNxq9EPfebq
	 Ar3uwCv9P0em8IjckitCHLqI9SVgjApvLmTfasWnSakQOh+t1DFOFZiTlrIA33Us2MJ2r
	 fkiuYnBqVtlfIUuSEq48Fv1aEYLHdaxp2neGDiNVQmpbzZ0W+DWGhydALzGXnhp4+u5ad
	 /N5Zz3H0ZXtICy6dNq2j1S6Cmz2gtQ8UdYoUmM7ERHQKjROFI0KRBSPlTRk0w/sSFRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONwJWYir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E853A606A326;
	Sat, 26 Dec 2026 15:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONwJWYir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8531F000DE;
	Sat, 26 Dec 2026 15:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798297657;
	bh=VupyYkAbowgF43RkQT8U/Qe5apqVI+skjaecJWB2lu4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ONwJWYiroNEjyzSoN9K5OGMr2ilMbZen6l5accc1EB+eX012iF1bEGyBtGbsOufSy
	 X0aWb871+9N11UiwYyKZBvQt7xWijh+6/p/Su+AmSnSKqghHJILqLPaZnTEGykdl4y
	 6lTVYGArQxC+S0K+N+eg0NrmYHDSuqkJSmQSgHa1XbezkyBA/OTAm+11mbK6W7ngTm
	 jJuYO0dBM4RrXXtTH307dtO7bNwjOK+3HOIdl4+0D64lwsK2Dfj8zeJXEiQEZL6rMV
	 1IxxGt37zzrDJy+8s2LEvyvufSFasvZdI2Mkj13EpjTRUtRKsLsPCsSb2QChJ/lx3n
	 Nl6p3dx3ftJVA==
Message-ID: <f96f3a60-9bb0-44eb-9ab4-ca9d9a3434a6@kernel.org>
Date: Sat, 26 Dec 2026 16:07:34 +0100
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
Subject: Re: [PATCH] platform/x86: touchscreen_dmi: Add info for the Chuwi Hi8
 (CWI513) with ICN8505
To: Jasper Firth <jasper.m.f@hotmail.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-input@vger.kernel.org, platform-driver-x86@vger.kernel.org
References: <SYYP282MB17434BFA758F388A047F3997DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <SYYP282MB17434BFA758F388A047F3997DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 26-Dec-26 14:04, Jasper Firth wrote:
> Some Chuwi Hi8 tablets with model number CWI513 have a ChipOne ICN8505
> touchscreen, ACPI _HID "CHPN0001" and _SUB "HAMP0001", and a BIOS
> (American Megatrends 5.11, dated 05/21/2016) whose DMI sys_vendor and
> product_name are both "Default string".
> 
> The touchscreen works after boot, because the UEFI has loaded its
> firmware by then. Suspend puts the controller in hibernate mode and it
> loses that firmware, so chipone_icn8505 has to upload it again on
> resume. It asks for chipone/icn8505-HAMP0001.fw, which is not in
> linux-firmware, and the touchscreen stays dead until the next reboot.
> 
> The firmware is embedded in the UEFI's I2cHid driver. It is
> byte-for-byte the one already listed for the Chuwi Vi8 Plus, only the
> name asked for differs. Add an entry for it, so that
> firmware_request_platform() can find it.
> 
> Match on board_vendor, board_name and the BIOS date, as the existing
> bytcr_rt5651 quirk for this tablet does.
> 
> Checked with efi=debug on such a unit: the firmware is in an EFI boot
> services code region, 8-byte aligned, and its SHA-256 matches. With this
> patch on 6.18.70, and no firmware file in /lib/firmware, the touchscreen
> works again after suspend.
> 
> Signed-off-by: Jasper Firth <jasper.m.f@hotmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans




> ---
> The problem was diagnosed with the help of an AI coding assistant, Claude
> Opus 5.6, which also wrote the patch and drafted its changelog. I tested
> the result on my tablet.
> ---
>  drivers/platform/x86/touchscreen_dmi.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
> 
> diff --git a/drivers/platform/x86/touchscreen_dmi.c b/drivers/platform/x86/touchscreen_dmi.c
> index 606bdbb4d..b15908b92 100644
> --- a/drivers/platform/x86/touchscreen_dmi.c
> +++ b/drivers/platform/x86/touchscreen_dmi.c
> @@ -85,6 +85,18 @@ static const struct ts_dmi_data chuwi_hi8_air_data = {
>  	.properties	= chuwi_hi8_air_props,
>  };
>  
> +static const struct ts_dmi_data chuwi_hi8_cwi513_data = {
> +	.embedded_fw = {
> +		.name	= "chipone/icn8505-HAMP0001.fw",
> +		.prefix = { 0xb0, 0x07, 0x00, 0x00, 0xe4, 0x07, 0x00, 0x00 },
> +		.length	= 35012,
> +		.sha256	= { 0x93, 0xe5, 0x49, 0xe0, 0xb6, 0xa2, 0xb4, 0xb3,
> +			    0x88, 0x96, 0x34, 0x97, 0x5e, 0xa8, 0x13, 0x78,
> +			    0x72, 0x98, 0xb8, 0x29, 0xeb, 0x5c, 0xa7, 0xf1,
> +			    0x25, 0x13, 0x43, 0xf4, 0x30, 0x7c, 0xfc, 0x7c },
> +	},
> +};
> +
>  static const struct property_entry chuwi_hi8_pro_props[] = {
>  	PROPERTY_ENTRY_U32("touchscreen-min-x", 6),
>  	PROPERTY_ENTRY_U32("touchscreen-min-y", 3),
> @@ -1180,6 +1192,16 @@ const struct dmi_system_id touchscreen_dmi_table[] = {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "X1D3_C806N"),
>  		},
>  	},
> +	{
> +		/* Chuwi Hi8 (CWI513) with a BIOS using generic DMI strings */
> +		.driver_data = (void *)&chuwi_hi8_cwi513_data,
> +		.matches = {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "Hampoo"),
> +			DMI_MATCH(DMI_BOARD_NAME, "Cherry Trail CR"),
> +			/* Above matches are too generic, add bios-date match */
> +			DMI_MATCH(DMI_BIOS_DATE, "05/21/2016"),
> +		},
> +	},
>  	{
>  		/* Chuwi Hi10 Air */
>  		.driver_data = (void *)&chuwi_hi10_air_data,
> 
> ---
> base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
> change-id: 20261226-hi8-touch-2029dd88587e
> 
> Best regards,
> --  
> Jasper Firth <jasper.m.f@hotmail.com>

