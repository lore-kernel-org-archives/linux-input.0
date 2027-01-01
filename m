Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822924;
	b=ruj0Y1YSofQCEjHBzAycRDNK4cURiRLfRSa7A1TA/xV8dR3NdI8S0X1RgI9k7EtLNuOc
	 qTkucUgfKaKUv8opA1wgS6XLhfkh++hEfr5LxUtS4/N6IxrOyiMnIyXo6y8rstJ25yTqj
	 0Mm87JdyG5DPysTjIMsQkVwYxKCG2zalQ5bPHB3Ybm6U+jid6n6JP+RPHzew0L44gdwM9
	 TVrnUz9lbP9Z3fvAk8GN4uwr0UJ8RiowEN2HjZf4bWGEAntO7pB+Y0pry4kQN4to7zuEt
	 JsGsCLJ0qMHQXMz3fLgW/jpbPh3ECkw9JZRCFqJ6hf/bAmlhPTja/I1kjgbVQljkOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
	b=2KDE4fmk/XP/L80bWmDyPNjW96klGGeiN+dmf4Xhx5kmj78RONNoSBflHg8BrbOzWG9I
	 4+i0luECwCA5FYyIXTFCyFuU5J3jXmHH7fwGOggEDmbShUY2+PYSC/KwHSSorRO9mHTQo
	 WzR2akB5yRT2Qsghj7mjdVN0eScnVY/E5NFhcJcEtqqJ9V7FagPPmSAEAjonn9oN60F2Z
	 yWnW25kqYMGd/EnNm91ZHy3M8Y+fkbmSOIzNSyMLH+5S95FslKZuxTNrSnEcHxOI24X5b
	 asYs+b9MkHsFo7XUcULiOujuOfnK5w6re+NtY1e6+WOY82WJGf2MS8zk5ErlrPO7nmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsP5bkR9;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD10606A685
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 17:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD10606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsP5bkR9
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so9665615e9.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 09:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798822922; x=1799427722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
        b=vsP5bkR9UQzI2T1IIN5KY4MBxdeo+Q+IaAFSMvfMuS/kYMv+1oAipidw0MHnNnjAO7
         afL29fXo4xGZHYQkHMmmFFGvlh4T3KSawSZ/zkKsjLG88blN4NMNrDIfqqKPynVdA+EM
         u+Zpj141j9QLErJ/fW8Br0+6/b/2aoE3FRxrfD6URW9aSSA+FOilyCgqWQGtXJyiQGi8
         4cQJ8qgPI/91rpcWbJIVw12FmN6tqvkKn2cPgTXntVdxG3lQGuKC7CYwZmo8EXDGfD/u
         xMKHFIFRrlXX/QlZ51QaIJnUxgTqWLda9IzX1kfzMiv8eqPVMx4c9KV1cr0svmK5D/BB
         PSrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798822922; x=1799427722;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dVhIJOwnrc35ORrgq3+EwVnm0B9l5PNx5Dv2CC7rrt0=;
        b=WsRcdszBrW8bB2iO6iph7s4nBmGSx765aV07icthwoleRXiWW8bSm/nVZ/hGdjkYtt
         KX5MMf0puCZpi0B1HfuxUw+HOAD4G6AnUTgVrKt1/ytRRDHd8ndDbmD/1cLwTGLt6Izo
         JHrnhGkl53fOlEdzLXqAGquEna52ni8Xz4o1oCCueAofJBlywFLBOj/ZJ+YOJ/sna8Hl
         sGJ1bgoTcjUXqtmMnUe+QvxcJs0Eu8SS+XfRxbJhdLzTj5KPxorKznJ+wbG/h3A93wo1
         La5UFefuFUsfskYyUff9SX0FTNVBP5SWPT8h6Kf0pMrEQM9C8RvcL8fp2FlyuZyoyjUh
         tj+w==
X-Forwarded-Encrypted: i=1; AL+hErEW9rrUdENcNwPdEJxMYhP0puKg64VLwCAIuhvLQEFiWClZxeFUMzMDERGP2QGoF2zNE0W+HlNqSyQ9yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRV3edfg8Y/TXjOcKZ2pb/yqcpvR7gECqJVquHCIwYsKE7jRoD
	sOGppiIyLRy7fWaojjVhpNuheOuCwPAwFCbBtQr8WkRDAFFHG/1LKksT
X-Gm-Gg: AZFdTZcFcT+fjrL/WZyyrCvCBkazW0CoU3AWC3r0Vqid1DiHAlwpZh2/+OoE7Sb1+Xf
	gCII3c4nKCrBHifNv/xUVG8wfBptc9yd6OITjh90K/NQ6Og+rzxb1t/capdegs3y/MLF1xJwnxr
	QWqZaTjumQtVJd7dTpyAlD72YpOMtmVXj0WrU9R6TFfXra4l3DtD4RhTwlXIPnB8MV6sIv9oVF1
	AueSoto71CQmrL6cecClyCDxZIAbLIoVjDE1KTF1K6KdcS84OoFK+QY/E20JtJSb7UJGIaDC761
	i9Soj4BiCRAYwFBuUlX6TPuUrGKjyEO7qpZjzb3olTqIvBz9rpZhZO9g37ycuL8/NXeI+sf6QnV
	kHFqUdxyJXvf8Fme3VzuoysKDft/exVYCGqGZ0tHv9w0azueCxRmh+Ss8xd4TUfdeUkkWXfxgiq
	5+w0G5sHsWsM73KbDpeUa7VTNEfXVx5VYhekdK1looA3r2Rc+ZPSaKB89dJhY9bZsREbXPiITFI
	sLPYz3iqTtl0lAvqiAmUUISkrt/kegGQ74HfskxyADHLiEVCIGQdvRqBKlGkOsyk3BmwNdG5x4s
	Gib6vqA1tgt5ejB9pAenT0G+3pUO+oUoOzz5TD+7tlcQHtjPDKRqVmpe9TqNwtHLqfNoLsLAjGV
	vBE3OEXMd3qmNxyjWNTw64z8aB14qQbDJyvNVi4oLc2K+Vuf2OA==
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr336826835e9.28.1798822922028;
        Fri, 01 Jan 2027 09:02:02 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm701586285e9.10.2027.01.01.09.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:02:01 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v7 2/5] HID: logitech-hidpp: skip touch reports without an available MT slot
Date: Fri,  1 Jan 2027 18:01:55 +0100
Message-ID: <20270101170158.143198-3-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101170158.143198-1-dmitriy.geels@gmail.com>
References: <20270101170158.143198-1-dmitriy.geels@gmail.com>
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

If a new contact ID arrives while all slots are occupied, the slot
lookup returns -1. Selecting an invalid slot leaves the previous slot
selected, so further events could update an unrelated contact.

Skip this contact and let frame synchronization retire unused slots.

This is an AI-assisted patch.

Fixes: 2f31c5252910 ("HID: Introduce hidpp, a module to handle Logitech hid++ devices")
Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 545faf334bb3..d911f431b514 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2998,6 +2998,8 @@ static void wtp_touch_event(struct hidpp_device *hidpp,
 		return;
 
 	slot = input_mt_get_slot_by_key(hidpp->input, touch_report->finger_id);
+	if (slot < 0)
+		return;
 
 	input_mt_slot(hidpp->input, slot);
 	input_mt_report_slot_state(hidpp->input, MT_TOOL_FINGER,
-- 
2.98.0

