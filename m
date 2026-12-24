Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083286;
	b=veBnaRmzHoRYpC+PlJZY/2YyhCXhDlu4JlmZuYUpZQLM+d0CNA3+q1pHwKWmAlAR6TL9
	 7ix3sfEakUDL6NMzSTjDAFtU3+PQDU5rw6RQl/bn0+P0NN1K/ryBquh6zFNJjhR/DBJJq
	 31q9R3dj9kpdyWAiY+Utn2D//UFHKnKR2DL2eaiO0zpmbu6gq2qjUQsNqsILBQQgmNMGB
	 rHBslEHgMhiF4ZhnqF/IkkfVfaw9Y0rSjgQbH8p+SMMpQKCZ0Dn4luQrwAk3LGkclggyu
	 FNPlozE/suF78x1joOOCqhZq6Cp9lJESGF09oY1OQilHHY/aO+NG5r7yW3K6FvejDXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083286;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=hinc325SFFlMVS4BOXgy1lotAu+sHjoi+et3WcOX/Dk=;
	b=hfIXb9dkcaewlSkrXAzxVYlew1h4+zMydzObDbnUuIxyynB4CrhpTODO85IU0Z7FGtWh
	 I5vsin18CMqh35OophlmLRu2c8mp8hVHgU/zx9XG2412t6ksW7tsVzcaylUVs7uKD7Ey3
	 LrYCGhcp2XuwfWtbENXeNLdbgYpZHiPwULAcgWJ7I+cIPUYp+k9YJPWkwppZDzO7mAXCq
	 qmMqxOnijcsjW780b22lq/StX8Gselk90LerCgI/6HXnJZZmeIEKWKky1bBlrVuiJ8BOx
	 s4f5IVe0f2b90xMybDfgiLTiNsUir+7wNQ2Xzm0WePjAq8XyQ8VrNejVwKbB2A9YAoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=DHrWwCdT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.54
Received: from sender6-of-o54.zoho.com (sender6-of-o54.zoho.com [165.173.180.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444F2606A31A;
	Thu, 24 Dec 2026 03:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=DHrWwCdT
ARC-Seal: i=1; a=rsa-sha256; t=1798083275; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=FwtzWLNn4OnentvMY6CS1H0pgDRm9XZM+fRmLnOzdYbQoHmeHEyzGksBaoSnPKwGK90cS5lGO+7USrptMvJ2Ja9+K7Xnqx+PRv7XqoBM9clmSgQ1xTe6YlHzvF01viiq8MuQcB8JXhZdKPRKAFAvSwZWSfF0cRSfdYX9fnRCdoE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798083275; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hinc325SFFlMVS4BOXgy1lotAu+sHjoi+et3WcOX/Dk=; 
	b=GjeKWEWGU4yi47WT19xUvl7IBs6mOapqE8FhYWQoqkSnGbBgODrOoEnoTROuRQt+6JbFNdRjuhbF16G7CV4vxlZvzYW0QG6dXyk1EsE3qPDkcDF7u2sWF5OfS/hx0O2Z2ifMJPui/OM0LTC98aHnKGYGbN35H35i3vaXWHIo6so=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=DHrWwCdTpPxJX4SzepE7iIL6GxeKZTQHB5LRpjOtaZVRGvGzg1B1L6UodCsNKqtYulc4C7ME/yxscOrt//p13jH01p6/emMPLZhpSA7eiKFSGvCArkzS7A2gftUTk+v7e4pWyJ9w7Qk6BX9xRx1hRywDD94P/Y2ihiTxJb+EW80=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=hinc325SFFlMVS4BOXgy1lotAu+sHjoi+et3WcOX/Dk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798083274556466.68317654476743;
	Wed, 23 Dec 2026 19:34:34 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/4] HID: hp: Request the charging status before the battery level
Date: Wed, 23 Dec 2026 19:34:15 -0800
Message-ID: <20261224033418.3235929-2-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224033418.3235929-1-brian@bmak.me>
References: <20261224033418.3235929-1-brian@bmak.me>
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
X-ZohoMailClient: External

The status of the battery is reported as soon as its level is known, but
the charging status is requested after the level. If the headset is
found while it is charging, its battery can first be reported as
discharging or full, until the charging status arrives.

Request the charging status first, so that it usually arrives before
the level.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hid/hid-hp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index af0ca30bd080..87f6ab9fd5c2 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -143,8 +143,9 @@ static void hp_headset_poll_work(struct work_struct *work)
 		container_of(work, struct hp_headset_device, poll_work.work);
 
 	hp_headset_send_command(drvdata, HYPERX_CMD_GET_CONNECTED);
-	hp_headset_send_command(drvdata, HYPERX_CMD_GET_BATTERY);
+	/* The level makes the status known, so request it last */
 	hp_headset_send_command(drvdata, HYPERX_CMD_GET_CHARGING);
+	hp_headset_send_command(drvdata, HYPERX_CMD_GET_BATTERY);
 
 	schedule_delayed_work(&drvdata->poll_work, msecs_to_jiffies(HYPERX_POLL_INTERVAL_MS));
 }
-- 
2.56.1

