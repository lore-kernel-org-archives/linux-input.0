Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665642;
	b=r1tpQPu7UiCzuYN89lN2dN+tIxZuKwpz/hQVAVKPndBKo6vDgJWvTY09vxLpGOiU7ONB
	 zgLVwC8Ba63UBMiXvSbcgOZRhi15DKHqJd+jRNLE+UH4+a2n1ac5oJu1nJY/VdRsMuEMa
	 xN01FcBr11+KVHo32NiXJ5KkyvR3D1UoS6E27Epp4lPFV3YjU4tYDaqbF5cGg3yT+p0lx
	 Hdly3p3z60+OaB8+oyfYXNkRHI/dwdZjJSu5gd72OthRn2FgOjOFh5nbcSYnmTN/mi1WJ
	 +SdzZcy4LF7pqMH1el9QvnyBMpWjRQhdG8G5Dg71MrXp8eokjrgZFVWLhaybOjtWA0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665642;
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
	bh=SnkdjMu9GNyZ5PHjmlGh6sXQ92p7ZC9laIiU7/IFBKA=;
	b=1Eljzhehc+n/Dltqo8G51YE9/xvEnH0EFGf8bdRekmBdnKB0RexGS6+xbrDC16t6F2if
	 YjdTaEyAxvUD4IA+slFBz1E8ruK0LNTRJ2FGVG6wTEICTQ6U3Oc97x4VBChK80kooXUnS
	 sNWgBbVNMpjJeSGOKscw1mYRV3AsRMX1zQmenuK9QfTJbwy/28e5gK1htqJ4V8Wc84G1B
	 lIU6aMHM3PqIa3qdvUSp/eO8rxzPhWsZhaFNVFRoU1PPV075ACUdBunEhWwEW+/HvuGw7
	 TEArtn4BaGLCL/7Ed9RxtoYnWCG0h3azx4raHlq20Jniw8YN6zGg/HI5Ii2LF1ue0Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=MWt5X13O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.59
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011059.outbound.protection.outlook.com [52.103.14.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774F7606A31F;
	Wed, 30 Dec 2026 21:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=MWt5X13O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CM8/CDf+Tp3V+UtKjiaVNszr0bBWuk7zRzt/8dmIel49dbkCb78vkLHai+DCvXp0sgbv6JvEWI/NiZjVam7bWto7+wBb238N9FEyMzKDiYfGmNDsAciWn7j68nWOg2lES2pCuTabSa0QQ5xr8WN/M5qIld+pWLRWGT4sds2wivpBMadwcKgpuRX6yrOatgwx7ACAmzzrJkB1hIekKN1l8OEd5eaopmHSgjBa+lALpHN1P3CtGZYVlH+Jg/kWBc2lE2KIFz2SJ3PHz6sn2aC6RpWlEnErRRgDVmAgOkdu196zGRBBOZOzhQOEnThHj1/DmQ4aIQrO1nM8/9M+RZKqXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SnkdjMu9GNyZ5PHjmlGh6sXQ92p7ZC9laIiU7/IFBKA=;
 b=vm2CeZtcFv6amewLFN+3vifMxVC8G8w/l+6BF9nklD6xnMzjYjxyWn+SpywNBMtZOsyTODE9LLohhRpTg+7wadkQcVnJdu63+ubttWlvEne8ApgSEvGokTgnn+x2oIgEIcQRgY1Yh0tf7s91FTjwVOx8UKHlVcof6o4zgjtdiWsDZtQYE8wJSiUHaDeQyz6ennBOfUsJ0D2S0M+vznCdk88r7eFGMJZlyVOrk9g1S6jytLATdrsTOp+DHnPiN502SeETw7xfy+M5cwXjlEJy3GpoVdVwypL2zogeYm52xfHGKUnYdeB4jFPEJyK/u0y1VisxSiQgLLe2zkAJeS2SQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SnkdjMu9GNyZ5PHjmlGh6sXQ92p7ZC9laIiU7/IFBKA=;
 b=MWt5X13OsXSEpTyfsG9b5Neo0Ir/moSAQ7xuy97iA7XYbh2RRwLt1Fe/wb8uhRehltWTuVtoyD6jpTeOP0HgYzob0vOsUfog1hh31hBV9vsvWmAG5dzt8qQxqYf22j+DOB0xJPP8BtMvdIH1TSqgxhpLz0r81C7WuD/S7oBbkxG9BATIrio7CJ8Eh6goaJ9IX4wwqK8zcGdoMSCs9FUg4KgZbrO8cuwzEQYyTZoDN41SUJDBoGvpPKGjx9JFWFHGL3f4d4T2QwJLGC0uzrAt8b5oDKZBCdh6hU/H/yAXRbNw+8vf6uAH+meTkgmjFQ3zJN5jZnibOTI0VpCaE60ZvQ==
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:2fb::15)
 by PH7PR84MB3808.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:510:322::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 21:20:38 +0000
