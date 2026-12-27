Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348712;
	b=zGU/q6IFxmZbIIaWaWTRzTucL13X5UmasRytU6zeVStsxO1ND1vk+zKfkmkOGhUYJ0P6
	 d9IMnUv1h6bjcLTOtf+TSE4pToFMdVFUzbrUhMChlMDkLZwkWm9R2nuL9hoYMDXJFLB7O
	 IE3yL/VHky/OD0iRsbgKJY84cNMyNvYWWLWdRKS5tnvKkxWt3ve5pxaGVW+av2J/+VrW9
	 FvmYHV3fvrV3D6h7KuKmRHLqJSPwRBbiywpcxhCvyQZsYceLSwc2FY5dAq8UBGqm5ec7X
	 yWQOAyo/hdHp+4Fvc1QOtg0pHVFVcdjyyuFRfxI4cqbRIhmDCxXzsM4iL24bcDUrevA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=Q3Ab/HPkKpgJDqfg1ne3nZ9Vogo0rfWRtaChkPUeR9Q=;
	b=5giYnERxf6D9aAsh4R+iRjsPVJdymYPb7LsVuelM6gxPQsGA56wSBSCa5lk+5nzkzhma
	 SIIYWov5gFHs0ETs0HhjU/OcEL3aaWdmKbsuZVgsBhhOAEqBjXBd8/d6paDxSh+kNibjx
	 1CSVehNQPThQkBqV9rt5Uf9DVl7//WzhknwtsbJ1TEJEHXrRPrDllQIvdYAnNuiYmIdVc
	 lA6zAauwoOXxap4V4JTXujjYjkcp/7UVPKGj+fR4CuEwhkLy6qA6KPDf16jEAHR7WFz2e
	 z5Bw7NFljwTfHiM5oC/n3rZ6+nH7JStRgTWEdEjJik8qYCBsd6pp+BhYjtl8tq23PRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xeR/i2C+";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7590A606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7590A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeR/i2C+
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so146686eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348711; x=1798953511; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q3Ab/HPkKpgJDqfg1ne3nZ9Vogo0rfWRtaChkPUeR9Q=;
        b=xeR/i2C+q+eXcJDupOT13IJjR/9+UeVbOFPLI6Y5WMLiNYNFbngRSOdLQbnI80BYqd
         nZy6w7Fln1lfaGCLc6TfdMkuJtqkqGkk+dSrUoASJvEqgFDgY6wf7SwxVq61de1zCIdk
         6zCP0+ZWpocEtorkPB6QRF4jqUx/16j03pY9ZrNAWbGWGucWNQN9pHgfNjftGrPls6AR
         YyfP8KeR0O6N0FTsJUVlIrK6nrd2g75U4+9CaBGwZ5IiswWFNX9arZTNCoNHVIDHs7FB
         JRe//aSfR3gnDBkGANlVkswmn43L/PYx1GpBdxYe/Nf/4QqNPu+6o75Rgn5Peo0JtJvb
         wm8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348711; x=1798953511;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q3Ab/HPkKpgJDqfg1ne3nZ9Vogo0rfWRtaChkPUeR9Q=;
        b=laDbzgGbNGbYx8f11w8oIBrvZpuMgEoC9HjHvasROg9/rP3oa7OPuOnWTQrs034+sW
         waso1lSBqqfkUH0Gc+mj4QaaNXcCEd6cEfHyGU7P74tLmE/yyDegI6eBPz0yVHlynAI2
         VsXKILmO4GLZHlaX1UUATHGXMqeLUhI+l0Uy88+/tC9xWBqrcTPxfUR1qBsEqMMnS+X6
         GCJG8pLkrrCQPn/72bWKKhuyc2BT3CyWmR7tNWqe/8H9XOam63x4p3VOT0ghnp20UwTI
         pbXcfhQT5uGhSFrh5FuEOPY/ZGnySS+aBrsQZtutXiEJMlfPpc6utgnoiwnri2KBDrC8
         LP0g==
X-Gm-Message-State: AB4q+uExXuW5NCpWHlO3a7T/0Muptju10HfQnbq9YSvQqpjUiumElJOJ
	35nsyE63+28Om2lb0mrnrT1oTEhipMOv1uOR1l5PIlYvOeoJ8fJ9Jz2c
