Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720722;
	b=qPVRzgrzAY5iV+dqdyCwtRyLzum4ebx83bmGJf7k01GW6MrVfBAq0HSMd49jraRNleBv
	 svzXUC3TEZqWf5JVBEii2oaiSLrNCiKq4GaoS7iXDeGsfmS+8WgVW01k5HcMYvPCERwQy
	 FKLo1dZTn2u6Y5DU6w+mYUq0E0yhPJLKs4ikovIpfyQIbFcOfxviyBgeRIET5b20+HAPd
	 8/2YtrFVPw8OO6ZUXAjrxg/EO4IsxMZuE4jMjQ/Cduu6F2zqVI6Rq0+FsCmNTPei1+A+i
	 bgqawRxRbaOKDmpfyMKU3lQolSbG8+eOoojIDJLzjZ00CnWCueaOHro6tw1uRTAPB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720722;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rqFL1eAdA24BZfWaN5Fmt6W/OAgg1krSDtIlWhyFJF8=;
	b=iTLoqTchHsWPkFiX6HApX5vQPOnZuR4wkeLKnotdi5fnsfk7ZE4JtXL6QirjUF/H+mkj
	 SmaXBFcVmMVqd9U5D9prTv/FQvWfY/HByEzuSGZ83ruA+ChhUZybWIHF6X6fRQRt5QbQ3
	 qXMc2bI2ExJm5puVQm8hw1B+cWBw0aoEtLbE3VzcZKYofrVWu9ld9lJ+XMGZgwtwv6UOg
	 ZvuJAjuMriaznT8Z5n+iY05Az5kQfL1EexndsE0QxcDoPJYV300A+XhMNTZEn1OjYy4+y
	 H8I0jdw6JszIzH0jD4afu4ZIVakgIbVmXkIMgJXO18UuFBO4QmczKO0krFrt/ppFy/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXrpXquf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDCE606A338
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 09:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXrpXquf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FCD11F00A17;
	Tue,  8 Dec 2026 09:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720722;
	bh=rqFL1eAdA24BZfWaN5Fmt6W/OAgg1krSDtIlWhyFJF8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BXrpXqufkQ/OfaWssgSu0JwpUjPUjRXSlqgHVTPPxx3Y7B5Vird/ruFbozVbRWrP/
	 XkFRLVjUEGr4205LSOapH5hcx2Jt3PRumMbN2O//XK+3Ebd+US7bzSnPHbtN06nENp
	 W3mxvlulyes/28ejjh90dsCHygWIxgz+6mgu4ISotP9udXxNfbTczXTUUn7Zv4mhRZ
	 /zVovHgxhxB4itz6B4spJvHxRtxi85r4cydHgwbji5hJEeximm1b28uaHEC54XGCOH
	 a0xEOXmsxtUutNPiyqnNh82lKHniZd7xWh8j9yYIthFyqN/DxJ7sKCl09qJMWZ+N1d
	 vINxDA5VKXtfg==
Message-ID: <daa86190-c990-4a59-95bf-6ce986cc4705@kernel.org>
Date: Tue, 8 Dec 2026 10:05:18 +0100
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
Subject: Re: [PATCH v3] Input: atkbd - skip deactivate for all HONOR laptops
To: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Rey Sky <2649730335git@gmail.com>,
 stable@kernel.org, zhanjun@uniontech.com, Mingcong Bai <jeffbai@aosc.io>,
 Kexy Biscuit <kexybiscuit@aosc.io>, kernel@uniontech.com,
 Donglin Lyu <donglin_lyu@outlook.com>
References: <20261208-honor-v3-1-a98dd1ba78e9@linux.dev>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208-honor-v3-1-a98dd1ba78e9@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 04:47, Cryolitia PukNgae wrote:
> Several HONOR laptops require the atkbd_deactivate_fixup quirk for
> their internal keyboards to work. In addition to the already quirked
> BCC-N, FMB-P and ZQC-P models, the same issue has now been reported
> on the XWC-P (HONOR MagicBook Pro 16 2026).
> 
> So far, no HONOR laptop has been found that does not require this
> quirk. Since deactivating the keyboard during probe is not strictly
> necessary, replace the model-specific HONOR entries with a single
> vendor-wide quirk instead of adding individual models as they are
> reported.
> 
> Fixes: 9cf6e24c9fbf17e52de9fff07f12be7565ea6d61 ("Input: atkbd - do not skip atkbd_deactivate() when skipping ATKBD_CMD_GETID")
> Tested-by: Rey Sky <2649730335git@gmail.com> # XWC-P
> Cc: stable@kernel.org
> Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
> Cc: zhanjun@uniontech.com
> Cc: Mingcong Bai <jeffbai@aosc.io>
> Cc: Kexy Biscuit <kexybiscuit@aosc.io>
> Cc: kernel@uniontech.com
> Cc: Donglin Lyu <donglin_lyu@outlook.com>
> ---
> Changes in v3:
> - Skip deactivate for all HONOR laptops instead of adding new one
> - Link to v2: https://patch.msgid.link/20261207-honor-v2-1-cfb8cc88b8ea@linux.dev
> 
> Changes in v2:
> - oversight
> - Link to v1: https://patch.msgid.link/20261207-honor-v1-1-bec5533ede5d@linux.dev
> 
> To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> To: Hans de Goede <hansg@kernel.org>
> Cc: linux-input@vger.kernel.org
> ---
>  drivers/input/keyboard/atkbd.c | 16 ----------------
>  1 file changed, 16 deletions(-)
> 
> diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
> index 019cfa8553f9..87ba5f79ff6e 100644
> --- a/drivers/input/keyboard/atkbd.c
> +++ b/drivers/input/keyboard/atkbd.c
> @@ -1908,22 +1908,6 @@ static const struct dmi_system_id atkbd_dmi_quirk_table[] __initconst = {
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
> -			DMI_MATCH(DMI_PRODUCT_NAME, "BCC-N"),
> -		},
> -		.callback = atkbd_deactivate_fixup,
> -	},
> -	{
> -		.matches = {
> -			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
> -			DMI_MATCH(DMI_PRODUCT_NAME, "FMB-P"),
> -		},
> -		.callback = atkbd_deactivate_fixup,
> -	},
> -	{
> -		/* HONOR MagicBook Pro 14 2026 */
> -		.matches = {
> -			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
> -			DMI_MATCH(DMI_PRODUCT_NAME, "ZQC-P"),
>  		},
>  		.callback = atkbd_deactivate_fixup,
>  	},
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261207-honor-e8d133610653
> 
> Best regards,
> --  
> Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