Received: from LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5]) by LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::9151:9e8:f98a:99e5%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 21:20:38 +0000
From: Perry Dale <techluddite@outlook.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Perry Dale <techluddite@outlook.com>
Subject: [PATCH 0/4] Input: avoid blocking synchronize_rcu() on char device close
Date: Wed, 30 Dec 2026 13:20:27 -0800
Message-ID:
 <LV5PR84MB402680EE58CB563C05E19A6EA720A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0034.namprd05.prod.outlook.com
 (2603:10b6:a03:74::28) To LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
 (2603:10b6:408:2fb::15)
X-Microsoft-Original-Message-ID:
 <20261230212031.3932439-1-techluddite@outlook.com>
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
X-MS-TrafficTypeDiagnostic: LV5PR84MB4026:EE_|PH7PR84MB3808:EE_
X-MS-Office365-Filtering-Correlation-Id: 82e99740-dca9-4144-a7cb-08df66bac040
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|19110799012|8060799015|261223233016899003|15080799012|23021999003|24021099003|4140399003|260925184616899003|25010399006|440099028|3412199025|12091999003|40105399003|52005399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?G7UhZNg3WRWAC3wvchuOeA1T1ZsQbUt6XtPt1lxkezpdRrc72GgA+/4q0fzI?=
 =?us-ascii?Q?yEETnIUVbiZ96EBDyX4dm4AffqnU3027dV34eT47HJ+FCdWk1brcT0K9ZS1h?=
 =?us-ascii?Q?6srKt1NMt0kggiMvluxnrFc+S/RnCNNDU1VTrJmnQ3cxOr7C0VzLyY3d2bwr?=
 =?us-ascii?Q?WzLViQzjqq7IhyH9aTVa9aQUycWWzdUyq0yYZNytU+4c/JyEPLx2XJCNLkL2?=
 =?us-ascii?Q?rEZp1KO7TbEsz46tn+pacJCJllAb52bYiPkr1IW00fChsUbDnuzkQ/lfvtXT?=
 =?us-ascii?Q?WNqoJI8CEjOSawgw4yD2GMRZ4hctJpQ97ViRHsp+quR7Pm0BGFOfVZIQmamY?=
 =?us-ascii?Q?SCClJ44WhOAQL40jFNv9Yc7+LPXDUuMy+N15cgcLtNnNqKUyEL0WhX5ftjtg?=
 =?us-ascii?Q?GdXypHnRMnq14gTLDJ7AUMuJBG5VcWs0FboaduC7uD04wkARcv0J24dh4WqX?=
 =?us-ascii?Q?1sWdG6Dx9mNAsjy1RzH3b0kvsX+Ez2rdbF7X7yzAg2a6q7cza5iZlNkUwTlM?=
 =?us-ascii?Q?rwrYpuswooAhaXA2h2TAfssbtMXN0Q008WzACZOw3QES2ew1hZ055njpHqPz?=
 =?us-ascii?Q?dzNuoWnKgDUXl3P6HNVBZ1ptwB5UBGaxhVubZ6jTVBzPGyaOZB38rySO5JAL?=
 =?us-ascii?Q?z2Q/DdSuAPNFWaMw+AHDV1PIbDQHyR4ywzUXC9KDP2Awgd5MygbvSN0LtyoQ?=
 =?us-ascii?Q?gGpTXuc70DFIFV2CDdY23TtFcAc12LT+Yabph8ISjlOAMFgr0AMwq3T1IoYf?=
 =?us-ascii?Q?31dWoz2mHBNd56OZASoKkLDFTzNHOreMUz+P1cQjq+BI+Hby5tubuTAJi4KA?=
 =?us-ascii?Q?LkH+wwN+5gViy4hj37aYTI14MkpZuR++WtaUhfCHGK4R1K8maK3JL9sYpY4O?=
 =?us-ascii?Q?MFP+VmO+W2Ic/mGu+QK4O6bHePDl8SWmsR/2d+elRw3bejSIIhhPwWEWd1pX?=
 =?us-ascii?Q?UfwVV3VQtmpB/4hjvQdmVSP/EZvGp2oDHw805bH43Wy69JArWIQybMpKZW7w?=
 =?us-ascii?Q?JZRZ?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?x4nwlwzFq6HEDUjE75x0f3Tv9qe74x9qXsjAxePF5jIVTNu+ngxQqzHW+8HY?=
 =?us-ascii?Q?xQZ37nuuX5SflGpSHge7xkJ/vyOGJfB1witGlkpr9gGEc+Qm8hKtGFWOVfdu?=
 =?us-ascii?Q?0BYPRFUFQkHMY5MoSDq4U7NY2+VPBvxxQUfF/wThaxg32qhjusuEzhTojg3T?=
 =?us-ascii?Q?Nzt7mZO4KzPkO1h5kJB7kvkyaXGFqMvNVBi7V3d+cOVdJjT/PNuroGdefNFZ?=
 =?us-ascii?Q?uuU8RdiORPw4Q9ZztMw5iksCbhRLCe1BStcN7ewSLxrc2xwpy/QzBaE8RBNd?=
 =?us-ascii?Q?qaOlyWQ4ehdZ9Hx3spNSEN24W0DwkXD3ea10RTkzn/xoa6vyrKdHP9IeRg4M?=
 =?us-ascii?Q?YR0SOobmVGWskN1n+U1dvC3K+BCF0SBl+DoyPM06ELiyCGMMHS+iOC4AB9Gt?=
 =?us-ascii?Q?LVZOFoYPJVhgqrwn0nFgwlp8SapK4FmyJDsmfN3j7ZQcab/WWf3AMQTvW9m7?=
 =?us-ascii?Q?ab24vv9K9fqFGNSuPx2xZ0QNJu/QbDGlYrcZ/IkcRJzhuY5wJSieg3W9J3TY?=
 =?us-ascii?Q?N06Jk0P4+jqRIcBa1XzQiLWPll3kmGqAZEQ/WErCwSLENBiPRhuR4cliLkui?=
 =?us-ascii?Q?7eMBRZllvKSOfBNUZpmkNM1h59lshR4jNmkHY2RmrahU80rJHE8CV2uDxmYx?=
 =?us-ascii?Q?wpHJe1xApVIkdbpEvDe0EuxHGXkFKaQvyM+7nN5UfzOZwSXXK5M1mbID2vZR?=
 =?us-ascii?Q?TirrcgnKAE2sqLr56kWPuUlJped2W/4cZ0QEwu2TiUalAtzOKwwfxNBLYWU2?=
 =?us-ascii?Q?RVc1KUfEzbqVIlmq2cW3ehepN0qs6C5VfYJNzMn9NPmDuWFqGFk+fARg0dLU?=
 =?us-ascii?Q?FuoyqxRvjasl0tSAzMMivOqAIMBx1YD6AYWosM7ZX0QjYnVbGY+LsYQ1uHWg?=
 =?us-ascii?Q?yDA4VMmpZACKTuIWhrA7auPi8dhtAjBb4FxxlxcpMj8pdLGUTj1l4dz3hSNS?=
 =?us-ascii?Q?+hnLFnlxt/TXN6R+NQ6RUkXA+HoPl/0mijbg+nA1vjXL6rK9nEUINkTVaoSl?=
 =?us-ascii?Q?3GufjnjjzNWKEiCSHFdonoHZgBTL2x23Q7Svj1HtM925Iq8JEI0pMXwjXNKQ?=
 =?us-ascii?Q?ZxHHKwTEh4oefKGrnyJjYVot/llnf6edWx+wT7JeC4YdZa/1dg7BG4keQYzN?=
 =?us-ascii?Q?bvEHj/dkfZi4UdGr7AnwNmXCMkyon1fe23Kuf4qAGUbEFk9O5HrrbVzx1elK?=
 =?us-ascii?Q?tLVbecUvCpvaaPz/gUiXkOKGaeVkDgHF67RG/ig94lFNFc7qoxQIDyhthF3a?=
 =?us-ascii?Q?Ep5HeMgU2L6+1AexD8KmAW1w+vLeCM+GQb4alnsxq+M72WlnXqu9IvWpotba?=
 =?us-ascii?Q?rz5VRq59CcbmvZdNpJNv8jwbJcZWgTw748Hkg8jO8NsadiWlGMFv6+PhmNVI?=
 =?us-ascii?Q?VN+6tOvcLgJboedPhf+l2KBwch9W?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82e99740-dca9-4144-a7cb-08df66bac040
