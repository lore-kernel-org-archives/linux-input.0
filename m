Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647776;
	b=DJE2ptGGY/vWMErphr8ZtuJ5PnO1Mretw2588gNR5Y8qJyD/d9pvhTcg/wiE3z38ut8t
	 l7vpABCi+oLutD7V8DABCkeMTlANNyq9SYiDUEwAyyRao5CW/Eb9eA36/pAv3a0IEjInm
	 l2I9RNXPeT7fqIphIX0AeC90dQg24VNaNy3yqLgYyl1vN0uSlA8YAAqM6AzlSPT2NYqW7
	 OALjmCDdmpxD+iOyfoOnpAnrV2BkO5jDA5PBTkMxno5UZBm5We84URc5jmgXpu+6aTkfT
	 xqJ4gBhPCjeAHw2oifv8bM0w42/lcthmCMdvDQYkRJrJxtGdADlYjxjqNbPJK9w0rEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tb3Cn0jrOmb8ReiG1dDN8jPgJohXYS7MrAJ7D3Fg0DM=;
	b=jfKqDTceyvbjRTTK1dq+vlQcegn/ybe7zmrv3Eo2n7zlTfh+4Qj7K6WYm4ohZ0++t+lY
	 hwgmmr+5JM2uSeOa4Us0mgE6bmz4TCExP0q1ppfxHD8a/xUo0AHJtrXIaWpwb5H4/UAgQ
	 5P2Oxmke52vTB0UMHtshdNRtWtmu2U1CI/ppYSt+cSv6HDCpxzSekZcgkP1tU13XhMefZ
	 RvjmvX3jD//+RQtmKh0aWjAKOZM6gH77G3yaoNN6fLX+ZDGUqM0ISL565bydBFQ2qNogK
	 QeCZn9yVGUWwgpcbv2Dpt1IHZumwLxVTAqBVKNiWAGDYXVb9l9cAMYxtttaOpbtujvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFYpJLZO;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F2F606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 16:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFYpJLZO
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso8652805e9.1
        for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 08:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647775; x=1799252575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tb3Cn0jrOmb8ReiG1dDN8jPgJohXYS7MrAJ7D3Fg0DM=;
        b=ZFYpJLZOnNqf9FHSx7HaAwtwrnnsWD8sSy2/3ErUc0JhjpFu7nAPgcYj2T7gPhFvFa
         1xSCqoOcCKFw6P5XcsabmqF6tvpnjRF8lq7hXploJ16F97q0GVeuz1I3p7F5ToduzsDB
         qPPlbcaFC5LZC1IzxmhBC6WocyNLGfYwo4N3CKWb2umFQ3Dqy4aKY7F0IMJROsM+8h1c
         H/GMLdoR4cb+wOKk+TVEaZ+SO+K0/nhJcEz0AzGAdGQCNKBYzK17n2bXlntMtsk4OYrT
         G21OESiJci+Ptpxf5ekyhfSHwliTlYnRcMY3B54WGAukJ8yk4epVpF1sZ1AF00w2GCME
         XuMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647775; x=1799252575;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tb3Cn0jrOmb8ReiG1dDN8jPgJohXYS7MrAJ7D3Fg0DM=;
        b=gVRSPlxWPW3Gz0QkYV1GtS8zQGRKlhATw6hrVLSJprafiTrYRjFF8LH3/tDbjW3k6z
         u+jVkXzErOSqhw3oTVp+kyd8ijjWaS1e4LPFv/W/aUzfqzpXs4Wl/jblSux16jeKjdPx
         IMLui6Vgc3M5av7FR6DAlVNGQTBSsUSqJd8/dONsN9LtbZokbqHYvpz/WnXrD6QWZGKt
         P5QjX2eqlWQ+P8G+O//8Z2/19w1S1qBNO6dZp2aU1ttr7acUhFp4GfA0mG4u16DWdA+O
         0a+Z8MpXIEEA+FUPLwHenMCIK58U/CeeU/XoB4eFcMy83YPEumi2dvbOq/gtJR+4P9Wb
         cGGw==
X-Forwarded-Encrypted: i=1; AL+hErHqXUyA2ZLNu5oJdUt5GTI/dJsLYs0T9lmixeCGSHLijtDma+cV3bltYbVo+RDROjasDNXXH59j4PWt8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uECWWEcv2IHVl6Q7BFL89b2stWulgGPxSOQKijj3e2cMyjN/081
	AakjbPTYfBIBr4lWx/dyYd8rMiSHyi2r7cQZOsMJwTVRlUnQ47MXbwi1GQj178gPIJE=
