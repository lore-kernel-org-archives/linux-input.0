Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161728;
	b=gup1KMEIy9+WHip5qHqhAILDHHyOA6PCW+wU1GmTmXkULGPJE6Q0HUlp0MfDBh+hLfiw
	 wMhp9yCnySm038N8PKWqWjSJf8ewwE76Z2WcowFCRiqtPEAqSU7WpwJ7Riy9HW99QWrTH
	 gOug0j31fdZoy8Y5zkNVg0kPASJKeG3joFagd47KllBT7Jd+ZkU1d4awgyEmdZ+9eoA2/
	 R3FiMV3pQeqhC1IHafsyd2c8rlCbq0oV9qNGwhb+yONiJNkW5DBVVHvJ6VNvaxJhJApVy
	 p4GpjgCbAJJDXXMICc8r/wxxSAg4nW33r9jI4IM2gQZmz2BFEtRdLdiKpsFHJvC2HyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cg5OvWof6FXxYxyiBTAdqvVxyaSRaNxIMiARJB6DNOw=;
	b=Gk9fahL4rKq2wyIfJSnGWW9qQk1WdVbBnIZir+kZjGs6hq3v+h3vXaRq71shekEx+M3y
	 rSgAOqklFNPA9pplpjznDf4CdujcJx66bsbKV+GP8bLDSRqNLadlxO3LDldV1xd+Xp9mS
	 Mu+dnaYEX/cp6xKL7VXuopWl54Wf3bMwmXmrWeJadGVhMjsc3PBtFMXzcUjxnBsx+qlds
	 du8el8X/QXwD+lj+T9MUptF49llfTzbQwm9RoWtZtV24LwQyLbHwFDJKYAToLphFGOwO9
	 Tr3ad89voE4pQg2oJ7gUzDzi4euESoWikO7ipMg2gvrkFSEyfEqydRM8jXdo2KjC1QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EtfRjuC8;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F47606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 01:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EtfRjuC8
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1939703f8f.3
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 17:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161726; x=1798766526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cg5OvWof6FXxYxyiBTAdqvVxyaSRaNxIMiARJB6DNOw=;
        b=EtfRjuC8vuzfYXEeiybP3oUeWZXJAm1N2Q9g94qMIqdNy1A2rwJC0QkiPmUdHkELz6
         pez1CvxekBanVr0ml+vw7bihpGu8m23usUQv1BUikIKr+KiDf8gZfqv7K7VPIHL0rqjB
         Cc0QknpQZ40EnDI8FNlWMIarU8stjJWCg/L9l8qT6LYwFfirOkWSqunEBhDlc88ym71P
         9LioxNKWR7knA6g08NMdnNfeB4T4u4KU3INiwTERUOXI+/pG2OvusGdsuEBSb1lajzYO
         NrDE3JF8Lg41d0185YoSPOkgWGyUUBVY35e8+qZ/9DnKvf770zVVuP9xzJUAqQ1DH/GG
         j28g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161726; x=1798766526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cg5OvWof6FXxYxyiBTAdqvVxyaSRaNxIMiARJB6DNOw=;
        b=ceQSeJBs6I8rZobIcAi6MIp09gv+zdoR2n82kNBaTJhKe5+XOo/AEeZsOAdwya8ZwE
         I4HFgH9T/OApvnoBiwaYqsqWoxNbJmdRZMSD+UKJfYO1hgjrMI25fSoBYUvmyedx+Dho
         KTrHQrTAXvaweGDvDeum/szycehVWVhTnAMJ58nYpZm4LoVZ0zw54St7MzRoEfUmlIeQ
         fxbclWazRQzcNOwB/cwiXR5cwyjg6t+7K4kcy20Qrtrkiylr0XAAzCm9TvUgH0NyRACY
         7IRa1ULe1zL7AsufYrspmlQY9BIHdsM8AE7IcaNA5WSLug73gdnPKXJlGXoWVaMgd8q+
         j18Q==
X-Gm-Message-State: AB4q+uH/QOhtq1gSCbjh2McgODtAqaH/R/EWjqbWpz2XuCVBC3gfUEbP
	RrCN9XsvWRKplryJBBFJF3bu0dgvVLyGuQt/exYdfeZry5cYUmwNF8Py
