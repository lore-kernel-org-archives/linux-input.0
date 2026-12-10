Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933956;
	b=C7pwJE75/8EGKRh+jp7HTGS2y0/KvljwRSBpI6HOxN+p03cA9ImDbheJYHr9PlXmQLGL
	 d3xmNcTb+RUD2ILmYVvlLA5nPw4eDlqq/RpxiOBDjyxElD3nAZhzsFk7BX9DZcTbJglnt
	 EOAjbFl+0WYdpPteMS8he3OYh0Qd9NtLzfaIN75TN+IWEFNl9UKbfb2QLJBxKt28L/QOE
	 GtEWeJN0+X+JNbzR+jUOTXYEVdyLDCbzw8lx3GDKeGhNSvFTAyDDBWJw2zJJ4FVRd489S
	 javBEISFHiJrfrts+JlDzR2N68y/6gbSUpi50mGAd3/qbxhrz4eE8q4DpCpG1JGMZng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HNFaIIDmOQyxpJpfuSve4xZJir4yAaNepL4F+djbGdg=;
	b=tZ7SsqQdMAwRFJZi8zY2KvSn/mNmrK5G7NCRERhDRtMzx3BKx7etq7AUPA0SQELkdxVJ
	 0c8vQnH97bMkdb4mo4WsgYgyb1EGSZVEWiinkmN4+AXX9u+UNYlr+hEbzYX9kZsKDUQ84
	 oEw8UZ6oFRRbayebVEJk0SGkYyPSfV9rf1ylOEgJcAWJC7g8dYkZTCqQaXxRKgik0uAlB
	 aUbZAHaV219KTLnrW9e9mGR2xEH7NF6VGk9zSxyV+ukP3ASWtzcKKnIXI1TSrCrDpvdfb
	 unYc2j2+Spe+Pnfj+9N9FJ27Xum0cDp1yj20S5FwLVkou16pK1Cc0JJAfGSTSSPRiSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEg0U7cT;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19ED4606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 20:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19ED4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEg0U7cT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so66007e87.2
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 12:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933954; x=1797538754; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNFaIIDmOQyxpJpfuSve4xZJir4yAaNepL4F+djbGdg=;
        b=aEg0U7cTPIy6mvJPKBD3wqyYxyDT7ctykiq+mHMCL7m1vyqQh6L2e+SW89xXb4R3/w
         teNdY21DdzMToPUZl5LdlD+r+QpKrIp/t/jhAR8MCWcXrI/DyD7Z+1Tz8ZVHoei7euVz
         9MUO2LgGhuTrTomY76zTyvJiebuKeb6cJgv4vBaTPpZOE4KfYJyAeMrLvJDSKmCOxnK7
         tq+isZY88CWYbrw8A287qQiSg7Bpm5hfXy8Az2nJBhrUxrGNA9BMEChGgOVFkYfZP+FY
         tpHi3KzmUgWBPDg2uH1FYblb6whQvCvuQvZma4RR8HWTDlsE/UbZywS1g1pS+U25N1rC
         mwXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933954; x=1797538754;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNFaIIDmOQyxpJpfuSve4xZJir4yAaNepL4F+djbGdg=;
        b=CNhl7PNmzFNTKzndsLCRoARnPxrWC2jx6bVn67qRku0AvT/iJus8/gIIw8HR2/Z8v6
         8CdNYH8SY3U0Ebfdqj0/zWlqbtkcG1DcuPb68PJ9+edIvFfY0AcAwloWF/ZiTVKC9DoO
         rnFObbuswtvHH0cTFSb8Psv6YMcw4WCRQMV8SBIEhwNCkDiVlxD3YKXDato5LW0zmQsA
         ocm/IeyT2pzp+Q/Wq9r0GAHRNebzusd7Gha50VKDQGzMtNIqQkfVwYNjvHtC4Y0mpfDt
         +VWdmIUEbNPFc77IXwvjcOSrX/Emeh9b8tAggdWSjoxgkrhxmPB+o17k+0TwDkayT3VM
         yuMA==
X-Gm-Message-State: AB4q+uGWxKtX4Q54J7kXsDEPrbf+uYsuPMdtT9NBv0ZfXTEiq+5HM2il
	d5BSpANPv0xr/hgI8V6FlZDJNM9bl3MI+DM6auRfng/pCjUEkcTiW8koDxvn41ie
X-Gm-Gg: AZFdTZcBr89RwnNl6ddv5LomEHQoHmDtlkGD46D/xT10lcY5toc0UIp/w1EfsdfA+U+
	vHnS9U8GqwksTOlcdPMlmdfxbATH1Shp/Z4fLk96qZQJsqS5W793xss+6rjaiHLry8NGKiaT62s
	YHXps8uz8l8NS3LaygeBnVzDmUfWNit6M3+Y3zvw5wxHaq0TLlYPInI7q6g5FKjujbWZSjiNIbY
	IrTpowLVxR6Ayu34aXMDuT5IG10wQ3Z8sVyZcTNEk7HN+KTaSE0avUGPCgUmFXNb8ZVuwiCbQlB
	fbWqkcypZHSoGS1cnkBA50pc0r1srusvdbUjJQrGsnVzWDo5kjfTcToJLmNxIqGtKtkqleVtC8Q
	8dKZrDdvIR/qGjmijdKAkGZUw8DemwHI+v62qhY2M8ObyH36MPFH2OP5xKtuaFsBD/W+B774WBx
	yNY6nh14M7vaErZuBNwkAjATro7/u8sYWoGHV9jJddqNECiJYuOT5y8/yqRq/0HzBdBPsph+6ev
	yhJVRJ2qn8TpMxMf3B2ITggxwMVB0co2LZcyh080V2MYLGcMgpNEinyqOX9ue5FxSgjDiFP7ZGn
	XFkKTcamM1e1jrzAGHzIxBWNcJO0iiK3ZMIlRTGu90ynMZFd4r2tQzw=
X-Received: by 2002:ac2:4e0b:0:b0:5c3:35fb:5679 with SMTP id 2adb3069b0e04-5c50559c662mr81810e87.37.1796933954046;
        Thu, 10 Dec 2026 12:19:14 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c50475477esm111500e87.11.2026.12.10.12.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:19:13 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH v2] Input: sx8654 - quiesce SX8650 conversions on shutdown
In-Reply-To: <20261207-sx8650-quiesce-v2-1-cf14bdf64b3b@gmail.com>
References: <20261207-sx8650-quiesce-v2-1-cf14bdf64b3b@gmail.com>
Date: Thu, 10 Dec 2026 23:19:04 +0300
Message-ID:
 <179693394406.3.11244947401481382094.almondplus-sx8650-warm-reboot@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Dmitry,

A follow-up from the Securifi Almond+ with an SX8650 at I2C address
0x48. In the latest upgrade test, OpenWrt registered the touchscreen.
After a warm reboot into Debian, the same device reported:

    sx8654 0-0048: reset failed

In an earlier failing boot, the I2C trace showed the soft-reset write
of 0x1f, 0xde returning -ENXIO. A cold power cycle restored touch on
the same board. In a separate failing run, SDA and SCL both read high
at the SoC, and an SCL bus-clear followed by STOP did not restore an
ACK. I have yet to measure VDD or NRST at the controller.

What would you measure first on VDD and NRST? I can capture both at
the controller across a working cold boot and a failing warm reboot,
with the first I2C transaction as a timing reference. Would a VDD dip
or ramp and the NRST pulse width and release relative to VDD and that
transaction be the most useful things to compare?

Thanks,
Fil
