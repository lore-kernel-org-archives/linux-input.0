Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154747;
	b=iXBf3v/9Rov/C5Q5XO5WlHxkMTLtpF3DpgytQUoy9wxfUlVIjbU/P5VKzhnFpxhobyH0
	 2TxjLA2lQMEqvT0LCU3wncw0XBz38F385/FGisKFanFjrat0KegDfbi0w0AeZxIY5uP+L
	 uDwk0kr1z8pb9j4nVXrQUp91BZ/dlQi/bIkY5x2tbXubmkzVYl6Zm0yA9p9xwOPkj4Jy9
	 2XhJEGysXmdJBVymJRVUNTCJVg8BA87q7RfBQRNB3Qi97eWqgOzG7+3pYw9AaD35fRg3B
	 7VQ4LQUv7/nV2uFRWuQ/mupmsPO+iomEndOGRgQcyEvJE9hYNoQTQZQ8X8SliNyyEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=wetpn8kCTOqPd6+4ydICjYcMvioVDFaSTdpvdb7yDvE=;
	b=qK9p8Qm8X2r0xJ0fMcWsB+8EgAc0nhBFIs98EdaURTxLunTORij6WsSj8Rjce+hhhtdV
	 KGXu2I9/bMOmBsroeuprFIo/Hz7Z33AKYVSSh3S3GKDWatCZVgQiYrPF5OAl8xpFui9Q+
	 PPgyU/Q/cEo/VOLUBHVYxFrWO1VpNqLLpupqx7/kKPhl8nNa9GCoKlIPYA9xqD1kFN6u/
	 Ypn7jC+2ZEJZ+uFbPw7sv7hkwDu0L+3Us0Ms8kwqV0sgq79pA6TZbJy+QbZwxw66v7zU4
	 KfvPpRM3zAhDOrd9xlCqpoBERKga7cQBKVPryYm2R0I5vVnAhcETwrjlHI4TMTcqf3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jHK1zoi2;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE216606A327
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 19:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE216606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jHK1zoi2
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9212dac247aso120067036d6.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 11:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1796154744; x=1796759544; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wetpn8kCTOqPd6+4ydICjYcMvioVDFaSTdpvdb7yDvE=;
        b=jHK1zoi2yFdSIwMu6v0hRdM5sXHsO/ceqy8b0mtoZ3Ulfvc+pTTphXbOKVjE/H/5L6
         sjz1oMyo3G9BxbyvlKOTxaQV+5mxI+WFlByEkw9qMetecYDm7G7DezbSdaXpEp8Sh5gG
         1ZyfOeOOTCBiuxSGquSNvWDT4AGZt1htVPk5E1VC3B2GAfmqgkpeZse4qvAxp42uIquZ
         BtGwNSavTFKNKpHFtdTBB5yADShFx5hWhspzwTEMNAZi2qkocvGTt1m6oSRRmzX7NMdc
         PzmpdOAftIDixa7wETLivedZCpo9EzFpoJx14KvQpf5yRL8NesEh3ZBfp1z2YgQHYAA6
         Q1RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154744; x=1796759544;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wetpn8kCTOqPd6+4ydICjYcMvioVDFaSTdpvdb7yDvE=;
        b=e8n2zkg4IDBwgVDG98czrPSxWLPtavKYsqy8wDGzlxznyPx8Qm5chkdefiYiPvFa+D
         nLr+D+DX0XBVgQB7rADib2MIq71OPU287iuZ5BZkNtr7uu14ZKispn+c5MIZZ5bIhhWt
         XFfcsRa+zHo0qcpCkVK57U0w01nyIVHiqG/Y49mu6POMXNJmGRbNvj+6/P0rDJJycqID
         TM0nG5ZRqKMJGVko8zroFhO6ae9cIdiI2uZH9LETGsqBmVvoKxBChTplA9n/hIUVLwqU
         VeqeNuntV3TJCYqZVnqLRF9gf8+jh7mblVIiAMNK8gmJFZyYX3WNTksvU0P60IAi8SZC
         /v2Q==
X-Forwarded-Encrypted: i=1; AL+hErHCWGTciI46Km7GhFy1Fwxd7LZ3V58wHVe5cY7NBatMZES5uhWuon0ZINwbzIR922pOA5U6JFIndLJJig==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VsPqRvkYg4/D5mhOccm3pu9T3Wd4nJNoWRVUkeb2a657si+7U
	dw9pPauY6blc5ZyY7TUS+mJ0dduGAm8RnoAuIzNH3roHFBTuyHFFjXr3HFmBTeAEJms=
