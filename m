Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298831;
	b=N+nzrsP/TVMxPLtp37oLsEr4gVHCkTuWvH7lUKrYbpdAjFp5yFAI6Zf+ZWGCl5jZBaGH
	 iIjV6hBhu2M+EpfYjwPsLAK1yBRi1LYUPdzFhFJhUVWIHNivNsY/Ubyb0lbao2peUMmaL
	 jHnjZOWIyXGVrldJMsOoRXMwTGBFS9bEG75tl1HuGt1+Evyk2/vfE5yoY+b+NR5c+MYfC
	 pRwyzsH9emm1mkTrT/3yqdM5jNdWG5ycE7/qhqqyy6vSU9aJS4UtQtf+acOvUbtkZH0oj
	 UjTYpjOIdqx610+35BCsFFpxQFMTAWHE8PxzmZhT7uKZS1Y6l4AXK7RdP1O9Bi4eLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298831;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=ivKmLKWtQSuDQo0LfGNudbhMXcTVgeIXhBQON0GfRFM=;
	b=IcLAetlRMvotQGtb3wlAaq3PhktG4y48R8PWTIbFbdOJFYDt4GDV4hcIeRPpNOriwJcJ
	 7bxCjAOTA5OIsfhVYpbr/4qlMXG4sMFm9t8CvM+A/wgQ9oyyPMgsWwlqO366fHfXOEn16
	 FOiQ6Fa5i/5JFB3T5xTyRrj0OabOG7N18pU7S9RuYOo7Nz4oz9EJwlw6FZ0JPln1/YpJ4
	 +dpYYye/xQeGNA8CR9NYqJ8H80UiXWFmMHGqIt++0CIHk+Mg1YkNdWrCdKJsjWJkGdxp8
	 U38MOPGOh4lXdMAWpP6x8v2iOT2ciJuV15OnWW/O7g2CMudOFYdacHwPoBIdhBdAiuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Pb1LDTPc;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA2A606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 01:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Pb1LDTPc
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id dGL7xxc0Pyb4YdHWixkqFX; Tue, 15 Dec 2026 01:40:24 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dHWhxij6YYsqSdHWhxCMfi; Tue, 15 Dec 2026 01:40:23 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b209a87
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=UqCG9HQmAAAA:8
 a=O5vCkt-R7NY1GjMfexMA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=ivKmLKWtQSuDQo0LfGNudbhMXcTVgeIXhBQON0GfRFM=; b=Pb1LDTPcO1XV
	Bytph2iFhybrya/L0iuh4GABZf1imYnnVrFVln5rVkj4t4yrL7dwv2+oNguEwKdr7JuLX68Qsih4r
	pvBV44ihIQ7W8afsbCsne6qXWN4MAWrKFSkROHFPoiobhQUqpwhRWtcKeC0fjL8tbmk2RV/GWa4Gq
	6R9tpYgHC5f1vmD6BSEpJrz2jRDyu4HwLcl5/8f9rtPLjebW05MwSQK9WfOIgd0fz6TvdIBZ6sxGD
	zlxCi4kmX4v9Bsxb7B74X1A1EfjTTne6WBClO7p+RWVqvFqTfMr2Vfot17KhyJcY7ycw/mx0fUwj0
	sw1hwWuFPD4QxrXAdInSDQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51856)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdHWh-00000002HHp-0YoW;
	Tue, 15 Dec 2026 07:10:23 +0530
Message-ID: <96652241-4113-4cb9-b373-9afda15da115@roeck-us.net>
Date: Mon, 14 Dec 2026 17:40:21 -0800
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
Subject: Re: [PATCH 01/10] hid: increase the init priority of the HID bus
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>,
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Aleksa Savic <savicaleksa83@gmail.com>, Jack Doan <me@jackdoan.com>,
 Marius Zachmann <mail@mariuszachmann.de>,
 Wilken Gottwalt <wilken.gottwalt@posteo.net>,
 Jonas Malaco <jonas@protocubo.io>
Cc: linux-input@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
 <SN1PR12MB252881A984AC427E1245DBF8A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <SN1PR12MB252881A984AC427E1245DBF8A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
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
X-Exim-ID: 1xdHWh-00000002HHp-0YoW
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:51856
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLqfaYrlab+336mam3UHbqeuDO1Iqnot9z+XYfCpe64NN7VMjei0JzNa450ee5KCijsh+4tbRocuNzIvSMzUpA4y/l5haKXgLPkdBcbawE+eSLTanfo2
 Li6G4EylmGxWKJuKULjCigDxU0vlD17YM4zuaGd/PK5JZiWzb7qNJ7ZLM7IFtB5GgO4r3fFwIOC/lPFKFSt4TZrXOyIx7kww5smxKLMX6GIVIl5Ku2bH+79C

On 12/14/26 16:52, Victor Chernyakin wrote:
> In hid/hid-core.c, the HID bus is currently initialized with
> module_init(hid_init), which translates into the "device_initcall"
> init priority. This is the same init priority as a driver gets when
> it uses module_hid_driver(). This means that, when built into
> the kernel, the only thing ensuring the HID bus is initialized before
> any HID driver that needs it is link order.
> 
> This isn't a problem for drivers in hid/, but there are also HID
> drivers in hwmon/, and hwmon is linked before HID in drivers/Makefile.
> This means any hwmon drivers that use module_hid_driver() fail to
> initialize at boot time.
> 
> To work around this, hwmon drivers avoid module_hid_driver() and
> instead use this pattern:
> 
> 	static int __init foo_init(void)
> 	{
> 		return hid_register_driver(&foo_driver);
> 	}
> 
> 	static void __exit foo_exit(void)
> 	{
> 		hid_unregister_driver(&foo_driver);
> 	}
> 
> 	late_initcall(foo_init); /* Lower priority than device_initcall */
> 	module_exit(foo_exit);
> 
> (Actually, one driver (arctic_fan_controller.c) does currently use
> module_hid_driver(), and that's a bug.)
> 
> This pattern is verbose and nonobvious. Make it unnecessary
> by bumping up the init priority of the HID bus.
> 
> Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> ---
> 
> An alternate solution would be to just put HID before hwmon
> in drivers/Makefile, but that seems less future-proof.
> 

That would be fragile.

Thanks,
Guenter

> To test, I compiled with HID and a hwmon driver built into the kernel,
> and got the expected "Driver was unable to register with bus_type 'hid'
> because the bus was not initialized" error in dmesg. Then I applied this
> patch, rebuilt, and the error was gone.
> 
> ---
>   drivers/hid/hid-core.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index a3ff0514f9cd..828d3812b764 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -3280,7 +3280,7 @@ static void __exit hid_exit(void)
>   	hid_quirks_exit(HID_BUS_ANY);
>   }
>   
> -module_init(hid_init);
> +subsys_initcall(hid_init);
>   module_exit(hid_exit);
>   
>   MODULE_AUTHOR("Andreas Gal");

