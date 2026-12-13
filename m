Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175184;
	b=AyhK+mS6Z6nbiAm1bclIGyaL62Gh1lfEhOYB6Ah6KtWNjjJeq4Ybf5X4d2AgaPa/IZz8
	 hJ0hZk4G2P1XUQ33L7rqboxlZL55xTjywqQotEYpAPAopViS9cMpqh7BZcTEMudAXhEtB
	 +Lbe0JkPy+Gl7tWuuwWdftK7qSFsZcZQ6hfjU+4Jlophg66z9DgDiIhimMx+6OFa/R+dR
	 qL2uM5ODUmYO3F2AWuxER1YqNfHrVq/K9u4RUhPtJfgdpjKzTdzJa2qv9mU2Sk+Oqe6T4
	 zzQQuxcum7O5Mnbkzz5G7OPDYC8Jj20iGfGoE1uUoo0t3ydRe1iH6zLqRn/N6mDgo+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=I2vsGA8EzjxunephwgLE/6JtUA3jriU8jL0r2I0fouM=;
	b=Jp/2yxgSQG+RFo+35RKIHlICducfP/P9tltPb3luMgCTaWm24qwW0AZybIh3GQVlA/ly
	 7HPnVa29icR41sYDxi0z0l+X9s/24ku59zrY8Al7BVrMe+iG9TZavtcE27gLMEHFIGSvl
	 p3xEYhIhHCYzWokZrMTvkxS0ntKMseLnXlHSbhuAkMr6DbM1Tjm1OgvVrlVDbjA4KeCn9
	 v15DNTOznhPy2seT1ZBZFA9F6VrrB+S1uPgNnRC+KvvY9lS9oD669Pgpi5+dfTU+krnzC
	 pP/kQKpxMp/Q0N0PiXzaDblzGaHzoguKiX9045IAX4nBJ3z9niZZ16jJrD/OEeZZVwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQ3lELLz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480BE606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 15:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQ3lELLz
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so423192266b.1
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 07:19:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175183; cv=none;
        d=google.com; s=arc-20260327;
        b=ljL8vSzipgX6uXB49ad0VT6RsmNkx0IT21+WpzH6H0rogvLG2M5DtrYtIAqI7F0U3+
         DzGU15oP8AjWM0yML7YqQS04vP+tbkTJp4ENcHfy6Lo33vJs+VEX8Hnl9viA1n81x3qX
         o9Xkj84a7ldt9YAqqu2c1kAdl31yQ+tRZKOZ0MOFMSZJxm7Mb4n693BiacJqHl9aPcXg
         ZI6QhMvymS4Qd1Su32BMFACExj3t+MbKCRhsL1n3wZH9erH2+BGCvXRtqx5JM4rohUgA
         vdWkIzGQTPcC+wYmD1J7xqlbmXwC9uSW1k6yNBGvyW2zN5o1qpjoJjGhuq+NctUMCFkv
         fFEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=I2vsGA8EzjxunephwgLE/6JtUA3jriU8jL0r2I0fouM=;
        fh=X6y7IxXp7mtH+ztq7NqPF2P0EsEjGXEuZSSplO2QzBo=;
        b=pKTI97ZzALMb5V7QatGz2x6RLMV86k8e6lU6JFyqBGX00XOHOcWgSMqTKA1M/amCFC
         W2G3CeyJMB5A/KX1Xd7Bfd70olhSOLh0Y7lprISK4yhBJT6KGgHqYf+9hC1EQTQzkX9y
         f1T5Ew4ohNX2J0KgJhETmEBmAxwC1vggDVwZvaG2JMh/s5/gKczLnRvJRqmLlzzM+2qo
         uTzmzImwa0iQPf+NYpYh/uI2KeA2xJAlyQdV2hpMQ2kWKWX54b+T2QPJ4votrvmFfw+Y
         D2ae6fHZIQKRY8KKzYai7GPnDymBetQo3PIY5Lfh/tp9hhN+N6cDZrSAMNU4YX5QnZ8H
         JDyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175183; x=1797779983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I2vsGA8EzjxunephwgLE/6JtUA3jriU8jL0r2I0fouM=;
        b=XQ3lELLzo7X4QyNBoMf+s7fXe8LFPedEJE/Q8LeCwkBPa7/Mv6LEtwC4bW7WVPk72Y
         M2ad1kiDdMGGl4TAbBuwX75dpUJ3pqe4pNyaYWu3ZS9uFFPrPiJJ3sznt/20fpCUprj9
         K+kyVTgW/njSX26TXkWjTj37Ujv651t33oUGoHLULbwHaC7L/oyatCRj6pGn06YH4bmD
         k0/3seBFfRMj4dZZHMdeunODyukgtk/TpYcsSgnPtT1RjWWoZF0Xa2LpVituB3UFMUTc
         lD/pFdknB1FWW3T4bj+/N/MYY6xwVHQtjpByR5nxdoVb+/vb5KqndOg34x8khuc24ydr
         lbcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175183; x=1797779983;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I2vsGA8EzjxunephwgLE/6JtUA3jriU8jL0r2I0fouM=;
        b=ElUbYnDsbB8Iuti2NCS9e1pQII1PBzQXxZ9Qophy6jLMzxuQRm8FO+003tb1G8giVP
         9/bAXqS1Z5yoOncVXjG1fN4svldUukb4x2aQlz7QdQXLh2TplQIBMT0gq6HItpvu0rt1
         /UDJHIoZpm+gTLZSbv2imkf5E1EpQVEHwjKnvcnZ4Hj0Q4OiaqHP74qKdI2+axR75Wm2
         sPx6vozx2zg3ZknYoaXxZyqmkybC/DBTLBeei7SG4LrN0uIRusVLvtz7+F5fZMHzSRX/
         Z3J1uwe0xCGXM3GUN+RgJS6NvxywNifJegE0scmRfSPM06Lc1xsnNu+MU4MPCKd2pjy/
         orMQ==
