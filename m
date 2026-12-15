Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797295988;
	b=x+c4vZekTsyalcQb03YVChuUszK4KZb1G23fshv0U964UcRr02yL55oE8zJIkTsN+uPj
	 L/ccbVl5BYVkQUuyppSGB1W+ahtRHxGwYbfcv0/+7t105JifTqKhciatr3gtrPhRJtLKm
	 0wYf7YxVXJD2ZvOKJN0eWF5vRCphxOKrlJC8NRWTBW0nzSQiykzti0+lzj9AwlNdPLLBC
	 O9YC4Ug0taTrvPA476grLA6Ez3g3Qpv39jg4Q6bl8b2r46L6X1goGkzTUJjr8nteDobxk
	 MFB5HCjm4wr9StoVIIja2gl+wVshvG8kczBrlwgb+N6WWtfISaOFRaosG3fIWMy1c2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295988;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=BG3vbaGjiCiCKUSEI/inMvrBHxf8G5ID+io3Sep/9EM=;
	b=kee0ISXxy924CuwTyjx4qqKMrgQWkLhqqH4lg/LGvqtTCCscO9Lfn278kpMwFui1f3Q6
	 McZ77AwUEV9CLAxGbjutlFLMkz5J3+L/ri0z0qHP2LjgPWfdb4sD/6D+UwnsGFV3xVWVy
	 8BTZ9yA7d4k/8+1xFt9oZicTo2akWNofnEZvQrEzgV9lxIzDQfWorpuUkoeC5Ikozo0Z5
	 oaji1JAzXGZlkjT/AmaWXWPCwNoAlXfXQN9vI2DYNtTQfU0GL8zYAGI2B2Lz38dRogEFW
	 S1tr8fpl+Nz8yGDooRjw/yuIaXX1R42BHsvyM+PlVvkh5tp+crcUrF5r+d0/IjeA9fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=bsWxXICK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012036.outbound.protection.outlook.com [52.103.23.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AD1606A31D;
	Tue, 15 Dec 2026 00:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95AD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=bsWxXICK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fkSkryQjHxd6CjCTMZPrvge/8aLtl64U+/XOmqP+AIGnJPJFLOUZnW3+YUwepRnEvfhnb/Gb9vCTTVspwO+FRtKil7WzMDQtIpEuwVZbQgPiLYpdp/YeXXnKxMN67OoI/FxemuFfTsZ0k9q1jWzpgrTwVTPyRR3DIu90a5YHRPKi2lYv84owLIcCejfV4ElkRt0/YdsMkKXMxSU5CHKcFyNrpyCs9HPTLPY7vR/axfPcXUtn+Me395HvQjw3hsMc1w7x6uLO7OS1oyI4edUZHhAm9A6XrwJ5G9UTfcvFt4J8Zw+c75QEFptwhGUihnSzDBmRUNQJOshZj4fgnWMgSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BG3vbaGjiCiCKUSEI/inMvrBHxf8G5ID+io3Sep/9EM=;
 b=fM82nS9uRGrsKQR61tZT+pThmlOcBtya3rwCtbwB/A12Q+JTB6ROzWI41AbWuOUZqTXWeMrkZ6U88BeIG9jfR8mJ8WQJHBaJiGiZxIinq+cHDzL6Yog8oT/rGWq8kWJXD8A1Ju9sFV+CxCJDo6gZ/EorlI+dTHOjGu2rKVZq2P/gAe9SvnqpSx4UO0Q+T+O0W0t0E8rgtqqo5AsenaGb5DjiIXEHmMn87k8MrVUm39BfM/6GGPm7PJzPSXJ8XFCSq+0mwMXt7e6wh4wzNi6HFfkReTp7G2cImj3HmScv/9etvo4NWl9pLcrCPk+uaZZBwFd1ZQ/QkK223S3WWQRjFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BG3vbaGjiCiCKUSEI/inMvrBHxf8G5ID+io3Sep/9EM=;
 b=bsWxXICKD2BMVyrB44oP1IKzB41IEhsNDkYyXmvjKmfI8+AytrzIlF1G/jtgaMRqMnPByVHyORqjRcINRLQtA7bTnrh+BQ3ul4doOha4a6toYyBAQ6sU6S307UqA9b+Ml5vvddVw3vHwmwdlJvzwDyx1J3iEgRtIk4D2qeMiO60a08sl2MVHhCYRIImwA6MElnZNqWLtoFEHhKDC3Qt0Mh4b5gV/sFEs8GjKfigxwZeptpQTfsnhieILgyA4wJ6uuBuAUA/EpjCWmygWIy785wntjDU5jXaIuXWeqAKTFtSZ+iPZ+PNcqCdKOxF9HtoaBPvsl/dg9+5BQp5MwzlDIg==
Received: from SN1PR12MB2528.namprd12.prod.outlook.com (2603:10b6:802:28::33)
 by IA4PR12MB957498.namprd12.prod.outlook.com (2603:10b6:207:100::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:53:05 +0000
Received: from SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a]) by SN1PR12MB2528.namprd12.prod.outlook.com
 ([fe80::9875:58c0:928e:cf0a%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 00:53:05 +0000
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
Subject: [PATCH 00/10] hid: increase the init priority of the HID bus
Date: Mon, 14 Dec 2026 18:52:21 -0600
Message-ID:
 <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:610:33::9) To SN1PR12MB2528.namprd12.prod.outlook.com
 (2603:10b6:802:28::33)
X-Microsoft-Original-Message-ID:
 <20261215005236.14062-1-chernyakin.victor.j@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 53b60ff1-e168-45f7-b06c-08df5a45c546
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|4140399003|25010399006|24121999003|22091999003|8060799015|5072599009|260925184616899003|19110799012|15080799012|23021999003|40105399003|52005399003|26121999007|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?x1A/IPzn7x195JKrPj8q9ymI2g10ktlNexQ9l4n0+xbJp7YK0GK0+as6LgNQ?=
 =?us-ascii?Q?mBi1jhY/L6dXvxgJFjwk1x7xHGcf4l9ibPiPKw1wBBpRek/MThaoqYQnmPWs?=
 =?us-ascii?Q?c9Xt3nhGd7BZn9CKmlDQZ/+4YrQH6AA/zznKacraQL8tX6FtLLoatCKetUzr?=
 =?us-ascii?Q?gJvjipRT+YcGsKGqMcbHVjJPSY3TEtEuZByjoDcb7+WbXe5FCOP6MtbbLb9b?=
 =?us-ascii?Q?ngQWsFeKXBrdm5d2tEfLpS2qA7+B7UJPG8mOAyQCdosPIs3n+lilpHIH3KB1?=
 =?us-ascii?Q?KQhyJwn7NPMgp8ie5LfTurTMynJ3eCD9/DH23w8lxiOmNRodw56gIPtOAtpt?=
 =?us-ascii?Q?LnCb0JKbb7g1vZLyjrV+6mjMAOwGIopkWXZHtpE+Uw9di+q10UVGJGKugJ93?=
 =?us-ascii?Q?sJJrmtkqiFjh9WC5jdbVKVuX32I078yot1VWoes9mjNfjDiMTZuzVw5X7sbI?=
 =?us-ascii?Q?JZBtRfC44iTSN2qa8wvzmTC0frGBVbvrVJhHYs2pUCbKD45ni1uUtqcYwLdf?=
 =?us-ascii?Q?WvXjVlfZhqZOpjE2Uuhn6CWTFUxILlF+0+/Y0zVhtuSG4C/bGByAfxOP1OQk?=
 =?us-ascii?Q?qWzc5oozCWSf1N2I6v1z7/YusXxNL5BddQCIPUwbzWHb9Q+N5FbrqhLBAeRI?=
 =?us-ascii?Q?O5YTPxQj9CDNYqtreaFIji6GW+Oqen2MJFCjvF4XUjG7xss5EaxcRunsp1a4?=
 =?us-ascii?Q?4BqtopH/dvYRWXjTyj4B+gb1ukwp+rNmoc6vnDHZhD86dSLkxupBioARSCWl?=
 =?us-ascii?Q?w63Z1crYVzkOiyRvm8+L3wSDK6NpoUO2O+kbY3p2a150TuPsMo1X3FCDHcwL?=
 =?us-ascii?Q?Y3F/s9aq78xCWpJFkWiNxcv5hJHlLCjNDen2B7Dzu35OAUZQhIvUtszllSYJ?=
 =?us-ascii?Q?SX6SAZNF45seF+nDUX002sX9FRX7SoWvV/qv5mnxu4fbQ1KFA3ptU9sC6Yh1?=
 =?us-ascii?Q?lM0lZpeQnaQfwgWq0vw2OV4t3TnuwawgIs3LcvfEAKMTya6jt9fOnQ1sHIw6?=
 =?us-ascii?Q?u0n3Lb0bQHWVBf0WYNe3rWdGpos3OInFzle0hBFQQma91X5gMrYVNUBQk5o+?=
 =?us-ascii?Q?Xs9WbmME?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/g7l+dLHy0j9MUp7Ldev2b9VluMeKycNCHnMbiTUxmm3tagQKutMVwsW8nok?=
 =?us-ascii?Q?K82l7Nbhm61FuJytUuGRKKXvGROWwvv8QGCHbFlDQ1N0UrVf+Iy4rCqsy7KT?=
 =?us-ascii?Q?hIrO7lPRBYHXhwEXLaN64gaQwN0f3tZW8qTctch0HcfhJxbyo4SOIFrosVYr?=
 =?us-ascii?Q?zLW77/RJ8Wx35Da0fC4TnB3ypqNoqHewnrs2gD6WvT08EmxiyMf3ya+lfJYo?=
 =?us-ascii?Q?U+cdcWE6X1hNR9RqjT0+AMgaUIn6is9Q3weyEWnE5Fb1SYMtD5tbJ8ebKN4S?=
 =?us-ascii?Q?sLGCfTlwTvsTMX/cgrv2gMNURHgr+ugiw8Svzjz3yXsG8e5INyu37kit/e2o?=
 =?us-ascii?Q?rsqvRwIMKD+nPwKOpCGwVTTOj7Ib668+ZvMVGQpZfC4lNP0avzJ5buDac5zK?=
 =?us-ascii?Q?58Ne5E1YQjLIVleDKZdc/udd922xetjfkiyxI/e8ET0aOWVkGOrwzuFjIbhO?=
 =?us-ascii?Q?zDwiQ21tZcasmzi+h2vEV2lCM6Ew9R94cBVylOnkO5PKRt8bBfFYhSy6JexH?=
 =?us-ascii?Q?N1KxJvakVjMXtCBvapMqg+O88lqYOl8xxjevCc9m55SYTopounq3iIj1h5xW?=
 =?us-ascii?Q?Qrmiqh0jk7oVCcpDrWZdQKavnsu/Hz72boYAvz5t9PG90Oy27ciE8IOODgtC?=
 =?us-ascii?Q?EFPuPZi+BIQvnfARjHTHD3U0ZseyeAuWpwmsw4OgtGQWg1T8DSC1VQpssF+a?=
 =?us-ascii?Q?aLFqNrvB619b6CNF4DLKd5Kb/TIOaPv82tI/W0oR7bM9U2LuT8Wex+LK9ZKg?=
 =?us-ascii?Q?6/LUk9EYEiiD8wuEPN3xyXw+8Pd5dOiS2tYGDNv8hWc85gQKPyYO791Ne0W3?=
 =?us-ascii?Q?53pumrr/F17A97bXJrurRmaVWEczZSVU5CjryTMjXWQjYCHmkjJ7/h5I3s34?=
 =?us-ascii?Q?vpWSYNa6rK5i0OOU5u7PO8qDDFFx0okzBu9j754wdHK1ObnqotW8fZ0Vx1jg?=
 =?us-ascii?Q?OryxGVbI021LaHzpYyWtCk1CT/ayIkChgvTS80oOf1EWv7lJZ1RxyXVMjSVb?=
 =?us-ascii?Q?FsmpGTwBpZqVYEha23VXnOM2wQTYYZhkwhlZs1hAzpMzDMd7tsFcx4RIiofg?=
 =?us-ascii?Q?h+fLKZjSavxgGDCp5vNtAnRGfBxQ5KVblJiz/oWxVJHigcalldfOGZY2Ol3c?=
 =?us-ascii?Q?6X9CCVyEaoBfpOnGhD4uz3ZbPkVpJDdpw1bwH5f9u+QJo4Ym6CMEykvMctY4?=
 =?us-ascii?Q?aFAiaXwPtET0FTVsPHUdSXMZU0t9MebkwF7ct12ENhCn3wqTAgI1IA733Mjc?=
 =?us-ascii?Q?+AEqEsCQUzz3HcNlSalWxwaytzpymYLPRDTBDNWYFLg288WN2Uan/UDYYAPx?=
 =?us-ascii?Q?FcbnnNao7cFuemAx50AgSBhfDCrZ4vJMbwnss2PE+zYoQbMYCdaiwxH8i0Hn?=
 =?us-ascii?Q?HYeQ7ofzcoSNJgcxnMKG0R1bBQB/Xpfhmno7wS3334iI/l3CwA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53b60ff1-e168-45f7-b06c-08df5a45c546
X-MS-Exchange-CrossTenant-AuthSource: SN1PR12MB2528.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:53:04.7553
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB957498

HID drivers in hwmon are currently forced to use a workaround to, when
built into the kernel, avoid being initialized before the HID bus has
been registered. This series bumps up the init priority of the HID bus
to make this workaround unnecessary (Patch 1), and cleans up all the hwmon
drivers (rest of the patches).

Victor Chernyakin (10):
  hid: increase the init priority of the HID bus
  hwmon: aquacomputer_d5next: remove initialization order workaround
  hwmon: asus_rog_ryujin: remove initialization order workaround
  hwmon: corsair-cpro: remove initialization order workaround
  hwmon: corsair-psu: remove initialization order workaround
  hwmon: gigabyte_waterforce: remove initialization order workaround
  hwmon: nzxt-kraken2: remove initialization order workaround
  hwmon: nzxt-kraken3: remove initialization order workaround
  hwmon: nzxt-smart2: remove initialization order workaround
  hwmon: razer_pwm_pc_fan_controller: remove initialization order
    workaround

 drivers/hid/hid-core.c                      |  2 +-
 drivers/hwmon/aquacomputer_d5next.c         | 15 +--------------
 drivers/hwmon/asus_rog_ryujin.c             | 15 +--------------
 drivers/hwmon/corsair-cpro.c                | 18 +-----------------
 drivers/hwmon/corsair-psu.c                 | 18 +-----------------
 drivers/hwmon/gigabyte_waterforce.c         | 15 +--------------
 drivers/hwmon/nzxt-kraken2.c                | 17 +----------------
 drivers/hwmon/nzxt-kraken3.c                | 15 +--------------
 drivers/hwmon/nzxt-smart2.c                 | 20 +-------------------
 drivers/hwmon/razer_pwm_pc_fan_controller.c | 15 +--------------
 10 files changed, 10 insertions(+), 140 deletions(-)

-- 
2.53.0

