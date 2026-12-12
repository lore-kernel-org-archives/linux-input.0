Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106299;
	b=I+vh93dkAQWPmDF+nTlJwGNsRPibIZDHPP0BjaZnPIpkCPVwgyN95wEZp5wYQPXZsxbh
	 WzzrtlqV2fl6gXvAkqmOk3OXWZs9nmJVwhfszLtSHGgqd30H4fT5jJTfexJfYTvCbuFU9
	 Q1871NUtEgMt7XfsdFHxPc/UfNceSulfZvIIs/dh5RXW50fxLhCU7OBeixulItmx3iDK1
	 BnGWErsTwP8z4cONl/Yga1kbbvb73jEvjd5uIf6xAjbGWYFMEr2n2vscuzCPATpaabJrQ
	 P8cJXq1WQ3CR6o+rPyetlPM5HvYDuK7PMNf0xSOe+h3Eh63Pi2ywNkChYIWBxrL3O/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106299;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=h73prjCqdbnFvJHAmZJCY/t2PXCMYQ7GSmZrue5ILfU=;
	b=niO+BkaorDnPMRLSzYpuKfPYcmdG5S9T3JOz4/MFK9ubmLJ9U1pVR4azKqtx48AvC/SP
	 RHwoCdar48P3zv2EdUtj53pjg6jAmloi1Se958TacigAFDPnBZbro8mzXYYVq1mOoGh0i
	 0ni472quKqXgjRdY//RiRmyj1PwwonldhscOa+Br5tbgJhvtkGG+flUu1iBHz0WxNUcj7
	 SdcbN5o8jcUa/THALCptjStuNs4iuQjrPcvGubGekwfq64Fqqeg37EZKc8ZX0E41p4A5a
	 KVbFCy0N8+87JWF53WgIwjuhIwrP8NXUXjrWktl4A2UGEsSuDOhtnXjEEh/8dS/iQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="Yyz/z/EO";
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5E9606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 20:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Yyz/z/EO
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id cSKCxe89GV16IcTRRxV8Fo; Sat, 12 Dec 2026 20:11:37 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cTRRxJDlpdTimcTRRx2KEK; Sat, 12 Dec 2026 20:11:37 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1daa79
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=8u7tZLbfe8Qi9xcGcoAA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=h73prjCqdbnFvJHAmZJCY/t2PXCMYQ7GSmZrue5ILfU=; b=Yyz/z/EOt6jd
	jfp3gZWuhzDYmgSs0Gamt01rwvkBbzJ1gVonq1dXpBiTUgxLEtOJ+yQyhZ+CvktGR0j2Mzc3VQr2y
	Y/kewyzm6UJ9HobDXvvLKA6zkUgtkXxx+c5z5xsCtI4JvDtY2vGAbB3u9fmXsCS6HwSYzn0EfByfY
	Ne5X+veRjHC3VuvhQaodgeFvwz/Psuxa/66sdC/K9edvGy4UP3gEevOMb1WVtlEOq7LAsHRLAPU82
	+tebenQ4LkmaKI3o/eO+GhWMxMgmMvIp+XmwOAcAx15VzcjB/bqoxxpqnJX9Yetw0YGCFyD+PPMNJ
	IJVrRAPRueists9s+gw5LQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42598)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcTRQ-00000002dCH-3FaM;
	Sun, 13 Dec 2026 01:41:36 +0530
Message-ID: <fbed396e-a5b5-4b16-aefd-8aa50046f132@roeck-us.net>
Date: Sat, 12 Dec 2026 12:11:35 -0800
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
Subject: Re: [PATCH v2] hwmon: (acer-aspire14-ec) Add platform profile support
To: sashiko-reviews@lists.linux.dev, Ethan Jimmy <duhxu0@gmail.com>,
 linux-hwmon@vger.kernel.org
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261212191400.6926-1-duhxu0@gmail.com>
 <sashiko-outbox-265957@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-265957@kernel.org>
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
X-Exim-ID: 1xcTRQ-00000002dCH-3FaM
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:42598
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFlx+vNwXiFEonv1LuRs8eYMY+U1Rp+2s7LA4T1CjaYnWJ4x+Vl9shQQA/P0mD6KDyrFtTmgyC0lLUmlPz9Olk+kHBtDrNvwcFk3HzuRuyBoIvQmd3Zp
 llT0v0GIBkF8CvorgPEF2czhIulLLsUs2w0bC5FNfZ75DXuFNs7wnxrITsSaAsz84BVAMrfvS1UbmFmLmNXAGdnOu8ZessecvdRjJgt2SEnsN3f2WaPDTGdX

