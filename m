Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765607;
	b=TmSFYQYYjIE6iZt4kENY+eQybSklnctkoGk+cnhiUJ0c6cI0M91YnxH9JDrzzwsf90rY
	 aSX1d7Kcpf6rwKByJVxb3uCBaZreeAirJB5hLB2tE58H2T/tQsOZPLmSWzzcqCRHfasXE
	 OqyY55Hd0hmDa8Rpj73xsePlsUuEHTOxJ6LPHpUK4SPZg1V2r+6FqquSGEPJ9Zf9luLkU
	 OC57DnHiGtPt7kv8tRoaTW0UiCc8PkU/RXBEWdb5qYnBG3+fmcpC5v4eLwGFNJ6FFt+yi
	 15btgyaN+bAJq0TPeeEfLMLCZrMnpMZTyee3Pci2l5p3LiSScXkgaUi/mQMBjMP5bXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GjcFxWryNdRsPGkHBcKz6r7d0pSbsG98FhLrzbXha4E=;
	b=IFtAtpQY0RHYLs0+I3dehIXutjhWKVClQ+rvOFXi61TNgE8Ss4VTEXH09OGuQZFi9SPm
	 SbJrtkEMjlG8GWMB9gn1CWH6HNPEcooYmb6AgnnIOIAaICVGydmtxdy5o5/Zljpn2n3G7
	 57SRy5Wm7J9AOOUNxeol9updgEy5zmWizfsVzh6tarjOOKQP6sRM4So5sQy4urx44BAes
	 dYX6oRfB+e0VtIBPBTHmKjz9424gOhKPwd51uD8nE76j9sxBk0mPrqGP70U7ovq9aIFf0
	 BSh7oNYhphlWkmuMsj9CEQCvg6A5T1WoPZU2jJ6ZYQCfewvOVjtO3/ggHArqxyIUrkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wu1IuVg5;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8756606A683
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 01:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8756606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wu1IuVg5
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952e98a9400so975756085a.2
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 17:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765605; x=1799370405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GjcFxWryNdRsPGkHBcKz6r7d0pSbsG98FhLrzbXha4E=;
        b=Wu1IuVg5o+yBVQbxXbRZdDv0I+eoHwi+1T8cS0YsXEQDnY2YpufZvuGHnIOLEQ07hB
         K8FzwhWLXN+x1TgN7v9Meu9JzIFZzYkOC/S1zul345FatcYci4x94Kjp5I8SA2ssTxNl
         bYzsMRiaMPFkMKHfJb88yDljG2eSyAnZvkbKQpfYu1HqKcpFDH2TSjQPO03c35O87vgv
         K3fAUa1d+/Nh8bZoeM3gsTlkNZUaQke0KNLuOVg0NaTA+UTj7rv7QSW75rospIS2XBim
         gcUQwjPPZsBAbI/ccv63PfT8IG6Iyf/YSkF4xWRVuASKbLDaLMjzUfaBqAMBAwv374aJ
         jkKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765605; x=1799370405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GjcFxWryNdRsPGkHBcKz6r7d0pSbsG98FhLrzbXha4E=;
        b=mIjN0dp2Z1K2XPwQFWFYZB4+aCaq6B7UuHMDjqUAWzK827xqec0SWBs09+d62nTBnm
         IK/5sOxZcOs8RPZzUS0Si2MmcdXbwSPI0N7lj0yxi7Z/stClF9/4NoNPyFUuD3VjIRxT
         mj17+DSPJwpS49fzxCfeVoN0NzSgUVd6aEkaQjqtD9nynDeLCgTl6fhj+y7q/QPZuvna
         Z2sIzcFHzIE7R9UH6Kq1XA64qZedFYhpPosEseOMJptTLg1A9T3pvW6LPWvtkzbsvdE5
         HfQ9zwhk+0d8zZVCR9eBgnXSNXo88sxEJRxeWtzM3fYGy0cYjVLew4Qd8z0fCAV8ifS2
         vinQ==
X-Forwarded-Encrypted: i=1; AL+hErHzeWaUCIfMBMJgrU9Ysqt9EPIvg+A+ezt7FBFw7cHhlz91bfW5QY0WJxJzlYvdPiG7RbHiuNv2eMTMAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgnYUO3oR0hcjo9+7HtgyPQWzKTyKzTN9dWdezASQvyhGvNhc5
	Pk+YD45EqkyeReYrM6izqVWAN7xW2d78Vjor2iJj8cme1oeyjp9ueB2U
