Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295988;
	b=UdiTGBFrRqNDIL7VS0xMe5CKtpOx1mm4NO/SdB7gldqVDOZhMMdFw/AKkpeZXw4Nq8fq
	 70KhzqNYukb9SQSxdX+Cus/1Lgz8AMg36bBxMy5U78QgTQ1KMbKIsqlToKTKgXf5T+jW6
	 456o70WI+hyOZ6f9TQyVn8y5muLDfIsIEB64WpOrrFlBXaL9wE2U2AgiQpTqsltXhDB9u
	 puNHmqQfqFnW1i7ynYeDJSaDvbqPCun4SnqnJz0YwVw5zSlaCSJB1yDFebzbRFosvOG/k
	 sW0RY5v7XFdwLmMHn8NJG8XdtGg8XE8I1zsulBDCvtcWaVR4a+Ke5/He6VmSH4vS6ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295988;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=WzuCVTk7pkKXk3ooeb2tvmwFg/6i94VSBChDlHDSwI4=;
	b=46Mt2ypPc32ArZgOMNrHfvyas1TAIl2BmvpdvWuvzR7oUIxX2Lz6k73XpEQz3/vTZBaS
	 R4u0+tFrRvPH2W1r08gY4sLf0z9Rmp9ng2G6OH7gCm+sO6DkeZQBminivQ7vphrNE7cbW
	 /Xw2BImXu8lGfkt6e6iDWFmK4AUBE7MrMlRHQUgxqNHgyiWHAftPIBz9JFn109D/x4HHC
	 4Ck9qDbY841NGs1ilkAz3oI5VHgVaWpK84/0cnf68dttuihjx99Nfcbih/Q97+chk1WHl
	 107M0AWU150a6ueqDNZvrD8YmCS8S7wKnuWQ/z6STtZ586/rR9s6PY1JpMpDrZ0ybwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="Xpq/sjpr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012036.outbound.protection.outlook.com [52.103.23.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510E4606A329;
	Tue, 15 Dec 2026 00:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510E4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Xpq/sjpr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GF1PMWU3NRCeH/IN87prpWNSJRDtBn4yWdkU1bB5agwj+L8mq2thoqEBZ3fJXs8Gez003GZTupzLCi6mGpb/zeCtjK320jRSvsN7AI4m0a4X0UphqQ6cSsBDxRPEwI+0LKfN5r0+Db2XIC1cgLQEstefuQuBU+aX3OTinEYRAhlQVZCW0PDkfWihy23tOGHfVtniKzrAQiUGEMcp85NyrKNRh/MIu8XaUD0l0SSZlwCcSFQg0bs96gv8qx7wZOPAcKvisR2kPe3NljbKPWzoi7+/I+p7gjJsdcOkjiyTL6EWi5G28IN1dz6jlf7wzCrI/DHE9kpkl5N3QIPjRQ7f5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WzuCVTk7pkKXk3ooeb2tvmwFg/6i94VSBChDlHDSwI4=;
 b=zLjdPmcSQLZG3kfbELuhfgPb1ba2P3OqWXTt9NqiVhX8OrlKeOtquhnROV1QqozXw+ctR18xqEnXb+RpMwlUnQ8scszNKqBPd4r3uzlyh2Mz6kIj0IbYK+u8dB0ErpQh2dLRfJ5dnoi9iSIMs9YOjZGj6boCCGsd6h5fdNKrBU2XlpR95Iw4fPa4/1SXfnVfxZLWP2i8YvFVbMROvqpXOldJiI4CjxljrR52RnVQ/nG1fPPbeyYRaEM/fCPrQQV20E4JFCeJZKkJvAwG2xqKdM1pUnfKt4N2c2qkg6XmPJn+qDDzZHo7BkeFrdlH+CFJ2boOxbhx6OFRle73WSKyzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WzuCVTk7pkKXk3ooeb2tvmwFg/6i94VSBChDlHDSwI4=;
 b=Xpq/sjprY2IxQrwK1zT95qHi+o58gIow2NkcFMeLp0IsYnmS42JlBFZ9LxUziVXZyH1Eak+lkQ24Wg3di/PMMUg7Sw1mAvKppfI4+bu0VQvehGvbowFtTLspJNtcw1yoy/+CjiysWyEI+b2lXErIieAkdSZ0bysbmFgmEjZkDyzxRcSa/VUpNe7kUKY9Pe9VK1OM2f2jUbcIX3rY9u3uJuEvuHimaedKJJgyACGLsgjYrIcESS3CXZklPBezaVsHIWeBixqDjnb6+RGVP7wajk0g9Kt2it7OfmZRpa/SvXOZG6M1hJ0GihpqjMoB7AJBLzXocgJ1/qVSXkm07ocNOQ==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:06 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:06 +0000
From: Victor Chernyakin <chernyakin.victor.j@outlook.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Jack Doan <me@jackdoan.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Marius Zachmann <mail@mariuszachmann.de>,
	Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	Jonas Malaco <jonas@protocubo.io>
