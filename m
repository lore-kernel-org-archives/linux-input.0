Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242860;
	b=b3jJJ4bqZfoUpgjly6zI8BJ0Jm1+gpkQAWDSz0BxCaPRhQA6a+Y/cTq/yUYugDdHicrO
	 AH6Nja3q3AkcJR2hKuxoqGM/CAl9WmmwDoXrYXObSdK2XfDytI0BXbjkwI8rgfC2IhiGe
	 WAviUdTzznCoArsOeqtUM927fDQwy9jQTJzy9QliTB4NfwwbmtV1iMZileTqB8X29Zig4
	 64z2FbZ0DgBk4KYzV8/51F20Gan6mCU8M6sw1CRIQmpcCGdIZ/FClvmk3qeojqnUWwRGv
	 aOfRUZtBPFJZPgKsyso/t5y39gmcgNK2bj6cUkGbaQOS++wve+vGWcE0kSe5WDW9cDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242860;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=imojdXP71ndsWhJYugqrPD2tjmH+qE0o4kFGrVOEjro=;
	b=uM7jMdEwiZij2xzw+GLWH8drnWU7U0j7p0OOIlWnCTA1oUgSlccUrrZAmgSFOzkxKeAn
	 fw1UpGD8kQHlB+6EsBJ0RmR4hgNmEm4Wi4cxKgkQXhos3gYDIr5gDvM6rBPtr5frGsU+A
	 RWQDgdJJSwkfronen/TyT0OOmyobZbP5Jg+Hv6ndi8XJfi8ittPnWTM3ik6umsGmKF/yK
	 3vCNtrbbLh6w4KMM9k13LCLtE6VE3ZyrHlEygxVRgMEPJD3LLW2P1Ghh7dMvmnW07xdSO
	 EGVb5pxU1wQeIBtJu3ZgRETipXSJBnklqL56jlfE0xzlUd9aKEngE7L/OY6AugEJgAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.it;
	spf=pass smtp.mailfrom=hotmail.it;
	dkim=pass header.d=HOTMAIL.IT header.i=@HOTMAIL.IT header.a=rsa-sha256 header.s=selector1 header.b=CCIQ3WkA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.33
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011033.outbound.protection.outlook.com [52.103.32.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E123606A322;
	Wed,  2 Dec 2026 20:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E123606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=HOTMAIL.IT header.i=@HOTMAIL.IT header.a=rsa-sha256 header.s=selector1 header.b=CCIQ3WkA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ky+5OUCuU0lDLMNX5Ma0uNTr3dLpW3P8pa2+WD3A1BRXBT0nVhGx5uE+ZXm/4ELCaiy/bjfP6cJgH0FEW9JGeAgm/ZcM19xohGBm7GS5/3gVCdx+6uvvFYdBqpeHSzACZDFmDucf/NGzvezcjo5l3oJR2kOMBgxKwFZbf5s3/HySvThT3OJFND7FRcENU0ngylnw/9vtirfUnx4JNCDRaGzdCN9dmn84g6VvxLpeBMpUx9zdOwK9B6VzLnCzBVBuLW7WGgxuZSFY7l9NdLcM5Eo8Z+PFsPKmNlhdn5fBaLK4NXVKoFnAuso1CyZsHwqlRci6QuGnHYcDkTmoa4qXwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=imojdXP71ndsWhJYugqrPD2tjmH+qE0o4kFGrVOEjro=;
 b=ONpdculDFgxJ4PMsovKF/Qt3iZYIWyVaz4ezRzX2VjvKQZWoAmJdav+QXcPjlFQFNRpOnM+oYSyVI4B5M2SlTQq2Y8IDGLMgwBcoNB9rJCvh2ftqnMy9p8N24IDWWfwv+IlIfpcmD9NM5JHWvBSE58we92UFvhegfuCczX8KY/oUz6oi8+5P31QDb21WzLvLNCLKknVEm85tsNhkCz34a1Ff7mzSbNuDDc+MStq2vgr2ev+ICjw/blWPOBUbr04OSDv86p+xmpuZCHuM7crm5meDmdSMGGjQKut9PUoYGVqRmPpYg36cOBNBZ7atwrsNlECXQTWRfGY6DDDKdgwaqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=HOTMAIL.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=imojdXP71ndsWhJYugqrPD2tjmH+qE0o4kFGrVOEjro=;
 b=CCIQ3WkAKRDKhIBX4Y1m5R6shdCKics+WwaGsmb5tSHoT+f8wEouY154YVe8zDlsvn9teFzCy/3i3d1NTUVeDprEZxT0QFqg/0BoRmm07RxBL+H11JR0mQYWq0PskLr0mn/PHMuT7I4evp34f0atL/7O15aCr9IK6CqWTymhA30UcOy+yYocbOh3nZa+zrebI5BCIPfNXp/Pi+wzR3k9jBH7wqhTZEPxz0OLuHfVLjcdfbyhV2RVUnBviy4FldzDmVi7u1RgNjwW4kWbY4ZJK5KrXfYMz0luSBalvUpDy4Y9VFQgfvynPDn3RSlP0yM1vrH7MzdGv9KxUpJ5Bv5lvA==
Received: from PRAP251MB0706.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:294::21)
 by DB9P251MB0617.EURP251.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 2 Dec 2026
 20:20:57 +0000
