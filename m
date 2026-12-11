Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957991;
	b=tcgMPvA+a+pxcTO0Z67eQH++gy4Vnvv0nq8F32erHqmNb1wBKsypFQQAz4uDEijniQ+i
	 XZKEEQzo9oZnsvItbIgEHQW6hCl6jqcVXHSbUPnpf3uVHjbb4ukOxMeNTVujjZPSwhidU
	 ulktzc3Ey7iaJ5DiOHTq4SPpoE2zE68Gs6UhgqL1tsKCz7GMqm2CR+UeAZz43yWLpn4pP
	 meDv922uGlqHoQLh4VuzwEfoE6QjWFH5MChXx7K1AwNc5AgB1cHjE04B+NCkYNwzv9C7S
	 Cm6AhqpC1wbMff5GvMhxB3G3/xWiSuREnlZjE2aRJxN+irdeKtpn2zM3UWbLppqS9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=W9GfFwWR4Nq7KOeeZHtgOPXYUx6D6npcg8FnI3QJGiU=;
	b=mrg8GaVS8Q6hVxWSdE/98l3EX+EUkp+r0J3lwSUyv4BvSluKbe8w7Yln5FakFUJPdSLN
	 6i3gGFaEZxkarb6mHP4HdZomT1z0iaeTekePpSWfK/dvvb4l/XItMb5DqI+bYx/G4baaX
	 fI3ipXn+1MYXBUX4f56paFULcaMcc6lzAWv5vVa4oGeldlX/7At0bskRiQxT32poqJ+Dz
	 rBIbeKu4u2PIOjh9PS2jiiKOwUm4B2mgDMRDRhzh3ncBriqhJWjz14wqlQ3BznMIx8o3Q
	 gNqhGh8jPBI93mRwAzcysJnWYNHG8cQDS8Yr9SFZ+P6jU8wxWSsVtvtsbz8NOuHRc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qR/nohCh";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7944260A3809
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7944260A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qR/nohCh
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5571d448b2so5817466b.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957990; x=1797562790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W9GfFwWR4Nq7KOeeZHtgOPXYUx6D6npcg8FnI3QJGiU=;
        b=qR/nohChacMhMiJnjm2v5UPALyLo6obYsTW7hwGEC14d3wL7e/T0yl3VRhmGRGyc+9
         HJayHzp7WQCNlBNhq/gOdZR0m52r9q2fMpQ35KWkpXCXQIZWbQarsUp7Wk/bi1FZSQjH
         jp2nLRWfINkFdIWGNzHlV7YIgIPQceFwxWyP/8kJbN2QSkvGWcZ1NQagQTiwVHlij6Pc
         i4eWqqXAVUjbi+woh/iNhrgLezBtUab2qFeyc7FRbAym/XUh0YwlboIPrErGwK4fXRMS
         TQk+0HZJr3KCdw1yQ1vAZEv0iJxcwimlVlzjq89XQ68q68QdM81eQARcyBfwQrCQ/jku
         qDxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957990; x=1797562790;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9GfFwWR4Nq7KOeeZHtgOPXYUx6D6npcg8FnI3QJGiU=;
        b=zz3GTA+Ko1LVjA+AU9j5kKCA4sXMFFM1KdXIZwdHoTLpuvBZ3qd00GyQdf14vjkDi2
         D8ULHskqbLlvj+72hPsdgWGX7gPreXl/sV1W4e8wM3MUO6RJHdMFKZCr90s6Lgh4S7Qz
         GweCmaqRuDLfQjMkcGFf8ac66E65cg1fR+NEorWhBOLM1Ps0UKc05o9hAXvJ0QMysggX
         AGm6YItIcJWjB+l6XCtXmFjA6okUylzgPhYOqnmTeBZIprZMPs2fz9f2mtFHBthgXaDr
         WDORbdpQayKpSbTu9ywSpafvnWuhbU4dtH0xIPdPT5Z42gT9j/ji76lSID1bNZtZisjY
         jJFw==
X-Forwarded-Encrypted: i=1; AL+hErEassO9pnEP1Mo819AUfScg1mR3WTCo+BLSl0hmPW0B06ZIkqPRAvh6R2mrgcFAGR3UcyIVNhAUuE6HZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcTfDFOj16PNJiLx25uzfSzkHjJ/t//QdsIsvytSr//uxZvmzZ
	Hum+GzoQ/VSinWoFcNgfjoudkpbZn8AAwN6yZBfC5ACr0VNBkJpAXftd