X-Gm-Gg: AZFdTZftaShBz7xVxlIGZa9/DTjpi6SbiJ6gvQAVC2HQ2fCMbVb49Zlm0RSToCERauy
	ele938OgbwUA8DLM8DrYpLqcLM0ei4eet3vth21q30ZlJPJ3cowVZvJxZGkqWaXPprvrDPiN32C
	7HzTx/gi8SZJY9B6L++lVeCnwalcPWhkx9Gf4M8G7iOE/LYrnhRijzF0Lnr5S3HIDYpBSl8Moz9
	62ly/b4MsFpFN7tXplLaGLbwb03aC4zuhWIzzj7I7IbJ1WXc3y24pEHRRiFGhbXj5Ae2NVk7Vv1
	xPAS7taggpErepV+nLb3VFuxy3eX3prHxQ2lgrmOZh0o1HGJV7kDhsyLYdIvObp9EyuWgtyDHtk
	4+rv/04A0ehABVMCKFDq5C2A1XxDxNZKPdBpSuoctJBpslOwcyZU2RaMdQehHMvtBfUDNDp/liT
	28f+QoO1AO//BC5YKWedvfKXk/Y6J/CemhuDhuPNx+vypohihDGcSBjaNPxpTePtrOfvMycYA79
	PkgzSOz9V9xbuhD9kLN4nbgGPKA5kLFtZ/FOkww0KC7thgndSOKnXcpd0Y08zRHNxgXwhD7mb5O
	LG1KVnYcsvycZF918CWIjFu/Gw6LtG/HuiSJnQDb7jXt/JEu1QnrmaLbFGJqLKvjpaAYMmMkYWK
	0wuxWR1TBr70wxs975dL5P42WgGbf5HuOHEhFuEjAWg==
X-Received: by 2002:a05:620a:7107:b0:94b:b2b5:4078 with SMTP id af79cd13be357-95628aacfc4mr5977236985a.4.1798765605627;
        Thu, 31 Dec 2026 17:06:45 -0800 (PST)
Received: from 14900k.tailf8403.ts.net (modemcable085.159-22-96.mc.videotron.ca. [96.22.159.85])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2738744385a.38.2026.12.31.17.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:06:45 -0800 (PST)
From: floydiansound <djfloydiansound@gmail.com>
To: devnull+codemunkie.gmail.com@kernel.org
Cc: bentiss@kernel.org,
	codemunkie@gmail.com,
	erikhakan@gmail.com,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	martin.oberleiter@netixx.it,
	stable@vger.kernel.org,
	floydiansound <djfloydiansound@gmail.com>
Subject: Re: [PATCH v3] HID: steelseries: Fix Arctis 7 (2018) receiver lockup on status poll
Date: Thu, 31 Dec 2026 20:05:40 -0500
Message-ID: <20270101010540.510617-1-djfloydiansound@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229-arctis7-2018-status-fix-v3-1-2b56937c7fb5@gmail.com>
References: <20261229-arctis7-2018-status-fix-v3-1-2b56937c7fb5@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 09:04:54AM -0600, Ben Zweber wrote:
> Requesting the battery level while the headset is not linked to the
> receiver breaks the receiver until it is replugged. Right after
> plug-in, the hub disables the port:
>
>   usb usb1-port9: disabled by hub (EMI?), re-enabling...
>
> With the headset switched off, the interrupt endpoint starts failing
> at the polling rate:
>
>   usb 1-9: input irq status -75 received

Tested this patch on Linux 7.4.0-6-cachyos (x86_64, Intel 700 Series xHCI
[8086:7a60], root port 1-1) with a SteelSeries Arctis 7 (2018) wireless
receiver (USB ID 1038:12ad, bcdDevice 1.19).

Before the patch, the kernel journal was flooded at ~1000/sec with
"usb 1-1: input irq status -75 received", the receiver wedged/dropped off
the bus until replugged, and power_supply stayed stuck at 100% / Unknown.

With this patch applied:
- Receiver plug-in and headset power-off / power-on cycles produce zero
  "input irq status -75 received" errors and no USB disconnects.
- Audio (Game/Chat/mic) stays stable across power cycles.
- power_supply now reports live battery telemetry (e.g. 27% / Discharging).

Tested-by: floydiansound <djfloydiansound@gmail.com>
