Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750837;
	b=b0IJ6nz9ck4MjGJOcMfZJsXOT3q9H160us4KvhOJFA1aKfkVjniPajZq0jwdVlSfN+st
	 oAA3x5CnRhWW9bFCkYyuVsVY72mTyKJpW06dS0WWGi7IWllyo+0NH8TeJ2SpMwH3BcLi7
	 9JmCgeoRBBIsbWuesqDpW7+43z5wifenUJVmlB9kjxfThx8JrpRu0zpnEPkK9UTs2VL7H
	 ylnunjr4rFEX/MEYvxeLi/is2Unx6BBmc7fzLGqUd6W3RVGtVZ1nkZN/2kF0NMoLm1dFF
	 eaJodh/r2QVUFHH97Qye9FFFU8v1fhKG5eYalQf9Sw0WHH4PbLIEm5Q34DO3El+52zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750837;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1GZEWan69o7nXbnDk4bMsOtrgKxn42lvcqpEW2HNuD0=;
	b=27E4Q9d2VJChZomeJ7fCPRb7LLKAS7WDZaqLe4Qs+4DxglhiGD6l5GIZQvjzjeIzn10X
	 +okpGu5hIW6BF0cDgWqmuoele8T7FeaPpVDNU6/ZIJ5JWWIRsO/dzRmASWdRmXj+/HyQH
	 hC4a54GfA7kdBZu5LsMt/J9WIk0rC9TbixCzIi2yfnp/Ejd2TdboZ5XLMIKx4+5SZDbnu
	 dliyGtv2ATy/yUsAOKDzFguu3j3akfAQP5xj12V/VfJBShJgCmDbG7F5EJP1wIB1saVz3
	 IzkIs2SGDMKVL0G72zRveGJF28Z1GSu2OUDBvREiQBYau9ZT+7K1qLJ3dz0g4oIU0Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YFMZoWuK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.40
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010040.outbound.protection.outlook.com [52.101.46.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D1E606A31D;
	Tue,  8 Dec 2026 17:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YFMZoWuK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HEV09MyRFrotZBlxP3Uw1j0LxlXedzQojHFsDMTDD8+PnpftOeQQfTGfB8QTnorL4nirv9zJ6dm49gt8uEiI4rb8H1WYzP/jx1zX77tmhtFPjfKwP33Z0SEolJILzHN8cX6qdqO6gs5fkhIPM5vrA5aU+XgNho7dWzLtMdEa6DKB/KPXSCi5X3fbDKSOcpiaPj2Ui0LL54cs9pMVKVwcemSDVzGGpa1HPTcJ9uozMx6fzIEbIi6U1gjAS0/3A7HpiHablGrYhRD25aq2UlrJaveVFVomAOpuP78k6opA8ORav7dP6qrrPTaZ7nQ2acQmgMgWwGBl2Sz1XM8UlO46YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1GZEWan69o7nXbnDk4bMsOtrgKxn42lvcqpEW2HNuD0=;
 b=wnS5Ued4QDC9a0kHrPmgJ5HuxgMaT7xl3YXAEN4dYuDyWn9cVtsd/QZ33RvMiPSITgHoSkM8/L6fgqVbOFuxF7O6YtgPW7KdqrJ3016aFU9LZj7KNQb8WRKYHfGIflzv6mki5deAeKftaZty3Rt9qz4a6Zt1zUS4XxT5fDpO9PQLlySMQ73MBEi8sYXIMB0XVIoRF3cmKmEQgbUMdSSIUBg2bEs79eYiA6CGwJ/4X5xi+SbmU01G5g1oEczAtns0IeLu8yPt4E23We8S4j5lhhd298OO4PCXKFwVfqz6KDvG5EqPAc6RDerjqWiUbYUaCxjSoSLreOB8lWBaXKa3xA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1GZEWan69o7nXbnDk4bMsOtrgKxn42lvcqpEW2HNuD0=;
 b=YFMZoWuKR7K2mgN3/QwQpuKdl+rH5urqpWZpuZ9zhSa09iYrXAhUDczF3uV/wy7HvrJ+khxj60WcUc2voQrhWT6BpI9nEl3P2TWdM3XR7VQIbGtTdRZK/zEncOE2wpRCkecrKfd8Yxk+8cMDYEXXNnH5xU/tPF9jsMeSbACrq/ENCURDcgxOHpZudVSaw4gmQZDOh0DIfFhxMljDGc2BDK7pFSit4rl8jveUaXIEUsoVno8jpIRFYLF4G2KP/WK+6OBeSAbMmxmYN5dKngNJXektt5lm1Ni4rZ5OBZNQvvR7npIQ/6+y2neXXSnmNsCjLjcDqmW0eQb9ddCrO7GL+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by SAVPR12MB999120.namprd12.prod.outlook.com (2603:10b6:806:4e7::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:27:05 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 17:27:05 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Rong Zhang <i@rong.moe>
Cc: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	David Lee <david.lee@trailofbits.com>,
	James Ye <jye836@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Dominik 'Disconnect3d' Czarnota <dominik.czarnota@trailofbits.com>,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-leds@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/3] leds: multicolor: Refuse multi_intensity writes while sysfs is disabled
Date: Tue,  8 Dec 2026 18:27:02 +0100
Message-ID: <20261208172701.523788-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a4da758e6ede676db923e426cd8508614a751cd7.camel@rong.moe>
References: <20260709101210.104975-1-david.lee@trailofbits.com> <20260709103011.60FE51F000E9@smtp.kernel.org> <20260723112813.GA3363113@google.com> <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com> <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com> <9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe> <20261207210156.3639516-6-aambrozewicz@nvidia.com> <a4da758e6ede676db923e426cd8508614a751cd7.camel@rong.moe>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::9)
 To PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|SAVPR12MB999120:EE_
