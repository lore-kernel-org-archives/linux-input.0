Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957985;
	b=oFIGBMlth3RriVWzXVQN+ci4cubPbUbPTGrfsF3q1zKr8AEBSBXRZMfpkoMOJXNNplGp
	 MgeXgN9l0gqOffl42MlWUAPFgLs1Edb11imF6O9fM08oAhl/KahAC1dXcTuKdJJxorc28
	 /zgOE50ao/xYT80HnAKfZBjDG7PW3dIsnXD7dgm5bf6AtIDXv+HdXTRWt0G5f4JxBTYSB
	 Xi2P1lcencqZNldBDhJ1syIFxF0Wj0ESCiKRHkh7wMi7ZxA09KfFhN6c6dtnXnESMhObe
	 0XEszpJDxH8RurrnAYJA/g5Ah3D4qcvQfjG55ZDoE4FAJMygzE1PlHAmKAeTSGNdL5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ji11RIucmOnGKLymHP9u7YgQvG1DPN/+akt7FIRy0Bs=;
	b=xUa9nDbmywHOFt19s7M82eAcKmR2EINYb7GPEtemNGK2u54COcU8vFWA2+W1BxFUINiW
	 4tPdcQM2IpVSiZWZPzv3lErtNPSjD+lA9rjtcQpPEGGkv5ItrKb60RU2r0uMGmCZI3dYJ
	 7bJ40F6p+ub4f48POvZqgA2/ocjw8dmf/KcpIOPJa3fYZ8bVizqW/FeqI3qQfDtxUIn3Z
	 wi9WFqGWg9deuW+pN1o/vGrCg+gNQsWEvEi0M4alIXafS4lAGwjRBC/CsA+KQtydHKsiO
	 IwIkzKECioLDlyjrIIaocht6AiCRRx3NfZC/+AjFFt3CP+1DchTfWwSXGZW9NueRHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmsjSKWM;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B10360A2619
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B10360A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmsjSKWM
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8791443e0so51832a12.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957983; x=1797562783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ji11RIucmOnGKLymHP9u7YgQvG1DPN/+akt7FIRy0Bs=;
        b=zmsjSKWMY5E4GXBVfluf12OXWARjoGOwc3+ieVkutEObSfiWWYUTmVrM9Pag7qr7Ym
         kX2iBjetOdrHo6YEAZrr72jxY6ilgDz9jfWRGNiqCsIVzZ0k+3TZwYh1RK7Yt7iJuWgp
         V+Cmml/jM83IBWj9AAomQrEUrFi9fZL78EB7NRnMuXxCayTsLtL0XP8K126CCr4HQn7F
         s/6zQYSCcR5Opq18c3mF+vQRflKcpQnrtEMZeAfdeH2gjtGBdgKnRfTDuSGMCwD4YhNf
         y6pP6A2If0tBXsMkeF7ax2K3JOq85zUspNHqu6O9qu34U9iT67SV2D2rmxxDu1nXrglx
         FDTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957983; x=1797562783;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ji11RIucmOnGKLymHP9u7YgQvG1DPN/+akt7FIRy0Bs=;
        b=cr2Ld5QCzvRESqqxAEkVL/CcpLaBavuUiBF3YeTcU1RPtr+Hn0G5i5zneyeHpVOzhx
         Jnoqrb6Ate1ZqwS4HgeMY3s26ssooEg8T/KB5L0rGcFt1hqfiEUAVCGCX4+aJOWfNvGT
         vqvPx20wMvYKq6DwoOmKqFpo491Fd9PqvJL0A0RJNh4nwFt6mwHZp9IuJFDhxdnr77R9
         N8kT609e417fns72bDaLibqt5UJxDPQkIU5GpL2PDQIwdw4XPEKx7ohdgcs9grI/RHWG
         ICVbQTbrFozCp6ix/1X7nfoXM1J+6xB0fEWt6wQW4/l0uiQzlFOD/mfqkIb4x0Ajx0Q8
         Ffpw==
