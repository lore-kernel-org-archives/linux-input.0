Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112969;
	b=d7T0w/UzXIRHYQx2/HR8AM5Y4qO3ftUI0ZGN4TdaZkXG1z+eNoVdp8EjD8ibOkch/qHW
	 FBrO5cXkTSAGnMTRAxoqS+gnJUvBZK5CxdJanoP6UTmFkQYbt8uTVP0TvhyGw7zX+as55
	 oe1sqBXHO1mDfk36EAr9pEdypJ1t1xOoHtQRAzvkWCd//ThgpN1vCvbyODwF3ciiJ4Jbr
	 bBwxX7HS4UvQcir4DLGdZQB9bwe2BznRdPoOK3hz2l94cY2rp+NXOx1TOxgLU6CEE53Rw
	 Y0Myzc3PHKNEEIQRR6KjuAJ9umql5Wgmxfd78aaxg/8ey17VlQ+UEXe5X1xseWEiSIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
	b=OBwXp/WuAOy2RvKgeg0VqnsZioeLNjduzgSzjGNyW7rciUWuWw27NqwKbR1usAtdA0L8
	 VGZjbNpvNWXwKURrWDnpoIDw2PoKkEo+3otQrG08FUTNZ9me1RcIWh+K7DXD2Q1bEsvER
	 EKsPBqufDDa6eeopErWw45Yt4K5/gfr+znBhJWY/g3x1g2/ibh2A4vIPq25gIw3O9LAlV
	 LUjMP9okRMwtXeBBpWFIlijHcoSRVXHmIISJfOPo390DvES/oAsiYUvEJjtctexczpsub
	 82XnR5iwaZGwaNfxQA93xZ+EmVOUMPQEGrtdT9CJJjZWBv+uJXExcHTqnKKZzp51rtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+DnBGp;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453E9606A68B
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453E9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+DnBGp
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc28257948so18701455e9.3
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112967; x=1797717767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
        b=Pa+DnBGpg3lVMpgW5zMDaz41u50bIB8Y8rbF1brMf8jkzvjlT4YLkzjiBbjPc76aDA
         iSMyfJ2MlyJUyUwCiaNV5JHlDBszU3JI2eSNUFtzGL5PfXeaxs1oZx5X54nfb2aNzcCR
         80/1kzy111chQd9jznyUVqn1nxSDG/IO/BqD+38pWXnBit6Z+40ok8fu2L3pScPalUt3
         9iYJB9vKt8Y+sCTbEfIlv6qKh2HI75pTm+10R6Vwn0Sm9sCPGh/aVXR3Ee96A4fZqpAD
         OqW/0IEsIOIkr0WQJ4vQv01TLBx06j8orO5UUb6u2shUl8dqwKG+JplvIj2VAOmIAtDl
         nFrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112967; x=1797717767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
        b=oJr3RN3+pKcrMfxWkIkS/XsHwqpGN2GHE3Bu2M8d9/QI3MauEwobo65OlU75rldqdv
         kLxM9XIJ269njX34FOVaRBgr7/feeGstAxlyJSu7CzHMEiWPnp9viHI8jhpRwYmtV9Bc
         71xC+dWgkyv6x/zwTVG2Bi4J1Ykiq+II5hGfocbbHwiWQQ8RMDTcRMRi+A0LI8lDkcrx
         UcsXfdzWwUIqIEOsLup4+jAAq2vV4J2LEBN7f4K1m2g2+Ixaz1MW6OW9fLPNAYM79F5n
         NcR0qjynTcMDqjZ9ZG4gem5sCmQWkvOsjTYIF/6SaEG0LRHKs+TLFBnT21OwCH+nCVVK
         LU4Q==