Cc: linux-input@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 01/10] hid: increase the init priority of the HID bus
Date: Mon, 14 Dec 2026 18:52:22 -0600
Message-ID:
 <SN1PR12MB252881A984AC427E1245DBF8A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-2-chernyakin.victor.j@outlook.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PR12MB2528:EE_|IA4PR12MB957498:EE_
X-MS-Office365-Filtering-Correlation-Id: bc1dacc3-d518-4b2e-f2c8-08df5a45c78e
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|4140399003|25010399006|24121999003|22091999003|8060799015|41001999006|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|52005399003|26121999007|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?03GPcYTHBf4rnoim4286E9qONft0fA6gzRe9P6QqVsnXV3V9WwhJHagY88WN?=
 =?us-ascii?Q?u1VmmxW6I1+pUXFJAPuelNpIGtfdcxbmH6AHCj95ng17z2RC6jNzpLSMhlKd?=
 =?us-ascii?Q?pc65RWFStTnPafuHu8u/Kr1Wyt3IAmH2C/Cj1yvVCgF/OrxP4bSq5UeuGtSE?=
 =?us-ascii?Q?uKvVJuBAiB/SvMF1+DeTgs+ONvfaRKUr40CFP5PjXjOLutX39r+PkZCVYh5J?=
 =?us-ascii?Q?e3mzrHHVY9EjDgt9sPAh2fVic/6VqTTPWHnuEIqQeWexrLh9k/920z1feMLN?=
 =?us-ascii?Q?m3iIyfLiR4dl0IJ6dlcRvUmr+xUtdJ+PwdQiXI1Drspg5UpRuwlfVg3J6EVS?=
 =?us-ascii?Q?t3aoPJjXVTJ7EtGuEh1RF4J0nHRDYRjUwPCjCtA04Ct6viugZn/bMT3XTkbU?=
 =?us-ascii?Q?Q36HZsBHSyJtj3RP2BYFoEzDJjm6mSdRtlzD9tPnRRLM7cA9BENfLq5m1Kc1?=
 =?us-ascii?Q?jlR/tAPb127larkiootO2xAflpSBBLleCxpVDkwk738oaEbAEZyC06vjNuW0?=
 =?us-ascii?Q?pkfZl6Zkzbmsc+7OFzl+MhUgE4GiiC50c7T9YssuNbEn8WtyJ/oXznxfy8EW?=
 =?us-ascii?Q?hZDrM9gG3VjKQT2j2ZxeeacV7rvQPATvD7chh8fchDcWUPzH8Mz+HEOmDOZE?=
 =?us-ascii?Q?XwOsKt5UOMeeSikGh4KWCubcvVXIFcMaauJfPwK53jXDEM6nxFHxrP89p6IS?=
 =?us-ascii?Q?LaGpUKa4Iugtdgnl8XfxCEfh3OeOCXtkW0lvwVYKk+UlTR7UYRRXtTU3Vtu9?=
 =?us-ascii?Q?AmAC3Py5UmB/WaS1EudvCCdp0LipIlbR9nLXfPW3ydrI/2coLalG/tXC6z/7?=
 =?us-ascii?Q?7O89Bmb25ZLCL1YP6CtQqfo5jCqJDAvKZsJ3FfGrSohN9DMLMPAiO464J+/E?=
 =?us-ascii?Q?zEtn1KvHE/xlS9IDXBj7eoyia2bIOjoEyM7TjbYtGAb50SZ/C4r+RKSdcRPb?=
 =?us-ascii?Q?+sMe8uXSrTYuMEZ6BCg8JeDcItQiYhUnMjvZ1VNIYBQEcyLiwDsCZ1rRiXGE?=
 =?us-ascii?Q?waoX4Sf4Zhsz4E/RDL0GRT621YaZ+Au0MlSsNomgRUFj1QdLWqt+J1Tifl6s?=
 =?us-ascii?Q?nJ8l2fxJUhcHdjrinqajHvYW7npsNw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9DIzfYjfOyHVOKlEp9MiJ/+OccQ5P32vA3OYbaO93jyfOfTGpduAH5z+aNYF?=
 =?us-ascii?Q?2euLIjR0bwY7mIFV3N0tMV5IT5AX+R/p4eCkcnHpvuTLClWFfJm6yQKYA8Ci?=
 =?us-ascii?Q?t5Zsf3JGkCaCKkHngOtaKNWTw9XhtA4wFjb0azQTTT3P2/LrQaHQGfW0Qaq0?=
 =?us-ascii?Q?q3frI/sJuMzYCCWOLnV2OVEayF+Ha4m4PQNsX9P5/vyoQ2/Yci8umpgyUQDw?=
 =?us-ascii?Q?1SvllUEdpPZ8dUHx6xDaHRtQRipHwYEWIXjIFVHgpkS+A0D6Wwg6WqpIedjA?=
 =?us-ascii?Q?2hbaI2Nf+EJStUs36d5ndFuGHCvE269xDkuKs2dF1XPYpVk5r9MsoBo6Wd5y?=
 =?us-ascii?Q?FXCveIoairgkox8LO/iSHoD9LR33Jv7WtG46hYzN+P78ca+a9r2bHyLn7H7n?=
 =?us-ascii?Q?7NirFfK7hcVLO7D3r4BO75oPdgm/+CDDux7xxigup6F7I39lIGl0azYCc/YX?=
 =?us-ascii?Q?2LrbQ59YnWxcw6LC46oLLTYgXQqN59PyA/+gUH2kiwe77frh3Po7tOlRaDTX?=
 =?us-ascii?Q?3funXR3YBHohSvMFfmbI9OpiDWbp3BskP1l/9pHOaYxs+chdbaIEKvHeUNcV?=
 =?us-ascii?Q?o5Tr9EZIsnEzk6fbkJQGJDvlEp8shbUJc+6DkhcAk7T3PxfB0z9RhoQeEFiM?=
 =?us-ascii?Q?twLNaPw+SVCtqrHgPMXJGlruLpvnwU0zx2GDzMlGMzclDv4C0PhT7++IGW7d?=
 =?us-ascii?Q?9FhMslOK3mcRfPmYnqyjLcnSG10q0nmY5Lo8BlRyO+704Cc50ZrR1bCZn38r?=
 =?us-ascii?Q?Hf9jzf0StOgXqliWZDide1yuEUxVS8IutTJr9xmxtlMcbCKnOoeQ0wHg4Npu?=
 =?us-ascii?Q?4AHZJZP4k+Hzt/GdUZ2lSBo2TFTs+cSnOxYBjaIrHGNHs3gncOQiC05ul/3U?=
 =?us-ascii?Q?lhp6dVxoPYsPwFcHIdz9rb7rN+0aXDi8DPSosRNSDAyn/++jKqeUulWGb6+C?=
 =?us-ascii?Q?32meL81fSosREe5YtUmK8AxilOKJFaOslGi5GBnuIlxw0Viom9KA1QIKXGTp?=
 =?us-ascii?Q?vREjphBQonyNwmO288laY7SPoGFeb2UdcWXATTfSt1OOtSxNNbsMMhFTSz0V?=
 =?us-ascii?Q?6PLEi6WoohMTKnss3zsnNr9wRK6FSwZQtW3N3js6WamSbyvvOfQnIT3y5klY?=
 =?us-ascii?Q?OMrUjntf0drrxZb0BZ1Qq6Nqwjd4Cb3aBfNqYOEeaYySM/ey9P0M/53yWbMD?=
 =?us-ascii?Q?oA/otcC2MvfQDpTQEoqPpY396zFA/r1yYkS6UVsBQOjOQhP6DBwt7BFgpJZa?=
 =?us-ascii?Q?fC9Tto+wqJzSRsamEku5krn9m/D0JyJkiDP5Ls29Hke6MMfNearhg+I2dvXr?=
 =?us-ascii?Q?AY05oAOqPzSUFmYb4WEi7SL1/z45Ug4ZksEjOG1GLg7Pa95a7LxRIaIKrEgq?=
 =?us-ascii?Q?qLQbdcXaGZTED4ZElE9kNVTfk8XwgHDj9HmEExgQ+/3eEnZBJQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc1dacc3-d518-4b2e-f2c8-08df5a45c78e
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:06.1299
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB957498

