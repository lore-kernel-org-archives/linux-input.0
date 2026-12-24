Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798134958;
	b=3petsFd2ooCqhTZedQ4uUkZsrvbCnjVuMrlEKK+sw5XkBPabOmJJ064sYh1xI64BmLJ+
	 IXKmH5JMuqmVTQsaMnmi7N0gFJqhpsLS52C0mAuhcsmFM6TM4c3/TWWl4oy+06dp8Rlo4
	 /xgvC845TL/9KT0dbEop3/nHSCF6t09raLEb2vGwL/BdT71NolI6Z1U4WcvSDDRmZYlfN
	 7SJ6GdT0lfj5+LvktM3zly6Z32UD3yQUAQxaG9ZddwZbx4TY+OFPBCtAek75uII7VdxF8
	 r585uM3DSiPe5MmgZc90nxdeFSLLxwYbSlBSgaA7H8SFbq901OMguh/vbnUUF32+0GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134958;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=0NP3Gp5jacnk87iniBOzvv3MK+Bsh6Gnxx+zezLtAEg=;
	b=Kg0tToDm4p84qmc05Mzj9dvWQWqAa3pdjlLa83iLLV3w9mY2fZwt+LrvRICCLzil7qoa
	 f0ZsTFne2EnnYdIXQxkn4tq0qFRZXmeiVojPc8/ZfjmuI3bJ5JUTNHrbSJ9SVXUlSIbZm
	 Y+1IU1aSRjhQIZ98oTs7bedavgIN8/WdF7Tgr9T3/+Rdgs/rnwVfCS4BJo0y1CIqj8fIP
	 z151hldX4GIUp3Wq++UX/iQmcA2C8q0V77Wx7+fweU4lxR3NCEtu95ayr/g81UIxAepY4
	 MyYj6hoiojezNNe5kHlkolDL+Mi/O6ynovII7EIwwf3gRqunsoINFs7LWJlpy37fBkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=lRqg5KQs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.3
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011003.outbound.protection.outlook.com [52.101.65.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A554C606A31A;
	Thu, 24 Dec 2026 17:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A554C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=lRqg5KQs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I78qpImygV02N7xpLnanCsOgtikazlsPDILGALvt1D0Rqhp1RfdizF+DoNHCsCwoR6bTzCPRqogLFkKSRcg0rfoO9I4vHz5jSR6Fer7eEESxZtb6s+I/WicL5ExAPpYzID7jVRfnPdv1YHDOYbt5cLFKfN6/h6Kn7pM16lrkXQt4lIBypd2eeqMWGcez3gyhKY8DRkSFmU4CpJMz6ugOALn4SLpU7CI5imMkxfRjSaHpseF1puiodcbFwGMxTjPQ6OzW64pYg5oso27/+eg8pHHIXudjQKtBDlnEI0DQMFU8UzNSs8xIuZVYq4to0dnfqjdNadUpoFF87IxQSxJRlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0NP3Gp5jacnk87iniBOzvv3MK+Bsh6Gnxx+zezLtAEg=;
 b=k9ThiY9Og82tu95Ir0IVaY3I46MGGl9lIpNnxIs1DlHbf7H2SJwbY9GculEw5goj1f+RymqdiIPaMZ45WCD9mBO3/FfzjSAGvfAcijz75Yzjt/YgxwIgzNvureSzgDwpma2SZMkHNJsE35VsaD8Oc0hw9e1Z4HTM8Xp6XYg4ixwqMJVfX/BVkWafOwq1awggt767+8QeqGdmrj+4lk5jc7ONgjNOp5d4DVNGrTBZK174fDSOeq/JmQ74QRfYmxYvyag8jJTl7sAcHQAmYphKzEXgaFDt5Xx0f4HFdp+cRQn63D19p9f9dJsE4C/aDDuGPf85+1aQvxDwt/VooOc/zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0NP3Gp5jacnk87iniBOzvv3MK+Bsh6Gnxx+zezLtAEg=;
 b=lRqg5KQsBT/Z5loA2XOShwfs8MsTYjEu6SXIp5TJHSy/yjKeOMcbdbYIpwyERlVSia9Hh22S72sIr+nDV86cfhVG9K0qHfijvQE4/8Uzd5MknG3d8+hIwMNY8PnJS2ygU6BX3bJS3wWXcVyb81uZC8H2IyC9s6jcRow+YuL2gKN7djzJYkc8pVW+nuc4CSDYGTM0F35vNNbOrO8uBNz62+UbJqfv8Xrnl/a/01sKSFEieHhR9AaHGkm9gM8TI8gD/r66NN6aQvoSbJ5yHdpv7C7tXro+Rz8zOAspFa/JysfkbqJl108LqwwyhTiB2/vJXfLmIKQF++zNdLGhgFqpUA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by MRWPR04MB12069.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 17:55:55 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 17:55:54 +0000
Date: Thu, 24 Dec 2026 19:55:45 +0200
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Brian Mak <brian@bmak.me>
Cc: Sofia Schneider <sofia@schn.dev>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] HID: hp: Request the charging status before the
 battery level
