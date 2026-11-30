Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017377;
	b=O2k1sSUvo3v3NCi1X0UZ3Xe98/vI887ydHFRecZjf0V7BbCgz3BM8dLd1HzvbVB2mXC6
	 1fBLzgGonowbZBzqHGVU6pBEaEmLiPByNY2cKKnqi3m8VQLxWY7H3hvSyhKp6EbipTDyp
	 GWJuhz3jEzH6LKcmpn6akXJnUYHdZJkFSBOKoF+OCpaaaG92QN7qWZm0EHAS+gjrHPABk
	 o+pMXQCfKO1qC1DTwoCSgfOswrHjcdz99mXkPfU3JREJeKaikg0Z9aLs7xJ759jsQzg9p
	 i84bfI9TuW08u8NnDM31hW1F+sgHElQRkRNPMzYpR/89hZ/uiQs/g1wSBEVaXyN/bug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXF5figWq2/rO+mgcPgeAFmxm898AUfYm/INW+XhJ2s=;
	b=mfHZnx06WqUmIRMfihUHgtg/D/AWLq3io57B++C7fP/9EvykYkcXxIZ/kHoRKf7Exig9
	 d4dnCi+RSyBk9JwAIqvETPtspxfCRiRj8kq+H2kB3+lYf1jXOuWIaT/2rpuTFj2Kkpx/J
	 8MNPJECK0dvvk3XBy0Pqy1GClapCDJ8MI/oPwiRZso0Yv4/MpanWienah1fUcHrs09KS4
	 Zj15+BN9NiLwCRgRSdDzEWDug1z03vLBXUfJ5RV/GlM7x0r160TOh0weiyWhSRzQJWgQH
	 immTHl8BhK7Led/UdgXCdbuVyu+ystocP9yU/W7j9qK7DrALVl+0hj4LU01dblQbjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrYYfvv6;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1552606A68F
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 05:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1552606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrYYfvv6
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ccca948203aso6638619a12.3
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 21:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017376; x=1796622176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXF5figWq2/rO+mgcPgeAFmxm898AUfYm/INW+XhJ2s=;
        b=QrYYfvv6SKDAKvHGoT0N4w/dhdYBl+BAtr+KrDPT5jS3bdvdJZo6RwWdt+xt2Mw2uk
         sMcT9yFBpOIqXgo4Kn1C159+wG0Uh1zU4YvDZ8ginmK4HN5LGPEm8gLWIxepv2BOWdnx
         qa+39/MUl3byFo+4xzUFJNfJQvEDs6PRMDP8b9Aw1AL8QwFtZ2M9AiE1lnfIy7nc1a/D
         SI3E/I8vwGvp8duqYkBU5Rus16x7ds7Ham78pK9Dlbwcm8XtOKyuZB7seobDA92pyjM5
         D56uJsPBjUS087yntedaPXgb6VYHXH6GsTtp3uWHKnm+TeJpTvlB7PBuouqeGoTBIBdC
         3sRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017376; x=1796622176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXF5figWq2/rO+mgcPgeAFmxm898AUfYm/INW+XhJ2s=;
        b=BkjHOXVZfM/dR8TUgjUvblnNRNtE5Zp95M3rDTyJcGPXDJ9980iJjaHfvYneqzGHB8
         wAA/X2L8de8a6XJsoUBIjSqYlnrQV1qR/IRTblSrn8YGKOsSXN5BpYX5zjdh7Hhhi8vf
         BXwtd7QuiV4MpvR1tb9wi1Z3jiBizgV6knHkdyJSlNVL61id2dK5QYPT9qB/JT1Clt9j
         670g+T1nucrMGy3X2dTl5z5q7y1l7S6FdTh/bOT9U5x8UKc8DHlR73MoC8DyUlQV32gI
         PYfirZ1mJ9h2Xe1dsRscQ/5SS/XNx4Mg87DB5LtUMn9zst42h0DRirOsWEgYo0SqbITT
         VqLQ==
X-Gm-Message-State: APuU4Z9pD5gmDRrvW497dGg7gD9P17qVy7V2dVwZDvdCjcbNhhih0K/Z
	E9uxhwpd1WWwDgt2fUD5ZO5NFLiztQykvkedPMTUk/58WfoIjhKslCgm7j/dGg==