On 12/12/26 11:23, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] hwmon: acer-aspire14-ec registers platform_profile directly in
>    drivers/hwmon/
> - [Low] hwmon: unconditional depends on ACPI narrows acer-aspire14-ec
>    COMPILE_TEST
> --
> 
> commit 875996e69dad10eac5ea77e4067bb6344e38755e
> Author: Ethan Jimmy <duhxu0@gmail.com>
> 
> hwmon: (acer-aspire14-ec) Add platform profile support
> 
> This commit adds ACPI platform profile support (quiet, balanced, and
> performance modes) to the acer-aspire14-ec driver, sharing a common HID
> exchange helper serialized with the hwmon lock.
> 
>> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
>> index cd1478ada259c..287f8dcb24653 100644
>> --- a/drivers/hwmon/Kconfig
>> +++ b/drivers/hwmon/Kconfig
>> @@ -68,11 +68,13 @@ config SENSORS_ABITUGURU3
>>   	  will be called abituguru3.
>>   
>>   config SENSORS_ACER_ASPIRE14_EC
>> -	tristate "Acer Aspire 14 AI EC fan sensor"
>> +	tristate "Acer Aspire 14 AI EC fan sensor and performance profile"
>>   	depends on HID
>>   	depends on X86 || COMPILE_TEST
>>   	depends on DMI || COMPILE_TEST
>>   	depends on I2C_HID_ACPI || I2C_HID_OF || COMPILE_TEST
>> +	depends on ACPI
>> +	select ACPI_PLATFORM_PROFILE
> 
> [Severity: Low]
> Does the unconditional depends on ACPI break COMPILE_TEST builds on
> non-ACPI architectures and CONFIG_ACPI=n configurations?
> 
> The preceding lines allow non-x86 and non-ACPI build testing and list
> I2C_HID_OF, which becomes unreachable without CONFIG_ACPI.  Gating
> platform profile support on CONFIG_ACPI_PLATFORM_PROFILE (or splitting it
> into an auxiliary driver) would preserve non-ACPI build coverage.
> 

ACPI_PLATFORM_PROFILE is a selected option, so a dependency won't work.
At the same time, platform_profile_register() does not provide a dummy,
so the dependency is hard.

The real problem is that the code is supposed to work with ACPI disabled,
so the above is not acceptable. I would suggest to use something like

	select ACPI_PLATFORM_PROFILE if ACPI

and add IS_ENABLED(CONFIG_ACPI_PLATFORM_PROFILE) around
platform_profile_register() and platform_profile_remove()
in the driver (and make sure that it builds with CONFIG_ACPI=n).

On a higher level, though: This is a HID driver. What does it
have to do with ACPI in the first place ? The dependency on ACPI
seems to be random just because [for whatever reason] platform
profile support is restricted to systems with ACPI enabled. The
actual platform profile support in drivers/acpi/platform_profile.c
does not use ACPI at all and should, at least theoretically, work
just fine without it.

Maybe I am missing something, but this dependency on ACPI needs
to be explained in the commit message and in the driver.

> [ ... ]
> 
>> diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire14-ec.c
>> index 58a60f1c6d4d9..1fe2bb8703307 100644
>> --- a/drivers/hwmon/acer-aspire14-ec.c
>> +++ b/drivers/hwmon/acer-aspire14-ec.c
> 
> [ ... ]
> 
>> @@ -187,18 +282,30 @@ static int acer_aspire14_probe(struct hid_device *hdev,
>>   	else
>>   		hid_dbg(hdev, "initial fan speed %ld RPM\n", rpm);
>>   
>> -	hwmon_dev =
>> +	data->hwmon_dev =
>>   		hwmon_device_register_with_info(&hdev->dev, "aspire14_ec", data,
>>   						&acer_aspire14_chip_info, NULL);
>> -	if (IS_ERR(hwmon_dev)) {
>> -		ret = PTR_ERR(hwmon_dev);
>> -		hid_warn(hdev, "failed to register hwmon: %pe\n", hwmon_dev);
>> +	if (IS_ERR(data->hwmon_dev)) {
>> +		ret = PTR_ERR(data->hwmon_dev);
>> +		hid_warn(hdev, "failed to register hwmon: %pe\n",
>> +			 data->hwmon_dev);
>>   		goto stop;
>>   	}
>> -	data->hwmon_dev = hwmon_dev;
>> +
>> +	data->ppdev = platform_profile_register(&hdev->dev, "acer-aspire14-ec",
>> +						data,
>> +						&acer_aspire14_profile_ops);
> 
> [Severity: Low]
> Should the platform profile handler be split out into an auxiliary device
> driver under drivers/platform/x86/ instead of registering it directly in
> drivers/hwmon/?
> 
> Hwmon policy is to delegate secondary non-hwmon functions to auxiliary
> drivers in their own subsystem directory (as drivers/hwmon/ltc4283.c does
> for GPIO).  This would be the only driver in drivers/hwmon/ calling
> platform_profile_register(), bypassing platform-driver-x86 review.
> 

I am ok with that in this case; an auxiliary driver would not add much if
any value since the profile functions are not really device functions.

Thanks,
Guenter