X-MS-Exchange-CrossTenant-AuthSource: LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 21:20:38.7359
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR84MB3808

When userspace opens and closes /dev/input/* nodes (for example during
SDL2/SDL3 joystick/haptic enumeration, Wine/Proton winebus.sys startup,
or compositor VT switches), every close() currently stalls for one or
two full RCU grace periods:

1. evdev_detach_client(), joydev_detach_client(), and
   mousedev_detach_client() call synchronize_rcu() before freeing the
   client struct.
2. When the last reader closes an idle node, input_close_device() calls
   a second synchronize_rcu() after decrementing handle->open.

On CONFIG_HZ=250 PREEMPT_RCU kernels (such as arm64 Linux handhelds and
many distro defaults), each synchronize_rcu() blocks ~10-35 ms. Across
15 input nodes probed sequentially by SDL_Init(GAMECONTROLLER | HAPTIC)
and Wine's winebus.sys, these blocking closes add ~1.0-1.3 seconds to
every cold application launch.

This series removes both blocking synchronize_rcu() calls without
changing external behavior or weakening lifetime guarantees:

- Patch 1 updates handle->open under dev->event_lock in
  input_open_device() and input_close_device(). Because
  input_pass_values() always runs under dev->event_lock, this provides
  the same synchronous exclusion without an RCU grace period and
  eliminates KCSAN data races on handle->open.
- Patch 2 detaches client->evmasks[] under client->buffer_lock in
  evdev_release(), frees them synchronously, and reclaims evdev_client
  asynchronously via kvfree_rcu().
- Patches 3 and 4 reclaim joydev_client and mousedev_client
  asynchronously via kfree_rcu().

Testing
-------
1. QEMU x86_64 on v7.5-rc1 (f69035c81d74), CONFIG_HZ=250, PREEMPT_RCU,
   PROVE_LOCKING, PROVE_RCU, DEBUG_ATOMIC_SLEEP, 15 virtual uinput
   devices (evdev, joydev, mousedev built as modules):
   - 30x close(/dev/input/event*) + 15x js* + 15x mouse*:
     989.89 ms -> 7.44 ms (133x faster)
   - 20x close(/dev/input/event0) while another reader holds it open:
     163.24 ms -> 1.44 ms (114x faster)
   - Stress: 6,000 concurrent open/close cycles across event0/js0/mouse0
     with 500 EVIOCSMASK ioctls, a concurrent event-injector thread,
     uinput hotplug destroy, and immediate rmmod of all three modules:
     432.52 ms, rc=0,0,0, zero lockdep/RCU/atomic-sleep warnings.

2. Real arm64 hardware (Qualcomm SM8550 / AYN Odin 2 Portal,
   CONFIG_HZ=250, PREEMPT_RCU, 15 input nodes; this exact 4-patch
   series backported cleanly to v7.4-rc4):
   - strace 36x close(/dev/input/*) in SDL_Init(GAMECONTROLLER|HAPTIC):
     874.73 ms (max 67.77 ms) -> 0.57 ms (max 0.03 ms)
   - SDL_Init(GAMECONTROLLER | HAPTIC) wall time (median of 3):
     973.72 ms -> 62.39 ms
   - Cold Proton Experimental (ARM64) launch time: -1.0 to -1.1 s;
     cold bare ARM64 Wine launch time: -0.9 to -1.36 s.
   - Zero kernel warnings/errors across normal boot and benchmark runs.

Note on tooling (Documentation/process/generated-content.rst):
An AI coding assistant (Antigravity) was used to profile the close()
latency, draft the patches and cover letter, perform a concurrency
audit, and run the QEMU verification harness. All four patches were
verified clean with checkpatch.pl --strict and W=1 builds, and apply
cleanly to both Linus's master (f69035c81d74) and dtor/input next
(295899b6fd1b).

Perry Dale (4):
  Input: synchronize handle->open with dev->event_lock
  Input: evdev - free detached clients asynchronously via kvfree_rcu()
  Input: joydev - free detached clients asynchronously via kfree_rcu()
  Input: mousedev - free detached clients asynchronously via kfree_rcu()

 drivers/input/evdev.c    | 17 ++++++++++++-----
 drivers/input/input.c    | 27 ++++++++++++++-------------
 drivers/input/joydev.c   |  7 ++++---
 drivers/input/mousedev.c |  7 ++++---
 4 files changed, 34 insertions(+), 24 deletions(-)

-- 
2.56.1

