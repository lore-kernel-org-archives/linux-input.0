Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469753;
	b=o6Z9LHdUBxUHjSpn+SWrGDcN0VNDs7Be4PiJFdv6IA5+hmuu4oO+T/QSkZMWKxqRheBv
	 7FcVKHc8chsAJA2Zj8Xj4M45nSaQLhRW/UynbaFsbxaZceCtjehRMxm66BXRfp9mASL2h
	 Hn3+TXac+QtTJnaMnaBFFFgAxk14EiTUVbAINHHK3khE+sd5+J5Gqo6RER055Q5lxw/0q
	 8qEw+GO4h+xDqkJNpWg4sBmmWZSJpZwHrhHgg3tOWUKFYFUXGPLxyGad/r5YRSgzqiEMy
	 NOWvfK+qUU/x9DtPaWc+drd/rvBLuOSINPQQC19dGgUIaMrQqUfuAgS1ghA51ynm9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0SRva6oTLyH5DMur2xX4cASAqLiEiE7lfdDTlGFjVtg=;
	b=nc1C5+v8ieqwSnHNOgFA5dOAsewHVHXGdGf+yFD523cZOaOhV5AoKHZAJNCl5hZa1OdE
	 B36k4/FevffNPT6f1P1ezhcvHElHEYCb2ThBrkLTYmpsdqYSmg89vd7vkmFc5ziGhRw3/
	 VaYKj98/hjxMp44QrEVd5eBLsN9i8b9HWAZOLfB/GO3Tokhu2MYbAFQsUyP7rDf+2e9rT
	 14XkgQ1RfJtGpqH0wM9a/XKmRqkicdn2SqoWnVAJwaD44M5L1D6QEqvibDqx6JRfIIiD6
	 O4KFj+kGNTjv0CCp2uNwqkUgQnZaYQht3l3dVtWpIIkmZIAOVZ29GUIlHk6cuUUPkuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+yOCbx+;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1213E606A335
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 11:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1213E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+yOCbx+
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04f61282dso11173985ad.1
        for <linux-input@vger.kernel.org>; Sat, 05 Dec 2026 03:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469752; x=1797074552; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0SRva6oTLyH5DMur2xX4cASAqLiEiE7lfdDTlGFjVtg=;
        b=d+yOCbx+20SiPJhghyKXCws8HZ+Ax0vbEYuRUp79WPA/uks25zy2VO1CIi+Dy7oaOY
         DPHkXYcyblHGLrzMGbsFbcBm6SSyWh7HbShxpTsz+C0pAA5C699abLYfG21sgGt0nqDg
         b7p3R6dYduDGnLQMuq+mDcocwx5fA9nS9P55CQc6VvD7yn9gXEQ9Xuv3rUds+gHuDQ6u
         qNHSydtMbV9mWhSjZJXyvoYYI0QNFl3eT4JRt9S+3LmyGZDTJwq70UHrFDK+l05/jK0O
         qo1N6RUm4H9t4Be2Fxtq/fWbMJ+ZDhlDCFX4ol4iuTfkAWHlllCtE+Jwnsj08Tdj8IV1
         5ZGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469752; x=1797074552;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0SRva6oTLyH5DMur2xX4cASAqLiEiE7lfdDTlGFjVtg=;
        b=UvOp/tXqKpljhNR/WUeOBWxoqWpuvXVWUFYZzceL/qVU9QIQO7g6sEyu94ciFHLyuG
         TMZ0UpS8iKLXPxDJ3u+UHh8/lA5Dw7QbVNP31NYVvILFmXHXDyjdcJTv/1gtYQKLJ+Br
         Uzi7YNR2fCG8JbOj2lujeaj3dv2ig3O36QZeN+JIBrNtBUBeCQBR8A1mqiKYFGidWnzl
         HPibJz37BZdbJ3CaClNmI/MgShVzedmrPMvxz52BfQShq0O0Rdtr6tpGJohGBtGQyJhw
         G1b29yS1lvf1jtkDA/hRki+k/rGA2iYE7PE6Ridv3MnTrIZeOqTrrc02zjXmRVnGDIrf
         PMZw==
