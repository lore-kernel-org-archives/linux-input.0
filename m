Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259969;
	b=fHYzP6jTVfpR5g5gqSpKZGyqgQp9pM0BX8Gf1qHygzZ7gTSDNYcShV3AT5uyWGziopyh
	 n8BT/7VgUmXbZYz5e1n01ama8KUIEoUkp54iWnb08P/OUlxC68Uf5G53Xr1BWUihhJcmY
	 VKglsqHf9vVa6zGHm5fT2GkX5p2kX7Mpeaj4/CjE5dL0laQLzyajkwTlNbChFQK0SCg4T
	 jMMQVAwZ/PLZaL+4gXN+VjQ5ZK8lq+O7PkJaeIedKxw1Yyx+mAcDxqUsvNmGksj04Ux93
	 rg6hbMHNrz+BoDproqQAX/bSL/vqMN3Yp9kNTAboso/4m4k+01V4zcGfp2pyO9Mr4nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=McDjXkENal619NP1KWqab2wot+jY2zKLZNFpJm2zLsE=;
	b=bAmXVDh1GOBuo3sv22NDFS5K0H4p5bZ/X4dlOrxidwQozEfPXh3Cd44hj9yHhN395d3O
	 WObGLK7rlhWlPmjv3Syg/+bGCSBT8QTqcn+sF5WdrNvYBDyyqWXqm5z0scJBw6Z3iBB1V
	 H7ZvR+UG59yKn49DyGe2RL6MJxFVNJCM9OFRa0VZPVTE5eEEMI2DGtx/VIVsOF3b4qIuX
	 07U6VCFJsDAIzFfYV7mMWE0HzoOPc5IHmsxLdSzAz+9sv4KP1hI/i5yychnnInMjbvcU+
	 LdlBR0lOzWTKaJCfZmpMN10gm2Cxe+ZiG0tCRTjNQ6ZzSdN59fxq6ZP5sXBV/tGTvsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTMQ++cW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E91606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 14:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTMQ++cW
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1571257a12.1
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 06:52:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259968; cv=none;
        d=google.com; s=arc-20260327;
        b=ipEfHbCBb4IcJw0bexgil6+USfUCMNBQeit+MD6bhVs+XkOOfSr/XRdHT9Su9AUwU8
         Bbn7mbppFCgk1CYWOgmudwQK/jwUwCn0lnDFAYRsMOxUMP7feigP5EXqgQSUTctXQH2O
         PgPUxIXAU1xklTeVeESwClfZATFFaJeJcoQQny4KqdtiuJQnPYVjJ6Rc8wo0cu3d1Qnc
         Q2iwTVGxLa4TzA5HNzdcNLu80bVJ+VuCSXJ6Miy0JxDfpRj6iedgBQFXLsjk5Wlh102/
         2CmkZe7Ob+ZXoifbbgkGOjl0EIRw+/r71hEwnneBi40MofM2QI51kgmAQ9bWQ3NyVSxK
         jayg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=McDjXkENal619NP1KWqab2wot+jY2zKLZNFpJm2zLsE=;
        fh=0jP522J5T84ybiorKP5hU6d3tohfhvxREapdagDWBfA=;
        b=fUfTw5xlMvUZ3OzSHoRIUyIyQxSK+d6g9ehtfq8zER1ID0kjuhzb3cqJRDWqGcZUYl
         gNPGwbjeNZWobS604xUqT5amDoJlUXzPYnVC0tHBX+XN8EHkIRWO0Ow+VAam4C5TlAgS
         irEZ1TjDZebEkyyioAYGtL3z/az+A5akXgq9btHb/ShvTeTKQ+nQnmvmJy5nwZKDZ3pK
         CYwpz11rjXeKuOyHJAV5l/E2rkbMaZQI3NtuYdgBb2ywkyf1pkHwvgICZrdzPZsEoIAw
         h08MI1p9WYYoP7g6Y/4BigYY/w9DDA0KNbIPcD57RLqIRI8Cp46mX9Tuo7mhq+meDQji
         fVLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259968; x=1797864768; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=McDjXkENal619NP1KWqab2wot+jY2zKLZNFpJm2zLsE=;
        b=GTMQ++cWV89LBldMdoW9MkAHmvrDUUEiGCSu9+/yxHPnJX3Ym0HI9Ec3IVn6fg0phX
         zeIX2Qv6T9PNz4gWQVZUNndawP07AvJp55I+BrR7ic0Zbag6T7T23XGrAbbRM033DsHF
         scdnkS8Uc2vh8IgaRCUE9ifF34QNwDVSYSmW+U2gvdZBcbo11adTF+j7x/lwDorz6J3u
         OOL3BDmGu1UJzpgEU7aWtimcAYPsIKHo+Ow3lUBgRu2MITRBiwoqMgzn3h4xYRcpmmly
         biijuo4mXcFm2bKwGIi8CWOghbq8LF8gN5oVQYzdfWUVX0yPtT5NWEv17m6AoE30Oxrk
         P09A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259968; x=1797864768;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=McDjXkENal619NP1KWqab2wot+jY2zKLZNFpJm2zLsE=;
        b=L6eu11h4vQUSHtiEbEhoTxL/L9vtzDSvS+eT6/STb6L8t5T0GeXnZ116S1F+97/I6g
         YQSQWokFGaOfu8PXX5pn4avi1NRawJd86H1QNHdEWCVodSe1AjYYVg/c+EUyPn4lznm3
         5t2aMTMFxgVR1tClb7KAcbIgJBtc3oG8YnG3Aqp8yVuDX6/NqZ7FmUV+7KO2TIDEtBBA
         WdYCSoi3YqV++5kMJAm5L+yNiKuXTB0OcguathuO3oF7CnAnMuyWvg+fWuavCVIzgKtw
         engKobTVRks8MQ7aLOb7sQ3Ntjm7fW3xc6W2iZXUVB1+aSNzqvW37ILPv4MHb2vE8MiD
         xdbA==