X-Gm-Gg: AZFdTZdk/8jAXjbwjV8urezjNPqNY1I0zFDPAORnazpA9o7v7hP2n86Po1ctQToZCtt
	Gyq1UuKGZ2pHjqkAdnJW/2Wj5hDCz5wPod0Q6AAGwROvjQXuTvEJF0fnwan/UAmjuxCEtfb2PBf
	QIoDZc7gzsWHlLSqeUjfgDR8yKKHR+O9TcDL1l/RM+pHmv1XeIsYNDH/SbHDG1NlYlxugv6esx1
	u/3IDSg1Hedt4EuOG87zynn63+aUvC0Z/+iYEWzpZq09c+5A5AaTX+diYSEenT9thMgkG6d/aYC
	PGWnZHp0jeX7EjuRgriupYAVbMVf3xjAevAcO2dzM5PUilF+X67cRaIp8JjlJhC8cN7MvgrQlJ7
	9vvG4BG6mh+k/SrwF3Q2KeAOeGIjUL38rruqP6AkTFrqt0Yp/DxUTxG/FQS8VtmBaMXCeavuVOm
	lLm0BwIuEsR1+9xm0zuE97FQOZXSPNGcSqkkk/fb2+ZZ1I1JGGg5Gplf7GDm2nG5l4qgc7ihr1K
	ES/T6TlwiaWpjU1riGdPbzKAttJWBi7UVjRMp1fall+CsDPHRK/0iRVtwLC1gFgJTSdf0fz9nrO
	X10alVUxzXw+SeYb83TUsHz2v3IwiO5oUFm+WDMZduQRHPgudaHVYpIi/suOgb83zmJyUSTbOHz
	1F3uPCzxzuSG0lPk=
X-Received: by 2002:a05:7300:a14b:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38b27839a19mr24207854eec.31.1798348711409;
        Sat, 26 Dec 2026 21:18:31 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm74255254eec.4.2026.12.26.21.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:18:30 -0800 (PST)
Date: Sat, 26 Dec 2026 21:18:29 -0800
Message-ID: <ac582ce67ce6648a08f9885a18e2dd67@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Nafee Bishan <nafee.enuf@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: Re: Input: xpad - ZhiXu 045e:028e pad disconnect loop when not opened
In-Reply-To: <CAOLh3NKWQw=zDOEv3FQwbdsm4xQeoL=Y=o9zZEN=U+VoCPyssA@mail.gmail.com>
References: <CAOLh3NKWQw=zDOEv3FQwbdsm4xQeoL=Y=o9zZEN=U+VoCPyssA@mail.gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Nafee,

On Sat, Dec 26, 2026 at 01:11:58AM +0600, Nafee Bishan wrote:
> My Fantech EOS Pro controller, connected by USB cable in Xbox mode,
> repeatedly disconnects and reconnects on Fedora, roughly every 0.7 seconds.
>
> Device: idVendor=045e, idProduct=028e, bcdDevice=1.10
> Manufacturer string: ZhiXu
> Product string: Controller
> Driver: xpad
> Kernel: 7.3.11-300.fc45.x86_64
> Distribution: Fedora release 45
>
> dmesg excerpt:
>
> [  253.200284] usb 3-8: new full-speed USB device number 66 using xhci_hcd
> [  253.323972] usb 3-8: New USB device found, idVendor=045e,
> idProduct=028e, bcdDevice= 1.10
> [  253.324568] usb 3-8: Manufacturer: ZhiXu
> [  253.326747] input: Microsoft X-Box 360 pad as
> /devices/pci0000:00/0000:00:14.0/usb3/3-8/3-8:1.0/input/input204
> [  253.610794] usb 3-8: USB disconnect, device number 66
>
> Keeping the input device open stops the loop. I tested this with:
>
> while true; do cat /dev/input/by-id/*ZhiXu*-event-joystick >/dev/null 2>&1;
> sleep 0.1; done
>
> This suggests the controller drops off the bus when the host is not polling
> it. Could xpad keep polling this device even when nothing has it open?

Could you please test what happens if you open the event device for a
few seconds and then close it? Does the controller stay connected after
closing, or does it disconnect again right away?

Opening the device both starts polling the interrupt IN endpoint and
sends the Xbox 360 init control message in xpad_start_input(), so this
will tell us whether the controller needs continuous polling or just
that one-time initialization during probe.

BTW, please make sure to reply in plain text so your email reaches
linux-input@vger.kernel.org (vger drops HTML messages).

Thanks.

-- 
Dmitry
