Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046662;
	b=Z1D082NiAzSfi9oBXp5YCjHVmpI+0NKvLbx791SQAI7eub/MRCqPZRt6mp5XoP/45QyI
	 683cvEfIGnCUD8LZ8jsNYO1LFujx2yo2oJgRn+Hopvy9Ld99IcBD+lU/7aQaQwq68YvKD
	 jDeTBIXs/b/27HlHyL0VfWTmRN5DHeP680d4ERrexL4pSasqRVc1YmZNn2lC/ElVS7WKH
	 RfgY2BEBmUFA6TbEQBecas6CCO71TlKgZZLBqLrd1f3T0ugF50hTdc1zdmIvwD7dXUM44
	 31ibSH2yQLzbo5NAcnJDCpi8kcbmTfo8sLwWWU54BxLheFSpTerm8KUPsDPRfMfqpEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UhFTjSUnqDX1UXVbEcLMovlPCn30QhKXXjeegsx1+xQ=;
	b=QAYiMTiZQIU6zIef1s+YUSN2ACjStjb/x9fqMOVX1thLVXwcxncPWiqvXBbnGKFvgWju
	 BAkvOktnOkG0QgDA/VsG7Q09vmmMNNh2fGRmaGbhiyyTQ7KCStBjS+sRFbYe4UUzQVwSn
	 T1lJpi1nTPxHzaxTw/j4zgQuKlbhcejd4pL6ZONFO6z12MiarRzyu89kYrKeGAkatYD9N
	 sbSMxjQICXgQp6/EtD4qWLjXjRUq6c6mnOzPQkiYx33giY5j53asbwP8nqbAaF1JVB76S
	 qjl48HQS7jOcoiN2hVDMz8L2mR4+gpgrWgMIRf8ErAcSizaJ1Khpbzk/MLRi4eoM+iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OpwTrSef;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5D2606A33D
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 17:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5D2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OpwTrSef
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso18032285e9.3
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 09:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046661; x=1798651461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UhFTjSUnqDX1UXVbEcLMovlPCn30QhKXXjeegsx1+xQ=;
        b=OpwTrSefKRQioEWyRB70Uw9xobSq5DfV+7YclMf1JOeRPWWReSVtYQDj6g9RVeKpz5
         xM6QmLsZsOotuv6MdIKYQKQOnA/SsiatSepjvjs1V9+hsM2Dba8nDaBtk51Ee/ThYRGu
         nvfO5kxoQGQ89Li17SOcd+G9GBKbAQgFkJVyI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046661; x=1798651461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UhFTjSUnqDX1UXVbEcLMovlPCn30QhKXXjeegsx1+xQ=;
        b=mJnH60FPdDW8KOzyqVSpvRtjgxYSaKKfS3gLAU2zTTUhYNosJTNah/qRx/unsvpUCF
         1fzTDTOUCSQW7dn5Gae0y+L0MtW/f3heZ8jEDuuvxdW17mlZbO9R3BzUrjyVhzisPENU
         gNf7weuDTqSOTcrxVHgAuqf5HkASpvR889QeGVZR4GDJwwZ7lXCAahqWZ8WJqSHOKy2R
         PnGgpzMgaLJkA/eY5LAJ3dY2Cnu4i+pi+uQNbF7XyQblBseaE0rWSFKHFr7e4RXeAj2D
         mZRbRHY5gslDW8DM/X8eh1sE1cbpG4GKePCO8MPck2QxjFdzUY6oCFqBEFXpiEE3LlXO
         zlaQ==
X-Forwarded-Encrypted: i=1; AL+hErFB7sJWrioC3YtdIv4N8Edc1H2akaiWMjT1/N478H8tfIurkHJdrMRwB1IHkztrb+Vb1/ujnTddH7Rvkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVWm1zVsHG5su29o4U4zYC0FLsmfelTRgyMIVMT7fs7AS6n2f4
	w2VRGu2qfvJYAGuCl/ppX9OvZrZYFs8gNdthCzwi0kLWxnsuaX2LVyhwGDO0WLIA10E=
