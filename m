Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007658;
	b=qwDSJ2jbSDt5tPBeC7cnKKqA39kpnGkgVMSmTcEruPSII62ZnUdKGJD8lGCPPGc3Zuuo
	 b2WjUal/NmVbmjCxn3NdcC3B+5pgiIcvo/Q/HkzwawvJdaR04l6F0bBC0tHOOY1nPI7Nh
	 XTmiQXvvYfbQ0z4MY14CvMFlAoKsmw1JlxjleYE4/lDJXvU486ykJNZ66oyfPU5n4LFf5
	 iAjBte5c+ZuFUHGbzvE5Xj9uu6oHPaHRtyuNIzrsooCHAf7V1C2JW7wSw7thOgrBVE8Yi
	 oDjMRK8XeUw1Wdaz400qfZYIan01x/W1ZTLtfGGRu3m/YqX9iAz/FDjXXu2Ejaq1QFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007658;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ve3O4FDY02Rs5zBskFecgFPcaYG9WF90fMMLTNLeYr4=;
	b=qJuU1N0I6ODe1hYnLwajH9YAoFq84lsOtz5VTy57GPmccrQ96wsm2KGJSQUGUWGo5cdc
	 8m7rp6Gv0IAQop1x90I8SeQAgrOlvCWjcRCM7/2mVQLTWKKyQUDQuQbjsTfuCHEMvRblo
	 ttG89LADLbmKXpEreyRLhrADA2wMA/GeKPmGe7/fH1DhCg4ZRK2rjz2eMLmW9VaquYelo
	 COOHrY1fAyvVJ9rKwAd4Fy3XMMTHEf5GQDUKFfZzOSIncIVf3S0CMjMEw6s0Rc1qdKA2/
	 vFOPW00FcfdwxloGGibHsST7/dtjczV5/fDcRjmsy6HwI4PFGtwDyfP+vbg4Ano5rpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=o5w57fjL;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22410606A31A;
	Wed, 23 Dec 2026 06:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22410606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=o5w57fjL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798007647; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=Ve3O4FDY02Rs5zBskFecgFPcaYG9WF90fMMLTNLeYr4=;
	b=o5w57fjLrhPiERxXRdtbRHkgUhSsgjFiCR4U3xgtpfcYSXEGVAO3NsRfSInXR4ciWS2xrECdGl6Gij3z3aofzstR3dWqgN9ZD+5WWiuxH4NwIFeklD0TU020Via7fWe/oHhG2I+SJrJGIxpMbjYcIV8OPeKrzrbgXlA9WKlV7lQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R251e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=yaoyuan@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIE7oZA_1798007646;
