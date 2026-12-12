Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100749;
	b=NJp6djM6TfudEZHnqv/86UweI0JQ3jeKF208ZptmE6JaCF42RL5r9XzHAwiAlUtqSK4K
	 UI63GMrjRIUUyx5Au4OFaMEoXZbNRWWqpalt5o9ZWLG8ezLhHNW3PsisKmXKp1Qsk0/Ns
	 spKXXFigmr+2kJF+rtuj/1Z7zNsgzPJ8U6ymHyJFVlYc4le6uHuQbRVt8ow8SPayTUd9C
	 Q7Y/HjuFusiFhO3dyEtvwIIlsTzZLUudpA14AtZz5cNhsYW3Afazx1z22gMbjCSPGEly5
	 Ln5lWFb93N5PaGI2xnFsNqosWT6yfbRYlLro+urABLR4VdQJEbnVQsxT5LDVOPpEemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100749;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=oInijxdJA4bcJx/7AGcXZ5/cU/scHcpMQ2lyxl57t+o=;
	b=eQ+f9X171rW6KYDG4VLzXxDuqQaVqE78DOqiW3EVUDOS0cKVv7NqXeDT0E3/pkWQeAAs
	 RHU8RQoKuAeTH8aDP8nnIXXmo19xAprxi/fQpLcsOm2eocakycP6HX21M/MF43vKfHin6
	 x5apbKZG9ebqNUKvzTsZ7Ba8q8LxfhLFpGcrFTXICAYtx6EpnrvezObYEq/spYKuvFX2N
	 DOnn/4Mm1ewRCQEaS0qJZWx6uUbIlZ+CZiJlbX3gwnNR+v0fugG6dRfx24lVcQ9UUkhXE
	 2FziT/Y8kfvTXVJrYMviRoexSuPcVGscxvMkZs8wbC4sxLquih0Pj345LT0fSoRd4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=loH49Xzp;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C7C606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 18:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=loH49Xzp
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id cNalxd2luV16IcRzvxUogy; Sat, 12 Dec 2026 18:39:07 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRzvxt22lZHbucRzvxaAsa; Sat, 12 Dec 2026 18:39:07 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1d94cb
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=y6zEZmO02S_C3t9d6lkA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=oInijxdJA4bcJx/7AGcXZ5/cU/scHcpMQ2lyxl57t+o=; b=loH49Xzpto8v
	mj6O5YpsBPSU1KZmn+SvARExQ6cucoQDSKZZrrnLqcpVHqIa5HL+VL/Wu/Fw98Xbw5BGhQKB04pIC
	sOsghQ909exPyPXhL6f3UvSLplsjKg3Hkbfza8MHEKMfNAmeeHCLGjTaJb7B0DhxFp+FlQ8AeBVZ0
	QYv0rW4VvJ0oq6MSij7TMbOVVfVboZwS+8qKSfqVSH2cN1Jgel8Qs4C6FHbP8d7Gu237oOscqUrq4
	+fUHEvuRWaGaIiwWe4wuz98m0JWB+Nafe3kj1AuX2aPpdlJQ1ljOtyVbrjqBBF/uk56il7jnxO3pu
	HI9UG2hu4n7V08M/ZWXiQg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51130)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRzv-00000001q9b-0p7T;
	Sun, 13 Dec 2026 00:09:07 +0530
Message-ID: <11302a37-041e-4704-a787-4f297b9e6814@roeck-us.net>
Date: Sat, 12 Dec 2026 10:39:06 -0800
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
Subject: Re: [PATCH] hwmon: (acer-aspire14-ec) Add platform profile support
To: Ethan Jimmy <duhxu0@gmail.com>, linux-hwmon@vger.kernel.org
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212182654.221643-1-duhxu0@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261212182654.221643-1-duhxu0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcRzv-00000001q9b-0p7T
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:51130
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 76
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJc3wM6qn1uMbLvcoR2KZEUtCySxcYqtd8Tk/FrSg010jW1gvwOmqHsFjK6W26MKaTZtGFHfEu5p8e3NZJ0bT4KvMHS15ZsOYjWKGnNpbKxFSxDdzL8P
 Hp89PkB+KegOQLJRS6yEeEivOsPrNq2LZ3kIiKDcqP2Ahu/P3iG2UqMbpqIL1cpfY8HjSGDE5nkdRk2XJ3ytCRgz1ia2rST94nDVpfW3NLuZ/QPrUesY96uC