X-Forwarded-Encrypted: i=1; AL+hErG9IhWN1fCFJes4bwq0ZhVq/D7U1xc0piU0A57lxzYtpgzIua7HtG7sDLtoPATS6tOJlhsguVciLYVdeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/WUKZm1kmGv7ukWLonWXL1APAXf0Z214fVWNxOdvCEZ9nBvuJ
	bIUU55iUWYBHUtZRvlSnA/NxP94We1F9TwQD0i4ZNUKGEmhIWzZ/czv/
X-Gm-Gg: AZFdTZe7aI49d1kLESbBbc847+ta8diBev+KYFcbgEYjmv9DfOamWIRmwexH5Zk/TCd
	msAus2xgiJoq7czzpKJB72u1ybp8Zw9JDfvbCUMUK0UqVwwJx/KXD7HXgbAoxniXokQUCX0vtat
	VQleveWwfmr/MwCMXW+UtSN2hwsyEc319HyHj2u3rLvA7IlUjR6Eg4YGn6hVJ53yWIJWaCj4y65
	PyZB8eT3+5n3mTDqTW1LUzpLvKx1w8uzzw4ppbWxmSzr+KhqUi4PSp0YRhZ4VnfKdsGGneFfsM+
	QaN2UKRNKLmJC+afbiSqdIVYSDfN4PLYyqVzJmC0aYqFmYG27MbXN5H4yWopPvt1meu33WtIXU9
	sMUXRN+57Z1N8eetTmmFnLp5RiLXdmsubp2O1lakvYoZX688Xe3SgdXejM1j+pFHP046hPbHeTW
	xN36a53KNz1Vbo/Fhxbod7bJdeWkZ++r9u+lToNUXMB7dDiCvcT7itjfDEKUyDT7SuT5VlihQ3A
	FKjqadQVnnuYzFVX8i/vJdE82coxVuIln2PrVBkQE4ZKYbceodw0eeABRnWVW9Ua4KjoAOFsDM0
	OOYPsAAXjWttRDkX8FXoWS3ZqgVl0Np14BopQJyaLKfUedXrPaleXocUZq3KIZ5q27qLhKsXRWa
	IYA2ZvPk=
X-Received: by 2002:a17:907:ea3:b0:c55:908a:76ff with SMTP id a640c23a62f3a-c55d10eb809mr81919266b.4.1796957983021;
        Thu, 10 Dec 2026 18:59:43 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:42 -0800 (PST)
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
Subject: [PATCH 15/44] HID: pidff: Add/update pidff_usage helpers
Date: Fri, 11 Dec 2026 03:58:48 +0100
Message-ID: <20261211025917.2662277-16-tomasz.pakula.oficjalny@gmail.com>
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

A bit of a bigger drop of helpers to manipulate/check the values of
pidff_usages. The goal was:

1. Centralize value reading/writing so any future changes will only
   have to be done in one place.
2. Allow clean up and rework of effect report setters which are quite
   convoluted in places. We don't have to mentally care about all the
   velu transformations from ff -> pid. The helper name will be enough.
3. Prevent further null pointer dereferences by always checking if the
   address of the hid_field and it's value is set.
4. Standardize some common operations like copying over effect block
   index.
5. Make it easier for others to contribute fixes without having to
   understand every part of the driver design.

Rework of most of the PID reports handling will follow.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 165 +++++++++++++++++++++++++++++----
 1 file changed, 145 insertions(+), 20 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index a642744cc3e6..f5a83d492a2d 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -249,6 +249,8 @@ struct pidff_device {
 	u8 axis_count;
 };
 
+/* PID helpers */
+
 static bool pidff_is_effect_conditional(struct ff_effect *effect)
 {
 	return effect->type == FF_SPRING  ||
@@ -372,46 +374,169 @@ static u32 pidff_rescale_time(u16 time, struct hid_field *field)
 	return scaled_time;
 }
 
