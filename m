Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798466693;
	b=QR8X6SXTPeyU/aSteQPMMoiCrmnaAyAsskwJN3prHsjXPD/qMZQkcb/6Ne3xJ/wrIpqN
	 sZCeESJA3tCmBRo9ORHfuxR4fDymPdNS91uwrMBKQGxhVDW6F1U3PpGyTRfMYjciv087t
	 i6ilULbpQ1iZsda2A8oHSAyg8kAP6sJId7fpfS7iiLs4lRSxaaEd8Oj6wIRKjEDb8us+k
	 Tdo4FE9pbCrG3MxtuHiuc+uSb5ZQHkRTCKAUd3T6kbf9zByhtK/4mi6xosjuLfvwIFZbg
	 rS1zrX0isrvFiParFqzVjQJ4hhWeBo2mmnJZlPBxOX7seFQsoMNiOjoApKOZdA4hWZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466693;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DLNlonpG7vLpiGkr4UceUIXMwy/CocORQZ6pES9O3do=;
	b=sJTKfIMKF8qRevMl1NYnk2laigIL/b2wenj6XeOgiSdYnVMzeXZFymBo0NsHQNNB45Eh
	 z081kOrlWs03ZhQVwOJCuRInN1kzdXRHrHNkpvA2BhAfO/vmjA0D6+qK+OEJXedBw3rxl
	 w5CmiBHmYFEDUD30R4pcicm88Gwl8rsCX3FH/cKpZ6ejYnuQfnjevwgKjiEIVpf6STVIB
	 bonVrlAS7F6kjqfK8O2MGxbyP9wtUZPjmnV12tHBQkNTHKt5PcFFsBy0jDDgvtCQDQYji
	 nfjFekDLxYOPPyKIJdyVjUSJIxeP/KBKKQoauiFf93/2mAV+vnKEiarpotRvA3v5b4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=outlook.de;
	spf=pass smtp.mailfrom=outlook.de;
	dkim=pass header.d=OUTLOOK.DE header.i=@OUTLOOK.DE header.a=rsa-sha256 header.s=selector1 header.b=C8fr4cVo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.30
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011030.outbound.protection.outlook.com [52.103.33.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419E7606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 14:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=outlook.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.DE header.i=@OUTLOOK.DE header.a=rsa-sha256 header.s=selector1 header.b=C8fr4cVo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NxDF1pGM8YZIts0ZCo7cXyQvT1kgYqZ4dxlotfSz7zDq4ijh4n0QQPCpzcEoh4PHMOSzgNA5GBL0ZovA63L/uDsFkw97+JazhB8ao883z75qKsZpROTGlHPYX6gjzXwTUHy+xOHh8DIr60C+3RmjYAgLrmwBBu8x30Uw5HNgxa3f8In5g0LImYAz1l50fNGmlx9eKL/oc6rKqWNDZdKHyEoMrXbtJwMbSuBibJiejm8rmsxY6wXgtarfX2U418y0BH0pBbHNiBWxVOTqW8SE8X5eojXhiTtD+o/I4SruLRONplqEoCQ4z5nyfZWSKbgw7pJaiuuhryPfVfPDgLS8Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DLNlonpG7vLpiGkr4UceUIXMwy/CocORQZ6pES9O3do=;
 b=gCKWWFYewuEqtPji6IjzgtvjbOUas0dbNltQbtFgO2VpbI/Iq070pA3phcn/Ag7Kc9B3UwNVEZ4oDT/cNdjCbe4IR81iVF+9ZJdSzK2fKzWeCCbm5Sot3ryLzlNcMXdT2Q8yAzuEaW32vwbdQ3QxzvEkdH/HM9fzQasky9gfgY+h+pkAYxmsEl8BOzm9BdJTKM0dSsG0VfiP5WDHQKS7ryuUsxqB3apNyevbwLd7PPwrQhpOugiQEbG+RNuxbMcsVCv0HxB1Rk9czls9RO7dpI1MmUN5ieQIgnut8P7NkTRCSN23P0zPRqdGkbJLtOAhJ+/9ihPx6mpYIOTUkuwp4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.DE;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DLNlonpG7vLpiGkr4UceUIXMwy/CocORQZ6pES9O3do=;
 b=C8fr4cVoww5XWbYnMLuZ6HOqyHgee7BVHv/0HB3eiUBU9Tc2pUb0HDa48i8SgeRDlAQ2alUEsjsVKV1We5Qaa9xe0O56p2Y7h1GZbMiFFBxuLCjCBEVGUwOoMix86NltSSjzrJwtcpxsI12ee9eBlin+FspddSoX8eumw4gAB48RzKnatbwI6NCc0rID7KoF2MVmARWrBYPmDa47tOrY/1ony+qdGylorGg468VkXQ7NKsbdf8PA/7VvkKDhQmraKsBZb6sTTIJzS+rKwoWXHq07tWzC7GEdKjwzFszbc1NxvFYuqX5cR0aH9rzQn5w9OdjsabOkhueZvDBMwPe2Dg==
Received: from AMBP191MB2886.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:6b0::11)
 by PR3P191MB0859.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 28 Dec 2026
 14:04:50 +0000