On 12/12/26 10:26, Ethan Jimmy wrote:
> The embedded controller has a performance profile setting that selects
> the firmware fan curves. The EC reports one of three modes: silent,
> normal or performance.
> 
> Register a platform profile handler with quiet, balanced and
> performance profiles, mapped to those modes. Reading the profile sends
> a GET command for the performance mode; writing it sends a SET command
> with the mode as argument.
> 
> Fan and profile access both talk to the EC with a SET_REPORT followed
> by a GET_REPORT, and their callbacks can run concurrently. Move the
> exchange into a shared helper and serialize it with a mutex.
> 
> The new code depends on ACPI, so add that dependency and select
> ACPI_PLATFORM_PROFILE.
> 
> Runtime tested on an Acer Aspire A14-52MT.
> 
> Signed-off-by: Ethan Jimmy <duhxu0@gmail.com>
> ---
>   Documentation/hwmon/acer-aspire14-ec.rst |  30 ++++-
>   drivers/hwmon/Kconfig                    |   8 +-
>   drivers/hwmon/acer-aspire14-ec.c         | 139 +++++++++++++++++++++--
>   3 files changed, 164 insertions(+), 13 deletions(-)
> 
> diff --git a/Documentation/hwmon/acer-aspire14-ec.rst b/Documentation/hwmon/acer-aspire14-ec.rst
> index 73acfb181c39..fd81b441cba6 100644
> --- a/Documentation/hwmon/acer-aspire14-ec.rst
> +++ b/Documentation/hwmon/acer-aspire14-ec.rst
> @@ -28,7 +28,35 @@ Aspire A14-52M and A14-52MT this driver provides both the keyboard and
>   the fan sensor.
>   
>   Fan speed is reported in RPM through the standard hwmon attribute
> -``fan1_input``. The driver does not change fan speed.
> +``fan1_input``. The driver does not set fan speed directly.
> +
> +The driver also exposes the performance profile of the embedded
> +controller as a platform profile handler. The available profiles are
> +``quiet``, ``balanced`` and ``performance``, mapped to the EC's
> +``silent``, ``normal`` and ``performance`` modes. The mode selects the
> +firmware fan curves used by the EC.
> +
> +Platform profile
> +----------------
> +
> +The handler is registered as a platform profile class device named
> +``acer-aspire14-ec``. Its ``choices`` attribute lists the supported
> +profiles and its ``profile`` attribute reads or changes the active
> +one::
> +
> +  /sys/class/platform-profile/platform-profile-X/choices
> +  /sys/class/platform-profile/platform-profile-X/profile
> +
> +The platform profile core also exposes the registered handlers
> +through the ACPI interface::
> +
> +  /sys/firmware/acpi/platform_profile_choices
> +  /sys/firmware/acpi/platform_profile
> +
> +When more than one handler is registered, the ACPI interface only
> +lists the profiles common to all of them, and shows ``custom`` while
> +they are set to different profiles. See
> +Documentation/userspace-api/sysfs-platform_profile.rst for details.
>   
>   Sysfs entries
>   -------------
> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index cd1478ada259..287f8dcb2465 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -68,11 +68,13 @@ config SENSORS_ABITUGURU3
>   	  will be called abituguru3.
>   
>   config SENSORS_ACER_ASPIRE14_EC
> -	tristate "Acer Aspire 14 AI EC fan sensor"
> +	tristate "Acer Aspire 14 AI EC fan sensor and performance profile"
>   	depends on HID
>   	depends on X86 || COMPILE_TEST
>   	depends on DMI || COMPILE_TEST
>   	depends on I2C_HID_ACPI || I2C_HID_OF || COMPILE_TEST
> +	depends on ACPI
> +	select ACPI_PLATFORM_PROFILE
>   	help
>   	  If you say yes here you get support for reading the fan
>   	  speed from the embedded controller on the Acer Aspire 14 AI
> @@ -80,6 +82,10 @@ config SENSORS_ACER_ASPIRE14_EC
>   	  device (vendor 0x1025, product 0x174b) that also provides the
>   	  keyboard. Fan speed is read-only.
>   
> +	  The embedded controller also provides the performance profile
> +	  (quiet, balanced or performance), which selects the firmware
> +	  fan curves.
> +
>   	  The same product id is used by other Acer keyboards. This driver
>   	  registers only on the Aspire A14-52M and A14-52MT, where it also
>   	  provides the keyboard. Other machines stay with hid-generic.
> diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire14-ec.c
> index 58a60f1c6d4d..d3ccffcb6251 100644
> --- a/drivers/hwmon/acer-aspire14-ec.c
> +++ b/drivers/hwmon/acer-aspire14-ec.c
> @@ -13,10 +13,13 @@
>    * reply carries a little-endian status word, command id, and RPM.
>    */
>   
> +#include <linux/bitops.h>
>   #include <linux/dmi.h>
>   #include <linux/hid.h>
>   #include <linux/hwmon.h>
>   #include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_profile.h>
>   #include <linux/string.h>
>   #include <linux/unaligned.h>
>   
> @@ -24,30 +27,39 @@
>   #define ACER_ASPIRE14_PID 0x174b
>   #define ACER_ASPIRE14_REPORT_ID 0xa0
>   #define ACER_ASPIRE14_PREFIX 0xa0
> -#define ACER_ASPIRE14_CMD_MARK 0x02
>   #define ACER_ASPIRE14_RPM_OFFSET 8
>   #define ACER_ASPIRE14_MIN_REPLY (ACER_ASPIRE14_RPM_OFFSET + sizeof(u16))
>   #define ACER_ASPIRE14_STATUS_OK 0xe000
> +#define ACER_ASPIRE14_CMD_PERF_MODE 0x0001
>   #define ACER_ASPIRE14_CMD_FAN_RPM 0x0008
>   
> +#define ACER_ASPIRE14_OP_SET 0x01
> +#define ACER_ASPIRE14_OP_GET 0x02
> +#define ACER_ASPIRE14_FAN_TACH 0x02
> +
> +#define ACER_ASPIRE14_MODE_PERFORMANCE 0x00
> +#define ACER_ASPIRE14_MODE_NORMAL 0x01
> +#define ACER_ASPIRE14_MODE_SILENT 0x02
> +
>   struct acer_aspire14_data {
>   	struct hid_device *hdev;
>   	struct device *hwmon_dev;
> +	struct mutex lock;	/* prevents concurrent fan and profile requests */

I do not see why this can not use the hwmon subsystem lock.
Either explain or use it.

Thanks,
Guenter