Received: from PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
 ([fe80::830d:4c6d:e6b7:769f]) by PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
 ([fe80::830d:4c6d:e6b7:769f%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:20:57 +0000
From: Marco Mattiolo <marco.mattiolo@hotmail.it>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, Bjorn Andersson
	<andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa
	<abelvesa@kernel.org>
CC: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>, David
 Heidelberg <david@ixit.cz>, Marco Mattiolo <marco.mattiolo@hotmail.it>
Subject: [PATCH RESEND 2/5] Input: s6sy761 - Add optional reset GPIO support
Thread-Topic: [PATCH RESEND 2/5] Input: s6sy761 - Add optional reset GPIO
 support
Thread-Index: AQHdgpqjnMWMFXsK+UukBCXFGYwSEw==
Date: Wed, 2 Dec 2026 20:20:57 +0000
Message-ID: <20261202-crosshatch_touchscreen-v1-2-bb7b5d83ca76@hotmail.it>
References: <20261202-crosshatch_touchscreen-v1-0-bb7b5d83ca76@hotmail.it>
In-Reply-To: <20261202-crosshatch_touchscreen-v1-0-bb7b5d83ca76@hotmail.it>
Accept-Language: it-IT, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: PRAP251MB0706:EE_|DB9P251MB0617:EE_
x-ms-publictraffictype: Email
client-request-id: 221b1d4d-fc27-4da8-95e2-bda560dcd8da
request-id: 9e003560-d605-4f3b-3e9c-08df50b1c611
x-ms-office365-filtering-correlation-id: 9e003560-d605-4f3b-3e9c-08df50b1c611
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|51005399006|24021099003|55001999006|8062599012|19110799012|8060799015|31061999003|38102599003|37011999003|12121999013|25031999004|41001999006|21061999006|15080799012|40105399003|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?MEJaQ2p4cWdUVE9yUnUrUnRoaDFDQUVZQ2FnUlZ1NmN2Wi90Q2dyY1ZUdWs1?=
 =?utf-8?B?RWszZ015N09scnl0a1NJVmFqWnUzS2h0OTJKSVJnWE8zbmVIOUI4NDhEQmpV?=
 =?utf-8?B?YnpxWXRIL3hxc1BacG5iaEJVTDdQQ2t6ckJvZmdjdzFsVUdsUmIwemRMYlpR?=
 =?utf-8?B?aHoyYlFLcVVscm9TOFU5emVDd0syR1h2Y3ovNCtERzRqTHdCMVpWQklxRlRq?=
 =?utf-8?B?K2h0V2R0bmpPd3NoajdsdXUwMW9KMk8rekplSGpMcWdMYkdCV2EwMmhuTXpV?=
 =?utf-8?B?TjRmRmF4MHBlRjB2UUtSdVdTbHJGb2Q4eDdldHVRN24zOFJjL2N4TFZmZkVW?=
 =?utf-8?B?elF5T0xCWWdPKzQ3V3JZcUdUelNsa2hPZVltcU03OXl1bWF0RDZzc3EwRzVW?=
 =?utf-8?B?TEorQ3hPb1luVWlFeWJ1MVZ2ZWlYTDZSbng4UE9sdytEWG9sdkQwOEpDdkx0?=
 =?utf-8?B?Snl6WjJWS3VrOXJOTXQ1UXdkcFozWFFYTTNyRFovdGR2ZjlpWUs4a2tuSHVB?=
 =?utf-8?B?ViszTjlrRmFPamk5WDRhM29BSms0RTZ0SkZMNFFTTjNaZVF0NGJLdDYzUmYr?=
 =?utf-8?B?L3pQUVNiUnAwRGM2d1RUSENIcGI5TXJlcENoUjRyVUdoQmVtb1hrbWFJTFBy?=
 =?utf-8?B?am96WHlrUnM3bmZJTmRvZXZaZ0JCQkIzaCtqNDlWRGtXSldUVFB1VTdLUnpO?=
 =?utf-8?B?SFJpdmZBajRqbTBWUURwNEtLTmtBWTNZSnlJdFUyZlZpZFlFdFk4ZEJpS05H?=
 =?utf-8?B?RnlhRkZMQWQxNjAyWHBJWlJqK0l6SVBFeDZ4OW95SUsvOC9laHdUSklwMm9K?=
 =?utf-8?B?Qm1MTDZIUzF2Z3dtaHZlVWtaUUoyRm9tc3VmRzY0TG5jZ2dvYTRDR2NGVVUv?=
 =?utf-8?B?MGV3dm1zb1RoYW5EbnJ6Rnp3TFhRK2h6ZWhIazJzNkZ1dGhWeUQ4Y25LWEdu?=
 =?utf-8?B?SzcrOWNSYmVpK05xWERRcThsTlc1aTIzcVJiRFZvYk9pTGFaMDFxQ2R2dkE5?=
 =?utf-8?B?S0R6S2tucHRPVC9HcGlLNjBnTUFuZC90a0J5WEhGSm5Xb2lkRmExTDNtR3M0?=
 =?utf-8?B?cWNMais3ZEo2VEUvTmpSWDBuOHlLUVYrVFBJb0xoNXIwSHp0bGdMU0ZSbEl0?=
 =?utf-8?B?TlBSbnBkSUloSE9wem00YXZEUmZHK3E3aTQ1VGtLb3UwQTdCbi9SM1dGUXIy?=
 =?utf-8?B?dUorZ2FXUVkrTXpsOVRCay9vNkwxUk1xTEE0UUFVNG9vaTg4QTZsZU4rRXRi?=
 =?utf-8?B?bFU5Wm1CVWpTaGFmTThLYVZ4ZHdXaTRXR0FwVGt6SmpPcWNUTFRXbkI0YXIv?=
 =?utf-8?B?RFhhSGN6VmVCQ0RuYm1Cc3pZVzJaZm4vVEc0K251REk0RURMcXQ4MjU1UU1W?=
 =?utf-8?B?aWVMMVFwa0FGcEdpYzkwbDdsRHo4VGpvRkE2VGNVR1VYT1dBUndCT25FQVZk?=
 =?utf-8?B?ampBOUxoYmg3UkljT0FrWmdlUEE2WG5ENGtIckdsRXpUZ3JRU28yVHVJUmtK?=
 =?utf-8?B?OEpLaGwrbFhnVGVPdjRuYUxLSkFTZ0JiY2hEckpvTVVWb21CM3RBNjhidEkx?=
 =?utf-8?Q?w12sqTU8n5n7OPIdgd3+f5/2EPMZA9wDkLqKXFJ0s5yUM7?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QUE3UWU5Rm1PclVtTS9xdFlFdTE5anFoQU9oYnJhL0xZbUR4bTVVTnRPRU4z?=
 =?utf-8?B?VGVCYUJ0TjlmMnRFN1RzYXZSck1WM3E4QjZvNTZmYXp5U0R5TUFGZGhpL0s5?=
 =?utf-8?B?YXZwK3l1MmpCa2FPMXZrLzdYOU9sc0dZWktJck11SnZOSXVsb084SnZDbW9W?=
 =?utf-8?B?K0tMUWNSTEdrKzk5eDZpeEdhRzJNbTRsNzFFTGRrdC9BSWlQQ2N5NGhZSTgx?=
 =?utf-8?B?alQxUkFBcURkbGtLMk43bkFkZTJBK0w1M05MQ3h0eEpWVzNUY1RXNXRQcVo4?=
 =?utf-8?B?d0RqWHByNmlsNTVZN25lQmxITFhMVVEwblpmMkVnRTJVbXNyT0lwalFQOE5P?=
 =?utf-8?B?K1lzRDJWUzVKWFVzekg4bFl2ajdsZkk4Q05CTFNxb0NPdnZJRlJyY0o3Nkk4?=
 =?utf-8?B?OGJoRTZGM2ZmbTQ3UHZnUGd0VitLblhWUVdGdHdrT29MN3VhMHBFS3ZPbnhF?=
 =?utf-8?B?SUdRTE5BbXBkdnpULzRLYUtHQXlSUVB0dlRZYlE2cWJUcXlRcVNCTlBYdk1I?=
 =?utf-8?B?Q1U5Q241T0h3MkxUek9iVXFDZlQ5NmpPOFlMbDgweDVFYzFyN1JzbDN1VHQw?=
 =?utf-8?B?OVlvY1VJbUwyaTBEVDA5TVRlak9xQ1J5SlFiVkpJbVhSajBGczMreXhDQ1dN?=
 =?utf-8?B?Mkh6SjJYU1ZGVWVHMWhVSGpiZGRnNWVyR3J1SmFKbmpNK0dYNTdmTC9vbk5q?=
 =?utf-8?B?VnVIVHd4cjBCNk1LY0dnYjlBS3FnWnV6ajVkeFRLejR3RFl0UGxqbUlqeUtn?=
 =?utf-8?B?RmM2QUJtVUJlaFdSckJ1QjhuSTZmT2VVNEZwOEFvQnM1MTRYTlRwUDVxbWpk?=
 =?utf-8?B?bDVWd1dEVVdHWDlzQWJhSjhJaXhpb2dHTmZWbG41SWpGR1RPaFdnRVdNOW9I?=
 =?utf-8?B?bE5EWWdZeXNmRkJ1MXVtc25DRnY4Y1gzOUFvbmFYd25UamNHZGRtYWZHc1kz?=
 =?utf-8?B?ZjZWOGlrRDdnaWN1NTZGcWZFMHNQWWYyNWNMdHp3K1RIeWwwc3lHVm5BK3dn?=
 =?utf-8?B?b3RkbXNwYjQ0OGRFM3NzQTlmTndHelJLTndyUm9QMnR0dm5VWUdkZWhtOEVN?=
 =?utf-8?B?eVp3QVh5Ymx4NGRWaGRCRlJDZjNweFYvN1FueEp6WHRpcVhYS1lZRzV4MFMx?=
 =?utf-8?B?MS9VZFBBMlI5MVN3M0VINFZJSmU1VVFBSnpJd3dJRTE2TUloVnd1YmpaRjB3?=
 =?utf-8?B?azkwa0VxWEhUeWdTdzU0SC8rWlFxZTRXQTN3MzM2aGk5TDJuUVp3VGxvTk5Z?=
 =?utf-8?B?VU42cHRQcnBnbFNKei93V0ZmeWUvVEkzNWQwV0Q1Yk9WYXRSclJ6cTFEWUpL?=
 =?utf-8?B?M1c0VXU3SFFsMElSdVJnalhiN1Zwb09ya2ZCalpieEpka3lWWCtMdTBHNVh4?=
 =?utf-8?B?ZGc0Y1BHS0hwV2F3aFRZdE1PaUtaTmhPVkVqQjZEMTRzUkNoNnZaMWJCZERP?=
 =?utf-8?B?akhBbGFzWEdiTzV6bUFBSHNqclBNaEI4WnV0WEF0OXZ1SVRKck5sVGZrN2ZZ?=
 =?utf-8?B?cnZHZ1hXeGQ5SGRjdE5aSTVRYmI1eTVvVmJob2toVXlrcEx0WkhveEIwdEMw?=
 =?utf-8?B?bTIwbks0NnVsVHZoaVlEcm8vSVRBUFR1NzBsL3cybFN2WUdKUVE4VVp1N0dp?=
 =?utf-8?B?VHJPcDJjZDZxbE9GdGFnc3Fnd3ZYekN5a2VZYmd5SEhEY3c0NEtCdGtSclVy?=
 =?utf-8?B?cG4rR2oyUW5FOWVWRWdsTFptYzQrUmxwR2pIMmxZV2FjOVp0TXN6RmNKQm9O?=
 =?utf-8?B?QWFDRnBGOGNYL28zd2xOYS8wNFh4dGJsS1NON2RZSWp2eU9rV0V2TkkzS1Vx?=
 =?utf-8?B?bWx2OWN5cmYvd3JKWFFhalZHaGQzTWxhdWwrd2xKN0Rod2Q3SENKT3NBOG94?=
 =?utf-8?Q?9KKqsXjHPWKVg?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <29DCD6B65B682C48A245952FA651DBDF@EURP251.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-fe3f5.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PRAP251MB0706.EURP251.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e003560-d605-4f3b-3e9c-08df50b1c611
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 20:20:57.1982
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P251MB0617

QWRkIHN1cHBvcnQgZm9yIGFuIG9wdGlvbmFsICJyZXNldC1ncGlvcyIgcHJvcGVydHkuIElmIHBy
ZXNlbnQsIHRoZQpjb250cm9sbGVyIGlzIGhlbGQgaW4gcmVzZXQgZnJvbSBwcm9iZSB1bnRpbCBp
dHMgc3VwcGxpZXMgYXJlIGVuYWJsZWQsCnJlbGVhc2VkIGJlZm9yZSB0aGUgZXhpc3RpbmcgMTQw
IG1zIGJvb3Qgd2FpdCwgYW5kIHB1dCBiYWNrIGludG8gcmVzZXQKYmVmb3JlIHRoZSBzdXBwbGll
cyBhcmUgZGlzYWJsZWQuCgpTdWdnZXN0ZWQtYnk6IERhdmlkIEhlaWRlbGJlcmcgPGRhdmlkQGl4
aXQuY3o+ClNpZ25lZC1vZmYtYnk6IE1hcmNvIE1hdHRpb2xvIDxtYXJjby5tYXR0aW9sb0Bob3Rt
YWlsLml0PgotLS0KIGRyaXZlcnMvaW5wdXQvdG91Y2hzY3JlZW4vczZzeTc2MS5jIHwgMTEgKysr
KysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9pbnB1dC90b3VjaHNjcmVlbi9zNnN5NzYxLmMgYi9kcml2ZXJzL2lucHV0L3RvdWNo
c2NyZWVuL3M2c3k3NjEuYwppbmRleCBjNmNjNWNiYTU3N2ExLi41OTcyYTMxOTRhN2RjIDEwMDY0
NAotLS0gYS9kcml2ZXJzL2lucHV0L3RvdWNoc2NyZWVuL3M2c3k3NjEuYworKysgYi9kcml2ZXJz
L2lucHV0L3RvdWNoc2NyZWVuL3M2c3k3NjEuYwpAQCAtNiw2ICs2LDcgQEAKIAogI2luY2x1ZGUg
PGxpbnV4L3VuYWxpZ25lZC5oPgogI2luY2x1ZGUgPGxpbnV4L2RlbGF5Lmg+CisjaW5jbHVkZSA8
bGludXgvZ3Bpby9jb25zdW1lci5oPgogI2luY2x1ZGUgPGxpbnV4L2kyYy5oPgogI2luY2x1ZGUg
PGxpbnV4L2lucHV0L210Lmg+CiAjaW5jbHVkZSA8bGludXgvaW5wdXQvdG91Y2hzY3JlZW4uaD4K
QEAgLTEwMiw2ICsxMDMsNyBAQCBzdHJ1Y3QgczZzeTc2MV9kYXRhIHsKIAlzdHJ1Y3QgaTJjX2Ns
aWVudCAqY2xpZW50OwogCXN0cnVjdCByZWd1bGF0b3JfYnVsa19kYXRhIHJlZ3VsYXRvcnNbMl07
CiAJc3RydWN0IGlucHV0X2RldiAqaW5wdXQ7CisJc3RydWN0IGdwaW9fZGVzYyAqcmVzZXRfZ3Bp
bzsKIAlzdHJ1Y3QgdG91Y2hzY3JlZW5fcHJvcGVydGllcyBwcm9wOwogCiAJdTggZGF0YVtTNlNZ
NzYxX0VWRU5UX1NJWkUgKiBTNlNZNzYxX0VWRU5UX0NPVU5UXTsKQEAgLTMwMSw2ICszMDMsOCBA
QCBzdGF0aWMgaW50IHM2c3k3NjFfcG93ZXJfb24oc3RydWN0IHM2c3k3NjFfZGF0YSAqc2RhdGEp
CiAJaWYgKHJldCkKIAkJcmV0dXJuIHJldDsKIAorCS8qIHJlbGVhc2UgdGhlIG9wdGlvbmFsIHJl
c2V0IGxpbmUsIHRoZW4gd2FpdCBmb3IgdGhlIGJvb3QgKi8KKwlncGlvZF9zZXRfdmFsdWVfY2Fu
c2xlZXAoc2RhdGEtPnJlc2V0X2dwaW8sIDApOwogCW1zbGVlcCgxNDApOwogCiAJLyogZG91Ymxl
IGNoZWNrIHdoZXRoZXIgdGhlIHRvdWNoIGlzIGZ1bmN0aW9uYWwgKi8KQEAgLTM5NSw2ICszOTks
NyBAQCBzdGF0aWMgdm9pZCBzNnN5NzYxX3Bvd2VyX29mZih2b2lkICpkYXRhKQogCWlmICghc2Rh
dGEtPnBvd2VyZWRfdXApCiAJCXJldHVybjsKIAorCWdwaW9kX3NldF92YWx1ZV9jYW5zbGVlcChz
ZGF0YS0+cmVzZXRfZ3BpbywgMSk7CiAJcmVndWxhdG9yX2J1bGtfZGlzYWJsZShBUlJBWV9TSVpF
KHNkYXRhLT5yZWd1bGF0b3JzKSwgc2RhdGEtPnJlZ3VsYXRvcnMpOwogCXNkYXRhLT5wb3dlcmVk
X3VwID0gZmFsc2U7CiB9CkBAIC00MjUsNiArNDMwLDEyIEBAIHN0YXRpYyBpbnQgczZzeTc2MV9w
cm9iZShzdHJ1Y3QgaTJjX2NsaWVudCAqY2xpZW50KQogCWlmIChlcnIpCiAJCXJldHVybiBlcnI7
CiAKKwlzZGF0YS0+cmVzZXRfZ3BpbyA9IGRldm1fZ3Bpb2RfZ2V0X29wdGlvbmFsKCZjbGllbnQt
PmRldiwgInJlc2V0IiwKKwkJCQkJCSAgICBHUElPRF9PVVRfSElHSCk7CisJaWYgKElTX0VSUihz
ZGF0YS0+cmVzZXRfZ3BpbykpCisJCXJldHVybiBkZXZfZXJyX3Byb2JlKCZjbGllbnQtPmRldiwg
UFRSX0VSUihzZGF0YS0+cmVzZXRfZ3BpbyksCisJCQkJICAgICAiRmFpbGVkIHRvIGdldCByZXNl
dCBHUElPXG4iKTsKKwogCWVyciA9IGRldm1fYWRkX2FjdGlvbl9vcl9yZXNldCgmY2xpZW50LT5k
ZXYsIHM2c3k3NjFfcG93ZXJfb2ZmLCBzZGF0YSk7CiAJaWYgKGVycikKIAkJcmV0dXJuIGVycjsK
Ci0tIAoyLjUzLjAKCg==