Received: from AMBP191MB2886.EURP191.PROD.OUTLOOK.COM
 ([fe80::f9f:9408:b010:9883]) by AMBP191MB2886.EURP191.PROD.OUTLOOK.COM
 ([fe80::f9f:9408:b010:9883%6]) with mapi id 15.21.0731.011; Mon, 28 Dec 2026
 14:04:50 +0000
From: =?UTF-8?q?Luca=20Rodenh=C3=A4user?= <otzelot2021@outlook.de>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Subject: [PATCH] HID: evision: Filter spurious key reports on the Sharkoon SKILLER SGK30
Date: Mon, 28 Dec 2026 15:04:36 +0100
Message-ID:
 <AMBP191MB2886F30910526C2CF1B5C076CE22A@AMBP191MB2886.EURP191.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0166.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::17) To AMBP191MB2886.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:6b0::11)
X-Microsoft-Original-Message-ID:
 <20261228140436.146626-1-otzelot2021@outlook.de>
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
X-MS-TrafficTypeDiagnostic: AMBP191MB2886:EE_|PR3P191MB0859:EE_
X-MS-PublicTrafficType: Email
client-request-id: b45084a7-1e86-4583-9b3c-55b50f3193d8
request-id: b0922126-ad7f-4bf7-9d12-08df64eb89ab
X-MS-Office365-Filtering-Correlation-Id: b0922126-ad7f-4bf7-9d12-08df64eb89ab
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|5062599005|25031999004|24121999003|25010399006|260925184616899003|4140399003|17081999003|55001999006|22091999003|10092599007|261223233016899003|12121999013|24021099003|23021999003|5072599009|6090799003|15080799012|39105399006|24071999003|20031999006|8060799015|19110799012|25131999003|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?d2VHNi9EZGdpS09nZXdSOWY0and0b0pKQnd5akZUZ2dZODNEZy8wNmZNVi9h?=
 =?utf-8?B?Z1ltb2c0dW9BaHpVMTB3NWc2dEdOQXdvd3k4TElQVEFBbnVPeWJJWHdXeGdm?=
 =?utf-8?B?cGlUa0VrdHhBUnBUYWZKcjBEeEQ1bWs5RnQ0VC9lUzQ1NjlMTmFMUCt2cGJP?=
 =?utf-8?B?WE9pajR1ZEVjcHBzRVlpQkdibU5GbEo3cXprUWQvallLcjZtb0o3eEQxTG5F?=
 =?utf-8?B?NUxtWFRSaVdTdHlPL1d3RHNpVzZPY3ZEa2tabzcwU3VpRkFNUDNiNmVtODNm?=
 =?utf-8?B?aTFJZ1hPY3dGc29IcWRxUXVWK1YybTFGb2RJMGZoVDRsOW02NnNKTnRkRGFp?=
 =?utf-8?B?alhpM2Vva2F0bmIxQk9ncmI3TFkrb2VJK2g5OHBIUlJjS0NITk1LM0w5UHNK?=
 =?utf-8?B?TmpPaXJSam9kNGdmNUtFTmJGaTl5UDJoRlhPNkNjazlxVkd3ZUp2eE80MTU0?=
 =?utf-8?B?YmZyZ0s1TUFxN0FIQk5ZRXZxQjdIV3Y2UXdXdlRYWGRnUGRoM2sxYzVxVmU2?=
 =?utf-8?B?eEpUdlVES05sSzFSWjdhaE9LSEFmWWxuYU85eUN6YmRvNWhhU2VQS1hxbEZi?=
 =?utf-8?B?eWw3R0dYSndvWkdNazg4YVo3cXFoV3paYS9VYkQ1dVpvS2ZnTTlxaTFnV1dS?=
 =?utf-8?B?ZG9SaEg3UlZoQkZNaFo1aVYrdlRiQzZQUWhscFVXUGlXSWJUZy9zR05kQmRO?=
 =?utf-8?B?cDNZbHRQeWRpcmo3VTN1aU5nS3I5V3R2b3R0S0pLclR0ZSttOEE0b2tSWlE0?=
 =?utf-8?B?Z2xmUElNeEdpUGFFVHRreEtmbm0yeUVNckQ2U2dJK0oxeGdvcVZyTEpBN3FR?=
 =?utf-8?B?QUpFZEFmUUNBVjFUcFNaSGc3cG1SV3FQbnZMd0V1WUZPcDU0V3U1Tk5VcFlS?=
 =?utf-8?B?YXNlUFBrUi84SlA3KzdzaU02eE9va3pRSll5b3IxOVl5ZC83OEg0bHpEcDh1?=
 =?utf-8?B?S1B1NnBMakFxVHdLVUZSS1NiaCtmY0RvN1RmeU1wck04Y3FrbEJxenhaSFVQ?=
 =?utf-8?B?YTFXTlNqemszZVNxTnJlRTdsV2Zxc3BzMVdIQlcwVmNNNXhxajVSWTg2RUMr?=
 =?utf-8?B?bEJHczBOWlNWRWtHZGVTeUlzTCtYQmdOTjd3cTVBdDdkNEJoZWp3dUE1YTZj?=
 =?utf-8?B?SEQzRGVVcTNXOXBrMjZFRVg1Q3I2WUFuc1pqYmEvTHF1SlMvUGFIWm5HUlFz?=
 =?utf-8?B?cm9wMDdWSWtmc0RFVUN6UlI3L1FWaTlEOGZseGg3Z3FqTHNYUm5BT3lBS1dM?=
 =?utf-8?B?OHB2WmVPaVNOb0NPQWxUTGcxT0h0MjRPaUNUYTV3UE1scER3K1BGazdVRWh6?=
 =?utf-8?B?dnp3bFZNUkZHQ2xsSXN6bWk4WnNjQnRrZktVOFBPYUNRWXJUVG1iWjhiTkFC?=
 =?utf-8?B?RDBnLzluKzltU0h4emFpQW1aRitiTlE1b1BobkQ0WE1lenFzeDlIMXdHdDRE?=
 =?utf-8?B?bDNmMjlRRnM3TVlJWFUwZmV6Zlk0WnBVQkI2bm4xMEQ5TnA5cnRzZTVtVFY5?=
 =?utf-8?B?ak5McTViYnlLaklWczZTL0c0b0NDVFNORWY2Y3RTcWZScTc5WTVad1hNSExv?=
 =?utf-8?B?eVNvNjRRODdGRWFScnFlZXlpc1UzUHBudjVMcGZ3RDZidG5KbFlCZEZxWWpt?=
 =?utf-8?B?UW9vZjJ1ODY4ZHN6UWZ2S002akd5YTFTaHJGcDdRcjRIRGpNQVlZZTF4UmJu?=
 =?utf-8?B?bmlMVUFscTlrU3dVbFFjZ2Fia0N4S1VVQmlsREtuUWJZMnRpRVJkdEkrRk9U?=
 =?utf-8?B?STc4dGpCbGVCOEVZQ3pvaGt0RUxmUVdaRVRISmJOcUZSTjFDMXhvcHJpQzA2?=
 =?utf-8?B?UWVtWG05azN5RVJHbUdhQT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d3gwUGd5WnpsSDM3S0xXMG5oUThqdmxKQk5YcXFtenYyYmYzQ05zUHJ3aklZ?=
 =?utf-8?B?SE9TZ1Y1T2NLNWhlemRERVFCNHJJRWY3Wkp5TVRIK20zM2szUXRCWHp5amtT?=
 =?utf-8?B?bHZxZlA3VnNURHhsT1F1YURtbXptWUNPTmltRi9naVBoU3FWTUpsS2dQc000?=
 =?utf-8?B?WkxsZC94b1BYaTdEdUgwbVpiclUyemdlZTVucUc0dTFtSElMSWRtZFV6RzQ2?=
 =?utf-8?B?YnhpVUVSVWcvNEVXUDZsZm5IZisyaEhITVdvNVZob2oxMUwxSmdIUEc1cXdF?=
 =?utf-8?B?V0IrNDdKLzhDbW1FUEVCTnh0cUM2SDk2WmEwSkRHa1NSMFFGMm4vbkV0S25I?=
 =?utf-8?B?SWhUMkM4NXJ6dXRZVFdxN3liOGtkaU1kN3RvaVJhRW8rSkxTL202dXB2dE9C?=
 =?utf-8?B?NkdkVnBPYkJYQUNFQ3YvelNKNEN0bjRycytqZG0rc1NQazdOZm53bDlxQ1RQ?=
 =?utf-8?B?RUNBb3YrNFVNSzdubk4wMjRsV1pXVnRvQkJ5eE5NYlJEOXhpVkZoWTMzeEU5?=
 =?utf-8?B?Wm9GZ0JXSHpmSWtHdW9JQ3ZGZFFaeUNQdEtETGpUMkp5Tkl4NWpNdGRiQndW?=
 =?utf-8?B?YWs1MytkRDBNMnlqN0lPckRYTG5yNU1veVh6RlRtczJIbS9WdERDdVhjbjRk?=
 =?utf-8?B?UUJhbjZPeUc3amRBSTloUE1sUkg3bG0rUm15ZkJBUUdPSlUyK1hPZ2o3bjQ1?=
 =?utf-8?B?Rlp4STJtR3Q4dXVVZitxM2Y2eXQzc1ZlK0tzSmNCUXI0cGVMMEhpVjcyWU92?=
 =?utf-8?B?bFh4cXpCMGlmajFvMlN5aEp3cVh5bTVxUi9tL2w2engxbjB2SWh5amk4NUNB?=
 =?utf-8?B?b1FMaldORlA5QmttUGEvTjk3Q2d5M0FoMUdReGcreUdubmxTUVNYNVJGcTJZ?=
 =?utf-8?B?aXlmUmZ0a2ovM1hTYXlLOXIzdjZ3UWx1Ty9PNnlycUhucGMySW1MNE96dzA1?=
 =?utf-8?B?dWkwTmdveXYrdzZUT3Izclc4UmR1VkErYlVsT3dYd0lIVGdHNnVmSlFjUnRX?=
 =?utf-8?B?TVJWSXZvVlNvTkNFSU96bUR4VUg2MFZsQ2dwT1RKWmY0L3RENkFndHBqcENh?=
 =?utf-8?B?bTNKT2VEa3YrS0plTU9TN1YzMVJqNy9EdWpIS1dlcEtJNm1LVnQzV3BKNVlR?=
 =?utf-8?B?eUtuT28xZ3JPcWFjK0tERlM4ZnpTYzh6TmZrTGVUUUpJcUcvdEMyemJQZitH?=
 =?utf-8?B?akM2dk84dmt6RkJKUnUrWEUvR1RJYzRPVkEyUEVhTXZYcWNqdVRHWHV3M3c3?=
 =?utf-8?B?ejU3akdCclV0VHNOVGNsd2dMU2cxOWhVcytwN3hkYXBjZzI5R051N2pFU3VT?=
 =?utf-8?B?UVNNREw5OVZ4RmxkV2J1T1RxMUZIeVVsano0WnI3bmk0dyt6NzZRNUhnVHds?=
 =?utf-8?B?cytXT0lYRFNJdTljczJaUzVaTXRVQVc3UjViR2Q0M3NhcTgvZjZQL3Z4ZzA3?=
 =?utf-8?B?MlppK1o4L084WTJqR2M5UDNlRU5SRk4rSVIwSHN0VklMaWMzenlYWk84ZlQv?=
 =?utf-8?B?Y3VHSnRrQkVHTjdLS1JnOFpPd2VEcURxTG9TRXM0OFR3VXZqZUdvejUwZ1I4?=
 =?utf-8?B?Q2VlYmtMc3VudURqRFZ2Y1BFRVpzaEVNUFhDb3l1MnNsTXZwbW1oeCtxSzFI?=
 =?utf-8?B?OUgvZlZUcU9CN0ZENitMNzRxVSttUGc1OFpZUVBNdUExbWpEbjZJaS9qd1dV?=
 =?utf-8?B?N2J5YUhueG0wYmJOQ0xUMGpyUnpYckl2aHJJaE0yNjRwZ3pFSk9EUnNjU29n?=
 =?utf-8?B?YlFLa2g3SXVsSTZwOHNXMWF4MGxuY1NBREx2YWNzU2V0SmpLaUsrdGFpOUZO?=
 =?utf-8?B?K1pkWWhOWUhET3gxcUlZSHd5Q01jYXZISktzaTFPVDUwVm9MdytiSEJMZ0xD?=
 =?utf-8?B?VXA3emo4L2d1YjN4LzIyM0EvdzREUndkeWRJTzlwRXc1eUtxekp0VHJNbUlK?=
 =?utf-8?Q?qLJG0wGOvAZYKcyQjNciVFV/J6I12wZ+?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-061ba.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: b0922126-ad7f-4bf7-9d12-08df64eb89ab