X-Gm-Gg: AZFdTZdqR5mvb3k7dhYFDN4OS9F7F+ILjbMNsIakFwMA2yPX31OXO57BB9fKg/Mv5Jt
	dCX0LtUt9eu6KyIt5cNWEQve0BjmsWtQ1u/CEYjrWmvN1DOa9XIVBZzMyaalkXzkgdAoPi6+n7T
	u5Y/fmwdO7Ymt4ozIjjKO1WOhD/FiyUrFnfoYusLe986zp2/KM0oC5OVYXHHHXXTHw8avOF/qHL
	c8NHD1vE2flneGuPP0utZgoKnlmKDcZTVN4OyJXnQksyrNtAx4KHLxQbu2mKI5xq9QpyGaexxR3
	e2IRyqCvFj6sxR1M/fRE4B58tiukGw6D78oeSjOVZmpRDADAaP6nBpnGwSpsze8MVf0TGV2lZTN
	LPHbNd8IM+aihEyUuXuAgGX4eVfpcSoZrK3cMRD6WQY7t8LrjyvPk1QI75DJDf1emizo3FsU52z
	we2+QVOPDGQ7pE3FidgDQqidziX0mmhIi64+cpkwvhLzToPrjw/UhRpF6XdmFMmM63gePLJa441
	EGBt2YkfhmvbAQCfOBEp8JX0LTaOG/LYSBPtfQDWEepeCy2bcgU2uuvZd/3rmIum1K7yC07k60p
	vaRSlR8BdbUzEQo2l2vtl0nxj8x3ZG8ZLfEDCJEDOgySWg236CKj8AXUof5fpPI2UFCDBN9N/sM
	ZbxyTDLqh6yUqFgZxT1BMoUJl3LAE9ZjPEFAxFfdFnlbDukbLs8f+4lJFBYYpGiTws0YCkZE1SB
	AeRdkZtZEIBkcJGRaocprMylnrj0a4UtjW7WIP8WD90pspzqAI3Q==
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id 5b1f17b1804b1-4bdcf896c32mr106909305e9.12.1798046660725;
        Wed, 23 Dec 2026 09:24:20 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:20 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Alexandre Hamamdjian <azkali.limited@gmail.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	=?UTF-8?q?Kamil=20Go=C5=82da?= <kamil.golda@protonmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Yedaya Katsman <yedaya.ka@gmail.com>,
	linux-input@vger.kernel.org
Subject: [PATCH 1/3] Input: edt-ft5x06 - hide report_rate when not supported
Date: Wed, 23 Dec 2026 18:23:58 +0100
Message-ID: <20261223172403.8502-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
References: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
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

The report_rate sysfs attribute is exposed on all controllers, but the
driver defines a report rate register only for M06 and M12. On M09 and
generic FocalTech controllers the attribute still reads and writes the
M12 register, while on EV controllers it only caches the value without
reaching the hardware.

Hide the attribute on controllers without a report rate register.

Fixes: 23ea98f4bafa ("Input: edt-ft5x06 - get/set M12 report rate by sysfs")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/input/touchscreen/edt-ft5x06.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/edt-ft5x06.c b/drivers/input/touchscreen/edt-ft5x06.c
index 32eed64e2c49..ec4aeccf8944 100644
--- a/drivers/input/touchscreen/edt-ft5x06.c
+++ b/drivers/input/touchscreen/edt-ft5x06.c
@@ -567,7 +567,26 @@ static struct attribute *edt_ft5x06_attrs[] = {
 	&dev_attr_crc_errors.attr,
 	NULL
 };
-ATTRIBUTE_GROUPS(edt_ft5x06);
+
+static umode_t edt_ft5x06_attr_is_visible(struct kobject *kobj,
+					  struct attribute *attr, int n)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct i2c_client *client = to_i2c_client(dev);
+	struct edt_ft5x06_ts_data *tsdata = i2c_get_clientdata(client);
+
+	if (attr == &edt_ft5x06_attr_report_rate.dattr.attr &&
+	    tsdata->reg_addr.reg_report_rate == NO_REGISTER)
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group edt_ft5x06_group = {
+	.attrs = edt_ft5x06_attrs,
+	.is_visible = edt_ft5x06_attr_is_visible,
+};
+__ATTRIBUTE_GROUPS(edt_ft5x06);
 
 static void edt_ft5x06_restore_reg_parameters(struct edt_ft5x06_ts_data *tsdata)
 {
-- 
2.43.0

