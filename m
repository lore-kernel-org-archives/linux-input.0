Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426187;
	b=xyVJGrzp+HgPga9ozhlQS+Aid+0sdZL21IjnlOnu67zjBnW+5ECxEcNboa0rN7/9CvGQ
	 mDUuJo68h0Zss4YuUXWeTYHETS1ruDBqS4dL8lm+yi+sjTvAIf1b/7ExOPd9WYire3rmw
	 Q3H7CRr27EIay/XxsF8Vv5GbuZ9ahbgk51HJIVjs/44Wv5ubSIDO28Zst1WGteREju/Cj
	 6YqhSc5ZI1Tzz8Pq0EhIOWg7Kffmi9tQFZwzTr4yBEucOC9DPkzbjQmEw0/53lHvs6ONC
	 dSQVLnYDCvyf3bSxVFCxJagv9t+e4b2LJEJjK7UJ9vFCbmbuuFRM6tjeMRKdcN2WD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UlBBbDteGskB8VPcza3jxR0D/8gEABvcwG9XWFAwSyA=;
	b=OAW+xd1+NmucGm1IJsaYmOB2uYVIEx9qoidbd2yBBoA7xyjsNz2DfLbt1Yg00b7/jkhE
	 shUtkJyP7RcZ70U7bWFTFAgkBRTh3Dx+odQeSKEjLWkXNS4IuDvKow1Ns6hS61xtslWlY
	 BW9UJCeAs57EFgnl7otwaCB21et06dDUoM8x4OwD7PMR5WRw1ZeQfS9q1bmr4ncxYQ7YS
	 6GtEx6Jah1+TAv6POsd9t15JGooES9pFVycugjDWEGo1Cm0KxjaHuvw8yF5K/7RZdDX4U
	 Yottb6vAwEClOKkADKB/SkKhMI9+oFRIzjEIuY3m2ZTm6ho5oUUMOSJbWMZ8bAWcjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=beyondclick.com.br;
	spf=none smtp.mailfrom=beyondclick.com.br;
	dkim=pass header.d=beyondclick-com-br.20260707.gappssmtp.com header.i=@beyondclick-com-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WnSXHfWj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304B4606A682
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 02:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304B4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=beyondclick.com.br
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=beyondclick.com.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beyondclick-com-br.20260707.gappssmtp.com header.i=@beyondclick-com-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WnSXHfWj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so7598141eec.0
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 18:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beyondclick-com-br.20260707.gappssmtp.com; s=20260707; t=1798426185; x=1799030985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlBBbDteGskB8VPcza3jxR0D/8gEABvcwG9XWFAwSyA=;
        b=WnSXHfWjXcyBs3bwCBd4YgR3dlJ7frVngTYtdJUL2I+0hQroSGuG/H9xkykAgYv/wk
         SRfG1d4znDMlbCNYeaSGVv2oaZLp/vwe+R2bLjOE/5+DK5aUF7GVw2oFNE8owOyyw9KV
         ScFAcSP8kjVdoFTNokATvjtSM5dXqB5AQaiCSJnHCwIWc3cDhmrjbrsJU0eFC7CqkYwp
         CNhfV2nq6GfoZ8NBWXiWC16n5t1eF/zCYaJwoDT1v/Ku0w2UVjLQ7A9+uAG0bf5G+QwD
         Y8ldTIwq4Nyyg/kJvh1uov1pm5x+uqm6ZglywteUOmBGSUiUaSbBRJdjP6EfgkdbMb9i
         kl1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426185; x=1799030985;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UlBBbDteGskB8VPcza3jxR0D/8gEABvcwG9XWFAwSyA=;
        b=ZtHnRkWV6jIGouzWV5SbS3CuzaERR3Y64LSzjIiKHv4TbhilP/5qrp5aww9fn23fjX
         OaU0C9OMecQqCAW1gFuenZz8VEaR6Sb4JN/xqIHWL9TuAmYtqI9IzNSmcgsBmNvR9Ahk
         +VG194pfdogr4WmizmvAYPGpk1pPualG9JuzVoTLFU+ExZYD65sC41AEBVq0MX2zVdix
         qifyvxjCe3AxpQIRUJLQ4A7WM/IvPQ86KSc16QxhWCc6Cawe9mlv6cGzrm/V+WhmRROG
         Fd+9HrEs1J+gcFoIalf5UZHTattZou+szVWr4dA2wy0OktsPYp1ZZxhquebxImAQdi3o
         95/A==
X-Gm-Message-State: AB4q+uE70JaDpO6w6FOncE0LZUR9WQAvDnx69W6Sqy5CN5XwMgN26Crv
	JWu3Pl2o93QLje2MruF4F+aXHfogHqv/N102NpZ+MbiswSVzFqIjT7YBM7t2mEfEPv8=