X-MS-Office365-Filtering-Correlation-Id: e03ebfdc-2cb1-40be-3ff6-08df55507ac5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|22082099003|18002099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kqv2ZnMWjm59R4lbVmlwnPbkV0BdDJDDKeMXkP/17JuQtyi+9zvAACIOH7oMnZQal4xrU5CraVGd+VsqOS+2Q/hs56G1yexSEYybbcfOMumE21nQSZbJZm59a498A+TO1gP658J2FdFMfP2diCfNLMdU+cqqNWb4Sa5gTTBt3psNijDEY8bXanyP6Rd9vVCDwi5A0iu2MuDd0SDqEpg0gBy+rCx0A930p7GYpJ8yuC3CIAX87jCsXmdgStFn7kZ3OE2ts0MJL/oAHJh82O04hqfJhYWkgJgk2oBQpHvPB7L5BuZE2zQUwscM3uTccJK5rAWurr8xzCb0fipHt++CKVY7pNfmntGeG/BCWbSuicgeOKxeW61IUAjhwl1sA41zN10XNj/lKj5Hp/IVM/xEX+7cAsfcPEQ3lwN5FFQg8W4iFXsWVczqts72H2p8JT8m/v/sQn1dYYWYhGerM3mCFSyFIIy+kfCnl/Tpobs6dXasytUy3WJzGVNJJiyz3Y0FiYA/W25Kf2P3eePODlpnd7nj4NVQgYX4M8t6nYoIiCZigNHGl2I18sFkUgJdLoqU0k1vD+e6dm4YbivGiCV70C+I3Gl4MVf08ZSYLwjixuQtbcPeWJwOqEhypeRicdi93CKPwcTcBDVxJtD9TWRl/5f29J3nOMXOgh3nVVOOPC0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Kz9OlUNxcT48YzNGYH4djoIG54k/aVJeeB9q9pkPiYq3VFgiAbQInCFfEgMv?=
 =?us-ascii?Q?K1bK4mjjgWGtO+4ExQBBvy3OXqlyV8WfvwQTGPkmrJ7Ud8NDuv9F/vtQWDo2?=
 =?us-ascii?Q?H2sMZE/L0FSLuSAm2oewXbtwuB0WJl7JAp7QncPZ2nsBOzPUrSNc+XcrN+WX?=
 =?us-ascii?Q?gpdncmznu+7alHVXYPQiD0AiP8JkLwkF5LjGrrJhRkju89FJm2RsAf53OLQd?=
 =?us-ascii?Q?c/HaejYAtgiMYeTTK/K0tus2GAosNhqinDwbM9ZSvVw4+zi94Qc9TNLJzF69?=
 =?us-ascii?Q?ep95OkNCfV1CwzuKZ1tSzrs9zdZvnxnGayNlCTbkQ7KLhcBb3rgsazPKBxUx?=
 =?us-ascii?Q?JxVMSo17RMY0vjp20glPlxaAn2Ua77J+eBXQkCagGtV1sw9oIFMv7HqyWMGA?=
 =?us-ascii?Q?gKzKheHIBx1wXpql9LfLMhJ5A/wa6YiXuRuQzOgSmntstm7kUqs1ZMw0IAqv?=
 =?us-ascii?Q?gyJjP4TVpT9v8C9iq1jkvolmexZiDFMU8D1sMo5RidSjtP3zbjm3HdJAYnjN?=
 =?us-ascii?Q?0/xWitG2iE22AWzWG7NjQCZugLO+vAzG2OcbVTF9YdcOWz9XUrA7s+TNh1t9?=
 =?us-ascii?Q?skKC3iU0M+sYyvrhhialSCN6b8DwaxjvjbdOqYDl+aQcovJvFsIqX1j8YeLU?=
 =?us-ascii?Q?QJJugQWDDQWPjLQA553pjQUWu82JyIgrWIdnD2j8t7x1KeL7fhlCA6+C82bz?=
 =?us-ascii?Q?d4hqzowHt30nv4OdgNVELjmlGKtlAdXeUOZbsU421iGn+SzcSjZqSFVFfdm4?=
 =?us-ascii?Q?ur+zk0I08wkt/wD3Cc1/f/sPLm+D4J1enrSD59RYsm6imSdOecTvnaQXLv91?=
 =?us-ascii?Q?9qtvVY2s/1O6fY0AeD5+n8zbnIBqKaV5AcX1kmUVE0vNboKf9HN3pGQFX3So?=
 =?us-ascii?Q?J/vRyw/Io4SGefhMJx2sf9XafPGHga5qdo1Eq9qZQqrDjTPaw5VCLcYWFN50?=
 =?us-ascii?Q?1DXxZghN8ZQZCcaj/oV7JfdzkeefBwOHVxCjjVmBeYvYucU8odaJ8sHOm+lP?=
 =?us-ascii?Q?HZkwcBe4g7fzTgUe1y96Cm+Hdf+dvGoIEZmNFsJGDjT0m7FHd1IQ0q+QV3xk?=
 =?us-ascii?Q?QY52avMxZvLKiWD7ojr4o7iitFf0lK51yLvjI5gkF/1XlaYLtX9ebrY91dw3?=
 =?us-ascii?Q?WZ4W3jKb7GowKtcItyTjXaEAbyrQR56EjxiEbLFlxFRVFoZ7WQBeakh5OyX8?=
 =?us-ascii?Q?UQmzxJBusdj7p/+3GLyxtGRqUBtYs/YIhLqCEiUd6oHIaPYA0x5y0xb22FzZ?=
 =?us-ascii?Q?QxU5JrkKzPRKlDm9Vos226M1v3gt2y0G07OlxTIlx4HgnbWy3AmL3i7nW8cw?=
 =?us-ascii?Q?IxeOREWtmlXek77nkWwQaiQIeN31QCTd1emxZhmqB+dlcOoerMbwa3zMeA8U?=
 =?us-ascii?Q?/XGKsQ+r+snmfrF/LzCp2b+Nh8THkUvMFtsrRrznwxUYAu4aKO6XW7EjnQHf?=
 =?us-ascii?Q?eFRzjiTf9axwQ0uYIOO2Wv36DJcTOLWXXGCHEWmMAxe5xxNM3bh9P4Yw++Cj?=
 =?us-ascii?Q?4feFiyPGIRB14jYN9ow9NChN1QenbRHqaeMFjYMogMQtY18LZdSc39C43mrN?=
 =?us-ascii?Q?uGYdvpEgNmOkeQTBoWf5mmF/giUe9Sdo7qL5Uo8LB3zXIyzhI+WjY94YCcfn?=
 =?us-ascii?Q?zNCCgvhx05jC2JLF4ajeeihQDVTBTIGmuc36gtZqGxpG1hFmf1SShBRDO/kY?=
 =?us-ascii?Q?asldf1TNbsfW06InZ/u9J3+mVPaZaUyABvO4bAtXtuwIcQXKPXyLWeNL1sId?=
 =?us-ascii?Q?+uai2K6gFQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e03ebfdc-2cb1-40be-3ff6-08df55507ac5
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:27:05.8327
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SV3qbmz59gZpvIOnNGeU70Rf+XBxu4FjYeC9yUiOtyS7zmXUHzlH7DeujWGSY68sC5624glgXYRQGOa5N0Osgg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999120

Hi Rong,

On Tue, Dec 08, 2026 at 08:26:31PM +0800, Rong Zhang wrote:
> Could you please arrange them like:
>
>    My PATCH 1-2
>    Your PATCH 1-3
>    My PATCH 3 with only `guard(mutex) led_update_brightness()' and no Fixes:
>    tag, see the attachment

Thanks. I plan to carry all three of your patches in v2, your reduced
3/3 included, after our three fixes. Your 2/3 would then convert our
check too.

> Since both calls have to be stripped away, there should be no blocker I
> guess? You can add Cc: stable to my PATCH 1-2 so that they are backported
> as needed.

Right, that blocker is gone. In our order your patches need no Cc
stable, and stable takes the fixes without the two cleanups. In your
order, our check sits on your 2/3 as a plain "return -EBUSY;", and a
cherry-pick of it to a stable tree without your 2/3 applies cleanly but
returns with led_access held. Your 1/3 also does not apply to 6.18.y or
older.

> For this patch, taking the advantage of guard():
>
> Reviewed-by: Rong Zhang <i@rong.moe>

In our order this patch would keep its v1 form. May I keep your
Reviewed-by on it?

Adrian