-static void pidff_set(struct pidff_usage *usage, u16 value)
+static bool pidff_check(struct pidff_usage *usage)
 {
-	usage->value[0] = pidff_rescale(value, U16_MAX, usage->field);
-	pr_debug("calculated from %d to %d\n", value, usage->value[0]);
+	if (usage->field && usage->value)
+		return true;
+
+	return false;
+}
+
+/*
+ * Check if field is set and raise kernel error if it's not
+ */
+static bool pidff_check_err(struct pidff_usage *usage)
+{
+	bool ok = pidff_check(usage);
+
+	if (!ok)
+		pr_err("%s: usage invalid!\n", __func__);
+
+	return ok;
+}
+
+static s32 pidff_get(struct pidff_usage *usage)
+{
+	return *usage->value;
+}
+
+/*
+ * Get the value from pidff_usage. Returns @fallback if it's not available
+ */
+static s32 pidff_get_safe(struct pidff_usage *usage, s32 fallback)
+{
+	if (!pidff_check(usage))
+		return fallback;
+
+	return pidff_get(usage);
+}
+
+static void pidff_set_arr(struct pidff_usage *usage, uint index, s32 value)
+{
+	if (pidff_check_err(usage))
+		usage->value[index] = value;
+}
+
+static void pidff_set(struct pidff_usage *usage, s32 value)
+{
+	pidff_set_arr(usage, 0, value);
+}
+
+static void pidff_copy(struct pidff_usage *source, struct pidff_usage *target)
+{
+	pidff_set(target, pidff_get(source));
+}
+
+static void pidff_set_clamped(struct pidff_usage *usage, s32 value)
+{
+	pidff_set(usage, pidff_clamp(value, usage->field));
+}
+
+/*
+ * Set value if it's in logical range, otherwise set to 0
+ */
+static void pidff_set_valid(struct pidff_usage *usage, s32 value)
+{
+	if (value < usage->field->logical_minimum ||
+	    value > usage->field->logical_maximum) {
+		pidff_set(usage, 0);
+		return;
+	}
+
+	pidff_set(usage, value);
+}
+
+/*
+ * Set value to the field's logical_maximum
+ */
+static void pidff_set_max(struct pidff_usage *usage)
+{
+	pidff_set(usage, usage->field->logical_maximum);
+}
+
+/*
+ * Set value with max scaled to the field logical range
+ */
+static void pidff_set_scaled_to(struct pidff_usage *usage, u16 value, u16 max)
+{
+	pidff_set(usage, pidff_rescale(value, max, usage->field));
+	pr_debug("scaled from %d to %d\n", value, pidff_get(usage));
+}
+
+/*
+ * Set value with max = U16_MAX scaled to the field logical range
+ */
+static void pidff_set_scaled(struct pidff_usage *usage, u16 value)
+{
+	pidff_set_scaled_to(usage, value, U16_MAX);
 }
 
 static void pidff_set_signed(struct pidff_usage *usage, s16 value)
 {
-	if (usage->field->logical_minimum < 0)
-		usage->value[0] = pidff_rescale_signed(value, usage->field);
+	struct hid_field *fld = usage->field;
+	int result = 0;
+
+	if (fld->logical_minimum < 0)
+		result = pidff_rescale_signed(value, fld);
 	else {
 		if (value < 0)
-			usage->value[0] =
-				pidff_rescale(-value, -S16_MIN, usage->field);
+			result = pidff_rescale(-value, -S16_MIN, fld);
 		else
-			usage->value[0] =
-				pidff_rescale(value, S16_MAX, usage->field);
+			result = pidff_rescale(value, S16_MAX, fld);
 	}
-	pr_debug("calculated from %d to %d\n", value, usage->value[0]);
+
+	pidff_set(usage, result);
+	pr_debug("calculated from %d to %d\n", value, result);
 }
 
 static void pidff_set_time(struct pidff_usage *usage, u16 time)
 {
-	usage->value[0] = pidff_clamp(pidff_rescale_time(time, usage->field),
-				      usage->field);
+	s32 rescaled;
+
+	rescaled = pidff_rescale_time(time, usage->field);
+	rescaled = pidff_clamp(rescaled, usage->field);
+	pidff_set(usage, rescaled);
 }
 
 static void pidff_set_duration(struct pidff_usage *usage, u16 duration)
 {
 	/* PID defines INFINITE as the max possible value for duration field */
 	if (pidff_is_duration_infinite(duration)) {
-		usage->value[0] = -1;
-		if (usage->field->report_size < 32)
-			usage->value[0] = (1U << usage->field->report_size) - 1;
+		uint report_size = usage->field->report_size;
+
+		pidff_set(usage, -1);
+		if (report_size < 32)
+			pidff_set(usage, (1U << report_size) - 1);
+
 		return;
 	}
 
 	pidff_set_time(usage, duration);
 }
 
