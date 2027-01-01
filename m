Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812559;
	b=ebmrxcXd8vRCNSm62hR/ry2Pf2Hz+duksb1M55gVjjQLfdDb6vFBz3o8pDKEPLrwURzo
	 YyWpduRmZjQoEkAkOdb5ohZ7HFJCXsYan6zs/CO364Sc7jv4ExXLrhQ2Q4cGYF8jmqDa8
	 egnaYaxhlpDYK0VkHEr/ZdJonotGERDvcpAcMrKJsc0/Wtx2C6CJ6FfH9nRwlt+MtvT80
	 OkexlTLY/nEYBCt3Ued3AucaxH8df0YwsEH+gm0z+j0ixQRMoAA+eSsUWeHR2OQXvf38U
	 fKqKXvFilrernRQvi8zAN8cmAuDS3YQyG4Qxxxqa+UatfCB4c5ywQb+u+g6IpvJX6vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cfDBS7CLIROsF1eWR7RjRMtoQIlA7Bzhtv8lBtB1u9k=;
	b=Yr/M0fK+gMlAdOxyXeG3NVEpaBbl7uoF/Sdyc61YiYN5qMmt5A0zLRBYOS11yr6nKSUM
	 NQolO4qbRO6rOS8W1B7OgRpkuXnWv/UJpCp0ZIHHxOGz82qdAchnft8YpzH63gyox4Y5D
	 c7rG+oqiC/wNpb2KdB9qFxBkIiQOdY2ltR2G8XUrDiW7O5m96UR+tDQUXV3JDqleiTzrR
	 +xRz9G9vW5IhxI6Gj/ATBeDvddg0Lk2AVKquP88N/U8m5dSYVPo3dZPyHWs+Uhz5SBqBZ
	 g1fgWX5tN4+bb29k88HltYaW6ngv99ULZ/fDsXZ/R+2DMMzUNKCmtoqlFt3E+IWrzJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzPQmVt3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A41606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzPQmVt3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so74333425e9.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 06:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812557; x=1799417357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfDBS7CLIROsF1eWR7RjRMtoQIlA7Bzhtv8lBtB1u9k=;
        b=xzPQmVt3XiXKBSk+bR69XCJ4X0UUaDi9eaaL6A8CdM/zOZ1L3JeWu61YvNgoqeBVfU
         oYhI0hYLRlipOacPnsJ0Egho7I2vl6dxcoRLfk8G9mmf9/kp2CWnuFGzezTlVdiNC8kf
         IYZBUWsiF4oOiIB4CUkyD2A+0kWYOi9mGXrJYYpScOYu1lnqlDSknNS0Vml2IbuIMnXy
         J1o6OGppyEMaBi/Ly2imYVQjSPDaZD1p5hw9CHyiyU241WyAE4KVgtdOFYUE4v0sjHs+
         4aDhIDlKXxN1KAval41puv/2VQDpiKoSu4lPXKNaInnhml98JMdvOurVlCqWAQ4lKu0w
         s/pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812557; x=1799417357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cfDBS7CLIROsF1eWR7RjRMtoQIlA7Bzhtv8lBtB1u9k=;
        b=TPTzUsDWKjRtYN09O8QXqr+adG9TqmMPelwEdrSWq5G6B0zlQle3yOUywDLk1bkGGh
         Pwm5DON4r55CP42RnGg6JYp+vcO+3VtlyV+XDzXMqvBPcYcGDgtv8kFjbk+fVQx6Oc5C
         DZSrYhvOKW/ItL/VSjSO1oHKGlpka2jTzxnK36fY/dj+MtY9/cfvDgztLOipLSgRZ/SR
         HFCN/Sr1LXsfVDcrnZT4A+OAAXm4Tc5FC56PcvKJx5OrfwFAjV4KZLfHve6MXK6UVMVJ
         WGyIRXZyZ/+i1oGL/BLYtij499/7HFttrvOfDHKbKGqQDwDQ4SUMbwGNoYadHTlwo36F
         a8oQ==
X-Forwarded-Encrypted: i=1; AL+hErEnj5RcofUSucoCa4qdxIU+7/F3+iH8xvYXrQJf0ui68Q6hZjXxim0+nR6NTnMbpegjrFVv9qUoOrp63w==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ymXME/oEBLWxDx2K4zceM8q07cgW5dzZoUMrREUqPZwjJQb3
	N/vi0SDXEZnEKLXSA1MWdszW/yaoCvZr+G/8+1lkVOx8VKP+7741yNMPQTOlLZ/eI6M=
X-Gm-Gg: AZFdTZdIqIDjvptHTbFcRAO9Uy9L5qhgl7E4dzwG+tA2YZBSfEo/zPr0EpT5s+XgDHX
	sFJTSzW7xE9CVG6jJffFcW5tiFCX88rbNgms9O3LhQDWteQ3eSErBjyFsDZ4FkNPLqZSYLwbhYY
	OraAyD52tAJheRlikdBWEIC2P+qkhv99iegVaaRdk8YOLwj0wBofKacVU7lZPrkKdme3F82bjlE
	hXhJtu7EBsgHInKTUth8n5200JaC8nj23pYC+U6vkzvWDrkzPlj4QGq7KFSaiaDpl6hfy1h9tJe
	M72QfrbWFQD13WdYZKPyyFZuU7Z22bAKOx/gdu+4KtInnq0xfb4ZziflD2/kssVpb1JvC1+o6/P
	KuzoWCVYEu61kzv+fM+YfeA4DVmE9Onohg4gvjLQiPcnxxJh+IfhNw6O1y3kkR/6MEsBh+KnCkP
	M/9i/YdIF6qOcfnpwu96ArTH8v7TsHF8xCK9I4AP94Yi2+kEyRnQySWQ4upmhefj+E8UNQFS9v6
	rq72vCNvPpHCBO8rg9FYTBSF/cqS7xlMiLwWf9OeBYji+PPpm8MeDNgYLNuJO9JDFaTKpXKreu3
	5b556yxPUaW4SIUQMtKEpFpMr0Hgn6a4mWZUULnu4EMuWeGw4HvM+0EgdlkUkiX+aZM1NdrkiUB
	bb0lQbr6wWO7MKi1k+sNU78r+2eI=
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdcf891506mr498753235e9.6.1798812557398;
        Fri, 01 Jan 2027 06:09:17 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm692539475e9.10.2027.01.01.06.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:09:15 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	Dmitriy Geels <dmitriy.geels@gmail.com>
Subject: [PATCH v5 2/3] HID: logitech-hidpp: skip touch reports without an available MT slot
Date: Fri,  1 Jan 2027 15:09:10 +0100
Message-ID: <20270101140911.72570-3-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101140911.72570-1-dmitriy.geels@gmail.com>
References: <20270101140911.72570-1-dmitriy.geels@gmail.com>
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

