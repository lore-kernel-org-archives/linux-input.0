Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530679;
	b=3ZU463jv2D4EpMpkB7Q6DlELDXh5GnW0HoDy5br+0vp2gRPeATFPQQMrc0Ip3qUqJuz+
	 VaXox4k/+FwnNZWRh0Hc2UAYDPJg1/JFOteFHNDWvnzC7oDmxaAa0lWeqWbeqcajH3qSG
	 HxcmOZOGPcTmGoUj7YQrjUX/pcZXGIV7ca0TRjC/mfKv+2m8XAa6jl9NUaphIu4amYsVO
	 4easEMgWjLc5m9JL1NQAzWdPg3BG0HGUqxhbnJxWRDNQAdP666meH60nwJHzTCqDymGlW
	 ecDqatcu6Gj2xfeZpfiPvMMQXakHgm+qOYJJlnfNjWyT/Veb/LnOCB2YFHbvOmHY/eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=t+PqTTr9FLzIbwe+ikmd3cr6haZNr1BIwj6b0ExKB8k=;
	b=jk7tFuNrmngQq2UuDtBZrHu3L1PansFmWqSBovmMoN3wokDZmlljY4j/1gHaYHjj5AQ/
	 81BGwuqhmXKPf6o+8THYMw/VWRA75X6u0tXkfLUzNN+Z+1HeU5XQNkod5M26g6S8e55IC
	 fGLUcY1w2nQyWx+arqB8rAZbygW/aMyYuiDupaKE6E4jx4a79ZMmzKotFN3AM0qQydggT
	 7xDyRaszfqOazHxVyWDe3oQ2Ob0xCkub6q1B2Z4DAdcAoSEmqhw1kzACJK/S4Kqcw1KS5
	 QRLzQ28Ab/4aIbb2RQlxnchsy/bwswRr4ymT40V52CNvvcYhz2pQm5MK2rXaUX6hJUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8jnq8cs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F09606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 07:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8jnq8cs
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1260067a91.2
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 23:51:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798530678; cv=none;
        d=google.com; s=arc-20260327;
        b=SIYzrhsIXs8BVf91r/x03CEJwnjUna2fYLoI33hW9/WnJ4hfnYBvtFueoHi3WN5xJJ
         ZUqS9u4PssXFhTBoc+bSMqZH491q1qhR15PP82YyWZQckG4bnFK3bPkLIfMRLon4wksG
         LkqzMioNXztDT/vYa9skRb8VA71/NYsnRdLnH8q1wBD0jd7PA4GtIjjA1uhn1SP9nujS
         QajVl3D/XJwaKoPG8AmRY1qqqbzosfCEfidVvSZH5aCjJOCpKPquoA6RKBqpxkt76uVR
         +qvQ2D5EArJwtU08maOaVP8G1poWJwS2t/ifYIRqAUAFrQm99sYgwMBDQPJ0fSwlBBl+
         qIUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=t+PqTTr9FLzIbwe+ikmd3cr6haZNr1BIwj6b0ExKB8k=;
        fh=NSgzkeHIZ8n5u3UQTELtvs2rL2gofNpFvXaV2CQ81vA=;
        b=Dmhwyx5VsOu7vAq80+01eePApDgKN9pklFfPWBdtzIKsD2aX0nWiiQER2668Ylh1a/
         JA1r68HarBos5yQo+hwZyzKYyxrvKsq/jEii32P3YJRmolyc3gckiycZU/1Au9JWL8c+
         2iIE2oGCi6CBFp41L6OaHKrZwPQZB2HQ4WjtFk8Ce3+eVk75J3+sMqodxyrYdyeMYbKV
         dmoh3wgTViytHAvAtHpup8hdZwFZOEVvhLMIbKx7Tifw6JX0iadrnIZ/bLHQMRMY/tWR
         JNurKeHHGemr7+cEpafL6ChjQzQCRo/b9xypQAU4M0kSVmmnVTJ0HuAyWCmoa+PCVU35
         7/wA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798530678; x=1799135478; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+PqTTr9FLzIbwe+ikmd3cr6haZNr1BIwj6b0ExKB8k=;
        b=y8jnq8csLAmEDFItNyRXmm/Y5/s0FXOHZWZQDd8tM8ajCGvhzYj3/uj3U7BVuBS+Uh
         yTDtipTe3rTBBfP9TF08Hk0AqHlk5BJWaUHju3w+Sgv+3JY+E5eo5zL/WzapOC75nGRz
         4cojx7QbAklLeq7cXoLOWekhXewhxjnQrHDSwCjkm8PVrAqzD3MGjptxVbLEnbeeDPC6
         2MIoYp2WeB/k77xQQXJ0dy9p4XY4VIhqW++6MA5irWiZoqCKqdlLitqJ1u+ViPUPjUh5
         V0LfyhmAS9GmxZdlU4kATEJp5FK/zzfTch2ZfGK2ztK0XXiEZKkMowZGzmxbfeU88rpF
         D0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530678; x=1799135478;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t+PqTTr9FLzIbwe+ikmd3cr6haZNr1BIwj6b0ExKB8k=;
        b=pOWSFar4eU2RZ9EbFKeG21iIW6WNuy83ITP3EGvJSQtH06/55vJZMIaAOhvpAgj6We
         NLqati5oXbWz+Jdi2P73kODNOB7ReZoJKNNhWts17TQpJ8DJuk8Gn5R9LIoJT9K6GuLy
         cAygO2JAPfuVcE18uFXTmapfca2o1XOpweadtss+VZiM0icJ1fmWc569BGSmEGDEQQ/D
         KsrXtsRw2vGtQNEcND7z51UHo2woDWpDACOAE+lu7hS+U08zBqtfGmOZ5Zb+b2Qrp5f0
         pBDUrR5Cm5pdIC/KGC8dmVKaICsGFcD0lgOixh9XAGaoGvy0mZDt5y89Umh9pnx1iGI2
         RTfw==