X-Gm-Gg: AZFdTZdgyVS/H6LVh0GTui+DFHLzNNqHwggmvfHWVWHL4H6kyeBj65V1hAiWzpRGyqs
	cNetLc6OZ65AsF765xHeUWJKWo4I4cr1BbCLbEAR0Ow1J1yW4wtxrr4kn3uoL8vK6Yd+9+GhKfi
	J4SebnwKu0gHZ4/MqbEfAN8kb03OjuAVnXiYlsHxYXrcWFAFXwHmPAU9psURofPE8k0dWdXA3ef
	CZfGVcGwSdQV76Pl9UgOSPcygvDtzsymoIca/UVErM9zNp3yZVJdgYcieAcLB9J+xR40JA2hOad
	Pbc8gMyF/SG+3PmBwuAehCbEtxjCauBDbBG0KDs4o51uDSpBRnO0TyyAvsvKScQgqcZsrI3LGzO
	S7mQlBvqR//qj0o1Zeo2cggfBY6Kh98D4GpSKfYQUsGNkIbK8sSCwz1nPnVsfqrKPNepCyvEWqk
	PShzjCppbqB9rVvzHMf8hdCPS58wHGS41LXZOMbnjl1e8kQtcBQ50WgTHVRKWp54XmfnsXq5X+H
	vtpXPtpwldh3aKYU+zOEvA6QS1k9RxJDT/Yy+DX11LcTg7o1KTvDCk1SpnuMtfL2yLPMR0QkPjt
	n4Ih+89Zv2SF/1+vdrYxJ27WGRdci2i0xB/3Idmy4WELfhItkHlleDHWYJGrnLzOxny6vDUnoTl
	eel+CswiQji7Fxmuw8OTE/W+x60wcLxtvwWkdSmVp/ybvr4cFGahkIYk=
X-Received: by 2002:adf:e187:0:b0:4f1:497b:82f4 with SMTP id ffacd0b85a97d-4f1497b8513mr38226218f8f.4.1798647774684;
        Wed, 30 Dec 2026 08:22:54 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([151.135.219.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm54976580f8f.13.2026.12.30.08.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:22:54 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-input@vger.kernel.org,
	=?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
Subject: [PATCH] HID: hidraw: don't fail a blocking readv() with an empty first segment
Date: Wed, 30 Dec 2026 19:22:52 +0300
Message-ID: <20261230162252.494757-1-yigitturan29@gmail.com>
X-Mailer: git-send-email 2.98.0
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

hidraw_read() sets IOCB_NOWAIT after each iovec segment it has handled, so
that a readv() which already returned data doesn't sleep for the remaining
segments. But it also does so after an empty segment, for which
hidraw_read_report() returns 0. If no report is queued, a blocking readv()
with an empty first segment then fails with -EAGAIN instead of waiting for
a report.

Only set IOCB_NOWAIT once data has been returned, which is what the
comment above the function says.

Fixes: f2342e35123d ("HID: hidraw: don't drop reports for an empty read")
Signed-off-by: Yiğit Turan <yigitturan29@gmail.com>
---
Before f2342e35123d an empty segment dropped the queued reports and then
waited, so this never worked as expected. The -EAGAIN is the combination
of that commit and 3b6ab0d9cb1e ("HID: hidraw: don't block on later
segments in readv()").

Tested in QEMU with KASAN and lockdep on a virtual uhid device: readv()
with the segment sizes [0, 8] and [0, 0, 8] fails with -EAGAIN without the
patch, and waits for the report with it. [8], [4, 4], [0, 0] and an
O_NONBLOCK [0, 8] behave the same before and after.

Tool use: the bug was found, and the patch and the test were written, with
the help of Claude and other AI assistants.

 drivers/hid/hidraw.c | 5 +-
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -182,8 +182,9 @@ static ssize_t hidraw_read(struct kiocb
 		iov_iter_advance(to, nr);
 		if (nr != len)
 			break;
-		/* never sleep for the remaining segments */
-		iocb->ki_flags |= IOCB_NOWAIT;
+		/* once data was returned, never sleep for the remaining segments */
+		if (ret)
+			iocb->ki_flags |= IOCB_NOWAIT;
 	} while (iov_iter_count(to));
 
 	iocb->ki_flags = saved_flags;
