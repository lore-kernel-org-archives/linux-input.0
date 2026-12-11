Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013348;
	b=OHvZgcAgtdq5aJWLuvcIKaRC1R1hviJgURBlgNYvfcVetqB1+AOdNoqNpxtxitCUr+QQ
	 V5u3m+Jqoei77dkG6hBxSj7WvCLyDa3r/MRICkFRwQRno583SolZWxNNNkI3g5I6ZpeTL
	 9z2xoWoondn8ouKiYgmDU57wCpsdh3SxfKhPGliwz1z0Dyw85Os67LdzcFMVhcOmcQUW+
	 87FNuNQo8gzy59+z8R++zv2fJEAKcJTac0SwK8AXPc49Zla7XZ+gsUPutrIZz2mT+IOYv
	 uKDa6e74ZQIWhuFombQ5TIpvWzp4EjKcgNzd6WYio4Es8bMRs8TT0+cZgYuXdrIpr+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013348;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=lskfdkGAQvyYsXCFqGbOcnVROtx3zxuFwYTlBd/eYh4=;
	b=jMKd7qxAAEzx9D2ucuIScwRQn22bOkIFMVe3O20i2p6kq4ixjoXkyEG3zga6D7xZDdDp
	 iimMjWl1/sTwxRdVjjh4vVMH80Z11eK4LtHJLLi2SM7S6xoIe/tFv3rG9u3CyX99XB3mV
	 b8rdIdec5jwdykipuwHB3YwRBGBXHd8bH1vhZabfBr+J5HqNKe71ZcCwB67dnzvY2vQOo
	 ncZE3xaglFLd+dkgQHWAM02nqEOkOW5HkIUO10/GKUCjIuiicqeIPGmfjtOQmxU6OLX/T
	 2iOnQNBQ2SYZ8yaaOeXNnGhT5R32C7+HO/++4dzAViyVxzHvt1IFf+Sfr4dUCi8E7Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wy5wm1Uo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.34
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012034.outbound.protection.outlook.com [40.107.200.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77221606A329
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 18:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77221606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wy5wm1Uo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z7CgelCO7RNwJlqi2yUikGZQx8UO8hfNtxi0Kz29yKmjD4oUkAE63xCARY0kaOyzpf06cNqZQzk/YmfYX29v8nG2I2gZqxrjr72njmP3Xekns4CN/Na0nntNH7CzTOM4FLqiUzlCjOlvNITWuVsdGh0QBGD1RuQXgDDwlpX6wOz+tacVYoxuNd4WFHe7dJe5/JBTD1CTSkMzxeAWZx/dm6TkURC2T1CCQXySDBZrL2OwxRybwKh7cr5R3L8v4VDP5z8dO5OvA58/r+7/SHVB2T3ywa/+FPNAs0NO+5N+wMz5mE7MUyxTq9F/zD5POxiSsD+G/xvSKUQDO/j8Un7voA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lskfdkGAQvyYsXCFqGbOcnVROtx3zxuFwYTlBd/eYh4=;
 b=lPyorxRDq8/WrQLrSmqXpCRXaY4joJ14xiYwvJrQAwehzkNLJxEt8lXskC8Qw1qE0wzfr64w3ib3YRUsqKNDpMKxxWsFzlemr5oUlqwRQandTHq8Ux3+y65ckVmPDJUOOuQr/HDiPIu2I+rXFuhJ9uvY0GyBooR34ufS9qzUQ6hQKc1QZP7oSZyZdXFf8ggPh/euMzsjXh+mGO3emC4TamA0/3oJUn9QqbFHqlJ0AMVCEX7tnt+Tqf+aSvap45gIbGNiUPT6gnzdB/R2M/+3PrnvRi9PlLUdIJtbQslCnLJ7xAWNgYPh1s0knvsr/Bv1j1QrYW0JHRxxkYQpzsb16g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lskfdkGAQvyYsXCFqGbOcnVROtx3zxuFwYTlBd/eYh4=;
 b=wy5wm1UonlIaqLqQHysXJgZaUepPaIG+2Da7wXSJ0WHvk7YN8ib32Onn4uGuBNnWj2/mmFEQZ2PKGaU7+Ap7nnrGUoJgGNlKiEfbsoLC8uyJmbJEjeeTBctB2eb31v+0BAKIMMaOVdNxXR5SixnQehv09/ycGFD3BFLBIXvfq2U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 CY5PR12MB6646.namprd12.prod.outlook.com (2603:10b6:930:41::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Fri, 11 Dec 2026 18:22:24 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 18:22:24 +0000
Message-ID: <b704c6b2-95f0-4c09-a563-ce7fb234b7e8@amd.com>
Date: Fri, 11 Dec 2026 23:52:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] HID: amd_sfh: Fix 32-bit DMA mask truncation on
 Renoir MP2
To: Gururaj Naik <gururajnaik166@gmail.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 benjamin.tissoires@redhat.com, linux-input@vger.kernel.org
References: <46f37649-067f-4cb9-abed-8b408f5b5fc3@amd.com>
 <20261211173439.311097-1-gururajnaik166@gmail.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261211173439.311097-1-gururajnaik166@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0142.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d2::16) To DS0PR12MB6559.namprd12.prod.outlook.com
 (2603:10b6:8:d1::6)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|CY5PR12MB6646:EE_
