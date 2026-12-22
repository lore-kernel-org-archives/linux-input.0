Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928824;
	b=v1XbuTSoNfVc6J0NUrueiXms9AGLwR2k4n9XTbJIjwsFbXoONDuav/QoxJ+m6pSR8TOo
	 9JZQ4J2M/T9vMu9DAsHQd0AltWyAPutYFv8IPf+Bl4E401z0R92xkSs4Cn5TJxPgnVEQ2
	 WLg1JSF+GCJOwKBGboYhhoV9AH8XCg2dGxgOBiyEiLO2xbyQ5xTo5jc5nIgUycknkE2jY
	 JjvTITM3Fw2RRT37EyP66nrUD6L/2anE/dA6MAN8M+ELMa565j506feHXjtta4+M9ERrL
	 fjCdua3kkwiqxTa+/dPwR6hXDuAh1jVsdGYu9nlIfaIXagRvRBVc+iRHeP9xqj5hkfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928824;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FSIk+mht/Gn8h2V/IJLn/CKzJLJvPyHcLtFgiIzvbhc=;
	b=B3PvGpPY4vDYK9AB+NN/1MiBRf2cbbGHCbTeZbG6LfyGOBOZeuwmqgkJ45zukTzz+jou
	 XJy4rBi5GgbCEN3rUKiNksr+ULX+jR/bOhZ3WSl6rC0HxddHkk+zrELioMuECq4OTrWv8
	 rXxVFcJBRDO8kYIy0L9Pgw3XmiFs3uULjsqeWSpoNaZ7e8ftM5Ggv3Vp/179GGdNiA+v1
	 NQMm4uyiROZIYKA5o594VdTOndBTdfB6pa35JHeXz99SvCUuqFbb2A3eeB24gUNK1vcRu
	 aZpxPany/NdExxG7ymCDr1keIaLo5c28vU97qS2qZhrkDHL43Jri5YOv4tONi763TFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lE6hgwMI;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2F6606A339;
	Tue, 22 Dec 2026 08:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2F6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lE6hgwMI
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928814; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=FSIk+mht/Gn8h2V/IJLn/CKzJLJvPyHcLtFgiIzvbhc=;
	b=lE6hgwMI8Hb+8L9CMNAcjbILDjprKlL+Xiv69zwvSC2DbsabY9d821lZHm8fN5ec6EcJBh9E6bUfSom6pveZTsfNmwvqR4LgMpAPXF+EJ0Vp+9fdOvs33jXBaYmXxwjL/T9nzUrxQAmJPATUHMnT5srDEos0hhiCo4LY4OnEAIE=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.373839|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00260076-9.51555e-05-0.997304;FP=14210207253976116602|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kTZzH.f_1797928813;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTZzH.f_1797928813 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:14 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Nick Dyer <nick@shmanahar.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] Input: atmel_mxt_ts - reject a T5 object that has no message size
Date: Tue, 22 Dec 2026 16:40:13 +0800
Message-ID: <20261222084013.895547-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

T5_msg_size is derived from the device-reported T5 object size. A one-
byte T5 object yields T5_msg_size = 0, and kcalloc(max_reportid, 0)
returns ZERO_SIZE_PTR instead of NULL. The interrupt path then writes
message data into msg_buf[0] and beyond.

Reject the object table when max_reportid or T5_msg_size is zero.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 9d8dc3e529a1 ("Input: atmel_mxt_ts - implement T44 message handling")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/input/touchscreen/atmel_mxt_ts.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/input/touchscreen/atmel_mxt_ts.c b/drivers/input/touchscreen/atmel_mxt_ts.c
index 35b7eaf12ae8..1cccd43ca304 100644
--- a/drivers/input/touchscreen/atmel_mxt_ts.c
+++ b/drivers/input/touchscreen/atmel_mxt_ts.c
@@ -1833,6 +1833,11 @@ static int mxt_parse_object_table(struct mxt_data *data,
 		return -EINVAL;
 	}
 
+	if (!data->max_reportid || !data->T5_msg_size) {
+		dev_err(&client->dev, "Invalid T5 message object\n");
+		return -EINVAL;
+	}
+
 	data->msg_buf = kcalloc(data->max_reportid,
 				data->T5_msg_size, GFP_KERNEL);
 	if (!data->msg_buf)
-- 
2.50.1