X-Gm-Message-State: AB4q+uEfGzPtC+1oU0vcaKSMFccGO/4QKO9/hXd/I89nKChwE3Wb6b1G
	fZ7TF5SXgZOU7vyPyem8zqnB9UHWL94w2mQURozedYKMZdlt2FLSPDx3QlaKXpT+gxmh/jODYRE
	4hFK9VycGhlCsuemDa842MJuCAJ+v0ErZOJwkjvE=
X-Gm-Gg: AZFdTZfQSG8pI2LLcRo49OZ/eGqkiEbEAmuO+LARKzeq1pviy0PasJjc6i+O3r4P5U+
	DcREN6CpfEWHEBkACdjeK7X/Qk1tUeSuKsbOmPJ80YiAvnj6A4DZoW23Cx+evmnNfpxkeM1rwq6
	0KjwlJZtwMVt1zcFXYXAldGb2s4tjLqSSFh984Ltz6p3rcOLzRisEPVrQB8STh5zq/ab2qNq/N5
	bgEAPgGIa8G14SJ/FuLebnL+1zkpIUK6F4bfHFmV3HK2NnAh+0gnMO4dtpPBEb0wZ1D+S+zWJzT
	Eg/ieJJU6EyUbDKujPZrKKurDcP6O9u6YZbpS9hllPILnc2ScKiIIOMILMGYfIBuDI40u6kRv5S
	clwu6CPtKFUS7tGn5DFkjAZHypyFQYMFkWu4b2KjPTck8XJdpnrv15eNmaz/WLIY2GCaTA7xZRp
	JEgVqXyHhIkzobUYwqy/kyce32yGkW6n6+
