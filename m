Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979925;
	b=lGLO19D+1CKBUTnlL1MDd56+j/sLQhp0NS1/jH1/QQGVmfMuMH/85e1TOFsQrI1v8Cj/
	 CmqQ4ZzftokcVBRahLHp4+dor3gIrjeEL3Y8molfYq4sAM1ZbHxqepKMMxk/LOjtiGMA8
	 5NG2flkeD4eN0hyHi42xllRP36HA79S3ro89evfc3cneQXrOUY/W9nCmEeWjQ/pC91AEJ
	 29toGNR+jUTRLayCfv8A47ASirrDY5R10kW5pYxz6MK/+3BKgd548wSyMJELWoKq2TMbH
	 OoUlT5yaGfjueEexXsImtApeUod/k8ag6nYe/Pk+kreWNJ0pbDqsKZpI4C6CZWM3W4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=rv3h4QCAosG5H8aF6gAS4Xq888QIlXWH7GRFD+ZbzPk=;
	b=lQkxsB809JFuhcBJyPaJBVYa+6Rijx/vABZuq/RMaDMT0RBPD525lm+xRwcOzzsDahDC
	 UIJ+isGDrHFfOVMXHsoFxHc8huxGcWeMgdONwX6VdjzzOFw+udk5qxD99WU2BJ1IfcQ2N
	 dF5rwICOWBqWl+xvektmtFfLwegUY5Jz9UKHDPKQZ6dg9qWQBHrY6qL6N3DUxN8iNKW4L
	 OSXYC2gRrquoQZAvY/n2aTLK3oVSmUinLJ/hDWBQzgGmHJCMXxlneQyvLEZv5Q/+kDkzz
	 J+LB2JOzd5X9+m2jnpvHedKcBQl/h1wZ7+oVxS1dIfsF1SM8oK9M7SoVFQUy0oxXhmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M1caG6Jn;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A621606A323
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 19:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A621606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M1caG6Jn
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94965745d92so965221585a.2
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 11:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1795979924; x=1796584724; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rv3h4QCAosG5H8aF6gAS4Xq888QIlXWH7GRFD+ZbzPk=;
        b=M1caG6JnweAwCDJjmclRrsHi0kETzi0Jmz0VBhQxlRDz5oMcn5l1VPuurrc6YtUeUm
         Tcw7nVf2SHCX9RLVPAyEYATtcpcJPyAgMfvarL0ogszU3gtFLtSI9wguQRFYB6oPLF5D
         K9lDAYyh6Mdx7xBMVOAkChwONI8+Rvo85xC4YFTLih/FsAxtqJ99B55fVucdFjQ52Aas
         ckYemlftTqSrCyIJHz2Nkc+j6lluIQ4R92UOrqjEYwkFcrSPZ9OiZUGJvVnNz/7uS+2o
         EwIQ3Th45AkW463YMJuv8hFPGN+TAYDCbg/fEU5YZSJsvAuz6WRB4lOBVe72YJ1cFZp2
         34Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795979924; x=1796584724;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rv3h4QCAosG5H8aF6gAS4Xq888QIlXWH7GRFD+ZbzPk=;
        b=LH/y29rcEuGvy+Q8b9L3cQKNshIMUCWREWynQMcxnTvfRYqTIvkAzFTDYYe8weMYKK
         2fLCGer8FmK/IZgQ3zOqoAXYI0jjWwEPzK1FjHDVh+835UPiNt2sulfGYpflQNUCeg9K
         tAhqMY/nFqHl4o9Z6g19BoKifkoB9GYnqnWc6tcph/okPv3rGprobKlo3OWMiDAcaaoj
         fH/7A47DFpOhL2RCkQ6rjY9i8h/TaUpL5RDlJgJJR2urOm2SIpgW4yAc6KE5ULFfaiD1
         0VdnzGywWHw4z5ULI8i9ts5p9OJeHjMTQkMf2HNYxIQefjsqRhFC+mFoRTaN3YhnVNvj
         pcCQ==
X-Forwarded-Encrypted: i=1; AL+hErHQvP2V/E1djSpdIaNkbI7mdZRuUp9tbGbnMUPaGvUECQYNAeWxaMe5Pt0AEZG89Ta8HDJMUMy4qc+CWA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ueluZF7gutjTX2MJp9a9jpnvwjQ16jW+JCsn1a84EolICdZiR
	OSF+E7Iw6gSHGp501dPxyJQ768BRPuPJZJIynQ/XNKbf4iY7WT+QuiCtuMkQJjus22I=
