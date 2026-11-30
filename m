Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017379;
	b=R8+wmUonJEExqhSM+SKhxW7QfZ7QBOwA+PvtIXjMWaVqEmChPJijchiuBleEisff/LgW
	 vsPD7Cp88JHibAXooHfiRIyg7lHHOQPqy8huA4TqavSEVF83/G7hB9b6J5GxHFe7NyPM/
	 f7URx6YskMpqMmQ305QnM+PXAfMfmf3ivyWnIGCrHqTbY/UQuR2LCM2cY2xxixVe8BV2C
	 8rcJQP7q1zcdX+LVa/WUj1H9bYZ6/f331HhOllY2VBjn/bX/3XbxB9s7GzmLiSQ51pkAB
	 tmouo5YS4eq64OsCYxaD0eOXc33v6ao62o9VNG8dlDTI7VKhDGu2vpts+0AKwciv9Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KUpXpzdASVPiR/wSVOilTRMmcJG2SWQrnonDd92R0+E=;
	b=qKaQJ0hV2Ic/iF5TLCU5IwX4idR6PYkTsMbG0J8SuBwxgsP6m58wozrDns2B+3BAex8m
	 3p42jE01KjcdT1UomxMv5brFk0xlrSCyoDSfzdlSjvw5k9cVwpFI4QcxcwJWECfQzmnnW
	 h7wZxCYcBOh7muj6jvkZM8agfw0ojporHFf4vpsa9hHE4Cj4WlfpYwXWmPw2CAIhVNCXR
	 jbzgo08pVAd060aQHVmyc7N7rX8XLkaOFVv0N2ktTBRByUeDvrIWfUFIRjZjq/9G/OHca
	 C0+/deG9YG3ltYAb7W/a8xHHOQlNwX7iTt3eGXicumwjlismY13yrM9FV9lWVDz22bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlYyylgk;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E75606A31C
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 05:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E75606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlYyylgk
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so6508857a91.3
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 21:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017378; x=1796622178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KUpXpzdASVPiR/wSVOilTRMmcJG2SWQrnonDd92R0+E=;
        b=DlYyylgk+3j5dPY2xUGVrQxj6YhbHupB2PSriPNQmu+eyg479IP3LmQDihaMSenX7U
         FlqOdXqBPkFBKB9n32V8YxKPfhhVI+45Zyfadc4pCRWzMThJyqOinKJ6sDvfHxvCGFfl
         +Mip0XYcssp3kgjUO0e3xzLBP5Oeo6JRwWAa8fSlioAhfamHnLr554ZtlKeJHGuVFLko
         cIoYuoOs1xObOxF+GAQhG1sUlEC31IOqgEG+gzJE/i0pl+B2E8QOaGcNxJyJq9qb0cie
         0SMo7BUlCfYytF6GnKyA1EKRzRkIsXhIthl0KWCoTWbaIhHNBA4jE1hZxVaGOlSD+6gA
         +QWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017378; x=1796622178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUpXpzdASVPiR/wSVOilTRMmcJG2SWQrnonDd92R0+E=;
        b=H7sAiAQ/H/JD/JqwpmYfRHOjppfxkCT4uIpWOCUhoTGXDx+MPkwH/j6BRKOyIfDX1m
         4dKb1mPhwD782G9WXXzEIqAEfmf35B/hBBo/6U+ro9/s5XYGUgQEsd2Le1tuQCRDbDXH
         rDEiGg8+YHp40FF3uXA5lvCRny/L0RX81M2G/CXeXMhUU4iBoQvlM8nONPnHHJeLY5W2
         LnedYf3WJj/I2b+8TCSArt8Uz+D76R3zxrrjVNwzkOa7fVlx/FmBUMlj72DW+rXCZSTv
         4YDg7dVLRbRuDrGGQCb1uK8ieD3f1LXdxLjFM3fpSIf/6zif9YjwETn47YRbK57b3Zal
         Xwvg==
X-Gm-Message-State: APuU4Z9WMYJ7Ng4qnubHGl+6TcjaktgwwAH8Nv9d/NmA39x7nH8z7iv4
	Fo31dmwlYR/8RVwtWYXv/rkr3Kpu2NytH+Vs9dkn3ZGubqzhGzqsv99mQbtQ4w==