In hid/hid-core.c, the HID bus is currently initialized with
module_init(hid_init), which translates into the "device_initcall"
init priority. This is the same init priority as a driver gets when
it uses module_hid_driver(). This means that, when built into
the kernel, the only thing ensuring the HID bus is initialized before
any HID driver that needs it is link order.

This isn't a problem for drivers in hid/, but there are also HID
drivers in hwmon/, and hwmon is linked before HID in drivers/Makefile.
This means any hwmon drivers that use module_hid_driver() fail to
initialize at boot time.

To work around this, hwmon drivers avoid module_hid_driver() and
instead use this pattern:

	static int __init foo_init(void)
	{
		return hid_register_driver(&foo_driver);
	}

	static void __exit foo_exit(void)
	{
		hid_unregister_driver(&foo_driver);
	}

	late_initcall(foo_init); /* Lower priority than device_initcall */
	module_exit(foo_exit);

(Actually, one driver (arctic_fan_controller.c) does currently use
module_hid_driver(), and that's a bug.)

This pattern is verbose and nonobvious. Make it unnecessary
by bumping up the init priority of the HID bus.

Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
---

An alternate solution would be to just put HID before hwmon
in drivers/Makefile, but that seems less future-proof.

To test, I compiled with HID and a hwmon driver built into the kernel,
and got the expected "Driver was unable to register with bus_type 'hid'
because the bus was not initialized" error in dmesg. Then I applied this
patch, rebuilt, and the error was gone.

---
 drivers/hid/hid-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index a3ff0514f9cd..828d3812b764 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -3280,7 +3280,7 @@ static void __exit hid_exit(void)
 	hid_quirks_exit(HID_BUS_ANY);
 }
 
-module_init(hid_init);
+subsys_initcall(hid_init);
 module_exit(hid_exit);
 
 MODULE_AUTHOR("Andreas Gal");
-- 
2.53.0

