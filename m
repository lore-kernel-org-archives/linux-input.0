Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175183;
	b=Epa4RbsaouNe4ulXAKyrUzgZhMaN2MqSHCUO9IYU1v2e5BnJUzH23NVVmmC04kk2Igis
	 s+sUe7aGTA4hHeJZW69GjSz6lX85iIsEcO34c+/AZUsRtJpdd7gpW8lb7mxUu97ehqssp
	 andEX2qrZYvyyTS6OZuUK27vtr6Nnvh6nfb08Ngob2ajBfCqzIIF71pSpiwh3sDFH4wC9
	 3BCTayUjQ+zWHh/F3yaGUGhpr1o+pQFEkCg25avutDmVVX4kvXW7t3BPmt+dm6NkRUC78
	 7YtAwYxInp7031e4p/CS4yfNwIuuPYonVo0QhV7JsSyWPaQFq1LZZElS1YqpxlqDd8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=qg0EzWHLMUovrCjHKrFarrofrJBeoW1J/6jq3yFoAwc=;
	b=ZTaayeJIbPhXeLS0eK65Qe5ttvzZFJXOGviv/AHlGL4sCFMBKnVtlZ2D3vTbpIp0jM2b
	 82WsRV0sYF7hXzbLsR5ZIQ+3Y11b3i0cTdJp2umSFLY6i/g4tANYiSZ39pP6grxC4tWcx
	 /HgZIoqoR9AjR8PPkW5X4UNsAS54LjRC+BZsQfvPwgDkjQ+SCS+8ECKfF1A0u3Z9NaWEr
	 vEGddzaeNqjSolsXfR+vYI8BdxlaMxvdToFtsrt40B/FoQyrA76Kz+dhSG1A5ijd4zhpv
	 Kp6MU51TJBqUeN+yoUUmioKzPTc40UYaMuCX/e+6lwoy0Cwy1TR2C6GL+XW5wjoWGTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpM84AGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2936606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 15:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2936606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpM84AGy
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55ceef2408so351885866b.3
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 07:19:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175181; cv=none;
        d=google.com; s=arc-20260327;
        b=cSxq0Ep3KRZ05pOe2cpTo0WKDLzlZdfYNUjKHwG2w2NW/wc9hqPJzBT+XSJf5i2dBM
         LIBAvOBmedQNNrZtZAgdDwcIiKsrM02EFai1Z/+6/d5zKWZxj+tkxcTC67qNhKblNX0N
         bde1lKUSjAoRdHwoq168fdmkalHq4paqtkoDLP570UrbQy7UPEjoF0dGnMTK2hFbUfVq
         S6TixZXcLifrdsbuLYo9gm9RtYSFzoMWnUcCP+H+u42TjatzcXisKWIIRjYZzXDWA0F5
         I+mE5U7D0BEL6Y/39VQz1OoUCqQAS52txNCWPIhm62lJjYdzyEf1W0ilbevPIdq2BLhH
         7sFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=qg0EzWHLMUovrCjHKrFarrofrJBeoW1J/6jq3yFoAwc=;
        fh=6SojDNOdUsx8BldkslaKZXO6doGA9uxt0tQnHsnNuOY=;
        b=NMV7vtUyGvO2zV3KxJMAgp2ZncAjm7v6cbDiH/awBbYfwZwMGVitptnSUWf2b00X5N
         jJ/E8fqul8OCvk22rQjHaUCPFQKSaRRwD9rnk12EQ1k78D7fFLhu+DAPA9vENyCQszBO
         Wb4qxbHS80BjsAIAO9tAR4JKwM4LXghJmKAq1RW0eQmrb3jZ8sWGiZoikmqr2jxzjZ7c
         +A+U5pNy5DNz5p/ctiGvy+lJGpbfgt+qYLm1ihu9Xxr1kD2Zm1trBz6za+tqmjgvIbZe
         nj8sVxtq2YIhNafUpV9DK1qD3tTRCEqh+OTSpvgG9hUor9eWH0n2ZCgHMg8AZ6yVYCvF
         K73Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175181; x=1797779981; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qg0EzWHLMUovrCjHKrFarrofrJBeoW1J/6jq3yFoAwc=;
        b=zpM84AGyedTGnzWDnVBq4TUqFps+lZVtuNd+TtIdFuBFu+bD4u5zU4TDQHp/iJW4Iv
         k9BlVGcU+3jcIgnHY45F7qBuLkzalpaa3a71DynA1TzPLOLHyLdCoX2xE8P4aj2lBwO6
         HD7Is+sJMKTfRD9B+YwDgFYEMXfq+xeYz4MfVyuAi6jG50vlknYDL0apqEwnnY0gsKz4
         yQtSF6830hqUxStjAuK2BzUaoe1E8E7ocOxDoBUp0t0js01XMQw8433lC/EZ3OPKQdsQ
         3wV9vIERg4H1h859AAwiwl66uiETQVibJbaiXqQWGbhubOSQEuEUU/2NSM9VsvljTn/1
         LV7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175181; x=1797779981;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qg0EzWHLMUovrCjHKrFarrofrJBeoW1J/6jq3yFoAwc=;
        b=n+RohJrWYGodaq9g0E9HdwBZzJzN0Gw4kbxxSj9DXT+5/oIFXegJi0vjrbx+43P9g7
         hNTHH8qNzNmQ5IB/pQz/gwnXTcbo7LSDdTxHT0pg4ZOpESySLsrKt1KtAN4mHmj9I1C3
         6ArlUPv/8TSatzH/2LY8hlQ2yskKtu1IE9RLCpovTuMIWl7tEl2DhJq4plwTF1FA543M
         zJsbsRf/FIQ4d2O1AiF+bIM3ytuYxv1MrKgIJhg7mzATIYboWPSZfHuqqvOcPlKsHUuE
         wqvvsO1uw2uvtYhhyCHA9VWagHsBsDulwP6JGTSfhNTVjQcMwSShZHUAcRAqgqz41Qkc
         3P7g==