X-MS-Exchange-CrossTenant-AuthSource: AMBP191MB2886.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:04:50.1280
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P191MB0859

After OpenRGB queries the lighting capabilities of the Sharkoon
SKILLER SGK30 (320f:5016), the keyboard can send an extra Consumer
Control report for each key press and release. hid-generic maps
these usages to KEY_UNKNOWN. On a GNOME Wayland desktop this
interrupted arrow key repeat even though the regular keyboard
device still reported repeats through evdev.

Ignore usages 0x0500 through 0x06ff on Consumer Control report 3
for the SGK30, as for the ICL01. Other keyboards share the USB ID,
so check the HID name before filtering. Keep the 0x0401 and 0x0402
exceptions specific to the ICL01.

Keep hid-generic's per-application input device layout for devices
with this USB ID so that keyboard and mouse applications stay
separate.

On the affected desktop, filtering these usages restored arrow key
repeat in all six post-query holds. With hid-generic, repeat failed
in all six holds before the module test and all six after unload.

Signed-off-by: Luca Rodenhäuser <otzelot2021@outlook.de>
---
Tested on a physical SGK30 (bcdDevice 1.19) on Ubuntu 7.0.0-56-generic
with GNOME Shell 50.1 on Wayland and GTK 4.22.4. The keyboard was
reconnected to the same USB port for each run during a single boot.
Left and Right repeated before the query in each run. Each run had one
acknowledged query (report 4, command 0x03, length 34, offset 0).
No lighting change was needed to reproduce the problem.

