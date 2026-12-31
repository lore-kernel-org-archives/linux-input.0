Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709785;
	b=GFMNz5zHybHysxFMQTTPVajDKL//eIus4TkdFvwKopyed4IDTQJgB0cUQpkcZsMQsBV8
	 mFu19gvOZMwy/AY0+NmREMz3gq+jXbDwU/4ga423nBZN7aAunBH0q9HzLdaKjjbwhKz1X
	 DG0goqPlH4lsLK+1S/pRPQiCk+cI3FkUfqqhCigN+uR614G3BgwQZLOa2IN6PybyULdu3
	 jRJNANfQfqlORUr+Tnrdn47mpzom+Sb+hFIGKS7CXpwqLAV4DSQ8z8FeKyDkjcYrZZZGS
	 2cEQuK7Z2GuQhFkKdFdVwEXaot0SfcxJL8UEU2oJ+yadctWQ30jE282HmEJZNkhB3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709785;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3mS922TzfH9zEanFSkHLc+tZheqBog3nqy9Hbu0tHbQ=;
	b=w/9jYexRpYluRBlrMpv8hCWZLhuHLDuBdXNUeci3J/HXVvXhvJ97Pf6tokug+En9iFbv
	 tqIsuia4SaleXqzFh2H97QSdJO+ULFmdHi1/qzh81qIQDSA4KJxPT5qXhlog2z0YYOHCR
	 0lZn914tdm72+7ujVxFa6NVxufqzKBEnHO8brO34D+DTBh2BdoO+0OcSRFCNkVBZbbVra
	 5+VvLMaB0d4HQetPlSovnwJCi84tBPRBjAkuQ0d+8nHQUHU5Fo6XKDK9GaiithOTNPhr3
	 DCvOm0wtF82DJ+ZUzH6bYjkxyvSa1ukxkKUimPysvpIWWf5nEMi73XKz+jxkr1E5lHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iPf5fwEG;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B05D606A685;
	Thu, 31 Dec 2026 09:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B05D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iPf5fwEG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3m
	S922TzfH9zEanFSkHLc+tZheqBog3nqy9Hbu0tHbQ=; b=iPf5fwEGiDihkdrOHs
	uMJHnVqNOyxEB1rA44IjS/e9RlxQOJ7UeAML4Yuxeynmx9jiZU1a8gC3GyJx3doN
	DJ7LliGBBPb/t24dGn7bhjwdjwHkyCmvnYx9cI/8n60YNLZzqEzZXc+gm/63kF4K
	Xg8EfFymUPQSmx13lbQGiCl8c=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXtiMEIjZr3tsTSg--.33316S2;
	Thu, 31 Dec 2026 17:36:05 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] HID: haptic: destroy workqueue before freeing effect buffers
Date: Thu, 31 Dec 2026 17:36:04 +0800
Message-ID: <20261231093604.2932180-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wDXtiMEIjZr3tsTSg--.33316S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF4DAryfCFy3WFWxKFW8tFb_yoW8Ar4fp3
	yrJrWIyrWUtF1jgayDJw1xJFy29a1Fkry8C34xC3y3WFn8Aayjk3ZxtrWjvFy5ZrWUJrn8
	GFsIq34UW34jyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZ9N-UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3AXxhWs2IgWq4wAA3e

In hid_haptic_destroy(), put_device(&hdev->dev) is called and the
effect structs and report buffers are freed before
destroy_workqueue(haptic->wq) drains queued and running work.

A pending haptic_work_handler() running on haptic->wq can therefore
dereference freed effect/report_buf memory and call into
hid_hw_output_report() or hid_hw_raw_request() on a released hdev,
causing a use-after-free.

Move destroy_workqueue(haptic->wq) to the start of
hid_haptic_destroy() so all in-flight work completes before the hdev
reference is dropped or any effect memory is freed.

Found by LLM-assisted static analysis.
Stress-tested in QEMU via /dev/uhid haptic create/destroy (KASAN +
PROVE_LOCKING, 0 warnings); not tested on real hardware.

Fixes: 344ff3584957 ("HID: haptic: initialize haptic device")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/hid/hid-haptic.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index b7fadfb..f4baceb 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -383,6 +383,9 @@ static void hid_haptic_destroy(struct ff_device *ff)
 	struct hid_device *hdev = haptic->hdev;
 	int r;
 
+	destroy_workqueue(haptic->wq);
+	haptic->wq = NULL;
+
 	if (hdev)
 		put_device(&hdev->dev);
 
@@ -396,9 +399,6 @@ static void hid_haptic_destroy(struct ff_device *ff)
 	}
 	haptic->effect = NULL;
 
-	destroy_workqueue(haptic->wq);
-	haptic->wq = NULL;
-
 	kfree(haptic->duration_map);
 	haptic->duration_map = NULL;
 
-- 
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