X-Gm-Message-State: APuU4Z/47kMqO0KBL/45e1tgTg/aDUvqVKwp1CJk8bnJYNfCqYONpD4w
	jvVhp4iqEhIRhS/hOqlGtKNpX3aWRLr0mnFNX2n9ZfxhdiYd1orXQAbfvbpPIdeCh3frdsWF/4G
	ejKuOT0h6eUaGqdByNOiaD5957mvkGDx9+YCV
X-Gm-Gg: AZFdTZezJtDb2MgSZ3UqzkxQGQEKOAVixr51x6VvxjWGSv3dljVpyqd30k2gx9h+gGd
	niw+fxKuo5sUq+iGFmcj0/ekJKHAXRnACFH+aEt1ienEob2DehOMXRLf4+qTR7aBHaQVujEOIl6
	8He1ACgN7o3HnvE50Z+aHpQWoDuz718uhQ48X5wY9KpLEKF/IxF8f0CU23knIxhmKczClnWHy+B
	1T9CDbR38W2gNLeFr8E1pAYqswHLSrTMOrwPn7cI4qbluhxHGvJCbb0sxfjjZ3s7WO36PuIL/Mv
	fAdnFmJKnKdLp1leizfQc1iZzv/18Ubjm4x45UVcmIrTVzgxS9UGbx0paAfSdCLcrAPiBzi8Tut
	8kvSKKDqYOqit6lKWFznXUkqkKsPN5m3+Xw==
X-Received: by 2002:a17:907:86a0:b0:c55:9ab9:970a with SMTP id
 a640c23a62f3a-c55f3a7bde1mr206238566b.16.1797175180873; Sun, 13 Dec 2026
 07:19:40 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 15:19:40 +0000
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
Date: Sun, 13 Dec 2026 15:19:40 +0000
X-Gm-Features: Aa3M54oF0tOlP49n3srvUczoD7-BV5fN5hieG_Qw7ftREV54lMSAIV5QjngTVPU
Message-ID: <CAN0v7AoS4d_QmKNBzf9zn3z+2ZSw595mN_5=wPgHYiqmFppoTg@mail.gmail.com>
Subject: [BUG] HID: multitouch: ASUS Zenbook S14 I2C 2808:0250 feature report
 ID mismatch
To: jikos@kernel.org, bentiss@kernel.org
Cc: linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I would like to report a boot-time hid-multitouch feature report
mismatch on an ASUS Zenbook S14 UX5406AA.

System: Intel Panther Lake (Core Ultra 9 386H), BIOS UX5406AA.310,
Arch Linux, kernel 7.3.8-arch1-1.

Device:
  DRIVER=hid-multitouch
  HID_ID=0018:00002808:00000250
  HID_NAME=ASCF1206:00 2808:0250
  HID_PHYS=i2c-ASCF1206:00
  MODALIAS=hid:b0018g0004v00002808p00000250

Kernel log:
  hid-multitouch 0018:2808:0250.0006: Returned feature report did not
match the request
  input: ASCF1206:00 2808:0250 Touchpad
  hid-multitouch 0018:2808:0250.0006: input,hidraw3: I2C HID v1.00
Mouse [ASCF1206:00 2808:0250] on i2c-ASCF1206:00

The current device quirks value exposed by sysfs is 334864 (0x51c10).

libinput identifies the touchpad as a 125x76 mm pointer/gesture
device. In a local libinput debug-events test, pointer motion,
two-finger scrolling, pinch and swipe gestures produced events
normally. I have not established a functional regression or verified
four-finger gestures and physical clicking in that capture.

The current hid-multitouch source has an explicit
MT_QUIRK_IGNORE_FEATURE_ID_MISMATCH exception for the ASUS ROG Z13
Folio, and a similar exception was recently proposed for the Hotlotus
touchscreen. Could this device have a similar firmware behavior? I
have not captured the actual requested and returned report IDs, so I
cannot yet establish that the same workaround is appropriate.

I have not changed the quirks or disabled the report validation, and I
have not tested a patched or unmodified upstream mainline kernel.

Please let me know which report descriptor or trace would be useful
for investigating this device.

This report was prepared with AI assistance; the logs and observations
are from my actual hardware.

Best regards,
Eser Kubali