X-Received: by 2002:a17:90b:3c83:b0:3b1:8300:f48e with SMTP id
 98e67ed59e1d1-3bbbb8dbd86mr17502604a91.49.1798530677827; Mon, 28 Dec 2026
 23:51:17 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOLh3NKWQw=zDOEv3FQwbdsm4xQeoL=Y=o9zZEN=U+VoCPyssA@mail.gmail.com>
 <ac582ce67ce6648a08f9885a18e2dd67@gmail.com>
In-Reply-To: <ac582ce67ce6648a08f9885a18e2dd67@gmail.com>
From: Nafee Bishan <nafee.enuf@gmail.com>
Date: Tue, 29 Dec 2026 13:50:39 +0600
X-Gm-Features: Aa3M54oJT91AMr6KaoPmwXXhA8-wcGw24OFfGA7nz_b3nKKFEoYT2qRC1cPEM2k
Message-ID: <CAOLh3NJYQz=Q7y+esJ6C+QCYbL3VnXefFKyW2eJTm7Ldi=6Vsg@mail.gmail.com>
Subject: Re: Input: xpad - ZhiXu 045e:028e pad disconnect loop when not opened
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

I tested this. I opened the event device for 5 seconds and then closed it.
The controller disconnected about 0.34 seconds after the close and went
back into the reconnect loop:

[  411.902550] ZHIXU-TEST closed
[  412.241359] usb 3-8: USB disconnect, device number 18
[  412.500781] usb 3-8: new full-speed USB device number 19 using xhci_hcd
[  412.627649] input: Microsoft X-Box 360 pad as
/devices/pci0000:00/0000:00:14.0/usb3/3-8/3-8:1.0/input/input36
[  413.026146] usb 3-8: USB disconnect, device number 19

("ZHIXU-TEST closed" is a marker I wrote to the log right after closing.)

So the initialization done on open does not seem to be enough, and the
controller appears to need continuous polling. fuser showed no program
holding the device afterwards.

I am happy to test a patch.

Thanks,
Nafee


On Sun, 27 Dec 2026 at 11:18, Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:
>
> Hi Nafee,
>
> On Sat, Dec 26, 2026 at 01:11:58AM +0600, Nafee Bishan wrote:
> > My Fantech EOS Pro controller, connected by USB cable in Xbox mode,
> > repeatedly disconnects and reconnects on Fedora, roughly every 0.7 seconds.
> >
> > Device: idVendor=045e, idProduct=028e, bcdDevice=1.10
> > Manufacturer string: ZhiXu
> > Product string: Controller
> > Driver: xpad
> > Kernel: 7.3.11-300.fc45.x86_64
> > Distribution: Fedora release 45
> >
> > dmesg excerpt:
> >
> > [  253.200284] usb 3-8: new full-speed USB device number 66 using xhci_hcd
> > [  253.323972] usb 3-8: New USB device found, idVendor=045e,
> > idProduct=028e, bcdDevice= 1.10
> > [  253.324568] usb 3-8: Manufacturer: ZhiXu
> > [  253.326747] input: Microsoft X-Box 360 pad as
> > /devices/pci0000:00/0000:00:14.0/usb3/3-8/3-8:1.0/input/input204
> > [  253.610794] usb 3-8: USB disconnect, device number 66
> >
> > Keeping the input device open stops the loop. I tested this with:
> >
> > while true; do cat /dev/input/by-id/*ZhiXu*-event-joystick >/dev/null 2>&1;
> > sleep 0.1; done
> >
> > This suggests the controller drops off the bus when the host is not polling
> > it. Could xpad keep polling this device even when nothing has it open?
>
> Could you please test what happens if you open the event device for a
> few seconds and then close it? Does the controller stay connected after
> closing, or does it disconnect again right away?
>
> Opening the device both starts polling the interrupt IN endpoint and
> sends the Xbox 360 init control message in xpad_start_input(), so this
> will tell us whether the controller needs continuous polling or just
> that one-time initialization during probe.
>
> BTW, please make sure to reply in plain text so your email reaches
> linux-input@vger.kernel.org (vger drops HTML messages).
>
> Thanks.
>
> --
> Dmitry
