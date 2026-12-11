Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950755;
	b=OT46Xvy1Z+gtTZRP1Lr8/sZbTZcLI77/Kwy6vzfohsDzlNtY5lV2gVOiiEKU0Ef2ru6G
	 1mrI/BC8P3Rn27LEl1iOzpADLmW3F6OGn1AOctyZHHYc9wuZsAa/MaOHveul9CW7Cg+e9
	 8VD22quLssh0VPZvkbl6eg2qQhudeiaCsvs/aa4iW6H1QTf2/a0WvSazLMOSRYFJpzmS2
	 uOAQ3o+z9/3w9DP4QLVsG2/RvOl0veBxsw8bPVupOuDk8efpL3RkfDjiR5gJkC4TP2w4x
	 6XOJ8kb9A832LZWAJOfbMZU0TBfyR7w70jzcW8GPXwqAq3aFDKDfIJWGIG/vIYDO9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xq+ttbLW1PX1OCIamn7Y1neuZQCe/hdY4PBKIvQnA2I=;
	b=ksPShn7F3yY+o1V6vUcnRR8Tnv5q6F2A5TOQ5Af9NMYWlNnwaa6bsDOr2rKLIivHFMJo
	 5EMaAXkrhEabR9CEgY6b1GKLFw+CTZbhgjRHm5Vk4iQOGjEgeaUJem/uwADjWO19Td5jy
	 8/gfvzCagziApXiTFY3iHzHNACPLB2fnoN2kF1xSG+A3jbcybPp1mrMBw2yIZN4vDlFZa
	 6jrPoWX504Eqflxt/emXi0rviRjTG4rqEPrEiPTG7ARdk40EIJ5ShJuaMbH9aKTTjK+QY
	 7ueMF0hXBaKUXEtOBgpWzQfaos50macsyeNVfmGRzHXyQk1CK3k4ZOphINuUOO2auag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GwI6/7iS";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A34606A681
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 00:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A34606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwI6/7iS
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso89905c88.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 16:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950754; x=1797555554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xq+ttbLW1PX1OCIamn7Y1neuZQCe/hdY4PBKIvQnA2I=;
        b=GwI6/7iSiEOTjayPR5Km/dyY8Z+9cIVqs2FP+oq9D0smuwdcDu84R2Xp1vscjSx0rS
         kBD5tJ+MUP3mmvhQ4nmkRgqqYlep2hhc89rROMgpDFcWlDtmOeRR5bBMwUHqNWICEYVP
         P4UmVEnCbt6mIaE/dm2T6TKQfEyDQf63QboIMZ056wtVYGFSPZxzJ8OLOLuo4Js6AnEm
         +KtvGN5NG4Xnauq2EscBxO+NB2ZWfE9F+bPlSph3dAO/MXbTEBMTsNZV7vqijG8q2MU6
         QUCVxSrhshIHURKFEt3wdK56aioP7L9mhxuy8CB4+lA3CdjZjjURTNPD043pWrUkrv2E
         /C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950754; x=1797555554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xq+ttbLW1PX1OCIamn7Y1neuZQCe/hdY4PBKIvQnA2I=;
        b=sGbubAKVW+sz7XANIDpNHrjaZxENyN6vBRRqiCa7JEzzIC50/87lef/7qQXplHfDLo
         Lb3dgtQyD7pSdzUCtvpYtuquO5n1M2/v3mxT41kE5dak0AK+fg0H4ue8xL+JKheUDlqA
         5zo7ZOffGrEQeLQNSyflCDZuli8CJEPCajNsp7PVVAas6/DTfDso//eQ378+uqtDIZ8c
         KSagNvGE8JQmi3FJhh/y5W4GrfH2PZDm0LjKdMdts0BbxuBO/DLeh4LCeQ4jkf/UUv1e
         6/VQ1dbUeXZxHEjjWIJi7TYO9SrcI7ViwFWUHj7wAwyr5bHQcbyYnlndok2iGXbDfs1c
         nHjw==
X-Forwarded-Encrypted: i=1; AL+hErEVpmVBoXpJrRZc7SY6EmMbNQYgXfnrRvFRZ4RzpExtQew1SngmTUgIJ02SYo953a0Xbs3WopN0RXF3Sw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8g5uwDILDXx6hsasTtfHzC9U1gXt7ZDIs1h2zH5Ms+T3jbhzPM
	gTmz0KerKFfteqJs+xoJ0J22COcUBONHo2sK2AAu1M/fKoPKKelhi8T/
X-Gm-Gg: AZFdTZenGykohrkdApATF1gD+VXsgRbQ1jozwQaRkTuHTHoxscd4L+JfdmarZbaJEze
	hA2aJWWqQBhLesQ+aiM6ukFN/QrCFdnzVJMjGg9PPxOGZY5URmAxG6kyN4fWHQ4joLh8uKbeYEY
	S9kpEsrfhq0DhqhFWD7sd+RQ3FQNK+nhPkGdTBg8uhEDcr0y6Z1hCCslGi8HTxSUbAh8334M1Jn
	PZbwET2EVSW09Onv4siqg92cJZtGvhffxS2CofHC8u+fdESRZGVww0Tg4YZpXiuBe3Xx43eBUcB
	5++KmXtKBlVdovMPefw93Hasayi6lPODRfOhzFg8pQ9JSMdS3o+MwT9aTV6vkRfOHb926w9Nig2
	Eozg/X86ZGpwsrjVWtVADe5+MxSnF5dmZnjHRmeJM0YfF44Shpl0HS8jcQ9azj+5iRhlyxowezU
	BRLKNzHHJ4LqUjUBQ2rdXveisKjpaNRKPu17UhCBxtpeS/7y1luWbVPnY35Ftm5fUrh5JFGSayw
	CfK6m2ctiEdnSW2fDL1RiA4/DJMuo4ClRk6xBLGbHzBNh0dF032RRlIJ4wp7Nz9gx3ACURWxN+N
	XCiqk2RiXORLgzJTlPE7SQa3qG832NfinB3EaHzt7twOulKRgLU92DN1PHzZyh883fYjJ3GL0EH
	60Jiey8lSX2f2SLH01sHifdDlqJB0svoe+FRTen6H+ZzEtDiSyBw=
X-Received: by 2002:a05:701b:250d:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b614e3302dmr921893c88.19.1796950753858;
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Thu, 10 Dec 2026 16:59:05 -0800
Message-ID: <20261211005908.1162868-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on
gos_cfg_setup. That raises the work item's disable count and the driver
never calls enable_delayed_work(), so the count stays non-zero for as
long as the device is bound. The workqueue API documents that any
attempt to queue a work item with a non-zero disable count fails and
returns false, so every later schedule_delayed_work() returns false.

That breaks hid_gos_cfg_reset_resume(). When setup had not finished
before a suspend, the resume path tries to re-queue gos_cfg_setup, gets
false back, logs "Failed to schedule startup delayed work" and fails the
resume with -ENODEV. The configuration interface never registers its
attributes or the RGB LED again.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 8363ad726633..890b37b783b2 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1798,7 +1798,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