GTK repeats per hold after the query, excluding the initial press

  Driver                         Left  Right  Right  Left  Left  Right
  hid-generic                       0      0      0     0     0      0
  patched hid-evision              45     43     42    43    44     44
  hid-generic after unload          0      0      0     0     0      0

Cursor travel matched the GTK press count including the first press in
all 24 holds. In all 18 post-query holds, usbmon recorded the regular
key press completion before the extra report. With the patch the
extra reports still arrived over USB, but the companion input device
stopped emitting KEY_UNKNOWN. The regular input device reported arrow
key repeats through evdev in all three runs.

In an earlier capture, all 55 three-byte packets with report ID 3
were within 150 us of a regular keyboard report. For all 54 changes
with a known direction, 0x05xx matched presses and 0x06xx releases.

On a laptop the same keyboard repeated with either driver. Typing
and volume control worked with the patch. Two early trials were
inconclusive. All 15 follow-up Right key holds ended on release.

In a separate laptop test, a hidraw utility selected a rainbow
effect with either driver. With both drivers the owner saw the LEDs
go dark briefly on the first keystroke and reported missing input.
The USB address and both HID instances stayed unchanged within each
run. With hid-generic, setting a static pattern instead did not cause
the same symptom.

QEMU/UHID tests covered a different name with the same USB ID, a
different report ID, ICL01 and TeLink behavior, and 64-byte hidraw
transfers.

