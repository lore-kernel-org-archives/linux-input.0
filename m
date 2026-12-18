Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630260;
	b=DWVyHru7TIQlbNJnB1zK0lHqVYQRkXQRYd0rJ2EZjRqhn14P5YuL5eITio9r4GNuiPyo
	 deHKfqg/9oUIepF4ffNLe31xo/7D1TqYR7soqIZhiJ5mD9XXtiX4mXadvl7sww2ytJcoF
	 52efMsqQUfrG3fhjV845pK3HPRWGwHVp5COC2NwAckQVlhJG7bmNg5mMZ4pmT/TQo9QdT
	 c4RJExzLRCBP3L+G78RcuK8mKARQXbji0A9zphWen4AZGDH3ldErv7rMZmTh86spoZPMX
	 CL2u5j4d9oWFUQmBmJ3KrRvUCioEgthw8ffL+MbcwXgI5RoOt2KnSCFarLZpZJV6/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630260;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uYgDBfVC2Lgj1sKzX8qKPnsFUp7kXjL5DDU5sKP4d88=;
	b=HLEBhqHcF5GE7xQdBEbQzk8ov/ASTcuDr6dt0ykx3RBWqFtO68EKut+o035ca2EMnAE/
	 H611guisdd4JJlFhAouJFn4nNMLkqYU5UgazI+u1h/tMnhdzb5RZ40UxtQ+1Gp8EM3lnO
	 c/3ceOnTty5sebc33W4QJPmyNcWVQWTe+BwsvdQXEybnCKhF5ui8yxKhH3yhKb0gbJYHA
	 f6xVl4Cl6iec3JuAb9/9wCPQIO22s6SfUKmkBauZtYyxUrPuU8biGJNwjeCRhEINnpz5X
	 Ng44N668AbdERg1YB9m2iLCOHIYIA3G5FKU7LSacXCUVF/08De8FtJjQ6YKTlnF/uWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="RbX46/I6";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC609606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 21:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC609606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RbX46/I6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=uY
	gDBfVC2Lgj1sKzX8qKPnsFUp7kXjL5DDU5sKP4d88=; b=RbX46/I6Oxg91I5ZTc
	0sCmWMWrvAwg2UCaca2XeqzCgv5PfoRl6pidRFcJTur/8Ess1qDkswUijC9zbYpC
	ejrDH8xBNHLMwwdyzlUmox2LjWQNKeTGbKTgVxrDf+0NvDklnvy5wveLZflAFNyp
	wOwkRm4j9sT+kF+Q2C52+pvWQ=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wC3UzchqSVrXf7IPg--.27805S2;
	Sat, 19 Dec 2026 05:44:01 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	linux-input@vger.kernel.org
Subject: [PATCH] HID: core: limit aggregate field allocations
Date: Fri, 18 Dec 2026 21:44:00 +0000
Message-Id: <20261218214400.560109-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wC3UzchqSVrXf7IPg--.27805S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4UJF4xtw4rWrWrtw4DXFb_yoWrWr1fpF
	WkG3ZxKrW5tFZF9r15Jr1UAFyYgw4xJFyUZry7K34a9Fnxtr1kG3929ry5XrWqvr48KFyD
	Gr1UX39xCayjvw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UHnQbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gKWpGslqSJIkQAA3e

The HID parser limits descriptor size, report size, and fields per report,
but it does not bound the aggregate memory consumed by field allocations.
A descriptor can repeat large usage and value arrays across report IDs while
keeping each individual report within HID_MAX_BUFFER_SIZE.

A 3583-byte descriptor with 255 report IDs and three 10,920-entry Feature
fields per report consumes about 383 MiB of unreclaimable slab on a 2-GiB
x86-64 guest while the UHID device is registered. USB HID devices use the
same parser.

Track the allocator-rounded size of each field allocation and reject the
descriptor once the total exceeds 16 MiB. hid_open_report() already unwinds
fields allocated before a parse error.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: x86-64 QEMU/KVM; oversized descriptor rejected; Report Count 16 and
256 controls accepted; bzImage build; checkpatch.
Reproduction material: https://gist.github.com/shaos26/fc1438aa055d6b3843a2d60f720775ca

 drivers/hid/hid-core.c | 28 +++++++++++++++++++++++-----
 include/linux/hid.h    |  2 ++
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 4a47deb9d833f..5ff5d6fd6f213 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -14,6 +14,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/module.h>
+#include <linux/err.h>
 #include <linux/slab.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
@@ -41,6 +42,9 @@
 
 #define DRIVER_DESC "HID core driver"
 
+/* Bound the memory expansion caused by Report Count across all fields. */
+#define HID_MAX_FIELD_MEMORY (16 * 1024 * 1024)
+
 static int hid_ignore_special_drivers = 0;
 module_param_named(ignore_special_drivers, hid_ignore_special_drivers, int, 0600);
 MODULE_PARM_DESC(ignore_special_drivers, "Ignore any special drivers and handle all devices by generic driver");
@@ -121,21 +125,33 @@ EXPORT_SYMBOL_GPL(hid_register_report);
  * Register a new field for this report.
  */
 
-static struct hid_field *hid_register_field(struct hid_report *report, unsigned usages)
+static struct hid_field *hid_register_field(struct hid_parser *parser,
+					    struct hid_report *report,
+					    unsigned int usages)
 {
 	struct hid_field *field;
+	size_t size, alloc_size;
 
 	if (report->maxfield == HID_MAX_FIELDS) {
 		hid_err(report->device, "too many fields in report\n");
 		return NULL;
 	}
 
-	field = kvzalloc((sizeof(struct hid_field) +
-			  usages * sizeof(struct hid_usage) +
-			  3 * usages * sizeof(unsigned int)), GFP_KERNEL);
+	size = sizeof(*field) + usages * sizeof(struct hid_usage) +
+	       3 * usages * sizeof(unsigned int);
+	alloc_size = kmalloc_size_roundup(size);
+
+	if (alloc_size > HID_MAX_FIELD_MEMORY - parser->field_memory) {
+		hid_err(report->device,
+			"report descriptor exceeds field memory limit\n");
+		return ERR_PTR(-E2BIG);
+	}
+
+	field = kvzalloc(size, GFP_KERNEL);
 	if (!field)
 		return NULL;
 
+	parser->field_memory += alloc_size;
 	field->index = report->maxfield++;
 	report->field[field->index] = field;
 	field->usage = (struct hid_usage *)(field + 1);
@@ -337,7 +353,9 @@ static int hid_add_field(struct hid_parser *parser, unsigned report_type, unsign
 	usages = max_t(unsigned, parser->local.usage_index,
 				 parser->global.report_count);
 
-	field = hid_register_field(report, usages);
+	field = hid_register_field(parser, report, usages);
+	if (IS_ERR(field))
+		return PTR_ERR(field);
 	if (!field)
 		return 0;
 
diff --git a/include/linux/hid.h b/include/linux/hid.h
index 8d17b741638c9..759c8c0a133e4 100644
--- a/include/linux/hid.h
+++ b/include/linux/hid.h
@@ -795,6 +795,8 @@ struct hid_parser {
 	unsigned int          collection_stack_size;
 	struct hid_device    *device;
 	unsigned int          scan_flags;
+	/* Total memory used by allocated fields. */
+	size_t                field_memory;
 };
 
 struct hid_class_descriptor {

