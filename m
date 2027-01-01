Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822925;
	b=5jwZZZTFFNxBy3wi2/EyN02yU3jKM09N8Po6p8PlVkYH7xW8LjBl6BMdtYRqvb+f1nau
	 8bO4zj4IBCqKo5zUuHax6KloGGJpgfu4J39XrZFAigp6V7ZsnC92qJ/IR+O5e80B6jq4e
	 jX/exLknLr/wdd8bJzoSGZqc4q3W4Od54jmihqQyAiFKpolOYGoNTO8at1VBHrFUihqWz
	 RG8NE2gd8gP19GVRXGJ/BDqbT9KQR9wQ2kMf+usIDWUTKYQUctxdL7uBXWeCMGvknl8T6
	 kCC+ZkjR9GbDIzf5zBaSsqwiTYa7658VALQvqt0DTwmQ4yHD3bQ6EETvCjXbMXDnZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xRTChf6mhzqH3Z40yrMefW0iIo+cnAcBy+R0oEeVbrw=;
	b=UDMLKp8bKrxQGtfVC5agncW9g1tL52PwH1hSsIZwwqZlcyqmspA4k+GNKOAZ9q6xr1AU
	 JZynVXCLcj9hIeWuV/pSVqhx/6fq1IvMyEMem93XO7nY9CNjGbeBQfStl+qvvVwSmP/+j
	 QCr9ZjkWrksasgkOP1Ql6of4STOLx5pTzsKALLjw5NTD1la3imbqhK9m/Tflc0VShw/dJ
	 J8TUrLiTs30d8UOnYY/mnrXALUTyCAny7pp8v7dCMhVk4QU8jRuWMaOEmgIqyHZkX3uiO
	 7O5oHX4FPLuz0H3JZcUSeGAsdGRwcbUCcWJQPa2KLgRRkLtIPwlFBais/pJOaJvEU2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ai0f+F5I;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A9A606A684
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 17:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A9A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ai0f+F5I
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so8297185e9.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 09:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798822923; x=1799427723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRTChf6mhzqH3Z40yrMefW0iIo+cnAcBy+R0oEeVbrw=;
        b=Ai0f+F5IYP3nlD1GN7u3ArchMOTOQ0WARMvKFHjniMl0EcHNzYWDuZEV5A7KVXRXWh
         m3diLkaiLQ/O61eMUxc/5yepXj12Xg1CTFCb6Rkw4uTRpDVoulHO4MPvfsevemmKHPVM
         hylEqkE8zp5oV8B7L7uCUDAe40s7hDa/QjGKXjX8OaMLfsXYKs+foqsputmRSYnyIgCv
         /PWI3SgpCuoORDweMQtFxhEZPYVRFmVTBuHltocNBw6oYzMJHLcenP9xi8k6permLlmU
         t2GZaLq+EajVMYqvXI00SG9Oi9xgD86XNapGsa/qB5mt/HIz33tGDO81Rgqzkerk91XQ
         Qt8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798822923; x=1799427723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xRTChf6mhzqH3Z40yrMefW0iIo+cnAcBy+R0oEeVbrw=;
        b=GZrP1RsM3t1U93BIzAjhZrruFkQ5Jf7ENIGvmWwgFvqEeKOktJaTcAzu3NuFHXFWN2
         3s7NIxOmYMH8tK82bKCarVqamZhf9JOoGO3Sz4WOaIgcKFoxdYjbBCWLm680QbauaA7L
         kzQo1WVisVjTK6JP9CC0Bl8c7yDHh50mD7xLJisSYQiUixxK63zw1e56dfUP9WhYVA4J
         5TbjKII4dG9xezb5icgOZT/0ZnWBwIb62YUVJg/d1K1/DVfEj9enKn4FQrdOdk67n9JX
         MSw2ukJ3HKVdHyohWCf3RvWjfBK8T1pUwTT6cCT9927+MyUsid9yCT2cpQp+kgXTAicK
         wAZA==
X-Forwarded-Encrypted: i=1; AL+hErGnF4DjhTQus/HCxraBac1tKYQ3aOGsVpsscb7ZRGEiW5tL+mirETkA1rzaZoaZjIbpa2ThWsWvfn/iqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzNzrhd0jt3sYYaNaLFad/XtgOenFiwWFzMXkCHlcKbAGGAI0U
	UkyZp6yCPGwcA75RBQCpBHJ4cESW4Oe6mIzkNsdTVfV6yoFFQ4Ucte04