The owner reported the problem and performed the physical tests.
Asked to diagnose the repeat failure and test a narrowly scoped HID
fix, OpenAI Codex analyzed USB captures, wrote the patch, changelog
and test tools, ran builds and VM tests, guided the hardware tests
and summarized the results.

 drivers/hid/hid-evision.c | 51 +++++++++++++++++++++++++++------------
 drivers/hid/hid-ids.h     |  1 +
 2 files changed, 37 insertions(+), 15 deletions(-)

diff --git a/drivers/hid/hid-evision.c b/drivers/hid/hid-evision.c
index 3e7f43ab80bb..d5ef0ebbec0e 100644
--- a/drivers/hid/hid-evision.c
+++ b/drivers/hid/hid-evision.c
@@ -11,33 +11,51 @@
 #include <linux/input.h>
 #include <linux/hid.h>
 #include <linux/module.h>
+#include <linux/string.h>
 
 #include "hid-ids.h"
 
+#define SGK30_NAME "Sharkoon Technologies Sharkoon SKILLER SGK30"
+#define SGK30_CONSUMER_REPORT_ID 3
+
+static int evision_probe(struct hid_device *hdev,
+			 const struct hid_device_id *id)
+{
+	int ret;
+
+	/* Keep the separate input devices previously created by hid-generic. */
+	if (hdev->product == USB_DEVICE_ID_EVISION_SGK30)
+		hdev->quirks |= HID_QUIRK_INPUT_PER_APP;
+
+	ret = hid_parse(hdev);
+	if (ret)
+		return ret;
+
+	return hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+}
+
 static int evision_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 		struct hid_field *field, struct hid_usage *usage,
 		unsigned long **bit, int *max)
 {
-	/* mapping only applies to USB_DEVICE_ID_EVISION_ICL01 */
-	if (hdev->product != USB_DEVICE_ID_EVISION_ICL01)
-		return 0;
-
 	if ((usage->hid & HID_USAGE_PAGE) != HID_UP_CONSUMER)
 		return 0;
 
-	/* Ignore key down event */
-	if ((usage->hid & HID_USAGE) >> 8 == 0x05)
-		return -1;
-	/* Ignore key up event */
-	if ((usage->hid & HID_USAGE) >> 8 == 0x06)
-		return -1;
-
 	switch (usage->hid & HID_USAGE) {
-	/* Ignore configuration saved event */
-	case 0x0401: return -1;
-	/* Ignore reset event */
-	case 0x0402: return -1;
+	case 0x0500 ... 0x05ff: /* Key down */
+	case 0x0600 ... 0x06ff: /* Key up */
+		/* Other keyboards share the SGK30's USB product ID. */
+		if (hdev->product == USB_DEVICE_ID_EVISION_SGK30 &&
+		    field->report->id == SGK30_CONSUMER_REPORT_ID &&
+		    !strcmp(hdev->name, SGK30_NAME))
+			return -1;
+		fallthrough;
+	case 0x0401: /* Configuration saved */
+	case 0x0402: /* Reset */
+		if (hdev->product == USB_DEVICE_ID_EVISION_ICL01)
+			return -1;
 	}
+
 	return 0;
 }
 
