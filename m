Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736583;
	b=d4/o5F0zzvMSNwLRpGNino2uTLRIFccVSUNbZ6n8/qzqHYgbfjtphDY3rzCC8bs9nAuv
	 3VvB1JQCN8u5z5WM7HSAIm/hgWAE01RTNxqELvmmtPcWoyC97Vk4XETBbEq7OCfZjagPD
	 xY81pHNWHUHVEZeXZtIrIwAkvSxPuN0tkfv/poYyANOyE0pye7TRY5sujBOAAYvUk1PpG
	 0Cjn/1fIvz0bSci1K+tkg11fOVpksqLgMQdA0p2BDFEszvSBhBiHBBZMDEVP8cGGWLp8R
	 NGuGnqOUHMlnS22ZqWKXX+diPDu5fuEKLab6xDONE6+3MvduQj6B+JViximvSLHx1fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=biEUFO9KjHO4C6HUuDDxbc3eHNUrfJfIa/ro37uH9T8=;
	b=WLTmEJRQVzHW0F3OTjGqQcGvNEDoyHUw9qxZyiW2klra4KVh8ovvKcgzUkFN+We1wxGe
	 8uRqyvxiVV8oxrabYGqg1ASa/KPc7Tn0lWkSKwsQH15HP35m6XGfIIBz3cbxJLOac8pqx
	 n5y8ER+oT2GDE+btZ5qz+QDwUPUTH+iX1IKoWnuMUmil0jMMcDlJ3eK2oBeplQJ/7y7wr
	 wxlmnb3GmdcIdrUgnAzbau4yJq9aOrpVy8woJ5y9o6ymqWMczHJEIjWc3SMAyB2dH3iNz
	 7rR+Mn+1m+Nr33pCXOjomEjnjrNndJu8/8RwMK/Ce/zMcn8ZZII5tJC1DHDM8DVOyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAwxqoKI;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342B3606A683
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 17:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAwxqoKI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so53267025e9.1
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 09:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736580; x=1799341380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=biEUFO9KjHO4C6HUuDDxbc3eHNUrfJfIa/ro37uH9T8=;
        b=gAwxqoKIbQnPySokhvvPPO66BsrXJtR62eqPK33rnb+6i0vvJ2O2mQ6qdWhxZpfRUz
         nCi6FLUga5/+WUoGQkL2bC3jHsholvXKwgD1cUHvemniGBu+rQCmtcbUc48qYn8BsRqp
         B/QC8T1wSEB7AJI2ZY4EnSWozZ1gTmTXLtBhcPYLsczjO9+jPr31PRt+v2pnJ0N0CKDr
         fjca7mS0C+42esIX3HsUHLntkid9UjZPEKBEtlxZ+ds3ACHIL7Jj9JwwOWW8k52CBwhX
         NqI/wGsZ6H70aSsTKd+i9pgMFHcwGjidPWIgJ30OT9LgM4dGq2wfk3pMQw2EwnLJSiKG
         kjqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736580; x=1799341380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=biEUFO9KjHO4C6HUuDDxbc3eHNUrfJfIa/ro37uH9T8=;
        b=l41SXn/vFjp2tcnPVHAOHpuYX4AkH9nANmVozuuD7Qup8NhoWjGCkLG3yKRSSg/H9E
         jrJT9ltQCzRdBs+LbBW0O7FP2HjMs8ZwIsCQRaXjy8iB67u03NIFdmWqGlEfjXhLF3Dj
         z29k8cnHXVK0NB08OBD6KH9rnFEdpgycIza7PQhbXpYGiuWa1FJDritdxUzc4lw/WGDV
         uwpQ7DjGWjtkG4I2PKWzH2Yig8+mH/3uv641jIt79hmdnD+cYOiYzG+DC8Zm9qilKxJU
         gxMIvmV4A0pKajHl234j+qZIjqgR5A/A+diYMQkfMBQfCqWX+gWM5PJtgWBhebIkvtKu
         J8Ug==
X-Gm-Message-State: AB4q+uGKLnHBiqwMZhpgYkjA7960wYBiQ0r35VrgpcNLNGVekpFjH5hN
	BhUMA47/3q6xhrW1z5MbISsHWl8B/EtyPpAlTVXg2xgdLs9r8ISNi+SE
