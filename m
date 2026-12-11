Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957991;
	b=rC5BDAQdO8Lym6hxbfS0G11ZQhQLKqN6dKzUIzcWPLBXmmfaW7BdRWYTVaEhmd0WMjkH
	 B7x1ir648ApZa24Cs1hpKs2Hc79ld3sARwhSAKtTD8Ah4xmL8goB/c87leg9jJPVe9ZWw
	 jAEnEdbxAcrXZNQVmS+MWTTcgOhaQ/+GuZ3c4qQzLyjHuY7YHXs5e4DKWDyaQLcpMnqeH
	 tfSVLizqActgQCkC7ioVJMm5JDpVjjbrwF+PFMWf8rPz4tLCDUwCGqlWHAY6sLWXk8OAq
	 tZpEatWnTB2TK4XN5acAmDhk97R1vlYAHaQoSScji4B3L4Yj5R6gtwoPzvIMVU3NO3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8qnWOqSqrSITMvasuSumGxJXc91zwGVnyM7fq2o1GSE=;
	b=WJwyiBqLmEF8nHsvjixacFRLr/otnZYRGaNwVMxBgJtBd74iIvvbLbsKWBkr16rIVKBN
	 uaJ3ObWcN5hGllWhoPgJsCkl1soL/5o0W/ptXVHarI3ddLLkUEQiKBxKPC1T6yU/r8Fpl
	 wB8Viym4KpBhZzgpKB/mJLi4pqq81Veep0VvDJpnV6xTqSCNGQHg405WcV8iz9eXrJS1W
	 PolNIaNsTYsKYRJFI401qo4wewxwo1HnwZEzZZWyFz6U0v/hXR1iVNOoAlSZVes9rmXlm
	 mvfjMxgTRRv0s/kBFEHkBTcUQypw3xO5sasU8rqIyyx8HXHIjZM+CWUr9qWBYAtGFsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o9SINf/b";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A99260A3804
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A99260A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9SINf/b
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5571d448b2so5817066b.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957989; x=1797562789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8qnWOqSqrSITMvasuSumGxJXc91zwGVnyM7fq2o1GSE=;
        b=o9SINf/bCrNqJlOsq7qZtgSWlw6asYvJOgWukoC8xYF5ql+jOxn5eWQD3OH/ohmD9O
         cWrvya+J1KteT+3Kx4ogIkxLDbeRKcXkN7i/zQLDYOE6/2L9Utje0HL57xVY/OkE9YqN
         6BSW0YpTBbnCTviwQXdF7HRvqghXPbKtoJcYSdBoMBwd0xCMoGhDzaR1Tvgc+9N19mq9
         VvY7cOtHIIQXTI9wZG2GzirkC/9vkUCkZfNSDbeOljObQnehe5Vc9WvzNEXMh86LPEL4
         FFJ34cWhJ0+HnV+YsafWzDJupTMpEGt20GFKtpPuQSrvUijmxHTqdouKmtWd1sLUlgnE
         D2wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957989; x=1797562789;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8qnWOqSqrSITMvasuSumGxJXc91zwGVnyM7fq2o1GSE=;
        b=BwOwW72EtISJsBz+KtFI80oL+la8F1EPl6kF3EfYEjuDLaI/AJCVz2H2A5KNL0nQUp
         iyfLndPscxTfKyPQmQn2/zw1cIXowEH69kTV19oRDy4bW/sXw4EPvQ8ekSgtCVpVvxhH
         nkNLbm3hmULfm0nTSnpLn24pi64YzszQBWHX1Hr7j81K4vRh9dmEbOvsWSF/Ufo20HA9
         80kZKib+/TRlGSEmGvyenWpqWevemo0Ac8G5F8ictMCBtG7FqxCUjS/AFOarLvgN8ALr
         2Jy+FZgnf7Eh5WpU5AV+NIhjBBMiJnPr2/bll/7W9JBHVZ/jLynvKWeAH48/v69tTWpf
         kwAw==
X-Forwarded-Encrypted: i=1; AL+hErGhbnO/eVRWNDl8+vJl4TcQfxLs91vRn4EmWktofiQEZnWukczseTVV/AgqkBmtz1a4qlm7ty7AozXaJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFfv1dz8Fsk0iXJpr1yoYUGaBCJSyjnskbm4Fx+1CcQH8rP6qz
	Wj1veoWGJ0sIGmzQYJJIywm7HLeiwX092ZKUAE1qIC9b5GiekNKpfr9K