X-Gm-Gg: AZFdTZcbJ+cUCrjihtx3+YvbfaSSLrjEs55gq8HC2JQHXAv4JJBIG3EJ69HwK5nLNCe
	75RH2mTLpzAe9xDcEIgGFq0aepy2CzZvWZY5tmWfIXCaCOzTsUVrKho1teeRvZz9aWZGynEl4gg
	AQDLaDnWviiFIYb65CSKepTKqWyBRS5ja+ONuKqzXiswVGlMia42gwn9PLpby6sgy8953oxZZp2
	4Qr+k/Hg6FPUK6gHPIHY8mQexWInQmA///sRVHnKhQxC1bh3mVO72yPExeKLouTVNKwUJSboDBu
	7osclqA9t4DAk2pyYQt5505CiSMKL99mZKMrX7uvqMmvn0nxa8MhbrNdE0bpitWGB6CKhh8j/P9
	pw5joaYEXPmPNL7ymQT2mrLOQuFvrelodKO9bRspFswIHXxCsJBaJBK5UD4fYRETsIqrGuyR3iX
	7JC66xD0Yff4iSm2gGD/wl0Rbq0e7Ulvr70w0Ap4km6Du/HRZnfKO22C5myiiu6BZy8mF8rO5og
	4uqG9DJ5K858zAcjQXndRhS09R5bKShCedpGkOJUDZr/epbSIauCS2KG/BYdBOtZ7cDDnakxJhN
	3uPmff7LWblhsQwT610pgU/SKZCNE9Q8r97dV2vNVfGlwCANh996xEjaD6E=
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr28478474eec.20.1798426184851;
        Sun, 27 Dec 2026 18:49:44 -0800 (PST)
Received: from HAL9003 ([2804:14d:5c7c:306b:1a50:81bb:ff87:68fa])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm77050037c88.9.2026.12.27.18.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:49:44 -0800 (PST)
From: =?UTF-8?q?Antonio=20Carlos=20da=20Gra=C3=A7a=20Mota=20Dur=C3=A3o=20de=20Souza?= <acdesouza@beyondclick.com.br>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Werner Sembach <wse@tuxedocomputers.com>,
	=?UTF-8?q?Antonio=20Carlos=20da=20Gra=C3=A7a=20Mota=20Dur=C3=A3o=20d?= =?UTF-8?q?e=20Souza?= <acdesouza@beyondclick.com.br>,
	stable@vger.kernel.org
Subject: [PATCH] HID: multitouch: Keep latency normal on close for PixArt 0x1336
Date: Sun, 27 Dec 2026 23:48:32 -0300
Message-ID: <20261228024832.39838-1-acdesouza@beyondclick.com.br>
X-Mailer: git-send-email 2.56.1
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

Uniwill touchpads have a built-in gesture to deactivate and reactivate
them by double tapping the upper left corner. Commit ec3070f01fa3
("HID: multitouch: Keep latency normal on deactivate for reactivation
gesture") keeps the latency normal on close for the PixArt 0x0255 and
0x0274 touchpads, because the gesture stops working when the latency
is set to high.

The PixArt 0x1336 touchpad (ACPI UNIW0001) in the Avell A60 MUV, a
Uniwill design, has the same gesture: the firmware consumes the taps,
sends Super+Ctrl+F24 and lights its "touchpad off" LED while the
Surface Switch is off. Once userspace closes the device to disable
it, the driver switches it to high latency, and the double tap that
should reactivate it is mostly missed.

Add the device to MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE.

Tested on an Avell A60 MUV running 7.3.11, over 10 deactivate and
reactivate cycles each, with both of the touchpad's evdev nodes
closed while deactivated:

  - unpatched: the reactivation double tap never worked on the first
    try, took 6 tries on average when it worked, and failed all of
    10 tries in 4 of the 10 cycles;
  - with this entry: it worked on the first try in 8 of 10 cycles and
    within 3 tries in all 10, about as often as the deactivating
    double tap.

The investigation (HID descriptor and feature report probing, evdev
capture) and this change were done with the help of Claude Code
(claude-opus-5-5). I reviewed the change and tested it on the
hardware myself.

Cc: stable@vger.kernel.org
Signed-off-by: Antonio Carlos da Graça Mota Durão de Souza <acdesouza@beyondclick.com.br>
---
 drivers/hid/hid-multitouch.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index 9587465c1..5041d7be3 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -2680,6 +2680,9 @@ static const struct hid_device_id mt_devices[] = {
 	{ .driver_data = MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE,
 		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8,
 			USB_VENDOR_ID_PIXART, 0x0274) },
+	{ .driver_data = MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE,
+		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8,
+			USB_VENDOR_ID_PIXART, 0x1336) },
 
 	/* VTL panels */
 	{ .driver_data = MT_CLS_VTL,
-- 
2.56.1