X-Gm-Gg: AZFdTZfCDCpolzwBKV/gTvBRoiIilR4OJ/H1jaEbji89N1XZ8p4wJl8f0PqyfcWiU8k
	ddkI2fiAHu4T8O7npfF6g9fZqDXIXz/wgRl21rT9Ah/MC3g6PT8iaoh8hzXHIfa5RM6DB1knFX+
	SEp2kYMpjhzgsmkTa5Sn05/oMjGYntwhghyTQhwVMY4umizyFhNi8VmLqpLGqusLB9gZ4PakSVX
	ottruA8Kz1EFsV2GVLmyymJSPm1WPoQN2bHam8EEWPRqDqRXHnQ7zwXcVlXVqZYrYcjstcKLpyD
	WjfIm4KwE92ZrfmUT22B2MIf8P5ACHPSX4gLxo+NYvj9JHdl5jJMWvVtvYpJs6HuoStpGsyDaQD
	VnLJx7qWpxJL8c3JLHrsH6lM+nNTxEha8UW8QakJj3HyryXOj0q+RwAQzlG8sToPHLUi0gGkdU/
	OqOw+IuQlDnMIP4yxJk6PpmEENYSwKWGIX//PFVupAQPXtHxk7tuR+3U+bZU8WS0flzBc/PwDUY
	V3y3LoMEr9A5lIWU3OXG5xfT8kSPNEOzzJlVoP9Uv1ZEVYSnmZF48IeK2k90TJYeKOV2CWa6Si6
	I7tFWE1G7gi6IsvIIp7jTgl8tPEnJ4OteXshaglKzGZfjvHd7g/oS0KNkQZftJRzzMiTa6DExlL
	BfMuTa/denzM30Zmr6xDL+fU6NGWIWtDFy0tYtIM/+kQCc/2+D2j45w2DhYXj7SOX6j/M8396LI
	NXuE3eoI6sGNA1czzNX6Z1RyY=
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr467399425e9.3.1798736580265;
        Thu, 31 Dec 2026 09:03:00 -0800 (PST)
Received: from lentagoniste ([2a01:e0a:d30:80d0:d4d7:dcd6:d4aa:c385])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm587134295e9.0.2026.12.31.09.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:03:00 -0800 (PST)
From: Julien Barbot <julien.barbot@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vi@endrift.com,
	Julien Barbot <julien.barbot@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: xpad - add support for SCUF Valor Wired Controller
Date: Thu, 31 Dec 2026 18:02:06 +0100
Message-ID: <20261231170206.3133-1-julien.barbot@gmail.com>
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
Content-Transfer-Encoding: 8bit

The SCUF Valor Wired Controller (1b1c:3a35) uses the Xbox One protocol,
but xpad only matches Corsair's vendor ID for Xbox 360 interfaces, so
no gamepad device is created.

Add the device ID, including its Share button, and add Corsair's vendor
ID to the Xbox One match list.

Tested on Fedora 44 (7.3.11): all buttons, sticks, triggers, rumble and
replug work. After suspend/resume the controller needs a replug or a USB
reset.

This patch was drafted with the help of an AI assistant (Claude). I
reviewed it and tested it on the hardware.

Cc: stable@vger.kernel.org
Signed-off-by: Julien Barbot <julien.barbot@gmail.com>
---

Notes:
    Vicki: the xbox_gip v7 device table also lacks Corsair's vendor ID
    (0x1b1c), so this controller would stop working if Xbox One support moves
    out of xpad.

 drivers/input/joystick/xpad.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 06a68f7a9..c945530ad 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -313,6 +313,7 @@ static const struct xpad_device {
 	{ 0x1a86, 0xe310, "Legion Go S", 0, XTYPE_XBOX360 },
 	{ 0x1b1c, 0x2b1f, "Corsair Novablade Pro (Wired)", 0, XTYPE_XBOX360 },
 	{ 0x1b1c, 0x2b2b, "Corsair Novablade Pro (2.4 GHz Receiver)", 0, XTYPE_XBOX360 },
+	{ 0x1b1c, 0x3a35, "SCUF Valor Wired Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x1bad, 0x0002, "Harmonix Rock Band Guitar", 0, XTYPE_XBOX360 },
 	{ 0x1bad, 0x0003, "Harmonix Rock Band Drumkit", MAP_DPAD_TO_BUTTONS, XTYPE_XBOX360 },
 	{ 0x1bad, 0x0130, "Ion Drum Rocker", MAP_DPAD_TO_BUTTONS, XTYPE_XBOX360 },
@@ -567,6 +568,7 @@ static const struct usb_device_id xpad_table[] = {
 	XPAD_XBOX360_VENDOR(0x1949),		/* Amazon controllers */
 	XPAD_XBOX360_VENDOR(0x1a86),		/* Nanjing Qinheng Microelectronics (WCH) */
 	XPAD_XBOX360_VENDOR(0x1b1c),		/* Corsair controllers */
+	XPAD_XBOXONE_VENDOR(0x1b1c),		/* Corsair controllers */
 	XPAD_XBOX360_VENDOR(0x1bad),		/* Harmonix Rock Band guitar and drums */
 	XPAD_XBOX360_VENDOR(0x1ee9),		/* ZOTAC Technology Limited */
 	XPAD_XBOX360_VENDOR(0x20bc),		/* BETOP wireless dongles */

base-commit: 66636b9305904d97a0bb8ef9bbee2a8619f80947
-- 
2.56.1