X-Gm-Gg: AZFdTZf/GiJBYgOrDMX3c52mH+c7e2yzygVlmVclmlptwHbXFeiTyQdXCWe6v6AZPDA
	HgD0ObMraKVcI0+6+cwIcZgxphxSHFH128WvLyHnjBG2QbPIcu6sMG3DqFokNknCqCLlojYhNdo
	iWI2RG//fUBM/3+PZA2QF0I2wywuGtC3KuJYjZgZda1lfDn+bLXth/0iePNq8uPUJ1zN2y8WEIk
	EyiBO4uVmtT0nyIL6BlJ2HOHqeiU/NqSXfdJQBsp8vBQ5+NbegyUZyD8dJEwG1LEeHaEnSCQfWP
	zorED0mR3I7PXJi8Vl8DnChsiARBAs67gcVUV7xGJUnVumPPKqeT6YkiPj5N/zBE/Z8bC2x6TNz
	ut9CGXT0+TdZ3YYQ7j+IrEvO08UzHwH2qaOtCOX1rKdVvDTgaSQMSg/8MZ7VVWWRzW3y8k/juDz
	TJQ10Q87xHjTp/r/KuD7/c3NPGDoggxOqaMmrIGwE6Q/8nVdW0KwfKgFOLaON322QHUQ+x1Jbjs
	6HiBPGKceFSeOB3HZttErMhMPJesQWPf40QHVxJtetBPXxpPKCZaUn8JGoS5cIcRXEKepDGcg51
	uZYrGM7bY4o1bfixZtHA6rODP9DLfHk2wfO2W8ZqQdEJa/2HbOEORRHkGGXwORQapXqsVF+T5xj
	jkw+4Pq6Cz4v3AnI0uNmH9Nwhn34h
X-Received: by 2002:a17:906:b749:b0:c40:5ee3:8694 with SMTP id a640c23a62f3a-c55d2205a45mr49523766b.4.1796957988864;
        Thu, 10 Dec 2026 18:59:48 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:48 -0800 (PST)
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
Subject: [PATCH 20/44] HID: pidff: Move special fields to pidff_usage
Date: Fri, 11 Dec 2026 03:58:53 +0100
Message-ID: <20261211025917.2662277-21-tomasz.pakula.oficjalny@gmail.com>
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

This unifies their use in the kernel with the rest of usages. Same way
to adjust values and check if they are present.

Allows the use of pidff_usage helpers for special fields.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 150 +++++++++++++++++----------------
 1 file changed, 78 insertions(+), 72 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 2dec09df51df..cd54a5fae44f 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -216,27 +216,22 @@ struct pidff_device {
 
 	struct pidff_effect effect[PID_EFFECTS_MAX];
 
-	/*
-	 * Special field is a field that is not composed of
-	 * usage<->value pairs that pidff_usage values are
-	 */
-
 	/* Special field in create_new_effect */
-	struct hid_field *create_new_effect_type;
+	struct pidff_usage create_new_effect_type;
 
 	/* Special fields in set_effect */
-	struct hid_field *set_effect_type;
-	struct hid_field *effect_direction;
-	struct hid_field *axes_enable;
+	struct pidff_usage set_effect_type;
+	struct pidff_usage effect_direction;
+	struct pidff_usage axes_enable;
 
 	/* Special field in device_control */
-	struct hid_field *device_control;
+	struct pidff_usage device_control;
 
 	/* Special field in block_load */
-	struct hid_field *block_load_status;
+	struct pidff_usage block_load_status;
 
 	/* Special field in effect_operation */
-	struct hid_field *effect_operation_status;
+	struct pidff_usage effect_operation_status;
 
 	int control_id[ARRAY_SIZE(pidff_device_control)];
 	int type_id[ARRAY_SIZE(pidff_effect_types)];
@@ -624,8 +619,8 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 		direction = PIDFF_FIXED_WHEEL_DIRECTION;
 
 	pidff->set_effect[PID_DIRECTION_ENABLE].value[0] = direction_enable;
-	pidff->effect_direction->value[0] =
-		pidff_rescale(direction, U16_MAX, pidff->effect_direction);
+	pidff->effect_direction.field->value[0] =
+		pidff_rescale(direction, U16_MAX, pidff->effect_direction.field);
 
 	if (direction_enable)
 		return;
@@ -643,9 +638,9 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 		if (index < 0)
 			continue;
 
-		pidff->axes_enable->value[index] = 1;
-		pidff->effect_direction->value[index] = pidff_rescale(
-			direction, U16_MAX, pidff->effect_direction);
+		pidff->axes_enable.field->value[index] = 1;
+		pidff->effect_direction.field->value[index] = pidff_rescale(
+			direction, U16_MAX, pidff->effect_direction.field);
 	}
 }
 