X-Gm-Gg: AZFdTZcOK+dLFucDWRuAWRc36pKhNw/cSGWNaPn8NupoaySVTi8HqQKu8XNa9+G887d
	nmgu1RPp2b2JlvHhOJWaEd/O++bVXJqZQlu3hj8Nn0ew5B1mYpR3a6KGNDttUmk9uSmuShQqQAP
	9xQRKzWk0/7svck9RPn/T90FXfsK2z+a18bfQapTrnpLmYFpFSXQJwLol6hFKqdV0ps4OeXEyPK
	X8rizWoPrnfmw1MEw4GLEESWVPmvfKDhUK3AQKyzcDQPTDWEEuUacqmzvrgzkB7Dw95bJ15NRLD
	nkRRCWaRYGW4xTQC47Ih1vY4E9H0IidpuaR/8Ayj6M06f/+gz4Ncpb/pLkTT06S1njCU/UpKLPe
	BvWqKvVGZzqAxPPxUK5/trpbX9M3CgBj3kj9bn+koQG5xmi0MZWXiV4TfhvRIs/tVPRQQ7GLN9D
	iaLyRSqEXCigawceNQw/lBFIjrCN0JfpCQqSpwZN45dDILUBEQAIFKA05mUE/X8t48XDUKQR7rE
	EdzmspVgPU3cxs+CDj8i8h2wNnlMT2qXLEN2Lnjwo3JhZpMTL44zPDRwVyhuPKNqeoK0vkIZirk
	OFjHksI0Trj26CjLTHbQAmLH/3kp69h/QXgj2If3pg+rYrQL06jyUOCf99QqaX2owMYYaTNOYQf
	aMY9aPDgDz7l+k4b4+3UXVbcpvnO6G9UpYHR0kg==
X-Received: by 2002:a17:90b:2c87:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b41c911819mr30554263a91.25.1796017376091;
        Sun, 29 Nov 2026 21:42:56 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:55 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/8] Input: adi - simplify device name formatting
Date: Sun, 29 Nov 2026 21:42:42 -0800
Message-ID: <20261130054245.2215181-6-dmitry.torokhov@gmail.com>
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

Currently adi_init_input() formats the device name in two steps through
a temporary stack buffer, passing the model name string as a non-literal
format argument and mistakenly bounding that buffer with the physical
path length constant instead of the buffer's own size.

Set the unknown-model entry's name to NULL and format directly into the
device name buffer using literal format strings based on whether a
model name is present, removing the intermediate stack buffer while
preserving the resulting device names.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index a016a73cca27..34febfc54ae3 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -96,7 +96,7 @@ static const struct adi_model adi_models[] = {
 	[ADI_ID_WMED3D] = ADI_MODEL("WingMan Extreme Digital 3D", adi_wmed3d_abs, adi_wmed3d_key),
 	[ADI_ID_WGPE] = ADI_MODEL("WingMan GamePad Extreme", adi_wmgpe_abs, adi_wmgpe_key),
 	[ADI_ID_WGP_USB] = ADI_MODEL("WingMan GamePad USB", adi_wmgpe_abs, adi_wmgpe_key),
-	[ADI_ID_MAX] = ADI_MODEL("Unknown Device %#x", adi_wmi_abs, adi_wmi_key),
+	[ADI_ID_MAX] = ADI_MODEL(NULL, adi_wmi_abs, adi_wmi_key),
 };
 
 /*
@@ -454,15 +454,19 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 static int adi_init_input(struct adi *adi, struct adi_port *port, int half)
 {
 	struct input_dev *input_dev;
-	char buf[ADI_MAX_NAME_LENGTH];
 	int i;
 
 	adi->dev = input_dev = input_allocate_device();
 	if (!input_dev)
 		return -ENOMEM;
 
-	snprintf(buf, ADI_MAX_PHYS_LENGTH, adi->model->name, adi->id);
-	scnprintf(adi->name, ADI_MAX_NAME_LENGTH, "Logitech %s [%s]", buf, adi->cname);
+	if (adi->model->name)
+		scnprintf(adi->name, sizeof(adi->name),
+			  "Logitech %s [%s]", adi->model->name, adi->cname);
+	else
+		scnprintf(adi->name, sizeof(adi->name),
+			  "Logitech Unknown Device %#x [%s]",
+			  adi->id, adi->cname);
 	snprintf(adi->phys, ADI_MAX_PHYS_LENGTH, "%s/input%d", port->gameport->phys, half);
 
 	input_dev->name = adi->name;
-- 
2.56.1.839.g22a8290db9-goog