X-MS-Office365-Filtering-Correlation-Id: 77fca911-6fc2-4276-6654-08df57b3b450
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0w1n0Tq1RkG0oWmArlkKWh1ttYkuofeTic72N42gup7AU3eh8BbKbwWHCU2LtY/txs0DUEtXGrRqdcvuANxNR6vw/8Rd2un6waAhEODycIkkGPYPL49QoD8eYIvq4/TtokwD4/XF44LTxWrPjhQDR47ICaKuY4Y/mwiFD/EwunuKMT/5yEeikMRgR3waJBVanbaZ0YVXe29QulAQ2EqQQAJWuhI3Ech9Yd+u1zIaguBu+ikPvgaDlBLGQ2eIvfLi2MYRZ7QDDj+pA80rvzrl61dEGyFo0Kazbf6PSYee4TEJ41+CeAsOdGhhPHMcynWF3P8CGgPUxc8E7iQwZW3EwoGgaIs+RYr1V9mcVs5DCyOHEwUs1F/HB4+m3bOVqo1KlVm/DsXD0W+EJWDeNrBo5hqUD3ZJZQnwjYk3oTmPTFHq4zuHIZfvPqnazg6VGVeBVzZh8P0I/P+cSbwefEVeNt3OSsMin5fkYHKSPOg8srM9AYAaHx7wq1Go5FkMybLi4o5M9+JKs0q2SPFHCQKVY10xx/9hllyBXu8itWPbzXI+xOr829+1bs2PEJAMjFiFbMEv1X+KwVB9fkY4KKuu1RHxHrnwLgFXTj+rtxAxIBJkEKsTXr3MzTtuSbD+TCcEzRAB9EhLKbdBA1h3zeA7rLTdvL4z4S+xlayT+hktmFs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UGVZbXZvS1kvUEZMdWR1Rkd0cmUwaHdSNzRtMDZ1WnBSUmZpc0hUVHR5cmVo?=
 =?utf-8?B?dHhZaTlCMVBwWGdiL09za1J2UmdRUFJIWk5uR1pkOS9BcWdBOTgwdE5JQkxu?=
 =?utf-8?B?dDVvNHBPNFZsVWhFOHI5WW1GbHBhRitieDdPOVpyc0hNUWFKWmtHanVuRXBs?=
 =?utf-8?B?bnVrMUpYZDhSWVEwK0VIQkcvWDcvMStUVFkzY3RhUDVaUFNmdU00UlQyMkRv?=
 =?utf-8?B?Yy90TlpxZnNudWNrQUpsbFdRSFNCOGZkZE8zL3pGdzFzeExwOUVDdWJpS1BZ?=
 =?utf-8?B?Ri96aDc4aEk3WVllUzZaUnFJYTk4Q09IRFBvcjF5VmlWeG84ZzVVUENmSzhi?=
 =?utf-8?B?bS9rUVhSM1htQjIwVG1aVm5LcHZFcytLNVFmTnpVekhOTkh4WDFWeStNU3Q2?=
 =?utf-8?B?TnB0c3o1dS90aW04V3RmVFc2WTYwd2tLNmszTlZrN3EzRUdKeEJPWW05ZzlW?=
 =?utf-8?B?SStjSFVFTGdFY1RnZlZIQjdjZkFBcVRyYk5IZ0xMdEczdk0xZ2tCb3RSSHVj?=
 =?utf-8?B?cW1OVkU5MkNTL3pNM2lTZVNaQ3hBTS9PQ2loV1dUUHRZQXRnYUQrR1BMNXh1?=
 =?utf-8?B?V0RsNno5NEFvSmVhK21CV2hTazZvaE5JYnlXSlNqUlM0b1dXZ3IrOEVtVmZF?=
 =?utf-8?B?UFFzYWs2Y3hFRUUwdmFmUC9qbmx5bThuVlg4NVZmS0p4TzFybWxKLzYzS0JB?=
 =?utf-8?B?Ukt5TUN0WmNRNUl1cWZTTFVQQXhLc05OQ2RFOS9ONWlCNzJYZzVTSGUyN2dq?=
 =?utf-8?B?SDg2K3ZJVWs0TXBIeDFYSmk0WU1JdWFZODJQTUttUmlyd0NQeWVuLyt0QXBB?=
 =?utf-8?B?Z3hmMGV3VlZ2aGpNblltQVVTWjQ2OVYwTXM2WGtiK3NyRmxyTUNKU083Ukdx?=
 =?utf-8?B?b0hKSjdnMEtrYlJQQUhpTWNZSG1SNExOTnVkUWM1NWFrZE9RSTVnVXBCYTdR?=
 =?utf-8?B?NERlaWRHTmovdTEzSWx6Q2ZxbE1Ia2VteGxlSzc5dXZxTmNleGFsTnZZYloy?=
 =?utf-8?B?elROSE52b2VDTE9LTENqSGErWFN1NThYNXVEM09ML29uVFJZZTE2ZjRlSnla?=
 =?utf-8?B?Z2tPMVI0YmtqRHhuaUFxbVJiSmNDQ1hGVGlEUUdBU1JXZ1Erb0dLUzI3UXBK?=
 =?utf-8?B?Y1l0UDgyTjd3V3FRRkJIVGU5V0dZejZOTXFsRG45TUtieW1Md043L3BtWWZi?=
 =?utf-8?B?YlVMSGZSNEFRWFh5MEhGaytiQnlOemNNd3lNaDJaLzhzK3JQaExjUHNSMTBN?=
 =?utf-8?B?ZzVxL21YZjBsWWhFUEdkMUNPbFRoQWg0UEw5SXd2M0haWm9mSE1Pc01iNktH?=
 =?utf-8?B?U2cvS2FhWGFiMVhCclhZcTVuWG1Vb1pFTmZiNm5IVUgvYUVxbGlVNzY0emMy?=
 =?utf-8?B?akt3VDNMODJSamF4MkgrYU02djlqVTFYQU5MTDZZQnR3MElBMk50Sm9hVmU1?=
 =?utf-8?B?NkdUT0JsNHFqc2FBcVlBVTl0QmR6SUxMcFhNNzIzNXVjVTZOY29NbUp2RDlP?=
 =?utf-8?B?Vmk2UmlNMks0SWNUR1BRdzV1NytTa0U0UFM2TVpxampJZDkrbUpVZG05YlNj?=
 =?utf-8?B?VHVnT2NlcXhqWmhpSmx4dFZSTjArZTZtWjVRMDlzNFplNFpEYVVreWtDanY4?=
 =?utf-8?B?SEdlbFRML2p6em41UEpTQVlndVhjaURzS2FxbFNDdGZIOVZBWFlZNWlWQXk1?=
 =?utf-8?B?UFJacFhiTHJDVFpNODZsVTVNNmI3aFloZkNZdXoxSjF2WU1uNUxRUFdrTEp0?=
 =?utf-8?B?elpyWklWQ2Q1eVllajJqRTYyTnhjKzF1amUyV25pSXlLMVB5LzhjVldtay9Z?=
 =?utf-8?B?em1nWGVvWklrQ3pKMXdNRmRFQmdKb2hVVUdOSC9SNjFJV1plc3J3ZDdUL3dO?=
 =?utf-8?B?MmZuRDZ2V1lleWU4aGdDNHNrQXB4cHNiaHN6bEcyeXE5NlQyaUpKVUc2RGIv?=
 =?utf-8?B?RTN3MXgzbjFiWHlkN3JsOHlsa1VqTWdvYzVwSmtrSXpoMjV6UXR0T0oyTHpp?=
 =?utf-8?B?bmtWQVA3bjhydVhVejJsWDFsZlduTXZxbU5MUU43ZldCeDQzUUtmMXZneVJt?=
 =?utf-8?B?STcxcUxaaWhCKzRuZmYvMzdRVlRncUZsakE5aTBVZGY3UzF2Vk90clNWVFZS?=
 =?utf-8?B?QThNN1h2MlIvU3dTd0VMZjEyT1hhYXUybW5YdU1Fblg0WW9JeHROMG5UMHU5?=
 =?utf-8?B?Rklmd1VnSzZsNm1BNDRNVjVyN05OcmJ6MXVadzZma2N1Q1dnMkl6UVc3OC9G?=
 =?utf-8?B?WFRCOWUrRFRVWWZ5MjVMUmZxaWJGNHBVdVFyRkU3dVlHeXBNZHpua2V6K3NR?=
 =?utf-8?Q?yxTZkAea8k1WBUqKKL?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77fca911-6fc2-4276-6654-08df57b3b450
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:22:24.6764
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9aFvXDjwyG9W0/2Kd66dXT6+EZXqGcra8zNf5V1yUzjPQERcvI6RwlZ54LbTBBdxLcSX61+tI29LkB/1q2XJUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6646


On 12/11/2026 11:04 PM, Gururaj Naik wrote:
> Hi Basavaraj,
>
> Thanks for taking a look. Note that this v1 series was superseded by a
> rebased v2 [1], where the report-routing patch was dropped (already in
> hid.git for-next via for-7.4/amd_sfh), intr_disable was converted into a
> Dell Inspiron 7405 2n1 entry in dmi_sfh_table[], and the 32-bit DMA mask
> was scoped strictly to pre-SFH1.1 hardware (mp2_ver < MP2_VER_1_1).
>
> To answer both of your questions:
>
> 1. Sensor behavior and dmesg logs on Dell Inspiron 7405 2n1
>     (Ryzen 7 4700U Renoir, PCI 1022:15e4, 16 GB RAM, BIOS 1.20.0)

Could you please provide:
   cat /sys/bus/pci/devices/0000:03:00.7/iommu_group/type
   ls  /sys/bus/pci/devices/0000:03:00.7/iommu_group/devices/

And one more test to pin down the root cause: with the stock
DMA_BIT_MASK(64) (no 32-bit change), boot with

   amd_iommu=force_isolation

and retest.

Thanks,
--
Basavaraj