@@ -732,7 +727,7 @@ static void pidff_set_effect_report(struct pidff_device *pidff,
 {
 	pidff->set_effect[PID_EFFECT_BLOCK_INDEX].value[0] =
 		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
-	pidff->set_effect_type->value[0] =
+	pidff->set_effect_type.field->value[0] =
 		pidff_get_effect_type_id(pidff, effect);
 
 	pidff_set_duration(&pidff->set_effect[PID_DURATION],
@@ -928,7 +923,7 @@ static void pidff_set_device_control(struct pidff_device *pidff, int field)
 		return;
 
 	/* Detect if the field is a bitmask variable or an array */
-	if (pidff->device_control->flags & HID_MAIN_ITEM_VARIABLE) {
+	if (pidff->device_control.field->flags & HID_MAIN_ITEM_VARIABLE) {
 		hid_dbg(pidff->hid, "DEVICE_CONTROL is a bitmask\n");
 
 		/* Clear current bitmask */
@@ -938,13 +933,13 @@ static void pidff_set_device_control(struct pidff_device *pidff, int field)
 			if (index < 1)
 				continue;
 
-			pidff->device_control->value[index - 1] = 0;
+			pidff->device_control.field->value[index - 1] = 0;
 		}
 
-		pidff->device_control->value[field_index - 1] = 1;
+		pidff->device_control.field->value[field_index - 1] = 1;
 	} else {
 		hid_dbg(pidff->hid, "DEVICE_CONTROL is an array\n");
-		pidff->device_control->value[0] = field_index;
+		pidff->device_control.field->value[0] = field_index;
 	}
 
 	hid_hw_request(pidff->hid, pidff->reports[PID_DEVICE_CONTROL], HID_REQ_SET_REPORT);
@@ -1000,13 +995,13 @@ static void pidff_fetch_pool(struct pidff_device *pidff)
  */
 static int pidff_request_effect_upload(struct pidff_device *pidff, int efnum)
 {
-	pidff->create_new_effect_type->value[0] = efnum;
+	pidff->create_new_effect_type.field->value[0] = efnum;
 	hid_hw_request(pidff->hid, pidff->reports[PID_CREATE_NEW_EFFECT],
 		       HID_REQ_SET_REPORT);
 	hid_dbg(pidff->hid, "create_new_effect sent, type: %d\n", efnum);
 
 	pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0] = 0;
-	pidff->block_load_status->value[0] = 0;
+	pidff->block_load_status.field->value[0] = 0;
 	hid_hw_wait(pidff->hid);
 
 	for (int i = 0; i < 60; i++) {
@@ -1014,21 +1009,21 @@ static int pidff_request_effect_upload(struct pidff_device *pidff, int efnum)
 		hid_hw_request(pidff->hid, pidff->reports[PID_BLOCK_LOAD],
 			       HID_REQ_GET_REPORT);
 		hid_hw_wait(pidff->hid);
-		if (pidff->block_load_status->value[0] ==
+		if (pidff->block_load_status.field->value[0] ==
 		    pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
 			hid_dbg(pidff->hid, "device reported free memory: %d bytes\n",
 				 pidff->block_load[PID_RAM_POOL_AVAILABLE].value ?
 				 pidff->block_load[PID_RAM_POOL_AVAILABLE].value[0] : -1);
 			return 0;
 		}
-		if (pidff->block_load_status->value[0] ==
+		if (pidff->block_load_status.field->value[0] ==
 		    pidff->status_id[PID_BLOCK_LOAD_FULL]) {
 			hid_dbg(pidff->hid, "not enough memory free: %d bytes\n",
 				pidff->block_load[PID_RAM_POOL_AVAILABLE].value ?
 				pidff->block_load[PID_RAM_POOL_AVAILABLE].value[0] : -1);
 			return -ENOSPC;
 		}
-		if (pidff->block_load_status->value[0] ==
+		if (pidff->block_load_status.field->value[0] ==
 		    pidff->status_id[PID_BLOCK_LOAD_ERROR]) {
 			hid_dbg(pidff->hid, "device error during effect creation\n");
 			return -EREMOTEIO;
@@ -1055,10 +1050,10 @@ static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, int n)
 		pid_id);
 
 	if (n == 0) {
-		pidff->effect_operation_status->value[0] =
+		pidff->effect_operation_status.field->value[0] =
 			pidff->operation_id[PID_EFFECT_STOP];
 	} else {
-		pidff->effect_operation_status->value[0] =
+		pidff->effect_operation_status.field->value[0] =
 			pidff->operation_id[PID_EFFECT_START];
 		pidff->effect_operation[PID_LOOP_COUNT].value[0] =
 			pidff_clamp(n, pidff->effect_operation[PID_LOOP_COUNT].field);
@@ -1217,7 +1212,7 @@ static void pidff_autocenter(struct pidff_device *pidff, u16 magnitude)
 
 	pidff->set_effect[PID_EFFECT_BLOCK_INDEX].value[0] =
 		pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum;
-	pidff->set_effect_type->value[0] = pidff->type_id[PID_SPRING];
+	pidff->set_effect_type.field->value[0] = pidff->type_id[PID_SPRING];
 	pidff->set_effect[PID_DURATION].value[0] = 0;
 	pidff->set_effect[PID_TRIGGER_BUTTON].value[0] = 0;
 	pidff->set_effect[PID_TRIGGER_REPEAT_INT].value[0] = 0;
@@ -1427,7 +1422,7 @@ static struct hid_field *pidff_find_special_field(struct hid_report *report,
 			continue;
 
 		if (enforce_min && field->logical_minimum != 1) {
-			pr_err("logical_minimum is not 1 as it should be\n");
+			pr_debug("logical_minimum is not 1 as it should be\n");
 			return NULL;
 		}
 
@@ -1436,6 +1431,19 @@ static struct hid_field *pidff_find_special_field(struct hid_report *report,
 	return NULL;
 }
 
+static void pidff_set_special_field(struct hid_report *report, uint usage,
+				    struct pidff_usage *special,
+				    bool enforce_min)
+{
+	special->field = pidff_find_special_field(report, usage, enforce_min);
+	if (special->field)
+		special->value = special->field->value;
+}
+
+#define PIDFF_SET_SPECIAL_FIELD(report, usage, special, enforce_min) \
+	pidff_set_special_field(pidff->reports[report], usage,       \
+				&pidff->special, enforce_min)
+
 /*
  * Fill a pidff->*_id struct table
  */
@@ -1456,12 +1464,12 @@ static int pidff_find_special_keys(int *keys, struct hid_field *fld,
 	return found;
 }
 
-#define PIDFF_FIND_SPECIAL_KEYS(keys, field, name) \
-	pidff_find_special_keys(pidff->keys, pidff->field, pidff_ ## name, \
+#define PIDFF_FIND_SPECIAL_KEYS(keys, usage, name) \
+	pidff_find_special_keys(pidff->keys, pidff->usage.field, pidff_ ## name, \
 		ARRAY_SIZE(pidff_ ## name), HID_UP_PID)
 
-#define PIDFF_FIND_GENERAL_DESKTOP(keys, field, name) \
-	pidff_find_special_keys(pidff->keys, pidff->field, pidff_ ## name, \
+#define PIDFF_FIND_GENERAL_DESKTOP(keys, usage, name) \
+	pidff_find_special_keys(pidff->keys, pidff->usage.field, pidff_ ## name, \
 		ARRAY_SIZE(pidff_ ## name), HID_UP_GENDESK)
 
 /*
@@ -1470,53 +1478,52 @@ static int pidff_find_special_keys(int *keys, struct hid_field *fld,
 static int pidff_find_special_fields(struct pidff_device *pidff)
 {
 	hid_dbg(pidff->hid, "finding special fields\n");
+	PIDFF_SET_SPECIAL_FIELD(PID_CREATE_NEW_EFFECT, PID_EFFECT_TYPE,
+				create_new_effect_type, true);
 
-	pidff->create_new_effect_type =
-		pidff_find_special_field(pidff->reports[PID_CREATE_NEW_EFFECT],
-					 PID_EFFECT_TYPE, true);
-	pidff->set_effect_type =
-		pidff_find_special_field(pidff->reports[PID_SET_EFFECT],
-					 PID_EFFECT_TYPE, true);
-	pidff->axes_enable =
-		pidff_find_special_field(pidff->reports[PID_SET_EFFECT],
-					 PID_AXES_ENABLE, false);
-	pidff->effect_direction =
-		pidff_find_special_field(pidff->reports[PID_SET_EFFECT],
-					 PID_DIRECTION, false);
-	pidff->device_control =
-		pidff_find_special_field(pidff->reports[PID_DEVICE_CONTROL],
-					 PID_DEVICE_CONTROL_ARRAY, false);
-	pidff->block_load_status =
-		pidff_find_special_field(pidff->reports[PID_BLOCK_LOAD],
-					 PID_BLOCK_LOAD_STATUS, true);
-	pidff->effect_operation_status =
-		pidff_find_special_field(pidff->reports[PID_EFFECT_OPERATION],
-					 PID_EFFECT_OPERATION_ARRAY, true);
+	PIDFF_SET_SPECIAL_FIELD(PID_SET_EFFECT, PID_EFFECT_TYPE,
+				set_effect_type, true);
+
+	PIDFF_SET_SPECIAL_FIELD(PID_SET_EFFECT, PID_AXES_ENABLE,
+				axes_enable, false);
+
+	PIDFF_SET_SPECIAL_FIELD(PID_SET_EFFECT, PID_DIRECTION,
+				effect_direction, false);
+
+	PIDFF_SET_SPECIAL_FIELD(PID_DEVICE_CONTROL, PID_DEVICE_CONTROL_ARRAY,
+				device_control, false);
+
+	PIDFF_SET_SPECIAL_FIELD(PID_BLOCK_LOAD, PID_BLOCK_LOAD_STATUS,
+				block_load_status, true);
+
+	PIDFF_SET_SPECIAL_FIELD(PID_EFFECT_OPERATION, PID_EFFECT_OPERATION_ARRAY,
+				effect_operation_status, true);
 
 	hid_dbg(pidff->hid, "search done\n");
 	bool failed = false;
 
-	if (!pidff->create_new_effect_type || !pidff->set_effect_type) {
+	if (!pidff_check(&pidff->create_new_effect_type) ||
+	    !pidff_check(&pidff->set_effect_type)) {
 		hid_err(pidff->hid, "effect lists not found\n");
 		failed = true;
 	}
 
-	if (!pidff->effect_direction) {
+	if (!pidff_check(&pidff->effect_direction)) {
 		hid_err(pidff->hid, "direction field not found\n");
 		failed = true;
 	}
 
-	if (!pidff->device_control) {
+	if (!pidff_check(&pidff->device_control)) {
 		hid_err(pidff->hid, "device control field not found\n");
 		failed = true;
 	}
 
-	if (!pidff->block_load_status) {
+	if (!pidff_check(&pidff->block_load_status)) {
 		hid_err(pidff->hid, "block load status field not found\n");
 		failed = true;
 	}
 
-	if (!pidff->effect_operation_status) {
+	if (!pidff_check(&pidff->effect_operation_status)) {
 		hid_err(pidff->hid, "effect operation field not found\n");
 		failed = true;
 	}
@@ -1547,19 +1554,18 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
 		return -1;
 	}
 
-	if (!pidff->axes_enable) {
+	if (!pidff_check(&pidff->axes_enable)) {
 		hid_info(pidff->hid, "axes enable field not found!\n");
 		return 0;
 	}
 
-	hid_dbg(pidff->hid, "axes enable report count: %u\n",
-		pidff->axes_enable->report_count);
+	uint report_count = pidff->axes_enable.field->report_count;
 
-	uint found = PIDFF_FIND_GENERAL_DESKTOP(direction_axis_id, axes_enable,
-						direction_axis);
+	pidff->axis_count = PIDFF_FIND_GENERAL_DESKTOP(
+		direction_axis_id, axes_enable, direction_axis);
 
-	pidff->axis_count = found;
-	hid_dbg(pidff->hid, "found direction axes: %u", found);
+	hid_dbg(pidff->hid, "axes enable report count: %u\n", report_count);
+	hid_dbg(pidff->hid, "found direction axes: %u", pidff->axis_count);
 
 	for (int i = 0; i < ARRAY_SIZE(pidff_direction_axis); i++) {
 		if (!pidff->direction_axis_id[i])
@@ -1569,9 +1575,9 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
 			pidff_direction_axis[i], pidff->direction_axis_id[i]);
 	}
 
-	if (pidff->axes_enable && found != pidff->axes_enable->report_count)
+	if (pidff->axis_count != report_count)
 		hid_warn(pidff->hid, "axes_enable: %u != direction axes: %u",
-			 pidff->axes_enable->report_count, found);
+			 report_count, pidff->axis_count);
 
 	return 0;
 }
@@ -1581,8 +1587,8 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
  */
 static int pidff_find_effects(struct pidff_device *pidff, struct input_dev *dev)
 {
-	struct hid_field *ste = pidff->set_effect_type;
-	struct hid_field *cte = pidff->create_new_effect_type;
+	struct hid_field *ste = pidff->set_effect_type.field;
+	struct hid_field *cte = pidff->create_new_effect_type.field;
 
 	for (int i = 0; i < ARRAY_SIZE(pidff_effect_types); i++) {
 		/* HID uses 1-based indexing */
-- 
2.56.1

