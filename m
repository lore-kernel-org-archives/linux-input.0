Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438396;
	b=XiMo4JZUSFC54ybR9GWEeL/jA3VW9eJDLPEHpMbD0sRJt/aLsSScLINSMz789ElKAWDO
	 btHD9YizLoX6b6jp/D063wTaK3WkPu9df6CNj5kdOQIDylliJ3MEtIdK1xhwNYLcuN0zK
	 0syDeny2eZQXMLz4m02xkhfjzwQVM2cmrszcZId65ZLxRtqnB/7DNUVoPrZ9ctEj5M4dn
	 4/4WGcRvTkHP0CQkL4LPvPoPtVkvXP+IzZ/npRLvF73/D0a7eIPJEQBNZb4hwgWv5Vq2Q
	 ZDaUTNHbqIMCkQQ+QKyBBpggz5CBU/yxUI7MVmTBbWT96H25czFO5FAkDU3Eo3X1AYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438396;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e5FGiL2pt0JqBdArGc/UMuPCXBjLNaJ9V4JgblMPguI=;
	b=ANIzv8AoZxZfZFK8dtRLUCL7Lvlby31IJ8bi9iIosuFr6jzz8uXHjCxJwRiJX0JtEerk
	 Hsg8LNXDPgnoOtjPFFwdczWRHTpUGOddcXUd0g9iGJd9/SO0CStpnzOnryTWT2EGKirqs
	 VsAZGlsbKR1zv7UiLBu/J21kZDUczzo1rSYeT0n5nyBJ+9HwQerhIFSEIZcAMn0desUId
	 wZCJQDnpsOnHBOXcPYsRqhwbnXgIaqBF5HJbxc4dwsj9qJUkIBYu4dI5/Fge9IJKrWwbK
	 wZ8g+I/I7BPMpy4ZUc3a9k3OC13zJ2YcNOtAQUQemO2ImwmRJhM2V9ae1J01bX1U6QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fIEuE2Vx;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Wn4XEQ+0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9A4606A320;
	Wed, 16 Dec 2026 16:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9A4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fIEuE2Vx;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Wn4XEQ+0
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFo3Jv933429;
	Wed, 16 Dec 2026 11:26:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=e5FGiL2pt0JqBdArGc/UMuPCXBjLNaJ9V4JgblMPguI=; b=fIEuE2V
	xamV/rzVdWBB7cFDALjI0ROjd29py0axmruIhhOwll0/lnsW0SGn0nt/W4uge2TN
	3LI+L7X+bE5FujCT2f9XXAqbpyQ+zA0pcRqSiyKwhCdMHtcjpn8/gDZrzGERzlBY
	ULVaJUIWSFfWml1M7GoI4R8ovf8LXkcKSV43AbQpQnfXAiF128b8Xnp51Xd48T1O
	/aP4fyrmUhRcAKFSM1ATSQz6g0jnFmU3eBsrZRTBfNir2ht6szDZRHlDa3FN+klW
	qTC5H9dG2dGVJ3IMuv+ZoMkpA9gRm60KqkGanmgagZH5iKucSjnHLLwlw+LJJjXA
	yxZRauW0MnHL/Vg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=e5FGi
	L2pt0JqBdArGc/UMuPCXBjLNaJ9V4JgblMPguI=; b=Wn4XEQ+00nuYQVG7YqtT/
	F0Hgrdiwna3Y8w47xw/uAozjuxkP3j8E++cpt1mQNCk3DweSiXfCR1b1QhBbDvYa
	VrsA3sjLtVoFSWkmc3/fTPTx6d/nvNKq3vxjxmhp3udYp6PBrFK2VqozMbxYoOvH
	O+bSTlxsNhpYZuUvsdVYRhfDxG8Z5slaNdw0RBU4f+5nzZGjSnK/XCxEgFi72oyE
	8jQVZq2c2kCYUdfNZk9x1M+C/LbYJ576o9NlfXwCNTZbOsS3wLUpcywgL9Tp6JDS
	BGTFxenlB6o6CnH+eYVZcUa1DmN0fkpawn8f3x/z3h60vuO0I4Ju6ZrDY9yfE/MZ
	g==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012034.outbound.protection.outlook.com [52.101.53.34])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfrews-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 11:26:25 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=scM5yqtdUBkE4hYyE+81aEG3Vue3DrKXs28kEmQh8CZwSQ+KD5EhETi7lNM87xj30k6yBFpQOhOQs+gwV/f7L92pXS94fBna6zl0dPadI4B7yc5XqnZtZ6zIpAux93mUTYutsrg1mEUj+jcyZS9zJWDX5JqjMLM1XRkh61ve60//ShwyKTqV+ZUW7ZGaEWZlpThKZz/tq24a+d5+ZN3TBgFL9Idq67EOC28/kz0L2bo78E0Ey8AcFenKV3xsOL++/xMxwj+0qbb3n28TI8zXrwCgHgIgqMdwDj+kpUyqbOd6OiyXOMUhn1N7ptaESvQudlgLAVW47SPPr/rTw12ZZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e5FGiL2pt0JqBdArGc/UMuPCXBjLNaJ9V4JgblMPguI=;
 b=EPKtB9NAm0Ap4xmL5vJaM73xL1hDy2hMmWbUibhkt4ExcMLQyhSZvOZjk8TSlfnENafpB1KF7GZZ9NM6I0bCWInpNP19V5pj7ukBruw4YXAGvRmJvr9xIZX0WfeRPA3z6t1jDii/hnWmiL9CvYSn6a49PUcX33TqJMgLXZ+uSx4pc5woeqyoNXyMYAt2RQotKZoRnUQuFkqnJVrnH3VU3vfSOINM1OevxE6SG++VrLw2imjF5/c+sDeZKrQgSdvSZAuwOJIRzY2mm8HytNb/UaFAs+9coEmUERJBZSciSJMkkS4hDTO9GaQaf/iQkjQ/h+u7ERF0VhiFRtUEZMUhJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV5PR03MB8412.namprd03.prod.outlook.com (2603:10b6:408:35f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 16:26:13 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 16:26:13 +0000
Date: Wed, 16 Dec 2026 16:26:08 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Joonhoe Kim <26rote@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
        Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
        Jiri Kosina <jikos@kernel.org>,
        Benjamin Tissoires <bentiss@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>,
        linux-iio@vger.kernel.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: hid-sensor-trigger: Power active sensors back up after resume
Message-ID: <20261216162608.38c2ff642ff59cd8@analog.com>
In-Reply-To: <20261216155355.10149-1-26rote@gmail.com>
References: <20261216155355.10149-1-26rote@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0026.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::13) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|LV5PR03MB8412:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f9642c0-5e85-45b4-2abd-08df5b914cf1
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|18002099003|22082099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261009221227099003|6133799003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info:
 4vz9Eg2JArF3lwY8B/+MABJ3npixbjlRP2T5qRvCI3Hf3GGCeO+PQT5TZgmWFoYQStRM2MSCQWrvEJprKojMGpco209Ab4Ui3kqeDW3B/hvkQrLC0Pn5y0MpcWgbAjkgVzvIglYr+5Yio4fyosbUw2NKmWs38wUit3RhqVoJG6+4ERhvon8l9lLrM8gp5mO/X634L+k/W7cazPGqsk6tP7fmMEXdBJB+Yxczbh6f6TwHGHn1hcl2JQM5XbqwerHWy5uKIfSM93oUGFveovYihlhioOb3ootbdgUESAjLD6fvbgeB/H508Ae2aOtfH0LXsuKYsBqPwqLxA/IR32nlyShrrZygXoCXKKUYkOkwB4+OqX/vuP0jwuTrd/tpUZ8CF09Wqw5b/GziUTp1i1eMx3O3YwsojGN4g4s+edEfcjd4b4CQd927Ec8Suhll8AWztJKtllPLet0FEpvYyZcitosFrKLuFbAJ2lfyNdXPZHRTnBkkhIheCVBXbcegvEkazRod1Nvc2/X/NgnJ/Es34uc/obarBmrsY7Sn0EiE9npM9bYrlWBH4+Ix7Uuwm/xYoJPUgL6q/oEZstk+mZuu0rZR+dqgwKulJftJTrKGS2aRisGuiCmhpP2lQptmuuPhwTv+PQDaQ8PvVUdrSEBZpcWCxAsd4UAL0x1eVNzy6hk=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261009221227099003)(6133799003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(11063799006)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ckFrQkxRd01CQUZsR3VuTU52VHNLVWF5L01GN2QrYjJGSGxSN1JCSmtHdmp0?=
 =?utf-8?B?bWhDYkh3Y2hrenhXOU9vRmxvc0dNMWJlN3hzeTJFSW1ZRmpkS0FCcG5Gc2Vx?=
 =?utf-8?B?bWVCQTQ3QjdFVE1LUDIxTWJhdExUeEZMNU1CTVpDTkI1eDdFRGk3a201OCt6?=
 =?utf-8?B?dGg3b2hGWkFGeHZJQ3JRNjRSZVhwL0pMNUxsZkh1cjMzSlJlYWxBMHRBNUxT?=
 =?utf-8?B?YzRQU1lta1pyNUZtT2NKNE9DRzgzemNoQ21XTWt3aVR3UHNIOVdRTXU0d1B2?=
 =?utf-8?B?WHdWa2pZS2ZkaW9lNi84RWM1eEV3M1hsU0VQTWZXZXl0M2hITGR0VGp0ZFRI?=
 =?utf-8?B?NzBNNW0yRWdTQ3ViSGxkVkorR0FxMDkyK05vcEZTOFAyR0tleXdURWo3Nzkz?=
 =?utf-8?B?U3AzQ3BsTlljU1RIZ0VXM3UraEozVEpmeG5jbkRrMlFYbnBaMTAwbzl2emhz?=
 =?utf-8?B?Q05SZkQ1NFcvc2tPOCs4VDhyK1M3b3NQLzZUWG9qYzExdkFxaXFsOEJXbU0v?=
 =?utf-8?B?bnNIejZnbzJwMENtOVU2TFNGMFVMRm1hSnVzcjFPckdnWlhUSnNmUmRPbTBK?=
 =?utf-8?B?c2dVZmdNUENTRThGdC8zZlFicVJ6TXJmZDZiOExQNUJjdC9GRFBRcms2cFQx?=
 =?utf-8?B?TWZ0VHZtMytIc0dnd3hMUlpvVVZpNThsT1E2VGN3cEs2aW9pNkIrTlM5VkdB?=
 =?utf-8?B?bWZ2UFFnb1RuM3RDVk5vcmVGOEx6L0NBRUpaZUtWZldRMGNHRm9SWGVpaytr?=
 =?utf-8?B?UWNyc2todWVxOXVnQ3lvMGhLME1HbHpEQ0dobnBYQlFoRUNtVk5rMDk4Q1du?=
 =?utf-8?B?KzlDaTRaSEswTncyZE5ua2EvZndOUG9vZGVLcm5vUVRmaWM1VUhweWl0VFpW?=
 =?utf-8?B?TTFkdWlvWWxZNkVuRUpKa2ppdFFYN05JejJtaEE1dWJtRTh0SGtWa05IcEsz?=
 =?utf-8?B?UFZkVUFha2xzUm5DblpHbFJQYXJkc1AybUl0L0E4ZldVV2l4MVpHT09JVyto?=
 =?utf-8?B?MlpiQmZuRFlsMmQyalRwMzVPOTFkeFFRY0tYeVNDWnY5RGN5S252VTExUVVU?=
 =?utf-8?B?a0Y4Yml6NHdDV21VU3VoTVVxeFFQS2VJRFZPMGpFZUlhMlNibmlJbmdPMFZt?=
 =?utf-8?B?b1R4OE91TzBRK3h5ZkVKSUZsdFRweGdqUnQ2M080cWNEd3duSzh2U1JCQ21i?=
 =?utf-8?B?SCsyVVBLVlV0VlhpRzhoVmNzd3YwSmlDV0FQajlMUGEreVQ4ZEp1TFAvcDVa?=
 =?utf-8?B?aVRSVFNPWER3cWhBZzhxVElIemRkYzgzZitQeUtjY0FVbU4yYm9VMFkrWXJo?=
 =?utf-8?B?bSs3L05VNkVLY0ZYb000RS9IRWZuaVd4Q2FadXllSGhtRGtKdVZHem9UMzlR?=
 =?utf-8?B?ZTRXemZmMi9PVGNtMGYvRCtuZCsxc2U5RXUrMnhERGdxbE51QjBVcUwvcEtP?=
 =?utf-8?B?MHBBOEY1Mjl4NTBIVmd1aDJXeWhudHdKQjNDRDR5N1JFcFVtaktRYk5RSVZu?=
 =?utf-8?B?NC9JOVN0aG5nWmFncHF2Ti9FZytZd0creVNPQm5zOHExVGk5NXF0ZS9hQXRV?=
 =?utf-8?B?Sjhqbno4ek1tcEpHbzR2aUNqc0J1eUR5SEU0Q3NOMmhpcythK2Y1U3A5K3VI?=
 =?utf-8?B?aDVnODVPd0V1TkF1QmZWNG1uYThtcFh1dG1NdWE5dXpTc1hyMElGUWh6M001?=
 =?utf-8?B?dFBPeHFEd05UYXNaWFl2Mk41OTZuS2RsN01sNGdibER5bmltSGtnNkJnVEZh?=
 =?utf-8?B?Zkc5d2JTeWtkQkJKUk1xT25ITFVGR2c3T1l2MldPazZKeXdJcDRCSlErZGth?=
 =?utf-8?B?U2FWZGdaN3ZhZGlpQW5idVpBL1dKWG1hSC9XQ2NCN1hJdXNEUGtIZ3VFYjNH?=
 =?utf-8?B?SFIzYzNTY3MzOEN3VmN5SjJyMjZKQzdCSTVkMFVNMHVZZUFVTWJXTXdvSWh2?=
 =?utf-8?B?MG1QUE9IRXJVZWdiNmg5MXBkM1pvVy9oM3NtTXVkTk4vaUxtdVpzVnAxOEts?=
 =?utf-8?B?WithSDkxRlc4dDIwSEFlKzlOOTh3Qy9jSW5jM1FuUFJHN3hidDRGc2ViNGJN?=
 =?utf-8?B?NzhmZWFmd013SkJ2bDA5V3JHSmJvU2VuRSszcTh2VG52akRxLzFsenFzYXph?=
 =?utf-8?B?Nis3NFVXOTFQZXJaWWVjdHllZWFNWXBRczNaMnE2L0RROUd6d1FwRHlLWlFQ?=
 =?utf-8?B?S0poUzc5YUJTSTFlWk1PaisrKzVhK2dSNk9VRU9YUkU3ZzIwK0t0NDZoOGc4?=
 =?utf-8?B?eEM3WGJsWVR2MzVSMnZEN3MwNlQ4aXk2cTJPcjJvbnhTOEpaNTZvYjVveXps?=
 =?utf-8?B?N1FyaWZIdit5ajh2QzhqTjcycEQvb3VlRFlrL05BeFR3UXVIcXRKUT09?=
X-Exchange-RoutingPolicyChecked:
	MNXMLgJbwzEhTS1g6aL0XaVU/k41oyF6zt/p6VN08JOkh3lZuYlaK7UM8+lI3chjraiZxEwl7UpAtuLYDJAU+q7lU4STDj9I2YkqrpteqiVmCjCjUlVBmjepE9eUX0leOdcMcPEpJgkYBRovlEnK6M3sqe6yl+DzNbUno+HDDrCoCeNFxIu+nYjBbgGaaAr55Wa05WTZCB8nkEAIo0n7FklxU3ZZTe+633PYCgoRYOwDDwhdBlvG9w9j+mKjoubS3CXIeAZ7mevyrM0wxuQZmE0IdUY/03J1UYqtsL8XWSBThBZFuiGQnYlsehtmbvnhMTZCFpuC5VDbzipK+rZRRw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f9642c0-5e85-45b4-2abd-08df5b914cf1
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:26:13.0833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mjJua8oPIROxybOK1x1QrFd60AQv3KIukxKA9rMqPQLBiLpUcQ94O2cVvRTD8kn5thSiTU5+96MqNZnfdvvKog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR03MB8412
X-Proofpoint-GUID: pmzZzorVQ2o6DISZCKuevyFjX-nJpoCV
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b22bbb1 cx=c_pps
 a=bMPlUhRHxnpMMWJsejB1Eg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=gAnH3GRIAAAA:8
 a=xCOAWxFQvE3nfaPYKdMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: pmzZzorVQ2o6DISZCKuevyFjX-nJpoCV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXykEz0n/VD3ni
 oVRgoPiHKiCrd6lTB0CWcDuRhz4nx1PP6kGVlc9ShfjzXtr9Ieyp3Jl2SRGhKQ1KsvsNZFYv3vX
 LDQP6xcSaV6X/oblJmiKJzjKv5iBEGcXs/9y7g4E3GJ/Lnt0L9toqcQw/ucSF3CFUOtg77e6pgG
 6l7dCbbQkyYk9rrFmtn0CQWH9vxfTF9bqsb6uRT29Izf7EnO5KDPLc0zhH19N9HFWTX0Hjcm1k3
 qONX03BayBRs3MxFGwObdu7PlLE/HJc6KtEePB2ii195jurerxTQwz1peBe3svzWBDLdMqw7JJe
 uVxeDxCT7vcksjTrl/PKWZcbTa89N1LBV82BhvUhd27LW55T2fToyg71xWOeWC2ZbY1vMIMBi6m
 OcfdH3HNvZd7x9z23q5T22xYd+6ZaCmM9eHGPZ6HoZROQT6tLsxAT5inYhcACtxdYwU1Q72Jn+1
 xl017ixwLliP1Df08eg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX9qXuN5PZRY1x
 z1gjNvzx+2viDfnV4MoKFa8Ulg32HaSSPOFKlV3ZTjztHZSCWzk5b83H29ZsPXszWbsWaafyXwT
 yOQDT3XuqV6/7Xn9FunSP/hU0KnE644MLYZ5Xe9nQd0/1lmURz4L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1011 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160065

On Thu, 17 Dec 2026 00:53:55 +0900, Joonhoe Kim wrote:
> When the last user of a sensor goes away, runtime PM keeps the sensor on
> for the 3 s autosuspend delay. If the system suspends within that time,
> hid_sensor_suspend() powers the sensor off, but its runtime PM status
> stays active. On resume hid_sensor_set_power_work() does not power it

I guess there are good reasons for this but still odd to me that we
can get into a state where the system is suspended but runtime status is
active. Guess is up to driver to make sure to respect the device runtime
status when it was interrupted by system suspend.

> up, because user_requested_state is 0. The next user finds the device
> already active, so the runtime resume callback is not called and the
> sensor stays off: raw reads time out and return 0, and an enabled buffer
> gets no samples. This lasts until the sensor is left alone for long
> enough to autosuspend.
>
> A desktop that releases the accelerometer when it turns the display off
> for suspend, and claims it again after resume, loses automatic screen
> rotation this way. A program that polls a raw value every two seconds is
> affected too: it reads 0 after resume for as long as it keeps polling.
>
> Decide by the runtime PM status instead, and hold a reference so that
> the sensor cannot autosuspend while it is being powered up. If it has no
> user after resume, autosuspend powers it off again. Sensors that were
> never used are still not touched, as their status is suspended.
>
> user_requested_state has no other use, remove it.
>
> Fixes: ad7532cefd11 ("iio: hid-sensor-trigger: Don't touch sensors unless user space requests")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> ---
> Tested on a Surface Pro 9 with next-20261215. Raw reads of the
> accelerometer work right after resume when its last user left just before
> the suspend, when it was polled across the suspend, and when it was in
> use. Without a user after resume it is powered off again, and sensors
> that were never used get no power-on request.
>
> Commit 6f92253024d9 ("iio: hid-sensor-trigger: Fix sometimes not powering
> up the sensor after resume") fixed the same symptom for a sensor that was
> in use, but counted as unused. Here the count is right: there is no user
> at the time of the resume, only an active device.
>
> An open report about the accelerometer of the Surface Go and the Surface
> Pro 6 and 8 looks like this bug [1]: no automatic rotation after resume,
> but on the Surface Go it keeps working if monitor-sensor is left running,
> that is, if the sensor always has a user. I have not confirmed it on the
> reporter's machine.

Makes sense to me

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>
> [1] https://github.com/linux-surface/linux-surface/issues/1681
>
> Claude Code helped find the problem and write the patch
> and the changelog.
>
>  .../iio/common/hid-sensors/hid-sensor-trigger.c    | 14 ++++++++------
>  include/linux/hid-sensor-hub.h                     |  1 -
>  2 files changed, 8 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> index 4709f74381a7..bfd61c8c53b3 100644
> --- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> +++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> @@ -187,18 +187,14 @@ int hid_sensor_power_state(struct hid_sensor_common *st, bool state)
>  	if (atomic_add_unless(&st->runtime_pm_enable, 1, 1))
>  		pm_runtime_enable(&st->pdev->dev);
>  
> -	if (state) {
> -		atomic_inc(&st->user_requested_state);
> +	if (state)
>  		return pm_runtime_resume_and_get(&st->pdev->dev);
> -	}
>  
> -	atomic_dec(&st->user_requested_state);
>  	pm_runtime_use_autosuspend(&st->pdev->dev);
>  	pm_runtime_put_autosuspend(&st->pdev->dev);
>  
>  	return 0;
>  #else
> -	atomic_set(&st->user_requested_state, state);
>  	return _hid_sensor_power_state(st, state);
>  #endif
>  }
> @@ -225,8 +221,14 @@ static void hid_sensor_set_power_work(struct work_struct *work)
>  	if (attrb->latency_ms > 0)
>  		hid_sensor_set_report_latency(attrb, attrb->latency_ms);
>  
> -	if (atomic_read(&attrb->user_requested_state))
> +	/*
> +	 * System suspend powers the sensor off without changing its runtime PM
> +	 * status, so a sensor without users can still be active here.
> +	 */
> +	if (pm_runtime_get_if_active(&attrb->pdev->dev) > 0) {
>  		_hid_sensor_power_state(attrb, true);
> +		pm_runtime_put_autosuspend(&attrb->pdev->dev);
> +	}
>  }
>  
>  static int buffer_postenable(struct iio_dev *indio_dev)
> diff --git a/include/linux/hid-sensor-hub.h b/include/linux/hid-sensor-hub.h
> index aa4ff9a95d86..0506e20a9e30 100644
> --- a/include/linux/hid-sensor-hub.h
> +++ b/include/linux/hid-sensor-hub.h
> @@ -272,7 +272,6 @@ struct hid_sensor_common {
>  	struct platform_device *pdev;
>  	unsigned usage_id;
>  	atomic_t data_ready;
> -	atomic_t user_requested_state;
>  	atomic_t runtime_pm_enable;
>  	int poll_interval;
>  	int raw_hystersis;
> -- 
> 2.56.1