+/*
+ * Converts ff_effect type to pid type.
+ * Uses fallback (eg PID_SPRING) if effect is NULL
+ */
+static void pidff_set_effect_type(struct pidff_device *pidff,
+				  struct ff_effect *effect, u8 fallback)
+{
+	int type = pidff->type_id[fallback];
+
+	if (effect)
+		type = pidff_get_effect_type_id(pidff, effect);
+
+	pidff_set(&pidff->set_effect_type, type);
+}
+
+/* Copies EFFECT_BLOCK_INDEX from pidfff->block_load to target */
+static void pidff_copy_effect_block_index(struct pidff_device *pidff,
+					  struct pidff_usage *target)
+{
+	pidff_copy(&pidff->block_load[PID_EFFECT_BLOCK_INDEX],
+		   &target[PID_EFFECT_BLOCK_INDEX]);
+}
+
 static void pidff_set_effect_direction(struct pidff_device *pidff,
 				       struct ff_effect *effect)
 {
@@ -590,7 +715,7 @@ static void pidff_set_periodic_report(struct pidff_device *pidff,
 			 effect->u.periodic.magnitude);
 	pidff_set_signed(&pidff->set_periodic[PID_OFFSET],
 			 effect->u.periodic.offset);
-	pidff_set(&pidff->set_periodic[PID_PHASE], effect->u.periodic.phase);
+	pidff_set_scaled(&pidff->set_periodic[PID_PHASE], effect->u.periodic.phase);
 	pidff_set_time(&pidff->set_periodic[PID_PERIOD],
 		       effect->u.periodic.period);
 
@@ -633,7 +758,7 @@ static void pidff_set_condition_report(struct pidff_device *pidff,
 				 effect->u.condition[i].center);
 		pidff_set_signed(&pidff->set_condition[PID_POS_COEFFICIENT],
 				 effect->u.condition[i].right_coeff);
-		pidff_set(&pidff->set_condition[PID_POS_SATURATION],
+		pidff_set_scaled(&pidff->set_condition[PID_POS_SATURATION],
 			  effect->u.condition[i].right_saturation);
 
 		/* Omit Negative Coefficient if missing */
@@ -648,7 +773,7 @@ static void pidff_set_condition_report(struct pidff_device *pidff,
 
 		/* Omit Deadband field if missing */
 		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_DEADBAND))
-			pidff_set(&pidff->set_condition[PID_DEADBAND],
+			pidff_set_scaled(&pidff->set_condition[PID_DEADBAND],
 				effect->u.condition[i].deadband);
 
 		hid_hw_request(pidff->hid, pidff->reports[PID_SET_CONDITION],
@@ -712,7 +837,7 @@ static void pidff_set_gain_report(struct pidff_device *pidff, u16 gain)
 	if (!pidff->device_gain[PID_DEVICE_GAIN_FIELD].field)
 		return;
 
-	pidff_set(&pidff->device_gain[PID_DEVICE_GAIN_FIELD], gain);
+	pidff_set_scaled(&pidff->device_gain[PID_DEVICE_GAIN_FIELD], gain);
 	hid_hw_request(pidff->hid, pidff->reports[PID_DEVICE_GAIN],
 		       HID_REQ_SET_REPORT);
 }
@@ -1021,7 +1146,7 @@ static void pidff_autocenter(struct pidff_device *pidff, u16 magnitude)
 	pidff->set_effect[PID_DURATION].value[0] = 0;
 	pidff->set_effect[PID_TRIGGER_BUTTON].value[0] = 0;
 	pidff->set_effect[PID_TRIGGER_REPEAT_INT].value[0] = 0;
-	pidff_set(&pidff->set_effect[PID_GAIN], magnitude);
+	pidff_set_scaled(&pidff->set_effect[PID_GAIN], magnitude);
 	pidff->set_effect[PID_DIRECTION_ENABLE].value[0] = 1;
 
 	/* Omit setting delay field if it's missing */
-- 
2.56.1