X-Gm-Gg: AZFdTZdH6XPKrhZaxnCvseRzEESG/aikibMXXxQW2NGLaz1gvw9JA7g24SY9kG1Ape8
	fsUlyAt8nnG1JG8AUbvvWDlxu4l5OC1UWWaQHNVzxeko7XKIiIkRxxg5UxSEHoTFaJrII8Enb1a
	wVnsPyl5v8cn3G/HniligTgufEBItcVgsCclrHQU1mAzIiMaJoogGggTuqzhz5xJ48PIBbKSd6a
	sMGMgtmaEUyG4MCDJ/nePIAwoX1fl+jpbCX/maaRMsHf4Vjl8wD3m/+ncvxuda4Zn7/K1LkJhEm
	zDFssaCWf3JRVxeNUcYnzoyG6PYZPDhSCrMXfv3Q+EQsmaNcD0rFagTlY9tVDD1V2dLUu4CC+2i
	eBs9ZAH+ar5spmJgeJ+KpwSXDjXz0OP3JhZZK7qVfptRdY9FRpJTl+QitBqVjdWe9OwYmKwgQTN
	ngecOQgAW8jZ4cQKeGjoJsegJ4eF8araz9bAIrdGACBiqkdgkAwH4tgRV5le1D/RG4LWwth4N+3
	x/Db5AgQiAL1c0C1RiMw/OISxeGyEhShL8l+2HCpYw+EVMfQ6MI6qkwRkjEfZdtW1iEKWjSARuL
	pmgXh2nXGz492Koi265Ci1uraNQhrVOyljLPeGHH+sGMQbtHB3sxxKQ8J71BYDUbqvET9TyyHy/
	qmc4CzbH/6FmueMERwtBcKKXKoqA=
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr478799805e9.25.1798822923019;
        Fri, 01 Jan 2027 09:02:03 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm701586285e9.10.2027.01.01.09.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:02:02 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v7 3/5] HID: logitech-hidpp: publish delayed input after registration
Date: Fri,  1 Jan 2027 18:01:56 +0100
Message-ID: <20270101170158.143198-4-dmitriy.geels@gmail.com>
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

Raw reports can arrive while hidpp_connect_event() sets up the input
device for a wireless touchpad or M560. Publishing the pointer in
hidpp_populate_input() lets a report handler use the device while it
is still being configured or after a failed registration frees it.

Leave the pointer unset until registration succeeds. Pair the release
store with acquire loads in both raw report handlers so they see the
initialized device. Keep the HID core path separate, since the core
owns registration for those devices.

Sashiko reported the registration race. This is an AI-assisted patch.

Fixes: c39e3d5fc9dd ("HID: logitech-hidpp: late bind the input device on wireless connection")
Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index d911f431b514..719a53e8d8bd 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -3079,7 +3079,8 @@ static int wtp_raw_event(struct hid_device *hdev, u8 *data, int size)
 	struct hidpp_report *report = (struct hidpp_report *)data;
 	struct hidpp_touchpad_raw_xy raw;
 
-	if (!wd || !hidpp->input)
+	/* Ignore reports until hidpp_connect_event() publishes the input. */
+	if (!wd || !smp_load_acquire(&hidpp->input))
 		return 1;
 
 	switch (data[0]) {
@@ -3241,8 +3242,8 @@ static int m560_raw_event(struct hid_device *hdev, u8 *data, int size)
 {
 	struct hidpp_device *hidpp = hid_get_drvdata(hdev);
 
-	/* sanity check */
-	if (!hidpp->input) {
+	/* Ignore reports until hidpp_connect_event() publishes the input. */
+	if (!smp_load_acquire(&hidpp->input)) {
 		hid_err(hdev, "error in parameter\n");
 		return -EINVAL;
 	}
@@ -4077,8 +4078,6 @@ static int hidpp_input_mapped(struct hid_device *hdev, struct hid_input *hi,
 static void hidpp_populate_input(struct hidpp_device *hidpp,
 				 struct input_dev *input)
 {
-	hidpp->input = input;
-
 	if (hidpp->quirks & HIDPP_QUIRK_CLASS_WTP)
 		wtp_populate_input(hidpp, input);
 	else if (hidpp->quirks & HIDPP_QUIRK_CLASS_M560)
@@ -4133,6 +4132,7 @@ static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hid
 	}
 
 	hidpp_populate_input(hidpp, input);
+	hidpp->input = input;
 
 	return 0;
 }
@@ -4605,12 +4605,13 @@ static void hidpp_connect_event(struct work_struct *work)
 
 	ret = input_register_device(input);
 	if (ret) {
-		hidpp->input = NULL;
 		input_free_device(input);
 		return;
 	}
 
 	hidpp->delayed_input = input;
+	/* Raw reports can arrive before registration completes. */
+	smp_store_release(&hidpp->input, input);
 }
 
 static void hidpp_reset_hi_res_handler(struct work_struct *work)
-- 
2.98.0