@@ -57,6 +75,8 @@ static const __u8 *evision_report_fixup(struct hid_device *hdev, __u8 *rdesc,
 }
 
 static const struct hid_device_id evision_devices[] = {
+	{ HID_DEVICE(BUS_USB, HID_GROUP_GENERIC,
+		     USB_VENDOR_ID_EVISION, USB_DEVICE_ID_EVISION_SGK30) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_EVISION, USB_DEVICE_ID_EVISION_ICL01) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_EVISION, USB_DEVICE_ID_EV_TELINK_RECEIVER) },
 	{ }
@@ -66,6 +86,7 @@ MODULE_DEVICE_TABLE(hid, evision_devices);
 static struct hid_driver evision_driver = {
 	.name = "evision",
 	.id_table = evision_devices,
+	.probe = evision_probe,
 	.input_mapping = evision_input_mapping,
 	.report_fixup = evision_report_fixup,
 };
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9ff3b4fa5a27..c32f84d8b62c 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -530,6 +530,7 @@
 
 #define USB_VENDOR_ID_EVISION           0x320f
 #define USB_DEVICE_ID_EV_TELINK_RECEIVER 0x226f
+#define USB_DEVICE_ID_EVISION_SGK30	0x5016
 #define USB_DEVICE_ID_EVISION_ICL01     0x5041
 
 #define USB_VENDOR_ID_FFBEAST		0x045b

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