X-Forwarded-Encrypted: i=1; AL+hErHOhbwodFD/9JRzoPnSWiqQbDDaTdGtUmhxphptlbgdCBR+HKDkgozX6VKQZFprQuVLd/k67PUL7afymA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGDkJnts3xVp43lcdRxAyYR+PKd5FUyk51uD3nnAHejxmYn7yKV
	kusLQ3HVzwZRCoeUMxArdNTMeIxukLdx6hgpOewXdWlitC7Vsg9DE7I8PZ7Xuc5q6S34VGecaaV
	u6UA0WVUy7zFHoNfLsk6y4K2t4eyjPxp6dHt1
X-Gm-Gg: AZFdTZfNX+eL8KIfnxl2/fdscg2PzR/R3mEInx+wKb2qMH2x+Fe7Grm0KHNZGCbuIBo
	RNwp3IyqxfZrDDUJF3ID+OnaIDwLuIQ5zMzGGiBBkVsMe38HRZVEBVcRBepfiSIhraeELqeGQQs
	t6MbMRV/Eh8WAwvZhpvMTwKPgrBHteOdWZTpddj2XIemceVaMcFxcBPLbXJcs/DCrULFUTsKbbE
	pXN54npyMG9FbxAoqbKSX/asCySs3sIAGxaUw0mYsDwdmeStDCCRr/Ux6NyLwF6K2iKgH1m2nAY
	nidaVaxzS7FMUFibJo5WiysO3XZ22uVRXp5Hb2dmbp8NRUN8MlwkomsjRj8/5bTG6/3I+AVS5Di
	qYpeYPzG6tRTk4V/c6t96Ca6AStVt2EUz
X-Received: by 2002:a17:907:7290:b0:c55:8652:d131 with SMTP id
 a640c23a62f3a-c55edd74bcamr235820366b.10.1797175182606; Sun, 13 Dec 2026
 07:19:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 07:19:41 -0800
From: lxldev.contact@gmail.com
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 07:19:41 -0800
X-Gm-Features: Aa3M54r6quXMtHYe-kMtPjfjlLR62M6mI6sHze3_UmbBnqaGLAo8fYQnrYErLAY
Message-ID: <CAN0v7Ap1dxQjPTYMUf=kUWXuGUV9+kDcsMsug4xOROe5C1wKXQ@mail.gmail.com>
Subject: [REPORT] Shinetech ASUS HPD 3277:0059 also affected on Zenbook S14
 UX5406AA (PATCH v2 0/4)
To: ardox@axos-project.com
Cc: jikos@kernel.org, bentiss@kernel.org, jic23@kernel.org, 
	srinivas.pandruvada@linux.intel.com, linux-input@vger.kernel.org, 
	linux-iio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Adrian and maintainers,

I found the December 10 v2 series "HID/IIO: Support Shinetech ASUS HPD
sensor and harden hid-sensor-prox" and would like to report another
ASUS model with the same USB device ID and similar symptoms.

Series reference:
https://lore-kernel.gnuweeb.org/all/20261210184910.14167-3-ardox%40axos-project.com/T/

System:
  ASUS Zenbook S14 UX5406AA (Intel Core Ultra 9 386H)
  BIOS UX5406AA.310
  Arch Linux, kernel 7.3.8-arch1-1
  iio-sensor-proxy 3.9-1

lsusb:
  ID 3277:0059 Shinetech ASUS FHD webcam

The proximity IIO device is associated with USB interface 3-5:1.4, HID
device 0003:3277:0059.0004 and HID-SENSOR-200011.2.auto. Its name is
"prox".

Observed sysfs values:
  in_proximity0_raw: 1
  in_proximity0_scale: 1.000000000
  in_proximity1_raw: 50
  in_proximity1_scale: 0.001000000
  Both proximity channels report sampling_frequency 10.000000.

During an informal test involving changes in position relative to the
laptop, the two proximity values remained unchanged.
in_attention_input changed from 0 to 255. I have not established the
meaning of these values or measured the firmware's presence threshold.

udev sets IIO_SENSOR_PROXY_TYPE=iio-poll-proximity. iio-sensor-proxy logs:
  Found proximity sensor but no PROXIMITY_NEAR_LEVEL udev property

monitor-sensor reports no proximity sensor. The separate ambient light
sensor is working through Intel ISH, not the USB webcam.

These observations appear relevant to your patch series, although I
have not applied or tested it. I am reporting the additional affected
model, not providing a Tested-by or asserting that the series fixes
the symptoms on this hardware.

If additional HID descriptors or raw sensor diagnostics would help,
please let me know.

This report was prepared with AI assistance; the logs and observations
are from my actual hardware.

Best regards,
Eser Kubali
