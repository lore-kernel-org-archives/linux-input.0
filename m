Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354017;
	b=WTbJpJFwrKulbaQr8k2ZGXUmwiLeRlAQ3eQCG8OIQ8PRJ2iIpbtXOI89VzVM7uAjxDPO
	 jHJMp3CaYhkvP1zzRGLvaBHGilHBtqDa/qemnEhshjpwFke9+UKpJJRg8ljWXjkDULgTI
	 bavV9VCVfu55MM5cBzeTEr8FIfmvVbmklhYHRZsR9DXP1rYkMQWLIDa8W9i11BMWV/0lq
	 TS2TadTFEOx1R59+WmuC28mQmyPmJcpZsMaiFwrSvFivyvJjU3ynilxNJHhCEHQSTXhf5
	 5ZaTMsyKeVIMGWwEaNwNirwWCUr0KXe44+Mc5K4S0OwRT9pilO9e0LHWQWbrcQ3fcWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354017;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/v2v2vTihAOivLrnkdu0hDubjsTJxLfNZB1AKd5jE2U=;
	b=bbCPzkVwCcCyCNxGG/O3QIphBcCrWLzaKuU2wMf/gm356U5fHp5oPGy1ZAIF8xdUBBux
	 m4bFd63cmhCiP9v4AMBatJXUktjfoEvnEhVcVLYP/pfLheAeHvansMqcqcr3aMMdHo+dR
	 gs5HYY7pztM9NlvbjmiMjIqrX4u3sXRGaBU/xBMbWi+0G1iXmuDvN+bw7LNBj40RH/7yu
	 u/DyAfNTq57e5YozXQ5UkyxG9OYsiF0UXsDEC56k6FZVhr/NUwic5JFEBh4RnI05/Y8q/
	 4p83c3h4K6HfuFCQM5NEkrDq+Lz4RuJjUciheM2nE4WlVL/bsoLOgyWe9ybr6b0WD/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kgDoKiX0;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE36606A32C;
	Fri,  4 Dec 2026 03:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE36606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kgDoKiX0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/v
	2v2vTihAOivLrnkdu0hDubjsTJxLfNZB1AKd5jE2U=; b=kgDoKiX0uxtDDK2Vf2
	xFov7fjTAOA/eUUhK98RUEXeAA55PhZx7bUooeGV5uuSwWR2+eYumkYxVl0FBj97
	b2j5EzCxvJd3QAbxb2EPTnkmKIXrPf2nvZ3Pe4G8qp3cXqR5P61Wc3sFQblNSSOL
	x2GgiwzkIi6dAH/FQzLmoogvo=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H+LbLxJrwbC_NA--.19642S2;
	Fri, 04 Dec 2026 11:13:32 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] Input: cyapa - serialize firmware update and input unregister
Date: Fri,  4 Dec 2026 11:13:31 +0800
Message-ID: <20261204031331.1758678-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3H+LbLxJrwbC_NA--.19642S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw17KFy5Cw1UZF4xZF48tFb_yoW5WFy3pr
	W5Wayjkr17t3y0q3sFyr4UZFWxKwn7KayYkrWkJ3WxAF45tryF9r98Ja4xCFyUJr98Cr4j
	qF4kC3y5ua1UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jlNtsUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RxismsSL9yZLgAA3c

cyapa_update_fw_store() checks, unregisters, and clears cyapa->input
before acquiring state_sync_lock. Because kernfs only serializes writes
per open file handle, two concurrent writes to update_fw on separate file
descriptors can both observe a non-NULL cyapa->input and call
input_unregister_device() twice on the same input_dev.

Calling input_unregister_device() while holding state_sync_lock would
deadlock against cyapa_close() and invert lock ordering with
input->mutex. Add a dedicated update_fw_lock mutex to serialize
cyapa_update_fw_store() around unregistering cyapa->input and the
subsequent state_sync_lock-protected firmware update and reinitialization.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: c806b0b84d20 ("Input: cyapa - add sysfs interfaces support in the cyapa driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/input/mouse/cyapa.h | 2 ++
 drivers/input/mouse/cyapa.c | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/drivers/input/mouse/cyapa.h b/drivers/input/mouse/cyapa.h
index ce951fe4516a..7e2b0712bb98 100644
--- a/drivers/input/mouse/cyapa.h
+++ b/drivers/input/mouse/cyapa.h
@@ -377,6 +377,8 @@ struct cyapa {
 	 * to sync and wait other interface and detecting are done or ready.
 	 */
 	struct mutex state_sync_lock;
+	/* Serializes firmware update and input_unregister_device() */
+	struct mutex update_fw_lock;
 
 	const struct cyapa_dev_ops *ops;
 
diff --git a/drivers/input/mouse/cyapa.c b/drivers/input/mouse/cyapa.c
index c086d28f1412..24b4bcd33837 100644
--- a/drivers/input/mouse/cyapa.c
+++ b/drivers/input/mouse/cyapa.c
@@ -592,6 +592,7 @@ static int cyapa_initialize(struct cyapa *cyapa)
 	cyapa->state = CYAPA_STATE_NO_DEVICE;
 	cyapa->gen = CYAPA_GEN_UNKNOWN;
 	mutex_init(&cyapa->state_sync_lock);
+	mutex_init(&cyapa->update_fw_lock);
 
 	/*
 	 * Set to hard code default, they will be updated with trackpad set
@@ -1087,6 +1088,10 @@ static ssize_t cyapa_update_fw_store(struct device *dev,
 	else
 		fw_name[count] = '\0';
 
+	error = mutex_lock_interruptible(&cyapa->update_fw_lock);
+	if (error)
+		return error;
+
 	if (cyapa->input) {
 		/*
 		 * Force the input device to be registered after the firmware
@@ -1104,6 +1109,7 @@ static ssize_t cyapa_update_fw_store(struct device *dev,
 		 * previous state just as it entered fw update entrance.
 		 */
 		cyapa_reinitialize(cyapa);
+		mutex_unlock(&cyapa->update_fw_lock);
 		return error;
 	}
 
@@ -1124,6 +1130,7 @@ static ssize_t cyapa_update_fw_store(struct device *dev,
 	}
 
 	mutex_unlock(&cyapa->state_sync_lock);
+	mutex_unlock(&cyapa->update_fw_lock);
 
 	return error ? error : count;
 }

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