Message-ID: <ay1codw79kg4eFbm@pc>
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-2-brian@bmak.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224033418.3235929-2-brian@bmak.me>
X-ClientProxiedBy: FR4P281CA0394.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cf::12) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|MRWPR04MB12069:EE_
X-MS-PublicTrafficType: Email
client-request-id: fc2fb998-9cb6-4b5b-9cd7-816e246c74f3
request-id: 46953e26-06f1-40c4-7920-08df61e72805
X-MS-Office365-Filtering-Correlation-Id: 46953e26-06f1-40c4-7920-08df61e72805
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|366016|376014|23010399003|19092799006|10067099003|18002099003|22082099003|261022105027099003|261026140227099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	U3Et3P80Xt5UWA8w3iENDf2cLf0pYmxB3PfpW4ho6MuSKWJmONHGnI3uNEBYsnUmzc7Jxyhcw1NrJs9z48UyrMyxhNSGmPDejNc+KpfyNjwxAdTfIUoa7zArE5KKPpc3jdzcbMQghsvzhI2EnTbxsQaWcf4i3CYmhaQ4h1ETpt6flQuYhxxf1vVHiWETLIuhCiqKZjSzoX52XQdvOYd6ms+wsb65e++GpMRKMB/0xr1rXLz0PH5S7Pruv1NYWCOqLCaJTbGaOwY1e/c23ck8T0ES3xP3yBH5bpZg/VvM2SmSSuDClqREcVEHb5ODCUUYBlpZn0zvI9YQKLGVDm+dxY6JNeK8D44RxO9Kpc/Ju61AoONAzeKGIrzCpZlbEJduisBRRUYHoaDktrL7RAGElxGCjp3r2m2/ti1ujelUBKcHYL3ZWsdAK6f4tUrFmtu7ezkFoYEDGOTHNPG0BWyTzPaUzFQy9iVR+MeVa2eGHp2tAV6IDXeT7CPqZN0HbddKjqZAVYi7+LF6bw11bRBou6NFd1HPJOZ7njD2QG1HADwJMO1j6fCxbDKbC0Wadqb+nTgAA1oJNLr28MM/OOXXR7gtMyX37YeHT53ljYyfjQKI1Ovn9DPLFWsUDeX+3hsSbPgNE9Z84oepoJ/o+PAD+LxuNVOtD7kbL2qWCLiK+Js=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(366016)(376014)(23010399003)(19092799006)(10067099003)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?87FvzS+MdDWl7/rpabb+i2NsDWIpzQ3Ug1TTlZYJu5/WEbkuaDwmIcykd8Gw?=
 =?us-ascii?Q?SQ4d+ZdpUbH+H+2xiMG+AN8JW67itwYBen0iZg1RW5GJsUdyzsBakoFONRFS?=
 =?us-ascii?Q?JREdFfE/G5fGkvODjdagH0tVWBbSm+DsvEKcJOmaGH2qb3CTz4iXr+VeRVU9?=
 =?us-ascii?Q?rZBGlUytkxnBfLFV8HDzJN4AykoHj6agDi8rI2vkr/7praZ2IrzaA2tjr1lh?=
 =?us-ascii?Q?hgqFEllmH7A33WtexM4LmZgBrHQlC01xC3/kwgTHcukSiqnWpj9qw2w11ETH?=
 =?us-ascii?Q?5rsdNr0UNLQHSYOFq8EzQaLy/YNWd9QaSOKp6k3dRqSWie7T0448ngOfxON6?=
 =?us-ascii?Q?rAS522BXNJg2ZjfZTwL04HROWqav/pIU6EbhvP7GW/0KqM/0Jj39fxUOc15H?=
 =?us-ascii?Q?aSRHyrkjqOmjo+nioiW8WYL+xi7qAl32uSAYXZFDqVz4WeBZU72cwZHalDeS?=
 =?us-ascii?Q?HGzzcF5QQI23UuJzP+f0KiTDjxDjSttA1su+kx8rT78lIZ5NDvmtugVBfBuM?=
 =?us-ascii?Q?swMSUJfG1tdtYwhWRx2dvWBtTQDHbI0fmhjYALDR2lahUSBP+PYKJuDzp9Sz?=
 =?us-ascii?Q?eRMGdkAfIgOce+i2Aom4QKHHfD0T2Wik1Kfu4BYEibVQYcYdlpAjqn6UmKM8?=
 =?us-ascii?Q?p04atBU5sbv4Pb3uh08nRDAUkuDPyYlslQWjBD7VYWHJOFSjIx+kkD0LgsSK?=
 =?us-ascii?Q?fCreKmyRBr+7g8rYDV29/nMg8wh073EtDXCyebje4QJIo4otHNOBg7OSs2hv?=
 =?us-ascii?Q?L/64KEgovSI9mGuWiVtCH8iDfEEPAtcnJ5h6rYLkQTRVXmvTnpyfGAaCAddn?=
 =?us-ascii?Q?KVv3A0DalO8FBthMKy3PIS4Z8uSO7IH4RHnEn1Wy7602GxsAUSl8F1fgT0aB?=
 =?us-ascii?Q?RyDaHX5a48AuzRE4PgPqlffakOwVu+F2832L3/F+G8btxbVrjFuMl61P2hJ0?=
 =?us-ascii?Q?fhJ5OJgTePeliPa9CPAAcl8nVOmWXt6+lFHIUXS0Ea8Qfy8nfKHgUzuRO81x?=
 =?us-ascii?Q?V2UdMgVgnk3GQIkEPZM5/CYBwy83AyvazGZ1REJSwtEuF9F3JhnYwafC2xVb?=
 =?us-ascii?Q?sJIGu9jjfi5bZdPNH8fcUijGKhEqPbm5W6cb+9QlBvzhtttsYjIw2vs5Khz4?=
 =?us-ascii?Q?QIpLuHx6QFzux/qHyoOj8LqkL1ZiwvHiQcVhsWi1zglTsae4FZDzsITPy1mT?=
 =?us-ascii?Q?jf3zdGwHQmjQKORP0OydgNokMdBcEh5HRkvj2lt32Qo1a9mFN2xtiLXOL1sL?=
 =?us-ascii?Q?kwhMu6Atx9FXjr9MB64JVwwiNDMouVese8mSfm3mFXb6kr76HolKD87TOVRe?=
 =?us-ascii?Q?gyqQtO2xYfyW3RcR25RNTjqaIPLQzu8uwqYkf0YxZCnd+yU055D8xBfulky4?=
 =?us-ascii?Q?6NkCINsOQsstha2v/bIP9iXKm2tK4H51wxJD8CKvwcsq5u80mYJIr/G10jAX?=
 =?us-ascii?Q?IuevqC5+3JU4xfFGjG3zS83kSazFScJtxG6ZojCnhQhjXaTCpd2BbpYfd13n?=
 =?us-ascii?Q?GHh60J8nSGs6HqKkarTwGHyC3gd+6ectgqgEJrmCsBURrHHNyGcDnLHraDZ0?=
 =?us-ascii?Q?OCJe1e1hvK9Bkbh5k3nqaPmahaoWfz0WdC19jn8g3j92DF/9W2ufS/yuAfAw?=
 =?us-ascii?Q?Q2NF2zPD2lLtSdQl1VzAoocsMkLBwx4ogQ49Vmg8TirE+eitSGZlIOM79Q15?=
 =?us-ascii?Q?NzPDhD/eM6p3qtV5+e/OpPNS0yHQUFIIAlKgz+ro5uTwhOPwQKBb6m6yY5jM?=
 =?us-ascii?Q?X1mH0zZt4w=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46953e26-06f1-40c4-7920-08df61e72805
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:55:54.7854
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y50cDNsSwm3I8GmMTSVSdxDWSFWxegreTtp/5JUQ479gCguBdw9vLq2spv0wsJN4sHTOAIi+RYA3AXBoAAur6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR04MB12069

Tested-by: Stefan Ghetu <stefanghetu9@gmail.com>