X-Gm-Gg: AZFdTZfFFGfsCEeR52KnDAOblqUh5rTDclYoau6L9ISPrFYvVL6DLd8olbXNLIODi/i
	wkLW0jj3K3avF+vLJucTDHHYnfBd6P+ldusQvl8Uisl+7bINeJ95gP0Keu+yfw40/i3Fd5EEijm
	rXWa6pZeHgS06MSTJ+Ja4OKyjedTI95zjUJONeb+Ko//4bjma838Qvpz38mgHYDzkoEJ4iEK9Yu
	iwVOkr/J9khZ1TId5OFjDpT7+jLOn++fC9yun4bdtm2o141Prm/Tcq8Dhil3HOKQhwmMvIVK7eW
	Pm7KTYBaL1gi8pgeSWPsgXEkZwU2K/h4RJkaz11SA/ksLo80A0ODx4cyc2NKheUXqnpK9VyMGkx
	pItaKlONted8CUZiwio01p4G43MzpYQznzrgqHcEz0KOb1ChidkelxswyvLn2/zsL2+5NIMZ7tF
	fSNUrp3zXmc7549Ift0OdTRSvgXkpVxWaDnSXjLuUMhNRf6Phn6wmT/Ezfg+5PAOYH6Dr5hqKKE
	0EVTd/7/CliqY9+oNtrJ+SUFmbuO7XAVSbDdy7DGJTlGje/BAP9jb/TG3ryHQxLP01srhz+FlcK
	6gJR+xo2K8zaLC4KoLQ31DDb0cnCJFg6PfBTz6dFOqJ8KO6TehcaSmjemglGjDZtzkr426WVkm+
	tzMD5RDHPcnkGHhp9
X-Received: by 2002:a17:90b:2c86:b0:3ac:9c37:9430 with SMTP id 98e67ed59e1d1-3b41c9b2bbfmr32925039a91.21.1796017378218;
        Sun, 29 Nov 2026 21:42:58 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:56 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/8] Input: adi - use dev_warn() in adi_id_decode()
Date: Sun, 29 Nov 2026 21:42:43 -0800
Message-ID: <20261130054245.2215181-7-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
References: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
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

Convert the remaining printk(KERN_WARNING) calls in adi_id_decode() to
dev_warn() against the gameport device, dropping the manual driver name
prefix.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 34febfc54ae3..6eb8dabda4e5 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -362,7 +362,8 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 		return;
 
 	if (adi->ret < (t = adi_get_bits(adi, 10))) {
-		printk(KERN_WARNING "adi: Short ID packet: reported: %d != read: %d\n", t, adi->ret);
+		dev_warn(dev, "Short ID packet: reported: %d != read: %d\n",
+			 t, adi->ret);
 		return;
 	}
 
@@ -373,7 +374,7 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 	adi->length = adi_get_bits(adi, 10);
 
 	if (adi->length >= ADI_MAX_LENGTH || adi->length < ADI_MIN_LENGTH) {
-		printk(KERN_WARNING "adi: Bad data packet length (%d).\n", adi->length);
+		dev_warn(dev, "Bad data packet length (%d).\n", adi->length);
 		adi->length = 0;
 		return;
 	}
@@ -382,7 +383,7 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 	adi->buttons = adi_get_bits(adi, 6);
 
 	if (adi_get_bits(adi, 6) != 8 && adi->hats) {
-		printk(KERN_WARNING "adi: Other than 8-dir POVs not supported yet.\n");
+		dev_warn(dev, "Other than 8-dir POVs not supported yet.\n");
 		adi->length = 0;
 		return;
 	}
@@ -411,7 +412,8 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 
 	t = 8 + adi->buttons + adi->axes10 * 10 + adi->axes8 * 8 + adi->hats * 4;
 	if (adi->length != t && adi->length != t + (t & 1)) {
-		printk(KERN_WARNING "adi: Expected length %d != data length %d\n", t, adi->length);
+		dev_warn(dev, "Expected length %d != data length %d\n",
+			 t, adi->length);
 		adi->length = 0;
 		return;
 	}
-- 
2.56.1.839.g22a8290db9-goog