X-Forwarded-Encrypted: i=1; AL+hErGb9ZnGrdqngGGr0NBgGMrgSoY6YIMe8VD/bjldL9CX9R7oep2BmLHt447zrMpZyQ1Sivc4p+LlNn+EfQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8aJ+y6TXRSz2t1xp8ijkn9OH/PE6EQkAoFvO6trdHSQJgAq6hQ
	llfQpINwU08LfAe6xc17fv2hQVgnjdKjXH3dIDpcBAoyW15uaBwolop6
X-Gm-Gg: AZFdTZdZOdqXg3IjDB67keK+UbeX1uY0CclrRfyCRgY3LOV9bO8ke7zRESQajg5plWD
	3QJq3NpZ0cbxVngseXzkNTSpq4ZFebbuYqcLw3yvRFnY+6XFyxeRXKgHGfXFUfFYN327dXehnDn
	owJZI4ib2lBnKP8/W7A3JSM3Fr5esTCr5Q3nTlPeM4EWHr6Ryi3oKAi97O4BVN4InPCei+CFcNU
	GO1q+2guAennri8yWsEutYgmoKkR91jnHdwtINvbMm8d73O5xnyzI8EQLxDLzQ2fWV/Usdzc3Oa
	+4wpDEtb5jOyonLXK6ZKO9XsEE/Xx6K80q8vdewcGOTDNHnw92Hx269NpTaGeA97Ja1DqAdtRLO
	YJZFOVXj5xbluz6GuZJ+CR5iyHrPSbfgEB+KNfQ0tlyjwpBPou19mdHXSc6HGWwvSShqkXPiSQ7
	xtyEkLSYE0+Q4cUJJJJhj6waLute4Dkfk6cK4hy3vVR90Fo3AwGoOWurTWEpsxtOsOYRj/nUaMs
	ivyCH/y6Ba5/5qQGwYZYVh6vnxSZA+tfZXWl2JFv9yJkl+3Bddv5jqKiSBXArLLPnGLfH4/AvBW
	NvQZhIgsatjFsTdU7J9tQFTmK4bYD9BsnOqO7Y59JfaV5/mmQg==
X-Received: by 2002:a05:600c:1989:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc3507fd98mr46240945e9.35.1797112966581;
        Sat, 12 Dec 2026 14:02:46 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:46 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 07/16] HID: ft260: uart: enable flow control
Date: Sun, 13 Dec 2026 00:02:13 +0200
Message-ID: <20261212220222.26874-8-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

The FT260 is a full-speed USB device. Interrupt transfers poll at 1 ms
with a 64-byte max packet size, so the theoretical UART payload ceiling
is about 60 kB/s (~600 kbaud in 8N1). The chip advertises baud rates
above 1M and small transfers can work there, but large transfers are not
reliable above 460800 baud without flow control.

Stop forcing FT260_UART_CFG_FLOW_CTRL_NONE after termios setup. Honor
CRTSCTS (RTS/CTS) and IXON/IXOFF (XON/XOFF) when configuring the UART.

Tested at 1500000 baud both directions against an FT2232H with XON/XOFF
and with RTS/CTS (~2.9 MB transfers, no data corruption).

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 7c3245a76b89..412efa4ca84b 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -1860,8 +1860,12 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 
 	if (termios->c_cflag & CRTSCTS)
 		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_RTS_CTS;
+	else if (termios->c_iflag & (IXON | IXOFF))
+		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_XON_XOFF;
 	else
-		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_OFF;
+		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_NONE;
+
+	req.breaking = FT260_UART_CFG_BREAKING_NO;
 
 	ft260_dbg("configured termios: flow control: %d, baudrate: %d, ",
 		  req.flow_ctrl, baud);
@@ -1869,9 +1873,6 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 		  req.data_bit, req.parity,
 		  req.stop_bit, req.breaking);
 
-	req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_NONE;
-	req.breaking = FT260_UART_CFG_BREAKING_NO;
-
 	ret = ft260_hid_feature_report_set(hdev, (u8 *)&req, sizeof(req));
 	if (ret < 0)
 		hid_err(hdev, "failed to change termios: %d\n", ret);
-- 
2.43.0