X-Gm-Gg: AZFdTZes1FwG+u5FzpAz60ETiTfy51CSiX/ks+/zHcBX4U2EUzck3zcL6YcunWxD+SJ
	t23xogiMP4VjJMmgxc/F3kIuTP2A6WzPyEEoQznAyfDSi7O8nao1QTXIAULYMn7odyHBNqBLFUE
	/xZmtwV1B+OU/uorY9OymlCYbxKq1Y2jGucLgQxn1cCG3wiKpGzE/C7ch60Ou9vrZC+knPm38Dx
	Qdj44GAE7IQapLYYK0cG9sUh/Xot4NocvrIUIDg4km+JpasH7v0e5tNXEb1qELPtLj0CNhkQ3OK
	SrZe/jfQIWyX5JvL6gXzoTCg3Zqa1R7IOkhu+ahWwc/mWT9nrUswRsoIuRw58HX0s5ItL5oC8vB
	wEId+aQylrotmRKa2Ac5D3hYsQeettOngsulmDnbm+IIsP6GM7WrZRNQDj1QOmUhRazVKXKdWIN
	PME8HuuFq1u6vEhaDNYgipV7iZDW2lANE9S/V84Q4fTQZmoAEauMl7LFQH60UzYO3TjBivlPdik
	9ie7YTFfQTebNQugYXn9mQM52ZXRnwDdhmbiee3UjOFYxbMWGLEcU1+4w5PkRFYiJhte6CQ8v7z
	ASX9Vro8nf2V2DLV53PldjiD+n/ZdgTvl/Q1izXecpDKE93akg5YI5UMMf3suK48CplyNjlhZyp
	P6/VsbjA=
X-Received: by 2002:a17:907:edcc:b0:c55:791f:fe45 with SMTP id a640c23a62f3a-c55d21c13a9mr63922066b.2.1796957989941;
        Thu, 10 Dec 2026 18:59:49 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:49 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 21/44] HID: pidff: Refactor pidff_find_reports
Date: Fri, 11 Dec 2026 03:58:54 +0100
Message-ID: <20261211025917.2662277-22-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This starts the flood of refactors.

No functional changes. Factor out the check and logging of passed
usages/collections.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 62 +++++++++++++++++++---------------
 1 file changed, 34 insertions(+), 28 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index cd54a5fae44f..2bbd8267d96c 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1330,55 +1330,61 @@ static int pidff_find_fields(struct pidff_usage *usage, const u8 *table,
  */
 static int pidff_check_usage(int usage)
 {
-	int i;
-
-	for (i = 0; i < ARRAY_SIZE(pidff_reports); i++)
+	for (int i = 0; i < ARRAY_SIZE(pidff_reports); i++)
 		if (usage == (HID_UP_PID | pidff_reports[i]))
 			return i;
 
 	return -1;
 }
 
+static bool pidff_set_report(struct pidff_device *pidff, struct hid_report *rep,
+			    int usage, bool collection)
+{
+	int i = pidff_check_usage(usage);
+
+	if (i < 0 || (collection && pidff->reports[i]))
+		return false;
+
+	pidff->reports[i] = rep;
+	hid_dbg(pidff->hid, "found usage 0x%02x from %s\n", pidff_reports[i],
+		collection ? "collection array" : "field->logical");
+	return true;
+}
+
 /*
  * Find the reports and fill pidff->reports[]
  * report_type specifies either OUTPUT or FEATURE reports
  */
-static void pidff_find_reports(struct hid_device *hid, int report_type,
-			       struct pidff_device *pidff)
+static void pidff_find_reports(int report_type, struct pidff_device *pidff)
 {
+	struct hid_device *hid = pidff->hid;
+	struct list_head *head = &hid->report_enum[report_type].report_list;
 	struct hid_report *report;
-	int i, ret;
 
-	list_for_each_entry(report,
-			    &hid->report_enum[report_type].report_list, list) {
+	list_for_each_entry(report, head, list) {
 		if (report->maxfield < 1)
 			continue;
-		ret = pidff_check_usage(report->field[0]->logical);
-		if (ret != -1) {
-			hid_dbg(hid, "found usage 0x%02x from field->logical\n",
-				pidff_reports[ret]);
-			pidff->reports[ret] = report;
-			continue;
-		}
 
+		struct hid_field *fld = report->field[0];
+
+		if (pidff_set_report(pidff, report, fld->logical, false))
+			continue;
 		/*
 		 * Sometimes logical collections are stacked to indicate
 		 * different usages for the report and the field, in which
 		 * case we want the usage of the parent. However, Linux HID
 		 * implementation hides this fact, so we have to dig it up
-		 * ourselves
+		 * ourselves. 1-based index
 		 */
-		i = report->field[0]->usage[0].collection_index;
-		if (i <= 0 ||
-		    hid->collection[i - 1].type != HID_COLLECTION_LOGICAL)
+		int i = fld->usage[0].collection_index - 1;
+
+		if (i < 0)
 			continue;
-		ret = pidff_check_usage(hid->collection[i - 1].usage);
-		if (ret != -1 && !pidff->reports[ret]) {
-			hid_dbg(hid,
-				"found usage 0x%02x from collection array\n",
-				pidff_reports[ret]);
-			pidff->reports[ret] = report;
-		}
+
+		if (hid->collection[i].type != HID_COLLECTION_LOGICAL)
+			continue;
+
+		pidff_set_report(pidff, report, hid->collection[i].usage, true);
 	}
 }
 
@@ -1775,8 +1781,8 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 
 	hid_device_io_start(hid);
 
-	pidff_find_reports(hid, HID_OUTPUT_REPORT, pidff);
-	pidff_find_reports(hid, HID_FEATURE_REPORT, pidff);
+	pidff_find_reports(HID_OUTPUT_REPORT, pidff);
+	pidff_find_reports(HID_FEATURE_REPORT, pidff);
 
 	if (!pidff_reports_ok(pidff)) {
 		hid_err(hid, "reports not ok, aborting\n");
-- 
2.56.1