X-Gm-Gg: AZFdTZdnLLpjX3ya4brlMM7fBPZ4tVUl/almu6OV5Wi9qhLgYBxCusS7/C2yn34AB4X
	kjSD8kqVtuO4dqd9iSYRGzJEDbb417Qr0Go3xYj169Lukxk+GEHymIE/isIYWO5Zd9NhS30m5iy
	oJMRxtRG1AEU/QIQcn6NiKMze5JTHL2248EGyp3MzhSMvz9w5aQlyYJk6PZuMIOnHRWoVFTOao+
	o0NBHacuk9QznkriLN7dhBo60apvjiOBKB4TmXs3K9orlkVne7wJV1/d2uu475Fl7d+w2Yz+6d/
	bNwhhlKCOBivFq+lur9ZXfk0piKgHHS9jzM1imZy2FggguIvWFsQ22uY/KtGTnaAs13oqcbeWex
	80W1DLgDpKFGlIzn33uYd8HKaEECAWwLO7kuyqwCHSd058lRBHT/yYZ0y7c70qiXs6nW22lEIn1
	62hutfI6HYTZRPMKkDqFuLHsfJFHL2edua4bDajiCHrRsCi+SssZ20OYPVvCrAYOKOQe0+gU2XE
	Sde7+sHiTiT5kD4C1sJvcxYbHmOGDZ3tGOtuQ/U7OJOBJS5QoGDvZm3lErl/EfC/v/ynuG0X0S6
	2SBt2u+RTa65xgiN+keq3kxmAdX2VicGXcvRYIjHZ08+UcudQOaqw7vZ1RzM+cMksHIsZW/yLVK
	U8qFElNo=
X-Received: by 2002:a5d:5f52:0:b0:4f1:5645:637 with SMTP id ffacd0b85a97d-4f156450750mr2324198f8f.5.1798161726187;
        Thu, 24 Dec 2026 17:22:06 -0800 (PST)
Received: from LP-HAITHAM.home ([94.249.48.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm14859175f8f.39.2026.12.24.17.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:22:04 -0800 (PST)
From: Haitham H Titi <ihaith4m@gmail.com>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	ihaith4m@gmail.com
Subject: [PATCH 1/2] HID: hid-oxp: only cancel initialized works in remove
Date: Fri, 25 Dec 2026 04:21:40 +0300
Message-ID: <255365ccd7045c23212a9dc0eed33c2ae0d7d78b.1798161695.git.ihaith4m@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798161695.git.ihaith4m@gmail.com>
References: <cover.1798161695.git.ihaith4m@gmail.com>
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

oxp_hid_remove() cancels all three delayed works, but which of them were
initialized depends on the interface that was probed. Gen 1 devices only
initialize oxp_rgb_queue, gen 2 devices with a hybrid MCU skip it, and
interfaces with any other usage page initialize none of them.

cancel_delayed_work_sync() warns when the work was never initialized, so
removing such an interface triggers:

  WARNING: kernel/workqueue.c:4625 at __flush_work+0xa0/0x310

Cancel only the works that oxp_cfg_probe() set up for the interface.

The problem was found, and the fix written, with the help of Claude Code.

Fixes: abd24922c2a9 ("HID: hid-oxp: use cancel_delayed_work_sync() in remove")
Cc: stable@vger.kernel.org
Signed-off-by: Haitham H Titi <ihaith4m@gmail.com>
---
 drivers/hid/hid-oxp.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-oxp.c b/drivers/hid/hid-oxp.c
index 2b6432f..79dc5f6 100644
--- a/drivers/hid/hid-oxp.c
+++ b/drivers/hid/hid-oxp.c
@@ -1550,11 +1550,26 @@ static int oxp_hid_probe(struct hid_device *hdev,
 	}
 }
 
-static void oxp_hid_remove(struct hid_device *hdev)
+static void oxp_cfg_remove(struct hid_device *hdev, u16 up)
 {
-	cancel_delayed_work_sync(&drvdata.oxp_rgb_queue);
+	/* Gen 2 devices with a hybrid MCU do not set up RGB */
+	if (up != GEN2_USAGE_PAGE || !oxp_hybrid_mcu_device())
+		cancel_delayed_work_sync(&drvdata.oxp_rgb_queue);
+
+	/* The remaining works are only initialized for gen 2 */
+	if (up != GEN2_USAGE_PAGE)
+		return;
+
 	cancel_delayed_work_sync(&drvdata.oxp_btn_queue);
 	cancel_delayed_work_sync(&drvdata.oxp_mcu_init);
+}
+
+static void oxp_hid_remove(struct hid_device *hdev)
+{
+	/* Only set for the configuration interfaces */
+	if (hid_get_drvdata(hdev))
+		oxp_cfg_remove(hdev, get_usage_page(hdev));
+
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 }
-- 
2.47.3