X-Forwarded-Encrypted: i=1; AL+hErFrYfD6hsj68ZT9Zmned2fEYs4leF/WnWUoxeE5xZ8yNb/EvQMWTIMxzaTCcpT6ZP1Qprreu3Ow92ltGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfYRUf5iTMIqb35Qt9zwt3iPqR/cXVt7fueIRc5eubS+y9ZpPF
	lwvQ+5/mW3jRyeryFtygWex9fjw9d5SbLssWoREBnP1VxDBFI0/YQs3q
X-Gm-Gg: AZFdTZetXxtWwLCs+5+rrKMvBw7OKC0S2nMrpOTZmi1aNGyE0sATn0UFpaSyW8J2vz7
	rklCBAlTZbhm6JaZe3GwNULJ/3QQDkUBs3sZZ/EqlUktSalGyA0Utq9Hil2MMoIcMH7Jy+SjyqN
	H6YF/wC/evo+7IcYBGjWNUrWN2j8yJiH4IQqqUwaX+Y+cysLhy6tC5usFZoMHQVZJwHlHxsTQ3u
	jjcfTs4S1y+VAMSS/orVcdc+hazdrN8ZTyryIlmoxYDzueG83iaz9aP+SzEi89bk25yRjYlKYuQ
	0zbJJadNpkzs6Q81svtOjvtJA+RVI1LwxGOrFfZQaeGR8odC+vPuRX/lonUZOUdDIh5DxvzGB/D
	A4z+tLjbDnFWcA2g7P8OcGsvg7uYlyxyb/fx61jAPKLrkou04MXXNwbhGdgwE5wEBCxznMaeZh/
	pp2eVXPrcq4j6u5W/OQFSQJoPqHNUzrNig/B9Q1+BQq0YGq/Skm+XrqYrZKQlWqR2QQZPAG97ln
	DIy/50swvOag2+hbfS5UvhSvOyXsqPwtTwNdMyHd27KUcqXd5n8dX10eekI1P2EVhgddkDprBYA
	gM+eWwPKJXghlJhUBV5jTnMnqprhfcu3IZcQB14MYUDIfGFExsBgp6KL0UJoYX239A8okL60Lob
	KPx4DLiIA9Q3mFasIXkFTari0o8ymONwKSTV5Nkk=
X-Received: by 2002:a17:902:c403:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f1ba148da4mr44434375ad.9.1796469752302;
        Sat, 05 Dec 2026 03:22:32 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef36sm26555595ad.75.2026.12.05.03.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:22:32 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Trilok Soni <quic_tsoni@quicinc.com>,
 Anirudh Ghayal <quic_aghayal@quicinc.com>, linux-input@vger.kernel.org,
 yusuhao <2025461029@korea.edu>
Subject: [PATCH] Input: pmic8xxx-pwrkey - propagate IRQ lookup errors
Date: Sat, 05 Dec 2026 11:22:31 +0000
Message-ID: <179646975128.118569.15058883709827058624@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: yusuhao <2025461029@korea.edu>

platform_get_irq() can return an error when an interrupt provider is not
ready. Passing that value to devm_request_irq() as an unsigned IRQ
number hides the original error and prevents the power key driver from
deferring its probe.

Check both IRQ lookups and return their errors before requesting the
interrupts.

An AI coding assistant identified the unchecked returns during source
review and drafted the fix and changelog.

Fixes: 92d57a73e410 ("input: Add support for Qualcomm PMIC8XXX power key")
Cc: stable@vger.kernel.org
Signed-off-by: yusuhao <2025461029@korea.edu>
---
 drivers/input/misc/pmic8xxx-pwrkey.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/input/misc/pmic8xxx-pwrkey.c b/drivers/input/misc/pmic8xxx-pwrkey.c
index 933b28b8b81e..fb244e06e454 100644
--- a/drivers/input/misc/pmic8xxx-pwrkey.c
+++ b/drivers/input/misc/pmic8xxx-pwrkey.c
@@ -341,6 +341,11 @@ static int pmic8xxx_pwrkey_probe(struct platform_device *pdev)
 	u32 kpd_delay;
 	bool pull_up;
 
+	if (key_release_irq < 0)
+		return key_release_irq;
+	if (key_press_irq < 0)
+		return key_press_irq;
+
 	if (of_property_read_u32(pdev->dev.of_node, "debounce", &kpd_delay))
 		kpd_delay = 15625;
 
-- 
2.56.0

