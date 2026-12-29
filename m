Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551804;
	b=ejiIKUyY+10xe4ljPCloDzd1GYphF2L1evV0hOBbxaw5DKM9kd+usAdkk1DEgOuKM/PP
	 YBFosyWZ/N7AixE92HywGUGW32ow3tbyRpXsQI1dPsvgR0/s4PQHNbM+if0huSepKATzY
	 5y6nzukTeg+12uLrhshGRzFMgrNSCOwxy2wNqnrLATeSCJbaYrBI92y6ZGirKIWs3SnQT
	 3KeY9iH5EJE0LHJ+aDH4YjWH833oVQp4Cd28ZjDzdKUaovlWVfTEDTRqSsfVp6HIUzXiR
	 dd1wVI88cydznmjJZcvLLDRsqe44WjObDdzy7KqSdQbA76Jfr0qkP/RuO85ZWUusMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551804;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Zd5w7pYzzNeA1dEQuTnfGbZnG12Nj+IzEGeTUIVw3KI=;
	b=t9jF+OPl2YrtNF1uIwBjvJKifjelCczJ13jBkNtn/nb8Qp7LYoa8Hj9veM9trtbFUNaj
	 izDUAT1JXPosYOmCLuUlupzZ1W8y45UHvuaWqnHZYq6q2w77gVS7GbqeLwaOgw9JMgjN+
	 cIciI4JxCOCuZ/HCDfhrBCo/ndJHc9P53rnnMiaxKAmXsZOMwSG0SRe/rRjFp01IEPTHt
	 sEbDd4/b+MZYNslvJ4mnMuGmK1kw2KlNUcAWIIkGiB/QKzuKAwCgYP3sFSUwLsiPykoIv
	 /gEEjQ9nK6vB4Cl2QBWxd5pguqnlgaQPKrJinLEIaizGOMkCnG/jvQhfGsPR+vodL7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=m+mBlQbJ;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0EE606A31F;
	Tue, 29 Dec 2026 13:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=m+mBlQbJ
Received: from [11.0.0.10] (unknown [11.0.0.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 18C8953403B0;
	Tue, 29 Dec 2026 14:43:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1798551792;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=Zd5w7pYzzNeA1dEQuTnfGbZnG12Nj+IzEGeTUIVw3KI=;
	b=m+mBlQbJeEg2o7Y8U9t/gfDmYpVP8qPHpbKFgTE2Vm6A9H9h1tD3Eh8m14MKM6+hU5vqni
	S275wTCeYPK5xDL7YNeZDaKxPyJ9RwQZqtOip40f/iEIomojdfmTpdVrsLZf8uNfUSxghU
	3qwOt+/V5Q9i+JSgFLMAm3kB6cfaF2s=
Message-ID: <48a48427-68a9-48fd-8370-ce74cb660fdc@ixit.cz>
Date: Tue, 29 Dec 2026 14:43:11 +0100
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
Subject: Re: [PATCH 1/1] Input: rmi_i2c: introduce reset GPIO handling
To: Felix Kaechele <felix@kaechele.ca>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20250210050220.634497-1-felix@kaechele.ca>
 <20250210050220.634497-2-felix@kaechele.ca>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20250210050220.634497-2-felix@kaechele.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/02/2025 06:02, Felix Kaechele wrote:
> Implement reset GPIO handling logic for the rmi_i2c driver. This logic
> is required for some mobile devices to successfully initialize the touch
> controller.
> 
> The timings for the assertion of the reset GPIO were derived from the
> GPLv2+ licensed synaptics-dsx-v2.1 vendor driver release and research I
> conducted into downstream device tree sources. Values of 10ms to 20ms
> are commonly found.

Hi Felix,

few nits:

IMHO this type of change is license relevant, there is no algorithm which you 
extracting, thus irrelevant part of the message.

> 
> Tested-On: Motorola Moto G5 Plus (XT1685 "potter")
> 
> Signed-off-by: Felix Kaechele <felix@kaechele.ca>
> ---
>   drivers/input/rmi4/rmi_driver.c |  1 -
>   drivers/input/rmi4/rmi_driver.h |  2 ++
>   drivers/input/rmi4/rmi_i2c.c    | 23 +++++++++++++++++++++++
>   3 files changed, 25 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/input/rmi4/rmi_driver.c b/drivers/input/rmi4/rmi_driver.c
> index 2168b6cd7167..ff6aed6a11c1 100644
> --- a/drivers/input/rmi4/rmi_driver.c
> +++ b/drivers/input/rmi4/rmi_driver.c
> @@ -30,7 +30,6 @@
>   #define RMI4_PAGE_MASK 0xFF00
>   
>   #define RMI_DEVICE_RESET_CMD	0x01
> -#define DEFAULT_RESET_DELAY_MS	100

^

>   
>   void rmi_free_function_list(struct rmi_device *rmi_dev)
>   {
> diff --git a/drivers/input/rmi4/rmi_driver.h b/drivers/input/rmi4/rmi_driver.h
> index 3bfe9013043e..e01453bd680f 100644
> --- a/drivers/input/rmi4/rmi_driver.h
> +++ b/drivers/input/rmi4/rmi_driver.h
> @@ -16,6 +16,8 @@
>   #define SYNAPTICS_INPUT_DEVICE_NAME "Synaptics RMI4 Touch Sensor"
>   #define SYNAPTICS_VENDOR_ID 0x06cb
>   
> +#define DEFAULT_RESET_DELAY_MS	100
> +

No need to move existing define, if you want to do that, do it in followup cleanup.

>   #define GROUP(_attrs) { \
>   	.attrs = _attrs,  \
>   }
> diff --git a/drivers/input/rmi4/rmi_i2c.c b/drivers/input/rmi4/rmi_i2c.c
> index 3c0c5fd44702..beff566ca2c8 100644
> --- a/drivers/input/rmi4/rmi_i2c.c
> +++ b/drivers/input/rmi4/rmi_i2c.c
> @@ -4,6 +4,7 @@
>    * Copyright (c) 2011 Unixphere
>    */
>   
> +#include <linux/gpio/consumer.h>
>   #include <linux/i2c.h>
>   #include <linux/rmi.h>
>   #include <linux/of.h>
> @@ -26,7 +27,9 @@
>    * @tx_buf_size: Size of the buffer
>    *
>    * @supplies: Array of voltage regulators
> + * @reset_gpio: Reference to the reset GPIO
>    * @startup_delay: Milliseconds to pause after powering up the regulators
> + * @reset_delay: Milliseconds to pause after resetting the device
>    */
>   struct rmi_i2c_xport {
>   	struct rmi_transport_dev xport;
> @@ -39,7 +42,9 @@ struct rmi_i2c_xport {
>   	size_t tx_buf_size;
>   
>   	struct regulator_bulk_data supplies[2];
> +	struct gpio_desc *reset_gpio;
>   	u32 startup_delay;
> +	u32 reset_delay;
>   };
>   
>   #define RMI_PAGE_SELECT_REGISTER 0xff
> @@ -227,6 +232,15 @@ static int rmi_i2c_probe(struct i2c_client *client)
>   		return -ENODEV;
>   	}
>   
> +	rmi_i2c->reset_gpio = devm_gpiod_get_optional(&client->dev, "reset",
> +						      GPIOD_OUT_HIGH);
> +	if (IS_ERR(rmi_i2c->reset_gpio)) {
> +		error = PTR_ERR(rmi_i2c->reset_gpio);
> +		dev_err(&client->dev, "failed to get reset GPIO: %d\n", error);
> +		return error;

replace with return dev_err_probe...

Thank you
David