X-Gm-Gg: AZFdTZdDAimnT+KZMIwkqQORHkKfhC6X2otvJJWzW4dkTrZOcUF2cuWNaMkiqP2y1vB
	B/K6+6nmAZPt4Mjvi+HEoY3Em3Rfe/ToJGnkLX6OdxEEOIR6OgpVTuTWAl5wMJTdjDnGmBOJt9m
	yPJoKB1+YjXZJm2LpSAXW+CValpqaZO/j1uzEH/J36jAqNrNUtb4BokMq04q3CxRmTaS+jwcRhp
	hzw/TuBvGQmoVvZZbCSkvoO+C4wpimtRtkM9rjoCdV/LCj+llfJIO8WzDPlkIm1zQZRhLu6yVY8
	+DSYsjzEDQElN96OcxXsR8sFtWKnPsZsccFJPK7wEmAsk22hXkKTSgG40DkqnUusCF7Ryh/hH4d
	jkvswv9GHE4zA3yTL6itZBp+ryG3EwS0qPOPAKgzbyNov4QFAqT1XCU45YYhiwC4h1aaR+7OU2i
	8jB926PzpKnosCwGEy0u2sh1QNLWQNZjJ55DodmD1UDF7RVRO7RJJ6uhIg+eye1vs/a8gvZB35b
	xYJ4Zp2Qlmn4SEMR7X2lYT3bzeOkFSbN8BpVb+ubdsWSTmp9EfSXNlJroGEXk7G7nKpf/tFVZBl
	FiG5SKoAbV1GVEPZNxJn7qtjVSn4NxSBXwc1DMbketSFcPjYFGQE4EMAYUsk7LsHaDUD0T4syww
	VfnoQiKs=
X-Received: by 2002:a05:620a:72c6:20b0:949:bbc8:4965 with SMTP id af79cd13be357-949bbc851b7mr3888737085a.60.1795979924236;
        Sun, 29 Nov 2026 11:18:44 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34d427sm2327235785a.9.2026.11.29.11.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:18:43 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jonathan Cameron <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
In-Reply-To: <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com>
References: <179591783777.39.15448655394533903125@rizvi.nu> <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com> <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony 04F2:B872 secondary proximity sensor
Date: Sun, 29 Nov 2026 14:18:28 -0500
Message-ID: <179597990855.41.2142056846322501706@rizvi.nu>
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

On Sun, 2026-11-29 at 09:54 -0800, Srinivas Pandruvada wrote:
> This may be better. Try the attached:

That works very cleanly on the HP 8EA2 laptop!

With invalid_sensor.diff applied to hid-sensor-iio-common:
- HID-SENSOR-200011.6.auto (0.000100 Hz) is cleanly rejected at probe
  time before any iio:device is registered:

    hid-sensor-hub 0003:04F2:B872.0001: Invalid sampling interval, will cause task hangs
    hid_sensor_prox HID-SENSOR-200011.6.auto: failed to setup common attributes
    hid_sensor_prox HID-SENSOR-200011.6.auto: probe with driver hid_sensor_prox failed with error -22

- The four real sensors (HID-SENSOR-200011.3.auto 10 Hz prox,
  HID-SENSOR-200041.4.auto ALS, HID-SENSOR-200073.9.auto accel_3d,
  HID-SENSOR-200076.10.auto gyro_3d) all probe and read normally, with
  no runtime PM underflows and clean module unload/reload.

Tested-by: Shan Rizvi <shan@rizvi.nu>

Three minor review notes for the formal patch:
1. value is s32 (hid-sensor-attributes.c:516), so casting
   (u64)value * 2 >= max_sleep_ms avoids signed 32-bit overflow for
   descriptors with large 32-bit Report Intervals (REPORT_ID 17 here
   declares max=2147483647).
2. Applying the same upper-bound check in
   hid_sensor_write_samp_freq_value() (and checking poll_value > 0 in
   hid-sensor-trigger.c:_hid_sensor_power_state()) would also prevent
   userspace from configuring a hang-inducing sampling frequency after
   probe or passing a negative error to msleep_interruptible().
3. Minor whitespace nit: "value =\thid_sensor_read_poll_value(st);" has
   a tab after '='.

Thanks again for the fast turnaround!

Shan Rizvi