X-Gm-Gg: AZFdTZe35Iqsofdrl1lCCVwbjyIDZo0ltXvkl3stCpID7hpoJlPsJfKfzkmWgCATE0e
	Lnbd6azeXLQ66aNLPfzjJxB0nhGFiFtTqnVGipTHEIlEZstp62KrLK2ewNs+Ss39pQG5NGtaC5D
	0Iv9lX9DA9zeon1Zso6s8P/mcEVCaNRhjMPSd9i9ri4qQ74WTslAKJYwO5K/yRG9jWCMKFBXVc8
	Pe/i427hEF2UnOsKyg0kNSvullDk6joxJncPgBS8GMAbZmAUFphLlVQ1IZ9Tvv7VXn5DqFMTj7R
	H+w+PuYHf4j7YBE8JcQQLWsqCpnhLpdRsrWV5H6/j0pmmqaOnm0BmpIPUaZps9xd0JhXcJ9iJUh
	1ExKGIpXAKWur8eIdt++GqPaz2+V+xIuXzXNDcZmp3iBqQ/whvHQrB758prC07tI5WNeVNS9CoO
	d9Qd9YgJXgBdRqGTrDT4/d1A3JqM72/2rlNvnyuwrQjVryXhhpLMWHjiUXqJHUsnqEJZ1U2oSMj
	QyxD7yeMpHutCO0DHjHt13VYWj7frMJAKIvZbRnFZtLgepOSmCGmPk1Agq64nGY3M1xLxg52oc7
	XFeSgY33EauHPTQiLkxKfc829CAyqi1VMzpybFBFt3NYiFC4p04ggOh/mDMjJ4s=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id 6a1803df08f44-92134a5d8b5mr734918876d6.28.1796154744528;
        Tue, 01 Dec 2026 11:52:24 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796329sm328238766d6.2.2026.12.01.11.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:52:23 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jonathan Cameron <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
In-Reply-To: <4c44d7f40b820dd1cb78b77d46747d291a4fc5de.camel@linux.intel.com>
References: <179591783777.39.15448655394533903125@rizvi.nu> <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com> <179597320466.39.13133294134105261462@rizvi.nu> <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com> <179597990855.41.2142056846322501706@rizvi.nu> <62dfb2d336378b0df89799e6c944ba4728a2b37c.camel@linux.intel.com> <179606075544.1070896.11410129502695294348@rizvi.nu> <4c44d7f40b820dd1cb78b77d46747d291a4fc5de.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony 04F2:B872 secondary proximity sensor
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Tue, 01 Dec 2026 14:52:22 -0500
Message-ID: <179615474253.3247684.5807786149742177755@rizvi.nu>

On Mon, 2026-11-30 at 11:03 -0800, Srinivas Pandruvada wrote:
> Changed the order, please try.

Works here (HP 8EA2, Chicony 04F2:B872, 7.2.15). First read of
in_proximity0_raw takes 4.0 s, two concurrent reads 6 ms, a read after
autosuspend 4.0 s. No hung task, no runtime PM underflow.

But I owe you a correction: the order doesn't matter. I ran the
previous patch and this one back to back with the same debug prints
and they behave identically. The 9.5 s reads and the 0.5 Hz I reported
last time don't reproduce. The hub started logging "control queue
full" a few minutes after that run, so I suspect it was misbehaving
and sysfs was showing the cached value, but I can't prove that now.
Sorry for the noise.

While checking why the readback never changes, I dumped the feature
reports through hidraw. The interval isn't really huge. Report 17
doesn't match its descriptor. From offset 5, where both reports declare
Report Interval and then Minimum Report Interval as 32 bits each:

  report 1 (working prox), 128 bytes, as declared:
    64 00 00 00 64 00 00 00 a0 0f 32 00 c8 00 32 00 ...

  report 17 (this sensor), 119 bytes, 121 declared:
    d0 07 64 00 00 00 a0 0f 32 00 19 00 32 00 ...

Report 17 is 2 bytes short, and it only lines up with report 1 if
Report Interval is 16 bits on the wire: 2000, then Minimum Report
Interval 100, then 4000 and 50 as in report 1. So the driver reads
interval | (100 << 16), which is 6553600 ms or more whatever the
interval is. Writing sampling_frequency changes only the low 16 bits:

  10 Hz  -> 64 00 64 00
  1 Hz   -> e8 03 64 00
  0.5 Hz -> d0 07 64 00

(The 2000 above is left over from my earlier tests. I don't know what
the firmware starts with.)

So with the patch the SET of 2000 does reach the device, but the value
read back is always above the limit, and this sensor gets the write
and the 4 s wait on every power on. A descriptor fixup for 04F2:B872
would be the real fix for this device. I can test one or send one if
you want.

Tested-by: Shan Rizvi <shan@rizvi.nu>

Thanks,
Shan
