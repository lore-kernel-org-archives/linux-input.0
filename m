Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046666;
	b=wMc6yamZPPpdYUHSMOT3G1Onas57hMzOBLYQ+XUbfc+MReU3PykzyhalOQB1UNNqd9nb
	 ZCUj5W+0Ca+Bexo5y0wN0AvGsfUJhlx0SMrh8SKP3j5AoHbpqRSqRtqvqdAaKtFqjMdj4
	 6rMhrtWjB0iopK+IqJM1B09haETFilx0+Mwbf9nCWP8BGsGkS8RkqjCareRfoZH+0cWLB
	 +gJEIReFGYO4skE9hUnJvmZ6HRw4CpmVdyo3imM7X5JmEcAalep2wOt+U5DY77zaROrub
	 BJs2kFmk9NkmkWxkDcmmJOAf/BitmglWo0CrsqZlRuke5H2BtGNGegzLLlfvuy/Cc/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/iDeD6FS0C4trX3nUmfAwB+96CcHDjjaopFod3n4YY=;
	b=PEjahrFm5AhGKkLNSygmwygUntUSwzIBRBLSxDQ8x6TthNSFc5RmjPqBjAy0DB6dQjeo
	 7c5yUaBC9zPsrCVLa2Ulxw8P5RNDd99oJoeQcdNlpUgf+M4pT0P3lP3EmK+WBV2/Uqc5D
	 s7aNp2g+wHVpZTefqpFmsiuR+sPBbW5Q077Uc4jMl+1PWxdDwSLQEcPBmXfetXJUFn23A
	 vfxQpCU/kouqq/ijo9KvsAx7dJCflCZyYBZOqWYM69NoX8lN7eDQr9VC4mJmheirXVMxc
	 b71Vi8qiJylgHLp7a8AsYuj7QIxS0+BACIKw85obebTslC94Ykq8hrqfNxALpTCFe2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Xf56Zx95;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA79606A681
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 17:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA79606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Xf56Zx95
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1275183f8f.0
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 09:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046664; x=1798651464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/iDeD6FS0C4trX3nUmfAwB+96CcHDjjaopFod3n4YY=;
        b=Xf56Zx95ECPbc5Rvu29Lr/uDgOF3BPjR9yLfKSnee2uQ/bxxy6ahcZ9F2PTivZcj/y
         /IXNyBBFFW/HGJoworVuuE4zDJEdRYdLdUAABo9DxdwhQV7BVkRCe0W4ekeUyRBd85yY
         T6CCCklEOFUrwmhj9pINld0uKOW9rxjmaluF8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046664; x=1798651464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/iDeD6FS0C4trX3nUmfAwB+96CcHDjjaopFod3n4YY=;
        b=WW4T9JLwyjhSVD+E4ZPmiCVK4wO7WRKSVfAirVN7tH+sIfSAnCJJeen+RijTrro9kb
         2gqS8dyCCJdDmlvj5zVarudNanm6aXFSBoSlAcoBN+iuTYZsxZEc9sOsn9In6X2xujYJ
         aj5x/L1vqR36YzXN24w8JVa5PsEjVmxCkP1P2c9NtQblsyHHj67X7go9P+61uf6nodrV
         UWSfWnh0YKKhylLbvpzQZrFqUsUpeAYkFJq127NxsEwyUONUhQD9rmDzFXKsJr5hTjyw
         qbuas549otLqMtTl9xipBljwUnJXIqf2hSs6t7Q8YjRAF18GyRhHmw5nxl90X4Qch/ps
         o5ag==
X-Forwarded-Encrypted: i=1; AL+hErE6khivkFsRRG8qcULPktaSqPdMZBgPQFMoTalsVWVjFB2UFKt5LmsGVi1vnxY09MIqEfV6P72Pc57DFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEldi10HKdelgj6sTps7Kfb9y/cw2X4hDDBYY0j1FwR2y+zP99J
	Ai9XTyOWTZnRRCPRA/4HWOAdX9pOSjKdiQiobliqgWJOaWNpJxvF1nUzwdCKD5BS95A=
X-Gm-Gg: AZFdTZfBMdQ5WZS/o/Icwq0k65RFOEXMr0jDndkoDalGKR0niw/cLe439vWu2yKR/QO
	kIbfEgVVdfrVgt3D4A0PcusqqJekdWx5isncBGrYKmvxJp1g3Iv7Ns/8CIsLb2GwKZbzaQmW0RB
	pplojzGEgmYhUoQhh0P2CkM9Br5Z4oto31LxotgjpxOPQOl4766NVn7DugwHPLjv2dTVUbxRS3T
	Hs205Cwz4WlPrXWDcux5xhZ+PBY47fZBw6DaHLQBsUlrX7g5fEbTSlQhu9ylbMeDGWKApSiQbfm
	oibECed09PPw/CWDJKyuOduKuOSiYuUJcwes2aaMhu7B6ofzowpMRG7q9SbSLvjSLAUSM2t2N8k
	81GC3v+itARfJffhEp3OC+nHEldW1ZVccHi5REgVl1yE6oXeLq0avfUztYmolonPdXO7QcgFhO0
	tQrCTnj1ZqZixoII0YKkgO932HfILzMpLFLeZtkw61re9zRQAcL7zrrDjgVQJ7SwnqzUtTGAxzZ
	hLp47704bMgxiTSOrlze77qzvpNOqC/x/pCGinC6m68VNp2iiQ2wB72bnFfpemfGiolzXL1mguE
	0StPzcDg6sT/NL6QTkwRmPjAdbdcpaPVjf3D+cTjkwjUzEQANaRHlALs47qlIHJKXq3OTijNP3E
	TJ5y+bnkXHPLyXhmlyk7wCLO1jRa0NtyLCjLMpWn8yPmpikpuvz6USbetRyFU1nAW8sWw83nwJx
	xGra8gFSqeWWjWUcmU8BDDPTOX92ahX/aTZuTUbdXw+M39Aw2SLw==
X-Received: by 2002:a05:6000:260b:b0:4f1:44a9:19b with SMTP id ffacd0b85a97d-4f144a90af0mr4520480f8f.9.1798046664143;
        Wed, 23 Dec 2026 09:24:24 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:23 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org
Subject: [PATCH 3/3] Input: edt-ft5x06 - document report_rate units
Date: Wed, 23 Dec 2026 18:24:00 +0100
Message-ID: <20261223172403.8502-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
References: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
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

The report_rate sysfs attribute takes the raw register value, which is
in units of 10 Hz on M06 and in Hz on M12, while the report-rate-hz
device tree property is always in Hz. Document units and ranges for
each controller.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 Documentation/input/devices/edt-ft5x06.rst | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/input/devices/edt-ft5x06.rst b/Documentation/input/devices/edt-ft5x06.rst
index e410d73d4841..978eb2be613f 100644
--- a/Documentation/input/devices/edt-ft5x06.rst
+++ b/Documentation/input/devices/edt-ft5x06.rst
@@ -25,7 +25,11 @@ The driver allows configuration of the touch screen via a set of sysfs files:
     allows setting the edge compensation in the range from 0 to 31.
 
 /sys/class/input/eventX/device/device/report_rate:
-    allows setting the report rate in the range from 3 to 14.
+    allows setting the report rate. On M06 the value is in units of 10 Hz,
+    in the range from 3 to 14. On M12 the value is in Hz, in the range from
+    1 to 255. Unlike the report-rate-hz device tree property, which is
+    always in Hz, the value is written to the controller as is. The file
+    is only available on controllers supporting it.
 
 
 For debugging purposes the driver provides a few files in the debug
-- 
2.43.0