X-Gm-Message-State: APuU4Z8rQf5EtUIpXa7neWpocTN5hzrJpq7KD9bg2d0Yf0qGKzyW2B8/
	O16rQFbDONsGNxPXY5mWvNZJdxwaL/vIGeBrXjuevcDd5E7N9KG5myPg4Pc7/6xf54xcaS/Wj0t
	e3tE5ajTuAzCURB2cnE5FgQD4WVSW/TDdBjFG
X-Gm-Gg: AZFdTZel1NFlUuBeuXFkVFmspdDTs0KbS08oFBKwUohfLJvmMa7RKW5/78nyhtHiv5E
	eH1NX34p67cCDGMzR2xRZq1SO7wn3pWJs+IWdLosA7u6rRuVUh0yn7XJD3yiF5WFMZu2AhhBwMM
	qzN75ELLVK8QBZiwFWl/DHFFA3tWkt5roXSg73eTbSRillUQI7HVKocBn1VJNl2z9M+9OMTcJWa
	9EmcnOU1Q2b6dc+BkCrYQdiV1OzsBZEFvK0U0lbGvU7XRZXWBY4GxC2pFXhVn+iKmESKYJxPwHu
	qJivBzjn03z5mENHKtY0pfFGIJxe4y45KKNIi+tZC+GITL0iKoZmj6VH2q7z7iskoS92nl85g34
	FkjwKFEoYRYGS85A5QHmE7NeQMjuhhXhSN3Hk2g==
X-Received: by 2002:a05:6a20:a122:b0:3e2:7c10:d482 with SMTP id
 adf61e73a8af0-42340c2a498mr5921521637.16.1797259967995; Mon, 14 Dec 2026
 06:52:47 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 06:52:47 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 06:50:49 -0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jerry Jerry <zrjerry666@gmail.com>
Date: Mon, 14 Dec 2026 06:52:47 -0800
X-Gm-Features: Aa3M54qYkkUndAXQB87Wq6tjAtUQLRNkuIQJLqQVsyWIp3f40xwKWCjx30kY9LQ
Message-ID: <CAGYnwity+FZcFROnB4+sqx4SCT1ULSpgNfpqNY0xdPJWebCKmw@mail.gmail.com>
Subject: [BUG] HID: Synaptics 06CB:CEF5 reports only mouse motion after lid reopen
To: linux-input@vger.kernel.org
Cc: jikos@kernel.org, bentiss@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

After reopening the lid on my Lenovo XiaoXinPro 14 IRH8 (83AL), the
pointer felt much faster. Two-finger scrolling and two-finger taps
stopped working. The touchpad's own Mouse node still reported motion,
but its Touchpad node produced no multitouch coordinates.

I saw this once on Ubuntu 24.04.3 LTS, x86_64, 6.14.0-37-generic,
with GNOME 46 on Wayland and libinput 1.25.0. The device is Synaptics
06CB:CEF5 (i2c-SYNACEF5:00), using i2c_hid_acpi and hid-multitouch.

There were two lid close/open cycles and a switch to battery power.
logind was configured to ignore lid closure. I found no system suspend,
resume or touchpad re-enumeration in the kernel log during that window.
I haven't isolated the trigger or reproduced this on a mainline kernel.

I sampled both evdev nodes of this device, excluding the external mouse.
These are per-axis event counts from separate periods of active use.

                          REL_X/Y    ABS_MT_POSITION_X/Y    Peak contacts
  During failure (32 s)      1547                      0                0
  After rebind   (40 s)         0                   3170                2

After the symptoms began, a diagnostic HIDIOCGFEATURE read of Input
Mode (report ID 4) failed. The kernel logged this message:

  i2c_hid_acpi i2c-SYNACEF5:00: failed to get a report from device: -121

I did not obtain the mode value or capture a device reset. Unbinding
and rebinding just i2c-SYNACEF5:00 to i2c_hid_acpi restored multitouch
and both gestures without rebooting.

Is this a known issue with this device? If it recurs, what trace would
best distinguish a change in the device's reporting mode from a loss
of multitouch reports in the kernel?

The incident timeline and evdev sampler are available here (in Chinese):
https://github.com/JerryBlackoo/linux-touchpad-recovery

Thanks,
Jerry
