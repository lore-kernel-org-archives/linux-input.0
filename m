Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639681;
	b=RvygKCBEm7SUD0xcKSnz0wCj24AvueUoW0WOIpWfmStBh+vcSupioVvKq7skav+og19n
	 4DninhuwsK/tT9Ed9PqvZi4ZAfJuB8D6AEttJWQWZN4BWA4NPuUBu82rIaZKMv7DGOqQU
	 PtWqNq+d+5jrUGYDvAdXH/QzdgOrY+OcwYE8bVhBiau0mVswzF1czHU86kjAd/QXr0irT
	 35CDq41tHZfKrdyMXyZg+EIrTLCt4BLXHvQGMkxHnRxin0cLFyuAGBr06g6Yv6nPcVVSS
	 qcSNqHpsXHRr4VstIbO+bRMIPJOvrc2u0C7ol7SB2cSkYL5blIBTh6sOHgxGhoURwpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639681;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/X+/BuwFSF24WRD4wlLpVkvNReuE+NDdN2WwHroK3To=;
	b=YPQBKVMXulpHCyPFwr2ZZFQ8FhSUf+E6rmt6RqC8NTDR8hanjELQ4J+at7JX76rutNhN
	 pm0zjXglUF8gbnE2jzHMtEnBGhnsfmx/HLmF0acAxJ6h9W29kXZVNx/9WpF7H+AejWCsZ
	 R14Veczl+OriOT6ltoK/lerr4bL0LIp2/AnmDZXLFPuyBeoX6ANWceVas1q+nGfTOWzBz
	 5IMW9AcZe0RHp3ZkegnjmuQ1Y8irsxfnKabxCyCbqDJQPhBZHyXJ3mE+PzW5Z82z7/Lb1
	 Uf4gAsl0R4mxfz/W2JgRHH1qL0tfvtN4gORyQHj4UF1Jo0GXmt1lJpIsrQjLkact3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dM62md4T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987ED606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 10:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dM62md4T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7021F00936;
	Mon,  7 Dec 2026 10:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639681;
	bh=/X+/BuwFSF24WRD4wlLpVkvNReuE+NDdN2WwHroK3To=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dM62md4TzRXvy/4fLrUx5OU2bDvnsfpvepZdt/wtQC/3ieVD/2vTUNWZVfR0TWiAq
	 oJlWmSY5IUkjb7G2MQ5uoYaxuinyuPVcWuNLPVI2l6K/c31buEGVy7kkWl0bGd28zG
	 f/F9nDpg79fWYh/jKn+8NkDEnvnWocX9Kxd5+z/lK6GYpQXwZAErCwQs45W+FKGq+N
	 AY+Cbe3fx/F9PVUbaBWbvbprhS3Dcnt4I+7NWhSSW9mvtQ3tXR4+gg/YrvipXYscDL
	 bP8O9gNUqJR3iGFC4u/BwZPsWrl4jLhAstJ6aRvXwGK9SL3OpGllxNGZHAR/HINHGy
	 quh5L4yC84Oiw==
Message-ID: <73a765a6-de0f-4e0e-af48-114f1df4c668@kernel.org>
Date: Mon, 7 Dec 2026 11:34:38 +0100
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
Subject: Re: [PATCH v1 1/1] i2c-hid: acpi-prp0001: Fix the OF ID table
 handling and related
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 =?UTF-8?B?6LCi6Ie06YKmIChYSUUgWmhpYmFuZyk=?= <Yeking@Red54.com>,
 linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
References: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On 7-Dec-26 10:24, Andy Shevchenko wrote:
> The driver has a messy approach on how to handle enumeration on
> ACPI based platforms via OF ID table. First of all, the of_match_ptr()
> is a cargo cult which is not needed. Sashiko was even right in the
> assumption to drop it completely but the author went with a comment
> to shut Sashiko up with unclear reason why. Moreover, the header
> inclusion section is a mess, which needs to be fixed in order to
> have ACPI and device property APIs available. Fix all this here.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans




> ---
> 
> I'm truly do not understand what the problem with i2c-hid-of.c to incorporate
> this "driver" as a whole? Since i2c-hid-of is already FW agnostic, there is
> nothing wrong to handle the quirk for ACPI there. Perhaps the problem is the
> name of the i2c-hid-of?
> 
> Yes, I briefly read the discussion and I'm surprised we have this ugly "driver"
> to begin with. Like Hans told in the first messages that expanding i2c-hid-of is
> least ugly solution.
> 
> Cc: Hans de Goede <hansg@kernel.org>
> Cc: =?UTF-8?B?6LCi6Ie06YKmIChYSUUgWmhpYmFuZyk=?= <Yeking@Red54.com>
> 
>  drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c | 20 ++++++++------------
>  1 file changed, 8 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c b/drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c
> index d2cf4714ae7f..f92e3da35c92 100644
> --- a/drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c
> +++ b/drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c
> @@ -10,11 +10,15 @@
>   * Copyright (C) 2026 谢致邦 (XIE Zhibang) <Yeking@Red54.com>
>   */
>  
> +#include <linux/acpi.h>
>  #include <linux/delay.h>
> -#include <linux/device.h>
> +#include <linux/device/driver.h>
> +#include <linux/dev_printk.h>
> +#include <linux/errno.h>
>  #include <linux/i2c.h>
>  #include <linux/module.h>
> -#include <linux/of.h>
> +#include <linux/property.h>
> +#include <linux/types.h>
>  
>  #include "i2c-hid.h"
>  #include "i2c-hid-acpi.h"
> @@ -67,7 +71,7 @@ static int i2c_hid_acpi_prp0001_probe(struct i2c_client *client)
>  
>  static const struct of_device_id i2c_hid_acpi_prp0001_of_match[] = {
>  	{ .compatible = "hid-over-i2c" },
> -	{},
> +	{ }
>  };
>  MODULE_DEVICE_TABLE(of, i2c_hid_acpi_prp0001_of_match);
>  
> @@ -82,21 +86,13 @@ static struct i2c_driver i2c_hid_acpi_prp0001_driver = {
>  		.name	= "i2c_hid_acpi_prp0001",
>  		.pm	= &i2c_hid_core_pm,
>  		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
> -		/*
> -		 * of_match_ptr() makes this NULL when CONFIG_OF=n, but that's
> -		 * fine: the I2C id_table with "hid-over-i2c" handles matching
> -		 * via client->name (set by acpi_set_modalias() from the _DSD
> -		 * compatible property).
> -		 */
> -		.of_match_table = of_match_ptr(i2c_hid_acpi_prp0001_of_match),
> +		.of_match_table = i2c_hid_acpi_prp0001_of_match,
>  	},
> -
>  	.probe		= i2c_hid_acpi_prp0001_probe,
>  	.remove		= i2c_hid_core_remove,
>  	.shutdown	= i2c_hid_core_shutdown,
>  	.id_table	= i2c_hid_acpi_prp0001_id,
>  };
> -
>  module_i2c_driver(i2c_hid_acpi_prp0001_driver);
>  
>  MODULE_DESCRIPTION("HID over I2C driver for PRP0001 devices missing hid-descr-addr");