Received: from localhost(mailfrom:yaoyuan@linux.alibaba.com fp:SMTPD_---0XIE7oZA_1798007646 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:34:07 +0800
Date: Wed, 23 Dec 2026 14:34:06 +0800
From: Yao Yuan <yaoyuan@linux.alibaba.com>
To: me@maltehorst.com
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
Message-ID: <zroy6l2w6vhdpxtk3bgnhylr5gk5npd33svifbqecvbac6rug6@o7wdt7il6lg2>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>

On Sat, Dec 19, 2026 at 03:23:34PM +0800, Malte Horst wrote:
> Hi,
>
> Since upgrading from Linux 7.3.7 to 7.3.8, the TrackPoint and its three
> physical buttons intermittently stop working after resuming from suspend.
>
> System information:
> - Lenovo ThinkPad T14 Gen 5 AMD (BIOS R2LET43W (1.24 ))
> - openSUSE Tumbleweed
> - Last known good: 7.3.7-1-default
> - First known bad: 7.3.8-1-default
> - Suspend mode: s2idle
> - serio1 firmware_id: PNP: LEN0329 PNP0f13
>
> The TrackPoint identification changed between these kernel versions.
>
> On 7.3.7:
>
>     psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
>     input: PS/2 Logitech Mouse
>
> On 7.3.8:
>
>     psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1, buttons:
> 3/3
>     input: TPPS/2 JYT_NDT TrackPoint
>
> After an affected resume, the kernel repeatedly reports:
>
>     psmouse serio1: TrackPoint at isa0060/serio1/input0 lost
> synchronization, throwing 2 bytes away.
>     psmouse serio1: resync failed, issuing reconnect request
>
> Unbinding and rebinding the device restores full functionality:
>
>     echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
>     sleep 1
>     echo serio1 > /sys/bus/serio/drivers/psmouse/bind
>
> My journal contains 10+ suspend/resume cycles on 7.3.7 without
> synchronization errors and multiple failures exclusively on 7.3.8.
>
> I suspect commit ce8010f11f3ea ("Input: trackpoint - add new TP JYT_NDT
> device variant id 7"), as the regression coincides with the change in device
> identification. However, I have not tested reverting this commit.
>
> I currently use a systemd service to rebind the device after resume as a
> workaround.

Hi,

So it keep stop working until you rebind it again after s2idle ?

>
> I'm happy to provide additional logs or perform targeted tests.
>
> #regzbot introduced: v7.3.7..v7.3.8
>
> Best regards,
> Malte

> Dez 10 18:20:53 particle-8713-a3e3 kernel: Linux version 7.3.7-1-default (geeko@buildhost) (gcc (SUSE Linux) 16.2.1 20261106, GNU ld (GNU Binutils; openSUSE Tumbleweed) 2.47.0.20260921-3) #1 SMP PREEMPT_DYNAMIC Mon Nov 30 20:02:53 UTC 2026 (507a45c)
> Dez 10 18:20:53 particle-8713-a3e3 kernel: psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> Dez 10 18:20:54 particle-8713-a3e3 kernel: input: PS/2 Logitech Mouse as /devices/platform/i8042/serio1/input/input2
> Dez 10 18:37:25 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 10 18:57:21 thinkpad kernel: PM: suspend exit
> Dez 10 18:57:22 thinkpad kernel: psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> Dez 10 19:15:55 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 10 19:44:09 thinkpad kernel: PM: suspend exit
> Dez 10 19:44:10 thinkpad kernel: psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> Dez 10 20:03:52 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 10 20:05:50 thinkpad kernel: PM: suspend exit
> Dez 10 20:05:51 thinkpad kernel: psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> Dez 10 20:09:36 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 11 19:13:37 thinkpad kernel: PM: suspend exit
> Dez 11 19:13:37 thinkpad kernel: psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> Dez 11 19:13:37 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 11 19:13:43 thinkpad kernel: PM: suspend exit
> Dez 11 19:13:43 thinkpad kernel: psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4

> Dez 14 18:14:30 particle-b5dd-1cd0 kernel: Linux version 7.3.8-1-default (geeko@buildhost) (gcc (SUSE Linux) 16.2.1 20261106, GNU ld (GNU Binutils; openSUSE Tumbleweed) 2.47.0.20260921-3) #1 SMP PREEMPT_DYNAMIC Mon Dec  7 07:50:55 UTC 2026 (896cf5f)
> Dez 14 18:14:30 particle-b5dd-1cd0 kernel: psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> Dez 14 18:14:31 particle-b5dd-1cd0 kernel: psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1, buttons: 3/3
> Dez 14 18:14:31 particle-b5dd-1cd0 kernel: input: TPPS/2 JYT_NDT TrackPoint as /devices/platform/i8042/serio1/input/input2
> Dez 14 20:11:46 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 14 20:29:38 thinkpad kernel: PM: suspend exit
> Dez 14 20:29:39 thinkpad kernel: psmouse serio1: Failed to enable mouse on isa0060/serio1
> Dez 14 20:44:54 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 14 21:01:05 thinkpad kernel: PM: suspend exit
> Dez 14 21:01:25 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:01:27 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:01:31 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:01:33 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:01:34 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:01:34 thinkpad kernel: psmouse serio1: resync failed, issuing reconnect request
> Dez 14 21:01:36 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:01:39 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:01:43 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:01:43 thinkpad kernel: psmouse serio1: resync failed, issuing reconnect request
> Dez 14 21:02:22 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:02:22 thinkpad kernel: psmouse serio1: resync failed, issuing reconnect request
> Dez 14 21:02:25 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:02:26 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:02:26 thinkpad kernel: psmouse serio1: resync failed, issuing reconnect request
> Dez 14 21:02:36 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:02:38 thinkpad kernel: psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 2 bytes away.
> Dez 14 21:02:40 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 14 21:02:46 thinkpad kernel: PM: suspend exit
> Dez 14 21:41:15 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 14 22:25:08 thinkpad kernel: PM: suspend exit
> Dez 14 22:33:02 thinkpad kernel: PM: suspend entry (s2idle)
> Dez 14 22:48:36 thinkpad kernel: PM: suspend exit
